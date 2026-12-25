# Completion progress ledger

**Last updated:** 25 December 2026  
**Current branch:** main  
**Purpose:** Out-of-band record of verified implementation progress and outstanding work under [COMPLETION_SPECIFICATION.md](COMPLETION_SPECIFICATION.md).

## Current result

## 25 December 2026 — section 3(3)(c) further-assistance / section 18B bridge

The section 3(3)(c) event-level assistance assertion is now explicitly separated from section 18B directive-content compliance and linked to it through `Section3FurtherAssistanceDirectiveLink` in `DomesticViolence/WholeAct.lean`. The composite predicate requires (1) the existing section 3(3)-to-s 3(1)/(2) same-officer and same-incident link, (2) the full section 18B directive lifecycle, consultation, purpose and operational-content predicates, (3) an affirmative event-level further-assistance record, (4) the event's applicable directive-set correlation token to match the represented directive set, and (5) a specified section 18B(2)(d) peace-officer/complainant scene-assistance route.

Projection theorems expose the separate event, applicable directive-set and scene-route requirements. A negative theorem rejects a composite link when the matching route is absent. The model does not infer service delivery from directive content, nor directive compliance from a service assertion. The correlation token is an internal traceability device; actual delivery and the actual applicable directive remain external evidence questions.

Source note: `source/section-3-3c-further-assistance-section-18b-link-2026-12-25.md`. Code commits: `36b95bba`, `b98bbaba`, `bc043d19`. Exact-head full CI, including the Lean build and executable model inventory, is required before acceptance. No CI acceptance is claimed yet.


## 25 December 2026 — section 3(3)(b) disjunctive trigger correction

Corrected `Section3NoOrderOrPendingApplication`: the Act says the section 3(3)(b) information duties apply where no protection order has been issued **or** where no application is pending. The former model incorrectly required both absences. The predicate now uses the enacted disjunction. Added positive regressions for each single-absence branch and a boundary fixture confirming that the trigger is false only where an order exists and an application is pending.

Primary source: Act 14 of 2021 s 5, GG 45824, printed pp. 20–21, substituting DVA s 3(3)(b). Exact-head full CI passed for code head `1dbccb481849e01c9ba4af7944a64ec79c43046e` in [run 51775598641](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/51775598641), including the full Lean build and executable model inventory. Source note: `source/section-3-assistance-arrest-actor-continuity-2026-12-25.md`.


## 25 December 2026 — section 3 arrest-assessment support audit

A theorem-level audit found that the s 3(1) and s 3(2) arrest predicates required a positive suspicion/belief finding and the correct peace-officer decision-maker, but omitted the generic assessment's supported-evidence basis. A bare positive proposition could therefore pass with no identified source, no facts available at the decision and no relevant-factor consideration.

Both arrest routes now require `OpenTexturedEvidenceBasis.Supported` for their respective assessment. The shared support predicate does not require reasons to be recorded, and this increment does not invent such a statutory duty. The discretionary suspicion route and mandatory reasonable-belief route remain distinct. Added negative regressions for unsupported positive assertions and strengthened the projection theorems.

This is an evidence-support control over the formal record, not a closed legal definition of reasonableness. Human assessment and independent legal review remain necessary.

The first full CI attempt exposed stale conjunction projections in the module theorems; those were rewritten with explicit `rcases` destructuring in commit `a1406f3beed3a2a2ec96a83e65d503917ce3eaa6`. The next executable-inventory run then exposed two older Verification projections that still expected the former shorter result shape. Those examples now expose the supported-basis component in commit `9560d11a52c45f158481dbf9ac8fba45cc688edd`. Both failures are recorded as failures, not acceptances. Corrected exact-head full CI pending.

The implementation, including the actor-route boundary clarification, passed exact-head full CI at code head `5de82047ea8e3a49839bee660bc175081b8dde2c` in [run 51775102401](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/51775102401). A later test-only extension explicitly rejects missing incident tokens on either side; exact-head full CI passed at code head `322588f1fc90410ee4b5b4ac26e3242e0946ddbf` in [run 51775213373](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/51775213373).

Source note: `source/section-3-assistance-arrest-actor-continuity-2026-12-25.md`.


## 25 December 2026 — section 3 incident-continuity audit

Extended the section 3(3)-to-arrest cross-record join. The earlier implementation required the same peace officer and a qualifying subsection (1) or (2) arrest route, but it could still pair an assistance record from one incident with an arrest record from another incident attended by that officer.

Changes:
- Added optional incident-correlation tokens to `Section3ArrestFacts` and `Section3AssistanceFacts`.
- Strengthened `Section3AssistanceArrestLinkedCompliant` to require a present, equal incident token on both records.
- Added a projection theorem and explicit negative regressions proving that a missing identifier on either record cannot satisfy the composite join, and that mismatched incident identifiers are rejected.
- Updated U-089 and the section 3 source note.

Primary source: Act 116 of 1998 s 3(1)–(3), as substituted by Act 14 of 2021 s 5, effective 14 April 2023. The statutory wording links the subsection (3) officer to one contemplated in subsection (1) or (2), and to a response to an incident. It does not prescribe a technical identifier; the token is an internal traceability device, not an added statutory formality.

**Verification:** exact-head full CI pending. This increment is not accepted until the executable model inventory and full Lean build pass. See `source/section-3-assistance-arrest-actor-continuity-2026-12-25.md`.


## 25 December 2026 — section 1 B1 element-level tranche

Advanced source-to-semantics reconciliation of emergency monetary relief, child exposure, emotional/verbal/psychological abuse, intimidation, physical abuse and related-person abuse. The work preserves distinct statutory alternatives, nested qualifiers, non-exhaustive “including” routes, complainant/incident identity links, and temporal or beneficiary-status conditions where applicable.

Lean changes:
- `EmergencyCompensationFacts` retains an open additional-loss route without inventing a statutory eighth category.
- `EmergencyMaintenanceFacts` binds child, disability and older-person beneficiaries to their separate status evidence.
- `ChildExposureFacts` models see OR hear OR experience-effects, intentionality, under-18 status and same-target identity.
- `EmotionalAbuseIllustration` represents all eight illustrative examples with their individual qualifiers and optional/non-exhaustive semantics, bound to the same complainant.
- `IntimidationRoute` models paragraphs (a)–(d), confining electronic conveyance and induced complainant fear to paragraph (d), with the common compulsion-intent condition.
- `PhysicalAbuseFacts` binds the complainant to the incident target while retaining the paragraph (c) substance and non-consent gates.
- `RelatedPersonAbuseRoute` carries route-specific event facts and preserves the enacted disjunctions between violence and property damage.

Updated the B1 nested-source register, B1 source-unit locator ledger and definition-specific reconciliation notes. See the new section 1 notes in `source/` and the README tranche summary.

The latest workflow's Lean module build passed; its executable inventory found a syntax issue caused by a duplicate doc comment in the related-person route declaration. The duplicate was removed in `b148dadc347e361b50040197fb8beba3c8c06ee7`. Exact-head full CI, including executable inventory, is pending. No CI acceptance is claimed yet. The section 1 definition hierarchy and model increments remain subject to independent legal review; broader B1 source-unit and A1/A2/A5 completion gates remain open.


## 25 December 2026 — economic-abuse B1 and open-ended definition route

Validated the s 1 economic-abuse parent, four top-level paragraphs and nested paragraph (d)(i)–(ii) hierarchy against the existing exact Gazette collation. Preserved the five specified routes and the non-exhaustive word “includes” by adding an open additional-conduct constructor with positive/negative regressions. Source: `source/b1-primary-source-reconciliation-section-1-economic-abuse-2026-12-25.md`. Exact-head CI pending.
## 25 December 2026 — B1 source hierarchy and domestic-violence definition correction

Section 2's unnumbered opening trigger is registered separately; the original Gazette locator was corrected to printed p. 6. Section 1's domestic-relationship definition parent and six sibling paragraphs, and the domestic-violence definition's sixteen top-level paragraphs plus paragraph (i)'s two subparagraphs, are now validated in the B1 nested register. The B1 locator ledger now has 664 rows; the 589 labelled candidates remain unchanged. Source notes: `source/section-2-primary-source-unit-reconciliation-2026-12-25.md`, `source/b1-primary-source-reconciliation-section-1-domestic-relationship-2026-12-25.md`, `source/b1-primary-source-reconciliation-section-1-domestic-violence-2026-12-25.md`.

The source hierarchy exposed an over-constraint: the harm/reasonable-belief phrase in s 1's domestic-violence definition belongs to residual paragraph (j), not to all forms (a)–(i). `DomesticViolenceDefinitionQualifies` now requires matching form classification and the selected constituent predicate; `ResidualConductQualifies` retains the paragraph (j) threshold. `HarmBasis.notRequired` represents listed forms without an invented global threshold. Section 5(2)(a) now requires prima facie evidence of the complete selected constituent form, while s 5(2)(b)'s complainant-harm and immediate-necessity limbs remain independent. Source note: `source/section-5-2-prima-facie-domestic-violence-definition-boundary-2026-12-25.md`. Exact-head full CI, including executable inventory, is pending; earlier intermediate runs are not acceptance.
## B1 — Section 1 “clerk of the court” parent validated (25 December 2026)

The canonical source parent DVA:s1-def:L117:clerk-of-the-court is validated as one unnumbered definition. The assistant-clerk inclusion is internal text, not a separate enacted child. The original appointment-based definition is unchanged by Act 31/2008 Schedule 1 item 1 and is retained without substantive amendment marking by Act 14/2021 s 2. The existing IsDvaClerkOfCourt predicate represents appointment under Magistrates’ Courts Act s 13 and the assistant-clerk-so-appointed alternative. No Lean code changed and no new CI claim is made. Source note: source/b1-primary-source-reconciliation-section-1-clerk-of-the-court-2026-12-25.md.


## A5 — Section 1 capture definition → section 5(5)(b) anticipated-return notice capture (25 December 2026)

Added Section5AnticipatedNoticeCaptureDefinitionLink and Section5AnticipatedNoticeCaptureDefinitionLinkedCompliant in DomesticViolence/InterimOrders.lean. On the anticipated-date branch, the clerk's capture of the respondent's written notice is now joined to DvaCaptureEventEvidence and IsDvaCapture, with same-section, clerk, notice-document, repository, prescribed-manner, prescribed-format and storage conditions. The existing 24-hour minimum and notice-to-both-recipient requirements remain separately enforced by Section5ReturnDateCompliant. The ordinary ten-day branch remains outside the notice-capture trigger.

DomesticViolence/Verification.lean adds positive, wrong-document, wrong-actor, missing-manner and ordinary-route/no-capture regressions. Source: source/section-1-capture-definition-section-5-5b-notice-link-2026-12-25.md; Act 14 of 2021 s 9, GG 45824, printed folio 28, effective 14 April 2023. Exact-head CI pending. Identity values remain correlation tokens, not authentication; s 6A commencement/operability and the broader U-082 completeness/provenance issues remain open.

### Previous A5 increment — Section 1 capture definition → section 5(3)(c) interim-order capture (25 December 2026)

Added Section5InterimOrderCaptureDefinitionLink and Section5InterimOrderCaptureDefinitionLinkedCompliant in DomesticViolence/InterimOrders.lean. The section 5(3)(c) order-capture duty is now joined to DvaCaptureEventEvidence and IsDvaCapture, requiring the same statutory section, clerk identity and order-document identity, plus the integrated repository, prescribed manner, prescribed format and actual storage predicates. The evidence requirement activates only when the interim order issues. The no-interim route remains distinct.

Regression examples in DomesticViolence/Verification.lean cover a valid capture, substituted document, substituted actor, missing prescribed format and no-order/no-capture boundary. The source record is source/section-1-capture-definition-section-5-order-link-2026-12-25.md, grounded in Act 14 of 2021 s 9, GG 45824, printed folio 28, effective 14 April 2023.

Code commit: d3d058ed0960c9ea6f519c71dac9ca6cbfbea424; exact-head full CI [51689552942](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/51689552942) passed. Source-note commit: 16463034fd660eb2889b6d99e8d5675b7df671a1; its full CI [51689572127](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/51689572127) was queued. This is a bounded A5 increment, not completion of A5 or the Act. The model's identity values are correlation tokens, not real-world authentication; actual repository operation and s 6A commencement remain separate issues.

## Current result

## Latest A5 increment — section 1 “court” definition consumed by section 5B(1) (24 December 2026)

`Section5BCourtDefinitionLink` now binds the proceedings court, judicial actor and qualification record to the same defined DVA court. The link governs the distinct s 5B(1)(a) adjournment and s 5B(1)(b) provider-direction powers. The adjournment remains discretionary and activates qualification only when exercised; the direction retains its existing necessity, s 4 application and provider-belief gateway. Positive and negative regressions cover a qualified court, a non-Magistrates’ Court, identity mismatch and the no-adjournment boundary. Provider qualification remains a separate predicate. Source note: [section 5B court-definition consumer link](source/section-1-court-definition-section-5b-judicial-powers-link-2026-12-24.md). Model commit `540ed5017d711f2f2449224848260cd07b313327`; final regression head `a7d277af402c1d0fd36ce38bcb2d7864cc737610`; exact-head CI [51630188035](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/51630188035) queued at documentation time. The preceding run passed Lean build but exposed two regression-proof defects; both were corrected in the final head. The corrected executable inventory remains pending. Earlier CI exposed and corrected a module dependency/proof defect; the final head adds an explicit negative trigger regression. A5 remains partial; A1/A2/A3 and independent legal review remain open.


## A5 — section 1 “court” definition consumed by section 4(1) (24 December 2026)

`Section4CourtDefinitionLink` / `Section4CourtDefinitionLinkedPermitted` now connect the court addressed by a s 4(1) application to the s 1 defined DVA court class. The link requires matching application/qualified-court identity, matching district identity and `IsDvaCourt`; it preserves the independent `courtHasJurisdiction` condition and the existing complainant, ex parte and prescribed-form/manner gates. Regressions cover a valid same-court/same-district application, non-Magistrates' Court rejection, court-identity mismatch, district mismatch and absent jurisdiction. Source note: `source/section-1-court-definition-section-4-application-link-2026-12-24.md`; primary sources Act 14/2021 ss 2 and 7, GG 45824 pp. 6 and 22–24, effective 14 April 2023. Code commits: model `62c03e615dd080881a9fae33d05a746147681f7c`, district refinement `49b648dde9e3928e382dcf1e1a868242b49ade05`, regressions `bff1afbdb07f3f927c656540a31bd170c0e0e526` and `99c5ee6512e78913770d035255f0eff8ec9457b8`. Exact-head full CI [51625638007](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/51625638007) passed for code head `99c5ee6512e78913770d035255f0eff8ec9457b8`, including whitespace validation, proof-hole scan, Lake resolution, full Lean build and executable model inventory. A5 remains partial.


## A5 — section 1 weapon definition consumed by section 7(2)(a)(i) (24 December 2026)

The s 1 defined term “weapon” is now linked to the discretionary seizure condition in s 7(2)(a)(i). `Section7WeaponSeizureConditionFacts`, `Section7WeaponDefinitionLink` and `Section7WeaponDefinitionLinkedCompliant` require, when the condition is imposed, reasonable necessity, respondent possession/control, the same respondent, the same weapon identity and qualification under the correct s 1 definition limb. The six FCA-referenced categories and the residual-object likelihood alternative both have positive examples. Negative regressions reject missing FCA qualification, absent respondent possession/control, respondent mismatch, item mismatch and lack of reasonable necessity. The no-condition boundary remains inactive. The model deliberately separates the court's s 7 condition from actual seizure and the subsequent s 9 custody process.

Source: `source/section-1-weapon-definition-section-7-seizure-condition-link-2026-12-24.md`; primary source Act 14/2021 ss 2 and 13(a), GG 45824 printed pp. 16 and 44–48, effective 14 April 2023 under Proclamation R.117/2023. Code commits: `2887eebf3abb56913cd1e23c2c86ebb6dfba10ae` (model), `7beb3115037bf457a16c2f5039d36b9f1730a803` (initial regressions), `d5d58a7a91e0bcae77bdea579c082637c1328d98` (both definition branches and necessity boundary). Exact-head full CI [51624614987](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/51624614987) passed for code head `d5d58a7a91e0bcae77bdea579c082637c1328d98`, including whitespace validation, proof-hole scan, Lake resolution, full Lean build and executable model inventory. A5 remains partial. This increment does not close A1/A2/A3, s 9 or independent legal review.


## Section 10 — source-versioned application, opposition and merits formalisation (23 December 2026)

The primary-source review confirmed Act 14/2021 s 16 substitutes s 10(1) and (2), effective 14 April 2023, while s 10(3) is retained. The original Act 116/1998 text is at GG 19537, printed p. 16; the substitution is at GG 45824, printed p. 52; commencement is under Proclamation R.117, GG 48419.

The s 10(1)(b) recipient defect was corrected: the statutory recipients are **the other party and the court**, not the clerk. The opposition rule is now versioned so the express ten-day procedure is not backdated before 14 April 2023. The model requires service of the s 10(1)(a) notice, opposition, written notice to both destinations within ten days, and grounds/facts.

The application is now linked to an issued final s 6 protection order, with applicant identity, other-party recipient and court recipient bound to the same order. Complainant and respondent application paths have positive regressions; wrong other-party recipient, wrong court recipient and interim-order targets are rejected.

The s 10(2) merits rule is versioned. Original text requires court-determined good cause and the complainant-only free-and-voluntary proviso. From 14 April 2023, material change and proper service on the respondent are additional cumulative conditions. The original version is not burdened retrospectively with those new conditions. Positive and negative boundary regressions cover 13/14 April 2023.

Source notes: `source/section-10-versioned-formalisation-2026-12-23.md`, `source/section-10-1b-opposition-notice-destinations-2026-12-23.md`, `source/section-10-exact-gazette-collation.md`. B2 AR-062–065 remain partial pending full source-unit and semantic audit.

**Verified code head:** `c0ea4bed8741c48aacd2fd7c77a5c356cfdd6170`. Exact-head full CI [51437413227](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/51437413227) passed, including executable model inventory.

## Section 10(3) — outcome notice recipient identity linkage (23 December 2026)

Added `Section10OutcomeNoticeRecipientLink` and `Section10OutcomeNoticeRecipientsLinkedCompliant` to `DomesticViolence/ProceedingsAndCosts.lean`. When a protection order is varied or set aside, the clerk's notices must be addressed to the complainant and respondent who are parties to that order; substituted recipients are rejected independently for each party. The duty remains conditional on the variation/set-aside outcome. Positive projection and negative mismatch theorems are included in the module.

Source note: `source/section-10-3-outcome-notice-recipient-link-2026-12-23.md`. B1 candidate source locator: `DVA:s-10:L1759:3`; exact hierarchy and primary-source version validation remain open. B2 AR-065 is marked partial. Code head: `cd2baa27e043281ff80f16e034dffe37adf6cd67`; exact-head full CI [51432161420](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/51432161420) passed, including executable model inventory.

## Section 11(2) — source-versioned publication scope (23 December 2026)

Act 14/2021 s 17 substitutes s 11(2), effective 14 April 2023. The original s 11(2)(b) allowed the court to restrict “further information”; the substituted wording removes “further” and extends the direction power to any information relating to proceedings. The absolute identity-publication prohibition remains separate, as does the bona fide non-identifying law-report exception. The model retains the interests-of-justice condition and requires a court satisfying the DVA court definition.

Added `Section11VersionedPublicationFacts`, `Section11VersionedPublicationProhibited`, and a versioned court-qualification link in `ProceedingsAndCosts.lean`. Regressions accept the original “further information” route, reject non-further information under the original version, accept it under the amended version, and preserve the non-identifying law-report exception.

Source note: `source/section-11-versioned-publication-formalisation-2026-12-23.md`. B2 AR-067 remains partial pending full source-unit/subunit review.

**Verified code head:** `9dff84b12aa4c29073d9dd7439a949e35c9211cc`. Exact-head full CI [51438255005](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/51438255005) passed, including full module build and executable model inventory.

## Section 13(2) — fee-charged trigger refinement (23 December 2026)

The earlier individual fee-bearing predicate treated an Act service plus lack of means as sufficient, without separately recording whether a fee was charged for that service. The model now adds `serviceFeeCharged` to `Section13ServiceFeeAssistanceFacts` and requires all three conditions—service under the Act, fee charged, and beneficiary lacks means—before State fee-bearing is required. The scheme-level obligation to cover both complainant and respondent classes remains distinct. Regressions cover no service, no fee charged and beneficiary with means. No monetary threshold or administrative means-test procedure is invented.

Primary source: Act 116/1998, GG 19537, printed p. 18. B1 candidate: `DVA:s-13:L1843:2`. Source note: `source/section-13-2-fee-charged-trigger-2026-12-23.md`. B2 AR-070 remains partial pending full source-unit/legal review.

**Verified code head:** `0a2f1202d5525ac32edeace4bbde762234ceafdd`. Exact-head full CI [51439291558](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/51439291558) passed, including full Lean build and executable model inventory.

## Section 15(2)(c)-(d) — typed U-076 cross-reference formalisation (23 December 2026)

The enacted s 15(2)(c)–(d) references remain literal. A separate typed map now distinguishes each s 15 cost-head description, its enacted s 5B subsection reference and the operation actually enacted in that s 5B subsection. It records the apparent s 15(2)(c) information-provision/s 5B(6) removal-operation mismatch and s 15(2)(d) removal/s 5B(7) respondent-notification mismatch. It also proves the s 15(2)(b) reference to s 5B(1)(b) matches the information-provision operation. No cross-reference is transposed and no intended correction is inferred.

Declarations: `Section15MandatoryCostHead`, `Section5BSubsectionReference`, `Section5BSubsectionOperation`, `Section15CostHeadLiteralCrossReference`, `Section15CostHeadDescribedOperation`, `Section5BSubsectionEnactedOperation`, `Section15CostHeadReferenceMatchesDescribedOperation`. Positive/negative source-map proofs and Verification examples added. Source record: `source/section-15-exact-gazette-collation.md`; U-076 remains open pending independent legal interpretation. The six s 15 B1 candidate units (s 15(1), s 15(2), and (a)–(d)) have also been checked against Act 14/2021 s 20, printed p. 54, with hierarchy, effective interval and legal-effect class recorded in `source/b1-nested-source-unit-register-2026-12-23.md`. This is a bounded B1 validation slice, not closure of the full 589-unit register.

**Verified code head:** `61acc0186521cf6ff40fbd6fa0b7c892c19b89e6`. Exact-head full CI [51440747392](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/51440747392) passed, including the executable model inventory.

## Section 14 — primary-source and unnumbered-unit validation (23 December 2026)

The unnumbered s 14 source unit is now mapped to Act 116/1998, GG 19537, printed p. 18, with principal Act commencement on 15 December 1999. The A1 manifest records no s 14 amendment operation in the mapped amendment corpus. The model retains a permissive entitlement for any party to DVA proceedings, links the represented-party identity to the proceeding and requires an explicit legal-representative qualification predicate. The DVA itself does not define “legal representative”; no closed class is invented. B1 candidate: `DVA:component:s-14`. B2 AR-071 remains partial pending authoritative qualification boundary and legal review.

Source note: `source/section-14-representation-identity-link.md`. The current verified code head `61acc0186521cf6ff40fbd6fa0b7c892c19b89e6` and exact-head full CI [51440747392](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/51440747392) include the s 14 identity/qualification regressions.

## Section 12(1)–(2) — source-versioned jurisdiction (23 December 2026)

Act 14/2021 s 18 substitutes s 12(1) and (2), effective 14 April 2023; s 12(3) remains the original nationwide-enforceability rule. The versioned model distinguishes the original gateways (residence, business, employment and cause of action; no study) from the substituted gateways (study added for both parties). It also preserves the original no-specific-minimum-period rule for complainant connections only, then extends it to respondent connections from 14 April 2023. No minimum duration has been invented. Regressions cover original study exclusion, amended study inclusion, and the historical/current no-minimum-period scope.

B1 candidates for s 12(1)–(3) have been checked against Act 116/1998, GG 19537, p. 16 and Act 14/2021 s 18, GG 45824, p. 54. Exact hierarchy, locators, effective interval and legal-effect classes are recorded in the B1 register. Source note: `source/section-12-versioned-jurisdiction-formalisation-2026-12-23.md`. B2 AR-068 remains partial pending full semantic review.

**Verified code head:** `94f1069d160de1b1c88b0107d0effa644dac8caa`. Exact-head full CI [51442828612](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/51442828612) passed, including executable model inventory.

## Section 16 — source-versioned appeal/review references (23 December 2026)

The original s 16 incorporated the Magistrates' Courts Act 1944 and Supreme Court Act 1959. Act 14/2021 s 21 substitutes the Superior Courts Act 2013 reference while retaining the Magistrates' Courts Act reference, effective 14 April 2023. Added `Section16VersionedAppealReviewFacts` and `Section16VersionedExternalProcedureInterface`; the historical and current reference sets are distinguished without importing external procedural rules. B1 candidate `DVA:component:s-16` is validated as an unnumbered section body against Act 116/1998 p.18 and Act14/2021 s21 p.54. B2 AR-074 remains partial pending full source/semantic review.

Source note: `source/section-16-versioned-appeal-review-formalisation-2026-12-23.md`.

**Verified code head:** `1661711995bbfad18b9e13a5e68b38e6a8be27cf`. Exact-head full CI [51443625486](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/51443625486) passed, including executable model inventory.

## Section 17(1)(d) — temporal document-route refinement (23 December 2026)

The current Act 15/2023 model previously represented affidavit and declaration routes but did not constrain the declaration route by its 3 April 2024 commencement date. Added `Section17EffectiveDate`, `LegalDateBefore`, `LegalDateOnOrAfter` and `Section17FalseStatementVersionedOffenceCommitted` in `DomesticViolence/Offences.lean`. The versioned rule covers the Act 14/2021 affidavit-only version from 14 April 2023, then admits the declaration route only from 3 April 2024. Material falsity and wilfulness remain cumulative. The interface expressly does not purport to restate the original pre-14-April-2023 paragraph.

Regressions cover the 14 April 2023 affidavit route, rejection of declaration-only conduct on 2 April 2024, acceptance of the declaration route on 3 April 2024, and exclusion of the pre-Act-14 interval from this bounded version model. Source note: `source/section-17-1d-versioned-document-route-2026-12-23.md`. B2 AR-078 is now marked partial rather than complete pending exact B1 source-unit validation and the original historical version audit.

**Code head:** `229abc06062708004832e805651aef015d8a81b0`. Exact-head workflow [51431760701](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/51431760701) completed successfully, including pinned Lean toolchain, whitespace validation, proof-hole scan, Lake resolution, full formalisation build and executable model inventory. Earlier failed CI attempts are retained as genuine proof/debug history, not counted as passes.


**Audit records:** [Completion specification](COMPLETION_SPECIFICATION.md) · [Unresolved issues](UNRESOLVED_ISSUES.md) · [Decisions](DECISIONS.md) · [Traceability](TRACEABILITY.md)


**Latest completed Lean CI evidence:** the documentation update at commit `a122a8e8963aded55b117e95ac629d6a6950d0f7` passed the pinned Lean toolchain, whitespace gate, proof-hole scan, aggregate build and model inventory in [run 51020696911](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/51020696911). The subsequent assistant-progress documentation changes do not alter Lean code. The latest ledger commit `9ae70e6026a5029d67ba626c9213da35b4af86de` passed the Lean formalisation workflow in [run 51021378993](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/51021378993).


**PARTIALLY COMPLETE**

The repository is not legally or semantically complete. Recent changes add dedicated Lean modules for sections 4–17, section 6A governance, sections 19 and 21, Schedule amendments, selected National Instruction duties and core prescribed-form inventories; a static proof-hole scan found no admitted proofs or axioms. The full statutory text, all prescribed forms, all directives and every operative rule have not yet been formally verified.

## A5 definition-to-consumer increment — section 7 communication prohibition (23 December 2026)

Linked the two s 1 communication definitions to the alternatives in s 7(1)(gA). The electronic-communication route consumes `IsDvaElectronicCommunication`; the general communication route consumes `IsDvaCommunication`, preserving its exclusion of electronic communications. The protection order must specify the communication and the identity token must match the evidence. Regressions accept both routes and reject an unspecified item, mismatched identity, electronic content misclassified as general communication and evidence attached to a different s 7 prohibition. Source mapping: `source/section-1-communication-definition-section-7-consumer-link.md`.

**Code commits:** `7026d5d4e94778a4bed5e587af84b7f6f00c9e4c` (model) and `05792992103152b655c55ac837314307dd71b885` (regressions), committed directly to `main`. Exact-head Lean CI passed in [run 51367606350](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/51367606350) for regression commit `05792992103152b655c55ac837314307dd71b885`. Pinned Lean 4.19.0 installation, whitespace validation, proof-hole scan, Lake resolution, full formalisation build and executable model inventory all passed. This is a narrow A5 link, not closure of the 52-term audit, A1/A2 or A3.

## A5 definition-to-consumer increment — weapon custody (23 December 2026)

Linked the section 1(1) “weapon” definition to DVA ss 9(2)–(3). The model maps all six FCA-referenced paragraph (a) categories to the SAPS-retention/evidentiary-referral route and the paragraph (b) residual-object category to the distinct marking/court-period custody route. The new link requires a qualifying definition assessment, the same weapon identity on definition and custody records, and the correct statutory custody class. Positive regressions cover both routes; negative regressions reject a failed FCA qualification, mismatched item identity and incorrect paragraph-to-custody mapping. The exact source correspondence is documented in `source/section-1-weapon-definition-section-9-consumer-link.md`, with traceability, checklist and README updates.

**Code commits:** `0e9c3131f396149f5a337451698183c006122311` (model) and `740fe15b37cf8b8bde154da9e3bf03579b4a4d96` (regressions). Both were committed directly to `main`; no branch or PR was created. Exact-head Lean CI passed in [run 51359391528](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/51359391528) for regression commit `740fe15b37cf8b8bde154da9e3bf03579b4a4d96`, including pinned Lean 4.19.0 installation, whitespace and proof-hole checks, the full formalisation build and executable model inventory. This is technical verification only, not legal correctness or statutory completeness. A5 remains partial; A1/A2 and the s 6A commencement qualification remain open.

## A1 source-collation increment — section 3A (20 December 2026)

Created `source/section-3a-exact-gazette-collation.md` and linked it from the Act 14 sections 3–8 audit and A1 master ledger. Act 14 of 2021 s 6 inserts DVA s 3A after s 3; the original Act has no predecessor s 3A. The complete inserted wording was checked against the official Gazette text and printed page 22 image, then compared with the current working transcription. No discrepancy was identified. The 14 April 2023 commencement and narrow Criminal Procedure Act s 26 cross-reference are recorded. This is a source/documentation-only increment: no Lean code or tests changed. A1 and independent South African legal review remain open. The latest commit requires its own exact-head CI run; no CI result is claimed here.

## A1 source-collation increment — sections 2A and 2B (20 December 2026)

Created `source/sections-2a-2b-exact-gazette-collation.md` and linked it from the Act 14 sections 3–8 audit and A1 master ledger. Act 14 of 2021 s 4 inserts both provisions after DVA s 2. The complete text was checked against the official Gazette and printed pages 18 and 20, then compared with the current transcription. One discrepancy was found and corrected: the transcription omitted the full stop after “offence” in s 2B(4). No other discrepancy was identified. The collation preserves the distinct functionary and adult reporting regimes, including s 2A's mandatory risk assessment and s 2B's offence boundary. No Lean code or tests changed. A1 and independent South African legal review remain open. A new exact-head CI run is required after these documentation/source changes; no CI result is claimed here.


## Assistant benchmark increment — expected-answer rubric contract (22 December 2026)

Added `assistant/benchmarks/domestic-violence-answer-rubric-v0.1.json` and its JSON Schema. The contract links all 400 canonical question IDs to 20 reusable category-level legal-route profiles. Each profile specifies provisional statutory anchors, a route-selection rule, essential answer behaviour, prohibited shortcuts and clarification/escalation conditions. The contract also defines seven weighted scoring dimensions and critical-failure gates. The question corpus itself was not altered.

**Verification and maturity:** 400/400 IDs are mapped exactly once; 20/20 category profiles exist; the rubric remains explicitly `engineering_draft_legal_review_required`. Every case is marked `question_specific_review: required`, and every profile is marked as not reviewed by a South African legal practitioner. This is a structured evaluation contract, not a 400-answer gold set. No model-response scoring or legal-correctness claim is made.

**Currentness correction:** the research pass identified GN R.7372, GG 54519 (17 April 2026), an amendment to regulation 1 inserting the definition of “sign”/“signed”, including intended initial/name signatures and advanced electronic signatures under ECTA. GN R.5966, GG 52228 (7 March 2025), also remains material to regulation 7 and Forms 6/6A, including non-service of Form 6A personal information on the respondent. Both official notices are now recorded in the rubric's legal-currentness register and benchmark README. The Act consolidation source is updated to 3 April 2024; it must not be mistaken for a consolidated 2026 Act/regulations publication.

**Outstanding next work:** question-by-question review of all 400 cases; subsection-level authority verification; resolve external-statute interfaces; validate current directives, forms and commencement status; add a deterministic rubric/schema validator and a benchmark runner only after the expected-answer contract has been reviewed. Independent South African legal review remains a release gate.

## Benchmark validation increment (22 December 2026)

Added `assistant/benchmarks/validate_benchmark.py`, a standard-library-only structural validator for the 400-question corpus and answer-rubric contract. It checks sequential/unique canonical IDs, duplicate question text, 20×20 category balance, one-to-one case mapping, profile/category correspondence, explicit legal-review gates, scoring weights totalling 100 and fixed-count schema constraints. The README now documents the invocation. A parallel read-back validation against the committed GitHub contents confirmed 400/400 question IDs covered exactly once, 20 profiles referenced, no missing profile references, 100 scoring points and all cases still flagged for individual review.

The validator has not yet been wired into CI or executed from a clean local checkout in this work increment. It is structural only and expressly does not validate legal correctness or implement the full JSON Schema specification. CI integration and a question-by-question answer-key review remain open.

## Verified completed changes

| R.3282 section 18A directive formalisation | All nine numbered directives transcribed and mapped to typed duty/condition structures. Issuer and Gazette publication are separate from the unverified prior parliamentary-submission condition required before effect. | `DomesticViolence/ClerkDirectives.lean`; `source/section-18a-r3282-clerk-directives.md`; exact-code CI passed, including dedicated positive/negative R.3282 regressions, in run [50474786012](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/50474786012) |

| R.7372 (2026) regulation 1 “sign” definition | Official Gazette text captured; initial/name intention and ECTA advanced-signature routes remain distinct; negative regression rejects an unintended mark. Source/model limits are documented. | `source/regulation-7372-2026-signature-definition.md`; `DomesticViolence/Regulations.lean`; exact-code CI passed in run [50473979406](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/50473979406) |

| Work item | Result | Evidence |
|---|---|---|
| Child application without parental consent | Implemented for an applicant under 18 or a person applying on behalf of a complainant under 18; age and representation facts are explicit inputs. | DomesticViolence/Model.lean; positive proofs and regression examples |
| Representative application consent | Added section 4(3) eligibility: functionary or materially interested applicant, with written consent unless the child/best-interests or inability-to-consent exception applies. | DomesticViolence/Model.lean; regression projections |
| National enforceability | Replaced unconditional True with the requirement that the protection order has been issued; separate from local jurisdiction. | DomesticViolence/Model.lean; section 12(3) proof |
| Domestic-relationship routes | Replaced the all-routes tautology with an explicit list of the six statutory routes and membership predicate; added route-specific facts and the close-relationship/shared-residence condition. | DomesticViolence/Definitions.lean; regression theorem |
| Regulation 1 original-document rule | Replaced unconditional True with an inductive relation enumerating the six concrete source categories corresponding to the four regulatory limbs. | DomesticViolence/Regulations.lean |
| R.7372 (2026) signature definition | Added signature categories and signature-intention condition for an initial/name mark; advanced electronic signature is separately identified. | DomesticViolence/Regulations.lean; official source record |
| 2025 Form 6A amendment metadata | Removed fake Prop := True amendment fields and the vacuous proof. Privacy is tested against actual handling facts. | DomesticViolence/Regulations.lean; DomesticViolence/Verification.lean |
| Form 6A field-level schema | Added a 53-entry field inventory grouped by complainant, representative, consent/capacity, affected persons, witnesses and execution/certification. | DomesticViolence/Regulations.lean; official J480 PDF; Verification.lean |
| R.3281 ECSP tariff | Modelled three distinct tariff events at R150 each, inclusive of VAT, effective from 14 April 2023. | DomesticViolence/Instruments.lean; official Justice Gazette PDF |
| R.3282 section 18A directives | Added 11 duty clusters and typed conjunctive models for training, court resources, after-hours rosters, form assistance, confidentiality and service discipline. | DomesticViolence/Instruments.lean; official Justice Gazette PDF |
| R.3283 weapon value determination | Modelled the R200 value threshold as a dated determination and linked the low-value forfeiture limb to the court's opinion and numeric comparison. | DomesticViolence/Sanctions.lean; DomesticViolence/Instruments.lean; official Justice Gazette PDF |
| R.3364 National Instruction 7 revision | Added official source links, V04.00 / Consolidation Notice 06 of 2023 metadata, effective date, 57-page/21-topic index and selected incident-response duties. | DomesticViolence/Instruments.lean; official gov.za and SAPS copies |
| Guarded case-stage transitions | Replaced the unguarded stage graph with transition evidence predicates; added direct application, separate no-interim notice service, interim/final enforcement and eligibility-gated final-order transitions. | DomesticViolence/Procedure.lean; transition theorems |
| Section 19A calendar deadlines | Added source-anchored assent, twelve-month submission and end-of-following-month failure-report dates, and separated deadline compliance from later instrument validity. | Sanctions.lean; Verification.lean; Act 14 of 2021 s 26 |
| False declaration offence | Added exact section 17(1)(d) elements after Act 15 of 2023: qualifying affidavit or application declaration, wilfulness and materiality; separated subsections 17(1)(b), (c) and (d) in the whole-Act catalogue. | Model.lean; WholeAct.lean; Verification.lean; Gazette 50430 |
| Section 18(5) parliamentary reporting | Corrected the six-month first-submission deadline to 15 June 2000 (six months after the principal Act commenced on 15 December 1999); Act 14 of 2021 did not amend the commencement wording in s 18(5)(a)–(b) or reset that historical date. The six-monthly Secretariat/SAPS reporting cadence and required report contents remain separately modelled. Actual first submissions and recurring reports still require verification. Full explanation: `source/section18-reporting-obligations.md`. | Instruments.lean; Verification.lean; Act 14 of 2021 s 23 |
| Section 18(2) prosecution policy | Recorded the Minister's 3 December 2025 statement that National Policy Directives for prosecutors were tabled; kept distinct from section 18A and 18B directives. Full instrument still required. | Official Justice parliamentary oral-reply statement; source/instruments/2023-2026-instruments.md |
| Section 18B enabling requirements | Modelled all five participating Directors-General, consultation and publication/submission conditions, and nine required subject areas; actual departmental directives remain unresolved. | DomesticViolence/Institutions.lean; DomesticViolence/Instruments.lean; Verification.lean |
| ECT Act dependency | Added the Electronic Communications and Transactions Act 25 of 2002 to the external dependency register because R.7372 incorporates its advanced electronic signature definition. | DomesticViolence/WholeAct.lean |
| Documentation | Added instrument source record and clarified that rule/form registers do not establish semantic completeness. | source/instruments/2023-2026-instruments.md; docs/FORMALISATION.md |

## CI evidence

The pinned Lean 4.19.0 build and executable passed on the following runs:

- 50392608375
- 50392624240
- 50392629650
- 50392657545
- 50392666065
- 50392709745
- 50392722126
- 50392762644

Two intermediate runs failed and were corrected: 50392710360 failed because an earlier revision duplicated the R.3283 threshold declarations; 50393669112 failed because the first Form 6A field-count assertion expected 41 while the initial source inventory contained 40 entries. That initial inventory was later expanded against the official 12-page J480 PDF to 53 entries, including certificate subfields and repeatable groups; subsequent CI runs are the verification gate for the expanded schema. Do not treat either failed intermediate commit as the current build result.

No open GitHub issues were present at the latest repository audit.

## Repository-wide static scan

At the latest scanned main tree (12 Lean modules), a text scan found no `sorry`, `admit`, `axiom`, `by trivial`, or `:= True` / `: Prop := True` placeholder matches. The only remaining `True` token is used as a witness in a contradiction proof; another occurrence is in a documentation comment. This is a useful proof-hole check, not a complete semantic-vacuity audit: the latter remains open.

## Outstanding work

| ID | Status | Remaining work |
|---|---|---|
| SRC-001 | Open — critical | Reconcile every provision of the Act and Schedule against official primary texts, including all amendment instructions and the 3 April 2024 consolidation. |
| SRC-002 | Open — critical | Re-run a complete current proclamation search for section 6A and archive the results. The 2023 proclamation excludes section 6A; official material located through December 2025 still describes it as not commenced, but a complete 2026 proclamation search must be recorded. |
| REG-001 | Partially complete | R.7372 is modelled at the signature-definition level. Complete the consolidated regulation source and assess ECT Act requirements, including the limits of this abstraction. |
| REG-002 | Partially complete | R.3364 and the revised National Instruction are located; formalise all operative paragraphs of the 57-page instruction, not just its metadata and selected incident-response duties. |
| REG-003 | Partially complete | R.3282 is located and key duty clusters are modelled. Complete paragraph-level semantics, staffing/roster details, disciplinary consequences and all qualifications. |
| REG-004 | Partially complete | R.3283 and R200 are modelled. Verify whether any later value determination exists and record full source-search evidence. |
| REG-005 | Partially complete | R.3281 and its three R150 tariffs are modelled. Verify whether any later tariff instrument or amendment exists. |
| REG-006 | Partially modelled; critical | Section 18B statutory issuance conditions and nine required subject areas are modelled, including all seven Cabinet portfolios requiring consultation, each of the three additional statutory consultees, all five participating Directors-General, and a coverage predicate requiring every listed subject in the actual directive text. Locate and model the actual departmental directives for all five departments. The DBE Annual Report 2024/25 records DG approval of draft directives; the 27 March 2026 National Assembly question paper asks whether directives were tabled. Neither source proves Gazette publication or commencement. |
| REG-007 | Partially modelled; high | Section 19A now has explicit 25 January 2023 submission and 28 February 2023 failure-report dates, calculated from assent on 25 January 2022 (the Act and s 19A commenced on publication on 28 January 2022), with separate late-completion validity semantics and distinct responsible offices for section 18A directives, the five section 18B issuing offices and section 19 regulations. Actual department-by-department and Ministerial reports remain unverified; locate parliamentary records and any later intervals. |
| FORM-001 | Partially complete; critical | Form 6A now has a 53-entry field-level inventory. Produce current field-level schemas for all other prescribed forms and verify the Form 6A field list against every official PDF page. |
| FORM-002 | Partially complete | Form 6A non-service invariant is modelled. Complete form field mapping, information-flow paths, and any sourced disclosure exceptions. |
| SEM-001 | Partially implemented; review pending | Sections 4(3) and 4(4) representative consent and child routes now have predicates. Complete cross-check of every capacity, form and procedural pathway in section 4(1)–(7). |
| SEM-002 | Implemented; review pending | National enforceability is tied to issuance; review interaction with service, recognition, execution and order effect. |
| SEM-003 | Implemented; review pending | Six statutory relationship routes are enumerated; formalise factual predicates for each route, including close-relationship evaluation and shared residence. |
| SEM-004 | Implemented; review pending | Original-document categories and signature definition are modelled; review source wording and separate evidential authenticity, integrity and authority. |
| SEM-005 | Open — critical | Complete repository-wide audit of all remaining True, trivial, axioms, vacuous implications, unused fields and assumptions. The four known placeholders were corrected, but the full audit is not closed. |
| ACT-001 | Open — critical | Convert all 93 descriptive rule records into substantive semantics or classify each accurately. |
| ACT-002 | Open — critical | Complete subsection/paragraph-level dispositions for sections 1–22, inserted sections, provisos and exceptions. |
| ACT-003 | Open — high | Formalise the four Schedule amendment groups and verify the amended external enactments. |
| EXT-001 | Partially complete | ECT Act dependency added. Review all 25 dependencies and newly discovered cross-references; build versioned interfaces. |
| ONT-001 | Open — high | Complete ontology audit and provision-to-concept crosswalk. |
| PROC-001 | Open — high | Verify every procedure, remedy, deadline, threshold and consequence against primary sources; add negative and boundary tests. |
| SAN-001 | Partially complete | R.3283 threshold is now modelled. Re-audit all penalty profiles, offence classes and dangerous-weapon consequences against current law. |
| TRACE-001 | Open — critical | Implement machine-checkable bidirectional source-to-Lean traceability. |
| VERIFY-001 | Partially complete | New regression proofs pass. Add substantive negative, boundary and adversarial tests for every material route; audit theorem non-vacuity. |
| DOC-001 | Partially complete | README and formalisation guide now state the partial status. Reconcile all remaining public claims after each workstream. |
| DOC-002 | In progress | Maintain this ledger, instrument source register, decisions log and unresolved-issues register. |
| CI-001 | Partially complete | Pinned Lean build and executable pass. Add deterministic source/traceability checks and improve CI output for statutory coverage. |

## Source status and interpretive boundaries

- Judicial Matters Amendment Act 15 of 2023, GG 50430 (3 April 2024), section 19, substitutes DVA section 17(1)(d) to include declarations relating to any application under the Act, alongside the specified section 8(4)(a) affidavit. This is now modelled with separate wilfulness and materiality elements. Official text: https://www.justice.gov.za/legislation/acts/2023-015-Judicial-Matters-Amendment-Act.pdf.

- The base Act transcription remains updated to 3 April 2024. The 2024 Judicial Matters Amendment section 17(1)(d) correction is now formally modelled and source-recorded; the 2026 R.7372 regulatory amendment is separately modelled. Existing section-level and targeted primary-source audits are the accepted verification basis; no exhaustive transcription exercise is planned.
- Section 6A commencement remains unresolved. The official Act text continues to mark it as pending proclamation; the Minister's 3 December 2025 parliamentary reply expressly says the 2021 Amendment Act remains in force except section 6A. A 29 September 2026 Justice speech broadly says the Amendment Act has been operationalised, but does not identify a section 6A proclamation or Gazette number. No official proclamation bringing section 6A into force was located in the 18 December 2026 source search. Do not infer commencement from the broad speech; verify an actual Gazette proclamation before changing the model.
- R.3281, R.3282 and R.3283 are available as official Justice Department Gazette PDFs:
- https://www.justice.gov.za/legislation/notices/2023/20230414-gg48419rg11571gon3281-DVAA-Tarrifs-ECSP.pdf
- https://www.justice.gov.za/legislation/notices/2023/20230414-gg48419rg11571gon3282-DVAA-Directives-S18A.pdf
- https://www.justice.gov.za/legislation/notices/2023/20230414-gg48419rg11571gon3283-DVAA-ValueOfWeapon.pdf
- R.3364 and the revised National Instruction are available from official government/SAPS sources:
- https://www.gov.za/sites/default/files/gcis_document/202305/48517gon3364.pdf
- https://www.gov.za/sites/default/files/gcis_document/202305/domesticviolence7-1999.pdf
- https://www.saps.gov.za/resource_centre/policies/ni-1999-dv.pdf
- R.7372 is available from the official Government of South Africa notice page and PDF:
- https://www.gov.za/documents/notices/domestic-violence-act-domestic-violence-regulations-2022-amendment-17-apr-2026
- https://www.gov.za/sites/default/files/gcis_document/202604/54519rg11932gon7372.pdf

## Completion rule

Do not report the project as complete until every critical item is closed with source, code, proof/test and documentation evidence. The green CI runs above establish that the current Lean code compiles and the inventory executable runs; they do not establish full legal-source currency, complete statutory semantics or legal-review approval. 

## Additional source-currency work — 19 December 2026

A targeted official-source refresh is recorded in [SOURCE_CURRENCY_AUDIT_2026-12-19.md](../source/SOURCE_CURRENCY_AUDIT_2026-12-19.md). It identified Proclamation 199 of 2024 (GG 51368, 11 October 2024), transferring administration and statutory powers/functions for the Act to the Minister of Justice and Constitutional Development. The instrument is now recorded in the delegated-instrument register. A typed effective-dated model of that transfer remains open.

The Department of Justice forms index was also checked. It distinguishes Forms 1–6 from a selected set issued by court officials; it does not support treating all numbers 1–42 as applicant-completed forms. Form modelling must begin with the actual extant forms and their issuer/recipient/stage classifications.

The targeted review found no later section 6A commencement proclamation or DVA Regulations amendment beyond R.7372, but this is not a complete Gazette-by-Gazette search and does not close source currency.


### 19 December 2026 — ministerial responsibility and current forms index

- Added [source/SOURCE_CURRENCY_AUDIT_2026-12-19.md](../source/SOURCE_CURRENCY_AUDIT_2026-12-19.md), recording a targeted official-source review of Proclamation 199 of 2024, section 6A commencement, the Regulations amendment chain and the current Justice Department forms index.
- Added Proclamation 199 of 2024 (GG 51368, 11 October 2024) to the delegated-instrument source register. It transfers administration and statutory ministerial powers/functions for the Act to the Minister of Justice and Constitutional Development, effective from the President's assumption of office on 19 June 2024. It is not a substantive amendment to the Act.
- Added a typed, effective-dated responsibility history in `DomesticViolence/Institutions.lean`, distinguishing the immediately pre-transfer office from the post-transfer office. The pre-transfer interval intentionally has no inferred start date. Added kernel-checked inventory and post-transfer identity examples in `DomesticViolence/Verification.lean`.
- Checked the current Justice Department forms index. It distinguishes Forms 1–6 from selected forms issued by court officials. This corrects the assumption that all integers 1–42 should be modelled as applicant-completed forms. U-021 records the need to classify the actual extant forms before field-level modelling.
- Added U-020 and U-021 to the unresolved issues register. Updated the README and traceability status.
- **CI:** run 50405441109 passed on the initial ministerial-responsibility model commit. Runs for the subsequent correction/test commits are still in progress/queued at the time of this ledger update; do not treat them as green until GitHub reports success.
- **Status remains PARTIALLY COMPLETE.** The source audit is targeted, not a complete Gazette review. Section 18B directives, section 19A reports, full source reconciliation, remaining form schemas, full National Instruction semantics, the 93-rule semantic conversion, complete traceability and independent legal review remain open.


## Additional verified work — 19 December 2026

| Work item | Result | Evidence |
|---|---|---|
| Proclamation 199 ministerial transfer | Replaced string-only date reasoning with a typed calendar date and executable portfolio selector. The model distinguishes the pre-transfer day, the effective date (19 June 2024), and a current post-transfer date. The Gazette publication date is not misused as the effective date. | `DomesticViolence/Institutions.lean`; `DomesticViolence/Verification.lean`; Proclamation 199 of 2024, GG 51368 |
| Prescribed-form availability | Added three administrative classes: 19 public-facing forms, 23 court-official-issued forms, and Form 6A as an office-use-only attachment. Every one of the 43 inventory entries is assigned a class and a compile-time regression checks the complete classification. | `DomesticViolence/Regulations.lean`; `DomesticViolence/Verification.lean`; `source/forms-index-2026-12-19.md`; official Justice forms index |
| Source records | Added a dated form-index source record with the distinction between legal prescription in the Gazette Annexure and administrative availability on the Justice website. | `source/forms-index-2026-12-19.md` |

The two work items above are **partially resolved**, not closed: later ministerial transfers still require review, and form recipients/stages/service paths plus field-level schemas remain outstanding. CI status for the latest three Lean commits must be checked separately; this ledger does not infer a passing run from a successful GitHub write.


## Verification record — 19 December 2026 follow-up

- Latest code commit in this pass: [b4747e20334c93cff5f949b2c593c65d889fb542](https://github.com/zharia/legal-za-domestic-violence-act/commit/b4747e20334c93cff5f949b2c593c65d889fb542).
- Preceding implementation commits: [dea163586c65139a9e91b1b6f034c4bdd1309b26](https://github.com/zharia/legal-za-domestic-violence-act/commit/dea163586c65139a9e91b1b6f034c4bdd1309b26), [aca5d3f2dc23adb46b70178bb14720e3cb9b3b39](https://github.com/zharia/legal-za-domestic-violence-act/commit/aca5d3f2dc23adb46b70178bb14720e3cb9b3b39), [aac821f440c098fe82b055465df54f53042a4743](https://github.com/zharia/legal-za-domestic-violence-act/commit/aac821f440c098fe82b055465df54f53042a4743).
- GitHub's commit workflow-run and combined-status lookups returned no run/status records for the latest code commit. The changes are therefore **not claimed CI-verified** in this ledger. The earlier successful run 50405441109 predates this follow-up.
- A local build was not possible in this execution environment because outbound access to GitHub was unavailable and no repository checkout was mounted. The code remains subject to the next successful pinned-toolchain CI run.

This verification limitation is not waived by the earlier green build.


## Controlling outstanding work checklist — 19 December 2026

The complete itemised checklist is now committed at [OUTSTANDING_WORK_CHECKLIST.md](OUTSTANDING_WORK_CHECKLIST.md). It decomposes the remaining scope into primary legislation and commencement (A1–A5), operative statutory semantics (B1–B10), delegated instruments (C1–C11), forms and information flows (D1–D6), external enactments (E1–E4), and verification/governance (F1–F9). Each item has an explicit closure standard. No item has been marked closed by virtue of inventory presence or successful compilation.

New source record: [National Instruction 7/1999 — R.3364](../source/national-instruction-7-1999-r3364.md). The official R.3364 notice and full V04.00 instruction URLs, effective date, version, length and contents index are recorded. Paragraph-level modelling remains open.

Fresh source check:
- The official Justice forms index was fetched again on 19 December 2026. It confirms 19 public-facing forms (Forms 1–9, 11, 18, 19, 21, 24, 26, 34, 35, 38 and 41) and 23 forms issued by court officials; Form 6 is marked updated 7 March 2025. Form 6A remains a separate office-use-only attachment under R.5966.
- Official Justice and Government Gazette records confirm R.7372 (GG 54519, 17 April 2026) amended the Regulations definition of “sign”. The current source record remains to be checked for exact text and ECTA qualification in the formal model.
- The Government-hosted R.3364 notice and full National Instruction confirm V04.00, effective 24 April 2023, 57 pages. This verifies source metadata, not paragraph-level semantic completion.

**Verification:** these additions are documentation/source records only. GitHub Actions run [50405754494](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/50405754494) completed successfully for exact code commit `b4747e20334c93cff5f949b2c593c65d889fb542` (workflow run 96). This verifies the pinned Lean build and executable smoke test for that code commit. Documentation-only commits after it do not change Lean source. This CI result does not establish legal completeness, semantic adequacy or independent legal review.


### National Instruction contents-index milestone

The complete 21-topic contents index for National Instruction 7/1999 V04.00 is now encoded in `DomesticViolence/Instruments.lean`, with a compile-time count and a theorem that the index agrees with the instrument metadata. `DomesticViolence/Verification.lean` includes regression examples and `Main.lean` reports the topic count. The source record now distinguishes this complete contents index from the still-open paragraph-level formalisation. This closes only the topic-indexing subtask of C8, not C8 itself.


### CI verification — 19 December 2026

The National Instruction 21-topic index implementation is verified by GitHub Actions run [50406169101](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/50406169101), workflow run 99, for exact code commit [644691809073ffa08a708f1807c2a16b92a9a2fc](https://github.com/zharia/legal-za-domestic-violence-act/commit/644691809073ffa08a708f1807c2a16b92a9a2fc). The build job completed successfully: pinned Lean toolchain installation, Lake workspace resolution, formalisation build and executable inventory all passed. This supersedes the earlier pending status for that commit. It verifies compilation and the inventory smoke test only; it does not close the legal-semantic, source-coverage or independent-review items in the controlling checklist.


## Additional implementation — section 18 prosecutorial safeguards (19 December 2026)

- Added `DomesticViolence/Prosecution.lean` and imported it into the library.
- Formalised the section 18(1) protected classes, aggravating alternatives, refusal/withdrawal actions, and DPP authorisation route.
- Corrected the statutory scope distinction: the section 17(1)(a) contravention limb is independently protected; the grievous-bodily-harm/dangerous-wound/weapon-threat alternatives qualify the other-offence-against-a-person-in-a-domestic-relationship limb.
- Added regression theorems for refusal and withdrawal authorisation and for the distinction between continuing a prosecution and refusing/withdrawing it.
- Added `source/prosecutorial-directives-and-18b-status-2026-12-19.md` recording the official source evidence and evidentiary limitations for Part 28 prosecutorial directives and section 18B departmental directives.
- The Minister's official December 2025 statements say the National Policy Directives on Domestic Violence had been tabled and identify Part 28. The Basic Education 2024/25 Annual Report records approval of draft section 18B directives. Neither item supplies the complete final operative instruments. The actual Part 28 text and five final section 18B Gazette instruments remain open.

**CI status:** no workflow run or combined status was returned for the section 18 implementation commits at the time of this update. The new Lean module must not be described as CI-verified until the exact commit has a successful run. The independent legal review remains outstanding.


### Section 18 CI checkpoint — 19 December 2026

GitHub Actions run [50406620751](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/50406620751) (run 104) completed successfully for code commit [3668d33470893fa4963f473b7083572096593210](https://github.com/zharia/legal-za-domestic-violence-act/commit/3668d33470893fa4963f473b7083572096593210). Pinned toolchain installation, Lake resolution, Lean build and executable inventory all passed. This verifies the section 18 model as of that commit.

A subsequent commit [f7626ca86deae16a497f7ff26ceda6db369f96e5](https://github.com/zharia/legal-za-domestic-violence-act/commit/f7626ca86deae16a497f7ff26ceda6db369f96e5) adds further section 18 scope regression examples. Its run [50406698768](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/50406698768) has completed the Lean build successfully; the executable inventory step is still running at this ledger update. Do not treat that later run as fully green until it completes.


The regression-test commit [f7626ca86deae16a497f7ff26ceda6db369f96e5](https://github.com/zharia/legal-za-domestic-violence-act/commit/f7626ca86deae16a497f7ff26ceda6db369f96e5) passed GitHub Actions run [50406698768](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/50406698768), run 105. **Qualification discovered on subsequent audit:** the workflow's executable entry point imported only `DomesticViolence.Instruments`; therefore that run did not compile the newly added `DomesticViolence.Prosecution` module or the regression suite. It must not be cited as verification of the section 18 additions.

A further section 18(2) increment now models the NDPP's duty to determine prosecution policy and issue directives after consultation with the Minister and the Directors of Public Prosecutions. Regression theorems assert the two consultation stages, policy determination, issuance and subject scope. Code commit [723ed75be54dda7e23a1dca3b1b1797abc59922b](https://github.com/zharia/legal-za-domestic-violence-act/commit/723ed75be54dda7e23a1dca3b1b1797abc59922b) is awaiting its own exact-commit CI result at this update. The actual Part 28 directive remains unmodelled pending acquisition of its text.


### CI dependency-graph correction — 19 December 2026

A review of the actual run-105 build log exposed a coverage defect in CI: `Main.lean` imported only `DomesticViolence.Instruments`, so the executable's dependency graph omitted the aggregate library and the regression module. The previous green build therefore did not verify every Lean module or the examples in `DomesticViolence/Verification.lean`.

Corrected the build graph:
- `DomesticViolence.lean` now aggregates all implementation modules, including `DomesticViolence.Prosecution`, without importing the regression module back into the aggregate.
- `Main.lean` imports both the aggregate and `DomesticViolence.Verification`, so the CI build compiles the full model and all regression examples before running the inventory.
- Exact code commit: [06551447c66aadf5d0cfe8752574eee81852f53c](https://github.com/zharia/legal-za-domestic-violence-act/commit/06551447c66aadf5d0cfe8752574eee81852f53c). Its full-graph CI run is pending at the time of this update. No claim of full-suite verification is made until it passes.


### Full-graph CI failure and correction — 19 December 2026

Run [50406928123](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/50406928123) (run 109) exposed compile errors that earlier CI had not reached because the module was outside the executable dependency graph. The full aggregate now compiled far enough to surface:
- the continuation-action proof needed explicit constructor-equality elimination;
- the section 18(2) coverage theorem had one excess conjunction projection;
- regression calls still supplied an obsolete qualification argument after the proof signature was simplified.

These have been corrected in `DomesticViolence/Prosecution.lean` and `DomesticViolence/Verification.lean`, with code commits [7a256f3](https://github.com/zharia/legal-za-domestic-violence-act/commit/7a256f3f59f9a17ba09ac6352f5ea29f423ace7d) and [7757877](https://github.com/zharia/legal-za-domestic-violence-act/commit/7757877715865fd5dfe7b03a3041a89958cb13a4). The next exact-commit CI run must pass before this implementation is accepted. The failed run is retained as evidence that the full dependency graph is now being exercised.


The first attempted repair commits did not contain all intended proof changes: run [50407049294](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/50407049294) (run 111) reproduced the same compiler errors. The actual corrections are now committed in [50131574658f6cacdb7818b1f1113fd73638dbce](https://github.com/zharia/legal-za-domestic-violence-act/commit/50131574658f6cacdb7818b1f1113fd73638dbce) and [8d55688ccb479898e997e943c6714eca0ac7b0c7](https://github.com/zharia/legal-za-domestic-violence-act/commit/8d55688ccb479898e997e943c6714eca0ac7b0c7). The continuation proof now eliminates impossible constructor equalities; the section 18(2) conjunction projection is corrected; and verification examples match the theorem signatures. Await the exact-commit full-graph run.


### Full regression-suite audit — 19 December 2026

Once the full dependency graph reached `DomesticViolence.Verification`, run 113 exposed three pre-existing regression-suite defects in addition to the earlier section 18 work: an assertion expected more than 20 external dependencies while its referenced theorem only established non-emptiness; a Form 6A theorem was used as though its proof term were itself a proposition; and a late-submission premise was unused. These were corrected in `DomesticViolence/Verification.lean`. The DPP contradiction proof was also simplified to remove an unnecessary-simp warning. The corrections are committed in [af03265dfb627e2978db43cc1ef78e9a29857bec](https://github.com/zharia/legal-za-domestic-violence-act/commit/af03265dfb627e2978db43cc1ef78e9a29857bec) and [837217c092b85daec5dce9853fc00fda5cf06741](https://github.com/zharia/legal-za-domestic-violence-act/commit/837217c092b85daec5dce9853fc00fda5cf06741). Full-graph CI is required again; no passing claim is made yet.


### Full formalisation and regression CI passed — 19 December 2026

GitHub Actions run [50407298541](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/50407298541), run 115, completed successfully for exact code commit [837217c092b85daec5dce9853fc00fda5cf06741](https://github.com/zharia/legal-za-domestic-violence-act/commit/837217c092b85daec5dce9853fc00fda5cf06741). The job passed pinned Lean 4.19.0 installation, Lake resolution, full build and executable inventory. The executable log confirms it built `DomesticViolence.Prosecution`, the aggregate `DomesticViolence`, `DomesticViolence.Verification`, `Main` and the executable. The regression examples and the section 18(1)/(2) model are therefore now included in the verified build graph. This remains proof of compilation and the inventory smoke test, not proof of statutory completeness or legal correctness.

## 19 December 2026 — sections 2A and 2B reporting model

Added `DomesticViolence/Reporting.lean` and imported it into the aggregate library. The new module distinguishes the section 2A occupational functionary route from the residual section 2B adult-reporting route. It encodes the statutory trigger, evaluation/reasonable-grounds inputs, report timing, prescribed form, reasons, recipient, prescribed submission and risk assessment. Section 2A further services remain a separate discretionary power. Good-faith immunity and reporter confidentiality are separate predicates, including the interests-of-justice exception. The section 2B offence predicate is limited to omission of the subsection (1) report when its trigger applies.

Added compile-time regression projections in `DomesticViolence/Verification.lean`, a primary-source record at `source/sections-2a-2b-reporting.md`, and README documentation. Sources: official Justice consolidation and Domestic Violence Amendment Act 14 of 2021, sections 4–5.

**Limitations retained:** no claim is made that the report forms, risk-assessment methodology, data-retention/disclosure workflow, or section 18B services directives have been fully modelled. The mental-state and reasonable-grounds thresholds remain explicit facts for evaluation, not inferred conclusions. This increment is partial closure of B3 only. Exact-commit CI run [50408845985](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/50408845985) passed for code commit `f72a8a79473fe76c40f20bc84492d491efc32d98`, including pinned Lean installation, Lake resolution, full build and executable inventory. This verifies compilation and smoke execution, not statutory completeness or legal correctness.


### Section 2B epistemic-qualifier precision and CI hardening

The section 2B trigger has been refined to preserve the statutory alternatives exactly: **knows**, or **believes on reasonable grounds**, or **suspects on reasonable grounds**. The reasonable-grounds qualifier is not imposed on the separate knowledge limb. Positive and negative boundary examples exercise this distinction. The ontology and primary-source note were aligned.

The CI workflow now runs for changes to source records, ontology and documentation as well as Lean files, has read-only contents permissions and a bounded execution time, and checks patch whitespace before the Lean build. Exact-code workflow [50409059704](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/50409059704) passed for commit `956a9ed97c9076770a1ef0cb9135be7f84f3d54e`; the run included the refined reporting trigger and regression examples.


## 19 December 2026 — sections 3 and 3A formalisation

Added `DomesticViolence/ArrestAndEntry.lean`, imported by the aggregate library, and added regression examples in `DomesticViolence/Verification.lean`.

Section 3(1) and section 3(2) are separate predicates. The first encodes the peace officer's attendance at the domestic-violence scene, reasonable suspicion and an offence under any law; it deliberately does **not** add a requirement that the respondent be at the scene. The second encodes the mandatory arrest duty, including the express respondent-at-scene requirement, reasonable grounds to believe and the violence-element offence threshold. Section 3(3) encodes the additional assistance duties for responding non-SAPS peace officers, preserving the medical-necessity and reasonable-possibility qualifications and the no-order/no-pending-application condition. Section 3A encodes the SAPS report, alleged physical-violence offence, domestic-incident and information-holder-in-private-residence thresholds, investigative purpose, audible demand, purpose notification and reasonable-necessity limit on force after refusal.

Source interpretation and limitations are recorded in `source/sections-3-3a-arrest-and-entry.md`; README, checklist and traceability have been updated. This is partial closure of B4, not closure of arrest law as a whole. Criminal Procedure Act interfaces, arrest execution/custody/release, general use-of-force and evidentiary law, National Instruction 7/1999 and detailed section 18B service protocols remain open. Exact-code CI run [50411152816](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/50411152816) completed successfully for commit `9a1178063ade50492759ef05c51511c7ec432564` (full Lean build and executable inventory). This verifies compilation and smoke execution only; B4 remains partial.


### CI correction record — section 3A proof projections

The first exact-code run, [50410847560](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/50410847560), exposed two incorrect proof projections in the section 3A entry-procedure theorems. The formalisation was corrected: the audible-demand/purpose theorem now constructs both required conjuncts, and the force theorem applies the conditional necessity proof only after both refusal and force-use premises. The section 3(1) regression projection was also corrected after removing the inapplicable respondent-at-scene condition from that subsection. The next run [50411030276](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/50411030276) compiled `ArrestAndEntry.lean` but exposed one remaining stale projection in the matching regression example in `Verification.lean`. That regression was corrected in commit `30630c16117d8a7f7becd3f8493d74a526ceb002`. Fresh full-graph run [50411152816](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/50411152816) is queued against aggregate commit `9a1178063ade50492759ef05c51511c7ec432564`. No pass is claimed until it completes.


### Exact-code CI confirmation — sections 3 and 3A — 19 December 2026

The formerly pending run [50411152816](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/50411152816) completed with conclusion **success** for exact code commit `9a1178063ade50492759ef05c51511c7ec432564`. The full Lean formalisation build and executable inventory passed. This is the latest verified code commit at the time of this update. The result closes the compile/inventory verification for the current implementation; it does not close the outstanding statutory, delegated-instrument, form-schema, traceability, semantic-vacuity or independent-review work.

**Current completion decision:** the project remains **PARTIALLY COMPLETE / NOT RELEASE-READY**. No outstanding statutory item is being closed by this CI result. The controlling checklist remains authoritative. Several required primary instruments and actual reporting records have not been authenticated in the repository, and no independent South African legal reviewer has signed off.


## 19 December 2026 — section 4 application procedure

Added `DomesticViolence/Application.lean` and imported it into the aggregate library. The module models section 4(1)(a) ex parte applications in prescribed form and manner to a court with jurisdiction; the two ordinary filing channels; the distinct urgent direct-to-court route subject to court direction; section 4(2) clerk information duties for unrepresented applicants; the section 4(5) urgent consideration evidentiary gateway; permissive supporting affidavits under section 4(6); and repository capture plus immediate court submission under section 4(7). Existing representative-consent and child application predicates in `Model.lean` are cross-referenced rather than duplicated.

Added compile-time regression examples in `DomesticViolence/Verification.lean`, an executable inventory line in `Main.lean`, and primary-source record `source/section-4-application.md`. The checklist marks B5 partial, not complete: section 4A, jurisdictional determination and prescribed-form validation remain open.

The source used is the official Justice consolidation (which itself identifies its 14 April 2023 currency limit) and the official 2021 Amendment Act. The Government's official Act page identifies the later Judicial Matters Amendment Act 15 of 2023 as an amendment, so the older consolidation cannot alone certify current text. Exact-code CI for this new module and its regression suite is pending; no pass is claimed until the workflow for the exact code commit completes.


### Section 4A safety-monitoring notice increment — 19 December 2026

Extended `DomesticViolence/Application.lean` to cover the principal operative pathways in section 4A(1)–(12): joint-residence requirement and three separate application windows; clerk/electronic lodgement; permissive supporting affidavits; prompt clerk submission and court consideration; receipt of additional evidence into the record; sworn/affirmed evidence and the two cumulative reasonable-grounds thresholds; discretionary issue; specified monitoring period/conditions and monitoring actions; conditional private entry; force constrained by reasonable necessity only if force is used; service on station commander and respondent with non-disclosure of the electronic-contact annexure; complainant notification, certified copy and repository capture; expiry report; and the National Commissioner consultation/instruction duty.

A precision correction was made during implementation: force is not encoded as something that must be used. The model constrains force if it is used. The selected timing window is also checked against its own statutory condition rather than being a decorative enum. Regression examples cover the timing gate, joint-residence threshold, sworn dual grounds, conditional entry and force necessity, annexure confidentiality and national-instruction duty.

Updated `source/section-4-application.md`, checklist and inventory. This is still partial B5: prescribed-form field validation, complete National Instruction 7/1999 implementation, full scenario coverage and jurisdictional adjudication remain open. Exact-code CI is pending for the final section 4/4A module and regressions; no pass is claimed yet.


## 19 December 2026 — sections 5 and 5A formalisation increment

Added `DomesticViolence/InterimOrders.lean`, imported by the aggregate library and executable verification entry point. Section 5(1) consideration and evidence record, the three conjunctive s 5(2) interim-order findings, the cumulative respondent service packet, show-cause route, immediate complainant notification/repository capture, no-interim route, 10-day ordinary and 24-hour anticipated return-date rules, service-based effectiveness, post-service complainant/warrant service, chosen-station forwarding and continuing force until set aside are represented with typed predicates.

Section 5A models the court's discretionary subpoena power conditioned on essentiality to a just decision, and the offence trigger as a failure to comply with a subpoena/warning-linked attendance, continued-attendance or production duty. The module does not yet decompose every statutory failure subtype or procedural exception.

Added regression examples, Main inventory output and `source/sections-5-5a-interim-orders.md`. Checklist B6 is partial for section 5; B7 is partial for section 5A only. Section 6, sections 5B/5C and all remaining checklist work remain open. Exact-code CI is pending; no success is claimed.


## 19 December 2026 — section 6 final protection orders

Added `DomesticViolence/FinalOrders.lean`, imported by the aggregate library. It separates the mandatory final-order route after non-appearance on an interim-order return date (proper service plus prima facie evidence) from the no-interim route (proper service, hearing, consideration of prior and further evidence, and a balance-of-probabilities finding). It also models opposed hearings and the mandatory interim-order extension when a factual dispute and a party's adjournment application coincide; distinct complainant non-appearance rules for the interim and no-interim routes; protected questioning in the specified circumstances; final finding; service/forwarding/repository duties; service-based effectiveness; limited-period qualifications under ss 5C(3)(c) and 7(7)(b); and the distinction between appeal and a separate stay order.

Added regression examples, Main inventory output and `source/section-6-final-protection-order.md`. Checklist B6 remains partial. Detailed service and repository schemas, external Magistrates' Courts Act interfaces, exhaustive scenarios, sections 7 onward and independent legal review remain open. Exact-code CI is pending; no pass is claimed.


## 19 December 2026 — sections 7–9 protection terms, warrants and weapons

Added `DomesticViolence/ProtectionOrders.lean`, imported by the aggregate library. Section 7 covers the statutory prohibition vocabulary, best-interests condition on shared-residence exclusion, reasonably necessary additional conditions, rent/mortgage obligations, emergency monetary relief, the initial substance-abuse referral gateway, address confidentiality (including the child-specific restriction), child contact, the prohibition on refusing relief solely because another remedy exists, and limited-period directions for matters to be pursued under other law.

Section 8 covers warrant authorisation and conditional suspension, warrant duration, replacement warrants, the four-factor breach-risk assessment, the arrest versus written-notice response, duplicate-original forwarding, and complainant criminal-charge information. Section 9 covers the two alternative seizure grounds, the employment-possession qualification, distinct firearms/other-weapon custody, discretionary forfeiture on three alternative grounds, and post-final-order firearm-licensing/fitness review notifications.

Added regression examples, Main inventory output and `source/sections-7-9-protection-orders-warrants-weapons.md`. This is partial B8: external Prevention of and Treatment for Substance Abuse Act and Firearms Control Act processes, complete operational/form schemas, semantic review and sections 10–16 remain open. Exact-code CI is pending; no pass is claimed.


## 19 December 2026 — sections 10–16 procedure, service, costs and review

Added `DomesticViolence/ProceedingsAndCosts.lean`, imported by the aggregate. It formalises section 10 written-notice applications, ten-day opposition particulars, material-change/good-cause/service/free-and-voluntary gates and post-order notice; section 11 attendance classes/support-person caps/exclusion and identity/publication restrictions; section 13 authorised immediate service, shared-residence personal service and court-directed alternative service; section 14 representation entitlement without imposing a duty to retain counsel; section 15 discretionary and mandatory costs; and section 16 appeal/review as an explicit external-law interface. Existing section 12 jurisdiction bases are reused.

Added regressions, Main inventory output and `source/sections-10-16-procedure-service-costs.md`. This is partial B8: external procedural Acts, service and costs schemas, exhaustive scenario tests, and full source-to-Lean coverage remain open. Exact-code CI is pending.


## 19 December 2026 — sections 17, 19 and 21 offences, regulations and savings

Added `DomesticViolence/Offences.lean` to the aggregate. It separates the four section 17(1) offence classes and preserves the wilful/material false-affidavit elements; links the section 5A, 5B and 2B offence predicates; represents first/subsequent conviction maxima and fine/imprisonment alternatives; models the section 19(2) prior-parliamentary-submission and conditional finance-consultation requirements; requires an express regulation offence provision for section 19(2)(c) criminality; and represents section 21(2) continuation of legacy applications, proceedings and interdicts.

Added regression examples, Main inventory output and `source/sections-17-19-21-offences-regulations-savings.md`. B9 remains partial: fault/defence and sentencing law, full Schedule semantics, section 22 commencement chronology and current-source reconciliation remain open. Exact-code CI is pending.


## 19 December 2026 — amendment reconciliation correction: Judicial Matters Amendment Act 15 of 2023

A targeted review of amendments after the Justice-hosted 14 April 2023 consolidation identified a material omitted change. Section 19 of the Judicial Matters Amendment Act 15 of 2023 (GG 50430, 3 April 2024) substituted section 17(1)(d) of the Domestic Violence Act. The offence now covers a wilfully false material statement in either (i) an affidavit under section 8(4)(a), or (ii) a declaration relating to any application contemplated in the Act.

Corrected `DomesticViolence/Offences.lean` and its regression test to include both document routes. Added `source/judicial-matters-amendment-act-15-2023-domestic-violence.md` and updated `source/SOURCE_CURRENCY_AUDIT_2026-12-19.md` and checklist A1/A2. Official sources: the Amendment Act PDF and Justice Department factsheet.

**Important correction:** the principal Act consolidation hosted by Justice identifies its currency only to 14 April 2023 and does not include this 2024 amendment. The repository must not treat that consolidation as a complete current text. The Act-by-Act/Gazette reconciliation remains open; this is one identified correction, not a completed currency audit.


## 19 December 2026 — sections 5B and 5C electronic communications and reciprocal orders

Added `DomesticViolence/ElectronicCommunications.lean`, imported into the aggregate. Section 5B models the direction gateway and six information categories; provider service; five ordinary court-day response and one further five-day extension; cancellation grounds; court decision/outcome notification; evidence treatment; simultaneous removal/disabling order; 14-day provider challenge and good-cause variation/set-aside; 48-hour respondent notice; DG provider-list and update duties; tariff events; complainant cost liability/means inquiry/State payment/refund; and the statutory "host" definition. Four section 5B offence branches now have separate typed failure predicates in `Offences.lean`.

Section 5C models prior-order inquiry, mandatory consolidation/adjournment/directions for same-party pending applications, recording existing orders and non-contradiction, and urgent relief notwithstanding an existing order for a limited period to allow an amendment/variation/set-aside application.

Added regression examples, Main aggregate import and source note `source/sections-5b-5c-electronic-communications.md`; B7 is now partial rather than unmodelled. Provider list contents, actual provider records, prescribed forms, evidentiary provenance, complete scenarios and independent review remain open. Exact-code CI is pending.


## 19 December 2026 — section 6A repository governance and commencement

Added `DomesticViolence/Repository.lean`, imported into the aggregate. It models the Director-General's repository development/establishment/maintenance duty; fit-and-proper administrator appointment with all four statutory criteria; administrator's administration, management/control, directive-compliance and accountability duties; consultation with the administrator and Information Regulator; and all ten section 6A(3) directive subject areas.

Crucially, the operative implementation predicate is conditional on section 6A being commenced. The current status remains `awaitingPresidentialProclamation`: Proclamation 117 of 2023 expressly excluded section 6A, the Justice 2023/24 Annual Report recorded it as not finalised, and the Minister's 3 December 2025 reply again stated it remained excluded. No later commencement proclamation was located in the targeted official-source search. This is not a complete Gazette search or proof that no later instrument exists.

Added regression examples, Main inventory output and `source/section-6a-repository-governance.md`; checklist and currency records updated. Actual administrator appointment, final directives/regulations, parliamentary submission and commencement evidence remain outstanding.


## 19 December 2026 — National Instruction 7/1999 operational formalisation increment

Added `DomesticViolence/NationalInstruction.lean`, imported into the aggregate. It formalises operational clusters for station-commander support directories; complaint reception and no-turn-away safeguards; private-premises entry safeguards; shelter/medical/Form 1 assistance; safety-monitoring service and expiry reporting; firearm licence checks; breach response with the four risk factors and intoxication exception; electronic service proof/non-service records; SAPS 508(a) incident recording; monthly misconduct reporting deadlines; member-involved incidents; and implementation responsibilities.

Added regression examples, Main inventory output and `source/national-instruction-7-1999-formalisation.md`. This is not full paragraph-level formalisation of the 57-page instruction. Detailed station orders, every CSC response subparagraph, complete shelter/medical workflows, firearms procedures, all report data fields and cross-referenced National Instructions remain open. The original source record continues to distinguish the 21-topic index from full semantic coverage.


## 19 December 2026 — core prescribed-form field inventories

Added `DomesticViolence/FormSchemas.lean` with typed content/field inventories for Forms 1, 2, 3, 4, 6, 11, 18 and 19. Form 6's 23 major content fields exclude the separate Form 6A attachment; Form 6A remains the existing 53-entry office-use-only inventory in `Regulations.lean`. The forms cover rights notice, section 2A/2B reports, shelter/health directory, protection-order application, SAPS monitoring report and ECSP information/extension workflows.

Added compile-time inventory checks, Main output and `source/prescribed-form-field-schemas-2026-12-19.md` with the official PDF source links. This is partial D2/D3 progress: full types, cardinality, required/optional/conditional flags, page/field locators, privacy/recipient/service-stage metadata and Forms 5, 7–10, 12–17, 20–42 remain open.


## Static proof-hole scan — 19 December 2026

Scanned all 26 Lean files in the repository for `sorry`, `admit`, `axiom`, `by trivial` and `by assumption`; no occurrences were found. The remaining `:= True` occurrences are confined to the explicit uncommenced section 6A branch and regression fixtures supplying proposition-valued facts. Removed a vacuous `Section3ArrestWithoutWarrant := True` constant that added no legal constraint. This is only a static proof-hole/token scan, not the semantic-vacuity audit: tautological implications, unused fields, unconstrained premises and incorrect legal abstractions still require theorem-by-theorem review and adversarial counterexamples. F2 remains open.


## 19 December 2026 — Schedule consequential amendments

Added `DomesticViolence/Schedule.lean` with operative predicates for the four target enactments in the Schedule: Criminal Procedure Act s 40(1)(q); Firearms Control Act Schedule 2 item 7(e); Protection from Harassment Act ss 1(2) and 10(5)(a); and Superior Courts Act s 47(1). The CPA ground is kept distinct from the DVA's own section 3 arrest routes; the PHA concurrent application and other-remedies protections are separately represented; the Superior Courts Act DVA-application exception is separated from the subpoena-consent rule.

Added regression examples, Main inventory output and `source/schedule-consequential-amendments.md`. Checklist E3 is partial, not closed: full external enactment currency and later amendment interactions remain open.


## Exact-code full-graph CI — 19 December 2026

The expanded implementation (sections 4–17, section 6A governance, section 19/21, Schedule amendments, National Instruction operational clusters and core prescribed-form inventories) passed the pinned Lean full build and executable inventory on exact code commit [76aa072558b588dc0ccc441b4d767a3deca00995](https://github.com/zharia/legal-za-domestic-violence-act/commit/76aa072558b588dc0ccc441b4d767a3deca00995), workflow [50472136927](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/50472136927).

The workflow compiled the aggregate library and regression suite, then executed the inventory. This closes the build/inventory check for that code commit only. It does not close source completeness, legal correctness, the full semantic-vacuity audit, missing delegated instruments/reports, remaining form/regulation schemas or independent review. Subsequent documentation-only commits have their own CI runs pending at the time of this entry.


## Legal precision corrections — 19 December 2026

A further review against the official consolidated statutory text identified and corrected three modelling omissions:

1. Section 4A(9): the clerk's certified-copy duty on issue is separate from the later complainant notification triggered by service/return. The model no longer conditions the certified copy on respondent service.
2. Section 5(1A): added separate discretionary Family Advocate and designated social-worker investigation gateways, including the child-welfare/child-protection thresholds and external Mediation/Children's Act interfaces.
3. Section 7(4A)(b)–(c): added the warrant-on-prosecutor-request route after failure to appear for a substance-abuse enquiry and the bring-before-court/section 35 consequences on execution.

Section 4A's monitoring action model was also tightened so an entry action must be included in the notice and a member must be prevented from seeing the complainant before entry is required; force is constrained only if used, and then only within reasonable necessity. Section 7's best-interests condition now applies to both whole shared-residence and specified-part entry exclusions. Exact-code CI is pending for these corrections.


## Exact-code CI after statutory precision corrections

The updated section 4A clerk triggers, section 5(1A) child investigation routes and section 7(4A) substance-abuse warrant route passed full-graph Lean build and executable inventory on exact code commit [cfee953da12b605d6e39d35227368b25611c25b2](https://github.com/zharia/legal-za-domestic-violence-act/commit/cfee953da12b605d6e39d35227368b25611c25b2), run [50472607330](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/50472607330). This also ran the proof-hole scan gate added to CI. Compilation and inventory are verified; legal/source completeness remains partial.


## Final exact-tree CI — 19 December 2026

After the section 4A certified-copy trigger correction, section 4A monitoring-action/force constraints, section 5(1A) child-investigation routes, section 7 shared-residence best-interests scope and section 7(4A) substance-abuse warrant route were committed, the latest main tree `3898c62433175c459478b199d985f89c69c43612` passed the proof-hole scan, pinned Lean build, aggregate/regression compilation and executable inventory in [run 50472706004](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/50472706004).

This is a verified technical build state. It does not convert the remaining source-evidence, full schema, semantic audit or independent-review items into completed work.


The subsequent documentation reconciliation commit `7b877de9683e4925f7112034d8c65ede6b9a53fb` also passed the full workflow [50472831015](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/50472831015), including the proof-hole scan and executable inventory.


## Section 18B statutory-content model increment — 19 December 2026

Added `DomesticViolence/DepartmentalDirectives.lean` and integrated it into the aggregate library. The module separates the five issuing departments and adds typed operational acceptance criteria for the eight mandatory subject areas in s 18B(2)(a)–(h), with distinct vulnerable-person and adult services, scene assistance to complainants and affected children, public education/complaint institutions, shelter designation/accreditation and minimum standards, risk assessment/service referral, and adequate disciplinary steps. It also models the complete instrument lifecycle evidence gate, including each of the five DGs, required consultations, Gazette publication, prior parliamentary submission, effective date and later amendment/withdrawal review.

Added regression projections for the five-department inventory, each issuing office, the prior-submission condition, protected-class service distinctions, public education/complaint channels, and discipline. The model is limited to enacted statutory minima and does not assume one joint Gazette notice or add an unlegislated adult-service catalogue. Added `source/section-18b-departmental-directives.md` with primary-source links, the DBE draft-approval evidence boundary and exact closure evidence.

**C5 remains OPEN.** Public-source review located statutory text and DBE draft-approval evidence, but not final section 18B instrument(s) demonstrating issuance by all five offices or parliamentary submission record. No final directive contents or commencement date are inferred. Exact-code CI for the statutory model and operational-content regressions passed in run [50476137861](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/50476137861); subsequent documentation changes are covered by the current docs-triggered workflow.


## Section 18B — evidence review update (19 December 2026)

The existing statutory minimum-content and instrument lifecycle model is in `DomesticViolence/DepartmentalDirectives.lean`, with the issuance and subject-coverage foundations in `DomesticViolence/Instruments.lean`. The supplemental source review located the Department of Health's 15 October 2025 presentation referring to developed Health directives and a 27 March 2026 National Assembly question asking Health and Communications and Digital Technologies about tabling. These are not final instruments or ministerial answers. The DBE annual report still establishes draft approval only. No final five-department directive text or pre-effect parliamentary submission has been verified; C5 remains open. See `source/section-18b-departmental-directives.md` and the dated supplemental search record.


## Section 18B formal-model verification — 19 December 2026

The model was tightened to enacted statutory minima: adult services remain a single statutory service-specification requirement; scene assistance explicitly distinguishes SAPS members and peace officers and covers complainants and affected children; public education includes the statutory complaint institutions; shelter provisions are limited to designation of accredited shelters and standards/minimum conditions for services; risk assessment is linked to provision/referral; and discipline covers functionaries and other persons. The five issuing offices are modelled separately, without assuming one joint Gazette notice. Regression projections cover each operational content cluster and each issuing DG/lifecycle requirement. Exact code commit `67590acb23447ea5b27a9e4d5e018082e82d5b72` passed the pinned Lean build, proof-hole scan, aggregate/regression compilation and executable inventory in [run 50476137861](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/50476137861). This closes technical verification of the statutory minimum model only. The final instruments, consultations, Gazette publications, prior parliamentary submissions, effective dates and amendment history remain unverified; C5 remains open.


## Section 19A reporting refinement — 19 December 2026

Refined the existing section 19A model in `DomesticViolence/Sanctions.lean`. It now distinguishes six directive-reporting offices (the section 18A Director-General and the five section 18B Directors-General) from the Minister responsible for Justice for the regulation-reporting limb. The initial report is conditional on failure to submit within 12 months of assent; continuing reports are conditional on intervals Parliament has actually determined. The Ministerial regulation duty is additionally conditioned on regulations being necessary or required for proper implementation and administration. Late submission/issuance validity remains distinct from the initial failure-report obligation.

Added regression projections for office counts, the 28 February 2023 reporting boundary, initial failure reporting, Parliament-determined subsequent intervals and the Ministerial scope condition. Added `source/section-19a-reporting-status-2026-12-19.md`, which records the enacted source, dates, responsible offices and evidence classification.

The 27 March 2026 National Assembly Question Paper 11/2026 contains questions 1875 and 1876 to the Ministers of Communications and Digital Technologies and Health asking about section 18B directives and section 19A failure reports. The question paper is not an answer and does not establish compliance or breach. Searches did not locate the underlying reports or official answers. **C6 remains OPEN** pending primary parliamentary records. CI for this increment is pending.


## Section 18(2) prosecution policy instrument evidence — 19 December 2026

The official Justice Ministerial oral replies and National Assembly Hansard for 3 December 2025 provide an important source update: the Minister stated that she had tabled the National Policy Directives on Domestic Violence for prosecutors during 2025. This is positive ministerial confirmation of tabling, not merely an unanswered question. The exact parliamentary paper/ATC reference, tabling date, complete Part 28 text, NDPP issue record and consultation records were not located in targeted official-source searches.

Added `Section18PolicyInstrumentEvidence` to `DomesticViolence/Prosecution.lean` so complete verification requires the NDPP issue, both consultation stages, full directive text, official parliamentary tabling record/date and current-version/amendment check. Added source register `source/section-18-prosecution-policy-directives-status-2026-12-19.md` and regression projections preventing the ministerial statement from being mistaken for possession of the full instrument.

**Correction (19 December 2026):** the statutory first-submission deadline under s 18(5)(a) was 15 June 2000, six months after the principal Act commenced on 15 December 1999. Act 14 of 2021 did not amend the commencement wording or reset that deadline. The Minister's statement places a later tabling event in 2025, but does not establish whether those were the first policy/directives contemplated by s 18(5)(a). **C7 remains OPEN** pending the primary instrument and tabling/issue records.


## National Instruction 7/1999 V04.00 source audit — 19 December 2026

Verified the official SAPS 57-page V04.00 PDF, amended by Consolidation Notice 06 of 2023 and effective 24 April 2023, together with R.3364 in Government Gazette 48517 (4 May 2023). Added source/national-instruction-7-1999-v04-source-audit.md with the complete 21-topic/page map, high-value operative clusters and explicit closure criteria.

Added DomesticViolence/NationalInstructionAudit.lean, integrated into the aggregate library. It records three material conflicts rather than silently importing the National Instruction as controlling law: paragraph 8(5)(b) states a five-year sentence for failure to report under s 2B, while DVA s 17(4) provides a three-month maximum; paragraph 10(3)(c) describes mandatory arrest using “reasonably suspects”, while DVA s 3(2) uses reasonable-grounds belief. Paragraph 10(2)'s entry threshold wording is also separately represented against s 3A's physical-violence formulation. Regression examples preserve the distinction.

**C8 remains OPEN.** The existing NationalInstruction.lean remains a selected-cluster model, not a paragraph-by-paragraph formalisation of all 57 pages. Every numbered/lettered paragraph, form, role, deadline, exception and cross-referenced instruction still requires coverage and scenario tests; the discrepancies require authoritative legal/SAPS resolution. No interpretation has been silently chosen.


## R.3281 and R.3283 delegated instrument closure — 19 December 2026

R.3281 is now represented as three distinct R150 tariff entries: information furnished to the court under s 5B(1)(b), information furnished to the respondent under s 5B(7), and removal/disablement under s 5B(6)(a). Each row records VAT inclusion, the 14 April 2023 effective date and the complainant as initial payer. A separate cost-allocation predicate models the court's means/circumstances inquiry, discretionary State payment subject to available resources, and direction as to refund of State-paid costs. The official Justice Gazette instrument and bounded later-revision search are recorded in source/r3281-ecsp-tariff-source-audit.md.

R.3283 is represented as a dated R200 determination under s 9(3), effective 14 April 2023. Existing forfeiture semantics preserve strict “below” comparison and independent 12-month/no-return and safety grounds; forfeiture remains discretionary. The official Gazette instrument and bounded currency search are recorded in source/r3283-weapon-value-source-audit.md.

Added regression projections for all three tariff rows, VAT, initial payer, State-refund direction, and the R200 threshold/effective date. C9 and C10 are closed for source capture and statutory model increment, subject to future currency checks and the global independent legal review.

## Delegated instrument register — 19 December 2026

Created DomesticViolence/DelegatedInstrumentRegister.lean and source/delegated-instrument-register-2026-12-19.md. The register distinguishes eight Gazette instruments/material revisions (P.117, R.3281, R.3282, R.3283, R.3289, R.3364, R.5966, R.7372), the s 18(2) prosecution policy directives (ministerial tabling confirmation only), s 18B departmental directives (draft/development evidence only), s 2A(1) designation (not located in targeted official search), and s 6A directives/commencement (awaiting proclamation). It expressly prevents Gazette publication, ministerial confirmation, draft approval and statutory enactment from being collapsed into a single evidence status.

C11 remains open for an exhaustive search across every delegated power and instrument incorporated by ss 2A, 2B, 4A, 5A–5C, 6A, 18, 18A, 18B and 19, including exact current texts and paragraph-level Lean mapping.


## Prescribed forms inventory — 19 December 2026

Added DomesticViolence/PrescribedFormRegister.lean with all Forms 1–42 and current source version metadata, plus a separate Form 6A record. The model identifies Form 6 as replaced by R.5966 and Form 6A as office-use-only and not served on the respondent. Added source/prescribed-forms-inventory-r3289-r5966-2026-12-19.md, mapping the R.3289 Arrangement of Forms on printed pages 267–268, with individual templates following, the 2025 amendment and the current Justice Department public forms page. The Justice page lists only a subset of the Annexure; no omission is treated as repeal.

D1 remains partially open for exact per-form page boundaries, live-page file reconciliation and verification of the administrative 19 public-facing/23 court-official classification. D2–D4 remain open for complete field-level schemas, repeatability, conditionality, actors, recipients, signatures and privacy/service rules.


## R.3289 regulation inventory — 19 December 2026

Added DomesticViolence/RegulationRegister.lean with all 37 regulation headings, contiguous-number proof and targeted checks for regulations 22, 32 and 35. Added source/r3289-regulation-heading-inventory.md from the official R.3289 Gazette PDF. The Gazette preamble expressly records consultation with the Minister of Finance for regulations 22 and 32 and Legal Aid South Africa for regulation 35; these authority facts are preserved separately. R.5966 and R.7372 remain amendment overlays, not silently merged into the 2023 baseline.

This closes the full-heading source inventory only. C1 remains open for all operative subregulations, actor/trigger/exception semantics, exact page locators, versioned amendments and scenario tests.


## R.5966 amendment overlay — 19 December 2026

Refined the RegulationAmendment metadata in DomesticViolence/Regulations.lean to distinguish publication and effective dates and explicitly record R.5966/GG 52228, 7 March 2025, regulation 7, replacement of Form 6 Part 1 and addition of Form 6A. The existing Form6InformationHandling predicate preserves the personal-information separation, office-use restriction and prohibition on serving Form 6A on the respondent. The 53 Form 6A fields and repeatability groups are inventoried. Added regressions for the amendment overlay and non-service requirement.

C2 is closed for primary amendment capture and operative version boundary. The remaining full Form 6 schema and Form 6A page-by-page/field validation are tracked separately under D2 and D4.


## Verification checkpoint — 19 December 2026

The combined code tranche covering the section 19A reporting refinement, section 18(2) evidence gates, National Instruction V04.00 discrepancy audit, R.3281/R.3283 schedules, delegated instrument register, Forms 1–42/Form 6A inventory, R.3289 37-heading register and R.5966 version metadata passed the exact-code CI gates in run [50477803337](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/50477803337) for code commit `6a5b46812724fb13f68593529b45fbbc5af8dee7`. Pinned Lean build, proof-hole scan, aggregate/regression compilation and executable inventory all passed. Later commits in this tranche are documentation-only. This verifies compilation and inventory execution, not legal completeness or independent review.


## Primary Act amendment chronology and parliamentary evidence — 19 December 2026

Added `DomesticViolence/AmendmentChronology.lean` and `source/primary-act-amendment-chronology.md`. The typed register distinguishes assent, publication and commencement for the original Act and Acts 55 of 2003, 31 of 2008, 1 of 2011, 14 of 2021 and 15 of 2023. It preserves assent on 25 January 2022, publication/commencement of s 19A on 28 January 2022, and the 25 January 2023 expiry of the s 19A twelve-month period, the 14 April 2023 general commencement, the still-proclamation-gated s 6A and the 3 April 2024 s 17(1)(d) amendment. Regression proofs were added to Verification.lean.

The s 19A and s 18B evidence records now include National Assembly Question Paper No. 10 of 2026 (questions 1500/1501, Basic Education and Higher Education) and No. 11 of 2026 (questions 1875/1876, Communications and Digital Technologies and Health). These establish parliamentary questions only, not ministerial answers, report contents or non-compliance. Social Development and the s 18A Justice DG are not covered by these four questions. The exact answers and underlying reports remain unverified.


## Exact Gazette title and commencement-state corrections — 19 December 2026

Cross-checked the R.3289 Arrangement of Regulations (printed pp. 266–267) and Arrangement of Forms (printed pp. 267–268) against the full official 96-page PDF. Corrected transcription errors and shortened headings in the typed 37-regulation and 42-form registers; added exact-title regression proofs for selected edge cases. The arrangement pages are not misrepresented as page locators for every individual form template.

Refined `AmendmentChronology.lean`: commencement is now `Option LegalDate`, so uncommenced s 6A has no commencement date rather than an invented date. The 14 April 2023 general-commencement event expressly excludes s 19A, which commenced on publication on 28 January 2022 (assent was 25 January 2022; the 12-month s 19A clock runs from assent). This prevents duplicate/misleading effective-date representation.


## Current Form 6 detailed schema — 19 December 2026

Added `DomesticViolence/Form6CurrentVersion.lean` and `source/form6-current-field-schema-r5966.md`, based on R.5966, GG 52228, printed pages 25–31. The module records twelve sections and more than sixty detailed field groups, including respondent identity/contact/social-media data, incident narratives, urgency and safety indicators, requested order terms, additional conditions, personal-property entries, police-station/court routing, annexures and the oath/commissioner certificate. It distinguishes repeatable incident/property groups from the fixed A–E annexure index. Regression checks cover section count, field inventory threshold, repeatability, and the five annexure slots.

D2 remains open for exact field coordinates, required/optional/conditional status, actor/stage, complete validation, privacy/service routes and adversarial scenarios. Form checkboxes are requests for judicial relief, not proof of facts or granted orders.


## Section 18(5) historical deadline correction — 19 December 2026

A source review identified a material error in the previous model: it had treated the 14 April 2023 commencement of most of Act 14 of 2021 as the anchor for the six-month first-submission deadlines in DVA s 18(5)(a)–(b). That is not the statutory wording. The provisions say “commencement of this Act”, referring to the principal Act 116 of 1998, which commenced on 15 December 1999. The correct historical deadline is 15 June 2000. Act 14 of 2021 substituted s 18(2) but did not amend the six-month commencement wording in s 18(5)(a)–(b), and did not reset it. Instruments.lean, Verification.lean and Main.lean now use the corrected date; the old 14 October 2023 date has been removed. Whether the first policy/directives and first SAPS instructions were actually tabled by 15 June 2000 remains an evidence question. The Minister's 2025 statement does not prove that the Part 28 instrument was the first set contemplated by s 18(5)(a).


## Verification checkpoint — 19 December 2026 (corrected section 18(5) deadline)

The exact code commit `160d9115a31e709317cf3eef3d1477cf3f2f74c4` passed GitHub Actions run [50479194076](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/50479194076), including pinned Lean setup, whitespace validation, proof-hole scan, complete aggregate build/Verification compilation and executable inventory. This run includes the corrected section 18(5) first-submission deadline of 15 June 2000, the detailed Form 6 schema, exact Gazette title registers and the amendment chronology. Subsequent commits are documentation/source-evidence updates only. The CI result is compilation/inventory evidence, not proof of legal completeness.


## Historical section 18(5)(a) directive evidence — 19 December 2026

The prosecutorial-directive source audit now records two earlier sources: the Justice Department 1999 annual report describes the National Prosecution Policy and Directives as work in progress before the Act's implementation; a 18 March 2003 National Assembly debate refers to a “National Directive on Domestic Violence” and describes its victim-assistance purpose. These support historical existence/development of a domestic-violence prosecutorial directive by 2003, but do not establish its exact text, NDPP issue date or first parliamentary submission by 15 June 2000. Nor do they prove whether the 2025 Part 28 directives are a first issue or later revision. Added `Section18InitialSubmissionEvidence` to Instruments.lean to require separate first-NDPP and first-SAPS texts, issue/publication and parliamentary submission records/dates before marking the historical duties verified.


## National Instruction topic/page register — 19 December 2026

Added a typed 21-entry page-located register for SAPS National Instruction 7/1999 V04.00 to `DomesticViolence/Instruments.lean`. Each topic now has its exact contents title, first/last PDF page and a conservative coverage classification. Compile-time proofs check the 21 count, exact title equality with the existing contents index, contiguous numbering and all page bounds within the 57-page source. Topics 1–5 are marked source-index-only; topics 6–21 are marked selected operational clusters, explicitly not complete topic formalisation. The two statutory conflicts in the separate audit module remain unresolved pending authoritative correction/legal review.


## Verification checkpoint — 19 December 2026 (National Instruction and historical reporting corrections)

Code commit `fe2b948425879463ffbde19a2bf75a76c3dc3a2b` passed GitHub Actions [run 50479952092](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/50479952092): pinned Lean toolchain, whitespace, proof-hole scan, full aggregate build/Verification and executable inventory. The tested code includes the section 18(5) historical deadline correction, section 19A's actual assent date (25 January 2022) distinct from publication/commencement (28 January 2022), the 25 January 2023 12-month deadline, the 21-topic National Instruction page register and non-equivalence regression for paragraph 10(2) versus DVA s 3A. Subsequent changes are documentation/source-evidence updates only.


## Section 18(5) report-content and historical evidence gates — 19 December 2026

Expanded `Section18InitialSubmissionEvidence` to require the first NDPP policy/directives text, issue date, Minister and DPP consultation records, parliamentary submission record/date, and the corresponding first SAPS national instruction text, Gazette publication and parliamentary submission record/date. Added `Section18PeriodicReportFacts` with separate Secretariat and National Commissioner content requirements and six-month interval/Parliament submission gates. The Secretariat report requires matter counts/particulars and recommendations; the National Commissioner report requires complaints against members, disciplinary proceedings/decisions and steps taken in response to Secretariat recommendations. Verification examples compile these distinctions. Actual reports and first submission records remain unavailable, so the evidence workstream remains open.


## Verification checkpoint — 19 December 2026 (Section 18(5) report model)

Code commit `7efea0de4e7247f32d8ff88b7dbbda49971e493a` passed GitHub Actions [run 50480094533](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/50480094533). The run passed pinned Lean toolchain, whitespace, proof-hole scan, full aggregate build including all Verification examples, and executable inventory. It includes the separate historical first-submission evidence gates and six-monthly Secretariat/National Commissioner report content model. Subsequent commits are documentation/source-evidence updates only.


## R.7372 parliamentary record and section 19A(2) timing — 19 December 2026

Located and formalised the corrected parliamentary record for R.7372. ATC No. 44–2026 (12 March 2026, p. 4) originally listed amended NPA Policy Directives. ATC No. 68–2026 (21 April 2026, p. 4) expressly replaces that entry with “Amended Domestic Violence Regulations 2026”. ATC No. 79–2026 (8 May 2026, p. 3) refers R.7372 to the Justice Portfolio Committee. The corrected record supports a 12 March 2026 tabling event before Gazette publication on 17 April 2026, but the underlying Ministerial submission paper/receipt remains outstanding. The original 12 March ATC entry must not be used as evidence that the NPA directives were tabled on that date.

R.7372's 12 March 2026 submission is after the 25 January 2023 date. Whether s 19A(2)(a) applies separately to this later amendment or primarily to the initial necessary regulations package requires legal interpretation; the R.7372 record does not establish the submission date of the original R.3289 regulations. Section 19A(2)(c) preserves validity of covered late-submitted regulations made thereafter. The Minister's failure report and reasons due before the end of February 2023, and any later reports at Parliament-determined intervals, remain unlocated. A typed R.7372 date/sequence register and evidence gate are in DelegatedInstrumentRegister.lean.


## Verification checkpoint — 19 December 2026 (R.7372 parliamentary chronology)

Code commit `c09e825307924372cba3de0ed132080127b49646` passed GitHub Actions [run 50480602742](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/50480602742): pinned Lean toolchain, whitespace, proof-hole scan, full aggregate build/Verification and executable inventory. This includes the R.7372 corrected ATC tabling date, Gazette publication date, committee referral, late-submission comparison to the 25 January 2023 section 19A date, and a separate evidence gate for the Minister's failure report. Subsequent commits are documentation/source-evidence updates only.


### Amendment chronology source correction — Act 31 of 2008

A primary-Gazette recheck corrected the Act 31 of 2008 publication locator from the erroneous GG 31642 / 24 November entry to **GG 31579 / 5 November 2008**. The assent date remains 1 November 2008 and commencement remains 9 August 2010. `AmendmentChronology.lean` and its regression now assert the correct Gazette number/date and commencement.


### R.3289 publication / s 19A date boundary

The delegated instrument register now records R.3289's Gazette publication date (14 April 2023) and proves that publication occurred after the 25 January 2023 s 19A(2) twelve-month date. This is deliberately only a publication-date fact: it does **not** prove when the Minister submitted the regulations to Parliament before publication under s 19(2)(a), nor establish the s 19A(2)(b) failure report obligation without the underlying submission date. The initial R.3289 submission record and Ministerial report remain open.


## Verification checkpoint — 19 December 2026 (consolidated legal-source tranche)

Code commit `da207b94857161c93f94c57fce92c5fe8cc19b70` passed GitHub Actions [run 50481121173](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/50481121173): pinned Lean toolchain, whitespace, proof-hole scan, full aggregate build/Verification and executable inventory. This includes the Act 31 of 2008 Gazette correction, the section 18(5) historical deadline, section 19A assent/publication split, National Instruction topic/page register, detailed Form 6 schema and corrected R.7372 parliamentary record. Subsequent commits are documentation/source-evidence updates only.


## Section 6A commencement re-audit — 19 December 2026

Re-audited the commencement exclusion against the official Act 14/2021, Proclamation 117/2023 and the Minister's 3 December 2025 National Assembly replies. A targeted official-source search for a later proclamation expressly commencing s 6A did not locate one. The 2023 Deputy Minister's repository-development announcement is treated as implementation intent, not commencement. `Repository.lean` now gates a transition to commenced status on a specific proclamation evidence record; no evidence means awaiting proclamation. This is a dated, bounded search result, not proof that no later instrument exists. Administrator appointment, s 6A(3) directives and consultation evidence remain open. Full audit: `source/section-6a-commencement-audit-2026-12-19.md`.


## Verification checkpoint — 19 December 2026 (section 6A commencement evidence gate)

Code commit `384ce06d99f16e2f241ec50196035f3d8c1081af` passed GitHub Actions [run 50481834763](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/50481834763). All steps passed: pinned Lean installation, whitespace, proof-hole scan, aggregate formalisation build and executable inventory. The verified code adds a typed section 6A proclamation evidence record and a status function which will not report commencement without that record. The dated official-source audit remains bounded; it does not certify non-existence of a future or undiscovered proclamation.


## Whole-Act catalogue semantic correction — 19 December 2026

A targeted audit found that the two s 6A rows in `WholeAct.lean` were incorrectly classified under `referralAndRiskAssessment`. Added a dedicated `repositoryEstablishmentAndGovernance` legal-effect constructor and reclassified both repository establishment and governance rows. Added Verification regressions for the s 6A(1) source/effect mapping and the evidence-derived commencement state. This corrects a concrete semantic misclassification; the remaining 91 ActRule rows and all other catalogue fields still require the broader B2 audit.


## Verification checkpoint — 19 December 2026 (section 6A ActRule classification)

Code commit `02b3f08cea8f40d3dc4243931d3100dd4dc68492` passed GitHub Actions [run 50482001067](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/50482001067): pinned Lean, whitespace, proof-hole scan, aggregate build and executable inventory. The regression confirms that the s 6A(1) ActRule row uses the repository-governance effect and that commencement status is evidence-gated.


## Section 1 close-relationship semantics — 19 December 2026

Added a typed judicial-assessment model for the five s 1(1) close-relationship criteria (trust; dependence/commitment; duration; contact frequency; intimacy). The model distinguishes evidence about each criterion from the court's consideration of it and its evaluative conclusion. The separate s 1(1)(f) domestic-relationship route requires current or former shared residence. A regression with no positive evidence on any one of the five factors confirms that the model does not turn the factors into cumulative factual elements; a second regression preserves the shared-residence condition. Source mapping and interpretation are recorded in `source/section-1-close-relationship-definition-audit.md`. This is one definition-level increment; the full definition/cross-reference audit remains open.


The close-relationship route is additionally bound to the same complainant and respondent identifiers held by the DomesticRelationship record. Verification accepts a matching pair and rejects a mismatched respondent, preventing reuse of a judicial finding across different parties.


## Section 2 assistance and rights notice — 19 December 2026

Formalised s 2(a)–(c) in Section2AssistanceAssessment. The model distinguishes the unconditional duty to render assistance required by the circumstances (including shelter and medical arrangements where required) from the reasonable-possibility qualifications that apply to handing over the prescribed notice and explaining it. The notice must be in the complainant's chosen official language; explanation includes remedies and the criminal-complaint right where applicable. Added a positive boundary case where notice/explanation are not reasonably possible but assistance remains required, plus negative tests for failures where those steps were reasonably possible. The response-timing reasonableness and incident-specific assistance remain explicit evidence inputs. Source mapping: source/section-2-assistance-and-rights-notice-audit.md.


## Verification checkpoint — 19 December 2026 (section 2 assistance model)

Code commit `2cca7917a6c9cd5aa97264022980e31937e42433` passed GitHub Actions [run 50482420305](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/50482420305). Pinned Lean setup, whitespace, proof-hole scan, aggregate build and executable inventory all passed. The verified code includes the section 2 assistance/notice predicate and positive/negative boundary regressions. The close-relationship model separately passed full-graph run [50482282171](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/50482282171) for code commit `aeb3e95d5d42fcfcededf68ab448a8ef0cce3209`.


## Section 1 complainant/respondent attribution — 19 December 2026

Added typed definition models for the complainant child-in-care extension, respondent's personal-commission or third-party-use attribution routes, and the third-party actor's non-domestic-relationship condition, respondent link and commission/aiding conduct. Positive regressions show a child in the care of a qualifying complainant is included without a separate requirement that the child personally suffered domestic violence, and that respondent status can arise through third-party use. A negative regression rejects a purported third-party actor who is or has been in a domestic relationship with the complainant. Paragraph-level source mapping is in source/section-1-complainant-respondent-third-party-definitions.md.

Verification: code commit `6373833edf66140332bae2423f56616879509bc9` passed [CI run 50482566669](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/50482566669), including the full aggregate build and executable inventory.


The core ThirdPartyAttribution predicate was also corrected to preserve the exact statutory structure: the actor must be outside the complainant's domestic relationship; the respondent must have conspired with, procured or used the actor; and the actor must have committed/allegedly committed the act or aided/allegedly aided it. Commission and aiding are alternatives. The former predicate incorrectly omitted the outsider condition and used a generic combined field; the new predicate and Verification regressions now expose each limb. A further theorem derives the respondent's third-party route where personal commission is not established.


## Verification checkpoint — 19 December 2026 (section 1 third-party attribution)

Code commit `a3bf9def555fbbe4a91852e9c4058a14acbf90e0` passed GitHub Actions [run 50482807809](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/50482807809). Pinned Lean setup, whitespace, proof-hole scan, aggregate build and executable inventory all passed. This includes the corrected outsider condition, respondent-link alternatives, commission/aiding alternatives, and the positive/negative attribution regressions.


## Section 1 child and care-giver definitions — 19 December 2026

Added explicit age and relationship predicates: a child is under 18; a care-giver is strictly older than 18 and, in relation to a child, person with disability or older person, either takes responsibility for daily needs or is in substantial contact. The two care-giver relationship limbs are alternatives. Regressions cover 17/18 child age boundaries, 19-year-old substantial contact without daily-care responsibility, and exclusion at age 18. Source mapping: source/section-1-child-and-caregiver-definitions.md.


## Verification checkpoint — 19 December 2026 (section 1 child/care-giver thresholds)

Code commit `c7fcdff8fc43468d69169398c25f98c5e2c90930` passed GitHub Actions [run 50483133205](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/50483133205): pinned Lean setup, whitespace, proof-hole scan, aggregate build and executable inventory. The verified model includes child under-18 and care-giver strictly-over-18 thresholds, with the alternative daily-care/substantial-contact limb and age-boundary regressions.


## Section 1 disability definition — 19 December 2026

Added a typed disability assessment preserving the six statutory impairment categories (physical, sensory, communication, intellectual, mental and psychological), the moderate/severe limitation threshold, and the required causal link between impairment and limitation of functioning or daily activities. A positive sensory/moderate case and a negative no-limitation case are compiled in Verification.lean. Severity and causal/functional facts remain evidence inputs, not automated findings. Source map: source/section-1-disability-definition-audit.md.


## Verification checkpoint — 19 December 2026 (section 1 disability definition)

Code commit `c1b4687c4b9d05edf2f1f55d2ea3f540bb15323c` passed GitHub Actions [run 50483268226](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/50483268226): pinned Lean, whitespace, proof-hole scan, aggregate build and executable inventory. The new disability definition assessment and its positive/negative regressions are included in the successful full graph.


## Older-person external definition and pending amendment — 19 December 2026

The DVA's “older person” references now have an explicit external statute interface to Older Persons Act 13 of 2006 s 1. The operative threshold remains male 65+ and female 60+. Older Persons Amendment Act 1 of 2025 (assented 3 Nov 2025; GG 53641, 6 Nov 2025) would substitute a gender-neutral 60+ threshold, but the official gov.za status page still lists it as “To be proclaimed”. The model therefore preserves the existing definition until commencement evidence is found. A non-specified category returns none/undetermined rather than an invented rule. Boundary tests and the source audit are in source/older-person-definition-external-statute-audit-2026-12-19.md.


## Verification checkpoint — 19 December 2026 (older-person external definition)

Code commit `9c089bbc4eb2eb21bee0b886e812652b29701d93` passed GitHub Actions [run 50483417819](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/50483417819): pinned Lean setup, whitespace, proof-hole scan, aggregate build and executable inventory. The current Older Persons Act age thresholds and explicit unknown result for categories not specified by the operative definition compile and pass the regression suite.


## Effective-dated ministerial responsibility — A4 closure (19 December 2026)

A4 is closed for the identified executive transfer. Proclamation 199 of 2024, GG 51368 (11 October 2024), schedule p. 242, transfers administration and statutory ministerial powers/functions for the Domestic Violence Act from the Minister of Justice and Correctional Services to the Minister of Justice and Constitutional Development. Although the Gazette was published on 11 October 2024, the proclamation states that the transfer is effective from the President's assumption of office on 19 June 2024. `DomesticViolence/Institutions.lean` contains the two responsibility intervals, the effective-date selector `ministerResponsibleOn` and compile-time regressions for 18 June 2024, 19 June 2024 and 19 December 2026. The model does not collapse this executive portfolio into the Director-General, NDPP, National Commissioner, Civilian Secretariat or section 18B departmental Directors-General. The official source and bounded later-transfer search are recorded in `source/SOURCE_CURRENCY_AUDIT_2026-12-19.md`. This does not close the repository-wide source currency audit or bidirectional traceability.


## Statutory reporting-date documentation correction (19 December 2026)

A cross-document audit found stale dates in the completion specification, decision log, section 18B source-status note and delegated-instrument narrative. These incorrectly treated publication/commencement on 28 January 2022 as assent for s 19A, and treated the 2021 Amendment Act's 14 April 2023 general commencement as the trigger for s 18(5)'s historical six-month first-submission deadline. The records have been corrected: s 19A assent was 25 January 2022, its twelve-month date was 25 January 2023, and the initial failure report was due before the end of February 2023; s 18(5)'s six-month first-submission date is 15 June 2000, measured from principal Act commencement on 15 December 1999. The corrected source authority is `source/section18-reporting-obligations.md`; no Lean source changed in this documentation correction.


## Section 1 functionary qualification — 19 December 2026

Corrected the functionary model after a paragraph-level audit found that a flat class enumeration obscured two statutory designation conditions. The definition now distinguishes the directly enumerated routes (registered medical practitioner, social worker, educator and DVA care giver), the two DG Health section 18B routes (National Health Act health-care personnel category designated as functionary; public-health-establishment employee whose category is so designated), and the separate Ministerial Gazette designation under section 2A(1). `FunctionaryQualification` and `IsFunctionary` encode these alternatives without assuming the content of unavailable directives/notices. Positive derivation regressions prove the DG Health designation cannot be omitted for either conditional route. Source map: `source/section-1-functionary-definition.md`. This is a targeted A5 increment, not completion of all definitions or incorporated external-law interfaces.


## Section 1 definitions — expanded semantic batch and verification (19 December 2026)

The A5 workstream received a further substantive batch. In addition to the previously recorded close-relationship, child/care-giver, disability, older-person, complainant/respondent/third-party and functionary models, the current batch adds:

- Educator activity and institution classes, including the express rule that an exclusively extracurricular appointment is not disqualifying.
- Electronic network/service/provider predicates preserving the ECA incorporation, computer-system inclusion, wholly-or-mainly conveyance threshold, broadcasting exclusion and Chapter 3 licence/exemption condition.
- Electronic communications identity-number and non-electronic communication distinctions; electronic payload disclosure; and the three disclosure routes, with view/copy/download accessibility required only for network storage and link disclosure.
- Emergency monetary relief as separate compensation and maintenance alternatives, including the seven enumerated compensation heads, the before/at-issue temporal limit and domestic-violence causation; and the maintenance care, respondent-duty and pending-Maintenance-Act-proceedings conditions.
- Institutional and imported definitions for the district magistrates' court, appointed clerk/assistant clerk, sheriff/acting sheriff, registered social worker, peace officer, SAPS member, Director-General and Minister; s 19 prescribed matters; the inclusion of regulations in “this Act”; capture manner/format/storage; integrated-repository purpose; and the s 6-specific interim-order exclusion.
- Medical-practitioner HPA registration and the separate National Health Act / DG Health s 18B gates for health-care personnel and public-health-establishment officials.

Source audits added or expanded: source/section-1-educator-electronic-communications-audit.md, source/section-1-institutional-repository-definitions.md, source/section-1-electronic-disclosure-emergency-relief-audit.md, and source/section-1-functionary-definition.md.

The ontology, traceability register, checklist, completion specification and formalisation guide were reconciled. The specification's stale placeholder examples were corrected: child application, national enforceability, statutory relationship-route membership and regulation 1 original-document categories are no longer unrestricted True placeholders. The external dependency count was corrected from 24 to 25. WholeAct.lean module documentation was softened so the coverage register is not represented as complete semantic formalisation.

**Code verification:** commit 123030bd8e6994abd028534b4345808fa7de4de3 passed pinned Lean CI run [50486063524](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/50486063524), including the aggregate build and executable model inventory. This checkpoint covers the National Health Act designation tests and all preceding A5 definition regressions in that code tree. Later documentation commits do not change Lean source.

**Status:** A5 remains PARTIAL. This batch does not close every statutory definition, external-enactment currency, all section 18B directive evidence, or full paragraph-level traceability. It does not close B1–B10, C1–C11, D1–D6, E1–E4 or F1–F9.


## Domestic Violence Regulations — all 37 regulations now have typed model coverage (19 December 2026)

Added and integrated DomesticViolence/RegulationSemantics.lean. The module models substantive procedures for regulations 2–37; regulation 1's defined terms, document-original categories and electronic oath/affirmation rule remain in Regulations.lean. The new module covers Forms 1–42 where used by the regulation text, including reporting, notices, application/consent, ICMS/repository capture, safety monitoring, interim/final orders, subpoenas, ECSP directions/evidence/removal, warrants, breach, service, alternative service, appeals/reviews, financial assistance, legal aid, repeal/transitional savings and commencement.

The model deliberately preserves conditional branches: reasonable-possibility duties, consent exceptions, service/non-service alternatives, optional ECSP challenges/additional evidence/tariff orders, financial-assistance discretion, conditional Form 41/42 alternative service, and the distinction between service attempts and successful service. Regulation 32 is represented by separate authority, returns, electronic proof, non-service/alternative service and amended-document structures. Regulation 7's literal material-interest affidavit wording versus the Act's functionary route remains flagged for qualified legal review. Regulation 32's section 13(1)(b) interface remains an external condition.

Source map: source/r3289-regulations-full-formalisation.md. Checklist and traceability register now record model coverage for regulations 1–37. C1 remains PARTIAL: the typed model is not a substitute for paragraph-by-paragraph reconciliation against the Gazette, full field-level form schemas, external section 13(1)(b) analysis, and independent South African legal review.

**Code verification:** commit 350478a22dc2490c1f1af47f1976deacb5bd414b passed pinned Lean CI run [50487459148](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/50487459148), including aggregate build and executable model inventory. Later commits in this batch are source/documentation-only.


## Forms 5, 7–10 and 12–15 — field/content inventory batch (19 December 2026)

Added typed field/content inventories to DomesticViolence/FormSchemas.lean for Forms 5, 7, 8, 9, 10, 12, 13, 14 and 15. Form 8's 17 information sections are individually enumerated, with a separate receipt-confirmation structure. Form 10 distinguishes the non-service annexure. Forms 14 and 15 distinguish witness subpoenas from production subpoenas. Compile-time inventory counts and a receipt-completion test are in Verification.lean.

Source audit: source/forms-5-15-field-schema-audit.md. Checklist, traceability register and formalisation guide updated. These are content/field inventories, not yet complete executable form schemas: required/optional/conditional metadata, field types/cardinality, validation, actors/recipients, page coordinates, privacy classifications and end-to-end form scenarios remain open. Forms 16–17 and 20–42 still need inventories.

**Code verification:** commit 26c742222ff5149007c0fbc32e60e282287bcc4b passed pinned Lean CI, including aggregate build and model inventory. This commit includes the new Form 5, 7–10 and 12–15 inventory assertions.


## Prescribed-form inventory coverage — Forms 1–42 (19 December 2026)

FormSchemas.lean now has explicit field/content inventories for every Annexure Form 1–42. The inventory batches are documented in source/forms-5-15-field-schema-audit.md, source/forms-16-28-field-schema-audit.md and source/forms-29-42-field-schema-audit.md. Form 6A remains a separate 53-entry office-use-only schema, not an Annexure Form 43 and not part of the respondent-served Form 6.

Compile-time counts and targeted assertions cover the new Forms 5, 7–10, 12–17, 20–42 inventories. Code checkpoint commit 39d185680927c7b88f499fdcbad4c1910727ceac passed pinned Lean CI run [50488059073](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/50488059073), including aggregate build and model inventory.

**D3 status remains PARTIAL:** these are structured inventories, not fully executable forms. Required/optional/conditional status, exact field datatypes/cardinality, conditional visibility, validation, actors/recipients, page coordinates, privacy classification, cross-form referential constraints and end-to-end scenarios remain outstanding. D4 (Form 6A exact schema/office-use boundary) also remains open.


## R.7372, Form 6A and specification reconciliation — 19 December 2026

R.7372's regulation 1(1) “sign” amendment is now sourced and modelled with a distinct affixing/appending condition, and the ontology and source supplement are reconciled. Regression rejects a detached mark. Form 6A now has explicit applicability classes, office-use-only privacy metadata, and fixed multiplicity: four affected-person rows and two witness rows. Forms 1–42 have field/content inventories; Form 6A remains a separate 53-field schema. Exact field datatypes, requiredness, validation and end-to-end non-service data-flow proof remain open.

**Code verification:** commit b4bf75f43108e327b9156a96eeae25431201d46f passed pinned Lean CI run [50488387767](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/50488387767), including aggregate build and executable inventory. Subsequent changes in this batch are documentation/ontology-only.


## Form 6A typed field schema — 19 December 2026

Form6AField now has a total data-type mapping for all 53 semantic fields, in addition to group, applicability, office-use-only privacy and fixed-row multiplicity. Data classes distinguish names, identity/date, controlled choices, free text, addresses, telephone/email/contact/social-media, yes/no, attachment, person/witness rows, signature/mark, date and oath place. Regression examples cover representative field types. Exact controlled-choice values, requiredness, validation and end-to-end proof that no field enters respondent service remain open.


**Form 6A schema verification:** commit da44cc8d42037b61d4e2135f3b1b52fd4706e9eb passed pinned Lean CI run [50488628265](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/50488628265), including the exhaustive field mapping, fixed-row multiplicity, privacy and applicability regressions. The remaining D4 work is source-level requiredness/choice validation and end-to-end service-bundle isolation, not missing constructor coverage.


## National Instruction V04.00 additional operational model batch — 19 December 2026

Added typed predicates and regressions for station support-directory maintenance and member training; third-party telephone/in-person report dispatch and Form 2/Form 3 use; shelter/transport and medical/J88/SAPS 308 assistance; separate successful-service/non-service branches with initial contact as soon as possible after assignment; 24-hour service deadline; complainant whereabouts assistance if not served; 12-hour return after service or inability despite assistance; and 48-hour expiry-report deadline; SAPS 508(a)/(b), register and file controls; monthly incident reporting; and provincial monitoring/escalation. Conditionality was tightened so unsuccessful service does not require a successful-service return, and J88/SAPS 308 are required only where relevant. Source map: source/national-instruction-7-1999-v04-source-audit.md. C8 remains PARTIAL: all 57 pages still need paragraph-level dispositions and models, and three source discrepancies require authoritative resolution.


**National Instruction verification:** code commit b0aa042af196dfecc255332ba94fc9405ecd323e passed pinned Lean CI run [50489222597](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/50489222597), including aggregate build and executable model inventory. C8 remains open for complete paragraph-level coverage and authoritative resolution of the three source discrepancies.


## Act 14 of 2021 — provision-level amendment map (19 December 2026)

Expanded AmendmentChronology.lean from a broad “remaining amendments” bucket to a machine-readable map of every operative amendment Act section 2–26. The 25 entries map to 29 principal-Act provisions, including the grouped insertions of ss 2A/2B, 5A–5C and 18A/18B. Compile-time checks assert both totals and the two key grouped insertions. Source map: source/act14-2021-provision-amendment-map.md. This is a target map, not a redline; exact deleted/inserted paragraph comparison and transitional/savings analysis remain open.


**National Instruction timing verification:** commit 4006f311e1b598d9a1df8a6af0e1dbc8ff7131f5 passed pinned Lean CI run [50489636712](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/50489636712). The model now distinguishes initial contact as soon as possible, service by the 24-hour deadline, whereabouts assistance if not served, immediate complainant contact after service, service/non-service returns within 12 hours, and the 48-hour expiry report. Negative regressions reject missing assistance and missing immediate post-service contact.

**2021 amendment map verification:** commit 7accff1b9b44f34a7898bac6b1a5aea2cb736d2f passed pinned Lean CI run [50489895375](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/50489895375), including assertions for 25 amendment Act sections, 29 principal-Act targets and the grouped s 5A–5C and s 18A–18B insertions.


## External dependency interface register — 25 enactments (19 December 2026)

WholeAct.lean now has 25 unique typed external-statute keys, dependency-basis classifications, candidate DVA provision/context anchors and explicit version-status flags. The Prevention of Family Violence Act 133 of 1993 is correctly marked historical predecessor/repeal only; the other 24 current/potentially current enactments are explicitly marked as lacking a verified current-version/effective interval. Empty anchors are deliberate crosswalk gaps, not assertions of irrelevance. Source map: source/external-dependency-interface-register.md. E1 is PARTIAL (typed register/count complete; completeness of the set and missing instruments still require audit); E2 remains open pending authenticated relied-on provisions, full version intervals and semantic interfaces.

**Code verification:** commit 697a09a1be00cf47e7df7c8b12c367d9119ff03e passed pinned Lean CI run [50490238149](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/50490238149), including aggregate build, model inventory and unique-key assertions.


## Section 1 definition coverage — all 52 terms (19 December 2026)

The working consolidated section 1 text's 52 defined terms are now mapped to a Lean declaration, type or predicate in source/section-1-definitions-coverage-matrix.md. The former matrix omitted “capture”; its existing Lean predicate `IsDvaCapture` is now included. The related-person definition was newly formalised as three separate alternatives: family membership, household membership, or court-assessed close relationship. The latter does not inherit the shared-residence condition from the separate domestic-relationship route. Positive/negative regressions cover each route and reject absent/incomplete judicial assessment.

**Code verification:** commit 2d69e442f5d7f44749a9816e4a1bec0b198366ac passed pinned Lean CI run [50490805302](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/50490805302), including aggregate build and model inventory. A5 is now PARTIAL (term-level coverage complete against the working consolidation); incorporated external enactment versions/effective intervals and cross-section use remain open under E2 and B1–B10.


## Repository SOP and milestone navigation — 19 December 2026

Added root `AGENTS.md` as the repository operating contract for contributors and coding agents. It defines the document authority hierarchy; primary-source and effective-date requirements; legal-modelling constraints; the A–F execution sequence; regression, build and exact-commit CI requirements; completion/status criteria; main-branch change control; and mandatory synchronisation of the checklist, progress ledger, unresolved issues, traceability, decisions, source notes, ontology and README.

Updated `README.md` with links to `AGENTS.md`, the controlling A–F milestone groups and the living governance records. The public workstream summary now records the selected actor-attributed open-textured assessment coverage and links to `source/open-textured-standards-audit.md`. Corrected the milestone section anchors to match the actual checklist headings.

**Scope:** documentation/governance only. No Lean source or legal interpretation was changed by these SOP commits. The latest code-validation run at the time of this update remains [CI run 50492330237](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/50492330237), on code commit `697481a9d9bcd001e76723ffa8fa8639640a90d0`; the aggregate Lean build succeeded but the executable inventory failed on an actor-attribution projection type mismatch at `DomesticViolence/ArrestAndEntry.lean:152`. This remains open and must be fixed and revalidated before claiming code verification. README commit: `e9e601d4b652cec3e83c5cec121704c417932cbb`; AGENTS commit: `a1fba774bb2bf2dc5affb3bd7a5810a9f826950d`; final README reconciliation commit: `a073066c40e6a8e00185feae718423ac79434918`.


**Section 3A verification repair (19 December 2026):** fixed the actor-qualified reasonable-suspicion projection in `DomesticViolence/ArrestAndEntry.lean`. The prior theorem's positional conjunction projection selected the remainder of the entry predicate instead of the SAPS-member decision-maker equality; the revised proof destructures the complete `Section3AMayEnter` conjunction and returns the two intended facts explicitly. Commit: `fea18fcee1a2baa900a34941d8e7dcb18caae575`. Exact-code CI run [50500104134](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/50500104134) was queued when this entry was prepared; compilation and executable inventory remain unverified until that run completes. This repairs a verification regression only; it does not close the section 3A legal-source or semantic audit.


## Sections 2A and 2B — actor-attributed reasonable-grounds assessments (19 December 2026)

Added `ReasonableGroundsAssessment` to `DomesticViolence/Model.lean`, preserving belief and suspicion as alternatives and recording the decision-maker separately from evidence provenance. Updated `Reporting.lean`: s 2A now requires a functionary-attributed determination; s 2B accepts either the independent knowledge limb or an adult-reporter-attributed reasonable-grounds determination. The statutory knowledge alternative remains unqualified. Added regression cases for the functionary/adult reporter actor boundary, rejection of the wrong actor, absence of a belief/suspicion determination and the independent suspicion alternative.

Updated the B10 checklist, source audit, section 2A/2B primary-source note, traceability, ontology and U-025 issue description. This is a targeted partial increment; it does not close B10, B3, U-025 or the full form/directive work.

**Code commit:** `7a1437b799aaa09d20a0bc36c790877523e0edb7`. **Exact-commit CI:** [run 50500469018](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/50500469018), queued when recorded; no pass is claimed.


## Sections 3(1)–(2) — peace-officer-attributed arrest thresholds (19 December 2026)

Replaced the bare reasonable-suspicion and reasonable-grounds-belief propositions in `Section3ArrestFacts` with typed assessment records. Section 3(1) now requires the reasonable-suspicion determination to be made by the attending peace officer; section 3(2) requires the reasonable-grounds belief to be made by that peace officer. The separate discretionary/mandatory thresholds, respondent-at-scene distinction and offence-element distinction are preserved. Added negative regressions showing that an adult reporter's suspicion or belief cannot satisfy either arrest power. Updated the B10 checklist, source audit, README, traceability and ontology.

**Code commits:** reporting assessment `20d3b5278be57191ebaca2b63d3fe97713e59743`; section 3 actor attribution `968699da4596b888467836000a8c22fbaa487a05`; theorem projection repair `a317a535391e24d3a495dfbafa73ee6d0883b464`; final regression projection `f5cececc83b3e04762896fa82aedd3ab641a7ddb`. Exact-commit CI [run 50500690248](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/50500690248) was queued at the time of this entry. Earlier reporting CI [run 50500469018](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/50500469018) failed in `Reporting.lean` because the s 2A projection still returned the assessment structure rather than its `Determined` proposition; that was corrected in commit `20d3b5278be57191ebaca2b63d3fe97713e59743`. No passing result is claimed pending the final run.


## Reporting assessment actor-gate refinement (19 December 2026)

The first B10 reporting batch exposed a modelling weakness: a shared assessment predicate that accepted either functionary or adult reporter did not, by itself, enforce the correct actor at each statutory route. Added role-specific `FunctionaryDetermined` and `AdultReporterDetermined` predicates; s 2A now uses only the former and s 2B's belief/suspicion limb only the latter. Section 2B knowledge remains independent. Regressions now test wrong-role rejection and the correct adult-reporter positive case. This is a substantive correction to the initial abstraction, not merely a test adjustment.

The previous exact-commit runs failed successively on stale s 2A theorem projection and incomplete regression record migration; those failures were diagnosed from the executable inventory logs and corrected. The latest code commit is `e19a54c099309327c324455cd3fec9332689395e`; exact-commit CI [run 50500838068](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/50500838068) is queued. No passing result is claimed.


**Verification correction:** the role-specific reporting refinement was followed by a final regression-proof adjustment in `DomesticViolence/Verification.lean`. The exact code head is now `f1f0a91186a5565b3211dbbf493fbaee94a5d7b8`; CI run [50500923102](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/50500923102) is the authoritative exact-head check and remains in progress. Earlier failures are retained in the ledger rather than overwritten. The previous run [50500838068](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/50500838068) exposed that the initial generic assessment allowed the wrong reporting actor; role-specific predicates were added, and run [50500923102](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/50500923102) must verify the correction.


**Final actor-gate regression adjustment:** run [50500923102](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/50500923102) exposed one remaining simplification gap in the section 2B no-knowledge negative case after the new role-specific predicate was introduced. The regression now unfolds `AdultReporterDetermined` explicitly. Latest code commit: `e643d9f16decabad0f24dd1fc57df82ac2e06c07`; exact-head CI [run 50501026834](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/50501026834) is queued. The preceding build succeeded; the executable inventory reached the verification module and failed only at that remaining regression proof.


**Verification passed:** exact code commit `f1f0a91186a5565b3211dbbf493fbaee94a5d7b8` passed pinned Lean CI [run 50501026834](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/50501026834). Both `lake build` and `lake exe dvaFormalisation` completed successfully; whitespace and proof-hole checks also passed. This verifies the code head only. Subsequent documentation-only README and issue-ledger commits do not alter that Lean source.


## Regulations 4–5 — reporting-trigger alignment with the Act (19 December 2026)

The official R.3289 Gazette (GG 48428, 14 April 2023), printed p. 270, assigns regulation 4's reasonable-grounds belief/suspicion to the functionary and regulation 5's knowledge/belief/suspicion to the adult reporter. `Regulation4ReportingTrigger` now requires `FunctionaryDetermined`; `Regulation5ReportingTrigger` preserves knowledge as an independent alternative and otherwise requires `AdultReporterDetermined`. The reporting procedure remains signed Form 2/Form 3 with hand or electronic submission to the named recipient classes. Regressions reject the wrong actor, retain the knowledge route and test the reporting duties. Source audit, traceability and B10 checklist updated.

**Code head:** `e1f701ffd717a716dfd6111403d55ab4f4d4d36b`. Exact-commit CI has not yet been observed; no pass is claimed. The earlier reporting/arrest assessment code head `f1f0a91186a5565b3211dbbf493fbaee94a5d7b8` passed run [50501026834](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/50501026834).


**Regulation theorem caller correction:** the first exact-code run [50501201463](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/50501201463) passed `lake build` but the executable inventory identified two downstream theorem signatures still using the former Boolean fields. Both now consume `Regulation4ReportingTrigger` / `Regulation5ReportingTrigger` directly. Latest code commit `6a72b6a179edc9cb4259174aa96034d97748d09b`; exact-head CI [run 50501299120](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/50501299120) is queued. The earlier failure is retained as evidence; no green status is claimed yet.


**Regulation 5 regression proof correction:** run [50501299120](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/50501299120) passed the full library build and reached the executable inventory, where the negative regulation 5 case required the new trigger predicate to be unfolded explicitly. The regression proof now unfolds `Regulation5ReportingTrigger` and its actor-specific assessment. Latest code commit `2a301d447dc0a75cb5ff31433900dc34a58cbb9e`; exact-head CI [run 50501392457](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/50501392457) is queued. No passing result is claimed.


**Final regulation 5 negative-case correction:** run [50501392457](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/50501392457) again identified that the second (negative) regulation 5 compliance example retained the old simplifier invocation; the positive example had already been corrected. The negative example now unfolds the trigger and actor-specific assessment as well. Latest code commit `4d1889652565ceee1aabef0582a73b91ef455923`; exact-head CI [run 50501487543](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/50501487543) is queued. The library build passed in the preceding run; only the negative verification proof remained.


## Regulation 32(15) — applicant-attributed likelihood of alternative service (19 December 2026)

The official Gazette, GG 48428 (14 April 2023), regulation 32(15) and Form 41, require the person seeking alternative service to give reasons why the proposed method will result in successful service. Form 41 makes the actor attribution explicit: the declarant states their belief. This is not a court finding; the court's authorisation under regulation 32(16) and Form 42 is a distinct later act. Integrated `LikelihoodAssessment.ApplicantDetermined` into `Regulation32NonServiceAndAlternative`; added regressions rejecting a court-attributed conclusion and a non-positive applicant conclusion. Updated source audit, Gazette source record, traceability and B10 checklist.

**Code commit:** `4ce6131de411b3334d5bdd1dfcd586dca756ab9a`. Exact-head CI [run 50501607114](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/50501607114) is queued. The preceding run [50501487543](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/50501487543) exposed one remaining negative regulation 5 simplification; commit `4d1889652565ceee1aabef0582a73b91ef455923` fixes it, and the new run verifies both that correction and the regulation 32 increment.


**Regulation 32 positive-case proof correction:** run [50501607114](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/50501607114) passed the full library build and failed only because the positive Form 41 example did not unfold `LikelihoodAssessment.ApplicantDetermined`. The example now unfolds that predicate. Latest code commit `2ed96ae3b2378242e7556047a531540932390499`; exact-head CI [run 50501695875](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/50501695875) is queued. No pass is claimed yet.


**Role precision refinement:** Form 41 permits the complainant, a person acting on the complainant's behalf, the respondent or the clerk of the court to make the request. The role is therefore not necessarily the protection-order applicant. Replaced the overly narrow `applicant` attribution with an explicit `serviceRequester` decision-maker and `LikelihoodAssessment.ServiceRequesterDetermined`; updated all Form 41 regressions and source/traceability descriptions. Latest code commit `b583ab96b0fcb42455e6fb2f52c87c682e462e5f`; exact-head CI will verify the role refinement.


**Verification passed:** exact code commit `b583ab96b0fcb42455e6fb2f52c87c682e462e5f` passed pinned Lean CI [run 50501762424](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/50501762424), including `lake build`, `lake exe dvaFormalisation`, whitespace and proof-hole checks. This verifies the regulation 4/5 and 32(15) changes together with the preceding s 2A/2B and s 3 work. A subsequent wording-only test-comment correction is commit `24e9a0664008ffcdc4d742256bff0669800386d9`; it does not alter the verified proof.


## Section 15(1) — court-attributed conduct assessment for discretionary costs (19 December 2026)

Replaced the three bare conduct propositions in `Section15DiscretionaryCostsFacts` with `Section15ConductAssessment`. The assessment records a judicial decision-maker and preserves frivolous, vexatious and unreasonable conduct as independent alternatives. The statutory permission uses the court's conclusion; `Valid` separately records evidence provenance. Regressions test each alternative, reject an applicant-attributed conclusion and ensure evidence-record sufficiency is not silently imposed as an extra statutory element. Updated the section 10–16 source note, B10 audit, traceability, checklist and U-029.

**Code commit:** `1827a8b5bca0583fac406d28facfe14804ab1b01`. Exact-head CI is pending; no pass is claimed.


**Verification passed:** exact code commit `1827a8b5bca0583fac406d28facfe14804ab1b01` passed pinned Lean CI [run 50501915359](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/50501915359). The aggregate library build, executable model inventory, whitespace check and proof-hole check all passed.


## B10 scope correction and Whole-Act reporting reconciliation (19 December 2026)

A source-text audit found no "just and equitable" phrase in the current consolidated Domestic Violence Act. The unused generic `JustAndEquitableAssessment` placeholder and its non-statutory test were removed; the repository no longer counts a standard without a provision-level legal hook. `LikelihoodAssessment` is now integrated into R.3289 regulation 32(15)/Form 41, and `NecessityAssessment` remains integrated into s 3A and related entry models.

Also removed the parallel Boolean reporting abstraction in `WholeAct.lean`: `FunctionaryReportAssessment` / `AdultReportAssessment` are now aliases to the operative `Section2AReportFacts` / `Section2BReportFacts` models in `Reporting.lean`. The Whole-Act regression now projects the full s 2A compliance theorem, including the functionary-attributed assessment, prescribed form, reasons, submission and risk-assessment duties. This closes a source of semantic drift between the whole-act inventory and operative reporting module.

**Code commits:** `b0c9a22fdaf999c66a1921ee44fe68115cc10ad4`, `11d868503739659954895e1dd4bcb4556b47e720`, `fcbd490f3f851982d890e9f323414f66b526e78a`, `7dacd45f8aec2d543121e565b39fdb72745779b4`. Exact-head CI is pending; no pass is claimed.


## National Instruction paragraph 10 — actor-attributed threshold discrepancy (19 December 2026)

The full SAPS V04.00 text (R.3364/GG 48517) assigns paragraph 10(2) private-entry suspicion and paragraph 10(3)(c) mandatory-arrest suspicion to "the member". The Act's s 3(2) threshold remains a distinct reasonable-grounds belief by a peace officer. Replaced bare propositions in `NationalInstructionAudit.lean` with typed assessments: `SAPSMemberDetermined` for the Instruction's suspicion and `PeaceOfficerDetermined` for the Act's belief. The private-entry threshold is likewise member-attributed. Added regressions rejecting cross-attribution while preserving the legal threshold discrepancies. Updated the NI source audit, operational formalisation note, traceability, B10 source audit and U-037. The penalty and substantive threshold conflicts remain open for authoritative clarification/legal review.

**Code commit:** `5252797f55a8622026145e51acd6ce5a73ab75ab`. Exact-head CI [run 50502374788](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/50502374788) is queued; no pass is claimed.


**Verification passed:** exact code commit `5252797f55a8622026145e51acd6ce5a73ab75ab` passed pinned Lean CI [run 50502374788](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/50502374788), including full build, executable model inventory, whitespace and proof-hole checks. The instruction and Act thresholds remain separate; the run verifies actor attribution, not the legal merits of the discrepancies.


## Good-cause assessment — section 10(2) and R.3289 regulation 20(6) (19 December 2026)

Added `GoodCauseAssessment` with a court-only determination predicate and a separate evidence-provenance validity check. Section 10(2) variation/set-aside now requires the court-attributed good-cause determination alongside material change, proper service and the free/voluntary complainant-application condition. Regulation 20(6) uses the same court-attributed trigger for the Form 27 variation/set-aside order and subsequent provider service. Regressions reject an applicant's assertion as a substitute for the court's determination and exercise the regulation 20 conditional order branch. Updated section 10 and R.3289 source records, B10 audit, traceability, checklist and U-029.

**Code commit:** `c032448e455e1ba9554c62b0a6bd4a475736fe35`. Exact-head CI [run 50502577654](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/50502577654) is queued; no pass is claimed.


**Good-cause regression correction:** run [50502577654](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/50502577654) passed the full library build and identified one remaining simplifier omission in the regulation 20 no-good-cause example. The example now unfolds `GoodCauseAssessment.CourtDetermined`. Latest code commit `7b1f67580d563fc2baf016cc37ec1759ddf9e4c6`; exact-head CI [run 50502665112](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/50502665112) is queued. No passing result is claimed yet.


**Verification passed:** exact code commit `7b1f67580d563fc2baf016cc37ec1759ddf9e4c6` passed pinned Lean CI [run 50502715034](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/50502715034), including the full build, executable model inventory, whitespace and proof-hole checks.


## Section 5B(6) — court-attributed good cause for provider-order variation (19 December 2026)

Replaced `goodCauseShown` in `Section5BRemovalChallengeFacts` with `GoodCauseAssessment`; the court's decision to vary/set aside the provider removal order now requires `CourtDetermined`. Added a positive court-finding regression and a negative applicant-attribution regression. Updated the section 5B source note, B10 audit, traceability, checklist and U-028.

Also removed the unused parallel Boolean `VariationApplication` model from `Procedure.lean`; section 10 variation merits now have one authoritative implementation in `ProceedingsAndCosts.lean`, using the court-attributed good-cause assessment.

**Code commits:** `1a0678e852da8f278de1529c981259f63b8dbcef`, `387afc5bdfb438c8681277314fd1e42731939657`, and `5697ee71f02c488f94de180cdd5dfab879a903d6`. Exact-head CI is pending; no pass is claimed.


**Procedure duplicate-removal syntax correction:** run [50502839011](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/50502839011) passed the library build but rejected two adjacent Lean documentation comments left after removing the obsolete variation model. Converted the explanatory note to an ordinary block comment. Latest code commit `4a5ee01a44c1cdeb00f6d2f1ee9977ba12f7df6a`; exact-head CI [run 50503013546](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/50503013546) is queued.


**Verification passed:** exact code commit `4a5ee01a44c1cdeb00f6d2f1ee9977ba12f7df6a` passed pinned Lean CI [run 50503013546](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/50503013546), including full build and executable model inventory. This verifies the section 5B court-attributed good-cause branch and the removal of the obsolete parallel variation model.


## Section 4A(6) — court-attributed residence and personal-safety grounds (19 December 2026)

Replaced the two bare section 4A notice-issuance propositions with typed assessments. Joint residence now requires `ReasonableBeliefAssessment.CourtDetermined`; the personal-safety threat requires `ReasonableSuspicionAssessment.CourtDetermined`. The sworn/affirmed-information requirement and discretionary "may issue" structure are preserved. Added negative regressions rejecting an applicant's belief and a peace officer's suspicion as substitutes for the court's findings. Updated the section 4 source record, B10 audit, traceability, checklist and README.

**Code commits:** `505825f108294f80fc07dacf9e5eaedc2a667cca`, `4bb17e796cb1e5f9b7ad6580aac58a674857b3f3`, `c4701470468040cd55019737b73545e07f785557`. Exact-head CI is pending; no pass is claimed.


**Verification passed:** exact code commit `c4701470468040cd55019737b73545e07f785557` passed pinned Lean CI [run 50503147369](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/50503147369), including the complete model inventory. Section 4A court-attribution regressions are verified.


## D2 — R.5966 Form 6 field-to-source locator increment (19 December 2026)

Extended `DomesticViolence/Form6CurrentVersion.lean` with a total mapping from every detailed Form 6 field group to its prescribed section and printed Gazette page(s), covering pp. 25–31. The mapping preserves page-spanning incident/history groups. Added explicit source-qualification lists for the representative-applicant block ("if applicable") and respondent particulars ("if known"/availability-qualified), and identified the 18 requested-prohibition/additional-condition fields as applicant selections rather than findings or existing court orders. Added compile-time and executable regressions for complete page/section locators and these source distinctions.

Updated the Form 6 source audit, D2 checklist, traceability and README. This is a material D2 increment, not closure: exact PDF coordinates, complete required/optional/conditional status, field datatypes, validation, actors/stages and end-to-end Form 6/Form 6A information-flow scenarios remain outstanding.

**Code commits:** `a78b92d9633ba5fe0bb9587d53df6836ee09494b` and `95878272f4ca058680ef3b13fc28835c0571ab80`. Exact-head CI is pending; no pass is claimed.


**Verification passed:** code commit `95878272f4ca058680ef3b13fc28835c0571ab80` passed exact-head pinned Lean CI [run 50503871082](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/50503871082). The full aggregate build, executable model inventory, whitespace gate and proof-hole scan passed. This verifies the new Form 6 section/page locators and source-qualification regressions. Documentation-only synchronisation commits followed; the final documentation head has its own CI run.


## D4 — R.5966 Form 6A field-to-source locator increment (19 December 2026)

Added `Form6AField.printedPages` for all 53 prescribed fields in `DomesticViolence/Regulations.lean`, mapping each to its printed Gazette page or page span (pp. 31–34). Added compile-time regressions requiring every field to have a non-empty in-range page locator and retaining the office-use-only/not-for-respondent-service classification for every field. Added an executable aggregate regression in Verification.lean.

Updated the Form 6A source audit, D4 checklist, traceability and README. D4 remains partial: exact coordinates/visual PDF reconciliation, controlled-choice values, requiredness, conditional visibility, validation and end-to-end proof that no Form 6A field enters a respondent-facing service bundle remain open.

**Code commits:** `7cefbb278ce74b5f5d5dec8d4464d41876585102` and `64cbcd236cdb9344e7dbd7b411555419f3e1da52`. Exact-head CI is pending; no pass is claimed.


**D2 qualifier refinement:** added `Form6FieldCompletionQualifier` and a total qualifier function distinguishing the expressly conditional representative block, respondent information qualified by availability, urgency-context fields, applicant-selected relief, repeatable content, fixed annexure index and oath-option deletion instruction. Fields with no express qualifier are deliberately not classified as mandatory or optional by inference. Added regressions and synchronised the Form 6 source note, checklist, traceability and README. Code commits: `89b1b4abc3f751e7c4a8f961845b8fd825b3c02a` and `b6a30cbd46a9af049a64a362a7a52405b2f8df59`; exact-head CI pending.


**D4 verification and correction:** initial run [50504041167](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/50504041167) built the library but the executable inventory exposed a declaration-order error: the two Form 6A page-locator theorems appeared before `form6AFields` was defined. Moved the theorems after the inventory; exact corrected code commit `7eee9677bdae68d595924bc05ca4d15dcd038ae9` passed full pinned Lean CI [run 50504123956](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/50504123956), including the executable inventory. The page-mapping and privacy tests are therefore verified. Subsequent commits extend Form 6 qualifiers; their exact-head CI is pending.


## D4 — Form 6A visual field-type correction (19 December 2026)

Inspection of the official R.5966 PDF page images (printed pp. 32–33) exposed an over-classification in the original field-type inventory. Gender, race and marital-status cells are blank open-entry boxes, not closed controlled-choice lists. The audio-visual preference and commissioner oath-answer fields are also open-entry responses. Reclassified those fields as `freeText`, introduced a distinct `consentPathChoice` for the consent declaration, and retained the three explicit consent-exception checkboxes as controlled choices. Added compile-time and executable regression coverage.

Updated the Form 6A source audit, D4 checklist and traceability. This is a substantive correction based on the prescribed form image, not a stylistic change. Code commits: `5498507d30457ef8cdb49f7cddcaa23654fdef4e`, `8d90fa43fbc49563b7c2376ceec0d8a5e0a29081`, `89f842a13fccb8155a3e4dcf83eb14b4932e9fcc`. The final corrected code/regression head `8b99342c446b34dfe92c09639a6697a7c87b3398` passed the full Lean build and executable model inventory in [run 51166669733](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/51166669733).


**Verification passed:** Form 6A data-type correction commit `8d90fa43fbc49563b7c2376ceec0d8a5e0a29081` passed exact-head pinned Lean CI [run 50504428834](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/50504428834). The executable aggregate regression commit `89f842a13fccb8155a3e4dcf83eb14b4932e9fcc` also passed [run 50504441561](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/50504441561). This verifies the open-entry corrections and consent-path distinction. A subsequent boundary regression now asserts that the three explicit consent-exception checkboxes are the only controlled-choice fields and that no generic yes/no field is inferred; its exact-head CI is pending.

**D2 verification passed:** Form 6 explicit-qualifier regression commit `d3a4f44d00f3bc8ef38a634bb1207c35978bfd24` passed full pinned Lean CI [run 50504348564](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/50504348564), including aggregate build and executable inventory.


## C8 — National Instruction V04.00 topics 1–5 front matter and definitions (19 December 2026)

Added `DomesticViolence/NationalInstructionFrontMatter.lean`. Topics 1–2 now have reasoned contextual/interpretive dispositions rather than invented standalone duties; topic 3 models scope for SAPS members including reservists; topic 4 inventories all 15 cited regulatory-framework instruments without claiming their current legal effect; topic 5 enumerates all 23 definitions with exact Gazette page locators and semantic anchors. Existing Act definitions are reused through aliases rather than duplicated. The instruction-specific CSC commander definition is modelled with its two alternative routes. The weapon definition reuses canonical `WeaponClass` and formalises the residual-object limb's likely grievous-bodily-harm/dangerous-wound and assault-use conditions. Updated the 21-topic register so topics 1–5 are no longer labelled source-index-only, added regression coverage, and updated the source audit, traceability, checklist and README.

C8 remains partial: topics 6–21 still need paragraph-level completion; topic 5's external enactment references need version verification and independent legal review; the three recorded instruction/Act discrepancies remain unresolved.

**Code commits:** `44ca7babbd0fa107492c963528657ca7c5ab80d6`, `564eb2b77695a13e70623f9d2d4631624b33d439`, `e3e6028dc60a7fd8672aa470376e1f7c3f605460`, `e1b3c6bf8af0672e237851a9d0b7b57ba74d49db`, `3bf6c7477c9f5069b60822ae9cb59871387a2acd`, `ff93be2fd78db3db4b4ec4780d1cf93e062f0048`, `22b7516086998899e743c63ad3e1d070b8b44c44`, `c96a0b7319b88d6826b269448d1e9a76a53f2b17`. Exact-head full CI [51625638007](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/51625638007) passed for code head `99c5ee6512e78913770d035255f0eff8ec9457b8`, including whitespace validation, proof-hole scan, Lake resolution, full Lean build and executable model inventory.


## C8 — National Instruction V04.00 topics 9–10 expanded (19 December 2026)

Expanded `NationalInstruction.lean` with the topic 9 member scene-attendance duties and topic 10 scene-safety branches. The model now preserves the qualified "should not go alone" recommendation; outside/inside-building interview and danger branches; post-entry SAPS 206 recording and withdrawal/reasons; separate discretionary and mandatory arrest thresholds, attributed to the SAPS member; separation only where necessary; the all-suspected-respondents rule; and both topic 10(4) weapon-seizure grounds, statutory purpose, licence checking and unlicensed-firearm charge recording. Added positive, negative and conditional-path regressions. The topic register marks 9–10 as expanded operational clusters, not completed topics. Updated the source audit, C8 checklist, traceability and README.

**Code commits:** `eb3733674735e3472809cb0cdc183d92f0a09043`, `4058a3c92d567d09cbead4556348840001ebd482`, `17140e7d4f5c3647284a11fa6df9cb11a29df87d`, `7aad4553eac080f1465d232c31d0a30f069ca1fd`, `3d514ecba5a8b62d4c7b631605762251433572bf`. Exact-head CI pending.


**C8 topic 9–10 verification checkpoint:** code commit `714054781ea43edb2f4683e6bba9414b3dcecae3` passed pinned Lean CI [run 50505432022](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/50505432022), including full build and executable inventory. A subsequent refinement makes separation conditional on necessity rather than treating it as unconditional; its exact-head CI remains pending.


## C8 — National Instruction V04.00 topic 14 Form 1 language and acknowledgement (19 December 2026)

Added `NIForm1LanguageFacts` and `NIForm1LanguageRouteCompliant` to model the distinct official-language and non-official-language branches, including direct member explanation/communication, available interpreter/communicator, reasonable search with a person found, and reasonable search with no person found. Official-language routes preserve the use of translated Form 1. Added `NIForm1AcknowledgementFacts` to model Occurrence Book/SAPS 206 recording, CAS number when a docket is opened, complainant signature request, third-person witness certification if the complainant refuses/cannot sign, and the same procedure for a person acting on the complainant's behalf. Added positive/negative regressions, corrected topic 14's source page range to pp. 30–33, and marked it as an expanded selected cluster. Updated the source audit, C8 checklist, traceability and README.

**Code commits:** `443fa228e76aeef43616eb34b8e0aa20ecb4b3e8`, `e5125fb1da2a55873744d4179c627215d498d15f`, `913e08d6d231ced41a72e9006f82d349d7da5c78`, `2645247d1cd78e7a3ec282e7552ed336b6646e3e`. Exact-head CI pending.


## C8 — National Instruction V04.00 topics 12–13 shelter and medical assistance (19 December 2026)

Added `NIShelterAssistanceFacts`, `NIMedicalTreatmentAssistanceFacts` and `NIAssistanceRecordingFacts` to `NationalInstruction.lean`. Topic 12 now models baseline shelter assistance and provider particulars, requested organisation contact/transport, and police-vehicle transport only as a last resort where available and no other transport exists, with own-risk notification. Topic 13 models the treatment enquiry, conditional assistance, J88/SAPS 308 issuance for registered-practitioner completion when a charge is laid, transport where possible/available, and the same police-vehicle constraints. Shared recording logic covers Occurrence Book/CAS at the CSC and SAPS 206 elsewhere, with observed injuries in medical-assistance records. Added positive/negative regressions; corrected topic 9/13 page spans; marked topics 12–13 expanded; updated source audit, C8 checklist, traceability and README.

**Code commits:** `3974787e33be35bfad70cf788b837aada551ca56`, `f39c43f4a2034c81fa14c16c88bcb34f93b832bf`, `0f22aeff39b7b407b478041d11f88126a7a5567d`, `781d313a06f7ec84b58c6c921ff8a8d29743a9c6`, `4d8a1468e57953076f8f1c7f5363fba404d78885`. Exact-head CI pending.


## C8 — National Instruction V04.00 topic 11 general assistance (19 December 2026)

Added `NIGeneralAssistanceFacts` for reasonably required assistance, docket opening and registration when a criminal charge is laid, the prohibition on diverting the complainant to counselling/conciliation instead of opening a docket, and optional family/friend support contact constrained by reasonableness. The requirement to follow National Instruction 2 of 2012 is represented as an external dependency, not an invented formalisation of that instrument. Added positive/negative regressions, corrected topic 11's page span to pp. 26–27, marked it as an expanded selected cluster and updated source audit, checklist, traceability and README.

**Code commits:** `2bb35d58d304bca7cf321fec66f126ce4b46d354`, `4f7cfb0d7df8d166ff1dc544c918cd27ef1237f7`, `af7d842874a2ff64a3aec498c0b27dac38a12f79`, `f83e5a0c08be8b5b4c201c2606a71b13f23f8e06`. Exact-head CI pending.


## C8 — National Instruction V04.00 topics 17–18 expanded (19 December 2026)

Formalised topic 17 (printed pp. 48–50) and topic 18 (pp. 50–52) in `DomesticViolence/NationalInstruction.lean`.

Topic 17 now distinguishes misconduct from its allegation, prompt investigation/finalisation, commander-initiated disciplinary proceedings, the exemption application and supporting-document bundle, 30-day and 14-day escalation stages, immediate provincial submission on agreement, the 30-day no-response status follow-up, monthly disciplinary progress/implementation reporting and Provincial Compliance Forum representation.

Topic 18 now distinguishes SAPS 508(e) allegation reporting and SAPS 508(f) outcome reporting, each on its own 48-hour clock and each to the three prescribed offices; station-level records; the monthly SAPS 508 chain due before the third, seventh and tenth working days; carry-forward of unresolved matters under the original monthly serial; and the seven prescribed outcome codes. Topic 19 incident statistics remain separate.

Added executable positive/negative regressions for recipient omissions, report deadlines, monthly destinations and serial retention. Updated the typed 21-topic register to mark topics 17–18 expanded and correct their page spans to pp. 48–50 and 50–52. Updated source audit, traceability, checklist and README.

Official source: [National Instruction 7/1999 V04.00, topics 17–18](https://www.gov.za/sites/default/files/gcis_document/202305/domesticviolence7-1999.pdf).

**Code commits:** `ad39418380c24183726433608e717fb4bcca55fd`, `838cc50d859f33947be7c26eacf601ac5c847df9`, `40540f693509fb79581755221875bea378147faa`. Exact-head CI pending.


## C8 — National Instruction V04.00 topic 15(1) safety-monitoring execution (19 December 2026)

Expanded topic 15(1) with `NISafetyMonitoringAssignmentFacts`, `NISafetyMonitoringInteractionFacts` and `NISafetyMonitoringFileControlFacts`. Coverage includes immediate assignment, court-directed contact/visit intervals, danger response, respondent service within 24 hours without the Annexure, mode-appropriate explanation of member authority, immediate post-service complainant contact, whereabouts assistance and Pocket Book records, 12-hour service/non-service returns, interaction enquiries about complainant/related-person harm, property and animals, date/time and response records, conditional medical/shelter/charge referrals, Occurrence Book email and Pocket Book visit records/signatures, single Form 11 within 48 hours, monthly file 39/4/2/3 and proof of clerk receipt. Added positive/negative regressions and marked topic 15 expanded. Topics 15(2)–(4) remain partial. Updated source audit, C8 checklist, traceability and README.

**Code commits:** `90d93b4e3c7a5079b2d5441f47552020478dc03d`, `dee7df29c3aa9f8c8a7c9d37de172a2865b4adf6`, `b881e57a5023ff41730ffc4a29f1de8a337cfcef`, `e0a013a61733d587cf83c3cf6da9e3204dafa8e8`. Exact-head CI pending.


## C8 — National Instruction V04.00 topic 15(2) court-ordered weapon seizure and custody (19 December 2026)

Added `NIParagraph15_2WeaponCategory` and `NICourtOrderedWeaponSeizureFacts`. The model covers the court-order/possession-or-control trigger, seizure and station hand-in, SAPS 13 tagging, court-determined retention, FCA ss 102/103 procedure for the source-listed categories, NI 8/2017 and Standing Order (General) 336 exhibit procedures, court-only disposal and return, and the final-protection-order licence/permit/competency check, s 102 fitness inquiry and Divisional Commissioner notification. Added positive/negative regressions.

The available official-PDF text rendering says "initiation firearm" in topic 15(2)(b), whereas topic 5(w) and the FCA category use "imitation firearm". The formalisation preserves the topic 15(2) wording as `initiationFirearmAsPrinted` rather than silently correcting it; added unresolved issue U-051 for authoritative page-image/erratum or SAPS clarification. Updated source audit, traceability, checklist and README.

**Code commits:** `c97486cebd2d5bb1ce98639c225fbe570091660c`, `6880328e7f90ad1461acac1173a419cf5f6a2a57`. Exact-head CI pending.


## C8 — National Instruction topic 15(5) property collection (19 December 2026)

Formalised topic 15(5), printed pp. 43–44. The new model limits accompaniment to the place and property specified in the protection order; makes complainant safety, not ownership adjudication, the member's purpose; requires audible demand and notice of purpose before entry into a private dwelling; requires reasonable alternative scheduling where the member cannot attend immediately and no other peace officer is available; and models the contempt consequence and conditional force/arrest powers after refusal. Force actually used must be reasonably necessary to overcome resistance. Added positive/negative regressions.

Updated the topic 15 source audit, traceability, C8 checklist and README. Topic 15 remains an expanded cluster rather than a claim of complete paragraph-level closure: topic 15(3) warrant/affidavit and Form 36 paths and topic 15(4) full service-route/deadline and recordkeeping details remain open.

Official source: [National Instruction V04.00, topic 15(5)](https://www.gov.za/sites/default/files/gcis_document/202305/domesticviolence7-1999.pdf).

**Code commits:** `98e0dd994d2afc2a6b29fb4acb6c4c0a3974bb89`, `4ca5aac63199a26113cdd85b4d309438ca0db154`, `7911ca04c0ed0e103bc8f40c525a00fd6d6bb44a`, `b8c204e23eeefb1e0e718a8e9e766c9d50505f4a`. Exact-head CI pending.


## C8 — National Instruction V04.00 topic 16 incident registers and file control (19 December 2026)

Added `NIIncidentRegisterEntryFacts`, `NIMunicipalPoliceIncidentTransferFacts` and `NIIncidentFileControlFacts`. Topic 16 now covers SAPS 508(a)/(b) completion and fresh entries regardless of prior records; station-commander accuracy; municipal-police report transfer (copy request/contact, red-ink entry, municipal serial in column 6 and CAS docket); monthly 39/4/2/3 files; Pocket Book and Occurrence Book reasons when no charge/arrest follows; SAPS 264 process-register entry under SO(G)307; separate 39/4/3/1 protection-order/notice/warrant files; SAPS 5 service records; inspection and approved disposal. Added positive/negative regressions, corrected topic 16 page range to pp. 44–47, marked it expanded, and updated source audit, C8 checklist, traceability and README.

**Code commits:** `f3eba53e8fff6d18011e7ab2f51379a3f13392d8`, `d3501151512e4bdf3a02b9deb5fab0f1b3b85ce8`, `abfb2b928adf5c7e7c094a4385720c5dcf06fdf6`, `fb3fe965e0e93da290d155e5cced47f3f75a450f`, `44c95b3e156004b4d1668d598bf22d0171ecba9f`. Exact-head CI pending.


## C8 — National Instruction topic 16 clerk-copy and inspection controls (19 December 2026)

Extended topic 16 beyond the SAPS 508(a)/(b), municipal-transfer, SAPS 264, file-reference and disposal controls. Added the topic 16(5) clerk duty to forward certified protection orders and warrants to the complainant's chosen CSC. Added distinct topic 16(9) first-level inspection (SO G301/G256), second-level inspection (NI 2/2015 and NI 13/2016) and provincial inspection (SO G225) controls. Added executable regressions for correct CSC routing and failure when a prescribed inspection instrument is omitted.

Updated the source audit, traceability, C8 checklist and README. The external SO/NI procedures are referenced but not represented as fully formalised; topic 16 remains an expanded selected cluster.

**Code commits:** `4a97e179269cdbf4b8a2356e728c91b5bedaafbd`, `9e4343e4995c11d754b31b5d8d90f553c925c809`, `01bbf99ca10589529a7999d4b2f2f26f2fa8dd1a`. Exact-head CI pending.


## C8 — National Instruction V04.00 topic 19 monthly incident reporting return (19 December 2026)

Added `NIIncidentMonthlyReturnFacts` and `NIIncidentMonthlyReturnHasAllCategories`. All fourteen prescribed return categories are represented as optional typed values, distinguishing an explicit zero from an omitted category; the s 102 inquiry category includes both count and status, and the arms/weapons count is limited to items kept in the SAPS 13 store. The compliance predicate requires all fourteen categories, supporting documents, station submission before the third working day, district consolidation of all stations before the seventh working day and provincial consolidation of all areas before the tenth working day. Added positive/negative regressions for complete zero counts, omitted categories and missed deadlines; corrected topic 19's page range to pp. 52–53; marked it expanded; and updated source audit, checklist, traceability and README.

**Code commits:** `e54aa65f7405742ab28f46f0f25182124c3f0dfc`, `3833fd72e2ce1aca2dacd43f2f627111b1aacd32`, `a5b5a3408e433a9cec8e5c843f099ed20770f65a`, `edfee7a2be67cb6763ef2c6814853f3b10486d97`. Exact-head CI pending.


## C8 — National Instruction topics 15(3)–(4) warrant breach and service routes (19 December 2026)

Expanded topic 15(3), printed pp. 39–40, with `NIWarrantBreachExecutionFacts` and `NIWarrantBreachExecutionCompliant`. The model links the member-attributed reasonable-suspicion assessment to the four harm factors; preserves the electronic-document certification exception; requires immediate arrest on the harm-suspicion route; preserves the intoxication override; and models the insufficient-grounds Form 36 path, first-court-day particulars, certificate, docket, duplicate notice and simultaneous-charge advice.

Expanded topic 15(4), printed pp. 41–43, with `NIProtectionOrderServiceFacts` and `NIProtectionOrderServiceCompliant`. The model distinguishes interim/final orders and shared/non-shared residences, personal versus hand/electronic service, the 24-hour/48-hour deadlines, Form 40 filing, complainant copy/warrant service, electronic delivery proof, non-service after reasonable locating steps, and SAPS 5/Pocket Book/Occurrence Book controls.

Added positive and adversarial route regressions. Updated the source audit, traceability, C8 checklist and README. Topic 15 is now an expanded selected cluster across subtopics (1)–(5), not a claim of complete paragraph-level closure or formalisation of all cross-referenced external forms/instructions.

Official source: [National Instruction V04.00, topics 15(3)–(4)](https://www.gov.za/sites/default/files/gcis_document/202305/domesticviolence7-1999.pdf).

**Code commits:** `7bdfccc664a8c6d051478c6fdd95e2fe4e8502d4`, `f7428ba79b5929da10a77b8e4e58e48b419e843e`, `2c66659cf2cd9dc2c658c05745680ecfe9986ae8`, `aecdef1742b08a23c9bc9db4083554f04821fbb0`. The integrated code at commit `990c34b2441623b82616511ac7fabe95a9c1e313` passed full pinned Lean CI, including executable model inventory, in [run 50508854025](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/50508854025). This exact-head pass includes the linked four-factor harm assessment, topic 6–8 station/intake models, and the expanded topic 17–21 models present at that head.


## Verification ledger — formalisation checkpoints (19 December 2026)

The following exact-code milestones have passed the repository's pinned Lean CI, full build and executable model inventory:

- Actor-attributed section 4A/10/5B and related open-textured assessments: [run 50504348564](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/50504348564) and [run 50504441561](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/50504441561).
- National Instruction topics 1–5 front matter and definition crosswalk: [run 50505066877](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/50505066877).
- National Instruction topics 9–10 scene attendance, safety, arrest and seizure: [run 50505519675](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/50505519675).
- National Instruction topics 11–14 assistance, shelter, medical treatment, records and Form 1 language/acknowledgement: [run 50506167650](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/50506167650).
- National Instruction topics 15(1)–(2) monitoring execution/filing and court-ordered weapon custody, together with topic 16 register/file-control models: [run 50507166727](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/50507166727).

Topic 19's fourteen-category return model and its tests have been added, but its exact-head CI is not yet green because the subsequently integrated topic 15(3)–(4) warrant/service changes have current non-decidable proposition-conditional build failures. Those are being corrected in the same mainline workstream; no pass is claimed for topic 19 until the complete head passes.


## C8 — National Instruction topic 20 member-involved incidents (19 December 2026)

Expanded topic 20, printed pp. 54–56. Added separate member-respondent and member-complainant models. The respondent route covers Pocket Book/reporting, SAPS 508(c) and its two 48-hour clocks/four recipients, commander placement and official-firearm review, NI 4/2016 and NI 3/2019, the statutory disqualification bar and precautionary removal of official/private firearms pending FCA s 102 inquiry. The complainant route covers SAPS 508(d), forwarding to the three offices, available support services and confidentiality of 508(c)/(d).

Added positive/negative regressions for omitted recipients, statutory disqualification, precautionary dispossession, member-complainant reporting and confidentiality. Updated the 21-topic register to mark topic 20 expanded, plus the source audit, traceability, checklist and README. Topic 20 remains an expanded selected cluster; the referenced NI 4/2016, NI 3/2019 and FCA procedures remain external dependencies.

Official source: [National Instruction V04.00, topic 20](https://www.gov.za/sites/default/files/gcis_document/202305/domesticviolence7-1999.pdf).

**Code commits:** `f28b55c6864ff0be9dd902f163c831b15229a4ef`, `2f91ebe5bd0f0ae74e210cecd91b2736b01cc9d0`, `495fc195b61935c231c841cebc9f487513df30ef`. Exact-head CI pending.


## C8 — National Instruction V04.00 topic 21 implementation oversight (19 December 2026)

Added `NIProvincialImplementationOversightFacts` and `NIDivisionalCommissionerImplementationAuthorityFacts`. Topic 21(1) now requires provincial compliance monitoring and, when a member contravenes the Act/Instruction, disciplinary steps and criminal charges where applicable. Topic 21(2)'s "may" is preserved as permissive authority: no SOP or monitoring/evaluation measure is required in every case, but any such action must be attributable to the Divisional Commissioner and within scope. Added positive/negative regressions, marked topic 21 expanded, and updated source audit, checklist, traceability and README.

**Code commits:** `b81f67f3073d473e0fece06a41bb816ab24c3d25`, `dc4769f186a1e38cf4bbed9ce3ee4f03a3bf1e4a`, `474ace7dcd7183f822e4f7a77b059c1830a707ca`, `be6a32e2895faf910116a7234ac5b7f3e0136fec`. Exact-head CI pending.


## C8 — National Instruction topic 21 implementation oversight (19 December 2026)

Expanded topic 21, printed p. 57. Added a Provincial Commissioner compliance-monitoring predicate with conditional disciplinary steps and criminal charges where applicable, plus a separate Divisional Commissioner authority predicate for SOPs, monitoring and evaluation. The model preserves these latter powers as permissive rather than manufacturing a duty to issue an SOP or create a measure in every case; when exercised, the action must be attributable to the Divisional Commissioner and remain within the Instruction's scope. Added positive/negative regressions and updated the source audit, traceability, C8 checklist and README. Topic 21 is now marked expanded in the 21-topic register.

**Code commits:** `b81f67f3073d473e0fece06a41bb816ab24c3d25`, `474ace7dcd7183f822e4f7a77b059c1830a707ca`. Exact-head CI pending.


## C8 — National Instruction topics 6–8 station readiness and complaint intake (19 December 2026)

Expanded topics 6–8, printed pp. 15–20. Topic 6 now models station-command liaison and support-directory compilation (services, after-hours/weekend/holiday availability, fees, contacts and health resources), six-monthly updates, always-available CSC documents, attending-vehicle Form 1/SAPS 508(a)/directory copies, mandatory station-order content, conditional radio-control distribution and regular training. Topics 7–8 now distinguish third-party telephone/in-person intake, sufficient information and dispatch without unreasonable delay, crew briefing on violence/threat, complainant identity and respondent firearm possession, the in-person CSC paragraph 9 response, professional treatment/no-turn-away safeguards, Form 2/Form 3 reporting and adult reporter confidentiality.

Added positive/negative regressions for incomplete directory fields, missing station orders, radio distribution, crew briefing and confidentiality. Updated the 21-topic register to mark topics 6–8 expanded, plus source audit, traceability, checklist and README. These remain expanded selected clusters, not a claim of exhaustive paragraph-level closure.

Official source: [National Instruction V04.00, topics 6–8](https://www.gov.za/sites/default/files/gcis_document/202305/domesticviolence7-1999.pdf).

**Code commits:** `72b3854a678bc30137314d80115f843dd71b39b8`, `7ac033e235ac69a19990d9ab092971beefd36f6a`, `a8ac5db1cd3854062beb7735073f6b5a4ca1df9a`, `e2097ccb63ac5bbde2a4fc81fe07670bc89fca2a`, `c6120f090582882347d967f6e5890524c8bcb477`. Exact-head pinned Lean CI, including executable model inventory, passed for code commit `fb529ba8d160632ffe3a58325a8d352ae6d2ff6f` in [run 50508707213](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/50508707213). The subsequent topic 15(3) consistency refinement is separately queued; this pass validates the topic 6–8 milestone at its exact code head.


## D4 — Form 6A respondent-service bundle boundary (19 December 2026)

Added `Form6AInformationDestination` and `Form6AInformationBundle` in `DomesticViolence/Regulations.lean`. A compliant office-use record may contain the 53 prescribed Form 6A fields; a compliant respondent-facing service bundle must have an empty Form 6A field list. Added a general theorem proving that every compliant respondent bundle is empty, plus positive and negative Verification regressions, including rejection of any single Form 6A field in a respondent bundle.

Updated the Form 6A source audit, traceability, D4 checklist and README. This closes the formal policy boundary, not runtime integration: the actual respondent service-bundle assembler must still be connected to and tested against the invariant.

**Code commits:** `1d9d45bb69914c088ac1c0918410505364b8029a`, `b76f936f803d9b661ad2b090af0b4b126996dbfe`. Exact-head CI pending.


## C8 — National Instruction topics 1–5: care-giver and educator definition predicates (19 December 2026)

Refined `DomesticViolence/NationalInstructionFrontMatter.lean`: topic 5(a) now models the care-giver definition as a person strictly older than 18 who either takes responsibility for meeting the daily needs of, or is in substantial contact with, a child, person with a disability or older person. Added a negative regression at exactly age 18. Topic 5(j) now enumerates all eight educational institution categories and preserves teaching/educating/training and professional educational services as alternative qualifying activities. These NI-specific definitions remain distinct from the DVA's own defined terms.

Updated the NI source audit, traceability, C8 checklist and README. Official SAPS source: V04.00 printed pp. 4 and 12–13. Code commits `3d0fc885825d8a0915842e2c942921edb5f4e47b` and `d5ba6b5108a4f8bf4ad85cd9d24d1942c0b9ad0e`; exact-head CI is running.


**Topic 5(j) refinement:** the educator model now distinguishes the general teaching/training and professional-educational-service routes from the specifically enumerated professional therapy and educational-psychological service inclusion at public and independent schools. The eight institution categories remain explicit. Added a negative regression rejecting a non-school therapy-only qualification. This avoids broadening the instruction's school-specific special-service language.


**Topic 5(a)/(f) canonical reuse:** proved the NI care-giver predicate extensionally equivalent to the existing Act `IsCareGiver` definition and reused the Act's six-domain `DisabilityStatus` type for the NI disability definition, retaining the moderate-to-severe limitation gate. Added executable crosswalk regressions; no duplicate or divergent disability ontology was introduced.


**Topic 5 inventory integrity:** added compile-time and executable regressions proving all 23 definition constructors are unique and their 23 canonical semantic anchors are pairwise distinct. This supplements the page-range proof and prevents an apparently complete count from concealing a duplicate or omitted definition.


**Positive witness coverage:** added concrete executable examples for a 19-year-old care-giver satisfying the daily-needs limb and a professional therapist at an independent school satisfying the educator definition without relying on the teaching/training limb. The existing negative cases reject exactly age 18 and therapy-only activity outside the listed school classes.


**Topic 5(j) extracurricular inclusion:** added the express field for appointment exclusively to perform extracurricular duties and a positive witness proving that this status does not disqualify an otherwise qualifying educator. The special school-only therapy/educational-psychology route remains separate.


**Exact-head verification and CI correction:** the first positive-witness attempt failed because Lean cannot synthesise decidable instances for propositions stored as fields; the failure was not concealed. Replaced `by decide` with explicit constructive proofs, removed unused theorem assumptions, and retained the express extracurricular inclusion. The corrected code head `4e10d5d6a7147772cc5038c42a0f621f4b603644` passed the full pinned Lean workflow [run 50510031110](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/50510031110): whitespace check, proof-hole scan, aggregate build, Verification compilation and executable model inventory all succeeded. The executable inventory reports 35 Act components, 92 statutory rules, 43 prescribed forms including 53 Form 6A fields, and 21 National Instruction topics.


## C8 — National Instruction topics 1–2 paragraph formalisation (19 December 2026)

Expanded `DomesticViolence/NationalInstructionFrontMatter.lean` with `NIBackgroundFacts` / `NIBackgroundStatementsRecorded` for all nine propositions in topic 1(1)–(3), and `NIPurposeAssessment` / `NIPurposeConsistent` for topic 2. The model distinguishes context from operative obligations and requires both clear direction and an Act-compliance objective when the member responds to a complaint. Added theorem projections and Verification regressions. Proved the 15 topic-4 framework references are duplicate-free. Source: SAPS V04.00 printed pp. 2–3. Code commits: `0fb74a0ce19652aeec50183f949eca8f2918e37d` and `825a355d304276495c6d054ec4ae9d7360a3af4c`. Exact-head CI status is recorded separately; no pass is claimed for the later head until its run completes.


## C8 — National Instruction topic 7(2)–(3) endeavour/dispatch correction (19 December 2026)

Corrected NIComplaintIntakeDispatchCompliant in DomesticViolence/NationalInstruction.lean. The previous model required successful acquisition of sufficient incident information, although the official source requires the receiving CSC commander/member to endeavour to obtain it. Dispatch without unreasonable delay is a separate duty triggered by the prescribed report route; the crew must be briefed on alleged violence/threat, complainant identity and respondent firearm possession. The revised predicate models the endeavour, dispatch and each briefing datum separately. Added positive and negative Verification examples: incomplete information after a genuine endeavour does not defeat compliance where dispatch/briefing occurs; omission of the endeavour does. Removed the unused outcome-only field from the earlier summary structure. Source: SAPS V04.00 topic 7(2)–(3), printed p. 18. Code commits: 5aa2da4ab83889470c661f44cbbcd3977acc05a5, 6a23d8d591147d2407112a751527f6ed516a8592, a99fc8dcba1b5671dc5ffe58bd2ba78914aa36ef, e2d1e38ed63183c55918713f26883d4b6662d777. Exact-head CI pending.


## C8 — National Instruction topic 8(4)–(5) route refinement (19 December 2026)

Added NIReportingSubmissionRoute with four permitted combinations: hand to social worker, hand to police official, electronic to social worker, electronic to police official. Form 2 and Form 3 implementation records carry this typed route, preserving the statutory reporting triggers in Reporting.lean as the canonical semantics. Positive regressions exercise distinct routes and assert the four-case inventory. The official V04.00 source states a five-year imprisonment exposure in topic 8(5)(b); Act s 17(4) provides a maximum of three months. This remains a recorded legal discrepancy, not a penalty adopted from the subordinate instruction. Sources: https://www.saps.gov.za/resource_centre/policies/ni-1999-dv.pdf#page=20 and Act s 17(4). Code commits: 3cf65e8e2823e1763ecde2e7fa53d52076c892ab, e781acdeb98ed54e2b42f4a514d4f393b3e65a3d. Exact-head CI pending.


**Implementation correction:** the initial route refinement did not successfully attach the route field to the Form 2/Form 3 structures, and its first Verification edit contained escaped newline text. Both defects were corrected in code commits `4a7545a45814c89175ad1b20272dfea42e5232d2` and `234ac5dce86006efb2b818c821f0c57afb2368f5`. The current model records the typed route on both implementation records; the four-case inventory is checked in Verification. The base identity-link implementation passed run 51407180087; reporter-mismatch regressions also passed exact-head CI in run [51407503998](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/51407503998).


## Topic 8(6)–(10) — reception, dispatch and complainant-at-CSC branches

The source audit now separates topic 8(6) reception safeguards (serious treatment, no turning away, action under paragraph 8) from topic 8(7) professional treatment/reassurance and the conditional dispatch route in topics 7(2)–(3)/8(8)–(9). Topic 8(10) remains a separate branch: where the complainant personally reports at the CSC, the commander ensures paragraph 9(2)(a)–(d) steps. The detailed intake predicate retains the source's 'endeavour' standard and the 'without unreasonable delay' dispatch standard with all three crew particulars.

Removed the earlier NIComplaintDispatchCompliant summary predicate. It used 'without delay' and a generic incident-information record, which could be read as stricter than the source and did not preserve the three distinct crew-briefing particulars or correct source routing. The remaining NIComplaintReceptionCompliant predicate is now narrowly scoped to paragraph 8(6), with criminal-charge/docket duties left to topic 11. Added positive/negative reception regressions. Code commits: 669576319940e93cd0c337c63159a7a506d0c740, a44713dc5e44620b5590f76e7fd74fead8d3ab0d, 526f5c140209ec7973fb8bca4b9e8521dba467b5, f64644b3e4ff36615604db0d3fe324a3b4650ea5, 518d4275e2424e67aa98ed002aa4e570040f4336. Exact-head CI pending.


**Verification corrections and current source state:** the first route-field regressions exposed two Lean issues: constructor notation was ambiguous in the record literals, and removal of the obsolete dispatch summary block also removed the route type declaration. Both were corrected by fully qualifying all four constructors in Verification and restoring the closed `NIReportingSubmissionRoute` declaration/list/theorem in `NationalInstruction.lean`. Current corrective code commit: `9981cc85b4feb8888e35c2e04972e464cd6251b0`; preceding Verification correction: `6c6e08af22d74544ccf27e60608f2b5233d1da98`. The restored route definition subsequently passed the full workflow, including executable inventory, in run 50511600913. Earlier intermediate failures are retained as genuine failures, not hidden.


**Route closure refinement:** exact code commit `9981cc85b4feb8888e35c2e04972e464cd6251b0` passed the full pinned Lean workflow, including executable model inventory, in [CI run 50511600913](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/50511600913). Added constructive theorems proving that every Form 2 and Form 3 record's route belongs to the four permitted route set, with Verification projections, in commits `a25c7c25e78d09071cb47347475be94c515b1324` and `5fc473a98da9ea12a8a9e02ae3d91e34620d99de`. The additional route-membership proofs passed the full workflow, including executable inventory, in [run 50511724762](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/50511724762). Latest main head `850eeb5561ac2979b2f065994215b9f19b9bb1f0` contains only documentation changes after verified code commit `5fc473a98da9ea12a8a9e02ae3d91e34620d99de`; no workflow run is associated with that exact README head.

### C8 — Paragraph 10(2) private-residence entry refinement (19 December 2026)

Reconciled the entry power against the official V04.00 text, printed pp. 23–24. `NIParagraph10_2EntryPowerAvailable` now requires both the member's information that an offence containing an element of violence was committed against the complainant and the SAPS member's reasonable suspicion that a person who may furnish information is in the private residence. `NIPrivatePremisesEntryCompliant` separates permissive availability from actual exercise; exercise is limited to interrogation/obtaining a statement and requires audible demand plus purpose notice. Force is permitted only after an occupier does not provide admission and a SAPS-member necessity assessment determines it is necessary. Added positive exercise, permissive non-exercise, wrong-actor and unnecessary-force regressions. The separate paragraph 10(2)(c) SAPS 206 record/withdrawal model remains distinct.

This is a selected paragraph-level increment, not closure of C8. The NI 'element of violence' wording remains distinct from Act s 3A's 'element of physical violence' threshold. The exact code commit `338f572d499c451891c2cef5bf8a6c5e90ab88cf` passed the full pinned Lean workflow in [CI run 50512153108](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/50512153108): whitespace, proof-hole scan, Lake resolution, aggregate build and executable model inventory all succeeded.
### C8 — Paragraph 10(3)(c) mandatory-arrest nexus refinement (19 December 2026)

Corrected NIParagraph10_3cMandatoryArrestRequired to require the defined respondent/domestic-relationship nexus and an offence against the complainant, in addition to scene presence, a violence-element offence and SAPS-member reasonable suspicion. Positive multiple-respondent examples now satisfy the complete gateway; a negative regression rejects violence unconnected to the complainant. Paragraph 10(3)(b) remains a distinct discretionary route. The Act s 3(2) reasonable-grounds-belief vs Instruction reasonable-suspicion discrepancy remains open. The exact code commit `466e6701db4cb03f81bbb3e847ce8bdd22cb9775` passed the full pinned Lean workflow in [CI run 50512295802](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/50512295802). Whitespace, proof-hole scan, Lake resolution, aggregate build and executable model inventory all succeeded.
### C8 — Paragraph 10(4) search/seizure refinement (19 December 2026)

Separated warrantless search from warrantless seizure. Both require a SAPS-member reason-to-believe ground and Firearms Control Act s 102(1)(a)–(e) purpose; search alone no longer forces a seizure. Actual seizure requires an arm/ammunition seizure, and firearm seizure requires a licence check plus a docket charge where unlicensed. Added a search-only regression. Exact-code CI pending.
### C8 — Topics 11–13 assistance correction (19 December 2026)

Corrected the topic 11–13 models against official SAPS V04.00 printed pp. 26–29. The docket obligation now specifically follows a criminal charge laid by the complainant; station-order assistance is a separate mandatory branch; and National Instruction 2 of 2012 referral is conditional on the member attending to the complainant rather than unconditional. Shelter and medical assistance now explicitly require compliance with applicable station orders. Added regressions for the referral boundary, omitted station-order assistance, missing CSC CAS number and missing observed-injury record. The existing shelter/medical request conditions, J88/SAPS 308 issue, practitioner transport and police-vehicle last-resort limits remain. External NI 2/2012 content is not invented. Code commit 0fc01e8260c39958e2071b5ae614f8142844a5b3; Exact code commit `0fc01e8260c39958e2071b5ae614f8142844a5b3` passed the full pinned Lean workflow, including the executable model inventory, in [CI run 50513295319](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/50513295319). C8 remains open.


### C8 — Topic 14 Form 1 conditionality and acknowledgement regressions (19 December 2026)

Added explicit positive/negative tests for the reasonable-possibility handover condition and the paragraph 14(4)(c) search-record trigger for signatures/witness certification. The existing model preserves official and non-official language routes, interpreter/communicator availability and search outcomes, correct recording location, CAS number, and representative handling. Code commit e65f0fb1e57d3ab2b787e477340d940f4c101ef8; Code commit fec49d37da130c8640e6ad282c8817298bea74ae passed full pinned Lean CI, including executable model inventory, in [run 50514405795](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/50514405795). C8 remains open pending full paragraph-level and form-field reconciliation.

### C8 — Topic 16 register and record-control formalisation (19 December 2026)

Expanded topic 16 from a generic incident-record predicate into separate typed triggers for SAPS 508(a), SAPS 508(b), attended complainants, protection-order receipt, contravention reporting, municipal-police transfer, no-charge/no-arrest reasons, clerk/CSC routing, SAPS 264, the 39/4/3/1 file, inspection and disposal. Added regressions for the event boundaries, red-ink/Column 6/CAS transfer requirements, missing municipal-copy retrieval, dual-book reasons and governance controls. External Standing Orders and record-classification/inspection prescripts remain dependencies, not invented procedures. Code commit 813433310eca9c15fa64d1989f334b83d246fbbd; exact-code CI pending. C8 remains open.

### C8 — Topic 16 canonical-model reconciliation and inspection trigger correction (19 December 2026)

The topic 16 regression suite was reconciled to canonical predicates already present in the repository after the first implementation pass exposed duplicate declarations. The canonical register, municipal transfer, incident file, clerk distribution and inspection models are now used. Commit 05de95063f0996efd0f9daf413a4db082e071efe passed full pinned Lean CI, including executable model inventory, in run 50513779425. A subsequent audit found that NIIncidentFileControlCompliant imposed inspection unconditionally even though the dedicated inspection model correctly triggers only when records exist. Removed that overbroad conjunct and its duplicate fixture fields; separate inspection model remains. Correction commits 74c304b5d435ec718925ffe7e03c223686bee7ee and ead6545d1115028c3242d8978eea543566cc7c38; exact-code CI pending. C8 remains open.

### C8 — Topic 16 legacy trigger removal (19 December 2026)

The conditional inspection correction passed full pinned Lean CI, including executable model inventory, in run 50513883686 for code commit ead6545d1115028c3242d8978eea543566cc7c38. Removed the unused NIIncidentRecordControls predicate because its generic incidentOccurred trigger conflated the separate SAPS 508(a), SAPS 508(b), and process/file-control duties. The event-specific models remain authoritative. Removal commit 7025460abc6e7b03681a6df0b86c5c5972cbbc53; exact-code CI pending.

### C8 — Topic 17 exemption/discipline interaction (19 December 2026)

Connected the default disciplinary-proceeding duty to the exceptional Secretariat exemption. A member's failure to comply remains misconduct requiring disciplinary proceedings unless the Civilian Secretariat has actually granted the paragraph 17 exemption; a commander's opinion or pending application is not enough. NIMisconductResolutionCompliant requires the granted exemption to follow the reasoned application and commander/district/provincial approval chain. Added positive/negative regressions for ordinary discipline, valid grant and incomplete approval chain. Code commit 8f2f3abdff495bc960daa0fa37a64140a1cafda7 passed full pinned Lean CI, including executable model inventory, in run 50514184852. C8 remains open.

### C8 — Topic 20 SAPS 508(c) notification trigger (19 December 2026)

The attending-member report to the commander is now explicitly tied to the commander-informed event that starts the separate SAPS 508(c) 48-hour clock. This prevents a record from satisfying the attending-member duty while suppressing the downstream form/reporting branch. Added a negative regression for an alleged member-respondent where the commander is not treated as informed. Code commit fec49d37da130c8640e6ad282c8817298bea74ae passed full pinned Lean CI, including executable model inventory, in [run 50514405795](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/50514405795). C8 remains open.


### CI issue resolution record — 19 December 2026

No proof holes or CI checks were bypassed. Intermediate failures were resolved at source:
- Topic 16 duplicate declarations were removed in favour of the repository's canonical predicates; the reconciled test commit 05de95063f0996efd0f9daf413a4db082e071efe passed run 50513779425.
- The subsequent inspection-trigger refinement passed run 50513883686. Removing the obsolete generic record predicate exposed one stale Verification fixture; that fixture was removed and the resulting code commit 8f2f3abdff495bc960daa0fa37a64140a1cafda7 passed run 50514184852.
- The topic 17 exemption relation required a conjunction correction and removal of the same stale topic 16 fixture. The final integrated code commit 8f2f3abdff495bc960daa0fa37a64140a1cafda7 passed run 50514184852.
- Topic 20 commander-notification/SAPS 508(c) trigger commits 71e72b8a622c4cb446336097627135e1a76ed958 and fec49d37da130c8640e6ad282c8817298bea74ae passed runs 50514380504 and 50514405795 respectively.

The latest code milestone is green. Documentation-only changes after it are being checked separately; no claim is made that the latest README commit has already completed CI.


### C8 — National Instruction topic 21 actor attribution and trigger correction (19 December 2026)

Reconciled topic 21(1) directly against the official V04.00 PDF, printed p. 57. The source trigger is a member's contravention of the National Instruction, not a general Act-contravention trigger. Refined `NIProvincialImplementationOversightFacts` to separate Provincial Commissioner monitoring, the Instruction-specific trigger, the Commissioner's duty to ensure the member's commander institutes disciplinary steps, and the commander's resulting action. Criminal-charge action is separately attributed and conditional on applicability. Topic 21(2) remains permissive. Added positive, negative and conditional-boundary regressions. Updated the source audit, ontology, traceability and controlling checklist. Code commits: model `030a6c05e489e7e68cbad1da2f3ed1a748383929`; regressions `aa641ace7fc6308a8d39128dc8ac319af9134ef7`. Exact code commit `aa641ace7fc6308a8d39128dc8ac319af9134ef7` passed full pinned CI, including whitespace, proof-hole scan, Lake resolution, aggregate build and executable model inventory, in [run 50516234700](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/50516234700). C8 remains open.


### C8 / U-051 — topic 15(2)(b) source-image verification (19 December 2026)

Inspected the official Government-hosted V04.00 PDF page image, printed p. 38. The image itself visibly says "initiation firearm"; the discrepancy is not merely an OCR/text-extraction artefact. Topic 5(w) and the Firearms Control Act use "imitation firearm". Updated the source audit and U-051 to distinguish the now-verified printed wording from the still-unresolved question whether SAPS intended an erratum. The Lean model continues to preserve the exact printed term and does not silently substitute the FCA category. U-051 remains open pending official SAPS clarification or erratum.


### C8 — Topic 6(8) conditional radio-control duty correction (19 December 2026)

Corrected NIStationCommanderOperationalControlsCompliant: radio-control contact details are now required only when a multi-station radio-control area exists. This reconciles the generic operational-controls predicate with the dedicated NIRadioControlDirectoryDistributionCompliant model, which already gates distribution on that condition. Added positive, negative and boundary regressions: no multi-station area with no contact distribution is compliant; an area with contact distribution is compliant; an area without the required contact details is non-compliant. Code commits: model 23b5b82f5a06500b74c189dfef357a758424fee3; regressions fea9001eb8b8094f7ca963a3a58eb818a1dd137a. Exact code commit `fea9001eb8b8094f7ca963a3a58eb818a1dd137a` passed full pinned Lean CI, including executable model inventory, in run [50516763998](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/50516763998). C8 remains open.


**Verification update:** exact code commit `fea9001eb8b8094f7ca963a3a58eb818a1dd137a` passed the complete pinned Lean workflow, including whitespace check, proof-hole scan, Lake resolution, aggregate build and executable model inventory, in [CI run 50516763998](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/50516763998). Documentation commits followed the verified code commit; no exact-head CI run is claimed for those documentation-only commits.


### C8 — Topic 6(7)(c) station-order discretion (19 December 2026)

Corrected an overstatement in `NIStationOrdersCompliant`. Topic 6(7)(a)–(b) remain mandatory station-order content, but paragraph (c)'s additional station-area treatment matters (including special-needs instructions) are required only when the station commander deems them necessary. The model now records that determination and conditionally requires the corresponding instruction. Added no-trigger, positive and negative regressions, while retaining the negative test for failure to issue station orders. Model commit 437545c602a775357cb499ec833b3ce6a6aa6dea; verification commit 8b814d67b7e34f6d05c01a89c93b06ea5dac30ac. CI result to be recorded after completion. C8 remains open.


### C8 — Topic 6 directory duty trigger correction (19 December 2026)

The topic 6(3)–(4) model no longer makes directory compilation, medical-resource inclusion, retention of the original or six-monthly updating conditional on identifying support organisations. Only per-organisation details under 6(2) remain conditional. Added tests for no organisations identified but directory/medical resources maintained, and failure to include medical resources. Model commit `1c55c28359c1d966aa84025056c55d41036b4ef0`; verification commit `2807db3ed63a0873878eb0ef7aa597eeb2413d54`. The immediately preceding topic 6(7)(c) run failed only in the executable regression proof: the aggregate Lean build passed, and the conjunction proof was corrected in `c36a394e975f69fb34cc44efa7908cb5c2f9aeb2`. The integrated code increment will be verified by CI. C8 remains open.


**Topic 6(1) outcome correction:** distinguish the commander's mandatory liaison/identification exercise from the contingent outcome of finding an organisation willing and able to provide services. The model now makes only the former mandatory and triggers per-organisation details only on a positive identification result. The directory/medical-resource list and six-month review remain unconditional. Model commit `4470cb5b8d0426e59473884f28cac7b9c91a6112`; verification commit `c96709f5c9b1a73d120b4e10ad77f3c7ab67c859`. CI pending.


### C8 — Topic 8 reception/dispatch trigger correction (19 December 2026)

Corrected over-broad modelling of topic 8(6)–(10): the no-turn-away rule applies to every incident reported to SAPS; professional treatment/reassurance applies when a person reports to a member; dispatch and crew briefing apply only to the specified telephone and third-party in-person report modes. The complainant's own in-person CSC report follows the distinct paragraph 8(10) / paragraph 9(2)(a)–(d) route. The generic reception predicate no longer demands paragraph 8 dispatch for every report. Added positive, negative and boundary cases. Model commit `2f464511e526c67e22975dd12650effde132967c`; verification/fix commits `acdac620b0d6262ab20b8d11063f66cb6328fc6b`, `d9b40beb67ae71dc59415aa3641b5250c692e718`, `79067a46ff5c9d916193ab526ccdd4582b205d3e`. CI run [50517459505](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/50517459505) queued. C8 remains open.


### C8 — Topic 8 no-turn-away boundary and legacy predicate cleanup (19 December 2026)

The no-turn-away trigger now includes the complainant's own in-person CSC report even where the telephone/third-party dispatch trigger is absent. The generic reception abstraction has been narrowed to receipt, serious treatment and no-turn-away; dispatch remains in the detailed intake model with its precise trigger. Stale proof projections and fixture fields were corrected after CI surfaced them. Latest verification commit `503bdc5d52dc30f12352946e11fc0adba5cd13aa`; exact-head CI pending. C8 remains open.


### C8 — Topics 7(2) / 8(8) source-language precision (19 December 2026)

The intake fact now uses source-exact "endeavour" terminology and no longer introduces an express "reasonable" qualifier that does not appear in V04.00. The model continues to distinguish making the endeavour from obtaining every useful fact. Model commit `e6fda73732aa7833064eca40686eb1361d14126a`; verification commit `7b5f5e65dd5aee1893122e09219c9ecb67f2527e`. CI pending. C8 remains open.


### C8 — Topic 8(5)(c) reporter confidentiality and statutory exception (19 December 2026)

Corrected the absolute confidentiality predicate to preserve the Domestic Violence Act s 2B(3)(b) exception: the adult reporter's identity is confidential unless the interests of justice require otherwise. Updated the Form 3 implementation model and standalone confidentiality predicate. Regressions cover the default rule, disclosure without the exception and disclosure where the exception applies. Model commit `17b3964e355af75a4a429f5893f0aab80d5ba570`; verification commits `a10227166de0df481cacc2a4c1a796d17f79d48c`, `a8891512bab3ef371d69cc960064d7e2e20f4055`. CI pending. C8 remains open.


**Verification update:** integrated code commit `572ca2962a7ceed0f508a8d5b5b83d9634fe33f8` passed the full pinned Lean workflow in [CI run 50517950263](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/50517950263): whitespace, proof-hole scan, Lake resolution, full build and executable model inventory. Prior failures in this increment were stale/incomplete regression proof branches and fixtures; they were corrected, not bypassed. Documentation commits followed this verified code commit, so exact-head CI for the latest docs-only revision is not claimed.


**Final CI confirmation:** integrated code commit `572ca2962a7ceed0f508a8d5b5b83d9634fe33f8` completed successfully in [run 50517950263](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/50517950263). All steps passed, including the executable model inventory. The later changes to source audit, ontology, traceability, checklist and progress ledger are documentation-only and are not represented as exact-head CI-tested.


### C8 — Topic 9(2)(a) assistance necessity trigger (19 December 2026)

Corrected `NIMemberSceneAttendanceCompliant`: assistance is now required only where the circumstances reasonably require it. The source's "as may reasonably be required in the circumstances" standard is represented as an explicit trigger rather than an unconditional action. Added no-need, required-and-rendered, and required-but-omitted regressions. Model commit `20878885e0ed7ce0599bae62e3f5ffe6032d8f5b`; verification commit `48bde599500adbb6c1619f932192e368b05263bd`. CI pending. C8 remains open.


**CI confirmation:** code commit `48bde599500adbb6c1619f932192e368b05263bd` passed all pinned Lean workflow steps, including executable model inventory, in [run 50518176606](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/50518176606). Later documentation-only commits are not claimed as exact-head CI-tested.


### C8 — Removal of unused aggregate assistance abstraction (19 December 2026)

Removed unused `NIAssistanceFacts` / `NIAssistanceCompliant`, which combined distinct topic 11–14 duties as unconditional conjuncts. Repository search confirmed no callers. The paragraph-specific assistance, shelter, medical, Form 1 and language models remain in place with their own triggers and qualifications. Code commit `c903b2a0ca3e360fa0f9b01a176a6fac6f10d6b0`; CI pending. C8 remains open.


**CI confirmation:** code commit `c903b2a0ca3e360fa0f9b01a176a6fac6f10d6b0` passed all pinned Lean workflow steps, including executable model inventory, in [run 50518353768](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/50518353768). The cleanup is verified; later documentation-only commits are not claimed as exact-head CI-tested.


### C8 — Topic 10(2) private-premises entry evidence thresholds (19 December 2026)

Strengthened topic 10(2)(a): the no-warrant entry gateway now requires both the SAPS member's attribution and a supported reasonable-suspicion assessment, not merely a boolean assertion. Strengthened topic 10(2)(b): force following refusal of admission requires a supported necessity assessment by the SAPS member. The power remains permissive and its two entry gateways remain cumulative. Added four regressions: non-exercise, supported entry/force, unsupported suspicion and unsupported force necessity. The separate topic 10(2) / Act s 3A wording issue remains unresolved; no statutory harmonisation is implied. Model commit `562d2a0af78b6a9572f071480a81fb08b0df3251`; verification commit `f220a9c1030c8c613b7ba5b7222dacc1851dafed`. CI run 50518750549 queued at documentation time. C8 remains open.


**CI verification:** model commit `562d2a0af78b6a9572f071480a81fb08b0df3251` and regression commit `f220a9c1030c8c613b7ba5b7222dacc1851dafed` passed the full pinned Lean workflow in [run 50518750549](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/50518750549). Whitespace, proof-hole scan, Lake resolution, full build and executable model inventory all completed successfully. No check was bypassed. Later documentation-only commits are not claimed as exact-head CI-tested.


### C8 — topic 10(3)–(4) statutory reconciliation (19 December 2026)

- [x] Separate NI 10(3)(b) wording from DVA s 3(1) statutory gateway.
- [x] Separate NI 10(3)(c) suspicion trigger from DVA s 3(2) reasonable-grounds-belief threshold; expose divergence rather than equating standards.
- [x] Preserve mandatory arrest of all suspected respondents once the statutory s 3(2) threshold is met.
- [x] Apply FCA s 110(1) article scope and CPA s 20 article grounds, including FCA s 110(2)/CPA s 20(d).
- [x] Apply CPA s 22 warrantless search requirements and s 27 force controls.
- [x] Enumerate FCA s 102(1)(a)–(e) purposes.
- [ ] Obtain authoritative legal/SAPS clarification on the NI 10(3)(c) suspicion/belief discrepancy.
- [ ] Obtain legal review of NI 10(4) “any weapon” scope versus FCA s 110(1), and the relationship between the risk grounds and CPA s 20.
- [ ] Formalise FCA s 102 Registrar sworn-information/inquiry process if the project scope requires it.


**CI verification:** the complete topic 10(3)–(4) code and regression set at code commit `951b267f5cc3fa83db91336a010410c81aab96c9` passed the pinned Lean workflow in [run 50519880451](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/50519880451). Whitespace, proof-hole scan, Lake resolution, full build and executable model inventory all passed. Earlier runs in this increment exposed stale predicate references, fixture elaboration and proof-unfolding errors; these were corrected in source and the final run passed without bypassing any check. Documentation-only commits following the verified code commit are not represented as exact-head CI-tested.


**Scope correction:** CPA s 25(1)–(3) premises-entry authority is modelled and verified. The general s 25 model distinguishes the magistrate/justice warrant route from s 25(3) warrantless entry. CPA s 22 remains a distinct warrantless-search route.


### C8 — Topic 10(4) CPA s 25 premises-entry integration (19 December 2026)

Added typed CPA s 25(1) warrant and s 25(3) warrantless-entry assessments to the topic 10(4) model. The warrant gateway requires sworn information and reasonable grounds, with the s 25(1A) listed-offence exception confined to territorial competence. The s 25(3) route requires separate supported SAPS-member reasonable-belief assessments that a warrant would issue and that delay would defeat its object. A s 20 article search also requires supported SAPS-member reasonable suspicion that the article is at the premises. Execution carries reasonable-time, purpose, article-ground and consequential-seizure constraints. General CPA s 25 entry distinguishes the s 25(1) warrant route from s 25(3) warrantless entry; for NI topic 10(4)'s expressly no-warrant action, only s 25(3) is accepted as the alternative no-warrant premises-entry route. Added regressions for both s 25(1) substantive grounds, territorial exception and failure, warrant validity, s 25(3) beliefs and urgency, article-location suspicion, invalid article/seizure purpose and non-entry cases. The DVA s 3A interrogation/statement entry power remains expressly separate.

Model commit: aa518823bcfed4ed4f16362e60404af8b14783a3. Regression commits: 84d73f63c8bc4738fd2e21d8dcede3ff26832650 and 3ec449fb11ab4935deeb390d97edcfdf26eede29. The complete model and regression set passed the pinned Lean workflow in [run 50522033199](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/50522033199): whitespace, proof-hole scan, Lake resolution, full build and executable model inventory all passed. Earlier inventory failures exposed incorrect documentation-comment placement, missing fixtures, and an invalid fallback from a warrant route to a warrantless route; these were corrected in source and the full workflow passed without bypasses. The FCA s 110(1)/CPA Chapter 2 statutory-construction issue remains assigned for legal review.

**CPA s 25 statutory-scope refinement:** source verification against the official CPA text expanded the model to preserve both alternative s 25(1) grounds: the State-security/law-and-order meeting ground in paragraph (a), and the offence/preparation ground in paragraph (b). The s 25(1A) exception is confined to territorial competence. The s 25(3) no-warrant route requires the substantive/territorial facts supporting issuance, a supported member-attributed reasonable belief that a warrant would issue, and delay defeating its object. Added the s 25(2) warrant-in-force condition so a previously executed or cancelled warrant cannot authorise a fresh entry. Regression coverage includes both s 25(1) grounds, territorial exception/failure, s 25(2) invalid warrant, s 25(3) evidential and urgency failures, and execution/seizure boundaries. Official CPA text: https://justice.gov.za/legislation/acts/1977-051.pdf.

**Evidence and authority refinement:** s 25(3)'s two reasonable-belief propositions now have independent supported SAPS-member assessments; article presence for s 20 searches has a supported SAPS-member reasonable-suspicion assessment. The general s 25 entry model retains both the s 25(1) warrant route and s 25(3) warrantless route, but the topic 10(4) no-warrant action only accepts s 25(3) as an alternative no-warrant premises-entry basis. This prevents a warrant issued under s 25(1) from being misrepresented as authority for an action expressly modelled as occurring without a warrant.

**Warrant-issuer control:** the s 25(1) warrant assessment now expressly requires the warrant to be issued by a magistrate or justice, in addition to sworn information, the substantive ground and territorial competence. A regression rejects an otherwise-supported warrant purportedly issued by an unauthorised person.

### C9 — FCA s 110(1) / CPA Chapter 2 statutory construction (19 December 2026)

The previously recorded open issue was based on an inaccurate premise. FCA s 110(1) does **not** contain the words “without warrant”; those words appear in NI 7/1999 topic 10(4)(a). FCA s 110(1) applies CPA Chapter 2, with necessary changes, to the specified firearm-control entry, search and seizure. It is therefore an incorporation provision, not an independent warrantless authority. CPA s 22 provides its own warrantless-search route; CPA s 25(3) provides the specific warrantless route for the s 25(1)(i)–(iii) premises-entry/search/seizure operations when both statutory reasonable-grounds beliefs are established. The s 25(1)(a)/(b) premises nexus and delay limb remain independent requirements. The FCA s 110(2)/CPA s 20(d) added article ground does not itself satisfy them. DVA s 3A and FCA s 110/CPA Chapter 2 remain distinct.

This resolves the textual statutory-construction task. It does not deem the National Instruction's broad reason-to-believe criteria or its FCA s 102(1)(a)–(e) purposes sufficient, by themselves, to establish CPA s 22 or s 25(3). Application remains fact-specific. The source audit, ontology and traceability matrix now record the distinction; the Lean model's existing independent CPA gateway requirements were clarified in source comments. Primary sources reviewed: FCA s 110 (including s 110(2) and (4)); CPA ss 19–22, 25, 27–28; NI 7/1999 V04.00 topic 10(4); *Minister of Police v Fidelity Security Services (Pty) Ltd* [2022] ZACC 16 at [63].


## 19 December 2026 — FCA section 102 Registrar process interface

Added a typed external-procedure boundary for Firearms Control Act s 102(2) and s 102(2A) in `DomesticViolence/NationalInstruction.lean`. A Registrar declaration now has explicit guards for sworn information, hand-delivered notice specifying appearance time/place, reasonable opportunity to advance reasons, consideration of the person's sworn submissions/evidence or other sworn material, the Registrar's unfitness determination, and the statutory bar on relying solely on the same facts after a court has determined under s 103(1) or (2) that the person is not unfit. The separate s 102(2A) inquiry rule permits proceeding on proof of delivery or tender even if the person does not comply with the notice; it does not waive the s 102(2) decision safeguards.

Added four positive/negative regressions in `DomesticViolence/Verification.lean` and the source/version boundary note `source/fca-section-102-registrar-process.md`. The National Instruction's s 102(1)(a)–(e) range remains distinct from the separate (aA) and (f) grounds in the consolidated FCA text; the model does not silently enlarge the Instruction's stated range.

**Status:** implementation committed; exact-head CI has not yet been checked. This is a partial external interface, not completion of E2 or C8. The Registrar's unfitness conclusion remains an external decision input. FCA currency beyond the 14 April 2023 consolidated source, appeal/review, licence consequences and the full administrative process remain open.


### 19 December 2026 — FCA s 110 / CPA s 20(d) scope regressions

Added two negative regressions to `DomesticViolence/Verification.lean`. First, FCA s 102(1)(c)'s inclination-to-violence or substance-dependence risk factors, without an independent CPA s 20(a)–(c) ground or the specific physical/mental-condition incapacity/danger test in s 20(d), do not establish an article-seizure ground. Second, an article outside FCA s 110(1)'s enumerated firearms-control scope is rejected even where consent to search is asserted. The source record now explains why the FCA s 102(1)(c) unfitness criteria do not expand CPA s 20(d), and why NI 10(4)'s “any weapon” wording is not treated as enlarging FCA s 110(1).

This closes the two specific model-construction questions at the text/interface level. It does not resolve whether SAPS intended a wider operational scope in NI 10(4); that remains for authoritative clarification or independent legal review. Exact-head CI pending.


## 19 December 2026 — FCA section 102 commencement correction

A source audit found that the prior implementation had treated several enacted amendment provisions as operative merely because they appeared in later consolidated displays. This was corrected against the original Government Gazette publication of FCA 60 of 2000, the SAPS-hosted Juta consolidation updated to 22 February 2013, the Government's Act 28 of 2006 commencement record, and the commencement notices for 2010/2012.

The operative s 102(2)(e) firearm rule is already present in the original 2001 Act: the Registrar may not rely solely on the same conviction facts where a court determined under s 103(1) or (2) that the person is not unfit. The 2006 amendment's replacement extends that protection to muzzle-loading firearms and is marked as awaiting proclamation. The proposed s 102(2)(c) evidence-specific formulation and s 102(2A) non-attendance inquiry power are also marked uncommenced in the SAPS/Juta and SAFLII annotations. The Protection from Harassment Act s 21 insertion of s 102(1)(aA) and FCA s 30(d) insertion of s 102(1)(f) are likewise shown as awaiting proclamation in the source set.

The Lean model now distinguishes the operative pre-amendment s 102(2) procedure from the uncommenced 2006 amendment variants. Active tests cover due consideration and the operative firearm prior-court safeguard; separate tests cover the proposed evidence-specific rule, muzzle-loader extension and s 102(2A) inquiry route. The source note records the commencement boundary and source links.

**Verification status:** source and code changes are committed; exact-head pinned Lean CI must pass before this correction is considered verified. The commencement review did not identify a proclamation bringing Act 28 of 2006 s 24 into force; a release-grade currency audit remains open.


## 19 December 2026 — FCA section 102(3)–(4) appearance rights

Formalised the rights of a person appearing before the Registrar under s 102(2)(a): legal representation; requesting the Registrar to call a person who made a statement under s 102(1); and examining a person called under s 102(1) or on the request, personally or through the legal representative. The model conditions these rights on the person appearing and exercising the relevant right, rather than imposing a duty to request or examine in every inquiry.

Added the s 102(4) cross-reference boundary: CPA s 183 applies with necessary changes to persons called under s 102(2)(a), including witnesses; CPA s 181 applies with necessary changes to a witness whose appearance was requested under s 102(3)(b). The detailed CPA witness procedures remain external dependencies. Added four regression examples, including denial of representation and omission of the s 183 procedure.

The operative s 102(2)(e) firearm prior-court safeguard and the uncommenced muzzle-loading extension remain explicitly separated. Source record and statutory commencement evidence are in `source/fca-section-102-registrar-process.md`. Exact-head CI pending.


**CI verification:** code commit `15a0a07aeb5ea065b3d07c0c531ece337f126b68` passed the complete pinned Lean workflow in [run 50540337257](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/50540337257). Pinned Lean installation, whitespace, proof-hole scan, Lake resolution, full build and executable model inventory all passed. The preceding inventory failure was a missing `declarationIssued` field in the proposed s 102(2A) test fixture; the fixture was corrected, not bypassed. Subsequent documentation-only commits are not claimed as exact-head CI-tested until their own run completes.


**Correction to earlier FCA entry:** this commencement audit supersedes the earlier provisional s 102(2A) treatment and the earlier description of the prior-court bar as solely an amendment. The original 2001 Act already contains the firearm-only s 102(2)(e) bar; only its extension to muzzle-loading firearms is in the uncommenced 2006 amendment. The current model and traceability table now reflect that distinction.


## 19 December 2026 — FCA s 102(4) CPA witness procedure detail

Expanded the previously skeletal incorporation interface for CPA ss 181 and 183. For s 183, the model now applies the incorporated procedure to both the person called under FCA s 102(2)(a) and every witness called under s 102; it records the adapted written-advice trigger, the continuing duty to keep a full residential or convenient address current, the terminal events (final disposal or official advice that the person is no longer required), and the separate s 183(2) offence trigger. The model deliberately leaves the necessary-change interpretation explicit: it does not silently assume that the CPA's literal police-official/criminal-proceedings wording transfers unchanged to a Registrar inquiry, and it does not import the old R300/three-month penalty as a current penalty amount.

For s 181, necessary travel and sojourn expenses are now due on demand at service only where a witness requested under s 102(3)(b) is subpoenaed outside the relevant magisterial district and is required to travel. Added positive and negative regressions for the active address duty, terminal-event boundary, offence trigger, outside-district expense conditions, demand, and non-payment at service. The source audit cites the official Justice-hosted CPA consolidation; the traceability table and unresolved-issues register now reflect the expanded model. Remaining legal review concerns how the CPA provisions are adapted to the Registrar inquiry; commencement currency, appeal/review and licence consequences also remain open.

Code commit: `76733141cac57a1c03732ee5e74ee633eac3ad58`. Regression commit: `b396267e26eafa626bcaee72bee1729a2b120aa9`. CI run [50541851274](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/50541851274) passed pinned Lean setup, whitespace, proof-hole scan, Lake resolution and the full aggregate build; executable model inventory was still running when this entry was written. No check was bypassed.


## 19 December 2026 — Primary Act s 17(1)(d) amendment verification

Returned the workstream to the primary Domestic Violence Act. The 2024 substitution made by s 19 of the Judicial Matters Amendment Act 15 of 2023 is now decomposed into its exact statutory logic: an s 8(4)(a) affidavit OR a declaration relating to any application contemplated in the Act; a statement false in a material respect; and wilfulness. The two document routes are alternatives, while materiality and wilfulness are cumulative. Added independent positive regressions for each route and negative regressions for an unrelated declaration, absence of wilfulness and absence of material falsity. Expanded the source note with the 3 April 2024 commencement boundary and explicitly retained pre-commencement temporal selection as outstanding. Updated the traceability row and A1/B9 checklist entries. Primary sources: Act 15 of 2023 s 19, GG 50430 (3 April 2024), and the Department of Justice commencement factsheet.

Verification commit: `88fea15229cf9d554bb8a8ea5c93547846c097b9`. Source note: `source/judicial-matters-amendment-act-15-2023-domestic-violence.md`. Traceability: `docs/TRACEABILITY.md`. This increment does not close A1 or B9.


## Scope-control correction — 19 December 2026

**Documentation/governance increment only.** The project scope is now explicitly locked to the gold path: faithful formalisation of the Domestic Violence Act 116 of 1998 as enacted and amended. The prior scope drift into expanding adjacent external legislation is prohibited unless a specific DVA provision creates a necessary, source-verified dependency.

Updated:
- `AGENTS.md`: mandatory scope lock, dependency-ordered gold path, task-anchor requirement, prohibition on unsolicited adjacent work, blocked-item handling and user-authorised expansion rule.
- `README.md`: public statement of the controlling deliverable and ordered execution path.
- `docs/COMPLETION_SPECIFICATION.md`: binding scope and priority statement.
- `docs/OUTSTANDING_WORK_CHECKLIST.md`: execution lock and requirement to justify each delegated/external dependency by an exact DVA anchor.

**Operational consequence:** the next task is selected from the earliest incomplete checklist item in A → B → C/D → E → F order. No unrelated FCA/CPA expansion or other adjacent work is to be undertaken. Existing external-law models are retained as implementation artefacts pending audit; their existence does not authorise further expansion.

No legal provision was changed and no Lean model was modified. This governance change does not close any substantive checklist item. CI/build status is not claimed by this documentation-only entry.


## 19 December 2026 — Primary Act amendment crosswalk

**Gold-path task:** A1/A2 — provision-level reconstruction of the principal Act's amendment lineage.

Verified the exact DVA amendment targets against the official amending instruments and added a typed crosswalk:
- Act 55 of 2003, s 19 → DVA s 5(1A), effective 31 March 2005.
- Act 31 of 2008, Schedule 1 item 1 → DVA s 1 “court” definition, effective 9 August 2010.
- Act 1 of 2011, Schedule 1 item 1(a) → DVA s 18(4)(a)–(b), effective 1 April 2012.
- Act 1 of 2011, Schedule 1 item 1(b) → DVA s 18(5)(c)–(d), effective 1 April 2012.
- Act 15 of 2023, s 19 → DVA s 17(1)(d), effective 3 April 2024.

The Act 1/2011 changes are deliberately split: the misconduct/disciplinary pathway in s 18(4) and the two parliamentary reporting paragraphs in s 18(5) are distinct statutory changes. The Act 31/2008 substitution removes the former family-court alternative from the DVA definition of “court”; this is not described as a general expansion to regional courts. The Act 55/2003 insertion is recorded as a discretionary Family Advocate investigation route with its statutory conditions, not as an unconditional investigation duty.

Implementation:
- `DomesticViolence/AmendmentChronology.lean`: five typed amendment links, official source URL per link, exact DVA target and effective date, count and target/date assertions.
- `DomesticViolence/Verification.lean`: five regression projections, one for each amendment link.
- `source/primary-act-amendment-chronology.md`: substantive effect descriptions and Gazette/source locators.
- `docs/TRACEABILITY.md`: crosswalk status and explicit remaining limitations.
- `docs/OUTSTANDING_WORK_CHECKLIST.md`: A1/A2 progress and residual acceptance criteria.

Code commits: `be13d5ee3cef05d35353b7972bd10f874fb67ca9` (typed crosswalk) and `428196ad8dfd4e009c4ee636975c0428727887e0` (Verification regressions). Full pinned Lean CI is required before this increment is called verified. This does not close A1 or A2; no external-statute scope was expanded.


## 19 December 2026 — Historical amendment intervals and supersession

Extended the A1/A2 amendment crosswalk from simple effective dates to version boundaries. The primary source review identified three important supersession relationships in Act 14 of 2021:
- Section 9 substitutes DVA s 5 as amended by Act 55 of 2003. The old 2003 s 5(1A) text therefore ends on 14 April 2023; the 2021 replacement retains a modified Family Advocate route and adds a designated-social-worker route.
- Section 2 substitutes DVA s 1 as amended by Act 31 of 2008. The 2008 “court” definition is represented as a historical text version ending on 14 April 2023.
- Section 23(b) amends only DVA s 18(4)(a) of the 2011-derived text. The 2011 s 18(4)(b) disciplinary duty and s 18(5)(c)–(d) reporting paragraphs are kept separate; the 2021 change does not silently supersede those paragraphs.

The Lean crosswalk now records inclusive effective-from dates, optional exclusive end dates and explicit superseding instrument references. It has six entries; Verification contains interval and non-supersession regressions. The source chronology and traceability record the distinction and the limits of the interval model.

Code commits: `c6984787fcc6b771069badefb898cedca248f9c0` (effective intervals/supersession) and `85ba702f7d2c50e60c0aebecc80157fbafa434a1` (Verification regressions). The full pinned Lean workflow must pass before this increment is treated as verified. This remains an A1/A2 increment, not closure of either item.


## Milestone plan audit and source-first execution reset — 19 December 2026

**Scope:** Cross-cutting F7 governance/documentation control; active source anchors A1–A3/A5, principally DVA ss 1–22 and the Schedule. **Audit basis:** `AGENTS.md`, `README.md`, `docs/COMPLETION_SPECIFICATION.md`, `docs/OUTSTANDING_WORK_CHECKLIST.md`, `docs/UNRESOLVED_ISSUES.md` and the current `main` head `25b1c8d38193cabd557ded7a1305af917abaede4`.

**Findings:** (1) A–F dependency order is consistently declared across the governance documents; (2) execution history nevertheless contains extensive B/C/D/E increments while A1–A3 remain open; (3) A1/A2 wording correctly treats the amendment chronology and six provision links as partial, but the milestone summary did not make the source-first freeze operationally explicit; (4) the progress header was stale and pointed to an older CI run despite a later exact-head run.

**Corrections:** added an explicit active A-gate, ordered next-task queue and gate-exit criteria to the checklist and completion specification; updated the specification baseline to the audited main head; corrected the progress ledger's last CI-verified code SHA and run. Downstream partial work is preserved, not certified or discarded. No new B–E scope is authorised by this audit.

**Verification:** latest code commit `85ba702f7d2c50e60c0aebecc80157fbafa434a1` passed all workflow jobs in [run 50543271981](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/50543271981), including full Lean build and executable inventory. The audit changes are documentation-only; they do not alter Lean code or claim a legal milestone closed.


## A1 — original promulgated Act source and consolidation hierarchy (19 December 2026)

**DVA anchor:** whole principal Act, Act 116 of 1998, including Preamble, ss 1–22 and Schedule. **Acceptance criterion:** A1 primary-source corpus and provenance; distinguish promulgated text from consolidated comparison copies.

Located the original Act as Government Gazette 19537, 2 December 1998, through the South African Government's official PDF (`a116-980.pdf`) and a Parliament-hosted copy of the same Gazette. Reclassified the SAFLII consolidation updated 3 April 2024 as a secondary comparison text. Kept the Justice Department consolidation updated to 14 April 2023 separate and recorded its known omission of the later Act 15 of 2023 s 19 amendment to DVA s 17(1)(d). Updated the source text's front matter and primary amendment chronology with source classes and links.

**Result:** source hierarchy corrected; primary original Act acquisition path established. **Not closed:** no complete page/paragraph comparison or discrepancy disposition has yet been performed; amendment-by-amendment historical reconstruction remains open.

**Sources:** https://www.gov.za/sites/default/files/gcis_document/201409/a116-980.pdf ; https://www.parliament.gov.za/storage/app/media/Acts/1998/Act_116_of_1998_Domestic_Violence_Act.pdf ; https://www.saflii.org/za/legis/consol_act/dva1998178/ ; https://www.justice.gov.za/legislation/acts/1998-116.pdf .


## A1 — original Gazette provision index and historical boundary pass (19 December 2026)

**DVA anchor:** Act 116 of 1998, long title, Preamble and ss 1–22. **Acceptance criterion:** authoritative provision locators and correct separation of original enactment from later insertions/substitutions.

Reviewed the original Government Gazette 19537 text and created `source/original-act-gazette-reconciliation.md`. The register indexes the original Preamble and each of ss 1–22 to printed Gazette folios; distinguishes s 20's consequential amendment to CPA s 40 from DVA provisions; records that the original instrument contains no DVA Schedule; and identifies historical differences that must not be backdated (original s 1 numbering and definitions, s 17(d), s 18 institutional names, and s 21 savings). It records separate assent, publication and commencement events.

**Result:** original Act structure and source locators established. **Not closed:** this is not an exhaustive paragraph/token redline, not a visual verification of every scanned Gazette page, and not a complete amendment overlay. ss 4–22 remain to be fully reconciled against the converted consolidation and every amending instrument. A1/A2 remain open.

**Primary sources:** https://www.gov.za/sites/default/files/gcis_document/201409/a116-980.pdf ; https://www.parliament.gov.za/storage/app/media/Acts/1998/Act_116_of_1998_Domestic_Violence_Act.pdf ; https://www.gov.za/documents/domestic-violence-act .


## A3 — further official Gazette index currency check (19 December 2026)

**DVA anchor:** Act 14 of 2021 s 12 / inserted DVA s 6A; commencement controlled by Act 14 of 2021 s 28(1) and Proclamation R.117 of 2023. Checked the Justice Department's live Gazette notices index, which labels its 2026 archive “As on 07 Dec 2026”; visible latest entries extend to 4 December 2026 (GG 55824). No s 6A commencement proclamation appears in the visible indexed entries. Updated the existing s 6A source audit with the date, exact scope and limitation of this check. This remains a bounded negative result, not proof of non-existence; the only located commencement instrument still expressly excludes s 6A. No code or commencement date changed.

Source: https://www.justice.gov.za/legislation/notices/notice_list.html .



## 19 December 2026 — DVA section 1 amendment lineage

**Gold-path task:** A1/A2 — establish the exact historical version sequence for DVA s 1, the definitions and interpretation provision.

Verified Act 14 of 2021 s 2 against the official Gazette text. It expressly substitutes the whole of s 1 “as amended by section 10 of Act 31 of 2008”. The version chain is now documented as original 1998 s 1, the 2008 Schedule 1 item 1 “court” definition substitution (effective 9 August 2010), and the complete 2021 replacement (effective 14 April 2023). The audit records representative deletions, additions and revisions, including the treatment of stalking within harassment. A 20 December 2026 recheck corrected an erroneous interpretation: “recently” is bracketed as an omission in the shared-residence limb, not an insertion. The current consolidated wording is correct on that point. The targeted Lean impact audit maps affected model anchors and identifies further semantic comparisons; it does not claim an exhaustive redline.

Created `source/section-1-lineage-audit.md` and updated the original Gazette reconciliation register, primary amendment chronology, checklist and traceability matrix.

**Remaining:** complete the per-definition delta table; visually verify Gazette amendment markup; compare the complete replacement with the 2024 comparison text and later instruments; then map each operative definition to existing formal models and add historical/boundary regressions where needed. A1/A2/A5 remain open. No Lean code was changed in this increment.


## A1/A2/A5 — section 1 amendment markup and Lean impact (20 December 2026)

**DVA anchor:** s 1(1)–(2); Act 14 of 2021 s 2; historical court-definition change under Act 31 of 2008 Schedule 1 item 1. **Acceptance criterion:** primary-source interpretation of amendment markup, correction of the source record and disposition of existing Lean models.

- Rechecked the official Act 14 of 2021 Gazette PDF and its express rule: bold square-bracketed text denotes omissions; underlined text denotes insertions.
- Corrected the earlier mistaken description of “recently” as an insertion. The Gazette reads `share or [recently] shared the same residence`; “recently” was deleted. The working consolidated transcription and current Lean evidence field do not impose that deleted qualifier.
- Created `source/section-1-lean-impact-audit.md`, mapping changed clusters to `DomesticViolence/Definitions.lean`, `Model.lean`, `ProtectionOrders.lean` and `Sanctions.lean`. It records stalking's correct location within harassment, the current court-definition boundary, weapon-definition replacement, and the definition clusters still requiring exact semantic comparison.
- Corrected `source/section-1-lineage-audit.md`, `source/primary-act-amendment-chronology.md`, `source/original-act-gazette-reconciliation.md` and the controlling checklist.
- No Lean source changed: the audit found no basis to alter the current domestic-relationship predicate for the “recently” point, and the remaining changes require exhaustive text reconciliation before code is changed.

**Status:** targeted source/model-impact increment complete; A1, A2 and A5 remain open. **CI:** run 50544680411 completed successfully for commit `670bfec325542b272c70785d8d2e34265ae3e046`; this run predates the present documentation-only commits and is not represented as CI for the current head.

## A1/A2/A5 — Section 1 defined-term identity reconciliation (20 December 2026)

**DVA anchor:** s 1(1); original s 1(i)–(xxiv); Act 31 of 2008 Schedule 1 item 1; Act 14 of 2021 s 2. **Acceptance criterion:** account for every original definition by identity in the 2021 whole-section replacement and reconcile the current term count.

- Created `source/section-1-definition-identity-crosswalk.md` using the official original Act Gazette and the official 2021 Amendment Act Gazette.
- Accounted for all 24 original identities: 3 deleted (arm, dangerous weapon, standalone stalking) and 21 continuing identities. “Continuing” does not mean textually unchanged; the crosswalk classifies the material revisions.
- Identified 31 new defined-term identities in the 2021 replacement. The resulting 52-term count is now reflected in the corrected section 1 coverage matrix.
- Recorded the 2008 “court” definition substitution as a distinct historical event effective 9 August 2010; did not infer a DVA-specific transitional effect from general Act 31 provisions.
- No Lean source changed. The increment is identity/count reconciliation, not a complete word-level redline, legal review or source-fidelity certification.

**Status:** this defined-term identity task is complete; A1, A2 and A5 remain open. Next: complete phrase/paragraph collation, visually verify Gazette markup, then reconcile each operative definition with its DVA uses and Lean semantics.

**Verification note:** The previous exact-head Lean workflow, run [50545206824](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/50545206824), completed successfully before this documentation-only increment. No push-triggered workflow run is associated with the new documentation head `4152e66bddecc4e7cb8fce376e5d77448eff3336`; this increment changes Markdown records only and does not claim a new Lean build. The changed files were fetched again from `main` and their expected crosswalk/progress/checklist/traceability entries were verified.

**Verification and correction note (20 December 2026):** a direct cross-check of the identity register against the 2021 Gazette and the existing Lean declarations found that the former 51-row coverage matrix omitted “capture”. The statutory definition appears in Act 14 of 2021 s 2 (printed p. 4) and the Lean predicate `IsDvaCapture` already exists; the omission was in the coverage register, not the model. The crosswalk now lists all 31 new defined terms, and the corrected matrix contains 52 rows. This correction is reflected in the lineage audit, chronology, impact audit, checklist and traceability. Exact-head documentation commit chain ends at the subsequent verification note; no Lean code changed.

**CI boundary:** run [50545206824](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/50545206824) passed the full Lean workflow on the immediately preceding code/documentation state (commit `20de7ad8a4e7e1f659992aae66b4c8373ed1e569`). The current commits alter Markdown documentation only; no push-triggered workflow run is associated with current head `cdaa71623bdf8ee08cd7e9c634be4297190a6b54`. No new Lean-build success is claimed for this documentation head.

## A1/A2/A5 — Section 1 paragraph-level collation and source correction (20 December 2026)

- Created `source/section-1-statutory-text-collation.md`, extending the identity crosswalk into a paragraph-level operation register for all 21 continuing original definitions, 3 deletions and 31 new definitions.
- Added a distinct record of new s 1(2)(a)–(c): Protection from Harassment Act interface, simultaneous application and attribution of third-party actor conduct to a respondent. These provisions are operative text, not defined terms.
- Compared Act 14 of 2021 s 2 against the Justice Department's 2023 consolidation. Found a material discrepancy: the amending Act expressly includes “stalking” in harassment para (a)(i), but the consolidation rendering omits it. The source text retains stalking as required by the enacted Gazette. This is tracked as U-053; no official erratum was located in the bounded search.
- Recorded additional wording differences concerning “education psychological services”, “electronic communication” (identity-number definition), “irrespective of whether” in residence and the article before “directive” in the health-care personnel definition.
- Corrected five clear transcription defects in `source/domestic-violence-act-116-of-1998.md`: “denned”, malformed drug-statute line break, “decision—making”, joined “ofmaintenance”, and missing “of” in the residence definition.
- No Lean source changed. No A1/A2/A5 milestone is closed; the increment is not yet a complete word-for-word redline or independent legal review.

**Next:** inspect all pages of the 2021 amending Gazette and 2008 court-definition amendment; verify any official correction to the consolidation discrepancy; then complete the whole-Act amendment delta register before further formalisation.

## A5 — Section 1(2) model coverage qualification (20 December 2026)

A targeted code search against `DomesticViolence/Model.lean`, `WholeAct.lean` and `Verification.lean` confirmed that the existing third-party attribution model covers the core of s 1(2)(c), including the actor-outside-relationship, respondent-link and commission/aiding alternatives. No distinct executable predicate was identified for s 1(2)(a)'s preserved Protection from Harassment Act remedy or s 1(2)(b)'s simultaneous-application route. The Act's inclusion in the external-law inventory does not close those gaps. Added the explicit disposition to the statutory collation, source/model note and checklist. No Lean code changed; implementation is deferred pending A1/A2 gate completion and must remain limited to the DVA's necessary external-law interface.

**CI verification boundary (20 December 2026):** workflow run [50546322977](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/50546322977) completed successfully on commit `4e66bf3f22f622171d9f1d84650b2106a7440b9e`. The build, proof-hole scan, Lake workspace resolution, Lean formalisation build and executable model inventory all passed. Subsequent commits `7158afb` through `a246ceb` add only Markdown source/traceability/checklist/progress records; they do not change Lean code. No push-triggered run is associated with the latest documentation head at the time of this note, so the successful run is not represented as a test of those later documentation-only commits.


## A1/A2 — Act 31 of 2008 court-definition source audit (20 December 2026)

**DVA anchor:** s 1 definition of “court”; Act 31 of 2008 Schedule 1 item 1; ss 9–11; Proclamation R.41 of 2010. **Acceptance criterion:** verify the historical substitution and commencement against the promulgated Gazette and distinguish relevant transitional text from any DVA-specific rule.

- Created `source/act31-2008-dva-court-definition-audit.md` from the official Government Gazette 31579 and the official Government Gazette facsimile for Proclamation R.41.
- Verified the exact operation: Act 31 Schedule 1 item 1 removes the DVA s 1 alternative for “any family court established in terms of an Act of Parliament”. The operative definition was limited to a magistrate’s court for a district contemplated in the Magistrates’ Courts Act.
- Verified the proclamation fixes 9 August 2010. The historical interval ends when Act 14 of 2021 s 2 replaced the whole of s 1 on 14 April 2023.
- Reviewed Act 31 ss 9–10. These provisions concern proceedings and institutional arrangements for former Divorce Courts; no DVA-specific transitional rule for protection-order proceedings or express preservation of the deleted family-court alternative is identified. The audit does not infer one.
- Identified U-054: the Proclamation R.41 facsimile header reads 2 August 2010, whereas the gov.za Act landing page cites Gazette 33448 as 6 August 2010. The operative commencement date is not disputed; the publication-date provenance conflict remains open.

**Status:** targeted source-verification increment complete; A1/A2 remain open. No Lean code changed. This is documentation/source work, not a complete Act redline or legal opinion.

**CI boundary:** no Lean code changed. The latest known successful Lean workflow remains run [50546322977](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/50546322977) on commit `4e66bf3f22f622171d9f1d84650b2106a7440b9e`; it predates this documentation increment and is not claimed as verification of the current documentation head. Exact-head workflow status must be checked after the final commit.


**Exact-head verification for this documentation increment:** after the source, checklist, chronology, traceability and issue-register updates, `main` was at `496afcfa65ea2b5f3a09b88d9d8d433b0a4d9b3f`. The GitHub Actions push-run query returned no workflow run for that SHA. The change set from the prior recorded head `749cb141c40724ecf67ce55d5c57f7c2662b40e1` contains only six Markdown files; no Lean source, tests or workflow files changed. Accordingly no new Lean build is claimed. Repository file re-fetch and commit comparison confirmed the expected six-file change set and U-054/source-audit entries.


## A1/A2 — Act 55 of 2003 and Act 1 of 2011 primary amendment audit (20 December 2026)

**DVA anchors:** s 5(1A); s 18(4)(a)–(b); s 18(5)(c)–(d). **Acceptance criterion:** compare the enacted amendment text against the DVA targets, verify commencement, and delimit later substitutions.

- Created `source/act55-2003-and-act1-2011-dva-amendment-audit.md`.
- Visually inspected the relevant Gazette page image for Act 55 of 2003 s 19 (GG 26206, printed folio 16). It inserts s 5(1A), a conditional, discretionary Family Advocate investigation concerning an affected minor/dependent child's welfare. Proclamation R.13 fixes commencement on 31 March 2005; s 19 is not excluded.
- Inspected Act 1 of 2011 Schedule 1 item 1 (GG 34298, printed folios 36–38). It replaces s 18(4) in full and s 18(5)(c) and (d). The audit distinguishes the Secretariat notification duty from the default disciplinary-proceedings duty. It treats the replacement of paragraph (d) as a complete paragraph substitution, not as a local amendment to item (iii).
- Reconciled the subsequent Act 14 of 2021 s 23(b): only s 18(4)(a) is substituted, with the Secretariat Act year updated and “forthwith” changed to “immediately”. Paragraph (b) of subsection (4) and paragraphs (c) and (d) of subsection (5) are not replaced by that provision. Act 14 s 9 substitutes the whole of s 5, ending the historical s 5(1A) version from 14 April 2023.
- Updated the primary amendment chronology, controlling checklist and traceability register. No Lean code changed and no general external-Act formalisation was undertaken.

**Status:** source-audit increment complete; A1/A2 remain open. The provision-to-model semantic audit and full Act redline remain outstanding.


**Exact-head verification boundary:** the documentation increment was committed on `main` at `0f92666539da3ad51dbaa1a1ee368d7c7eb65271`. The push-event workflow query returned no Actions run for that exact SHA. The increment changes five Markdown files only; no Lean source, test or workflow file changed. The five files were re-fetched from `main` and checked for the new audit and s 18 version-boundary entries. No new Lean-build result is claimed.


## Act 14 of 2021 — DVA s 20 and Schedule source increment (20 December 2026)

- Created `source/act14-2021-s20-schedule-audit.md` for checklist A1/A2, anchored to DVA s 20 and the Schedule.
- Checked Act 14 of 2021, GG 45824, ss 27–28 and Schedule, printed folios 64 and 66. Identified all four Schedule targets and the precise DVA dependency for each, without expanding into formalisation of the Criminal Procedure Act, Firearms Control Act, Protection from Harassment Act or Superior Courts Act.
- Verified the commencement split: s 19A commenced on publication, 28 January 2022; s 20 and the Schedule commenced on 14 April 2023 under Proclamation R.117/2023; s 6A is excepted from that general commencement.
- Inspected the Gazette page image. It confirms that the Criminal Procedure Act amendment targets paragraph 40(1)(q); the extracted “(g)” is an OCR error. The current working Schedule transcription correctly says (q).
- Recorded the interpretive distinction that “stalking” is removed as a standalone DVA definition/list item but retained in the DVA harassment definition; the Schedule's PHA cross-reference deletions do not erase that conduct category.
- Updated the source chronology, checklist and traceability. No Lean code, tests or workflow files changed.

**Status:** bounded Schedule-source inspection and transcription comparison complete. A1/A2 remain open for the complete Act-wide redline, amendment intervals, transitional/savings reconciliation and legal review. This is a documentation/source increment only; no Lean build is claimed.


## Act 14 of 2021 — DVA sections 2–4A primary-source tranche (20 December 2026)

- Created `source/act14-2021-sections-3-to-8-amendment-audit.md`, checklist A1/A2, covering Act 14 ss 3–8 and DVA ss 2(c), 2A, 2B, 3, 3A, 4 and 4A.
- Compared the enacted amendment text with the working principal-Act transcription. Inspected official Gazette page images for printed folios 18, 20, 22, 24 and 26.
- Recorded the distinct functionary/residual-adult reporting regimes; the discretionary and mandatory arrest thresholds; the limited evidence-gathering entry power; the revised representative/child application and consent rules; and the safety-monitoring notice's joint-residence/personal-safety thresholds and execution/reporting safeguards.
- Updated the primary amendment chronology, checklist and traceability register.
- No Lean code, tests or workflow files changed. The model-to-source semantic audit remains outstanding; no build is claimed.

**Status:** targeted primary-source collation and Gazette image check complete for Act 14 ss 3–8. A1/A2 remain open for full Act-wide redline, all historical intervals, transition/savings reconciliation and independent legal review.

## Act 14 of 2021 — DVA sections 5–12 primary-source tranche (20 December 2026)

- Created source/act14-2021-sections-9-to-18-amendment-audit.md for checklist A1/A2, covering Act 14 ss 9–18 and DVA ss 5–12, including inserted ss 5A–5C and 6A.
- Compared the enacted text with the working consolidated transcription and inspected official Gazette page images for printed folios 28, 40, 42, 44, 46, 48, 50, 52 and 54.
- Recorded the revised interim-order conjunctive threshold and service paths; the two child-welfare investigation routes; witness attendance, ECSP particulars/removal and existing/reciprocal-order provisions; the distinct final-order pathways; changes to protection-order terms and address protections; the breach-arrest threshold and mandatory risk factors; weapon seizure grounds/custody categories; variation/set-aside procedure; publication restriction; and territorial jurisdiction.
- Identified the critical commencement boundary: Act 14 s 12 inserts DVA s 6A, but Act s 6A is excepted from Proclamation R.117/2023. The consolidated annotation says commencement is “to be proclaimed”; no later official proclamation was located in this bounded search. U-055 records the unresolved commencement status.
- Updated the amendment chronology, checklist, traceability, unresolved-issues register and README.
- No Lean code, tests, ontology or workflow files changed. This is a documentation/source increment; no Lean build is claimed.

**Status:** targeted primary-source and page-image review complete for Act 14 ss 9–18. A1/A2 remain open for full Act-wide redline, all historical intervals and transitional/savings effects, provision-to-model reconciliation and independent legal review.


## A1/A2 — Act 14 of 2021 sections 19–26 source audit (20 December 2026)

**DVA anchors:** ss 13, 15, 16, 17, 18, 18A, 18B, 19 and 19A. **Acceptance criterion:** identify each operative DVA delta in Act 14 ss 19–26, distinguish the applicable commencement event, and reconcile later amendments that supersede or preserve the text.

- Created `source/act14-2021-sections-19-to-26-amendment-audit.md` from Act 14 of 2021, GG 45824, printed folios 54–64. It records immediate service and special personal-service routes; discretionary and mandatory costs; appeal/review cross-reference; four DVA offence bases and penalty bands; prosecution restrictions/policy; separate s 18A and s 18B directive authorities; expanded regulation subjects and conditions; and the two s 19A parliamentary-submission/reporting regimes.
- Distinguished commencement: s 19A commenced on publication, 28 January 2022; ss 19–25 commenced 14 April 2023 under Proclamation R.117/2023. The s 19A 12-month period runs from assent (25 January 2022), not publication, and expired 25 January 2023.
- Cross-referenced Act 1/2011's s 18(4)(b) and s 18(5)(c)–(d) replacements, Act 14/2021 s 23's limited replacement of s 18(4)(a), and Act 15/2023 s 19's later amendment of s 17(1)(d).
- No Lean code, tests or ontology changed. This is a targeted source audit; page-image verification for printed folios 54–62, complete whole-Act redline, effective-interval model, transitional/savings review and subsection-level model reconciliation remain outstanding. A1/A2 remain open.

**Verification boundary:** source/documentation-only increment. The audit was committed on `efdb0978910ca9712087a95e27959060b831b619`; exact-head CI status is to be checked after documentation synchronisation. No Lean build is claimed.


## A1/A2 — Act 14 of 2021 sections 19–28 source tranche (20 December 2026)

**DVA anchors:** ss 13, 15–20, 18A–18B, 19A; Act s 28 commencement. **Acceptance criterion:** establish the exact statutory delta, affected DVA provisions, Gazette locator and effective interval for Act 14 ss 19–28.

Created `source/act14-2021-sections-19-to-28-amendment-audit.md`. Checked Act 14 of 2021, GG 45824, printed folios 54, 56, 58, 60, 62, 64 and 66 against the official Gazette page images and text layer, and checked Proclamation R.117 of 2023 separately.

The audit records the substituted DVA s 13(1) service rules; s 15 costs; s 16 appeal/review reference; s 17 offence routes and penalty tiers; s 18 prosecution provisions and the narrow s 18(4)(a) replacement; inserted ss 18A–18B; substituted s 19; inserted s 19A; substituted s 20; and s 28 commencement. It expressly preserves the 2011 text of s 18(4)(b) and s 18(5)(c)–(d), and notes that DVA s 14 is not amended by this tranche.

**Temporal result:** DVA s 19A commenced 28 January 2022 under Act 14 s 28(2). Act 14 ss 19–25 and 27 and the Schedule commenced 14 April 2023 under Proclamation R.117/2023. Act 14 s 6A remains excepted and without a verified commencement date (U-055). The 12-month s 19A submission period runs from assent on 25 January 2022, not publication or general commencement.

**Verification boundary:** source/documentation-only increment. No Lean source, ontology or tests changed; no build is claimed. The Gazette page-image check covered printed folios 54–66. The Act-wide redline, full effective-version history, transitional/savings review, source discrepancy resolution and subsection-level model reconciliation remain open. The new audit is not a legal opinion or a review of all instruments issued under ss 18A–19A.


## A1/A2 — Act 14/2021 and Act 15/2023 s 17(1)(d) version and commencement reconciliation (20 December 2026)

**DVA anchor:** s 17(1)(d). **Checklist:** A1/A2. **Primary sources:** Act 14 of 2021 s 22, GG 45824; Act 15 of 2023 s 19, GG 50430, printed p. 22; Act 14 s 28(2) and the general commencement proclamation.

Reconciled the 2021 replacement and the later 2024 substitution. From 14 April 2023, Act 14/2021 s 22 supplied the affidavit-only document route in s 17(1)(d). Act 15/2023 s 19 substituted that paragraph from 3 April 2024, retaining the s 8(4)(a) affidavit and adding a declaration relating to any application contemplated in the Act. Wilfulness and material falsity remain cumulative elements; the two document routes are alternatives. The existing Offences.lean predicate already expresses this structure, and Verification.lean already contains independent positive tests for each route and negative tests for an unrelated declaration, lack of wilfulness and lack of materiality. No code change was necessary.

**Commencement correction:** corrected two contradictory documentary statements concerning DVA s 19A. Act 14 s 28(2) commenced s 19A **on publication**, 28 January 2022. Assent on 25 January 2022 is the distinct statutory anchor for the 12-month submission deadline (25 January 2023). Corrected the Act 14 provision map and A2 checklist wording; the Lean chronology already encoded the correct .onPublication/28 January 2022 event.

**Files:** source/act14-2021-sections-19-to-28-amendment-audit.md; source/act14-2021-provision-amendment-map.md; source/judicial-matters-amendment-act-15-2023-domestic-violence.md; docs/OUTSTANDING_WORK_CHECKLIST.md; this progress ledger.

**Verification boundary:** documentation/source correction only; no Lean code or tests changed. Existing regression declarations were inspected in DomesticViolence/Offences.lean and DomesticViolence/Verification.lean. The full Act redline and historical offence-law selector remain open; no legal review is claimed.


## A1/A2 — DVA section 14 legal-representation version continuity (20 December 2026)

**DVA anchor:** s 14. **Acceptance criterion:** verify the original provision, commencement, amendment lineage and current model disposition against the enacted Act and the identified amending Acts.

- Created `source/section-14-version-continuity-audit.md`.
- Verified the original s 14 text: any party to proceedings under the Act may be represented by a legal representative. The principal Act commenced on 15 December 1999 under Proclamation R.97.
- Cross-checked the repository's amendment target records for Acts 55/2003, 31/2008, 1/2011, 14/2021 and 15/2023. None identifies s 14 as amended. The audit records the resulting 15 December 1999–present interval as a bounded finding, expressly subject to the incomplete A1/A2 source-corpus gate.
- Inspected the existing model: `Section14RepresentationEntitlement` requires party status and does not create a duty to retain counsel. The existing positive regression is identified; no negative non-party regression is claimed.
- Updated the controlling checklist and traceability register. No Lean source, tests, ontology or workflow files changed.

**Verification boundary:** source/documentation-only increment. No Lean build or test result is claimed. A1/A2 remain open for the complete Act redline, historical version model, transitional/savings analysis, Gazette discrepancy closure and independent legal review.


## A1/A2 — Section 1 Gazette transcription fidelity correction (20 December 2026)

- Compared the working DVA s 1 transcription with the original 1998 Gazette and the enacted Act 14/2021 s 2 replacement.
- Corrected 19 statutory citations by restoring the enacted “Act No.” form. Kept the repository's editorial amendment annotations separate from statutory text.
- Corrected two additional transcription artefacts: “Director—General” to “Director-General”; and `section 6A(3) (i)` to `section 6A(3)(i)`. The Gazette image confirms “judgement” (with an “e”) is the enacted spelling, so it was retained; an initial OCR-based proposed correction was withdrawn.
- Visually inspected all three original Act s 1 Gazette pages (printed folios 2, 4 and 6) and all eight Act 14 s 2 pages (printed pp. 4–18). The 2021 page images confirm amendment markup, the respondent and third-party actor definitions, stalking retained within harassment, the conjunction structure, “this Act” punctuation, the weapon definition and the enacted spelling “judgement”.
- Added `source/section-1-gazette-transcription-corrections.md` and updated the statutory collation and controlling checklist.

**Boundary:** this is a bounded source-transcription correction, not the full 52-term redline or Act-wide page-image review. No Lean code/tests changed and no build/test result is claimed. A1/A2/A5 remain open.


## A1/A2 — Principal Act amendment-currency review (20 December 2026)

**DVA anchor:** Act 116 of 1998 and its amendment lineage. **Acceptance criterion:** check the current official Act source record for later principal-Act amendments and distinguish amendments to the Act from delegated instruments made under it.

- Reviewed the current South African Government Domestic Violence Act landing page. It continues to list five amending Acts: 55/2003, 31/2008, 1/2011, 14/2021 and 15/2023.
- Investigated the 2026 Gazette item GN R.7372, GG 54519, 17 April 2026, printed p. 17. It is expressly made under DVA s 19(1) and amends regulation 1(1) by inserting “sign”; it is a Regulations amendment, not a principal-Act amendment.
- Recorded the source hierarchy, classification and bounded-search limitation in `source/primary-act-currency-review-2026-12-20.md`; cross-referenced it from the principal amendment chronology and A1 checklist.
- No later principal-Act amendment was identified in this bounded review. This is not a claim that every Gazette or unindexed instrument has been exhaustively searched. The GN R.7372 definition is left for the C/D regulations workstream; no scope expansion was undertaken here.

**Verification boundary:** documentation/source-currency increment only. No Lean, ontology or tests changed; no build or CI success is claimed. A1/A2 remain open for full paragraph redline, historical text intervals, transitional/savings analysis and complete source reconciliation.


## A1/A2 — Sections 2 and 3 original-text lineage (20 December 2026)

**DVA anchors:** ss 2(a)–(c), 3(1)–(3) and inserted s 3A. **Acceptance criterion:** establish the original Gazette wording, amendment operation and effective boundary for this provision tranche.

- Visually checked original Act 116 of 1998, GG 19537, printed folio 6. The original s 2 imposes SAPS assistance and conditional notice/explanation duties; original s 3 contains one discretionary warrantless-arrest power.
- Reconciled Act 14/2021 s 3: s 2(a)–(b) are unchanged in the checked amendment record; s 2(c) is substituted, retaining the reasonable-possibility condition and changing “his or her” to “their”.
- Reconciled Act 14/2021 s 5: the whole of s 3 is substituted. The current section separates discretionary s 3(1) arrest, mandatory s 3(2) arrest and the non-SAPS peace-officer assistance duty in s 3(3). Act 14 s 6 inserts s 3A after s 3.
- Recorded the 14 April 2023 commencement boundary and the distinction between the s 6A exception and the commenced amendments to ss 2 and 3.
- Added source/sections-2-and-3-historical-text-lineage-audit.md and cross-referenced it from the original-Gazette reconciliation register and A1 checklist.

**Verification boundary:** source/documentation-only. No Lean, ontology or tests changed; no build/CI result is claimed. Whole-Act paragraph redline, effective-version model, transitional/savings audit and independent legal review remain open.


## A1/A2 — Sections 4–6 historical text lineage (20 December 2026)

**DVA anchors:** ss 4(1)–(7), 4A, 5(1)–(9), 5A–5C and 6(1)–(7). **Acceptance criterion:** reconcile original Gazette text, intermediate amendment history, replacement/insertion operations and commencement boundaries for this procedural tranche.

- Compared original Act 116 of 1998, GG 19537, printed folios 8–10, with the working consolidated transcription and Act 14/2021 Gazette text.
- Recorded the original s 4 application, consent exceptions, minor route, undue-hardship urgent filing, supporting affidavits and clerk lodgement/dispatch rules; contrasted these with Act 14 s 7's ex parte/electronic/direct urgent filing, revised consent and child routes, harm threshold and repository capture.
- Recorded original s 5 and the intermediate Act 55/2003 s 19 insertion of subsection (1A), then the complete substitution by Act 14 s 9. The interim-order threshold is now conjunctive: prima facie domestic violence, actual/potential harm to the complainant, and immediate necessity to protect against that harm. Service, notice, effective-time and repository obligations were distinguished.
- Recorded the original single non-appearance route under s 6 and Act 14 s 11's separate s 5(3) prima facie route and s 5(4) balance-of-probabilities hearing route, together with complainant non-appearance and service/effect provisions.
- Identified ss 4A and 5A–5C as new 2021 insertions without original 1998 predecessors; existing amendment audit remains the detailed source for those sections.
- Added source/sections-4-to-6-historical-text-lineage-audit.md and cross-referenced the A1 checklist.

**Verification boundary:** source/documentation-only. Text-layer source comparison; no Gazette page images independently inspected for this tranche. No Lean, ontology or tests changed; no build/CI result is claimed. A1/A2 remain open for full page-image and paragraph redline, complete effective-version model, transitional/savings reconciliation and independent legal review.


## Sections 7–12 historical text lineage and transcription correction — 20 December 2026

**Checklist:** A1 and A2. **DVA anchors:** ss 7–12. **Acceptance advanced:** compare original provisions and effective amendment operations against the authoritative Gazette; preserve partial versus whole-section operations and correct verified transcription defects.

- Reconciled original ss 7–12 in GG 19537, printed folios 10–16, with Act 14/2021 ss 13–18 in GG 45824, printed folios 44–54.
- Recorded the exact operation for each provision: s 7 partial substitutions plus inserted s 7(4A); s 8 partial substitutions; s 9 whole-section substitution; s 10 subsections (1)–(2) only; s 11 subsection (2) only; and s 12 subsections (1)–(2) only. Preserved the continuing original subsections and the 14 April 2023 effective boundary.
- Visually inspected original Gazette folios 10, 12, 14 and 16 and Act 14 Gazette folios 44, 46, 48, 50, 52 and 54.
- Corrected two transcription defects in `source/domestic-violence-act-116-of-1998.md`: the s 9 heading now reflects the substituted “Seizure of weapons”; s 7(4A)(a) now reads “specified magistrate’s court”, matching Act 14 s 13(b).
- Added `source/sections-7-to-12-historical-text-lineage-audit.md` and updated the original-Gazette reconciliation register, checklist and traceability.

**Verification boundary:** primary-source and documentation increment with targeted visual page-image inspection. No Lean, ontology or tests changed. No build/test or exact-head CI success is claimed. Source verification remains targeted and proportionate. The remaining A1/A2 questions concern identified historical versions and the legal disposition of specific transitional/savings issues.


## Sections 13–22 original-text lineage and transcription correction — 20 December 2026

**Checklist:** A1/A2. **DVA anchors:** ss 13–22. **Acceptance advanced:** reconcile original section text and the known amendment sequence; inspect original Gazette page images; correct verified transcription/lineage defects.

- Inspected original Act 116/1998 Gazette GG 19537, printed folios 16, 18 and 20, covering ss 13–22.
- Mapped s 13(1) replacement; unchanged s 13(2); unchanged s 14; whole-section replacements of ss 15, 16, 17, 19 and 20; the 2011/2021 staged amendments to s 18; insertion of ss 18A and 18B and s 19A; and the bounded no-amendment findings for ss 21–22.
- Preserved the historical distinction between original DVA s 20 (a consequential amendment to CPA s 40(1)) and the substituted current DVA s 20 referring to the Schedule.
- Preserved the section 18 sequence: Act 1/2011 replaced s 18(4) and s 18(5)(c)–(d), effective 1 April 2012; Act 14/2021 later replaced s 18(1)–(2) and only s 18(4)(a), effective 14 April 2023. The 2011 s 18(4)(b) and s 18(5)(c)–(d) text remains in the current source.
- Preserved the section 17 sequence: Act 14/2021 whole-section substitution from 14 April 2023; Act 15/2023 s 19 replacement of s 17(1)(d) from 3 April 2024.
- Corrected the missing space in s 18(4)(a) against Act 14/2021 s 23(b), and corrected the s 18(5)(d) editorial annotation from “amended” to “substituted”.
- Added `source/sections-13-to-22-historical-text-lineage-audit.md`; updated the original-Gazette reconciliation, checklist and traceability.

**Verification boundary:** source/documentation increment; original Gazette page images for folios 16, 18 and 20 inspected, and prior amendment audits relied upon for the relevant amendment Gazette images and commencement evidence. No Lean, ontology or tests changed. No build/CI result is claimed. This is a targeted source audit; the remaining A1/A2 questions concern identified historical versions and specific legal dispositions.


## A1/A2 — Sections 4–6 page-image verification (20 December 2026)

**DVA anchors:** ss 4(1)–(7), 5(1)–(7), 6(1)–(7), with the intermediate former s 5(1A). **Acceptance advanced:** visually inspect the original promulgated text and the page images of the amending provisions, then reconcile their operation and structure against the existing source audit.

- Inspected original Act 116/1998, GG 19537, printed folios 8 and 10. These pages contain original s 4, the continuation of s 5, and original s 6. The visual check confirms the previously recorded application, interim-order and final-order structures.
- Inspected Act 55/2003, GG 26206, printed folio 16, s 19. The page image confirms the insertion of former DVA s 5(1A) after subsection (1), rather than a substitution or amendment to another subsection.
- Inspected selected Act 14/2021, GG 45824 page images: folios 22 and 24 (s 7 and s 8); 28 and 30 (s 9); 32 (s 10); and 40 and 42 (s 11). The images confirm the whole-section substitution operations for ss 4, 5 and 6, the new s 4A and ss 5A–5C insertion headings, the revised conjunctive s 5 interim-order threshold, and the two separate s 6 non-appearance routes.
- No new transcription discrepancy was identified in this targeted pass. The prior legal lineage conclusions remain unchanged.
- Updated the dedicated source audit, A1/A2 checklist record, original-Gazette reconciliation and source-to-Lean traceability. No Lean code, ontology or tests changed.

**Verification boundary:** source/documentation-only. This is targeted visual inspection of the cited pages, not a complete page-by-page inspection of every inserted provision or a full exhaustive transcription exercise. No local Lean build was run. The prior exact-head CI run 50553484313 passed at parent commit `65bef08a107b1a6ecf2b74516f7f6790afc12718`; it does not verify this new documentation commit. A1/A2 remain open.


## A1/A2 — Sections 2–3 page-image verification (20 December 2026)

**DVA anchors:** ss 2(a)–(c), 3(1)–(3), and inserted s 3A. **Checklist anchors:** A1 and A2. **Acceptance advanced:** visually inspect the original DVA wording and the page images of the 2021 amendment operations; reconcile retained, substituted and inserted provisions and their effective boundary.

- Inspected original Act 116/1998, GG 19537, printed folio 6. The image confirms the original s 2 assistance/notice structure and the single discretionary s 3 warrantless-arrest rule.
- Inspected Act 14/2021, GG 45824, printed folio 18 for s 3's substitution of DVA s 2(c) and the separate s 2A/2B insertion heading; printed folio 20 for s 5's whole-section substitution of DVA s 3; and printed folio 22 for s 6's insertion of s 3A.
- Confirmed the amendment boundary: s 2(a)–(b) remain unchanged in the checked instrument; s 2(c) is substituted; s 3 is wholly substituted; s 3A is inserted. The relevant amendments commenced 14 April 2023 under Proclamation R.117/2023; s 6A's exception does not defer them.
- No additional transcription defect was identified. Updated the dedicated source audit, checklist, traceability, README and original-Gazette reconciliation. No Lean code, ontology or tests changed.

**Verification boundary:** targeted primary-source/page-image and documentation work only. The images are not an independent legal review; inserted ss 2A–2B are not fully page-image audited by this increment. CI run 1985 passed at parent commit `65104907c06c5de86be1511f0929b7dad662cbec`; no exact-head CI result is claimed for this new documentation commit. A1/A2 remain open.


## A1/A2 — Sections 2–3 primary page-image verification (20 December 2026)

**DVA anchors:** s 2(a)–(c), s 3(1)–(3), inserted s 3A. **Acceptance advanced:** visually verify the original enacted page and the amendment pages for the specific amendment operations.

- Inspected original Act 116/1998, GG 19537, printed folio 6 (PDF page 4). The image confirms the original s 2 assistance/notice/explanation duties and the original single discretionary s 3 warrantless-arrest rule.
- Inspected Act 14/2021, GG 45824, printed p. 18 (PDF page 9), confirming s 3's substitution of DVA s 2(c), including the retained reasonable-possibility qualification and pronoun change; ss 2A–2B insertion heading also visually confirmed.
- Inspected Act 14/2021 printed p. 20 (PDF page 10), confirming s 5's whole-section replacement of DVA s 3 and its separate discretionary, mandatory and non-SAPS assistance routes.
- Inspected Act 14/2021 printed p. 22 (PDF page 11), confirming s 6 inserts DVA s 3A after s 3 and the entry safeguards printed in that provision.
- The initial structural visual pass found no discrepancy; a subsequent focused word-and-paragraph comparison identified two s 3 transcription defects, now corrected in the working statutory text and source audit. No Lean declarations, ontology entries or tests changed. The amendment and commencement conclusions remain unchanged.

**Verification boundary:** targeted visual page-image inspection, not an independent legal review. Exact parent-head CI run [50554175309](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/50554175309) passed for parent commit `65104907c06c5de86be1511f0929b7dad662cbec`; this documentation-only increment requires its own exact-head CI run. A1/A2 remain open.


## A1 — Section 3 Gazette transcription corrections (20 December 2026)

**DVA anchors:** s 3(2), s 3(3)(b)(iii) and (c). **Acceptance advanced:** correct verified text/paragraph-structure defects against the amending Gazette page image and record their provenance.

- Corrected s 3(2) from “who they” to the Gazette wording “whom they”.
- Restored s 3(3)(c) as a separate paragraph; s 3(3)(b)(iii) now ends “if applicable; and”, followed by the separate further-assistance duty in paragraph (c).
- Source: Act 14/2021, GG 45824, printed p. 20, PDF page 10. The corrections are recorded in `source/sections-2-and-3-historical-text-lineage-audit.md` and `source/original-act-gazette-reconciliation.md`.
- No Lean, ontology or test changes were made. The changes correct transcription/structure only and do not alter the model's legal propositions.

**Verification boundary:** visually checked against the official Gazette page image; no full exhaustive transcription exercise or exact-head CI success is claimed. A1/A2 remain open.


## A1 — Sections 7–9 targeted Gazette transcription corrections (20 December 2026)

**Checklist:** A1 (with source-version evidence supporting A2). **DVA anchors:** ss 7(1)(c), 7(5)(a), 7(5)(c), 8(4)(c), 9(1)(a)–(b). **Acceptance advanced:** verify amended text against the official Gazette page images and correct transcription defects.

- Visually inspected Act 14/2021 GG 45824 printed p. 46 (DVA s 7 amendment), p. 48 (s 8 amendment), and pp. 50–52 (s 9 replacement).
- Corrected s 7(1)(c)'s missing parentheses in “subsection (1)(c)” and removed two spurious spaces before punctuation in s 7(5).
- Restored the omitted “in the prescribed form” qualification in s 8(4)(c).
- Corrected s 9(1)(a)'s wording to “themselves, any person in the domestic relationship or a related person, or any other person”; restored “or a related person” in s 9(1)(b).
- Added `source/sections-7-to-9-gazette-transcription-audit.md`; updated the ss 7–12 lineage audit, original-Gazette reconciliation, checklist and traceability. No Lean declarations, ontology entries or tests changed.

**Verification boundary:** page-image-backed targeted corrections only, not an independent legal review of ss 7–12. No exact-head CI result is claimed for these source/documentation changes. A1/A2 remain open.


## A1 — Sections 10–12 focused Gazette cross-check (20 December 2026)

**Checklist:** A1. **DVA anchors:** ss 10(1)–(3), 11(1)–(2), 12(1)–(3). **Acceptance advanced:** compare amended and retained wording against the official Act 14 Gazette pages.

- Rechecked the working transcription against Act 14/2021 GG 45824 printed p. 52 (s 10(1)–(2), s 11(2)) and p. 54 (s 12(1)–(2)).
- Confirmed the 10-day opposition route and variation conditions in s 10; s 11(2)'s publication restriction and bona fide law-report exception; and s 12's expanded connections and no-minimum-period provision.
- Confirmed that s 11(1) and s 12(3) were not among the subsections substituted by Act 14 s 17 and s 18 respectively.
- No additional transcription defect was identified in this targeted comparison. Recorded the result in `source/sections-7-to-12-historical-text-lineage-audit.md`. No Lean/model/test changes.

**Verification boundary:** targeted page-image cross-check, not a complete retained-text redline. No exact-head CI result is claimed. A1/A2 remain open.


## Return to substantive Act formalisation — 20 December 2026

The active execution priority is formalising the Act under checklist B, using the existing consolidated text, amendment maps and provision-specific source notes. No A1/A2 closure is claimed; source verification remains targeted and proportionate, and the existing section-level audits remain the accepted basis.

### DVA sections 13(2) and 14

- Added `Section13FinancialAssistanceScheme` and `Section13FinancialAssistanceProvisionRequired` in `DomesticViolence/ProceedingsAndCosts.lean`. The predicate captures the s 13(2) duty that the regulations provide State financial assistance for fees of any service under the Act to both complainants and respondents who lack means. It deliberately models the required scope of the regulatory scheme, not a direct individual payment entitlement.
- Added a projection theorem and positive/negative regressions in `DomesticViolence/Verification.lean`; a scheme covering complainants but not respondents fails.
- Corrected the s 14 `ActRule` actor in `DomesticViolence/WholeAct.lean` from complainant to the new precise `partyToProceedings` actor. The substantive `Section14RepresentationEntitlement` remains an entitlement, not a duty to retain counsel. Added positive and non-party negative regressions.
- Updated the ontology, source-to-Lean traceability, checklist and active execution instructions to reflect the return to B work.
- Primary provision basis: DVA s 13(2) and s 14 in `source/domestic-violence-act-116-of-1998.md`; amendment chronology records no later amendment to these provisions in the checked register. This is not an independent certification of the complete amendment corpus.
- Verification: pending exact-head Lean build and CI at the time of this entry. No claim of compilation or CI success is made.


## Section 13(1) service formalisation — 20 December 2026

**Checklist:** B8, DVA s 13(1)(a)–(c). **Acceptance target:** encode the service actor, recipient, place, timing, prescribed manner, shared-residence personal-service branches and court-controlled alternative-service gateway; add positive/negative boundary regressions; map each route to its source and ontology.

- Strengthened `Section13ServiceFacts` and `Section13ServiceCompliant` in `DomesticViolence/ProceedingsAndCosts.lean`: service must be on the person affected, immediately and in the prescribed manner. The actor and place are closed inductive types, limiting the routes to clerk/sheriff/peace officer and residence/business/employment/study respectively.
- Retained the two separate s 13(1)(b) shared-residence document/recipient branches and added regressions rejecting failure to hand-serve either recipient personally in their respective document branch, and confirming that the special hand-service condition does not apply when the parties do not share a residence. A separate boundary regression rejects non-immediate service.
- Recast s 13(1)(c)'s trigger as the court's satisfaction that prescribed service cannot be effected; an alternative-service order must specify the alternative form or manner.
- Added positive and negative regressions for ordinary service, affected-person recipient, shared-residence hand service and the alternative-service gateway in `DomesticViolence/Verification.lean`.
- Source: `source/domestic-violence-act-116-of-1998.md`, s 13(1)(a)–(c); substituted by Act 14/2021 s 19 effective 14 April 2023. Code models statutory gates, not prescribed forms, proof of service or the full service packet.
- Updated B8 and traceability. B8 remains partial; no wider service procedure or external procedural Act was imported.
- Code commits: `0571898fb6b1eacf38d9448dc814eb5be6b5b821` and `c0c2e222a6cde337763f3410ba19974f5949a076`. Exact-head verification pending.


### Verification correction and CI record

The first full-workflow attempts after strengthening `Section13ServiceCompliant` exposed a stale projection theorem in `Verification.lean`: it still projected only immediacy and prescribed manner and omitted the newly explicit affected-person condition. The compiler error was not suppressed. The projection was corrected to expose all three conjuncts in commit `574423dc2f7b46e786e1343b06afe7c9ddfbd61e`. The pinned Lean build then passed on that exact code commit in [workflow run 50555785170](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/50555785170); the executable model-inventory step was still running at the time this progress note was written. Earlier failing runs 50555625626, 50555639026, 50555659000, 50555677195, 50555682205, 50555687367, 50555723241 and 50555732178 all failed at the same stale projection in `Verification.lean`; these are retained as failed runs, not represented as successful checks. Exact final workflow completion remains unverified until run 50555785170 concludes.


## Section 15(2) mandatory costs refinement — 20 December 2026

**Checklist:** B8. **DVA anchor:** s 15(2), substituted by Act 14 of 2021 s 20, effective 14 April 2023. **Acceptance target:** distinguish the mandatory respondent costs order on final-order issue from the four enumerated cost heads, without assuming that each kind of expense was necessarily incurred.

- Audited the current provision text in `source/domestic-violence-act-116-of-1998.md` and the amendment audit. Section 15(2) says the court must make a costs order against the respondent in respect of the four listed heads when a final protection order is issued.
- Corrected an over-strong abstraction in `Section15MandatoryCostsDuty`: the prior predicate required every listed cost head to be included in every final-order case, even where no expense of that kind had arisen.
- The refined structure records, separately for each head, whether costs were incurred and whether they were included. A final order always requires a respondent costs order; each incurred head must be included. The model does not require fictional or non-existent expenses.
- Added regressions for (i) no enumerated expenses incurred but mandatory order still made, (ii) one incurred head correctly included, (iii) omission of incurred service costs, and (iv) omission of the mandatory respondent costs order.
- Updated B8 status detail, source-to-Lean traceability, ontology and decision log. B8 remains partial; this does not formalise costs quantum, taxation, proof of expenditure or all service/fee interfaces.
- Source: DVA s 15(2), as substituted by Act 14/2021 s 20, GG 45824, printed folio 54; commencement 14 April 2023 under Proclamation R.117/2023. The consolidated source and provision audit are retained in `source/domestic-violence-act-116-of-1998.md` and `source/act14-2021-sections-19-to-28-amendment-audit.md`.
- Verification: new Lean regressions added; exact-head build and CI result to be recorded after the workflow completes. No claim of proof or CI success is made before that result.


## Section 16 incorporation refinement — 20 December 2026

**Checklist:** B8. **DVA anchor:** s 16, substituted by Act 14 of 2021 s 21, effective 14 April 2023. **Acceptance target:** accurately model the statutory scope of incorporated appeal/review provisions without importing the external enactments.

- Audited the consolidated DVA s 16 text and Act 14 of 2021 s 21 amendment note. The operative text applies the appeal and review provisions contemplated in both the Magistrates' Courts Act 1944 and Superior Courts Act 2013 to any proceedings under the DVA.
- Corrected the prior predicate, which was triggered only once an appeal/review proceeding existed and treated Superior Courts Act applicability as conditional on a proceeding before a superior court.
- The revised predicate is triggered by a DVA proceeding and requires both incorporated appeal/review provision sets to be applicable. It models statutory incorporation only; it does not assert that an appeal has been instituted, determine forum allocation, or formalise either external Act.
- Added positive projection and negative regressions for omission of either incorporated statute, plus a boundary case for proceedings outside the DVA.
- Updated B8, traceability, ontology, decision log and README navigation/status summary. B8 remains partial.
- Source: `source/domestic-violence-act-116-of-1998.md`, s 16; `source/act14-2021-sections-19-to-28-amendment-audit.md`, Act 14 s 21. Commencement: 14 April 2023 under Proclamation R.117/2023.
- Verification: exact-commit CI to follow. No claim of proof or full legal completeness is made.


## Section 11(1)(b) court-power preservation — 20 December 2026

**Checklist:** B8. **DVA anchor:** s 11(1)(b). **Acceptance target:** preserve the express non-derogation clause without treating the closed-attendance rule as exhaustive of the court's other powers or inventing the source/conditions of those powers.

- Added `Section11OtherCourtPower` with separate `hearInCamera` and `excludeAnyPerson` cases, and `Section11OtherCourtPowerPreserved` to express that s 11 does not limit an independently existing power.
- Added positive regressions for both categories and a negative regression rejecting a purported limitation. This models the statutory preservation clause only; it does not create or formalise any external or inherent court power.
- Updated B8, the ontology and source-to-Lean traceability. B8 remains partial.
- Source: `source/domestic-violence-act-116-of-1998.md`, s 11(1)(b), read with s 11(1)(a). The current source record cross-checks retained s 11(1) wording against Act 14/2021 GG 45824 printed pp. 52 and 54; the non-derogation sentence itself is retained text.
- Verification: new Lean regressions added. Exact-head CI result to be recorded after completion; no compilation or CI claim is made before that result.


## Section 11 attendance-limit correction — 20 December 2026

**Checklist:** B8. **DVA anchor:** s 11(1)(a)(f)–(g). **Acceptance target:** apply the maximum of three support persons to the relevant party's own support-person group, without making one party's attendance depend on the other party's count.

- Review found the prior `Section11AttendancePermitted` predicate required both complainant and respondent support-person counts to be at most three for either support-person attendee. That was over-restrictive: the Act states separate limits for support to each party.
- Replaced the unqualified support-person flag with `attendeeSupportFor`, a typed complainant/respondent distinction. `Section11SupportAttendancePermitted` now checks only the relevant party's count.
- Added regressions showing (i) a complainant support person remains permitted when the respondent count is four, (ii) the converse respondent case, (iii) a fourth support person for the relevant party is not permitted, and (iv) an unclassified attendee cannot use the support-person exception.
- Updated B8, ontology, traceability, README and decision log. B8 remains partial.
- Source: `source/domestic-violence-act-116-of-1998.md`, s 11(1)(a)(f)–(g). This is a correction to the statutory actor/class attribution, not a change to the statutory limit.
- Verification: the final Lean source commit `3c67dd7133c60fcc29b2cb238bc71fda49e3cb33` passed the pinned Lean build, proof-hole scan, whitespace check and executable model inventory in [workflow run 50557119121](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/50557119121). Later commits in this increment changed documentation only.


## Section 12 jurisdiction and nationwide enforceability — 20 December 2026

**Checklist:** B8. **DVA anchor:** ss 12(1)–(3). **Acceptance target:** enumerate every statutory jurisdictional connection, preserve the no-minimum-period rule, and represent Republic-wide enforceability.

- Replaced the coarse three-Boolean jurisdiction structure with `Section12JurisdictionConnection`, enumerating complainant and respondent permanent residence, temporary residence, study, business and employment separately, plus the cause-of-action location. `CourtHasSection12Jurisdiction` now requires at least one enumerated connection.
- Added `Section12PartyConnectionNoMinimumPeriodRequired` for s 12(2), and `Section12NationwideEnforceability` for s 12(3).
- Added eleven positive jurisdiction regressions, an empty-connection negative, positive/negative minimum-period cases, and positive/negative nationwide-enforceability cases.
- Scope boundary: a typed connection denotes that the court is within the relevant area; the model does not determine residence, employment, study or cause-of-action facts. No external procedural or enforcement statute was imported.
- Updated B8, ontology and source-to-Lean traceability. B8 remains partial.
- Source: `source/domestic-violence-act-116-of-1998.md`, ss 12(1)–(3); s 12(1)–(2) substituted by Act 14/2021 s 18, effective 14 April 2023.
- The no-minimum-period predicate is scoped specifically to the party-based connectors in s 12(1)(a)–(b), not the separate cause-of-action connector in s 12(1)(c). Verification: the first model-only commit `3746d0aca46a557954638cf31fd7e1a1eca50652` built but its executable model-inventory step failed (run 50557279425). The subsequent verification commit passed all workflow steps in [run 50557285156](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/50557285156); after narrowing the no-minimum-period rule to s 12(1)(a)–(b), the final Lean source commit `b754739df405c2b5453c46f9c304e76b8dfac083` passed whitespace, proof-hole, Lake, build and model-inventory checks in [run 50557358621](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/50557358621).


## A5 — Section 1(2)(a)–(b) third-party remedy and concurrent application (20 December 2026)

**Checklist:** A5. **DVA anchor:** s 1(2)(a)–(b), inserted by Act 14 of 2021 s 2, effective 14 April 2023 under Proclamation R.117/2023. This is a targeted increment against the directly identified enacted provision; it does not close the wider A1/A2 source-reconstruction gates or resolve U-053.

- Added `Section1ThirdPartyHarassmentRemedyFacts` and `Section1ThirdPartyHarassmentRemedyAvailable` to `DomesticViolence/Model.lean`. The preserved PHA remedy is available only where the target is a qualifying third-party actor, the conduct would amount to DVA domestic violence if committed by a respondent, and the conduct constitutes harassment under the PHA.
- Added `Section1ConcurrentApplicationFacts` and `Section1ConcurrentApplicationRouteAvailable` for the s 1(2)(b) route: a paragraph (a) application that is made and qualifies, and a DVA s 4 application made simultaneously by the complainant represented in the facts record.
- Added positive and negative regressions in `DomesticViolence/Verification.lean`: each of the three paragraph (a) conditions is independently necessary; the concurrent route rejects a missing paragraph (a) application, missing s 4 application, and non-simultaneous filing.
- Kept the Protection from Harassment Act as a narrow typed interface. Whether conduct constitutes harassment under that Act is an explicit external proposition; no PHA-wide semantics, procedural rules or remedies are imported.
- Added `source/section-1-third-party-remedy-and-concurrent-application.md`; updated `docs/TRACEABILITY.md`, the ontology, checklist and README. A5 remains **PARTIAL**.
- Code commits: `3cb04e6bcaa4d996ce3641b12d8b9cb52c017399` and `2a591ff142c381bbc7807f9ec15788b15877c94f`. The initial source implementation commit `2a591ff142c381bbc7807f9ec15788b15877c94f` passed every workflow step in [run 50558494733](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/50558494733). A subsequent precision correction renamed the concurrency condition to `paragraphAApplicationMadeAndQualifies` in commits `4a835385103f7bdc2c87b30f63caa2a5e60039aa` and `917fa7a7380f63129da53d4a76692c3600af03bb`; exact final-code CI is [run 50558654423](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/50558654423), pending at the time of this entry. Later documentation commits are not covered by the initial successful run.
- Remaining A5 acceptance: reconcile all 52 definitions to every operative Act use; verify incorporated enactment versions/effective intervals; complete historical definition-version treatment; disposition U-053 and other source issues; complete adversarial cross-section regressions and independent legal review. A1/A2 remain open; A3's last bounded s 6A search remains dated 19 December 2026 and is not proof of non-commencement.


## A5 — defined-term textual-use discovery inventory (20 December 2026)

Added `source/section-1-defined-term-textual-use-inventory.md`, a 52-term candidate-use index. The inventory searches the 3 April 2024 comparison text outside s 1 and reports the DVA provision headings and literal hit counts for each term. It is deliberately a discovery instrument: a hit is not presumed to be a legal use of a defined term. The next semantic pass must classify each hit, identify exact subsection/paragraph locators, map operative uses to Lean consumers, and qualify incorporated meanings by source version and effective interval.

The README's stale active-workstream statement has been corrected: A5 is again the active priority, with A1/A2 source reconstruction and A3 commencement qualification visible as dependencies. The established scope boundary remains in force: no exhaustive transcription exercise, no further B8 work, and no expansion into external statutes.

**Verification boundary:** documentation/source-index change only; no Lean declarations or proofs changed. The 52-term inventory was generated from the current matrix and comparison text. It is not a legal completeness finding and does not close A5. U-053, U-054 and U-010 remain open.


## 20 December 2026 — A2 provision-level commencement map

- **Checklist:** A2 (amendment chronology); cross-cutting source/commencement control for Act 14 of 2021 ss 2–26.
- **Implemented:** added `DVA2021AmendmentCommencement` and `dva2021AmendmentCommencements` in `DomesticViolence/AmendmentChronology.lean`. All 25 amending sections now have explicit commencement metadata. The list is proved to align section-for-section with `dva2021AmendmentMap`.
- **Legal distinctions preserved:** Act 14 s 12 (DVA s 6A) remains without a commencement date and is marked proclamation-outstanding; Act 14 s 26 (DVA s 19A) commenced on publication on 28 January 2022; the other 23 amendment sections commenced on 14 April 2023 under Proclamation R.117/2023.
- **Regressions added:** 25-entry count; exact section-sequence alignment; s 12 no-date/proclamation state; s 26 publication commencement; ordinary 14 April 2023 commencement.
- **Documentation:** `source/primary-act-amendment-chronology.md`, `docs/OUTSTANDING_WORK_CHECKLIST.md` and `docs/TRACEABILITY.md` updated.
- **Code commit:** `e767e27494a8929d305d718bae215f49e78e8e47`.
- **Verification:** exact code commit `e767e27494a8929d305d718bae215f49e78e8e47` passed the complete `build` workflow, including whitespace, proof-hole scan, Lake resolution, Lean build and executable model inventory ([run 50559062543](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/50559062543)). Documentation commits followed; the final documentation/README head is `0404674e73aa8fa2e5532dd360bd62252686b9c4`, for which no exact-head run has yet been observed. A1/A2 remain open for full historical text, retained-paragraph intervals and transitional/savings treatment; A5 remains partial and no B8 work was added.


## 20 December 2026 — Act 14 amendment-map completeness correction

A further audit of the primary amendment sequence found that the earlier machine-readable map stopped at Act 14 of 2021 s 26. It therefore omitted **s 27**, which substitutes DVA s 20 and inserts the four-row Schedule. The same audit found a target-label defect: Act 14 s 21 amends DVA s 16 (appeal and review), not regulations. These were substantive coverage/label errors, not cosmetic documentation issues.

- Extended `dva2021AmendmentMap` to sections 2–27: **26 amending sections and 30 DVA targets**.
- Added the DVA s 20/Schedule target and its 14 April 2023 commencement entry.
- Corrected the s 21 target constructor to `.section16AppealReview` and added explicit assertions for the s 21 and s 27 mappings.
- Extended the commencement map to 26 entries and retained exact alignment with the amendment-target map.
- Updated `source/act14-2021-provision-amendment-map.md`, the primary chronology, checklist, completion specification, traceability and README counts.

**Code commit:** `6b464335975abc674925a14ba2bb9eee6d4f9f95`. **Documentation commits:** `fca0fa3a698db1771d6c509593ec0d50ee514f87`, `99574ad440576bd0cdbed52f12ac0426e1a66689`, `9226edbf5ed0b9c082d35470c4f8937c1afd36fd`, `3bcf19582d8a93824c145f1b68961cd4cb825d8c`, `45f7932eda1b942c5a540256fdca37ebe051d043`, and follow-up consistency corrections.

**Verification:** corrected code commit `6b464335975abc674925a14ba2bb9eee6d4f9f95` passed the complete Lean workflow, including whitespace, proof-hole scan, Lake resolution, build and executable model inventory ([run 50559184840](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/50559184840)). Documentation commits followed; current main head `ddc29f765969a2fe04fceee8cf34ff5c4738cf1e` has a workflow queued (run 50559336220) at the time of this update. A1/A2 remain partial pending complete historical text/version intervals and transitional/savings treatment.


## 20 December 2026 — A2 selected 2021 provision-version intervals

**Checklist:** A2. **DVA anchors:** ss 13(1), 15, 16, 17(1), 18(1)–(2), 18(4)(a), 18A–18B, 19, 19A and 20. **Primary source:** Act 14 of 2021, GG 45824, ss 19–27; Proclamation R.117/2023; Act 15 of 2023 s 19, GG 50430. The work uses the existing provision-level source audits, including `source/sections-13-to-22-historical-text-lineage-audit.md` and `source/act14-2021-sections-19-to-28-amendment-audit.md`; it does not conduct exhaustive transcription exercise.

- Extended `dvaPrimaryAmendmentLinks` from 6 to **17 entries**. Added exact amendment-provision/DVA-target/effective-date records for Act 14/2021 ss 19–27.
- Split the 2021 s 17 version into paragraphs (a)–(c) and the affidavit-only paragraph (d). The latter is given a half-open interval from 14 April 2023 to 3 April 2024, when Act 15/2023 s 19 substituted paragraph (d).
- Preserved the distinct publication commencement for DVA s 19A: 28 January 2022. Other listed 2021 provisions commence on 14 April 2023.
- Added Lean assertions for the new targets, dates, and the s 17(1)(d) supersession boundary; corrected the stale commencement-map comment from 23 to 24 general-commencement provisions.
- Updated the primary chronology, A2 checklist record and source-to-Lean traceability.

**Code commit:** `b1765394a36e96bf76dac12236be3760d267e759`. **Documentation commits:** `f98f25da0ba325332e5f96b66b01e16de623b052`, `b7faf1764a80067506c81831752490e2e85d1e1a`, `bdee626db2c6669b53964899891080d5bc9f08c7`.

**Verification:** CI run [50559714985](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/50559714985) exposed a wrong expected list count (the actual selected-link count is 17, not 18); Lean build succeeded but the executable model inventory correctly failed. The assertion and documentation count were corrected in code commit `b1765394a36e96bf76dac12236be3760d267e759`. Its exact-code CI run [50559759046](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/50559759046) passed the Lean build; the executable model-inventory step was still running at the time of this update. The final documentation head requires its own completed workflow; no full-workflow success is claimed yet. The 17 links are a selected temporal crosswalk, not a complete historical interval model. Full retained-text intervals, remaining transitional/savings analysis and A1/A2 source-gate exit remain open; A5 remains partial. No B8 work was added.

## Amendment chronology inventory regression correction — 20 December 2026

**Checklist:** A2 and F verification. **DVA anchor:** cross-cutting amendment-version map, including the Act 14/2021 provision targets. **Acceptance:** executable inventory count must agree with the actual typed chronology; traceability must report the same count.

- Exact-code CI for `b1765394a36e96bf76dac12236be3760d267e759` (run [50559759046](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/50559759046)) and the subsequent documentation-head run [50559818195](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/50559818195) both built the Lean modules successfully but failed the executable inventory.
- The failure was a stale assertion in `DomesticViolence/Verification.lean`: it still expected six `dvaPrimaryAmendmentLinks` after the chronology had been expanded to 17. The authoritative theorem already asserted 17; the duplicate verification example had not been updated.
- Corrected the executable assertion to 17 in commit `5b08bea1096e89de7cfd619d2823198aae32bb89`. No legal proposition or model semantics were weakened.
- Corrected `docs/TRACEABILITY.md` to report the 17-entry chronology in commit `f7e22db8ce9df400f4fb4928de6416db517b6239`.
- Exact-head CI for the code fix completed successfully in [run 50559988699](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/50559988699): whitespace, proof-hole scan, Lake resolution, Lean build and executable model inventory all passed on `5b08bea1096e89de7cfd619d2823198aae32bb89`.
- Scope remains A1/A2 source reconstruction; the 17 links are selected provision-version records, not a whole-Act paragraph interval model. A5 remains partial and is still the principal downstream implementation target once the source gate permits it. No B8 work was added.

## DVA transitional and savings effects register — 20 December 2026

**Checklist:** A1/A2. **DVA anchors:** s 21; s 1 “court”; s 5(1A); ss 5C and 18(4)–(5); s 17(1)(d). **Acceptance:** identify express transitional/savings text and distinguish DVA rules from external institutional/court transitions and commencement events.

- Added `source/transitional-and-savings-effects-register.md`.
- Recorded the narrow express saving in DVA s 21 for specified applications, proceedings and interdicts under the repealed provisions of the Prevention of Family Violence Act 133 of 1993.
- Classified Act 31/2008 s 9(1) as potentially relevant to proceedings instituted in former 1929 Act courts, but not as a general DVA jurisdiction or saving rule. Sections 9(2)–(5) and the later 15 October 2010 rules transition are kept distinct from the 9 August 2010 commencement of the court transition.
- Recorded Act 1/2011 s 35(6)'s preservation/transfer of ICD matters as an institutional transition connected to the DVA s 18(4)–(5) amendment, without conflating ICD investigations/service complaints with DVA reports or protection-order proceedings.
- Distinguished DVA s 5C's commenced existing-order and pending-application coordination duties from the historical saving in s 21. The text does not resolve its application to cases already pending on 14 April 2023; no retroactivity selector was added.
- Confirmed the Act 14 commencement partition and recorded the bounded absence of a general DVA savings clause in the reviewed commencement provisions. No bespoke saving was identified for the superseded Act 55/2003 s 5(1A) or the Act 15/2023 s 17(1)(d) amendment.
- Updated the A2 checklist and source-to-Lean traceability. No Lean semantics were changed because the remaining temporal questions require legal interpretation rather than an invented default.
- Source checks include the official Act 31/2008 Gazette, Act 1/2011 Gazette ss 35–37 and Schedule 1, GN 888, Act 14/2021 and Proclamation R.117, and Act 15/2023. The audit is bounded and does not claim a comprehensive jurisprudential retroactivity opinion.
- The corrected chronology code run [50559988699](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/50559988699) passed all workflow steps. Documentation-head CI for this new increment is pending and must be checked before claiming full verification.
- A1/A2 remain partial; A5 remains the priority downstream workstream. No B8 or adjacent-statute implementation was added.

## Section 1 defined-term zero-hit classification — 20 December 2026

**Checklist:** A5. **DVA anchor:** s 1(1) read with the umbrella definition of domestic violence, domestic relationship, related person, functionary and s 1(2). **Acceptance:** classify exact-search zero-hit terms rather than treating the absence of a repeated label as absence of legal use; identify model gaps.

- Added `source/section-1-zero-hit-definition-use-disposition.md` and linked it from `source/section-1-defined-term-textual-use-inventory.md`.
- Classified zero-hit labels into (i) constituent forms of “domestic violence” used transitively through the umbrella definition; (ii) terms consumed internally by other s 1 definitions, including close relationship, functionary, related person and third-party actor; and (iii) lexical false negatives caused by “clerk” or inflected disclosure wording.
- Mapped those categories to the existing `ViolenceForm` constructors and the relevant Definitions predicates/types. This is a source-to-model discovery disposition, not proof of full semantic equivalence.
- Identified four substantive A5 gaps in the inspected Definitions module: physical abuse, economic abuse, harassment and spiritual abuse have category/mechanism enumerations but no dedicated qualifying-facts predicate. The inventory now explicitly warns that an enum is not a complete definition model.
- Recorded further checks for functionary route linkage and full composition of every domestic-violence form into the umbrella concept.
- Updated the A5 checklist and traceability. No Lean code or tests changed; no legal proposition was weakened or invented. No B8 or adjacent-statute work was added.
- The source note is based on the current consolidated comparison text and the present Lean declarations; the operative text/version gates and all cross-section uses remain to be reconciled. A5 remains partial.

## Section 1 physical and economic abuse qualification — 20 December 2026

**Checklist:** A5. **DVA anchor:** s 1(1), physical abuse and economic abuse as constituent forms of domestic violence. **Acceptance:** replace category-only representation with typed facts that preserve the statutory alternatives and their qualifiers.

- Added `PhysicalAbuseFacts` / `PhysicalAbuseQualifies` in `DomesticViolence/Definitions.lean`. The model requires complainant-directed conduct; only the three substance-administration alternatives require a qualifying statutory substance class and absence of consent. The substance classes distinguish a Drugs and Drug Trafficking Act drug, a qualifying scheduled substance, and a harmful chemical/other substance.
- Added `EconomicAbuseFacts` / `EconomicAbuseQualifies`. The predicate keeps the five statutory routes distinct: deprivation of resources legally due OR necessary; disposal of household effects OR other property in which the complainant has an interest, without permission; use of the complainant's financial resources without permission; coercion to relinquish asset/income control; and coercion to sign a legal document enabling another person to manage the complainant's finances.
- Corrected the economic-disposal mechanism label to include the other-property-interest limb; the prior constructor name had been narrower than the enacted definition.
- Added positive, negative and boundary examples in `DomesticViolence/Verification.lean` for complainant-directed conduct, substance class and consent, both deprivation bases, household effects and other property, permission, unauthorised financial use, and both coercion routes.
- Updated the A5 zero-hit disposition, source inventory, checklist, traceability and unresolved issue U-057. Two predicate gaps remain: harassment and spiritual abuse. Functionary route linkage and full umbrella composition remain open.
- Code commits: `6e4d895` (initial predicates), `99c131c` (statutory qualifier refinement), `5653e54` (regression suite). Run 50561748532 failed the executable inventory because its Verification examples still used the earlier record shape; this was corrected in the subsequent regression commit. Exact-head CI for `5653e548baf17f6bbc1d713a21f188cea9cf3bc8` passed in [run 50561770279](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/50561770279): whitespace, proof-hole scan, Lake resolution, Lean build and executable model inventory all succeeded. The subsequent documentation-head runs were still in progress at the time of this update.
- A5 remains partial. No B8 or adjacent-statute work was added.

## Section 1 harassment and spiritual abuse qualification — 20 December 2026

**Checklist:** A5. **DVA anchor:** s 1(1), harassment and spiritual abuse as constituent forms of domestic violence. **Acceptance:** replace the remaining category-only representations with fact predicates that preserve every distinct statutory route and its limiting condition.

- Added `HarassmentTarget`, `HarassmentDisclosureEffect`, `HarassmentFacts` and `HarassmentQualifies`. Following/loitering requires unreasonableness and the specified belief of harm/property damage; those routes permit a related-person target. Other mechanisms are complainant-directed. Property interference retains its separate unreasonableness requirement. Disclosure to the complainant accepts only the three statutory effects in s 1(h), while disclosure to another person also accepts the private-information limb in s 1(i).
- Added `SpiritualAbuseFacts` / `SpiritualAbuseQualifies`. The hatred-advocacy route requires both the religious/spiritual-belief nexus and incitement to cause harm; prevention of constitutional freedom/external manifestation and manipulation to justify/rationalise abuse remain independent alternatives.
- Added Verification examples for the positive and negative conditions, including related-person following, repeated-contact target restriction, property interference reasonableness, the distinct disclosure-effect lists, and each spiritual-abuse route.
- Updated the zero-hit source disposition, textual-use inventory and A5 checklist. The four initially identified category-only gaps now all have dedicated predicates. Full 52-term cross-section reconciliation, functionary route linkage and complete composition of each ViolenceForm into the statutory domestic-violence umbrella remain open.
- Code commits: `3fac1b3` and `dab03ae`. Exact-head CI for the regression commit passed all steps in [run 50561932983](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/50561932983): whitespace, proof-hole scan, Lake resolution, Lean build and executable model inventory.
- A5 remains partial. No B8 or adjacent-statute work was added.

## Section 1 violence-form umbrella composition — 20 December 2026

**Checklist:** A5. **DVA anchor:** s 1(1), definition of “domestic violence”. **Acceptance:** each of the sixteen enumerated forms must map to its matching model constructor and carry its own qualification evidence; the paragraph (j) harm/reasonable-belief condition is internal to residual conduct only.

- Added `DomesticViolenceFormEvidence` with sixteen constructors, one for each s 1(1) constituent form. Each constructor carries the corresponding dedicated facts structure.
- Added `DomesticViolenceFormEvidence.form` to map each evidence constructor to its exact `ViolenceForm` constructor, and `DomesticViolenceFormEvidence.qualifies` to delegate to the corresponding definition predicate.
- Added `DomesticViolenceDefinitionFacts` / `DomesticViolenceDefinitionQualifies`. It requires the incident classification's form to match the evidence form and the selected form predicate to qualify; residual paragraph (j) retains its own harm/reasonable-belief condition.
- Added an exhaustive membership theorem showing every typed evidence constructor maps to one of the sixteen entries in `violenceForms`, plus Verification examples for a valid composition, form mismatch, residual paragraph (j) missing harm condition and exhaustive form-list membership.
- The four category-only gaps (physical abuse, economic abuse, harassment and spiritual abuse) now have typed qualification predicates and adversarial regressions. Their exact-head CI passed in [run 50561932983](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/50561932983).
- Composition code commit: `a6b8cf2`; Verification commit: `f3cdd86`. Exact-head CI for the composition and Verification commit passed all steps in [run 50562058487](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/50562058487).
- Remaining A5 work includes complete 52-term cross-section reconciliation, functionary-route linkage, incorporated-definition version intervals, historical definitions and the remaining source discrepancies. A5 remains partial.

## Spiritual-abuse complainant nexus refinement — 20 December 2026

The s 1 definition describes each spiritual-abuse alternative as conduct directed at the complainant. Added an explicit complainant-direction fact to SpiritualAbuseFacts and made it a necessary condition across all three alternatives. Added a negative regression showing that belief manipulation not directed at the complainant does not qualify. Code commits: `c7ec743` and `9b868e0`. The first exact-head attempt failed because the negative advocacy regression omitted the newly required directedAtComplainant field. Added that field in commit `32c6259`; exact-head CI then passed all steps in [run 50562262392](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/50562262392). U-057 is now resolved for the four constituent-form predicates and their umbrella composition.

## Act 14 commencement crosswalk consistency correction — 20 December 2026

The primary chronology's summary table repeated Act 14/2021 s 27 and consequently described ss 15–20 as if the whole range were covered by ss 13–25. Corrected the grouping to ss 13–25 → DVA ss 7–13 and 15–19, with s 26 → s 19A and s 27 → s 20/Schedule retained as separate rows. Added the transitional/savings register cross-reference. This is a documentation consistency correction; the typed 26-entry map and its verified code are unchanged. Commit: `7315c199c9daf94f1bd3dee2a95f386a50016bd7`. Documentation-head CI remains in progress.


### Section 1 functionary → section 2A reporting cross-reference — 20 December 2026

**DVA anchors:** s 1(1), definition of “functionary”; s 2A(1)–(2), Gazette-designated classes and the functionary reporting duty. **Checklist:** A5. **Primary source boundary:** the operative s 1 definition and s 2A text as amended by Act 14 of 2021, effective 14 April 2023; the section 18B designation gates remain separately represented. This increment does not model the contents of any unavailable designation Gazette notice or directive.

The earlier model represented the s 1 functionary routes in `FunctionaryQualification` / `IsFunctionary`, while the section 2A reporting facts separately carried a proposition asserting that the reporter was a functionary. Added `Section2AFunctionaryDefinitionLink` in `DomesticViolence/WholeAct.lean`. Its coherence predicate requires the report's occupational-status proposition to be equivalent to the result of the statutory qualification routes; linked compliance additionally requires the operative section 2A reporting conditions. The wrapper therefore prevents a bare “functionary” assertion from bypassing the statutory qualification routes while preserving the underlying report facts and external designation evidence as distinct inputs.

Verification adds a positive projection from linked compliance, a negative case where the report asserts functionary status but no statutory route is satisfied, and a health-care route regression retaining both National Health Act qualification and section 18B designation. This is a cross-reference bridge, not proof that any real reporter has the relevant qualification or that a designation instrument exists.

**Code commits:** `ff53fd0b01b76aa0a78a643619532b3cf49483bc` (WholeAct bridge); `3ee0f3f9bc72b30c150c191f39e900e3b0edf24a` (Verification). Exact-head CI is required before this increment is described as verified. A5 remains **Partial**: the 52-term matrix is not a complete operative-use reconciliation; incorporated enactment versions/effective intervals, historical definition versions, remaining cross-section uses, A1/A2 source gates and A3 commencement qualification remain outstanding.


**Verification result (20 Dec 2026):** exact code-head workflow run [50562917896](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/50562917896) completed successfully for commit `3ee0f3f9bc72b30c150c191f39e900e3b0edf24a`. Whitespace, proof-hole scan, Lake resolution, Lean build and executable model inventory all passed. The earlier code commit `ff53fd0b01b76aa0a78a643619532b3cf49483bc` also passed run [50562911906](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/50562911906). Documentation commits follow the code head; exact latest documentation-head CI must be checked separately and is not inferred from the code-head result.


## A5 clerk-definition cross-reference increment — 20 December 2026

**Scope and anchors:** A5; DVA s 1(1) “clerk of the court”, ss 4(2), 4(7)(a)–(b), 4A(4), 5(7)–(8), 10(3), 13(1)(a). The incorporated identity is a clerk appointed under s 13 of the Magistrates' Courts Act 1944, including an assistant clerk so appointed. The external appointment predicate remains an input; the external Act is not formalised.

**Implementation:** added four linked structures and compliance predicates in `DomesticViolence/WholeAct.lean`: `Section4ClerkDefinitionLink`, `Section5ClerkDefinitionLink`, `Section10ClerkDefinitionLink`, and `Section13ClerkDefinitionLink`. They require the existing section 1 `IsDvaClerkOfCourt` qualification alongside the relevant duty predicate. The section 4 wrapper covers information, repository capture, immediate submission and optional s 4A processing; section 5 covers post-service capture/notification/complainant service and forwarding; section 10 covers prescribed notice forwarding; section 13 applies the qualification only where the clerk is selected as service actor. Sheriff and peace-officer routes remain unaffected.

**Adversarial verification:** added projection examples for each duty family, a negative case for a person with neither clerk appointment nor assistant-clerk appointment, and a positive assistant-clerk case. The model does not treat a role label as proof of statutory qualification.

**Code commits:** `f7cc43bcf445080443cd583832b6e0bcf4cd528f` (WholeAct); `a78528739263d9ed5adcad5e723242c986674b84` (Verification). CI runs [50563552858](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/50563552858) and [50563559426](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/50563559426) must be checked to completion before claiming verification.

**Documentation:** updated the institutional-definition source audit, zero-hit disposition, traceability, checklist and ontology. A5 remains **Partial**. The work closes only the identified clerk identity-to-actor gap; it does not certify every “clerk” occurrence or complete the 52-term cross-section reconciliation. Historical/versioned external appointment definitions, A1/A2 source gates and A3 commencement qualification remain open.


**CI correction note:** the first two code-head attempts (runs [50563552858](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/50563552858) and [50563559426](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/50563559426)) compiled dependent modules but failed at `WholeAct.lean` because the provision-specific modules defining the linked duty predicates were not imported into that module. Added explicit imports for `Application.lean`, `InterimOrders.lean` and `ProceedingsAndCosts.lean` in commit `7a1b76eecc2b69fb80f39c880a3a3f8d2b88d11f`. The corrected exact-head workflow [50563683601](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/50563683601) completed successfully for commit `7a1b76eecc2b69fb80f39c880a3a3f8d2b88d11f`. Whitespace, proof-hole scan, Lake resolution, Lean build and executable model inventory all passed. The earlier failed runs are retained as evidence, not hidden or treated as passing.


**Clerk-link verification closure (20 Dec 2026):** exact code-head CI run 50563683601 passed on commit `7a1b76eecc2b69fb80f39c880a3a3f8d2b88d11f`, including the executable model inventory. The two earlier failing attempts are attributable to missing imports in `WholeAct.lean`; the imports were added and the corrected exact-head run is green. The later documentation-head CI is tracked separately.


## Section 5B consumption of the defined electronic-disclosure concept — 20 December 2026

DVA s 1 defines disclosure by means of an electronic communications service through distinct sending, storage and link routes. The storage and link routes require the content to be stored on an electronic communications network and capable of being viewed, copied or downloaded; the sending routes do not inherit that accessibility condition. The predicate `IsDvaElectronicDisclosure` in `Definitions.lean` already preserves this distinction.

The s 5B(1) direction gateway concerns an electronic communication used to commit domestic violence and whether the respondent disclosed that communication. Added `Section5BElectronicDisclosureDefinitionLink` and its coherence/linked-permission predicates in `WholeAct.lean`. The linked route requires the section 1 disclosure predicate as well as the existing s 5B application, necessity and provider-capability gateway. It connects the gateway's electronic-communication proposition to the definition's electronic-communication fact without changing the underlying s 5B discretion or treating the provider's information as a judicial finding.

Verification adds a positive projection and negative boundaries for inaccessible stored content and a link to inaccessible stored content. The model deliberately leaves the s 5B necessity and provider-capability assessments as separate statutory inputs.

This is a bounded s 1 → s 5B cross-reference, not an exhaustive audit of every electronic-communication use in the Act, and it does not formalise the Electronic Communications Act itself. A5 remains partial.


**Code verification:** exact verification-head CI passed in run [50563883891](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/50563883891) for commit `ff9be56aa3a68c422e22368ecca80f487f4e636a`; whitespace, proof-hole scan, Lake resolution, Lean build and executable model inventory all passed.


**Electronic-disclosure verification closure (20 Dec 2026):** exact-head CI run 50563883891 passed on verification commit `ff9be56aa3a68c422e22368ecca80f487f4e636a`, covering WholeAct implementation commit `5427cb0d6b0c49a3967721745bbd4b64bd66581d`. The clerk-definition link separately passed exact-head CI in run 50563683601 on commit `7a1b76eecc2b69fb80f39c880a3a3f8d2b88d11f`. The next documentation-head CI must still be checked independently.


## Section 1 provider-definition → section 5B direction linkage — 20 December 2026

**Checklist:** A5. **DVA anchors:** s 1(1), “electronic communications service provider”; s 5B(1)(b), (2)–(8), (11). Added Section5BProviderDefinitionLink and Section5BProviderDefinitionLinkedDirectionPermitted in DomesticViolence/WholeAct.lean. The linked predicate requires the s 1 provider qualification (qualifying service plus ECA Chapter 3 licence or exemption) and the independent s 5B direction gateway. This preserves the distinction between statutory provider status and the court's belief that the provider can furnish the particular information.

Added positive and negative regressions in DomesticViolence/Verification.lean: licensed provider; provider with neither licence nor exemption; and a qualified provider where the court's ability-to-furnish belief is absent. No ECA-wide model or assumption about the s 5B(8) provider list was added.

Source note: source/section-1-electronic-service-provider-section-5b-link.md. Code commits: fd704eb9d774e297aa27dc89eea8e1aaaeb0296c and eeb4f8220ba5df634411d1d673addb78fb5f1fdd. Exact-head CI run [50564565908](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/50564565908) was queued when recorded; verification is pending. A5 remains **Partial**; no broader definition-use reconciliation or external ECA formalisation is claimed.


## Primary-source lineage reconciliation — DVA sections 13–22 (20 December 2026)

**A1/A2 increment; source-only reconciliation, not closure.** The existing audit `source/sections-13-to-22-historical-text-lineage-audit.md` is now treated as the controlling section-level source record and surfaced in this progress ledger. It reconciles the original Act 116 of 1998, GG 19537, printed folios 16–20, against Act 1 of 2011 Schedule 1 item 1, Act 14 of 2021 sections 19–28 and Schedule, and Act 15 of 2023 section 19. The original folios 16, 18 and 20 and the identified Act 14 amendment pages are recorded as visually inspected in that audit.

The reconciliation preserves the staged s 18 history (2011 replacement of s 18(4) and s 18(5)(c)–(d), followed by the narrower 2021 changes to s 18(1)–(2) and s 18(4)(a)); the separate 2022 commencement of s 19A; the 2023 substitution of s 17 and 2024 amendment of s 17(1)(d); and the distinction between original s 20's amendment to the Criminal Procedure Act and current DVA s 20's Schedule mechanism. It records the bounded no-amendment findings for ss 14, 21 and 22, without treating those findings as universal proof.

Two source transcription/editorial defects are recorded as corrected: the missing space in s 18(4)(a), and the inaccurate “amended” description for the 2011 substitution of s 18(5)(c)–(d). The audit expressly does not claim a complete exhaustive transcription exercise. The next A1/A2 acceptance work remains resolution of specifically identified historical-version questions and legal disposition of the transitional/savings issues already recorded in the register.

The section 5B model and documentation commits immediately preceding this audit have exact-head CI success: Lean/model run [50564565908](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/50564565908); source audit [50564581070](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/50564581070); progress [50564604080](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/50564604080); traceability [50564608882](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/50564608882); checklist [50564613598](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/50564613598). These runs verify the corresponding revisions; they do not constitute independent legal review or close A1/A2.


## A1/A2 — Proclamation R.41 publication metadata discrepancy resolved (20 December 2026)

**Issue:** U-054, Act 31 of 2008 commencement-proclamation publication date. **DVA anchor:** s 1 definition of “court”; Act 31 of 2008 Schedule 1 item 1; Proclamation R.41 of 2010. A targeted check of the South African Government's dated notices archive located “Jurisdiction of Regional Courts Amendment Act: Commencement G 33448 RG 9350” under Proclamation P 41 dated **2 August 2010**. This independently corroborates the printed header of the official Gazette facsimile. The conflicting 6 August value persists in the Government Act landing-page citation and later Juta-rendered tables, but the contemporaneous Gazette facsimile and Government index support 2 August. The proclamation itself is dated 1 August and expressly fixes commencement at **9 August 2010**; that operative date was never in doubt.

**Changes:** corrected/qualified the evidence discussion in `source/act31-2008-dva-court-definition-audit.md`; closed U-054 in `docs/UNRESOLVED_ISSUES.md`; added the provenance disposition to `source/primary-act-amendment-chronology.md` and `docs/TRACEABILITY.md`. No Lean code or legal semantics changed.

**Evidence:** South African Government notices archive entry dated 2 August 2010 and official Gazette facsimile, GG 33448, folio 3. The 6 August metadata is retained transparently rather than erased. This resolves the publication-date issue on the best available official evidence; it does not close A1/A2 or the separate pending s 6A commencement issue U-055.

## Section 5B(10)(b) Gazette transcription correction — 20 December 2026

A1/A2 source review found a line-wrap/OCR defect in the secondary comparison transcription: “taken int consideration” is corrected to “taken into consideration”. The enacted wording is verified against Act 14 of 2021, GG 45824, printed p. 36 (PDF p. 18), s 10 inserting DVA s 5B(10)(b). The correction is recorded in `source/section-5b-transcription-correction.md`; the working transcription is corrected. No legal meaning, Lean predicate or ontology term changed, so no model change was warranted. This closes one pinpoint transcription defect only; A1/A2 remain open and the comparison Markdown is not an authoritative consolidation.

## Sections 10–14 retained-text collation — 20 December 2026

A1/A2 increment: compared DVA s 10(3), s 11(1), s 12(3), s 13(2) and s 14 in the working transcription against the original Act 116 of 1998 Gazette facsimile, printed folios 16–18, and checked the precise scope of Act 14/2021 ss 16–19. No textual discrepancy was identified in these five retained blocks. The audit records why each block survives the later amendment operation: ss 10(1)–(2), s 11(2), ss 12(1)–(2), and s 13(1) were the amended units; s 14 was not amended in the checked five-Act corpus. See `source/sections-10-to-14-retained-text-collation.md`.

No Lean or ontology change was made: textual retention does not establish semantic model coverage. This is a bounded collation, not a exhaustive transcription exercise of ss 10–14 or the Act. A1/A2 remain open.

## Section 6A commencement evidence refresh — 20 December 2026

**A1/A2/A3 / U-055:** refreshed the commencement evidence against Proclamation R.117/2023, the Minister's 3 December 2025 National Assembly reply and the Department of Justice 2025/2026 Annual Report (progress as at June 2026). The annual report records IER Phase 2 development as finalised, while stating that the administrator still had to be hired. This is material implementation progress, but not a commencement proclamation. No later Gazette proclamation expressly commencing DVA s 6A was located in this targeted review. s 6A therefore remains enacted but not verified as commenced; no effective date or Lean temporal transition was added. The source audit distinguishes legal commencement from development, appointment and operational readiness: `source/section-6a-commencement-status-update-2026-12-20.md`. U-055 remains open.


## Section 14 verification-record reconciliation — 20 December 2026

**Checklist:** A1/A2 source-to-model alignment; F traceability/documentation. **DVA anchor:** s 14, legal-representation entitlement for any party to DVA proceedings.

A cross-document consistency check found that the section 14 source audit and a traceability narrative still described the non-party negative regression as outstanding. That was stale: DomesticViolence/Verification.lean already contains (i) a positive projection from the entitlement to partyToProceedings and (ii) a negative example showing that a person with partyToProceedings := False does not satisfy Section14RepresentationEntitlement. The controlling checklist's B8 entry and its detailed traceability table already recorded both cases.

**Correction:** updated source/section-14-version-continuity-audit.md and the section 14 narrative in docs/TRACEABILITY.md to reflect the existing positive/negative coverage. No duplicate Lean test or code change was warranted. The separate source-lineage limitation remains: the 15 December 1999–present interval is bounded by the five identified amending Acts and does not close A1/A2's complete source-corpus gate. Independent legal review remains outstanding.

**Verification:** current main baseline 3b579583c130fb582643bfe2fed487ab4ce48bc8 has successful Lean workflow run [50569439709](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/50569439709). That run predates these documentation-only corrections; a workflow for the final documentation head must be checked separately.


## Sections 21–22 retained-text collation — 20 December 2026

**Checklist:** A1/A2. **DVA anchors:** ss 21–22. Checked original Act 116/1998, GG 19537, printed folio 20 (PDF page 11), against the working statutory transcription and the five identified amending Acts. Section 21(1)–(2) matches the Gazette; the savings/deeming effect is confined to applications, proceedings and interdicts under the specified repealed provisions of the Prevention of Family Violence Act 133 of 1993. Section 22's operative sentence was correct, but its transcription heading omitted “and commencement”; corrected it to “Short title and commencement”. No amendment to ss 21–22 was identified in the checked five-Act corpus; this is not proof beyond that corpus. Detailed record: `source/sections-21-to-22-retained-text-collation.md`; linked from `source/sections-13-to-22-historical-text-lineage-audit.md` and `docs/TRACEABILITY.md`. No Lean/ontology change was warranted and no CI result is claimed for this increment. A1/A2 remain open.


## A1/A2 — consolidated primary-source instrument manifest (20 December 2026)

Created `source/primary-source-instrument-manifest.md` as the central inventory for the original Act 116/1998, the five identified amending Acts (55/2003, 31/2008, 1/2011, 14/2021 and 15/2023), and the commencement proclamations that establish their DVA effective dates. The register records Gazette identifiers, provision-level DVA targets, official instrument links, the special publication commencement of DVA s 19A, the s 6A exception under Proclamation R.117/2023, and the boundary between principal-Act amendments and later delegated-instrument amendments (including GN R.7372/2026). It also records the manifest's role as a source inventory and navigation aid, alongside the existing section-level audits. Remaining A1/A2 work is confined to identified historical-version, commencement and legal-disposition questions. No Lean code changed and no CI result is claimed.


## Section 20 Schedule interface regression coverage — 20 December 2026

**Checklist:** B9; DVA s 20 and the four-row Schedule inserted by Act 14 of 2021 s 27. **Acceptance:** preserve each Schedule effect and its DVA-facing boundary without formalising the surrounding external enactments.

Added eight focused regressions to `DomesticViolence/Verification.lean`:
- CPA s 40(1)(q): projection of the peace-officer reasonable-suspicion assessment, DVA s 1 domestic-violence classification and offence-under-any-law condition; negative boundary where the offence condition is absent.
- FCA Schedule 2 item 7(e): order-against-person condition for the two enumerated order bases.
- PHA s 1(2): concurrent DVA/PHA application route.
- PHA s 10(5)(a): both non-possession and non-application routes where another remedy exists, preserving the prohibition on refusal solely for that reason.
- Superior Courts Act s 47(1): DVA-application exception to the civil process restriction and the separate consent condition for a subpoena served on a judge.

The existing typed predicates in `DomesticViolence/Schedule.lean` were retained; no new external-law assumptions or changes to the operative predicates were introduced. This is verification coverage, not completion of B9: external statutory version interfaces, the full offence analysis and the remaining section 20/Schedule source-to-model audit remain open. Code commit: `e461ee0926544dae89620e6df81ceec7e17d4ff9`. Exact-head CI status was pending when this entry was written; no passing result is claimed.


## Section 17(1)(b)–(c) publication-offence decomposition — 20 December 2026

**Source anchor:** DVA ss 11(2)(a)–(b), 17(1)(b)–(c); Act 14 of 2021 s 22, effective 14 April 2023. The source note `source/section-17-publication-offence-elements.md` records the incorporated elements and the amendment boundary.

**Model change:** `DomesticViolence/Offences.lean` now represents identity-revealing information and publication as distinct conditions for paragraph (b), and court-direction issuance and failure to comply as distinct conditions for paragraph (c). Paragraph (d)'s separate affidavit/declaration, materiality and wilfulness structure remains unchanged.

**Verification:** added six focused examples: positive paragraph (b), negative non-publication and non-identifying cases; positive paragraph (c), negative no-direction and compliance cases. The positive paragraph (b) case deliberately has no wilfulness fact, reflecting the absence of an express wilfulness qualifier in that paragraph; this does not determine whether general common-law fault applies. Paragraph (a)'s s 7 contravention integration and the common-law mens rea/defences analysis remain open. Code commits: `b67d0fb3c3fe9588809c0cdf8b333765a10ffff3`, `9b2f4d6b8239d3cb1c7e50d4ea63dca4f7d3d64b`.

**CI correction carried forward:** the earlier Schedule regression batch's executable inventory failed because `Verification.lean` did not import `DomesticViolence.Schedule`; the Lean build itself had completed, but the examples could not resolve the Schedule declarations. Added the missing import in `38f67a8262ecf8418afa7418061e74acc996e4e0`. Exact-head workflow [50572352485](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/50572352485) was queued when recorded. No green CI claim is made.


**Schedule regression namespace correction (20 December 2026):** the first correction added the Schedule import but did not fix the remaining namespace-scope defect: the new regression block followed the original `end DomesticViolenceAct`, so declarations were not resolved in the intended namespace. Moved the Schedule regression block into an explicit `DomesticViolenceAct` namespace in commit `37885fc58cdc908b638d1a2dafadadc491cda263`. Exact-head CI run [50572488149](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/50572488149) completed the pinned Lean build successfully; executable model inventory remained in progress when this note was committed. The earlier failed runs are retained as failed evidence, not relabelled.


## Verification correction — Schedule interface proof terms (20 December 2026)

The executable inventory exposed three proof errors in the previously added section 20 Schedule regressions. The CPA negative case attempted to apply a conjunction component as though it were a function; the PHA s 10(5)(a) cases supplied the disjunction and alternative-remedy evidence as separate arguments even though the predicate takes their conjunction as one premise. Corrected the proofs to apply the CPA negation to the actual offence proposition and to construct the complete PHA premise explicitly. The failure was in Verification proof construction, not the statutory predicates or the section 17 model. The pinned Lean aggregate build had succeeded, but executable inventory failed while compiling Verification. Code correction: `0d0d776fb7f313c0209082942af8df413f59a0f1`. Exact-head CI run has not yet been returned; do not treat the correction as verified until the full workflow, including executable inventory, passes.



## A1/A2 — DVA s 18(5)(d) Gazette substitution correction (20 December 2026)

**Provision:** DVA s 18(5)(d). **Primary source:** Act 1 of 2011, Schedule 1, DVA entry, item 1(b), GG 34298 printed folios 36 and 38. **Acceptance:** reconcile the complete substituted paragraph, not merely the changed institutional name.

The primary Gazette states that paragraphs (c) and (d) of s 18(5) are substituted. The replacement paragraph (d) contains the National Commissioner's six-monthly reporting lead-in and only subparagraph (iii), concerning steps taken as a result of Secretariat recommendations. The original subparagraphs (i) and (ii), concerning complaints received and disciplinary proceedings/decisions, are not reproduced in the replacement. The working consolidated text had incorrectly carried those two original subparagraphs forward. Removed them from `source/domestic-violence-act-116-of-1998.md`.

Corrected `source/act55-2003-and-act1-2011-dva-amendment-audit.md` and `source/sections-13-to-22-historical-text-lineage-audit.md` so the amendment history now accurately records whole-paragraph substitution. Detailed page-image evidence and the legal boundary are in `source/section-18-5d-gazette-substitution-correction.md`. This is a primary-source transcription/lineage correction, not an expansion into the IPID Act or Secretariat Act. The effect on historical reporting already performed or due is not decided.

**Verification boundary:** no Lean code changed. Exact-head full-graph CI for code commit `0d0d776fb7f313c0209082942af8df413f59a0f1` passed in [run 50573029764](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/50573029764), including pinned toolchain, whitespace, proof-hole scan, aggregate build and executable model inventory. This verifies the existing code state; it does not test the legal text correction. A1/A2 remain open.


## A1/A2 — Act 14 of 2021 s 2 official-copy and corrigendum check (20 December 2026)

A targeted official-source check compared the Justice Department- and Office of the Chief Justice-hosted copies of Act 14 of 2021 and the South African Government Act entry, looking for a corrigendum or later amending instrument that corrects the known s 1 differences between the enacted Gazette and the Justice consolidation. No such corrigendum or later amendment was located in this bounded search. The working transcription continues to follow the signed English Gazette text, including the express retention of “stalking” within harassment and the other identified wording differences. The source record is `source/act14-section-1-official-copy-corrigendum-check.md`; `source/section-1-statutory-text-collation.md` now records the search result and its limits.

**Disposition:** the targeted erratum-search task is complete. This does not complete the s 1 word-for-word redline, the full Act retained-text redline, or the whole-Act historical interval model. A1/A2 remain open. No Lean code changed and no CI result is claimed.


## A1/A2 gate audit — acceptance criterion restored (20 December 2026)

The controlling checklist was internally inconsistent: it required every operative provision and paragraph to be reconciled, while a later manifest-progress paragraph said that no exhaustive transcription exercise was planned. That shortcut is incompatible with the stated A1 acceptance criterion. The checklist has been corrected in commit `1d57901f1ae9f098faa26d045718b10c1f7866b3`: the work must exhaustively cover every operative section, subsection, paragraph, proviso, definition and Schedule item, including retained text and effective-version intervals. Existing section audits are evidence to reuse, not grounds to waive uncovered text.

**Gate status remains OPEN.** The source inventory and the 26-section Act 14 amendment map are not the same as a completed paragraph-level redline. Remaining A1 work includes the full retained-text/page reconciliation across the original Act and each amending instrument, with every discrepancy dispositioned. Remaining A2 work includes a complete affected-paragraph interval map and item-by-item transition/savings dispositions. The explicit unresolved legal questions in `source/transitional-and-savings-effects-register.md`—including Act 31/2008 s 9(1) case-specific reach, DVA s 5C application to proceedings already pending on 14 April 2023, and Act 15/2023 s 19 temporal effect—must remain recorded as legal-review blockers/parameters; they are not answered by inventing a temporal selector. Independent legal review remains outstanding.

The latest commits in this increment are documentation-only. The exact-head push workflow query for `1d57901f1ae9f098faa26d045718b10c1f7866b3` returned no workflow runs. No CI pass is claimed and no Lean code changed.


## A2 — complete source provision-version interval index (20 December 2026)

Created `source/dva-provision-version-interval-register.md`. Unlike the former selected 17-record crosswalk, this register enumerates the original, retained, substituted and inserted DVA provision units across ss 1–22 and the Schedule. It gives half-open effective intervals, identifies the amending provision and commencement source, and records the express transition/savings dispositions. It separately handles the Act 14/2021 publication commencement of s 19A, general commencement on 14 April 2023, the express s 6A exception, and the Act 15/2023 s 17(1)(d) substitution on 3 April 2024. The register records case-specific legal questions as reserved conditions rather than fabricating a universal rule.

The selected 17-record Lean crosswalk remains an executable subset; the new source register is the documentary inventory for A2. The chronology now links to it, and the controlling checklist marks A2 complete within the bounded corpus of five identified amending Acts. This is a source chronology/index completion, not a universal search guarantee or independent legal opinion.

**A1 remains OPEN.** The existing Gazette checks are targeted tranches. The full retained-text redline, every amendment markup and all Gazette page-image checks across the original Act and five amending instruments have not been completed. A1 must not be marked complete until that evidence exists. No Lean code or tests changed in this increment. No CI result is claimed.


## A1 — Act 14/2021 s 2 complete page-image coverage (20 December 2026)

Inspected the entire Gazette page sequence for Act 14 s 2: printed pp. 4–18 (PDF indices 1–8), with printed p. 2 also checked for the explanatory amendment-markup legend, assent/publication details and inserted arrangement of sections. Compared the images with the current DVA s 1 transcription and the recorded discrepancies. The images confirm the full replacement s 1 structure, including all 52 current defined-term identities and s 1(2)(a)–(c). In particular, “stalking” is deleted as a standalone definition but remains expressly in harassment; the enacted singular “electronic communication”, “education psychological services” and “a directive” wordings are preserved. No further s 1 transcription defect was identified. See `source/section-1-statutory-text-collation.md`.

This completes the page-image inspection task for Act 14 s 2. It does not yet establish a complete word-for-word historical redline of s 1 against the original 1998 and intermediate 2008 versions, or the Act-wide retained-text redline. A1 remains open. No Lean code or tests changed; no CI result is claimed.


## A1 — retained-text collation for sections 2, 7 and 8 (20 December 2026)

Created source/sections-2-8-retained-text-collation.md. It checks s 2(a)–(b), s 7(3), (4), (6)(a)–(b), and s 8(2)–(3) against the original Gazette at printed folios 6, 12 and 14, then confirms the partial-substitution boundaries in Act 14/2021 ss 3, 13 and 14. No discrepancy was identified in the listed retained units. The note explicitly distinguishes retained text from the amended neighbouring subsections and does not claim that the remaining retained units have been checked. A1 remains open for the rest of the retained text and the full word-for-word redline. No Lean code or tests changed; no CI result is claimed.


## A1/A2 — retained-text collation for DVA section 18 (20 December 2026)

Created source/section-18-retained-text-collation.md. It compares s 18(3), s 18(5)(a) and (b) with the original Gazette and checks the exact amendment boundaries in Act 1/2011 Schedule 1 items 1(a)–(b) and Act 14/2021 s 23. No discrepancy was identified in these retained units. This keeps the original National Commissioner instruction duty and the two original six-monthly parliamentary-submission duties distinct from the 2011 Secretariat substitutions and the 2023 s 18(1)–(2)/(4)(a) amendments. The note does not re-audit the already corrected s 18(5)(d) text. A1 remains open for all other retained text and the complete redline. No Lean code or tests changed; no CI result is claimed.


## A1 — Long title and preamble collation (20 December 2026)

Inspected the Parliament-hosted facsimile of Government Gazette 19537, printed folio 2 (PDF page index 1). Compared the enacted long title, all three preamble recitals and enacting formula with `source/domestic-violence-act-116-of-1998.md`. No transcription discrepancy was identified. The Gazette's assent notation and explanatory markup legend were recorded as metadata, distinct from the operative text. The tranche is documented in `source/long-title-and-preamble-retained-text-collation.md`. This is a bounded A1 increment only; the Act-wide word-for-word redline and full page-image verification remain outstanding.


## A1/A2 — DVA s 18(4)(b) exact-version collation (20 December 2026)

Checked the Act 1 of 2011 Schedule 1 item 1(a) replacement of DVA s 18(4) and the later limited Act 14 of 2021 s 23(b) substitution of paragraph (a) only. Confirmed that current s 18(4)(b) remains the 2011 replacement, effective 1 April 2012, while current s 18(4)(a) is the 2021 replacement, effective 14 April 2023. Corrected the working text's annotations from whole-subsection attribution to exact paragraph attribution. The surviving paragraph (b) wording matches the enacted replacement in the checked text. Evidence: `source/section-18-4b-version-collation.md`. This is a targeted source/version correction, not Act-wide A1 closure.


## A1 master collation control and A2 status reconciliation (20 December 2026)

Created `source/a1-master-collation-ledger.md` as the single control index for the original Act's 22 sections, the five identified amending instruments, the retained-text collations already completed, and the exact evidence still required for A1. The ledger prevents a section-level narrative or selected collation sample from being mistaken for a complete word-for-word redline. It identifies the historical s 1 sequence, all relevant amending-instrument page images, remaining amendment markups and retained fragments, and independent legal review as explicit closure work.

A2 status is reconciled across the source chronology and transition register: the documentary provision-version index is complete within the bounded five-amending-Act corpus. The four case-specific transition questions remain reserved for qualified legal analysis; they are not missing source dates or unindexed amendment operations. The register makes this distinction explicit. A1 remains open, so the combined A1/A2 gate remains open. No Lean code changed in this documentation increment.


## A1/A2 — exact historical s 1 “court” text collation (20 December 2026)

Created `source/section-1-court-definition-exact-lineage.md`. It compares the original 1998 definition, the exact Act 31/2008 Schedule 1 substitution (including deletion of the family-court alternative), and the Act 14/2021 whole-section replacement (including the citation-only deletion). It assigns the three operative intervals: 15 December 1999–9 August 2010; 9 August 2010–14 April 2023; and 14 April 2023–current. The current wording is consistent with the enacted 2021 replacement; no regional-division route is silently imported. Linked the collation from the A1 master ledger and A2 interval register. This closes only the historical text tranche for the defined term “court”; the remaining s 1 definitions and Act-wide redline remain open.


## A1 — Act 31/2008 s 1 amendment page-image verification (20 December 2026)

Inspected the DVA row in Schedule 1 item 1 of Act 31 of 2008, GG 31579 printed p. 5 (PDF index 4). The page image confirms the exact replacement of the DVA s 1 “court” definition and that the row makes no other DVA s 1 definition change. Checked Proclamation R.41 of 2010, which fixes commencement at 9 August 2010. The source collation and three-version “court” lineage now record this evidence.

This closes the page-image check for the 2008 DVA-targeting Schedule row. It does not close the full word-for-word historical redline of the 24 original s 1 definitions or the remaining amendment-page image audit across the other instruments. A1 remains open; A2 remains complete within the bounded five-Act corpus. No Lean code or tests changed.


## Historical section 1 identity tranche — 20 December 2026

Created `source/section-1-historical-definition-identity-ledger.md`. The record maps all 24 original defined terms by original ordinal identity and Gazette folio, identifies the sole Act 31/2008 DVA s 1 operation (the “court” substitution), and records the Act 14/2021 whole-section replacement disposition for each identity. It confirms the three deleted original terms and distinguishes the newly inserted “weapon” definition. Original Gazette printed pp. 2, 4 and 6, the Act 31 Schedule 1 item 1 page, and the full Act 14 s 2 page-image span are recorded as visually inspected in the source notes.

This closes the historical identity/operation mapping subtask. It does not claim a character-level redline of all materially revised definitions, Act-wide retained-text closure, A5 semantic validation or independent legal review. No Lean source or test was changed.


## Section 1 unchanged-definition collation — 20 December 2026

Extended the historical section 1 ledger with full-definition comparisons for seven original terms: clerk of the court, complainant, member of the South African Police Service, peace officer, prescribed, protection order and sheriff. The original Gazette wording and Act 14/2021 s 2 wording were compared against the inspected printed page images. No textual change was found in these seven definitions. The “this Act” definition is intentionally excluded because its punctuation is affected by express 2021 amendment markup.

This is a bounded retained-text tranche. It does not close the character-level redline for the materially revised original definitions or A1's Act-wide retained-text criterion. No Lean code or tests changed.


## A1 section 5 / ss 5A–5C Gazette collation — 20 December 2026

Compared Act 14/2021 printed pp. 30, 32, 34, 36 and 38 page images with the current transcription of the s 5 continuation and inserted ss 5A–5C. The text and nested paragraph structure were checked; no new discrepancy was found. Page 36 confirms the correction of “taken int consideration” to “taken into consideration”. Evidence and scope limits: `source/section-5a-5c-gazette-page-image-collation.md`. No Lean code or tests changed.


## A1 exact s 1 damage-to-property and economic-abuse collation — 20 December 2026

Created `source/section-1-damage-to-property-economic-abuse-exact-collation.md`. The original and Act 14/2021 replacement text for both definitions was compared, including the bracketed removal of “unreasonable”, the expanded property nexus and the added economic-abuse limbs. The current working text matches the enacted replacement; no correction was required. The explicit original-definition comparison count is now fourteen of 24. Ten remain at this definition-level redline stage.

## A1 section 3 exact Gazette collation — 20 December 2026

Created `source/section-3-exact-gazette-collation.md`. The original s 3 and the complete Act 14/2021 s 5 replacement were compared, including the exact omission markup, subsection (1), the mandatory arrest subsection (2), and the non-SAPS peace-officer duties in subsection (3). The current working transcription matches. The Gazette's grammatically unusual wording in subsection (2) is deliberately preserved. No correction was required; no Lean code or tests changed.

## A1 section 2 exact Gazette collation — 20 December 2026

Created `source/section-2-exact-gazette-collation.md`. The complete original section 2, the retained paragraphs (a) and (b), and the Act 14/2021 s 3 replacement of paragraph (c) were reconciled against the Gazette. The current text matches the enacted wording, including the “his or her” to “their” substitution. No correction was required. Section 2's textual collation is closed; no Lean code or tests changed.

## A1 s 1 concluding text collation — 20 December 2026

Created `source/section-1-this-act-and-subsection-2-exact-collation.md`. The original “this Act” definition is compared with the Act 14/2021 punctuation operation, and all three new s 1(2) paragraphs are transcribed and checked against the enacted Gazette text. The current working transcription matches; no correction was required. This closes only the identified s 1 text units.

## A1 exact s 1 definition tranche — residence, respondent and sexual abuse — 20 December 2026

Created `source/section-1-residence-respondent-sexual-abuse-exact-collation.md`. It records the original 1998 and substituted 2021 wording for three definitions, identifies retained and added text, checks paragraph structure and confirms that the current working transcription matches the Gazette replacement. No correction was required. These three units join the seven unchanged definitions and the three-version “court” collation, bringing the explicit definition-level comparison count to fourteen of the 24 original identities.

This does not complete the remaining 12 original identities, the wider ss 1–22 retained/amended text redline, or independent legal review. No Lean code or tests changed.

## A1 exact s 1 “court” historical redline — 20 December 2026

Created `source/section-1-court-definition-exact-gazette-collation.md`. It records the full original 1998 definition, the Act 31/2008 substitution and family-court omission, and the Act 14/2021 omission of the parenthetical statutory citation. The exact amendment markup, Gazette locators, commencement intervals and current working transcription were reconciled. No current transcription change was required; the discrepancy disposition for this defined term is closed.

The exact s 1 definition-level collation now covers fourteen of the 24 original identities: seven unchanged definitions, “court”, “residence”, “respondent”, “sexual abuse”, “this Act”, “damage to property” and “economic abuse”. Ten original identities remain for full definition-level collation, in addition to the Act-wide retained/amended text redline and independent legal review. No Lean source or tests changed.

## A1 page-image coverage reconciliation — 20 December 2026

Reconciled the A1 control records after the direct Act 14/2021 page-image pass. The complete printed pp. 28–54 sequence for the ss 9–18 tranche is now recorded as visually inspected, including pp. 30, 32, 34, 36 and 38. Updated `source/a1-gazette-page-image-coverage-register.md` and corrected the stale page-image statement in `source/a1-master-collation-ledger.md`. The page-image coverage subtask is closed for the identified five-amending-Act corpus.

A1 itself remains **OPEN**. Outstanding acceptance work is the exhaustive word-for-word redline of every amendment operation and retained operative fragment (including historical s 1 versions and the pre-2021 amendment clauses), complete discrepancy disposition, and independent South African legal review. The independent review cannot be self-certified by the source transcriber. The A1 checklist item remains unchecked. No Lean code or tests changed. The exact-head CI run for commit `ecbc56365e3a180c81d0a6fc21ac264d60e98b52` was queued at the time of this update; no result is claimed.


## A1 exact section 4 Gazette collation — 20 December 2026

Created `source/section-4-exact-gazette-collation.md`. Collated the complete original s 4, the complete Act 14/2021 s 7 replacement including its omission/insertion markup, and the current operative wording. Inspected the original Gazette page image (GG 19537 printed p. 8) and both amendment page images (GG 45824 printed pp. 22–24). The current transcription matches within s 4; no correction was required.

The collation records the new ex parte/electronic filing route, revised applicant and consent rules, child terminology, revised out-of-hours harm test, repository capture and clerk submission duties, while identifying subsection (6) as retained. This closes s 4's text tranche only. Section 4A and the Act-wide A1 retained/amended text reconciliation remain outstanding. No Lean code or tests changed.


## A1 exact section 4A insertion collation — 20 December 2026

Created `source/section-4a-exact-gazette-collation.md`. Collated the complete twelve-subsection section 4A inserted by Act 14/2021 s 8 against the official Gazette text and printed page images 24 and 26. Checked the page-break continuation in subsection (6), the full paragraph structure and the current working transcription. No textual discrepancy was identified.

The collation records the joint-residence applicant condition and separate timing routes, filing/evidence process, conjunctive reasonable-grounds threshold, discretionary notice issuance, station-commander and SAPS tasks, entry/force limits, confidential Annexure, service and repository capture, end-of-period report and national-instructions duty. Section 4A was newly inserted; there is no pre-existing 1998 section 4A version. This closes only the s 4A text tranche. No Lean code or tests changed.


## A1 source-collation increment — section 6 (20 December 2026)

Created `source/section-6-exact-gazette-collation.md` and linked it from the Act 14 ss 9–18 audit, A1 master ledger, page-image coverage register and provision-version interval register. Act 14/2021 s 11 substitutes the whole of DVA s 6. The complete replacement wording and amendment operations were compared with the current working transcription; official Gazette page images for printed pp. 40 and 42 were visually inspected. The repeated inner paragraph labels in s 6(3)(b) are present in the enacted text and have not been normalised. No transcription discrepancy was identified. No Lean code, ontology or tests changed. This closes s 6 for bounded source-text collation only; A1 remains open, and no independent legal review is claimed. No exact-head CI result is claimed for this documentation-only change.



## A1 source-collation increment — DVA section 7 (20 December 2026)

Created `source/section-7-exact-gazette-collation.md` and linked it from the Act 14 ss 9–18 amendment audit, A1 master collation ledger, Gazette page-image register, provision-version interval register, and outstanding-work checklist. Act 14/2021 s 13 makes four operations on DVA s 7: it substitutes subsections (1) and (2), inserts new subsection (4A), substitutes subsection (5), and substitutes subsection (7). Official Gazette page images for printed pp. 44, 46 and 48 were inspected. The amended units were compared with the current consolidated transcription; no correction was required. The document preserves the unamended subsections (3), (4) and (6) as explicit retained boundaries rather than claiming they were independently redlined. No Lean code, ontology or tests changed. This closes only the bounded s 7 amendment tranche; A1 remains open and no independent legal review is claimed. No exact-head CI result is claimed for this documentation-only change.



## A1 source-collation increment — DVA section 8 (20 December 2026)

Created `source/section-8-exact-gazette-collation.md` and linked it from the Act 14 ss 9–18 amendment audit, A1 master ledger, Gazette page-image register, provision-version interval register and outstanding-work checklist. Act 14/2021 s 14 substitutes DVA s 8(1), subsections (4)–(5), and subsection (6). The official Gazette text was compared with the working transcription, with the existing page-image coverage record for printed pp. 48–50 used as the visual-coverage reference. Two discrepancies were found and corrected in the consolidated text: the missing full stop at s 8(5)(d), and the extraneous word “criminal” in s 8(6), where the enacted text says “lay a charge”. Subsections (2)–(3) are retained boundaries. No Lean code, ontology or tests changed. This closes only the bounded s 8 amendment tranche; A1 remains open and no independent legal review is claimed. No exact-head CI result is claimed for this documentation/source-text change.

## A1 source-collation increment — DVA section 9 (20 December 2026)

Created `source/section-9-exact-gazette-collation.md` for the whole-section substitution made by Act 14/2021 s 15. Checked the complete operative replacement against the official Gazette text layer at printed pp. 50 and 52 and the current consolidated transcription. No discrepancy was identified and no correction was required. The collation records the two distinct weapon-category custody routes, the Minister-set forfeiture threshold and other forfeiture grounds, the clerk/station-commander/National Commissioner duties after a final order, and the Firearms Control Act s 102 dependency boundary. A later verification exposed a text-layer anomaly in s 9(2): the official PDF text layer reads “must be be kept”, while the consolidated transcription has one “be”. The screenshot endpoint was inaccessible, so the printed-image status remains unresolved; no fresh page-image inspection is claimed. Updated the Act 14 amendment audit, A1 master ledger, page-image coverage register, version interval register and outstanding-work checklist. No Lean code, ontology or tests changed. This closes only the bounded s 9 source-text tranche; A1 remains open and independent South African legal review is still required. The exact-head push-workflow lookup for the final documentation commit returned no workflow runs; no CI pass is claimed.

## A1 source-collation increment — DVA section 10 (20 December 2026)

Created `source/section-10-exact-gazette-collation.md` for Act 14/2021 s 16. Collated the complete replacement wording for DVA s 10(1) and (2) against the official Gazette text layer at printed p. 52 and the current transcription. No discrepancy requiring correction was identified. Explicitly recorded s 10(3) as retained and outside the substitution. Updated the Act 14 amendment audit, A1 master ledger, page-image coverage register, version interval register and outstanding-work checklist. The PDF screenshot endpoint was inaccessible, so no fresh image inspection is claimed. No Lean code, ontology or tests changed. This closes only the bounded s 10 substituted-text tranche; A1 remains open and independent South African legal review remains required.

## A1 source-collation increment — DVA section 11(2) (20 December 2026)

Created `source/section-11-exact-gazette-collation.md` for Act 14/2021 s 17. Collated the complete replacement wording of DVA s 11(2)(a)–(b) against the official Gazette text and current transcription. Confirmed the omission of “further”, both “shall” to “may” operations, the prohibition on publication capable of identifying a party, the court's interests-of-justice direction and the bona fide law-report proviso. Section 11(1) remains retained. No transcription correction was required. Printed p. 52 was already recorded as visually inspected in the page-image register; no fresh image inspection is claimed. The offence provision in DVA s 17 remains a separate cross-reference and version task. No Lean code, ontology or tests changed. A1 remains open and independent South African legal review remains required.

## A1 source-collation increment — DVA section 12(1)–(2) (20 December 2026)

Created `source/section-12-exact-gazette-collation.md` for Act 14/2021 s 18. Collated both substituted subsections against the official Gazette text and current transcription. Confirmed the territorial connections for complainant and respondent (permanent or temporary residence, study, business or employment), the separate cause-of-action limb, and the express removal of any specific minimum period for the connections in paragraphs (a) and (b). Explicitly retained subsection 12(3), which makes a protection order enforceable throughout the Republic. No transcription correction was required. Printed p. 54 was already recorded as visually inspected in the page-image register; no fresh image inspection is claimed. No Lean code, ontology or tests changed. A1 remains open and independent South African legal review remains required.

## A1 source-collation increment — DVA section 13(1) (20 December 2026)

Created `source/section-13-exact-gazette-collation.md` for Act 14/2021 s 19. Collated the complete replacement subsection 13(1)(a)–(c) against the official Gazette text and current transcription. Confirmed the “forthwith” to “immediately” substitution; deletion of the former general “or as the court may direct” alternative; the prescribed service-agent list; the shared-residence personal hand-service rules for the specified documents; and the distinct conditional court power in paragraph (c) where prescribed service cannot be effected. Subsection 13(2), concerning State financial assistance with service fees, remains retained. No transcription correction was required. Printed p. 54 was already recorded as visually inspected in the page-image register; no fresh image inspection is claimed. No Lean code, ontology or tests changed. A1 remains open and independent South African legal review remains required.

## A1 source-collation increment — DVA section 15 (20 December 2026)

Created `source/section-15-exact-gazette-collation.md` for Act 14/2021 s 20's substitution of DVA s 15 in full. Collated the replacement heading and both subsections against the official Gazette text and working transcription. Confirmed removal of “only” in subsection (1), retention of the conduct-based frivolous/vexatious/unreasonable threshold, and the distinct mandatory costs order in subsection (2) where a final protection order is issued under s 6. Checked the four cost categories and references to s 5B(1)(b), s 5B(6) and s 5B(7). No transcription correction was required. Printed p. 54 was already recorded as visually inspected in the page-image register; no fresh image inspection is claimed. No Lean code, ontology or tests changed. A1 remains open and independent South African legal review remains required.

## A1 source-collation increment — DVA section 16 (20 December 2026)

Created `source/section-16-exact-gazette-collation.md` for Act 14/2021 s 21's substitution of DVA s 16 in full. Confirmed the replacement of the Supreme Court Act, 1959 reference with the Superior Courts Act, 2013. The Gazette replacement expressly cites the Magistrates’ Courts Act, 1944 (Act 32 of 1944) and Superior Courts Act, 2013 (Act No. 10 of 2013). Corrected both citation omissions in the working transcription. Recorded the variance that the Department of Justice consolidated PDF omits “(Act 32 of 1944)” despite its inclusion in the enacted amendment; the working transcription follows the enacted amendment. Printed p. 54 was already recorded as visually inspected in the page-image register; no fresh image inspection is claimed. No Lean code, ontology or tests changed. A1 remains open and independent South African legal review remains required.

## A1 source-collation increment — DVA section 17 (20 December 2026)

Created `source/section-17-exact-gazette-collation.md` for Act 14/2021 s 22's substitution of DVA s 17 in full and the subsequent Act 15/2023 s 19 substitution of s 17(1)(d). Collated all four subsection (1) offence routes, the separate penalty bands, and subsections (2)–(4), including the different penalties for electronic communications service providers and their employees. Recorded the temporal distinction: affidavit-only paragraph (1)(d) from 14 April 2023 until 2 April 2024; affidavit-or-declaration wording from 3 April 2024. The current transcription already matches the effective version sequence; no correction was required. Printed p. 56 of Act 14 and p. 22 of Act 15 were already recorded as visually inspected; no fresh image inspection is claimed. No Lean code, ontology or tests changed. A1 remains open and independent South African legal review remains required.


## A1 source-collation increment — DVA section 18(1), (2) and (4)(a) (20 December 2026)

Created `source/section-18-exact-gazette-collation.md` for Act 14/2021 s 23. Reconciled the replacement of s 18(1) and (2), and s 18(4)(a), against the official amendment text and the current transcription. Recorded the expansion of the prosecutorial authorisation restriction to specified serious offences in domestic relationships, the “shall” to “may” change, removal of “of Justice” from the Minister reference, and the Secretariat/reporting changes including “forthwith” to “immediately”. The prior Act 1/2011 changes to subsection (4) and subsection (5)(c)–(d) are separately preserved in the version history. Subsection (3), subsection (4)(b) and subsection (5) are outside Act 14 s 23. The working text matches the bounded 2021 operations; no correction was required. Act 1/2011 Schedule 1 prints only subparagraph (iii) in the replacement of s 18(5)(d); a later Acts Online display shows additional (i) and (ii), and the variance is documented without overriding the enacted amendment. Existing Gazette text locators were used; no fresh page-image inspection is claimed. No Lean code, ontology or tests changed. A1 remains open and independent South African legal review remains required.


## A1 source-collation increment — DVA sections 18A and 18B (20 December 2026)

Created `source/sections-18a-18b-exact-gazette-collation.md` for Act 14/2021 s 24. Reconciled the inserted clerk-of-court directive framework in s 18A and the cross-departmental directive framework in s 18B, including the responsible Directors-General, consultation requirements, Gazette publication, eight mandatory subject areas, disciplinary safeguards and prior parliamentary submission. Corrected a transcription error in s 18B(2)(e): “South African Police Services” now reads “South African Police Service”, matching the enacted Gazette. Documented the commencement distinction: ss 18A–18B commenced 14 April 2023 under Proclamation R.117, whereas s 19A commenced on assent/publication, 28 January 2022, and separately imposed the 12-month parliamentary submission/reporting framework. Existing official Gazette text locators are recorded; no fresh page-image inspection is claimed. No Lean code, ontology or tests changed. A1 remains open and independent South African legal review remains required.
undefined

## A1 source-collation increment — DVA section 20 and Schedule (20 December 2026)

Created `source/section-20-schedule-exact-gazette-collation.md` for Act 14/2021 s 27. Collated the replacement section 20 and the Schedule's five amendment units: Criminal Procedure Act s 40(1)(q), Firearms Control Act Schedule 2 Item 7(e), Protection from Harassment Act ss 1(2) and 10(5)(a), and Superior Courts Act s 47(1). The current DVA transcription matches the enacted substantive wording in all five units. Corrected the malformed Schedule table heading in the working transcription; no substantive amendment wording required correction. The section 20 substitution and Schedule commenced 14 April 2023 under Proclamation R.117. Gazette folios 64–66 are text-layer locators only; no fresh page-image inspection is claimed. The full current text and subsequent histories of the external Acts are outside this bounded collation. No Lean source, ontology or tests changed. This closes only the bounded s 20/Schedule tranche; A1 remains open and independent South African legal review remains required.


**A1 — omitted original s 1 definitions (20 Dec 2026):** created `source/section-1-omitted-arm-dangerous-weapon-stalking-exact-collation.md`. Reconciled the original “arm”, “dangerous weapon” and “stalking” definitions with Act 14/2021 s 2's express omission markup and the current transcription. Recorded that the new two-limb “weapon” definition is not simply the old terms renamed, and that stalking conduct remains within the substituted harassment definition although the standalone definition and separate domestic-violence list item are omitted. No transcription correction was required. The existing page-image register covers the relevant original Gazette pages and complete Act 14/2021 s 2 image span; no fresh image inspection is claimed. Exact historical-definition collation coverage rises from 14/24 to 17/24; seven original identities remain. No Lean code, ontology or tests changed. A1 remains open.


**A1 — section 1 domestic relationship/domestic violence collation (20 Dec 2026):** created `source/section-1-domestic-relationship-domestic-violence-exact-collation.md`. Compared both original definitions with Act 14/2021 s 2's enacted markup and checked the current transcription. Recorded the new close-relationship qualification and removal of “recently” from the shared-residence route; for domestic violence, recorded the revised list and harm threshold, added forms, expanded entry provisions and stalking-to-spiritual-abuse substitution. Stalking's continued inclusion in the harassment definition is expressly preserved. No transcription correction was required. Existing page-image coverage is relied upon; no fresh inspection is claimed. Exact-text collation coverage is now 19/24, with five remaining. No Lean source or tests changed. A1 remains open; independent South African legal review remains outstanding.


**A1 — section 1 emergency monetary relief/emotional abuse collation (20 Dec 2026):** created `source/section-1-emergency-monetary-relief-emotional-abuse-exact-collation.md`. Reconciled the original definitions with Act 14/2021 s 2 and checked the current transcription. Recorded the expanded pre-issue loss window, seven compensation categories and separate interim maintenance limb; for emotional/verbal/psychological abuse, recorded the change from pattern/repetition framing, express mental or psychological harm condition, revised conduct descriptors and added examples. No transcription correction was required. Existing page-image coverage is relied upon; no fresh inspection is claimed. Exact-text collation coverage is now 21/24, leaving harassment, intimidation and physical abuse. No Lean source or tests changed. A1 and independent South African legal review remain open.


## A1 source-collation increment — final three original section 1 definitions (20 December 2026)

Created source/section-1-harassment-intimidation-physical-abuse-exact-collation.md. Completed exact original-to-Act 14/2021 s 2 collation for the remaining “harassment”, “intimidation” and “physical abuse” identities, including amendment operations and current-transcription checks. No correction was required. Original Gazette printed pp. 4 and 6 and Act 14 printed pp. 10 and 14 images were inspected; Act 14 printed p. 12 was checked against the official text layer, and its inaccessible screenshot endpoint is not represented as a fresh image inspection. This completes the 24/24 historical original-definition identity collation. It does not close A1: Act-wide retained-text reconciliation and discrepancy disposition remain, as does independent South African legal review. No Lean source, ontology, executable code or tests changed.


## A1 discrepancy resolution — section 9(2) Gazette text-layer duplication (20 December 2026)

Inspected the official Act 14/2021 Gazette page image, GG 45824 printed p. 50 (PDF page index 24), for the previously unresolved s 9(2) phrase. The printed image reads “must be kept by the South African Police Service” with a single “be”. The PDF text layer's “must be be kept” is an extraction artefact. The current working transcription is correct; no statute-text edit was required. Updated source/section-9-exact-gazette-collation.md, the A1 master ledger and page-image register. This closes the specific s 9(2) discrepancy only. The Act-wide discrepancy and retained-text gates remain open. No Lean source or tests changed.


## Browser-based legal assistant specification (22 December 2026)

Added `docs/BROWSER_BASED_LEGAL_ASSISTANT_SPECIFICATION.md` at commit `f74ccca7e66509da45cd3711e45609e77759484d`. The specification defines a browser-local WebGPU inference architecture (WebLLM candidate behind a runtime-neutral adapter), provision-level versioned legal corpus, deterministic hybrid retrieval, bounded evidence context, schema-validated generation, deterministic quotation/citation rendering, search-only fallback, privacy and safety controls, device/runtime evaluation, release gates and phased implementation. The README now links the specification. This is a documentation-only architecture increment: no assistant code, corpus, model weights, frontend integration, legal source validation or Lean model changed. The repository's existing frontend/deployment structure remains to be inspected before implementation. No Lean CI result is claimed or required for this documentation-only change.


## Browser-based legal assistant specification review (22 December 2026)

Reviewed and materially strengthened `docs/BROWSER_BASED_LEGAL_ASSISTANT_SPECIFICATION.md` in commit `baf684925236ce2528f2886679d493427b6c6991`. The revision tightens model selection to measured device/runtime benchmarks; specifies WebLLM worker execution and actual model initialisation tests; expands legal-event and historical-version handling; requires claim-level evidence mapping and explicitly distinguishes citation existence from semantic support; clarifies browser cache, storage and network-metadata privacy; adds stronger adversarial, temporal and device evaluation; and adds corpus governance, source-update triggers, version visibility and rollback requirements. Technical references to WebLLM, worker support, cache backends and WebGPU platform status are included. Re-fetched the specification after the write and verified the revised sections and document structure. This remains a specification-only change: no assistant implementation, production corpus, model selection, legal-source reconciliation or runtime/device testing is claimed. Existing README link remains valid. No CI result is claimed for this documentation change.


### Specification contract completion (22 December 2026)

Extended the reviewed assistant specification in commit `6ad12a3a481cea0315d9e18808500653d0ee9713` with concrete minimum source-instrument and legal-event record shapes, a runtime-neutral local-inference interface, required model-manifest fields, typed generation/cancellation events, and a structured claim-level answer contract with validation rules. Re-fetched the specification and verified these additions alongside the temporal, WebLLM, privacy and search-only requirements. This remains a design specification, not an implementation or legal validation. No production model, source corpus, contact directory or device support claim has been approved.


## Browser-based legal assistant implementation plan (22 December 2026)

Added `docs/BROWSER_BASED_LEGAL_ASSISTANT_IMPLEMENTATION_PLAN.md` in commit `6bda99ef38037648ac974e8ebf51bef7d001843c`. The plan divides the specification into nine outcome-based sprints: (0) repository/source reconnaissance; (1) corpus contract and reviewed source tranche; (2) deterministic corpus build and integrity tooling; (3) deterministic search-only retrieval; (4) browser inference proof and model decision; (5) evidence-bounded answer generation; (6) safety, privacy, accessibility and UX hardening; (7) evaluation, independent legal review and release qualification; and (8) operational maintenance. Each sprint defines tasks, deliverables, dependencies and an evidence-based exit gate. The plan preserves the static-host/browser-local architecture, makes search-only the first usable deliverable, and keeps assistant acceptance separate from Lean formalisation. The README links the plan. This is planning/documentation only: Sprint 0 has not yet been executed and no assistant implementation, corpus, model selection, legal review or runtime test is claimed. No CI result is claimed for this documentation increment.


## Browser-based assistant — Sprint 0 and Sprint 1 increment (22 December 2026)

Completed bounded Sprint 0 reconnaissance and began Sprint 1.

- Added `docs/assistant/REPOSITORY_BASELINE.md` (commit `964568cb8eebb43fd113b3391cbb547273f72425`). The inspected README, Lake manifest, toolchain, Makefile and Lean workflow identify a Lean/Lake project; no frontend/build/deployment entry point surfaced in those files or repository-indexed searches. The existing toolchain is Lean 4.19.0; Make exposes setup/build/run/verify/clean; CI is a Lean build and executable-inventory workflow. The GitHub connector did not provide a complete recursive tree, and direct clone was unavailable, so exhaustive tree confirmation remains a limitation before frontend files are introduced.
- The baseline records the strict separation between the optional assistant and the primary Lean formalisation, and inventories the source assets. The 3 April 2024 SAFLII consolidation is explicitly comparison material, not a source of certified current law.
- Selected a bounded candidate tranche: DVA ss 2A, 2B and 3A. Their dedicated collation records identify Act 14 of 2021, GG 45824, printed pages 18, 20 and 22, inspect the Gazette text/page images, and record commencement on 14 April 2023 under Proclamation R.117 of 2023. These are source-collated candidates, not independently legally reviewed provisions.
- Added `assistant/corpus/schema/corpus.schema.json` (commit `7965a426e5b16a3f87c0ae7870dae087cdd00d18`) and `assistant/corpus/seed/dva-inserted-provisions.json` (initial commit `d727ad1b54a1099f98c817066c3a45c70ea47628`; provenance refinement `8b0eb814a7056f4a1c0f8f2b6f701a2e91de4b3c`). The seed distinguishes the principal Act, amending Act and commencement proclamation, preserves the enacted text and Gazette locators, and records `currentness_certified=false`, `effective_to=null` with `effective_to_status=not_established`, and `legal_review_status=not_independently_reviewed`. The null end date means unknown, not indefinite continuation.
- Updated the implementation plan in commit `c1856b0f30abc99666bb7c857043fc7d66abbfd2`, the assistant specification in commit `8686a40824e66f4be6c9f3136d6afe1528d2ed73`, and README navigation in commit `b59cc8f7d8ba502c5bee4294f15ddb7ad0301ed5`.

**Validation performed:** both schema and fixture parse as JSON. A structural integrity check found three source records, three provision records and three commencement events; all source, authority and event references resolve; all three records preserve unknown effective-to status; the corpus is explicitly not currentness-certified and not independently legally reviewed.

**Not claimed:** formal JSON Schema validation, automated build/test/CI, exact-text hash verification, independent South African legal review, complete Gazette-currency certification, frontend implementation, runtime/model selection or production readiness. Sprint 0 is marked complete on bounded evidence with recursive-tree verification outstanding. Sprint 1 is in progress; its human legal-review and later-version/currentness gates remain open. This assistant increment does not alter the Lean formalisation status or its controlling execution priority.


### Sprint 1 — corpus contract validation increment (22 December 2026)

Added `assistant/corpus/validate_corpus.py` (commit `cb47c8c9ea0dda2385cd81504f3bfadac18961fe`), using the JSON Schema Draft 2020-12 validator plus semantic cross-record checks for duplicate IDs, unresolved instrument/source/event references, inconsistent effective dates and unsafe null end-date semantics. Added six unit tests in `assistant/corpus/tests/test_validate_corpus.py` (commit `c3f6ce8600a101eb9f5eea8edf6266a06c36ff8e`; import-path correction `3c8061a23e212346f4287da8568e2fac595515bf`), including negative cases for duplicate sources, dangling source/event references, a null end date mislabelled as known, and an invalid currentness certification. Pinned build-time dependency `jsonschema==4.24.0` in `assistant/corpus/requirements.txt` (commit `6541351d7129e2e2f9911df84aae35a4c9d7b35c`). Added independent workflow `.github/workflows/assistant-corpus.yml` (commit `ee0abe3b9a04e3f3b7420d770b529cff9030af5c`) and linked the validator/workflow from README (commit `2caeb3fcbd645754bc724a32b56e374d8dba66d2`).

GitHub Actions run [51020494635](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/51020494635) was observed in progress at the time of this entry; its test and validation steps had not yet completed. No passing CI result is claimed. Sprint 1 remains in progress pending successful automated validation, exact-text integrity/hashes, source/version review and independent South African legal acceptance of the candidate tranche.


**Sprint 1 validation result (22 December 2026):** assistant corpus workflow [51020494635](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/51020494635) completed successfully for code commit `3c8061a23e212346f4287da8568e2fac595515bf`. The job installed the pinned JSON Schema dependency, ran all corpus integrity unit tests, and validated the seed corpus; every step reported success. This closes the initial automated schema/referential-integrity check for the current seed, not legal review or corpus currentness. The subsequent documentation-only progress commit `f3ee5eb02400737531588b559ab1e0c28fa551c0` triggered the existing Lean workflow [51020583184](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/51020583184); that run was still in progress at the time of recording and no Lean CI result is claimed.


### Sprint 1 — source-text and temporal integrity refinement (22 December 2026)

The corpus contract now explicitly represents both known and unknown commencement dates. A provision may have `effective_from: null` only with `effective_from_status: unknown` (or `not_applicable`); the same status is mirrored in the legal-operation record. The validator checks operation-authority instrument types, commencement-proclamation authority, one-to-one commencement-event/date alignment, effective interval ordering, duplicate IDs and all cross-record references. It rejects a currentness certification when either temporal boundary is not established. The seed records retain known 14 April 2023 commencement and unknown end dates.

Added three source-integrity tests comparing the ss 2A, 2B and 3A seed wording with their repository Gazette-collation records, and three temporal/authority tests including a provision whose commencement remains unknown. The final suite contains 12 tests. Two intermediate CI failures were investigated and corrected rather than suppressed: run 51020812421 exposed an incorrect repository-root path in the source-collation tests; run 51020877948 exposed incomplete normalisation of Markdown blockquote prefixes. Fixes are in commits `249503ec0bbd267e3e379173054fa4c72a873e4c` and `54dc59928e22d7c0f509b51767dba89f33d396f2`. The subsequent nine-test run 51020957831 passed. After the temporal-contract refinement (schema `459663c7a25e595140e426a52e48fbc6fc88e0de`, seed `f28bf8839f639c3a7dac625a45d4c92b87c696a8`, validator `bf5a1af961a30b2bb71db1cc526605fe1a1efe7b`, tests `9a9463fe9317858c3a1a3fb0aa5c2b7da1a0b2dc`), final assistant corpus CI [51021158009](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/51021158009) passed: all 12 tests and seed-corpus schema/referential-integrity validation succeeded.

The existing Lean workflow for documentation update commit `a122a8e8963aded55b117e95ac629d6a6950d0f7` also passed in [run 51020696911](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/51020696911). This validates the repository's existing Lean build/inventory path; it does not test the browser assistant.

**Sprint 1 remains open:** the candidate tranche has source-text collation and automated integrity checks, but it has not received independent South African legal review or a complete later-version/currentness audit. No production corpus, frontend, retrieval UI, model or inference path is claimed.


### Browser assistant — Sprint 1 legal-review governance increment (22 December 2026)

Added [the independent corpus legal-review protocol](assistant/LEGAL_REVIEW_PROTOCOL.md) in commit faa7b9e62640347cc7fa1faa86d450c23cab2f8a. It establishes separation of duties, provision-version-level review records, source/commencement/temporal checks, explicit decision semantics, a reviewer attestation template and a three-item queue for DVA ss 2A, 2B and 3A. The protocol expressly distinguishes project source collation and automated validation from independent legal review. All three candidates remain not_reviewed; their effective-to boundaries remain not established and the corpus remains not currentness-certified.

Updated the implementation plan to correct its stale “implementation not yet started” status, record the completed engineering artefacts and identify the outstanding human legal gate. Linked the protocol from README. Documentation commits: plan and README commits are recorded in the immediately preceding commit history; this ledger update is the current progress record.

**Current Lean CI:** latest main-head documentation commit before this increment, `9ae70e6026a5029d67ba626c9213da35b4af86de`, passed Lean workflow [51021378993](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/51021378993). The assistant corpus CI's last evidenced pass remains [51021158009](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/51021158009), with all 12 tests and seed validation successful. The new protocol and documentation changes do not alter corpus code or Lean code; their own exact-head workflow status is to be checked after this update.

**Sprint disposition:** Sprint 1 remains in progress, not closed. The legal-review protocol deliverable is now present, but the independent reviewer sign-offs, later-version/currentness assessment and any resulting corrections are not. Sprint 2 remains gated; no deterministic corpus builder or production corpus is claimed.


### Browser assistant — Sprint 1 provision-history assessment (22 December 2026)

Added `assistant/corpus/seed/PROVISION_HISTORY_ASSESSMENT.md` in commit `46b40bfefb5a28c684bab9b1b6afaef7e8aa6686`. This project-prepared research note assembles the known insertion and commencement chain for DVA ss 2A, 2B and 3A; identifies the later Judicial Matters Amendment Act 15 of 2023 s 19 amendment as a change to DVA s 17(1)(d), not a direct amendment to these three candidate provisions; and records their relevant dependencies on s 18B directives, prescribed reporting instruments and the Criminal Procedure Act cross-reference. It distinguishes “no direct amendment identified in the bounded record” from a claim that no later instrument exists.

The assessment draws on the repository's existing 19 December 2026 source-currency audit and the official Gazette instruments. It does not represent independent legal review. It explicitly requires the independent reviewer to inspect the primary instruments, expand the later-Gazette search, assess delegated dependencies and sign a provision-level decision. Seed status is unchanged: all three provisions remain not_independently_reviewed; effective-to remains not_established; currentness_certified remains false.

Linked the assessment from the review protocol, implementation plan and README. The work advances the Sprint 1 evidence package but does not close its independent legal-review gate or authorise production corpus status. Sprint 2 remains gated.

**CI:** the new assessment is under `assistant/corpus/**`, so it triggers the dedicated corpus validation workflow. The exact run ID and outcome are to be recorded after checking Actions. No new passing result is claimed in this entry.


### Browser assistant — parallel exchange and reproducible-build lane (22 December 2026)

Engineering is now proceeding independently of the outstanding human legal-review queue, without promoting the experimental seed.

- Added assistant/contracts/search-request.schema.json, search-response.schema.json and search-index.schema.json, all JSON Schema Draft 2020-12. The request supports an optional historical reference date; the response echoes a request ID and carries corpus version, per-hit legal-review/temporal status and warnings. Exact quotations and source URLs remain corpus-resolved rather than index- or model-authored.
- Added assistant/corpus/build_corpus.py. It validates the source corpus, canonicalises JSON, computes SHA-256 for exact provision text, generates a deterministic Unicode-aware lexical inverted index and emits a manifest with schema/seed/output hashes, source revision, builder version and record counts. It has no network, clock or random-ID dependency and does not mutate the seed.
- Added build regression tests for byte-identical repeated output, Unicode case-folding, generated artifact/hash metadata, index-schema conformance, posting referential integrity and preservation of unreviewed legal status.
- Expanded .github/workflows/assistant-corpus.yml to trigger on contract changes, run the complete test suite, validate the seed, build twice in isolated directories and compare all generated files byte-for-byte.
- Added assistant/README.md, updated the browser-assistant sprint plan to permit provisional engineering fixtures while legal review proceeds, and linked the interfaces/build tooling from the repository README.

The latest Lean workflow for the prior main head completed successfully: run [51022588988](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/51022588988), including the pinned Lean build and executable inventory. This is not a test of the assistant builder.

**Status:** deterministic build and exchange-contract implementation is committed; exact-head assistant corpus CI for this increment must be checked before claiming the new pipeline passes. The corpus remains experimental, the three candidate provisions remain not independently reviewed, effective-to boundaries remain unestablished and currentness remains uncertified. No frontend, live query executor, relevance benchmark or legal approval is claimed.


**Verification follow-up (22 December 2026):** assistant corpus CI [run 51023579968](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/51023579968) passed on the search-exchange test commit `36b01caeb42bb2965194906b44e37cb628b83492`. The test suite validates the search request and response examples against their schemas; the same run passed corpus integrity tests, seed validation, and the two-build byte-for-byte comparison. The earlier full pipeline run [51023287135](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/51023287135) also passed after the CI workflow expansion. Lean workflow [51023482446](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/51023482446) passed for the documentation head `847217a0cbd18b7ffb5e1f823f5208d97ff75e29`, including build and executable inventory. These results establish reproducible technical generation and schema-level exchange validation only; they do not establish search relevance or legal correctness.


**Exchange-contract negative-test correction (22 December 2026):** the first negative temporal-status test exposed a real contract gap: the JSON Schemas constrained each date/status field individually but did not yet enforce their relationship. The failing run [51023795336](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/51023795336) is retained as evidence, not suppressed. Both search-index and search-response schemas now use conditional constraints: null effective-from requires unknown/not-applicable; dated effective-from requires known; null effective-to requires not-established/not-applicable; dated effective-to requires known. The negative test now exercises this cross-field invariant. Corrective schema commits: a60edc63d9177131fb2106528930a9c75789d01a and bdc7a91c62a16a3112ddb21f8996f9d74a8a76dd; test commit 274e1c356e80f2a65576b507fdb58442961461da. Verification run [51023916930](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/51023916930) was queued/in progress when this entry was written; its result is not yet claimed.


**Temporal contract correction verified (22 December 2026):** assistant corpus CI [run 51023916930](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/51023916930) passed after the cross-field temporal constraints were added. All 19 unit tests passed, the seed validated, and the two independent builds compared byte-for-byte. This closes the exchange-contract temporal-consistency test defect identified in run 51023795336.


### Browser assistant — deterministic search engine and benchmark (22 December 2026)

The next engineering increment has been implemented on main.

- Added assistant/search/search_engine.py, a deterministic search executor consuming the built corpus and lexical index. It implements exact section-reference boosts, lexical matching over heading/provision path/body, fixed and documented field weights, stable tie-breaking and score explanations.
- Added historical-date filtering with conservative semantics: provisions with known commencement after the requested date are excluded; unknown commencement and unknown effective-to boundaries are surfaced as indeterminate warnings. A retrieval hit is never described as proof that a provision was operative on the requested date.
- Added assistant/search/benchmark.json with four labelled regression cases: exact references for ss 2A, 2B and 3A, plus a lexical private-residence query.
- Added assistant/search/evaluate_benchmark.py reporting Recall@1, MRR and per-class Recall@1; added six search-engine tests for expected top results, deterministic explanations, pre-commencement exclusion, unknown-end warnings, legal-status propagation, fail-closed contract/limit handling and response-schema conformance.
- Extended assistant corpus CI to run the search tests and labelled benchmark, and to trigger on assistant/search changes.
- Updated assistant/README.md, root README and the implementation plan with the engine contract, scoring baseline, invocation, benchmark limitations and deferred vocabulary work.

**Important scope finding:** the current seed contains no defined-terms registry or curated synonym vocabulary. Neither has been invented. The initial search engine supports section references, heading/path matching and lexical body search only. A provenance-backed vocabulary artefact is required before defined-term/synonym search can be claimed.

**Verification:** exact-head CI is pending for the latest search increment; no passing result is claimed until the workflow completes. The four-case fixture is a regression baseline, not a representative relevance evaluation. The corpus remains experimental and all legal-review/currentness restrictions remain in force.


## A1 source-collation increment — first seven new section 1 definitions (22 December 2026)

Created source/section-1-new-definitions-capture-through-controlling-behaviour-exact-collation.md. Compared the complete enacted Act 14 of 2021 s 2 wording with the current repository transcription for “capture”, “care giver”, “child”, “close relationship”, “coercive behaviour”, “communication” and “controlling behaviour”. All seven match, including operative wording, paragraph structure, punctuation, age threshold, conjunctions and cross-reference. No correction was required. The existing page-image register for printed pp. 4 and 6 is relied upon; this tranche does not claim fresh image inspection. New-definition exact-text coverage is now 7/31, separate from the 24/24 completed historical original-definition collation. No Lean source, ontology, executable code or tests changed. A1 remains open.


**Search regression correction (22 December 2026):** the initial search CI run [51024588210](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/51024588210) passed all corpus tests and six of seven search tests, but one test used “reporting” although the baseline analyser intentionally does not stem tokens and the seed contains “report”. The engine correctly returned no match under its documented exact-token analyser; the fixture was corrected to query “report” in commit `1d2efc0ec2f2af3d176cca1e1fdd4eb97f8a352a`. Stemming remains deferred pending legal-language precision evaluation. The corrective CI run is pending; no passing claim is made yet.


## A1 source-collation increment — five further new section 1 definitions (22 December 2026)

Created source/section-1-new-definitions-disclosure-through-electronic-identity-number-exact-collation.md. Compared the enacted Act 14 of 2021 s 2 wording with the current transcription for “disclose by means of an electronic communications service”, “Director-General”, “disability”, “electronic communication” and “electronic communications identity number”. All five match, including the separate direct-send, stored-content and link disclosure routes and their conditional accessibility requirements. No correction was required. The existing Gazette page-image register is relied upon; no fresh visual inspection is claimed. Dedicated new-definition exact-text coverage is now 12/31; historical original-definition collation remains 24/24. No Lean source, ontology, executable code or tests changed.


**Search verification and hardening follow-up (22 December 2026):**

- Search CI run [51024827538](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/51024827538) passed the corpus suite, search regression suite and four-case benchmark after correcting the morphology-mismatched fixture.
- Search input integrity was then strengthened: the executor now rejects mismatched corpus/index versions, provision sets, exact-text hashes, logical IDs, legal-review/temporal metadata and dangling or malformed postings. Request ID, query length, result limit and historical-date type are checked fail-closed.
- Added negative tests for stale corpus/index versions, tampered text hashes, dangling postings and malformed request fields.
- Exact-head CI [run 51025123064](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/51025123064) passed: 19 corpus tests, 11 search tests, corpus validation and the two-build byte comparison. The four-case benchmark reported Recall@1 1.0 and MRR 1.0 (exact-reference class 1.0; lexical class 1.0). This is only a small regression fixture, not evidence of general search quality.
- The initial failed search test [51024588210](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/51024588210) remains documented above; the correction did not add stemming or broaden matching semantics.

**Current engineering status:** the deterministic search core is executable and CI-verified against its small fixture set. It is not yet a browser interface or a legally cleared search service. Larger, independently labelled query sets, relevance/false-positive evaluation, defined-term/synonym data with provenance, frontend integration and human legal review remain open.

**Negative-query benchmark extension verified (22 December 2026):** added an unrelated-domain negative query to the labelled retrieval fixture and extended the evaluator to report false-positive rate separately from positive Recall@1/MRR. CI run [51025366331](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/51025366331) passed on search commit `653b35e5d26ed5b3c4a5b433e542d686b0a623e8`: all 19 corpus tests and 11 search tests passed; corpus validation and deterministic double-build comparison passed. The five-case fixture reported positive Recall@1 1.0, MRR 1.0 and negative false-positive rate 0.0 (four positive cases, one negative). These values describe only the small checked-in regression set and are not a general relevance claim.
### Browser-native search adapter and cross-runtime verification (22 December 2026)

- Added assistant/browser/search-client.mjs, a framework-neutral ES module exposing createSearchClient and loadSearchClient. It loads only the static corpus and search index from the application origin; user queries remain local and are never included in asset requests.
- The browser adapter verifies corpus/index version agreement, exact provision text hashes, provision identity, legal-review and temporal metadata, and posting integrity using Web Crypto before enabling search.
- Added Node.js 22 tests for exact-reference retrieval, lexical retrieval, deterministic explanations, temporal filtering, legal-status warnings, stale/tampered index rejection, request validation and static asset loading.
- Aligned Python and JavaScript token normalisation on Unicode lowercase rather than assuming Python case-folding and JavaScript lowercase are identical. The analyser identifier and documentation now reflect the actual shared operation.
- CI run [51025983909](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/51025983909) passed after correcting an analyser-identifier mismatch exposed by the first run [51025813284](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/51025813284). Exact-head verification included 19 corpus tests, 11 Python search tests, 7 browser-client tests, the five-case retrieval benchmark, seed validation and deterministic double-build comparison.
- Benchmark result: positive Recall@1 1.0, MRR 1.0, negative false-positive rate 0.0 across four positive and one negative fixture. These are regression checks only, not a general relevance-quality claim.

**Current state:** reproducible corpus generation, versioned exchange contracts, Python reference search and browser-native local search adapter are implemented and CI-verified. There is still no application UI or confirmed hosting integration point. The current corpus remains experimental and legally unreviewed; the adapter does not change that status.
**Browser-client CI correction detail:** the first Node-enabled run [51025813284](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/51025813284) failed before browser tests because the schema analyser identifier had been renamed to `unicode-word-lowercase` while the builder still emitted the former `unicode-word-casefold` identifier. The builder metadata was corrected in `0dfd84c7e9aa75bcc0f89d00b880459b7858b1b0`. The exact follow-up run [51025983909](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/51025983909) passed all steps, including all seven Node browser-client tests. This is retained as a build-contract correction, not hidden as a transient runner issue.

### Cross-runtime analyser and date-contract correction (22 December 2026)

A focused parity review found that the Python reference search engine still used Unicode case-folding in its query tokenizer and canonical-token validation, while the corpus builder and browser client used Unicode lowercase. This contradicted the documented `unicode-word-lowercase` analyser and could make some Unicode queries diverge between runtimes. Corrected Python tokenisation, section-reference normalisation and posting-token validation to use lowercase consistently. Added a regression case distinguishing lowercase from full case-folding (the German sharp-s character).

The same review found that Python's `date.fromisoformat` accepts compact/basic date forms that the browser contract rejects. Python now requires the exact `YYYY-MM-DD` representation, validates the calendar date, and rejects non-canonical forms. Browser and Python tests both cover compact, non-padded and impossible dates. The pull-request workflow path filter now includes browser sources, matching the push filter.

This is a contract-parity correction, not a retrieval-quality expansion. The corpus remains experimental, independent legal review remains outstanding, and no public assistant or operative-law status is implied. Exact-head CI evidence is to be recorded after the changes run.


## A1 exact-text tranche — educator through electronic communications service provider (22 December 2026)

Added `source/section-1-new-definitions-educator-through-electronic-service-provider-exact-collation.md` and updated the section 1 statutory collation and A1 master ledger. Compared five definitions inserted by Act 14/2021 s 2 against the official Gazette text and current repository transcription: educator, elder abuse, electronic communications network, electronic communications service, and electronic communications service provider. All five match; no transcription correction was required. The record expressly preserves the educator's extracurricular-appointee inclusion, the Older Persons Act s 30(2) reference, ECA incorporation and computer-system inclusion, the singular network phrase in the service definition, and the Chapter 3 licensing/exemption condition. Existing page-image coverage for Act 14 s 2 printed pp. 4–18 is relied upon; no fresh image inspection is claimed. Dedicated new-definition exact-text coverage rises from 12/31 to **17/31**; 14 remain. Historical original-definition collation remains 24/24. A1 remains OPEN.

## Assistant corpus validation correction — 22 December 2026

Inspected the exact-head failure for commit `7b87b66dc0d705c424e02e336f73c21285794392`, run [51029639565](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/51029639565). The corpus integrity suite passed (19 tests); the search regression suite could not import `assistant/search/search_engine.py` because the canonical-token guard's `if` statement lacked its terminating colon. The source was corrected in follow-up commit `d5e5afe23f38b25baca6e94c3b70bd9c9b44411a`. Its exact-head Assistant corpus validation run [51029790389](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/51029790389) subsequently passed all steps: corpus integrity/deterministic build, search and benchmark regressions, browser-native client tests, labelled retrieval benchmark, seed-corpus validation and repeat-build determinism. The statutory collation did not modify search code. 


## Cross-runtime analyser and date-contract correction — verified (22 December 2026)

The Python reference search engine now uses Unicode lowercase normalisation for query tokens, section references and canonical posting-token validation, matching the corpus builder and browser client. A regression test distinguishes lowercase from full case-folding using the German sharp-s character. Python historical-date validation now requires canonical `YYYY-MM-DD`, validates the calendar date, and rejects compact, non-padded and impossible dates. Browser tests exercise the same invalid date cases. The pull-request workflow path filter now includes `assistant/browser/**`, matching the push filter.

The first four Assistant CI attempts (runs 51029639565, 51029649028, 51029658187 and 51029666100) failed at Python import because the initial token-validation edit omitted a colon. This was a source-edit defect, not a runner or corpus failure; the corpus suite passed on those attempts. The syntax was corrected in commit `d5e5afe23f38b25baca6e94c3b70bd9c9b44411a`.

**Exact-head verification:** Assistant corpus CI [run 51029790389](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/51029790389) completed successfully on the corrected code. It passed 19 corpus tests, 13 Python search tests, 8 browser-client tests, corpus validation, the five-case benchmark and the deterministic two-build comparison. The fixture benchmark remains 4 positive and 1 negative case, with Recall@1 1.0, MRR 1.0 and false-positive rate 0.0. These are regression-fixture results only, not general retrieval-quality evidence.

The legal corpus remains experimental, independently unreviewed and not currentness-certified. No legal promotion or public assistant release is implied.


## A1 exact-text tranche — expose a child through medical practitioner (22 December 2026)

Added `source/section-1-new-definitions-expose-child-through-medical-practitioner-exact-collation.md` and updated the section 1 statutory collation and A1 master ledger. Compared five definitions inserted by Act 14/2021 s 2 against the enacted Gazette wording and current transcription: “expose a child to domestic violence”, “functionary”, “health care personnel”, “integrated electronic repository” and “medical practitioner”. All five match; no transcription correction was required. The record preserves the intentionality condition and two exposure modes, the two-part functionary definition and s 2A(1) cross-reference, the “a directive” phrase and s 18B condition, the s 6A repository cross-reference, and the Health Professions Act registration condition. Existing page-image coverage for Act 14 s 2 printed pp. 4–18 is relied upon; no fresh image inspection is claimed. Dedicated new-definition exact-text coverage rises from 17/31 to **22/31**; nine remain. Historical original-definition collation remains 24/24. A1 remains OPEN.


## A1 exact-text tranche — Minister through sexual harassment (22 December 2026)

Added `source/section-1-new-definitions-minister-through-sexual-harassment-exact-collation.md` and updated the section 1 statutory collation and A1 master ledger. Compared five definitions inserted by Act 14/2021 s 2 against the enacted Gazette wording and current transcription: “Minister”, “official in the employ of a public health establishment”, “related person”, “related person abuse” and “sexual harassment”. All five match; no transcription correction was required. The collation preserves the cumulative public-health employment/designation conditions, the related-person alternatives, the four related-person-abuse routes and harm condition, and all four sexual-harassment categories. Existing page-image coverage for Act 14 s 2 printed pp. 4–18 is relied upon; no fresh image inspection is claimed. Dedicated new-definition exact-text coverage rises from 22/31 to **27/31**; four remain. Historical original-definition collation remains 24/24. A1 remains OPEN.


## A1 exact-text tranche — final four new section 1 definitions (22 December 2026)

Added `source/section-1-new-definitions-social-worker-through-weapon-exact-collation.md` and updated the section 1 statutory collation and A1 master ledger. Compared four definitions inserted by Act 14/2021 s 2 against the enacted Gazette wording and current transcription: “social worker”, “spiritual abuse”, “third party actor” and “weapon”. All four match; no transcription correction was required. The record preserves the Social Service Professions Act s 17 reference, three spiritual-abuse routes, third-party actor conditions and both limbs of the weapon definition. Existing page-image coverage for Act 14 s 2 printed pp. 4–18 is relied upon; no fresh image inspection is claimed.

**Dedicated new-definition exact-text collation is now complete: 31/31.** Together with the 24/24 original-definition historical collation, every original and new defined-term identity has a dedicated collation record. This closes only the definition-record subtask, not the complete current s 1(1) token-level check, s 1(2), Act-wide retained-text redline, discrepancy disposition or independent South African legal review. A1 remains OPEN. No Lean source, ontology, executable code or tests changed.


### Browser assistant — exact lexical-index projection validation (22 December 2026)

A further cross-runtime integrity review found a remaining gap: existing validation checked posting shape, field names, positive frequencies and referenced provision IDs, but did not establish that the postings were a complete and exact projection of the canonical corpus text. A modified index could therefore omit terms, duplicate rows, inflate frequencies or introduce fabricated terms while passing the previous structural checks.

Implemented on `main`:

- Python `assistant/search/search_engine.py` reconstructs expected token frequencies from each provision's heading, provision path and body text, then compares the complete sorted posting map before search.
- Browser `assistant/browser/search-client.mjs` applies the same corpus-derived projection check before enabling search.
- Added Python and Node tests for omitted tokens, duplicate posting rows, inflated frequencies and fabricated tokens.
- Updated the assistant README and browser implementation plan to describe this stronger integrity boundary.

Commits: `88a68b1` (Python validation), `9e5f434` (Python tests), `a5c54a7` (browser validation), `e3ecaca` (browser tests). Documentation commits follow.

**Exact-head verification:** Assistant corpus CI [run 51032507366](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/51032507366) passed on code commit `e3ecaca9644ea69101d81bb858b673008d7ad1af`. It passed 19 corpus tests, 15 Python search tests and 9 browser-client tests; seed validation passed; the five-case benchmark remained at positive Recall@1 1.0, MRR 1.0 and negative false-positive rate 0.0; and two independently generated corpus/index/manifest sets compared byte-for-byte. These benchmark figures remain fixture-only. The exact-posting integrity increment is technically verified.

**Scope and legal status:** no seed text or legal assertion was changed. The corpus remains experimental, not independently reviewed and not currentness-certified. This integrity check does not close A1/A2 or authorise production use.


### Python/browser search parity harness (22 December 2026)

Added a shared conformance fixture and automated cross-runtime response comparison:

- `assistant/search/parity-cases.json` defines six identical requests for both runtimes: exact section reference, lexical provision-path/body retrieval, pre-commencement historical exclusion, post-commencement unknown-end warning, and unrelated-domain negative query.
- `assistant/search/run_python_parity.py` and `assistant/browser/tests/run-parity.mjs` execute the fixture against the same built corpus and index.
- `assistant/search/compare_parity.py` compares complete JSON response values, not merely top-ranked provision IDs. This covers scores, result order, matched fields, explanations, legal-review and temporal metadata, and warnings.
- `.github/workflows/assistant-corpus.yml` now builds one shared parity corpus, captures both outputs and fails if they differ.

Commits: `415c6cd` (fixture), `8cfb60a` (Python runner), `08313b6` (JavaScript runner), `cb83aa1` (comparator), `68870b3` (CI integration).

**Verification status:** implementation is committed. Exact-head CI result is pending; do not treat the parity harness as verified until the workflow passes. This is runtime conformance over six fixed requests, not a legal correctness test or broad retrieval-quality evaluation.


## A1 section 1 completion-boundary reconciliation — 22 December 2026

Reconciled the current status records after checking the dedicated source collations and existing model-interface record. The 24/24 historical original-definition collation, 31/31 new-definition exact-text collations, and the separate exact Gazette collation of s 1(2)(a)–(c) are complete. Section 1(2)(a)–(b) also has an existing bounded Protection from Harassment Act gateway/concurrent-application interface and positive/negative regression cases; paragraph (c) has an attribution model disposition. These completed items are no longer described as pending text collation. Updated `source/section-1-statutory-text-collation.md` and `source/a1-master-collation-ledger.md` to make the boundary explicit.

**Remaining A1 section 1 work:** integrated reconciliation of the current s 1(1) text (including its introductory text and the complete definition sequence), disposition of identified source/consolidation variances, and integration into the Act-wide retained-text redline. The separate semantic/cross-reference validation of all 52 definitions remains an A5 task; this update does not mark A5 complete. A1 remains OPEN. No Lean source or tests were changed in this documentation correction.


## A5 section 13 service-actor definition links and repository preflight control — 22 December 2026

**Controlling task:** A5, DVA s 1(1) definitions of “sheriff” and “peace officer”, consumed by s 13(1)(a). This was selected only after checking live main, the controlling checklist, the source-to-model inventory, the existing definition predicates, the s 13 service actor model and its verification cases.

**Implementation:** `DomesticViolence/WholeAct.lean` now has `Section13SheriffDefinitionLink` and `Section13PeaceOfficerDefinitionLink`. Each connects the selected s 13 actor to the corresponding already-existing s 1 predicate (`IsDvaSheriff` / `IsDvaPeaceOfficer`) without constraining the other actor alternatives or weakening the independent s 13 service conditions. `DomesticViolence/Verification.lean` proves the qualification projections, rejects an unappointed sheriff and an unqualified peace officer, and preserves the acting-sheriff appointment alternative.

**Documentation:** added the source-to-consumer mapping to `docs/TRACEABILITY.md`; recorded the source and boundary in `source/section-1-institutional-repository-definitions.md`; updated the A5 entry in `docs/OUTSTANDING_WORK_CHECKLIST.md`, the active priority in `README.md`, and the stale A5 claims in `source/section-1-zero-hit-definition-use-disposition.md`.

**Repository-process correction:** `AGENTS.md` now mandates a live repository-state preflight before every continuation task. It requires checking current main, the controlling checklist and progress/traceability/unresolved records, then inspecting the actual source, declarations, consumers and tests. It explicitly distinguishes represented terms from connected operative uses and prohibits repeating completed work on the strength of stale summaries. This is a durable process control, not a change to legal semantics.

**Verification:** code commit `35422f47373708c5cc707c883f4b098934ee07bd`; GitHub Actions [Lean formalisation run 51035192475](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/51035192475) completed successfully. The build, proof-hole scan, whitespace check, Lake resolution and executable model inventory all passed. Subsequent commits in this increment are documentation-only and do not alter the verified Lean source.

**Boundary:** closes the s 13 sheriff and peace-officer qualification links only. It does not close the full 52-term paragraph-level consumer reconciliation, E2 external enactment currency, A1 source reconciliation, A3 section 6A commencement evidence or A5 as a whole. No adjacent statute was formalised. No further B8 work was undertaken. A5 remains PARTIAL.


## A5 section 5/6 service-actor consumer links — 22 December 2026

**DVA anchors:** s 1(1) “clerk of the court”, “sheriff” and “peace officer”; ss 5(3)(a), 6(5) and 13(1)(a).

Live-source inspection found that section 5's interim service packet and section 6's final-order administration recorded only an aggregate authorised-actor proposition. Section 6's compliance predicate did not even consume that aggregate field. The current official consolidation and Act 14 of 2021 confirm the operative actor alternatives and the section 13 service rule.

Implemented:
- DvaServiceActorDefinitionLink in DomesticViolence/WholeAct.lean, carrying the selected service event, all three possible actor qualifications and the court-identification condition for the peace-officer route.
- Section5InterimServiceDefinitionLink, explicitly connecting the typed section 13 service event to the same respondent-service event represented by the s 5 packet.
- Section6FinalOrderServiceDefinitionLink, preserving respondent and complainant service as distinct events and attaching a separate actor-qualification link to each.
- Corrected Section6FinalOrderAdministrationCompliant in DomesticViolence/FinalOrders.lean to require servedByClerkSheriffOrIdentifiedPeaceOfficer.

DomesticViolence/Verification.lean adds qualification projection regressions, rejects an unappointed sheriff, rejects a peace officer lacking court identification even where the CPA qualification is present, and proves that s 6 administration fails when the authorised-actor condition is false.

**Code commits:** 41b632d9799e9f1dd8c52cf8b978f0a8c9d852ae (s 6 actor condition); bd1a36bbc7967324b28f5298eaa10087b623ba2b (typed s 5/s 6 links); fabf7cbbc623cb5597c67b7ace2f31667f456106 (regressions).

**CI:** Lean formalisation run [51036752145](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/51036752145) completed successfully on exact code commit fabf7cbbc623cb5597c67b7ace2f31667f456106. The build, proof-hole scan, whitespace check, Lake resolution and executable model inventory all passed. Subsequent commits in this increment are documentation-only.

**Boundary:** A5 remains PARTIAL. This is not a formalisation of the external Magistrates' Courts, Sheriffs or Criminal Procedure Acts. Remaining A5 work includes paragraph-level defined-term use reconciliation, remaining unlinked consumers, incorporated-definition version intervals and historical versions. A1 remains OPEN; A3 section 6A commencement evidence remains outstanding; independent South African legal review remains a separate blocker.


## A5 section 3 peace-officer consumer links — 22 December 2026

**DVA anchors:** s 1(1) definition of “peace officer”; s 3(1)–(3).

The live use-disposition record and Lean module showed three section 3 uses of the defined peace-officer identity that were not connected to the section 1 predicate: discretionary arrest, mandatory arrest and the non-SAPS responding-officer assistance duty.

Added Section3ArrestDefinitionLink and Section3AssistanceDefinitionLink to DomesticViolence/WholeAct.lean. The discretionary and mandatory routes have separate linked predicates and qualification projections; neither threshold is merged or weakened. The assistance link preserves the existing responding and non-SAPS conditions. Each link explicitly ties the qualified identity to the officer in the relevant operative facts.

DomesticViolence/Verification.lean adds positive projections for all three statutory routes and negative cases in which the represented officer lacks the incorporated Criminal Procedure Act s 1 qualification.

**Code commits:** `38f39948444069ee211563927bd9c756dbed327a` (linked predicates) and `f1cbed0ae4274b75d3ecf99638adf85d371f1a98` (regressions). The first two exact-head attempts, runs [51037152692](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/51037152692) and [51037183834](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/51037183834), failed in `WholeAct.lean` because a duplicated ` /--` opened a nested documentation comment. Removed the duplicate in commit `477a4bde49641df934e74ec792cfab76c4f1e171`. **Exact-head verification:** Lean formalisation run [51037319113](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/51037319113) passed on that corrected commit: whitespace check, proof-hole scan, Lake resolution, full Lean build and executable model inventory.

**Boundary:** the Criminal Procedure Act is not formalised. Its peace-officer definition remains an externally evidenced qualification input. This increment does not close the full A5 consumer audit or the A1/A3/E2/legal-review blockers.

### Browser assistant — canonical provision provenance resolution (22 December 2026)

**Workstream:** browser-local legal assistant only. No Lean formalisation, statutory predicate or source-collation task was undertaken in this increment.

Implemented a canonical provision-detail resolver alongside (not inside) the compact search response:
- `assistant/browser/search-client.mjs` exposes `resolveProvision(provision_id)`, returning the exact immutable corpus provision, the source records referenced by its `source_ids`, and legal events for that provision.
- `assistant/search/provision_resolver.py` supplies the Python reference implementation.
- `assistant/contracts/provision-detail.schema.json` is a self-contained detail contract whose source/provision/event definitions are aligned with the canonical corpus schema.
- Browser and Python resolvers reject duplicate source/provision/event IDs and dangling instrument, source, legal-operation authority, provision, enacted-source or event-authority references. Unknown provision IDs fail explicitly.
- Tests assert exact text identity against the canonical corpus, source/event linkage, unknown IDs and corrupted provenance. The search response contract and ranking payload remain unchanged; no generated quotation, citation or URL is introduced.

**Code commits:** `0c0be18eb48d2663eacaad1f1e3070c453cac1dc` (browser resolver), `8972ed9f9eaf46eaea1a4831a9eaa90d839dbb7d` (Python resolver), `1ec59e624a1de084149441a57ab16ae447505065` (initial detail schema), `23367115920d98abfc92c4dd73abba77cdbc3d02` (Python tests), `bb67904e69dea6346acc106648f5adf0a4f0fa71` (browser tests), `693e8518a55c3471c3647a97809cf3bf5585e128` (self-contained schema), `cb521bfd3c9bb7daaa8ef1e1b1eb067a83e2e349` (schema conformance test), and `830e7f994221240c6d19a0302464398ab49292e8` (missing date definition correction).

**Verification history:** initial resolver CI [51038374709](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/51038374709) passed all test/build steps: 19 corpus tests, 20 Python search/resolver tests, 11 browser tests, six-request parity, benchmark, seed validation and deterministic double-build. A subsequent schema-conformance test exposed a missing local `$defs/date` dependency in the first self-contained schema revision; run [51038639250](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/51038639250) failed in the Python search/resolver suite (21 tests, one schema-reference error). Added the date definition in `830e7f994221240c6d19a0302464398ab49292e8`. **Corrected exact-head CI:** run [51038724325](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/51038724325) passed the corpus suite, Python search/resolver suite, browser suite, six-request parity, benchmark, seed validation and deterministic double-build. The corpus remains experimental, not independently reviewed and not currentness-certified.

**Documentation:** `assistant/README.md` now documents the detail resolver and contract; the browser-assistant implementation plan records provenance resolution as a Sprint 3 task/deliverable. This is not a UI integration or public-release milestone. The actual hosting/frontend integration point remains unselected, and the corpus has only three inserted provisions.


## A5 section 9 clerk-use reconciliation — 22 December 2026

**DVA anchors:** s 1(1) definition of “clerk of the court”; s 9(2) and s 9(4)(a). **Primary source:** Act 14 of 2021 s 15, GG 45824, printed pp. 50–52; effective 14 April 2023 under Proclamation R.117 of 2023. The section 9 exact collation is recorded in source/section-9-exact-gazette-collation.md.

The existing s 9 custody model represented record transmission but did not distinguish the court's direction to the clerk from the clerk's referral. The final-order model represented timeliness but omitted the prescribed-manner condition. Neither clerk action consumed the s 1 qualification.

Implemented in DomesticViolence/ProtectionOrders.lean:
- Section9CustodyFacts now separately represents the court's direction to refer the evidentiary record and the clerk's referral to the station commander. The paragraph (a) weapon branch requires both, while the other-weapon branch retains its distinct marking, court-determined custody period and court-order return rules.
- Section9FinalOrderFirearmReview now separately records timely notification and notification in the prescribed manner; both are required after a final protection order.

Implemented in DomesticViolence/WholeAct.lean:
- Section9CustodyClerkDefinitionLink connects the s 9(2) referral actor to ClerkQualification / IsDvaClerkOfCourt, conditionally for the paragraph (a) weapon class.
- Section9FinalOrderClerkDefinitionLink connects the s 9(4)(a) notifier to the same statutory qualification, conditionally on a final protection order.

DomesticViolence/Verification.lean adds qualification projections, an unappointed-referrer negative case, an assistant-clerk positive case, a boundary case for other weapons, a missing-prescribed-manner negative case, and a no-final-order boundary case.

**Code commits:** 6b45d465beaab1427b4bd4dd6c013e9bca6f6a3d (s 9(2)/9(4) duty detail); 6fc4b0dc7db7544400e8ce211c53981f680706ed (section 1 clerk links); 2612a5b80dde939d50f4d8947253a5340944e7b0 (regressions); 8ede00ef3653f2b9d4fdc83c1c3578dbce841fd0 (dependent-match proof correction).

**CI:** initial exact-head run [51038602339](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/51038602339) passed `lake build` and the proof-hole/whitespace/Lake checks but failed `lake exe dvaFormalisation` on the s 9 clerk qualification projection. The dependent-match proof was corrected in `8ede00ef3653f2b9d4fdc83c1c3578dbce841fd0`. Exact-head CI then passed in [run 51038885052](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/51038885052) on that correction commit: whitespace check, proof-hole scan, Lake resolution, full Lean build and executable model inventory all passed. Subsequent commits in this increment are documentation-only.

**Boundary:** this is limited to the DVA's s 9 clerk duties. It does not formalise the Firearms Control Act s 102, firearm-fitness decisions, SAPS instructions or the external appointment law for clerks. A5 remains PARTIAL; A1 source reconstruction, A3 s 6A commencement evidence, E2 currency and independent South African legal review remain separate open gates.


## A5 section 8(3) clerk-use reconciliation — 22 December 2026

**DVA anchors:** s 1(1) definition of “clerk of the court”; s 8(3). **Source boundary:** s 8(3) is retained text under Act 14 of 2021 s 14; the section 8 collation records subsections (2) and (3) as unamended. The section 8 amended version commenced 14 April 2023 under Proclamation R.117 of 2023; the retained s 8(3) text originates in the principal Act, which commenced 15 December 1999. See source/section-8-exact-gazette-collation.md.

The existing Section8ReplacementWarrantDuty model represented the prescribed affidavit, protective-need statement and alternative existing-warrant conditions, but its clerkIssuesFurtherWarrant proposition was not connected to the section 1 clerk qualification.

Added Section8ReplacementWarrantClerkDefinitionLink in DomesticViolence/WholeAct.lean. The linked predicate retains the existing statutory duty and conditionally requires the same warrant issuer to satisfy ClerkQualification / IsDvaClerkOfCourt only when the statutory trigger is met. DomesticViolence/Verification.lean adds a qualification projection, rejects an unappointed issuer, preserves the appointed assistant-clerk route on the lost/destroyed alternative, and confirms that no clerk gate is imposed when the prescribed affidavit trigger is absent.

**Code commits:** beb3afd10950f3a680280db18d419c7e07426c21 (linked predicate); 3dfefb00904531092db38c6a732a2645361632c5 (regressions). **CI:** exact-head Lean formalisation run [51039456107](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/51039456107) passed for code commit 3dfefb00904531092db38c6a732a2645361632c5. Whitespace, proof-hole scan, Lake resolution, full Lean build and executable model inventory all passed.

**Boundary:** this is limited to the DVA s 8(3) clerk-use connection. It does not formalise the Magistrates' Courts Act appointment rules, the external criminal process or the rest of s 8(4)–(6). A5 remains PARTIAL; A1/A2 source reconstruction, A3 s 6A commencement, E2 external currency and independent South African legal review remain separate open gates.


### Browser assistant — GitHub Pages hosting decision (22 December 2026)

**Workstream:** browser-local legal assistant only.

The hosting target is now fixed as GitHub Pages, using a static project site. The assistant application, canonical corpus and generated lexical index will be static assets; search and canonical provision resolution will execute in the visitor's browser. User queries are not sent to a backend. The repository's project-site path prefix is an explicit requirement: scripts, styles, navigation and corpus/index requests must not assume deployment at the domain root.

**Architecture/documentation changes:**
- Added `docs/assistant/GITHUB_PAGES_DEPLOYMENT.md`, recording the decision, project-path constraints, intended Actions deployment shape, permissions, artifact checks, public-data/trust boundaries and deployment acceptance criteria.
- Updated `assistant/README.md` to describe GitHub Pages as the hosting target and link to the decision.
- Updated `docs/BROWSER_BASED_LEGAL_ASSISTANT_IMPLEMENTATION_PLAN.md` to supersede the unresolved hosting-target finding and record the static deployment dependency.

**Deliberate non-implementation:** no Pages workflow or placeholder site was added. Repository inspection confirms that the assistant currently has a framework-neutral browser retrieval module and JSON assets/contracts, but no user-facing application entry point or static-site build output. A deployment workflow without a real application would publish an empty or misleading artifact. The Pages workflow will be added alongside the first actual static application build, with corpus integrity, Python, browser and cross-runtime parity checks as prerequisites.

**Security and release boundary:** Pages deployment is public. The static artifact must contain no secrets, visitor narratives or private case material. No analytics, telemetry, remote inference, accounts or server-side conversation storage are authorised by this decision. The current three-provision corpus remains experimental, not independently legally reviewed and not currentness-certified; public reliance remains blocked pending the independent legal/source-readiness gates.

**Next assistant engineering task:** implement the smallest real static application entry point around the existing browser search client and provision resolver, test its project-path asset resolution, then add the Pages artifact/deployment workflow. No frontend framework is selected by this decision.



### Browser assistant — static application and GitHub Pages pipeline (22 December 2026)

**Workstream:** browser-local legal assistant only.

**Implemented:**
- Added `assistant/site/index.html`, `styles.css` and `app.mjs`: a framework-free responsive interface with local search, result cards, exact provision views, linked official source records, legal-event chronology and record limitations.
- Search uses the existing browser-native client and its integrity/provenance validation. User queries are processed in the browser. The UI uses DOM text nodes/textContent for corpus-derived text rather than injecting corpus strings as HTML.
- Asset paths are relative to the deployed module and therefore preserve the GitHub Pages project-site prefix.
- Added `assistant/site/build_site.py`, which builds the corpus/index/manifest from the checked-out seed and schema, copies the application/client assets into a clean output directory and verifies the expected artifact set.
- Added `assistant/site/tests/test_build_site.py` to check artifact completeness, manifest provenance and absence of root-absolute asset paths.
- Added `.github/workflows/assistant-pages.yml`. It runs corpus integrity/build tests, Python search/resolver tests, static artifact tests, browser tests, complete cross-runtime parity, the labelled retrieval benchmark and seed validation before uploading and deploying the static artifact.
- Updated the assistant README, implementation plan and GitHub Pages decision document to reflect the implementation and outstanding deployment prerequisites.

**Implementation correction:** the first standalone builder revision imported the corpus builder as though its directory were on Python's import path. Corrected in `e881de7ca4934fb28ad83796c06dd79c1f5c190b` by explicitly adding the repository's corpus-builder directory before importing it. The artifact test exercises the builder; the Pages workflow is the authoritative clean-run check.

**Commits in this increment:** `68fdde24` (HTML shell), `6142a3e4` (styles), `9e2730bd` (browser UI), `40674a8b` (site builder), `73d328e1` (artifact tests), `8f7d91cd` (Pages workflow), `e881de7c` (builder import correction), `59ceac36` (README), `ce641625` (implementation plan), plus this deployment/progress documentation update.

**Deployment boundary:** the Pages workflow has been added but a live deployment is not yet claimed. Repository Settings → Pages must use GitHub Actions as the publishing source. The exact-head workflow result must be inspected before treating the artifact as deployable. Browser-level end-to-end testing under an HTTP project-path mount, accessibility/visual review and repository Pages configuration remain outstanding.

**Legal and privacy boundary:** the public artifact contains only the experimental corpus and application assets. It does not accept or store personal narratives, transmit queries, or use a backend, account system, analytics, telemetry or hosted inference. The corpus remains not independently legally reviewed and currentness uncertified. This implementation is a search-and-source interface, not a generative legal chatbot and not an operative-law release.



## A5 section 18A(3) / R.3282 directive 9 clerk-use reconciliation — 22 December 2026

**DVA anchors:** s 1(1) definition of “clerk of the court”; s 18A(3). **Delegated instrument anchor:** R.3282 of 2023, directive 9(1)–(2), Government Gazette 48419, 14 April 2023, printed pp. 8–9. The Act inserted s 18A by Act 14 of 2021 s 24; s 18A commenced on 14 April 2023 under Proclamation R.117 of 2023. Source records: `source/sections-18a-18b-exact-gazette-collation.md` and `source/section-18a-r3282-clerk-directives.md`.

**Gap found in live code:** `R3282DisciplinaryFacts` distinguished court manager, office manager, supervisor and clerk, and `R3282DisciplinaryConsequence` represented directive 9's misconduct and disciplinary-procedure consequence. However, the clerk role was only an enum label: it did not consume the DVA s 1 appointed-clerk / appointed-assistant-clerk qualification. The generic consequence example likewise did not test that identity boundary.

**Implementation:** added `R3282ClerkDisciplinaryDefinitionLink` and `R3282ClerkDisciplinaryDefinitionLinkedCompliant` in `DomesticViolence/ClerkDirectives.lean`. The wrapper preserves the existing directive 9 disciplinary consequence and conditionally requires that the same actor is a qualified DVA clerk when `role = .clerkOfCourt`. The same-person correspondence is an explicit proposition-valued evidence input. The link does not impose the clerk qualification on the separate court-manager, office-manager or supervisor branches.

**Regressions:** `DomesticViolence/Verification.lean` now proves the clerk qualification projection; rejects an unappointed person; preserves the appointed assistant-clerk alternative; and confirms the qualification gate does not leak into the supervisor role. Existing directive 9 consequence tests remain intact.

**Code commits:** `f665da5ede5bd6f5dce88c198a5a72c6e51e1f7c` (typed link); `f60009a1e60442c1f3d381ee99bd57646a553c0f` (regressions). **CI:** exact-head Lean formalisation run [51040302207](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/51040302207) passed for code commit `f60009a1e60442c1f3d381ee99bd57646a553c0f`. Whitespace, proof-hole scan, Lake resolution, full Lean build and executable model inventory all passed.

**Boundary:** this closes the identified section 1 clerk-identity consumer connection for R.3282 directive 9 only. It does not independently decide whether a person committed misconduct, whether disciplinary steps are adequate in a concrete case, or whether a sanction is lawful. It does not formalise the Public Service Regulations or Resolution 2 of 1999. U-015 remains open: Gazette publication does not prove the separate s 18A(2) prior-parliamentary-submission condition for R.3282 to take effect. A5 remains PARTIAL; A1/A2, A3 s 6A commencement, E2 currency and independent South African legal review remain separate gates.


**Pages pipeline hardening and verification follow-up (22 December 2026):**
- The first full pipeline run [51040097750](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/51040097750) passed every validation and artifact step, then failed at deployment with GitHub's explicit 404: Pages is not enabled for this repository. This is a repository Settings prerequisite, not a build failure.
- Follow-up CI exposed a test/build contract issue: the `.nojekyll` marker was correctly empty but was also included in the generic non-empty-file check. The test failed at the artifact gate before browser/parity work. Corrected by writing a newline to the marker, preserving its purpose while satisfying the artifact check.
- Added a fail-closed build guard: this preview builder refuses any corpus not in `experimental_seed`, with legal review not approved and currentness certification explicitly false. The workflow independently asserts the expected unreviewed/uncertified metadata.
- Added a project-prefix URL resolution assertion and required `.nojekyll` in the artifact test. Changed Pages concurrency to queue rather than cancel in-flight validation/deployment runs.
- Exact-head run [51040470561](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/51040470561), commit `7dd1c06e9805d0f4c5e5303ec42bf53daeff0326`, passed all validation and artifact steps: corpus tests, Python search/resolver tests, static site tests, browser tests, six-case cross-runtime parity, benchmark, seed validation, static build, provenance metadata checks and Pages artifact upload. At the time of this ledger update, the separate deploy job is queued; deployment success is not claimed.


**Final exact-head result for Pages pipeline (run [51040470561](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/51040470561), commit `7dd1c06e9805d0f4c5e5303ec42bf53daeff0326`):** validation/build job succeeded. Corpus integrity tests: 19 passed; Python search/resolver tests: 21 passed; static artifact tests: 2 passed; browser tests: 11 passed, 0 failed; cross-runtime parity: 6/6; seed validation: 3 sources, 3 provisions, 3 legal events; site artifact built with corpus version 0.1.0 and source revision matching the commit; all expected assets and manifest checks passed; Pages artifact upload succeeded. The deploy job then failed with HTTP 404 and GitHub's explicit instruction to enable Pages. Thus the implementation and artifact are validated, but no live Pages deployment exists yet. Required owner action: open repository Settings → Pages and select GitHub Actions as the build/deployment source, then rerun the workflow.


## A5 section 18A(1) Director-General issuer definition-use reconciliation — 22 December 2026

**DVA anchors:** s 1(1) definition of “Director-General”; s 18A(1)–(2). **Instrument anchor:** R.3282 of 2023, Government Gazette 48419, 14 April 2023. The official Justice-hosted Gazette PDF is recorded in `source/section-18a-r3282-clerk-directives.md`; the Act's inserted s 18A and commencement are recorded in `source/sections-18a-18b-exact-gazette-collation.md`.

**Gap found:** `R3282InstrumentStatus.issuedByDirectorGeneralJustice` represented the s 18A(1) issuer fact, but the office-holder was not linked to the section 1 Director-General definition. The issuer proposition and the legal qualification were therefore separate, unconnected facts.

**Implementation:** added `R3282IssuerDefinitionLink` and `R3282InstrumentIssuerDefinitionLinkedCompliant` in `DomesticViolence/ClerkDirectives.lean`. When the status asserts issuance by the Director-General, the linked predicate requires the same office-holder to satisfy `DirectorGeneralQualification` / `IsDvaDirectorGeneral`. Same-person correspondence remains an explicit evidence input. The existing Gazette publication and prior-parliamentary-submission requirements in `R3282MayTakeEffect` remain unchanged and distinct.

**Regression:** `DomesticViolence/Verification.lean` proves the qualification projection and rejects a represented issuer who does not hold the section 1 office.

**Code commits:** `294383332a72e655d5d4d624a672ddc6b3a5b694` (typed link); `1438832d55e781bf833d71ce5b0b2382ff78f1bc` (regression). **CI:** exact-head Lean formalisation run [51040846452](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/51040846452) passed for code commit `1438832d55e781bf833d71ce5b0b2382ff78f1bc`. Whitespace, proof-hole scan, Lake resolution, full Lean build and executable model inventory all passed.

**Boundary:** this connects the defined issuer identity only; it does not prove the incumbent office-holder at a historical date or independently verify the issue instrument's authority. U-015 remains open because Gazette publication does not establish prior parliamentary submission under s 18A(2). A5 remains PARTIAL; A1/A2, A3 s 6A commencement, E2 currency and independent South African legal review remain separate gates.


## A5 section 1 Minister → section 2A(1) designation issuer — 22 December 2026

**DVA anchors:** s 1(1) definition of “Minister”; s 2A(1), inserted by Act 14 of 2021 ss 2 and 4. **Source:** Government Gazette 45824, 28 January 2022, printed pp. 14 (Minister definition) and 18 (s 2A(1)); section 2A commenced 14 April 2023 under Proclamation R.117 of 2023, GG 48419. Official sources: https://www.justice.gov.za/legislation/acts/2021-014.pdf and https://www.justice.gov.za/legislation/notices/2023/20230414-gg48419rg11571proc117-DVAA-Commencement.pdf.

**Gap:** `MinisterQualification` / `IsDvaMinister` existed, and `FunctionaryQualification` already represented the two s 2A(1) Gazette-designation routes. However, no typed consumer connected the defined Minister to the issuer of the notice, or connected the designation to the effective-dated ministerial portfolio.

**Implementation:** `DomesticViolence/WholeAct.lean` adds `Section2AOtherPersonNotOtherwiseEnumerated` and `Section2AMinisterialDesignationDefinitionLink`. The linked predicate requires the section 1 Minister qualification; a designation date on/after s 2A commencement; portfolio agreement with `ministerResponsibleOn`; Gazette notice and issuer facts; same-Minister and same-designated-person correspondence; and coherence between each statutory designation alternative and the corresponding `FunctionaryQualification` field. It preserves the distinction between a person belonging to a designated class/category and a person employed by a designated class/category of entities. The “other person” condition excludes the directly enumerated s 1(a) functionary routes from being relabelled as s 1(b) designees. A theorem projects a valid linked designation to `IsFunctionary`.

**Regressions:** `DomesticViolence/Verification.lean` includes both positive designation routes, the functionary projection, and negative/boundary cases for non-Minister, pre-commencement date, directly enumerated person, missing same-person correspondence and missing Gazette publication.

**Evidence boundary:** the existing bounded official-index search in `source/delegated-instrument-register-2026-12-19.md` did not locate a distinct s 2A(1) designation notice. This is not proof that no notice exists. The model formalises the statutory proof obligations only; it does not invent or instantiate a real designation or its class scope. No delegated instrument content was expanded.

**Code commit:** `f65b8c4600791b33176727c8120deab721062064`. **CI:** exact-head Lean run [51043351530](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/51043351530) passed: whitespace check, proof-hole scan, Lake resolution, full Lean build and executable model inventory. This final run includes the additional negative Gazette-publication regression. Earlier attempts exposed and corrected (i) the nested disjunction projection in `WholeAct.lean` (runs 51041913066 and 51041942631), and (ii) the concrete pre-commencement regression proof (runs 51042084833, 51042289771 and 51042576922). The final run is on the corrected code commit and includes all regression examples. A5 remains PARTIAL; A1/A2, A3 section 6A commencement, external-definition version intervals and independent South African legal review remain separate gates.


### Browser assistant preview usability correction — superseded 22 December 2026

The earlier usability correction documented the three-provision preview and its explicit coverage warning. That interim state was superseded by the full-Act corpus integration recorded immediately above. The legal-governance warning remains, but the default assistant corpus now contains 37 searchable units. Do not use the historical three-provision description as the current product scope.


**Expanded retrieval verification — 22 December 2026:** the labelled regression set now contains ten cases spanning exact references to ss 1, 2A, 2B, 3A, 4, 6A and 18B, Schedule retrieval, private-residence lexical retrieval and an unrelated-domain negative. This exposed that exact-reference matching had only worked reliably for the initial inserted sections. Python and browser search now normalise a section label and compare it against the provision-path label, supporting ordinary numeric and alphanumeric section identifiers without matching incidental references in body text. Exact-head Assistant corpus validation run [51047112273](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/51047112273) passed: corpus integrity/deterministic build, Python search and resolver tests, browser-native tests, complete cross-runtime response parity, ten-case benchmark, seed validation and two byte-identical builds. The Pages deployment workflow for the same head remains separate and must succeed before claiming the public site has been updated.


**Pages deployment completed — 22 December 2026:** exact-head Pages workflow [51047112168](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/51047112168) completed successfully. Both validation/build and deploy jobs passed. The uploaded artifact was built from source revision `7ffb5f93761cba897a3eb07e8a60a1298a0672fb`, corpus version `0.2.0`, 37 provisions, manifest SHA-256 `7b6887a3e6a895980b3edc480223aa479f29a554c4af9dda29e4257c18b3c030`. Published URL: https://zharia.github.io/legal-za-domestic-violence-act/ . The Pages deployment action reported success; a separate live browser fetch was not available in this verification environment, so no claim of visual/browser smoke testing is made.

The same exact-head run validated 4 source records, 37 provision units and 3 legal events. The ten-case labelled fixture produced Recall@1 1.0 and MRR 1.0 across nine positive cases, with false-positive rate 0.0 on its single unrelated-domain negative. These figures describe only this small regression fixture; they are not a general search-quality evaluation.


## Browser-local retrieval and SLM increment — 22 December 2026

**Scope:** search quality and optional browser-local small-language-model functionality only. The redesigned editorial layout and statutory corpus content were not changed.

**Repository baseline:** main HEAD before this increment was `68c8f537a36fa2846d196cc704a5ce4565dbdfab`. The existing assistant had a deterministic lexical search client and provision resolver, but no SLM runtime, no inference path and no answer-generation interface.

**Search changes:** replaced raw field-weighted term frequency with an explainable BM25F-style scorer in both Python and browser JavaScript. Heading, provision-path and body fields use distinct boosts; inverse document frequency and field-length normalisation reduce boilerplate and long-document dominance. Exact statutory section references and exact headings remain explicit ranking signals. The section-reference parser now requires a statutory marker (`section`, `s`, `ss`, or `§`) or a query consisting solely of a section identifier. This prevents incidental numerals such as “within 2 days” from receiving a false exact-section boost. Python and browser ranking implementations remain subject to complete response-parity tests.

**SLM changes:** added an opt-in browser-local Transformers.js adapter using the ONNX-compatible Qwen2.5-0.5B-Instruct model with WebGPU and 4-bit quantisation. The user explicitly invokes it after deterministic retrieval; it receives up to four exact provision records and their available provenance/status metadata. It emits a structured research draft and provision-ID citations. The adapter rejects malformed output, unprovided citation IDs and answers without citations unless it explicitly reports insufficient evidence. The SLM cannot alter corpus text, legal status, temporal metadata or source records. Search remains available if WebGPU/model loading is unavailable. Model weights are fetched and cached externally; prompts and passages are processed in-browser, not sent to a hosted inference endpoint.

**Files:** `assistant/search/search_engine.py`; `assistant/browser/search-client.mjs`; corresponding Python/browser tests; new `assistant/slm/browser-slm.mjs` and mocked-runtime tests; `assistant/site/app.mjs`, `index.html`, `styles.css`; static-site builder/tests; both assistant workflows; `assistant/README.md`.

**Verification boundary:** the SLM tests validate prompt construction, response shape, citation allow-listing and runtime configuration using a mocked pipeline. They do not validate the quality or legal correctness of generated answers. The existing ten-case retrieval fixture remains too small for meaningful relevance claims; benchmark expansion and a separate adversarial SLM answer-quality set remain open. A successful build/deployment is not a legal review, currentness certification or validation of model outputs.


**Exact-head verification and deployment — 22 December 2026:** search/SLM implementation commit `24fe79764dd7cd4e6a93e47a0f9539c6cf2660aa` passed Assistant corpus validation run [51137445402](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/51137445402): 19 corpus tests, 24 Python search/resolver tests, 14 browser search-client tests, four mocked-runtime SLM tests, eight complete Python/JavaScript response-parity requests, the ten-case retrieval benchmark (Recall@1 1.0, MRR 1.0, false-positive rate 0.0 on the single negative), seed validation and deterministic double-build. The Pages workflow initially failed its static-site assertion because the first interface wiring commit did not yet include the SLM import/handler in the application module; this was corrected in `b63e63a19101a84c23f70ac960debb38643100d8`. Exact-head Pages run [51137660997](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/51137660997) then passed the static-site tests, browser and SLM tests, eight-request parity check, benchmark, artifact build/verification, upload and deployment. Public deployment: https://zharia.github.io/legal-za-domestic-violence-act/ .

**Remaining SLM/search quality boundary:** the CI SLM tests use a mocked inference pipeline; they verify prompt construction, structured output and citation allow-listing, not actual generated answer quality or hardware/browser compatibility. The Qwen 0.5B model has not yet undergone an in-browser smoke test, domain-specific evaluation, or adversarial legal-answer review. BM25F has passed the current small regression fixture but has not yet been tuned against a large independently labelled relevance dataset. The next engineering increment should add a larger query/answer evaluation set and actual WebGPU browser smoke tests before considering any production reliance.


## SLM-assisted candidate re-ranking — 22 December 2026

The optional local SLM path now performs two bounded operations after the user invokes it: (1) re-rank up to twenty deterministic BM25F candidates by relevance to the user's question, with an exact-permutation allow-list so it cannot invent, omit or duplicate provision IDs; and (2) draft an answer from the top four re-ranked, exact provision records. The UI now labels the action “Refine and summarise locally” and states that the re-ranker is constrained to the lexical candidate pool. The underlying BM25F scores and explanations remain available; the SLM changes candidate order only and cannot expand the corpus or establish legal effect. Mocked-runtime regressions cover the re-rank prompt, exact candidate permutation and integrated model method. Actual model ranking quality remains unverified until browser/WebGPU smoke testing and a labelled relevance evaluation are completed.


**Temporal and stale-query safeguards — 22 December 2026:** the SLM answer prompt now receives the historical `as_of` date selected in deterministic search and is explicitly instructed not to infer applicability where temporal boundaries are unknown. The interface disables the SLM action whenever the query or historical date differs from the search that produced the current candidate set, and locks query/date/search controls while re-ranking and drafting are in progress. Mocked-runtime tests cover the date context and reject malformed date strings. This reduces stale-evidence and temporal-context errors; it does not validate legal applicability or model factual accuracy.


**Inference-device fallback — 22 December 2026:** SLM initialisation now prefers WebGPU but falls back to the Transformers.js browser WASM/CPU backend when WebGPU is unavailable. Both paths use the same quantised model and strict answer/citation contract. Mocked-runtime coverage verifies both device selections. CPU fallback is expected to be slower; actual performance and browser/device compatibility remain unmeasured.


**Final exact-head verification — 22 December 2026:** latest code commit `91ec005e3c196750c912f24dd75e919b44710234`. Assistant corpus validation [51139399660](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/51139399660) passed: corpus 19/19, Python search/resolver 24/24, browser search 14/14, browser-local SLM 5/5, eight cross-runtime parity requests, and the ten-case retrieval fixture (9 positive / 1 negative; Recall@1 1.0, MRR 1.0, false-positive rate 0.0). Pages workflow [51139399821](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/51139399821) passed static-site validation, SLM/browser tests, parity, benchmark, artifact construction and provenance checks, then deployed successfully. The deployed site remains https://zharia.github.io/legal-za-domestic-violence-act/ .

**Explicit limitations:** no actual in-browser model download/inference smoke test was run in this environment. The SLM regression suite uses a mocked Transformers.js pipeline. The SLM re-ranker is limited to the lexical top-20 candidate pool; it is not vector/embedding retrieval and cannot recover a relevant provision that BM25F did not return. The benchmark is a ten-case regression fixture, not a general relevance study. The model is not fine-tuned or legally validated for South African statutory research. The corpus remains experimental, based substantially on a secondary comparison transcription, and is not currentness-certified or independently legally reviewed.


## Assistant knowledge-build pipeline milestone — 22 December 2026

The assistant retrieval work is now tracked as a multi-phase knowledge-build pipeline rather than a browser-only search enhancement. The milestone specification is [docs/assistant/KNOWLEDGE_BUILD_PIPELINE.md](assistant/KNOWLEDGE_BUILD_PIPELINE.md). It records the current verified baseline and defines four implementation phases: (1) reproducible, content-addressed lexical bundle; (2) benchmarked semantic retrieval and structure-aware embeddings; (3) provenance-bearing derived legal knowledge; and (4) incremental generation plus browser caching. It also defines GitHub Actions responsibilities, artefact/cache distinctions, manifest compatibility and integrity requirements, release promotion gates, and legal-status invariants.

**Baseline audit:** the repository already generates deterministic corpus, inverted lexical index and SHA-256 manifest; the browser validates corpus/index compatibility and reconstructs the lexical posting projection; CI validates, double-builds, checks Python/browser parity and deploys static Pages assets. MiniSearch 7.2.0 is currently a CI-only experiment, not a deployed index or production dependency. Therefore the milestone does not falsely classify existing capabilities as unimplemented, nor does it claim semantic embeddings or derived knowledge graphs exist.

**Next implementation tranche:** Phase 1: content-addressed immutable lexical assets, manifest-declared asset paths/checksums/compatibility, browser manifest-first loading, optional serialised MiniSearch experimental asset, corruption/compatibility tests, and verified Pages publication. BM25F remains the production fallback. Semantic embeddings, knowledge graphs and incremental browser caches remain explicitly deferred until their prerequisites and acceptance criteria are met.


### Phase 1 lexical bundle implementation — 22 December 2026

Implemented the first production-delivery tranche of the assistant knowledge-build milestone in [docs/assistant/KNOWLEDGE_BUILD_PIPELINE.md](assistant/KNOWLEDGE_BUILD_PIPELINE.md).

- The corpus builder now emits content-addressed immutable corpus and BM25F index assets under `releases/<corpus-sha256>/`, retaining compatibility-path copies during migration.
- Manifest version 1.1.0 records asset paths, media types, SHA-256 checksums, byte lengths, corpus versions, index format and analyser metadata, plus the release identifier.
- Added the JSON Schema contract at `assistant/contracts/knowledge-manifest.schema.json`.
- Browser loading is now manifest-first: it rejects unsupported versions and unsafe paths, verifies asset size and checksum, checks corpus-version consistency, and then runs the existing full structural/provenance validation.
- Added tests for manifest schema conformance, deterministic release IDs, immutable output copies, browser asset resolution, checksum tampering and Pages artifact inclusion.
- Production retrieval remains BM25F. MiniSearch remains a CI-only experiment; no semantic embeddings, vector store, knowledge graph or browser IndexedDB cache is claimed as implemented.

**Verification:** exact-head Assistant corpus validation passed in [run 51147372665](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/51147372665): corpus suite 20 tests; search/resolver suite 24 tests; browser and SLM suites; MiniSearch evaluation; Python/JavaScript parity; retrieval benchmark; seed validation; and deterministic double-build. Exact-head Pages validation and deployment passed in [run 51147372663](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/51147372663). The deployed artifact includes the immutable manifest-addressed corpus and index assets.

**Remaining Phase 1 work:** add a pre-generated serialised MiniSearch asset as an explicitly experimental bundle component; broaden independently labelled relevance and adversarial fixtures; and, if useful, separate validation/build from deployment with an explicit Actions artifact hand-off. Phase 2 embeddings remain gated on model/language/quality benchmarking. The corpus remains experimental, not independently legally reviewed and not currentness-certified.
## A5 section 6(6)(a) clerk qualification link — 22 December 2026

**DVA anchors:** s 1(1) definition of “clerk of the court”; s 6(6)(a). **Source:** Act 14 of 2021 s 11, amending DVA s 6, Government Gazette 45824, printed pp. 40–42; commencement of s 6 on 14 April 2023 under Proclamation R.117 of 2023. The source collation and section 6 model remain the controlling text/model records.

**Gap:** section 6 final-order administration already represented the clerk's immediate forwarding duty, separately from service on the respondent and complainant. However, the section 1 appointed-clerk / appointed-assistant-clerk qualification was not explicitly tied to the actor performing that forwarding.

**Implementation:** added Section6ClerkForwardingDefinitionLink and Section6ClerkForwardingDefinitionLinkedCompliant in DomesticViolence/WholeAct.lean. The link requires IsDvaClerkOfCourt, the existing section 6 final-order administration compliance, and explicit same-qualified-clerk correspondence when a final order has issued. Projection theorems expose the qualification and the linked forwarding obligation.

**Regressions:** added positive qualification and forwarding projections plus a negative case showing that an unqualified person cannot satisfy the linked clerk duty.

**Scope boundary:** this is only the s 6(6)(a) clerk-forwarding link. It does not collapse forwarding into party service, and deliberately does not connect s 6(6)(b) repository capture to section 6A commencement. No external Sheriffs Act, Criminal Procedure Act or Magistrates' Courts Act rules were added.

**Code commits:** fd974158363066e70d7713119f77bc79ca8e3c10 (typed link); 4777ab04d424b1be31742dd87a19ec9a942c2eb9 (regressions). Exact-head Lean formalisation CI passed in [run 51149419866](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/51149419866) for code commit 4777ab04d424b1be31742dd87a19ec9a942c2eb9. Whitespace, proof-hole scan, Lake resolution, full Lean build and executable model inventory all passed. A5 remains PARTIAL; A1/A2 source reconstruction, A3 section 6A commencement and independent South African legal review remain open.


## Assistant knowledge bundle — MiniSearch asset and expanded retrieval evaluation (22 December 2026)

Implemented the next Phase 1 tranche described in [docs/assistant/KNOWLEDGE_BUILD_PIPELINE.md](assistant/KNOWLEDGE_BUILD_PIPELINE.md).

- Added `assistant/search/build_minisearch_asset.mjs` to generate a deterministic MiniSearch 7.2.0 serialised index from the same canonical corpus build as BM25F.
- Manifest advanced to 1.2.0. Its optional `experimental_minisearch` descriptor records content-addressed path, SHA-256, byte length, corpus version, engine/package version, configuration hash and explicit non-production status.
- Pages CI now installs the pinned dependency, generates the serialised asset twice and byte-compares outputs, packages it under the immutable corpus release directory, then validates its manifest descriptor, hash, size, engine version and corpus version before uploading the Pages artifact.
- Browser loader accepts manifest 1.2.0 but does not load or execute the experimental MiniSearch asset. BM25F remains the sole production retrieval path.
- Added static-site tests for optional asset packaging and corpus-version mismatch rejection.
- Expanded the MiniSearch fixture from 10 to 25 cases, covering statutory references, provision headings, fuzzy/prefix input, temporal exclusions and negative-domain queries.

**Evaluation evidence:** corpus workflow [run 51149354347](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/51149354347) passed. On the 25-case fixture (21 positive retrieval cases, 3 negative cases and 2 temporal checks), BM25F Recall@1/Recall@5/MRR was 0.8571/0.8571/0.8571; MiniSearch exact matched that baseline; prefix achieved 0.9048; fuzzy achieved 0.9524; prefix+fuzzy achieved 1.0000. All four MiniSearch configurations had 0 false positives in the refined fixture and passed temporal exclusion. The serialised index was 77,832 bytes for 37 provisions. These are targeted hand-labelled engineering results, not independent legal relevance validation or evidence sufficient to promote MiniSearch into production.

**Deployment:** Pages validation on the same implementation revision passed corpus, search, site, browser, SLM, parity, benchmark, deterministic asset-build and manifest-integrity stages. Pages validation and deployment both passed on implementation commit `82eeb5dad5183341ddfd357e4fd9e032fa506b7d` in [run 51149354426](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/51149354426). The manifest-addressed MiniSearch asset was verified before Pages publication.

**Workflow decision:** the existing `actions/upload-pages-artifact` / `actions/deploy-pages` two-job hand-off already fulfils the workflow-artifact requirement. A redundant generic artifact transfer has not been added.


### MiniSearch serialisation round-trip verification — 22 December 2026

Added a build-time round-trip check: the generated MiniSearch JSON is reloaded with the same index options and must report all 37 documents and return a real search hit before the asset is emitted. This verifies actual reusability, not merely JSON serialisability. The exact-head corpus workflow passed in [run 51150616463](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/51150616463), including the round-trip, deterministic double-generation and expanded retrieval evaluation. Results remained BM25F Recall@1/Recall@5/MRR 0.8571; MiniSearch exact 0.8571, prefix 0.9048, fuzzy 0.9524 and prefix+fuzzy 1.0000; all tested configurations had zero false positives and passed the temporal exclusion checks. The 77,832-byte experimental index remains non-production. The round-trip-hardened implementation commit `07811429a70c0167c142150543eb94fc2359d459` was successfully validated and deployed in [Pages run 51150616578](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/51150616578); both validation and deployment jobs passed.


## A5 section 1 Minister → section 18A(2) R.3282 parliamentary submitter — 22 December 2026

**DVA anchors:** s 1(1) definition of “Minister”; s 18A(2); related but distinct s 19A(1)(a) submission-period regime. **Source:** Act 14 of 2021 s 24, GG 45824, 28 January 2022, printed p. 58; consolidated DVA s 18A text. Official sources: https://www.gov.za/sites/default/files/gcis_document/202203/45824gen788.pdf and https://www.justice.gov.za/legislation/acts/1998-116.pdf.

**Review finding:** the existing R.3282 status model required a pre-effect parliamentary-submission fact but did not represent the statutory actor who must perform it. It also treated a generic submission fact as sufficient for the effect gate. Section 18A(2) expressly assigns that submission to the Minister.

**Implementation:** DomesticViolence/ClerkDirectives.lean adds submittedByMinister to R3282InstrumentStatus; R3282MayTakeEffect now requires both submission before effect and submission by the Minister. R3282MinisterialSubmissionDefinitionLink ties the represented submitting Minister to MinisterQualification / IsDvaMinister and explicit same-person correspondence.

**Regressions:** DomesticViolence/Verification.lean projects the section 1 Minister qualification, rejects an effect gate with no Ministerial submission, and rejects an unqualified submitting office-holder. Existing issuer, Gazette and pre-effect requirements remain separate.

**Evidence boundary:** no actual parliamentary tabling/submission is asserted. Gazette publication on 14 April 2023 does not prove prior submission. Section 19A(1)(a)'s 12-month submission period and s 19A(1)(b)'s failure-report duty are separate statutory questions; this increment does not decide whether either was met. No effective date is inferred.

**Code commits:** 6bf0e9ec533c69a9dba1dd03f5c9884d23151297 (model); 93832f660a55466d6739cea3b496e7de80f05606 (regressions). Exact-head Lean CI is being checked for the regression commit.


### A5 — Section 19A(1)(b) Director-General identity consumer link (22 December 2026)

The existing section 19A temporal model was reviewed against the enacted subsection and the source status record. This increment connects the section 18A reporting office to the section 1 “Director-General” definition through `Section19A18AReportingDefinitionLink` and `Section19A18AReportingDefinitionLinkedCompliant` in `DomesticViolence/Sanctions.lean`. The link preserves the conditional initial failure-report duty and requires explicit same-office-holder correspondence plus the statutory Director-General qualification; an office label alone is not treated as proof of identity.

`Verification.lean` adds regressions for the source-anchored 25 January 2023 submission deadline, the pre-end-of-February reporting boundary, the six directive-reporting offices, the section 18A responsibility allocation, the Director-General identity projection, rejection of an unqualified actor, and the separation between late instrument validity and the earlier failure-report duty.

The exact-head workflow for the code/test commits is being checked. The preceding section 18A workflow exposed an outdated positive fixture: it supplied pre-effect submission but omitted the newly required Ministerial-submitter premise. That fixture has now been corrected; no statutory model rule was relaxed.

**Boundary:** this is an identity/consumer-link increment, not proof that the Justice DG missed the deadline or filed/did not file a report. The existing parliamentary evidence audit remains bounded; no breach is inferred from questions or from failure to locate a record. C6 remains open pending primary submission/report records and any Parliament-determined subsequent reporting intervals. A5 remains partial.


## Assistant search — independent legal-query evaluation substrate (22 December 2026)

Added a 24-case draft query pool at `assistant/search/legal-query-annotation-pool.json`, covering English paraphrases, Afrikaans and isiZulu paraphrases, ambiguous references, adversarial negatives and temporal questions. The prompts are explicitly unadjudicated: no expected provision IDs or gold relevance labels are assigned. Added `docs/assistant/LEGAL_QUERY_EVALUATION.md` defining blind dual review, graded provision-level relevance, third-reviewer adjudication, multilingual review, temporal assessment, leakage controls, held-out evaluation and promotion gates. Added `assistant/search/validate_annotation_pool.py` and wired it into Assistant corpus CI as a structural check only. This closes the evaluation-protocol and query-pool preparation task, not the independent annotation task. No embeddings are selected or promoted; model comparison waits for a frozen adjudicated set. BM25F remains the production search path and MiniSearch remains experimental.


### A5 — Section 19A(1)(b) continuing-report consumer and parliamentary evidence search (22 December 2026)

**Model refinement:** Section19A18AReportingDefinitionLinkedCompliant now requires both the conditional initial failure report and Section19AContinuingReportsCompliant. The section 18A reporting link therefore cannot be treated as complete merely because an initial failure report was filed: where Parliament determines later intervals, reports at each such interval remain required. Added section19a_18a_reporting_link_preserves_continuing_reports and verification cases for the positive projection and rejection of a missing continuing report after intervals have been determined.

**Evidence audit:** added source/section-19a-parliamentary-record-search-2026-12-22.md. Confirmed the official Act insertion of s 19A, the official Justice Gazette index entry for R. 3282, and the Justice-hosted directive PDF. A bounded search of publicly indexed Parliament/Justice sources did not locate a primary parliamentary tabling/submission record for R. 3282, the actual submission date, an initial s 19A(1)(b) failure report, or a parliamentary determination of later reporting intervals. This is not proof that the records do not exist and does not establish that the statutory failure trigger occurred.

**Legal/evidence boundary:** s 18A(2) Ministerial pre-effect submission remains distinct from s 19A(1)(a)'s 12-month deadline. Gazette publication is not evidence of parliamentary submission. No breach, compliance, or invalidity finding is made. C6 remains open; A5 remains partial.

**Code commits:** d0a775158490f6f16c5a1c2799e952293cef037c (continuing-report requirement); 5a02f1cf723cfe67535455379d1306d9c219e090 (regressions). Exact-head workflow is being checked.


### A5 — Section 19A(2) Ministerial regulation-reporting link (22 December 2026)

Extended the section 19A(2) regulation model to represent subsequent reports at intervals determined by Parliament. Where a regulation is necessary or required for proper implementation/administration and the 12-month submission deadline is missed, compliance now requires the initial failure-and-reasons report and, conditionally, each subsequent report at Parliament-determined intervals. Added Section19ARegulationReportingDefinitionLink and Section19ARegulationReportingDefinitionLinkedCompliant, connecting the responsible Minister to MinisterQualification / IsDvaMinister with explicit same-person correspondence.

Verification adds positive Minister qualification projection and negative cases rejecting an unqualified Minister and omission of a continuing report after intervals are determined. The scope condition is retained: section 19A(2) does not require every regulation-making power to be exercised; the duty concerns regulations necessary or required for proper implementation and administration.

Code commits: 6afff86d3672b3a0440655ac84d6fadbf409c32d (model); 98b01560b63ea296e114cde20663bdd11e8a8c2b (regressions). Exact-head workflow pending.


## Section 19A(2) regulation-reporting projection correction — 22 December 2026

The exact-head workflow for the first s 19A(2) Ministerial reporting implementation compiled the core library but exposed a defective theorem projection in `Sanctions.lean`: the scope-conditioned theorem discarded the continuing-report conjunct when stating its result. The compliance predicate itself already required the initial failure-and-reasons report and, where Parliament determines intervals, reports at those intervals. The theorem now exposes that complete disjunction/conjunction without weakening the predicate. A verification regression asserts that the projection retains the full statutory condition. The corrected code and regression are committed; the new exact-head CI result is pending. No claim of successful model-inventory execution is made until that run completes.

The five s 18B departmental Director-General routes remain separately enumerated. They are not linked to the Act's defined term “Director-General”, which expressly means the Director-General: Justice and Constitutional Development; reusing that qualification for the five departmental office-holders would be a category error. A distinct departmental-office qualification model is the next suitable tranche.


## Section 19A(1)(b) — section 18B departmental reporting actors — 22 December 2026

Added a separate qualification model for the five departmental Directors-General named in s 18B: Health; Social Development; Basic Education; Higher Education and Training; and Communications and Digital Technologies. The new `Section19A18BReportingDefinitionLink` ties the selected reporting office to its corresponding departmental qualification, requires same-office-holder correspondence, and retains both the conditional initial failure-and-reasons report and subsequent reports at intervals determined by Parliament. Positive Health-route and negative cross-department substitution regressions were added.

This is intentionally distinct from `DirectorGeneralQualification` / `IsDvaDirectorGeneral`: the Act's section 1 defined term “Director-General” means the Director-General: Justice and Constitutional Development, whereas s 18B names five other departmental office-holders. Applying the Justice-only definition to those five would be incorrect. The statutory text is in Act 14 of 2021, s 24 (inserting ss 18A–18B) and s 25 (inserting s 19A), GG 45824. The exact-head CI for this new tranche is pending.


## Assistant search — blind annotation packet tooling (22 December 2026)

Advanced the independent legal-query evaluation work from a draft prompt pool to a reproducible reviewer hand-off:

- Added `assistant/search/prepare_annotation_packet.py`. It generates reviewer-specific packets from the frozen 24-case pool, with deterministic but distinct case ordering, opaque case identifiers, per-query SHA-256 hashes and a source-pool hash. The opaque identifiers prevent the source case IDs from disclosing query strata. The packet deliberately excludes query strata, expected provisions, search rankings and system-generated relevance suggestions.
- Added completed-packet validation against the frozen pool. It checks exact case coverage and unchanged query text/language, reviewer pseudonym and qualification/role, ISO review date, language competence for Afrikaans/isiZulu cases, explicit reviewed-query text/status/hash fields, temporal as-of/version fields, relevance grades, rationales and source locators.
- Added `assistant/search/tests/test_annotation_packets.py` covering reproducibility, distinct reviewer order, absence of labels/rankings and validation failures.
- Added `docs/assistant/ANNOTATION_REVIEWER_GUIDE.md` with separate packet generation, blind-review rules, secure handling, grade definitions, temporal review, validation and third-reviewer adjudication.
- Updated `docs/assistant/LEGAL_QUERY_EVALUATION.md` to record the operational workflow and its limits.

**CI boundary:** the existing Assistant corpus workflow runs `python -m unittest discover -s assistant/search/tests -v`, so the new tests enter the established validation gate. The draft-pool structural check remains separate. The final annotation-tooling test tranche passed in Assistant corpus validation run [51155281451](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/51155281451), including the new packet tests and existing search regression suite. No completed reviewer packets, legal labels or adjudications were fabricated or committed. The independent legal-review dependency therefore remains open; semantic-model benchmarking remains deferred. BM25F remains production-authoritative and MiniSearch experimental.

**Next external dependency:** obtain two independent completed packets, validate both, adjudicate disagreements through a third suitably qualified South African legal reviewer, then freeze a versioned gold release before model comparison.


The first correction run also identified one earlier verification example that still expected the narrower pre-correction theorem result. That regression was updated to assert the full result, including the conditional later-interval reports. The corrected verification is committed; the current main-head workflow is run [51154761999](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/51154761999), still in progress at the time of this update.


## Section 18B departmental reporting-office regression correction — 22 December 2026

The first exact-head executable inventory after introducing the five departmental reporting-office qualification mappings failed in `DomesticViolence.Verification`: three mapping examples used shorthand constructor names that do not exist in the `Section19AReportingOffice` type. The production mapping in `Sanctions.lean` was correct. The verification examples now use the exact five constructors (`directorGeneralHealth18B`, `directorGeneralSocialDevelopment18B`, `directorGeneralBasicEducation18B`, `directorGeneralHigherEducation18B`, and `directorGeneralCommunications18B`). Added a positive conjunction regression showing all five routes accept their corresponding qualifications. The prior run's formalisation build passed; its executable inventory failed on these three test-name errors. A fresh exact-head workflow is required before this tranche can be called green.


### End-to-end Section 18B route fixtures — 22 December 2026

Expanded the verification suite beyond constructor-level mapping checks. A reusable fully qualified fixture now drives five independent end-to-end compliance examples, one for each Section 18B departmental Director-General reporting office. Each example exercises the same initial failure-report and Parliament-determined continuing-report conditions through `Section19A18BReportingDefinitionLinkedCompliant`. The existing cross-department substitution negative case remains. This closes the previously listed coverage gap in the test source; acceptance still depends on the exact-head workflow completing both the Lean build and executable model inventory.


## Legal assistant — pre-annotation engineering and UI/UX acceptance (22 December 2026)

Advanced the static research UI from source-level/static-artifact checks to real-browser acceptance:

- Added `assistant/site/tests/browser-acceptance.mjs`, a Playwright/Chromium end-to-end suite against the exact built Pages artifact.
- The suite verifies 37-unit corpus startup, desktop rendering, exact section search, canonical provision text/source navigation, offline search after initial asset load, no-results recovery, historical filtering, mobile layout, keyboard navigation and graceful failure of the optional local SLM runtime.
- Added axe-core WCAG 2.1 A/AA scans for desktop landing, desktop result/detail and mobile detail states.
- Added checks that the deterministic search path emits no third-party requests and no uncaught browser exceptions or unexpected console errors.
- Added screenshot and JSON-report artefact upload, including on failure. The artefact is retained for 14 days.
- Pinned the Pages browser job to Ubuntu 24.04 after `ubuntu-latest` moved to Ubuntu 26.04, which the pinned Playwright version did not support.
- Improved muted text, editorial accent and focus-indicator contrast in `assistant/site/styles.css`.
- Added `docs/assistant/ENGINEERING_UX_ACCEPTANCE.md` with the automated gate, performance-baseline policy, manual walkthrough and defect severity scheme.

**Verification:** Pages workflow [51157498389](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/51157498389) completed successfully, including deployment. All eight Chromium end-to-end checks passed. axe-core reported zero WCAG 2.1 A/AA violations in the three scanned UI states. No unexpected external requests, console errors or uncaught exceptions were recorded. The first hosted-runner baseline was 636 ms to ready and 63 ms for exact section search; treat these as a single CI reference, not a universal device guarantee. Screenshots and the JSON report are available in [the acceptance artefact](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/51157498389/artifacts/17589083863).

The historical-date test was corrected to check the true contract: section 2A itself is excluded before its known commencement, while other provisions with uncertain temporal boundaries may remain as candidates with explicit warnings. No legal relevance or currentness conclusions were inferred from these UI tests.

**Still outstanding:** human usability feedback on real desktop/mobile devices, direct testing of actual SLM model download/inference on representative WebGPU and WASM devices, and the separate independent legal annotation/adjudication gate. Engineering acceptance does not certify legal correctness. BM25F remains production-authoritative and MiniSearch experimental.


## Legal assistant — pinpoint statutory concept search correction (22 December 2026)

The first human UI/UX walkthrough exposed that searching “Harassment” returned whole provision matches without visible highlighting. This did not meet the intended legal-research use case.

Implemented a first correction directly on `main`:

- Added `assistant/site/legal-extracts.mjs` to extract exact quoted definitions and numbered clause passages from a matched provision.
- Updated `assistant/site/app.mjs` to display statutory definitions and matching clauses inline, highlight query terms, and retain a distinct action to open the full provision.
- Added a separate wider-framework group for provisions that refer to “domestic violence”, since section 1 defines harassment as one form of domestic violence. The interface explicitly distinguishes these general framework provisions from clauses that expressly mention harassment.
- Added styles for definition passages, clause extracts, highlighted terms and the broader framework group.
- Added a Chromium regression for the harassment query, exact definition text, representative subclauses, highlight presence, section 1 clause references and the separate framework treatment.

**Boundary:** the corpus currently stores whole sections as provision units. This first extraction pass infers nested clause boundaries from the numbering in the transcribed text. It is not yet a canonical clause hierarchy and requires wider validation against irregular statutory numbering, tables, amendment notes and cross-references. The general domestic-violence framework is a retrieval expansion, not an adjudicated legal-relevance classification.

**Verification:** code and test changes are committed. Exact-head CI and Pages deployment are pending; no claim is made yet that the correction is live or that the new browser regression has passed.


The first Pages browser run exposed a packaging omission: the new `legal-extracts.mjs` import was not copied by the static-site builder, causing a same-origin 404 before application readiness. Corrected `assistant/site/build_site.py` to copy and require the helper, added an explicit workflow artifact check, and prioritised definition-bearing results above incidental lexical matches. The failed run is [51159895129](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/51159895129); the failure was a missing built asset, not a failed legal-extraction assertion. A fresh exact-head Pages run is pending.


The next Chromium run reached the application successfully and passed desktop boot plus the landing-page accessibility scan. It then failed because an older browser assertion still searched for the previous button label (“Read provision and sources”) after the UI action was intentionally renamed to “Open full provision”. Updated the acceptance test to use the new label. This was a stale test selector, not an application runtime failure. A fresh exact-head run is pending.


**Verification completed:** the corrected exact-head Pages build and Chromium job passed in [workflow 51160633256](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/51160633256). All nine browser checks passed, including the new harassment concept-search regression; all three axe-core WCAG 2.1 A/AA scans reported zero violations. Hosted-runner baseline: 698 ms to ready and 87 ms for exact-section search. Screenshots and JSON report are in [acceptance artefact 17590319337](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/51160633256/artifacts/17590319337). The Pages deployment subsequently completed successfully for commit `d8fa875b3f77f0eeb7716af978fc6759667f7007`; the live research edition is https://zharia.github.io/legal-za-domestic-violence-act/.


### Post-deployment visual review refinement — 22 December 2026

Inspection of the successful harassment-result screenshot exposed two quality issues not caught by the first regression: a literal match inside the “communication” defined term could be attached to a preceding unrelated numbered paragraph, and the wider domestic-violence framework made the full result page excessively long.

Corrected the extraction model to treat each quoted defined term as an atomic legal unit. It now surfaces both the exact “harassment” definition and related definitions whose text refers to harassment (including “domestic violence” and “communication”), and excludes occurrences inside defined-term spans from numbered-clause association. Exact statutory definitions are prioritised before related definitions and standalone clauses. The wider framework is now a separately labelled, collapsed disclosure rather than an enormous default-expanded list.

Expanded the browser regression to reject the false clause association, require both related definitions, assert the exact definition appears first, and verify the framework is collapsed by default while remaining available. This refinement is a new code change after the successful deployment above; its own Pages CI and deployment are pending.


## Formalisation audit — 22 December 2026

A first structured semantic/architecture audit reviewed the core model, definitions, whole-Act catalogue, procedural and delegated-instrument modules, verification suite and CI import path. It identified and corrected a section 2 reasonableness-assessment gap: an authorised actor could previously be named without the model requiring that an assessment had actually been made. `ReasonablenessAssessment` now has a separate `assessmentMade` proposition; its negative substantive conclusion remains distinct and valid. Positive/negative regressions cover the distinction and the existing section 2 fixtures were updated. Code commits: `c80477d4e159dbf2c5828801a88d75ad6617adda` and `40443ea1742b8474acf844eeecf1ebeb5bcca09e`. Exact-head CI runs [51161471006](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/51161471006) and [51161488058](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/51161488058) were queued/in progress when recorded; acceptance remains pending.

The audit also records open limitations: descriptive ActRule strings and inventory counts do not prove semantic completeness; proposition-valued fields are assumptions rather than authenticated evidence; office-holder identity links are not yet typed equality joins; and section 19A date constants are not derived by a calendar arithmetic model. The latest pre-audit full-graph CI passed, but no claim of legal correctness or whole-project sign-off is made. Full findings and remaining actions: `docs/FORMALISATION_AUDIT_2026-12-22.md`.


**Formalisation audit verification update:** exact code/regression head `40443ea1742b8474acf844eeecf1ebeb5bcca09e` passed full Lean CI in [run 51161488058](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/51161488058), including the executable model inventory. The earlier intermediate model-only run failed inventory because Verification fixtures had not yet been updated with the new `assessmentMade` field; the subsequent complete exact-head run passed. The section 2 reasonableness-assessment correction is now code-corrected and CI-verified. The remaining semantic-vacuity, typed-identity, calendar-model and semantic-coverage audit items remain open.


**Section 2 reasonableness audit — final exact-head check:** made the consumer invariant explicit with projections proving that any `Section2AssistanceAssessment.Compliant` record includes completed notice and explanation assessments. Added the regression projection from the full compliance predicate. Code head `e8f63b382c061e9da5ad5598ebe7c0b48f3a324c` passed [CI run 51161904709](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/51161904709), including the executable model inventory. This supersedes the earlier intermediate model-only failure and confirms the full correction.


### Final harassment-search UI/UX acceptance and deployment — 22 December 2026

The final post-visual-review build passed in [Pages workflow 51162299693](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/51162299693), and GitHub Pages reported successful deployment of commit `cfe643e38098feddd0229eb8b41dac9c2eac6ec2`.

- Nine Chromium browser checks passed, including the dedicated harassment concept-search regression.
- The exact “harassment” statutory definition is the first direct extract; related definitions that refer to harassment are separately surfaced; numbered limbs and the section 1(2)(a) relief cross-reference are extracted; matching terms are highlighted.
- A false association between a match inside a quoted definition and an unrelated preceding numbered clause was corrected. The related domestic-violence definition now yields its own clause (f) and (fA) extracts within scoped boundaries.
- Broader domestic-violence framework provisions are grouped separately and collapsed by default; the disclosure is keyboard-operable.
- Three axe-core WCAG 2.1 A/AA scans passed with zero violations.
- Hosted-runner baseline: 650 ms to ready; 72 ms for exact-section search.
- Final browser evidence: [artifact 17590682313](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/51162299693/artifacts/17590682313).
- Live research edition: https://zharia.github.io/legal-za-domestic-violence-act/

The extraction is still a structural heuristic over the transcribed provision text, not a canonical clause database or an independently adjudicated relevance graph. The general framework group is retrieval assistance, not a legal conclusion. Independent legal annotation/adjudication and source/currentness review remain outstanding.


The extraction regression also caught an over-correction: excluding all matches inside quoted definitions hid the relevant domestic-violence definition limb (f). The parser was refined to extract numbered limbs only within a related-definition span, while still preventing a match in one definition from inheriting a marker from the preceding definition. The final regression now verifies clauses (f) and (fA) are available, while rejecting the unrelated clause-(e) association. The corrected exact-head suite passed.


## Formalisation audit increment — section 3A force gateway (22 December 2026)

A semantic-vacuity review of the operative section 3A consumer found that the prior implication only constrained force when the occupier had refused admission; it did not prohibit the model from accepting force where admission had not been refused. The model also lacked an explicit resistance-against-entry fact, although s 3A(2)(b) limits the permitted force to overcoming resistance. Added `resistanceAgainstEntry` and changed `Section3AEntryProcedureCompliant` so any force used requires refusal, resistance, and a necessity assessment determined by the SAPS member. Force remains permissive, not mandatory. Added regression projections and negative cases rejecting force without refusal or resistance. Official text: Act 14 of 2021 s 6, GG 45824 p. 22; see `source/section-3a-exact-gazette-collation.md`. Code commits: `14f47c53183ebf5b0c54c39dd16e4a3b92ae510b`, `491402d6fa5972277e92c3fae289536733141289`. Exact code/regression head `491402d6fa5972277e92c3fae289536733141289` passed the pinned Lean build and executable inventory in [run 51166065220](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/51166065220).


**Further section 3A semantic review:** found and removed a duplicate `EvidenceEntryAssessment` model in `WholeAct.lean` that diverged from the operative section 3A predicates. It had made necessity unconditional even where force was not used and omitted refusal/resistance. The Whole-Act vocabulary now aliases `Section3AEntryFacts` and composes `Section3AMayEnter` with `Section3AEntryProcedureCompliant`. Also made the statutory object/location of suspicion explicit: the potential information-holder must be in a private residence. Added the corresponding gateway condition, projection and negative regression, plus a positive no-force fixture proving no necessity assessment is demanded where force is not used. Code commits: `29bed9fb997815970818fc2456814b8a28386ed9`, `7fae62c16079de66f2968aaa07fe0ab743be8de7`, `6569862fa92165a492b77ba02f95d3fb458620a7`, with projection correction `8b99342c446b34dfe92c09639a6697a7c87b3398`. Exact-head CI pending.


## Formalisation audit increment — section 17(3) actor-specific penalty (22 December 2026)

Reviewed the electronic-communications-service-provider offence route against the enacted section 17(3). The underlying s 5B(11)(a)–(d) offences apply to either a service provider or an employee; the actor distinction belongs in the penalty, not in the offence-element predicate. The model already retained actor and offence class but represented penalties as disconnected constants. Added an actor-indexed penalty record and function, preserving the provider's R10 000 fine cap and the employee's maximum six-month imprisonment / fine-or-imprisonment-or-both options. The employee fine ceiling is represented as unspecified by this subsection, not as unlimited. Added positive regressions for both actor classes and compatibility of the existing employee penalty projection. Exact-head CI pending.


**Section 17(3) exact-head verification:** the actor-indexed provider/employee penalty model and its positive regressions passed the pinned Lean setup, whitespace, proof-hole scan, Lake resolution, full build and executable inventory in [run 51168353561](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/51168353561) for code head `c35d8aee490f915c891d822b471ab3635ca12dc2`. The initial attempt failed only in two compound proof scripts; those were corrected after log inspection. F-08 is closed for this actor/penalty mapping.



## Legal-assistant question synthesis increment — 22 December 2026

The first answer-oriented interaction has been implemented after review showed that improved keyword extracts still did not answer ordinary-language questions.

- New `assistant/site/legal-guidance.mjs` recognises a natural-language harassment-help question and assembles a curated route from the existing corpus using stable logical provision identifiers.
- The route synthesises DVA ss 1, 2, 4, 5, 6, 7 and 8 into readable explanatory stages, distinguishes the DVA route from the third-party Protection from Harassment Act route, and separates practical evidence-preservation suggestions from statutory requirements.
- The UI presents the synthesis first, with stage-level provision links, a practical next-steps list, an explicit reliability qualification and a collapsed supporting-evidence register. The exact statutory reader remains one click away.
- Keyword-only “Harassment” continues to use the concept-search interface; the new route is triggered by natural-language help questions rather than by the mere presence of a keyword.
- The Pages builder and workflow now include/check the new module. Added browser acceptance and focused route/evidence unit tests.
- The local SLM remains optional and secondary. The first route is curated and deterministic, not a claim that the small model can safely answer arbitrary legal questions.

**Outstanding:** broader intent coverage, a machine-readable legal relationship graph, and independent legal/source review. The current route is a bounded first increment; it must not be represented as a general-purpose legal advice system. Exact-head CI and Pages deployment are pending.


### Legal-assistant synthesis — exact-head verification and deployment

The first browser run failed because an acceptance selector still referenced the old search-field label. The selector was corrected; no implementation rollback was needed. The rerun passed all checks.

- Pages workflow [51169102062](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/51169102062) completed successfully and deployed commit `1f974371c2d0bee71cebd9acec2e6c51cb836b60`.
- Ten Chromium acceptance checks passed; four axe-core WCAG 2.1 A/AA scans reported zero violations.
- The natural-language question test verifies the four-stage harassment route, seven linked statutory provisions, next steps, scope/reliability notice, evidence disclosure and exact provision navigation.
- Corpus integrity, search/resolver regressions, browser tests, SLM contracts, cross-runtime parity, benchmark, static build and deployed asset checks passed.
- Desktop ready 708.51 ms; exact-section search 84.54 ms.
- Evidence artefact: [17594158158](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/51169102062/artifacts/17594158158).
- Live Pages application: https://zharia.github.io/legal-za-domestic-violence-act/

The delivered functionality is intentionally bounded to a curated harassment-help question route. General natural-language coverage, broader legal relationship mapping, source collation, currentness certification and independent South African legal review remain outstanding.


## Formalisation audit increment — section 8(4)(c) immediate notice handoff (22 December 2026)

The section 8 breach-response fallback was checked against the official consolidated Act. The model required the prescribed written notice to be handed to the respondent when grounds for arrest were insufficient, but omitted the statutory requirement that it be handed over **immediately**. Added an explicit immediate-handoff proposition to the facts and compliance predicate. Added a positive compliant fallback fixture and a negative fixture that rejects a notice handed over without immediacy. Code commits: 1bf2489ddd5ce9c2d30ec59e1e3ab9c6b8c0c376 and 5afa30c9a7a60ab398eda7e132bcc25a7e660a78. Exact-head CI verification is pending.


## 22 December 2026 — F-09 section 4A repository-capture correction

Audited the section 4A(9) clerk administration predicate against the exact inserted text. Corrected the unconditional requirement to capture a notice and service returns: notice capture/certified-copy duties now activate only when a notice is issued; respondent and station-commander return capture activate only when the corresponding return is received; complainant notification activates on respondent service or receipt of the respondent return. Added positive and negative regressions, including a no-notice-issued path. Code commits: `9f5a0ffbb3b4049cd645ecaf5a49f7eda4b5e7f7`, `cc63b85e292027924e4bd1138fd8f661ed0ed03a`. Exact-head CI run 51169466354 was pending at documentation time. F-09 remains provisionally open pending that run. Section 8(4)–(6) assessment semantics and the remainder of section 4A are still under audit; this increment does not close either provision.


## Formalisation audit increment — section 4A(7)(c) conditional entry (22 December 2026)

The section 4A execution model was checked against the statutory entry trigger. The former execution predicate required prescribed execution for a notice directing visits or entry, but did not model actual entry separately or require that actual entry occur only when the member had been prevented from seeing the complainant. Added explicit notice-direction, actual-entry and prevention facts. The predicate now guards actual entry by both the notice's section 4A(7)(c) direction and the statutory prevention trigger, while retaining the prescribed-manner condition. Added positive and negative regressions. Code commits: bc6a7da31dd7bd17d95a6ad6c539aff99d7b1ff8 and 8aea7510a97717cb1c4131188a12744cdf72c29c. Exact-head CI verification pending.


**Section 4A and section 8 exact-head verification:** F-09's conditional repository-capture correction passed run [51169466354](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/51169466354); F-10's conditional-entry execution correction passed run [51169660584](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/51169660584). Both passed pinned Lean setup, whitespace, proof-hole scan, Lake resolution, full build and executable model inventory. F-11's initial immediate-notice handoff correction passed run [51169497702](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/51169497702), and its integrated F-12 breach-response expansion passed exact-head run [51170033338](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/51170033338). F-09 through F-12 are closed for their scoped defects. The wider section 8/4A audit and F-02 through F-05 remain open.


**F-09 exact-head closure:** the section 4A(9) conditional repository-capture predicate and its positive/negative regressions passed exact-head CI in [run 51169466354](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/51169466354), including the full Lean build and executable inventory. The earlier pending note is superseded.


### Visual-review refinement — canonical provision titles

The Chromium screenshot review found that a few citation labels and the provision reader repeated the same title twice when `provision_path` and `heading` were identical. The UI now renders the canonical title once in synthesis citations, evidence disclosure and the full-provision reader. This refinement was deployed successfully in [Pages workflow 51169623982](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/51169623982), commit `80603061cbb01f65d5a59ca727b5922c47946a70`. Visual evidence: [artefact 17592544306](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/51169623982/artifacts/17592544306). A subsequent browser assertion explicitly guards against this duplication.


## 22 December 2026 — F-11 and F-12 closures

**F-09 — DVA s 4A(9), conditional repository capture.** Corrected the clerk-administration predicate so the application record is unconditional, notice capture/certified-copy duties depend on notice issuance, complainant notification follows respondent service or receipt of the respondent return, and each service-return capture depends on receipt of that return. Added three positive/negative regressions. Exact-head CI [51169466354](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/51169466354) passed all configured checks.

**F-12 — DVA s 8(4)–(5), breach assessment and response.** Replaced the generic suspicion input with a dedicated SAPS-attributed assessment of harm to the complainant resulting from the alleged breach. Attributed the insufficient-grounds opinion to the SAPS member; made arrest and written-notice actions mutually exclusive; and expanded the written-notice schema to represent each statutory particular, prescribed form, signed certificate, immediate handoff and immediate duplicate-original forwarding. Added positive and negative regressions for the harm target, actor attribution, exclusive response paths and notice content. Exact-head CI [51170033338](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/51170033338) passed all configured checks. Intermediate parser failures from adjacent Lean documentation comments were inspected and corrected before the final pass.

These closures are scoped. The remaining section 4A filing and process details, the remainder of section 8, and F-02 through F-05 remain open. The audit does not infer evidential sufficiency from proposition names or from successful compilation.


## 22 December 2026 — F-13 section 4A filing-channel linkage

The unused section 4A(2) filing-channel enumeration is now connected to the application facts and the operative application predicate. A clerk route requires actual lodgement with the clerk; an electronic route requires submission to the electronic address of the court having jurisdiction. Added positive regressions for both routes and a negative route-mismatch regression. Code commits: `17dee4facccb16bf53fbf7d0982d7b92e4c0fa48`, `8a231fe411c9b6449232127fad661a64cd6ed4d2`, `3878f4df6f2328449593741626e8a1c895fc08e4` (regression attempt, subsequently corrected), and final regression commit `28dc5daf616731957aa1efa3659efe53e5ad6d31`. Exact-head CI [51170731410](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/51170731410) passed all configured checks. The earlier fixture-layout failure was corrected before this final exact-head run.


## 22 December 2026 — F-14 section 4A processing order

Added an explicit clerk-submission-before-court-consideration condition to the section 4A(4)–(5) processing predicate. This preserves the statutory sequence while keeping each “as soon as reasonably possible” obligation separate. Positive and negative regressions were added. The sequence is currently represented as an explicit ordering fact, not derived from timestamps; F-05's calendar/time assurance limitation remains open. Code commits: `1b5c942703d83927d72aae5370dcbb13984f6b97`, `f4b081ecc8fbda5af6ae5126afcddcaafc852c59`. Exact-head CI [51171138856](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/51171138856) passed all configured checks, including the full build and executable inventory.


## 22 December 2026 — Initial 100-question domestic-violence benchmark corpus

Established the first machine-readable candidate benchmark at `assistant/benchmarks/domestic-violence-questions-v1.json`, with its dataset contract at `assistant/benchmarks/schema/domestic-violence-questions.schema.json` and usage/methodology documentation at `assistant/benchmarks/README.md`.

- Exactly 100 canonical, ordinary-language questions, with stable identifiers `DVAQ-001`–`DVAQ-100`.
- Ten balanced categories of ten questions each: recognition/scope; relationship/eligibility; urgent safety/police; protection-order applications; interim/final procedure; order terms/enforcement; evidence; children/vulnerable persons/reporting; housing/finances; and adjacent laws/remedies/system limits.
- Every record carries category, provisional P1/P2/P3 evaluation band, South African jurisdiction, primary DVA scope, related-law scope where relevant, expected assistant capabilities, safety-sensitivity flags, benchmark status and provenance qualification.
- The corpus cites official Department of Justice and SAPS public-facing FAQs/guidance as topic-selection sources. It deliberately does **not** claim these sources establish statistical frequency.
- Frequency qualification is explicit: this is a curated high-salience candidate set, not a measured top-100 ranking. A true frequency ranking requires representative, privacy-preserving query counts and documented sampling from channels such as legal-aid intake, court help desks, GBV support services and search-query data.
- Validation performed against the committed JSON: 100 records, 100 unique IDs, 10 categories with 10 records apiece, no duplicate canonical question strings, all records include expected capability labels; priority bands comprise 30 P1, 40 P2 and 30 P3.
- No answer key is included yet. Expected answer rubrics must be developed and legally reviewed separately from canonical question inputs, to avoid embedding unverified legal conclusions in the test set.

**Next benchmark increment:** build a versioned scoring rubric and answer-evidence contract; then implement a runner that submits all 100 questions to the deployed assistant and records route selection, citations, answer quality, safety handling and abstention. The corpus remains a candidate baseline until reviewed by South African legal practitioners and supplemented with empirical query-frequency evidence.


## 22 December 2026 — F-15 section 4A sworn-information provenance

The section 4A(6) notice gateway now requires the court's joint-residence and personal-safety assessments to reference the same information record identified as having been provided on oath or affirmation. Added a projection theorem and positive/negative regressions for shared versus mismatched record identities. Code commits: `239cffaed81d62bbe82a25e5924334379c8e68bf`, `e4cb8de228b8e8b8a59e28ab0daacc06c9018222`. Exact-head CI [51171575936](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/51171575936) passed all configured checks. This improves provenance linkage but does not establish the factual sufficiency of the information or close F-02.


## 22 December 2026 — F-16 section 4A(12) conditional national instructions

Corrected the National Commissioner duty so consultation with the Justice Director-General remains mandatory, but instruction issuance is required only where national instructions are necessary. The model explicitly attributes both offices and requires consultation to precede any necessary issuance. Added positive and negative regressions, including the no-instructions-necessary case. Code commits: `85c65da4f289aac3b90283443f197b01422c929f`, `c99789d9359e6543dcc76e95f15a713d76b8b12f`. Exact-head CI [51171952417](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/51171952417) passed all configured checks, including the full build and executable inventory.


## 22 December 2026 — Expanded question benchmark to 400 canonical cases

The original 100-question candidate set has been expanded to version 2.0.0: `assistant/benchmarks/domestic-violence-questions-v1.json` now contains 400 canonical South African domestic-violence questions across 20 balanced categories. Stable IDs run from DVAQ-001 through DVAQ-400; the original first 100 IDs and canonical question strings are preserved.

The expanded suite adds deeper coverage of digital/technology-facilitated abuse, firearms and weapons, court accessibility and language, service and warrant procedure, variation/discharge/appeals, criminal process, privacy/confidentiality, shelters and healthcare support, older persons/disability/caregiving, and respondent-side procedural fairness. The existing ten categories were also expanded from ten to twenty questions each.

The question set was revised after an initial over-expansion exceeded the requested scale; the committed release is the balanced 400-record version, not the transient draft. Structural checks on the final JSON confirm 400 records, 400 unique sequential IDs, 20 categories with exactly 20 records each, and no duplicate canonical question strings. The JSON Schema and benchmark README were updated to version 2.0.0 / 400-record constraints.

Official DOJ FAQ, DVA information hub, prescribed forms, the 2022 Regulations and the 2021 Amendment Act, together with SAPS public guidance, inform topical coverage. These materials do not establish statistical frequency. The dataset remains a curated high-salience benchmark, not an empirically ranked top-400 list. Priority bands are evaluation ordering only. A true frequency ranking requires privacy-preserving, representative enquiry/search data and documented sampling.

No answer key or legal scoring rubric has been invented. The next step is a separate, legally reviewable expected-answer/evidence rubric, followed by an automated runner and release-to-release regression report. Specialist suites for workplace/education, sexual/reproductive abuse, cross-border mobility, property disputes, family-law interfaces and institutional complaint pathways remain possible future extensions.


## 22 December 2026 — F-17 section 4A(11) typed expiry-report submitter

Replaced the generic actor boolean with a closed submitter type limited to the station commander or a station-commander delegate. Report filing is now a separate fact, required with prescribed information and manner when the monitoring period expires. Added positive cases for both permitted submitters and a negative no-report case. Code commits: `9c6fa18d1b0f1c2df5a130738e11e96e9f78d06d`, `da8b8b0df95d8c8280aab0ae4ee7ee94cffdece3`, and comment consolidation `2261056bd59726d198f6f2c5c479d63b5ea3f8e4`. Exact-head CI [51172459776](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/51172459776) passed all configured checks, including the full build and executable inventory. An initial adjacent-comment parser error was corrected before the final run.


## 22 December 2026 — F-18 section 4A(7) station-command relationship

The monitoring terms now require the directed SAPS member to be under the command of the station commander serving the complainant's area. Added a projection theorem and positive/negative regressions. Existing entry and force proofs were updated for the additional condition. Code commits: `77283faa2a591096021150dafb6f51fe959fe298`, `9e0ea0c454b03973dd47e914f7e15e517d725c9b`, `316c5602bb67defccfe12f9cbfc4146e162b9c4c`. Exact-head CI [51172885258](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/51172885258) passed all configured checks, including full build and executable inventory.


## 22 December 2026 — F-19 section 4A(8) prescribed service manner

Added an explicit prescribed-manner condition to the section 4A notice-service predicate. Service must still reach both the station commander and respondent, and the electronic-contact annexure remains withheld from the respondent. Added positive and negative regressions for service manner and annexure disclosure. Code commits: `9de4094c80418f69928245772be1b72d8c6d3b85`, `2aec1163ebec8c88b486731dbfb915968e5ed687`, and projection correction `77eac5bd89b0b5283c74787a181c756e1e578485`. Exact-head CI [51173410131](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/51173410131) passed all configured checks, including full build and executable inventory. An initial theorem-projection error was corrected before the final run.


## 22 December 2026 — F-20 section 8(6) conditional charge information

Corrected the complainant-information duty so explanation of the right to lay a simultaneous criminal charge and how to lay it is required only where such a charge is applicable. The duty still activates when the warrant is handed to a SAPS member. Added a projection theorem and positive/negative regressions for applicable and inapplicable cases. Code commits: `8d957d63835e24ee885fe1e854f8324e64b87d80`, `2e62e2a593a0c584fa2d1dcf1cff7df3a7f82572`, `ba8bed9285b780a70b2793c04a07f796d74a3ad8`. Exact-head CI [51173836255](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/51173836255) passed all configured checks, including full build and executable inventory.


## Benchmark validator CI integration (22 December 2026)

Integrated `python assistant/benchmarks/validate_benchmark.py` into `.github/workflows/assistant-pages.yml` immediately after Python setup and before the assistant's existing test/build stages. The validator now runs on every relevant `main` push and on workflow dispatch; a structural failure prevents the Pages build and deployment job from proceeding. The benchmark README documents this enforcement point.

**Scope:** this closes the previous CI-integration gap for the 400-question corpus and v0.1 answer-rubric contract. The validator remains standard-library-only and checks IDs, counts, category balance, mappings, profile references, review gates, scoring totals and schema count constraints. It does not perform full JSON Schema validation, verify statutory propositions, establish legal currentness, or score assistant answers. No question is promoted to individually answer-keyed by this change. The 400 question-specific reviews and independent South African legal review remain outstanding.

**Verification status:** workflow and documentation updates were committed directly to `main`. The workflow is triggered by the commit; its exact-head result must be inspected before claiming CI passage. No successful run is claimed in this ledger entry.


## 22 December 2026 — First ten individual benchmark answer specifications

Created assistant/benchmarks/domestic-violence-case-specifications-v0.1.json and its JSON Schema. DVAQ-001–DVAQ-010 now have individual provisional expected-answer specifications rather than only category-level mappings. Each entry records an expected-answer synthesis; required propositions and exact section 1 statutory definition locators; official primary-source URLs (the Justice consolidated Act updated to GG 48419, read with the Domestic Violence Amendment Act 14 of 2021); boundary/negative tests; facts requiring clarification; and common failure modes.

The first ten specifications cover the general DVA definition and relationship threshold; non-physical abuse; controlling/coercive behaviour; emotional/verbal/psychological abuse; economic abuse; sexual abuse/sexual harassment; harassment and repeated contact; property damage and threats to animals; spiritual abuse; and whether repetition is universally required.

**Legal distinctions captured:** conduct classification is separate from the domestic-relationship test; the amended emotional-abuse definition does not retain the former universal pattern/repetition wording; repetition remains an element of particular harassment limbs; sexual abuse under the DVA is not contingent on proving a criminal sexual offence; and damage to property and harm/threats to animals arise under distinct definition limbs. These are provisional statutory readings, not practitioner-approved interpretations.

The validator now checks exact ten-case coverage, non-empty individual specification fields, declared HTTPS primary-source records, and continued legal-review gates. It still does not evaluate legal correctness or execute the future model-answer scoring protocol.

### CI failure investigation and correction

The exact-head Pages workflow for benchmark-validator integration (51174460937) completed with failure, although the benchmark validator and all earlier test stages passed. The failure was isolated to the Chromium acceptance assertion for a duplicated provision heading: the detail view rendered the provision path and heading separately even though provisionTitle() already normalises that presentation. Updated assistant/site/app.mjs to use the existing normalisation helper. This is a narrowly scoped presentation fix; it does not alter legal corpus data or answer synthesis. Exact-head CI must be checked before claiming the regression closed or deployment successful.

**Current benchmark status:** 10/400 individually specified; 390/400 remain profile-only. All ten are marked provisional_primary_source_checked_legal_review_required; none is represented as independently legally reviewed. The source-currentness caveat remains in force.


## 22 December 2026 — Relationship eligibility tranche DVAQ-011–DVAQ-020

Expanded the individual expected-answer specification set from ten to twenty cases (document version 0.2.0). The new ten cases cover former partners; dating without marriage; unmarried cohabitation; family members; parents and persons with parental responsibility; former co-residents and the close-relationship test; same-sex relationships; unrelated persons and the Protection from Harassment Act route; abuse carried out through a third-party actor; and relationships that have ended.

### Primary-source findings formalised

- DVA section 1(1)(a)–(f) contains six distinct relationship routes. The former/current wording matters: the provision expressly covers people who are or were married, lived together in a relationship in the nature of marriage, or were in engagement/dating/customary relationships; it also covers parents/persons with parental responsibility and family members related by consanguinity, affinity or adoption.
- Section 1(1)(f) is not a generic former-housemate rule. It requires a close relationship and shared or former shared residence. The close-relationship definition directs the court to consider trust, dependence/commitment, duration, frequency of contact and intimacy. The specifications preserve this as a fact-sensitive test.
- The same-sex/opposite-sex wording in section 1(1)(b) is express; the dating route in paragraph (e) is also framed without a sex limitation.
- The third-party actor provisions are material and were added as their own route: section 1(1) defines respondent and third party actor; section 1(2)(c) attributes the actor's domestic-violence act to the respondent who used them. Section 1(2)(a)–(b) preserves a possible Protection from Harassment Act application against the actor where its own harassment requirements are met, including a simultaneous application with DVA section 4 relief.
- The Protection from Harassment Act 17 of 2011 is not merely a fallback that becomes available only when the DVA fails. Its section 1(2) expressly says the Act does not prevent a person who may apply under the DVA from also applying under the PHA. The benchmark therefore tests route selection without asserting mutual exclusivity.

### Files and validation

- Expanded assistant/benchmarks/domestic-violence-case-specifications-v0.1.json to 20 cases and document version 0.2.0.
- Expanded its JSON Schema to require exactly 20 cases and constrain IDs through DVAQ-020.
- Updated assistant/benchmarks/validate_benchmark.py to require the first 20 canonical IDs, all case-specific fields, declared HTTPS authority records, the PHA primary-source record and continued legal-review gates.
- Updated the benchmark README with coverage and maturity limitations.

**Status:** 20/400 individually specified; 380/400 remain category-profile-only. The new ten are marked provisional_primary_source_checked_legal_review_required. The close-relationship limb, particularly former co-residence after a relationship has ended, is deliberately not treated as settled by a simplistic rule. No independent legal-practitioner review is claimed.


## 22 December 2026 — Expanded benchmark tranche DVAQ-021–DVAQ-060

Responding to the need for larger working increments, the individual expected-answer specification batch size has been increased from 10 to 40 cases. Added 40 individual specifications in one tranche, expanding coverage from 20 to 60 cases (document version 0.3.0).

### Coverage added

- DVAQ-021–030: immediate threats, police attendance and duties, refusal to assist, mandatory/discretionary warrantless arrest, police entry under section 3A, medical/shelter assistance, officer misconduct and confidentiality/safe reporting.
- DVAQ-031–040: application process, court jurisdiction, independence from criminal proceedings, legal representation, fees/costs, supporting evidence, urgent after-hours applications, electronic filing, third-party applicants and literacy/language assistance.
- DVAQ-041–050: interim/final distinction, consideration timing, ex parte procedure, service/effectiveness, post-issuance process, non-appearance, withdrawal/non-attendance, final hearing, cross-examination protections and support persons.
- DVAQ-051–060: prohibitions, electronic/no-contact terms, shared-residence exclusion, expenses/maintenance interface, weapons/firearms, territorial effect, service, arrest on issuance versus breach, breach response and indirect contact.

### Statutory/source distinctions formalised

The tranche was checked against the official DVA Amendment Act 14 of 2021 and the official 2022 Regulations plus the 7 March 2025 amendment. Important propositions encoded include:

- Sections 3(1) and 3(2) are not interchangeable: discretionary arrest on reasonable suspicion of an offence under any law versus mandatory arrest at the scene on reasonable grounds to believe an offence containing an element of violence was committed.
- Section 3A is a specific evidence-gathering entry power requiring a report of an offence containing physical violence and reasonable suspicion that an information-holder is inside; it is not a general entry/search authority.
- Section 4 permits ex parte and electronic applications, and section 4(5) supplies the harm threshold for out-of-hours consideration. Section 12 has multiple jurisdictional connecting factors and no specific minimum period for residence/employment/study/business connections.
- Section 5(2) interim relief requires prima facie evidence, harm and immediate necessity; an interim order takes effect on service of its existence and content. Section 6 distinguishes the prima facie non-appearance route after an interim order from the balance-of-probabilities hearing where no interim order was issued.
- Sections 7–9 distinguish the range of court-imposed conditions, conditional exclusion from a shared residence, weapons seizure, and a warrant whose execution is suspended subject to compliance. A breach response under section 8 includes a statutory harm assessment and an alternative notice-to-appear route.
- The 2025 Regulations require a separate Form 6A for personal information and expressly prohibit service of that form on the respondent. This prevents the benchmark from repeating obsolete Form 6 Part 2 handling.

### Files and validation

- Expanded the individual specification JSON to 60 cases, document version 0.3.0.
- Expanded its JSON Schema to require exactly 60 cases and constrain IDs through DVAQ-060.
- Updated the structural validator to require DVAQ-001–DVAQ-060 in canonical order, declared authority records, all case-specific fields and explicit legal-review gates.
- Updated benchmark README and this progress ledger.

**Maturity:** 60/400 individually specified; 340/400 remain category-profile-only. All 60 are `provisional_primary_source_checked_legal_review_required`. The DOJ FAQ is treated as secondary administrative guidance, not as primary law. Timing, local court practice and operational outcomes are not guaranteed. No independent South African legal-practitioner review is claimed.


### Validator integrity correction — 60-case expansion

During post-commit inspection, a broad textual update had inadvertently altered two unrelated 20-category assertions and left two schema-count constants at their former values. These validator defects were corrected before accepting the tranche. The two additional authority records referenced by the costs and firearm cases were also promoted into the declared authority registry. The validator now preserves the corpus invariants of exactly 20 categories with 20 questions each while independently requiring exactly 60 individual specifications. CI must confirm the corrected validator.


## 22 December 2026 — Expanded individual benchmark tranche DVAQ-061–DVAQ-100

Added 40 question-specific expected-answer specifications, expanding the individually specified set from 60 to 100 of the 400 canonical questions (25%). Version 0.4.0 covers:

- 061–070: evidence requirements, absence of eyewitnesses, electronic messages, photographs, incident diaries, medical records, recordings, deleted/controlled devices, child/neighbour witnesses and absence of physical corroboration.
- 071–080: child applications and protection, exposure to violence, professional/adult reporting duties, older-person/disability reporting, third-party consent, child evidence safeguards and whether reporting causes automatic removal.
- 081–090: shared-home exclusion and return, lock changes, economic abuse, rent/mortgage and emergency monetary relief, household property, shelters, maintenance proceedings, ownership limits and police accompaniment to collect belongings.
- 091–100: DVA/PHA distinction, concurrent criminal and protection-order routes, no-criminal-case prerequisite, assault/domestic-violence/breach distinctions, breach arrest, variation/setting aside, appeal/review, complaints about officials, stranger/third-party actor route and support services.

### Source audit additions and legal distinctions

Added official source records for GN R.7372, GG 54519 (17 April 2026), ECTA 25 of 2002, RICA 70 of 2002, Children's Act 38 of 2005, Older Persons Act 13 of 2006, Older Persons Amendment Act 1 of 2025, Maintenance Act 99 of 1998 and Legal Aid SA service guidance.

The 2026 Regulations amendment inserts a definition of “sign” into regulation 1. It includes an initial or name in any font, style or size intended by the person to serve as a signature, and an advanced electronic signature under ECTA. DVAQ-038 was amended to incorporate this current regulation. This is distinct from the 2025 Form 6/Form 6A amendment.

Evidence specifications distinguish ECTA s 15 admissibility/weight of data messages from authenticity, completeness and context. RICA s 4 is expressed narrowly: participant interception is not a general licence for third-party interception and does not protect recordings made for the purpose of committing an offence.

Vulnerable-person reporting specifications distinguish DVA ss 2A and 2B, Children's Act s 110 and currently operative Older Persons Act s 26. Older Persons Amendment Act 1 of 2025 proposes changes to s 26 but official sources still state commencement is to be proclaimed; those changes are not treated as operative as at 22 December 2026.

Financial cases distinguish DVA s 7(3) rent/mortgage obligations linked to shared-residence exclusion from s 7(4) emergency monetary relief and the limited interim maintenance component pending Maintenance Act proceedings. The child-witness specification does not promise intermediary measures in every civil protection-order hearing.

### Validation and maturity

- Expanded specification JSON and schema to exactly 100 ordered cases; schema ID pattern covers DVAQ-001–DVAQ-100.
- Expanded the standard-library validator to require 100 individual cases while preserving 400 canonical questions and 20 categories × 20.
- Updated benchmark README and source-currentness register.
- All 100 remain `provisional_primary_source_checked_legal_review_required`; no independent practitioner review or legal certification is claimed.
- The remaining 300 remain category-profile mappings only. The 400-question rubric is not an individually answer-keyed gold standard.


### Post-tranche complaint-routing audit — DVAQ-098

A follow-up source check identified that the initial DVAQ-098 draft was too broad in suggesting IPID as a possible route for DVA non-compliance. The official IPID Complaints Procedure expressly states that IPID no longer deals with SAPS non-compliance with the DVA; those complaints are handled by the Secretariat of Police. It also routes ordinary service-delivery complaints (including failure to assist, investigate or give feedback) to SAPS provincial inspectorates. DVAQ-098 has been corrected, and the official IPID Act and complaint-routing guidance have been added to the authority registry. Court-clerk complaints are kept separate and directed to court management/DOJ channels. This is a material routing correction, not merely a wording change.


### Authority URL correction — Older Persons Act source

Verified the exact official Gazette attachment for the Older Persons Act 13 of 2006 and corrected its source URL in the authority registry to `https://www.gov.za/sites/default/files/gcis_document/201409/a13-062.pdf`. The prior URL omitted the final “2” in the Gazette filename. The separate 2025 amending Act remains recorded as uncommenced, not silently merged into the operative text.


### Authority URL correction — ECTA

Replaced the earlier departmental-hosted ECTA URL with the exact official Government of South Africa statute attachment (`a25-02.pdf`). The Government page records the Act's amendments, but the registry does not claim a fully consolidated amendment review; the relevant ECTA sections remain subject to legal-practitioner currency review.


### CI verification status — 22 December 2026

The exact-content run for the 100-case tranche (workflow run 202, commit `67e359f4b817306afa56a7331fb28e00bacf9f0e`) has passed:
- benchmark corpus/rubric/specification validator;
- corpus integrity and deterministic-build tests;
- search, resolver and benchmark regression tests;
- static Pages artifact tests; and
- deterministic legal-guidance route tests.

At the time of this entry, the workflow remained in progress while installing headless Chromium; browser-native tests, parity checks, production artifact checks and deployment had not yet completed. A subsequent authority-URL-only correction to the ECTA registry entry produced workflow run 203, which was queued behind the existing Pages workflow due to the repository's concurrency group. No full CI/deployment success is claimed until the latest run completes.


## Benchmark tranche DVAQ-101–DVAQ-140 — 22 December 2026

Expanded the individual expected-answer specification set from 100 to 140 cases (35% of the 400-question corpus), version 0.5.0. The tranche follows canonical dataset order and covers recognition and scope (101–110), domestic-relationship eligibility (111–120), urgent safety and police response (121–130), and protection-order applications/court access (131–140).

Each case includes a provisional answer synthesis, required legal elements, authority locators, boundary tests, clarifying facts and failure modes. The authority register now includes official SAPS National Instruction 7/1999, section 18A Directives, 2025/2026 Regulations amendments, current Form 6/Form 6A, DOJ forms, SAPS 10111/112 emergency information, GBV Command Centre and Civilian Secretariat female-officer guidance.

### Material audit findings

1. **High Court reference conflict:** DVA s1 defines “court” as a magistrate’s court for a district. The DOJ general protection-order service page (updated 6 July 2011) also refers to the High Court, creating a direct source inconsistency. DVAQ-131 follows the current statutory definition for a DVA application and expressly leaves separate High Court inherent/constitutional jurisdiction unresolved.
2. **Form numbering conflict:** the DOJ forms index lists Form 1 as the police notice and Form 8 as the information notice for an unrepresented applicant, while the 2023 section 18A Directives call Form 1 the information notice. DVAQ-133 documents the discrepancy and identifies forms by function.
3. **2025 confidentiality amendment:** Form 6A contains personal information for office use and must not be served on the respondent. Form 6 is the application form.
4. **2026 signature definition:** GN R.7372 of 17 April 2026 defines “sign” to include an initial or name intended to serve as a signature and an advanced electronic signature under ECTA. This does not dispense with oath/affirmation or commissioning formalities.
5. **No-charge recording:** SAPS National Instruction 7/1999 requires all reported DVA incidents to be recorded in the Domestic Violence Register and requires SAPS 508(a) incident report regardless of whether a criminal offence has been committed. A criminal charge is not a prerequisite to a protection-order application.
6. **Language assistance:** section 18A Directives require an interpreter to be arranged for a person who needs one for a protection-order application or hearing. The female-officer point is presented as official service guidance, not an absolute statutory entitlement.

### Files and validation changes

- Added 40 individual case specifications DVAQ-101–DVAQ-140.
- Bumped specification version to 0.5.0 and case count to 140.
- Expanded JSON Schema to exactly 140 records and updated question-ID pattern.
- Expanded standard-library validator to require exactly DVAQ-001–DVAQ-140 while preserving 400 canonical questions, 20 categories × 20 and all 400 rubric mappings.
- Corrected the validator's stale schema-error text that referred to 60 cases.
- Updated benchmark README and this progress ledger.

**Maturity:** 140/400 individually specified; 260 remain category-profile-only. All 140 are `provisional_primary_source_checked_legal_review_required`. No independent practitioner review, legal certification or gold-standard answer key is claimed.


### CI verification — DVAQ-101–DVAQ-140

The integrated Pages workflow run 208 (`83919df28e4e0a730b62b383f83513d910fc6b94`) has passed:
- benchmark corpus/rubric/specification validator (including exact 140-case coverage);
- corpus integrity and deterministic-build tests;
- search, resolver and benchmark regression tests;
- static Pages artifact tests; and
- deterministic legal-guidance route tests.

At the time of this entry, the workflow remained in progress installing headless Chromium. Browser-native tests, browser-local SLM contract tests, cross-runtime parity, production artifact verification and deployment had not yet completed. The preceding workflow runs 204–206 failed while the multi-file update was only partially integrated (case data, schema and validator were committed in separate sequential updates); run 208 validates the integrated files and passed the validator and all pre-browser test stages. No full CI or deployment success is claimed for this tranche until run 208 completes.


### Additional source anchoring — emergency contact and gender-sensitive service

Added official source records for the SAPS mobile emergency number 112 and the Civilian Secretariat for Police Service's public guidance that a woman victim should be attended by a female police officer. DVAQ-121/122 now cite the SAPS source for 112; DVAQ-128 cites the Civilian Secretariat source. The female-officer point remains expressly classified as service guidance, not an unconditional statutory entitlement under the DVA. This closes the source gap between the answer text and the authority register.


### Updated browser acceptance status

Run 208 subsequently completed the full `validate-and-build` job successfully, including headless Chromium installation, browser-native tests, browser-local SLM contract tests, cross-runtime parity comparison, labelled retrieval evaluation, production artifact/provenance checks and exercising the built site in Chromium. No step failed. Its separate Pages deployment job remained queued when last checked.

The follow-up source anchoring for SAPS 112 and Civilian Secretariat female-officer guidance, together with the validator diagnostic correction, is included in the later integrated Pages run 211. That run was pending behind run 208's deployment/concurrency group at the time of this update. Accordingly, the browser acceptance result is confirmed for run 208's integrated 140-case tranche; final CI for the latest source-registry refinements and deployment remains pending.


### Latest follow-up run — source refinements

Pages run 211, on the integrated authority-register update (commit `50125f883a6455c86bad58ed24f658e76fd4c03f`), has now passed the benchmark validator, corpus integrity/deterministic-build tests, search/resolver/benchmark regression tests, static Pages tests and deterministic guidance-route tests. At last inspection it was installing the pinned MiniSearch build dependency; browser-native tests, parity checks, production artifact checks and deployment were still pending. Run 208 completed successfully, including browser acceptance and deployment, for the immediately preceding integrated tranche commit. The latest source refinements are therefore validator-verified, while their full browser/deployment run remains in progress.


## Benchmark tranche DVAQ-141–DVAQ-180 — 22 December 2026

Expanded the individual expected-answer specifications from 140 to 180 cases (45% of the 400-question corpus), version 0.6.0. The 40-case tranche follows canonical dataset order and covers interim/final court process (141–150), order terms and enforcement (151–160), evidence and proof (161–170), and children/dependants/reporting (171–180).

### Implementation

- Added 40 case-specific expected-answer specifications, each with required elements, authority records, boundary tests, clarifying facts and failure modes.
- Added the Law of Evidence Amendment Act 45 of 1988 to the authority registry for the hearsay rules in section 3.
- Expanded the JSON Schema to require exactly 180 specifications and updated the canonical ID pattern.
- Expanded the standard-library validator to require DVAQ-001–DVAQ-180 and specification version 0.6.0 while preserving the 400-question corpus, 20 balanced categories and all 400 rubric mappings.
- Updated benchmark README and this progress ledger.

### Substantive distinctions

1. Interim-order eligibility is not a generic fear test: s5(2) requires prima facie evidence of domestic violence, harm suffered or that may be suffered, and immediate necessity.
2. Ex parte initial consideration does not extinguish later respondent participation. Return-date and service rules are recorded separately.
3. The DOJ FAQ's rule for both parties' non-attendance is not generalised to a complainant's individual absence.
4. Order terms are grounded in s7. Workplace exclusion is express; school restrictions, counselling, document return and property restraints require precise, fact-sensitive analysis. Emergency monetary relief under s7(4) is not described as an automatic reimbursement.
5. Breach response distinguishes the s8(4) arrest threshold from the prescribed notice-to-appear alternative and records the statutory risk factors. The complainant may deliver the warrant and affidavit to any SAPS member.
6. Electronic evidence preservation is distinguished from admissibility and evidential weight. ECTA s15 and the separate hearsay regime under Law of Evidence Amendment Act s3 are reflected in the case specifications.
7. DVA functionary reporting under s2A (Form 2, without delay, risk assessment) is distinguished from adult reporting under s2B (Form 3 affidavit, as soon as possible). Children's Act s110 and Older Persons Act s26 are treated as separate, potentially overlapping reporting regimes.
8. Statutory reporter confidentiality is not represented as anonymity. Good-faith protection is not a licence to knowingly fabricate.
9. The DVA definition of exposing a child to domestic violence includes intentionally causing a child to see or hear domestic violence or experience its effects; a child need not be the direct physical target.

### Validation maturity

The validator and schema now enforce exactly 180 ordered specifications. All new cases retain `provisional_primary_source_checked_legal_review_required`. The legal sources were checked against official Justice/Government publications and DOJ guidance on 22 December 2026, but source currency, legal interpretation, evidential admissibility and factual application still require independent South African legal-practitioner review. No gold-standard answer key or legal certification is claimed.


### Targeted statutory-definition precision pass — DVAQ-156–158, 165 and 168

After the initial tranche integration, a targeted pass against the official DVA consolidated text refined five case propositions. The definition of emergency monetary relief expressly includes relocation/accommodation expenses and expenses for psychosocial services and counselling suffered before or at the time of the protection order; this is distinguished from compulsory counselling of a respondent. The definition of economic abuse expressly includes unauthorised disposal of household effects or property in which the complainant has an interest. The harassment definition expressly includes non-consensual technological tracking. The related-person abuse definition is now enumerated by its statutory categories. This improves source fidelity without changing the 180-case count or provisional legal-review status.


### CI and deployment verification — DVAQ-141–DVAQ-180

The integrated tranche and targeted statutory-definition refinements passed the complete GitHub Pages workflow on commit `4fbeb812f80392c3a662eede9225c08a2182723b`, run [214](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/51180464818).

Both jobs completed successfully:

- `validate-and-build`: benchmark validator, corpus integrity and deterministic-build tests, search/resolver/benchmark regressions, static Pages artifact tests, legal-guidance route tests, browser-native acceptance, cross-runtime parity, labelled retrieval evaluation, production asset/provenance verification and Chromium site acceptance.
- `deploy`: GitHub Pages deployment completed successfully.

No workflow step failed. The validator now checks exactly 180 ordered individual specifications, while retaining the 400-question corpus, 20 categories and all 400 rubric mappings. The structural validator does not establish legal correctness; independent South African legal-practitioner review remains outstanding.


### Individual expected-answer specification tranche — DVAQ-181–220

**Status: completed; 220/400 individual specifications (55%).**

Added 40 case-specific specifications in corpus order: DVAQ-181–190 (housing, occupation, utilities, emergency monetary relief, expenses, property boundaries and personal-property collection); DVAQ-191–200 (online conduct, parallel criminal remedies, divorce/maintenance, parenting, damages, prosecution, legal aid and court-administration complaints); DVAQ-201–220 (electronic harassment, tracking, spyware, account access, intimate images, impersonation, evidence preservation, surveillance, remote lockouts and third-party attribution).

The source pass addressed DVA ss1, 4, 5A, 5B, 7, 8, 10, 14, 17–19; Protection from Harassment Act ss1–3; Cybercrimes Act s16; ECTA s15; Law of Evidence Amendment Act s3; and Maintenance Act/Children's Act interfaces. Two official DOJ administrative complaint sources were added.

The tranche distinguishes specified-part and whole-residence exclusion; rent/mortgage obligations from emergency monetary relief; protective terms from property-title adjudication; statutory third-party actor attribution from mere account association; court-directed provider orders from direct takedown requests; threats from completed intimate-image disclosure offences; and administrative complaints from judicial appeal/review.

The specification file is version 0.7.0. Schema and validator enforce exactly 220 ordered individual cases. The 400-question corpus and 400 rubric mappings remain unchanged. Legal review remains outstanding.


### Commencement audit correction — DVAQ-218 (Cybercrimes Act evidence preservation)

A targeted source check found that Proclamation R.42, Government Gazette 45562 (30 November 2021), excluded Cybercrimes Act sections 41–44 from the provisions commenced on 1 December 2021. These provisions cover expedited preservation, preservation of evidence and disclosure directions. The audit did not confirm a later commencement proclamation. DVAQ-218 has therefore been corrected: it no longer implies that these sections are available operative powers. It distinguishes SAPS reporting and investigative assessment from the DVA court-controlled subpoena (s5A) and electronic-service-provider direction (s5B) mechanisms. Cybercrimes Act s16, relied upon for non-consensual intimate-image disclosure, was part of the commenced Chapter 2 provisions.

The authority register now records Proclamation R.42 and the commencement caveat. This is a material legal-currentness correction, not a change to corpus counts.


### Specification release version correction — 0.7.1

The commencement audit correction is recorded as specification release 0.7.1. The validator's exact-version gate has been advanced from 0.7.0 to 0.7.1 so the CI check matches the committed specification data. The 220-case count, canonical ordering, 400-question corpus and 400 rubric mappings are unchanged.


## Individual expected-answer specifications — DVAQ-221–DVAQ-260

Expanded the individual specification set from 220 to **260 of 400 cases (65%)**, version **0.8.0**. The 40-case tranche covers DVAQ-221–240 (firearms and dangerous weapons) and DVAQ-241–260 (court administration, accessibility, language and procedural access).

Material distinctions: DVA s9(1)'s two alternative evidence-based grounds; different firearm (s9(2)) and dangerous-weapon (s9(3)) custody/return/forfeiture rules; final-order notification and separate FCA s102 fitness process; limited SAPS scene powers under FCA s110(1) and National Instruction 7/1999; section 18A clerk/interpreter assistance; electronic filing and after-hours routes; narrow Form 6A non-service protection; and administrative complaint escalation distinct from appeal/review.

The schema and validator now require exactly 260 ordered specifications while preserving the 400-question corpus and 400 rubric mappings. All 260 remain provisional and require independent South African legal-practitioner review. Structural validation does not establish legal correctness or certify source currency.


## Individual expected-answer specifications — DVAQ-261–DVAQ-300

Expanded the individual specification set from 260 to **300 of 400 cases (75%)**, version **0.9.0**. The 40-case tranche follows canonical corpus order: DVAQ-261–280 covers service, warrants and breach procedure; DVAQ-281–300 covers variation, setting aside, appeal and review.

### Material legal and procedural distinctions

1. **Service and effect:** an interim order becomes effective against the respondent when its existence and content are served (s5(6)); the same service-trigger applies to a final order (s6(7)(a)). Orders are enforceable throughout South Africa (s12(3)).
2. **Service responsibility and substituted service:** service is effected by the clerk, sheriff or peace officer under s13 and regulation 32. Failed service triggers a prescribed route to court-authorised substituted service; Forms 41 and 42 are identified by function.
3. **Warrant:** s8 requires authorisation of a warrant with an interim or final order, but suspends execution while the respondent complies. Section 8(3) provides for a further warrant after prescribed affidavit where the original is lost/destroyed or executed and cancelled.
4. **Breach response:** s8(4) requires the warrant and prescribed affidavit. Mandatory arrest depends on reasonable grounds to suspect harm, with the s8(5) factors; otherwise police must hand over a prescribed notice to appear and send a duplicate to the clerk. A breach of any s7 term may be an offence under s17(1)(a), but not every allegation automatically requires arrest.
5. **Variation and setting aside:** s10 expressly concerns a protection order referred to in s6 (final order). It requires written notice to the other party and court, material change, good cause and proper service on the respondent. Opposition is due within 10 days. A complainant's application must be free and voluntary.
6. **Interim order distinction:** s5(9) provides that an interim order remains in force until set aside by a competent court. The tranche does not incorrectly apply s10/Form 12 to interim orders as though the procedures were identical.
7. **Appeal and review:** s16 imports the applicable Magistrates' Courts Act and Superior Courts Act procedures. Rule 51(3), as amended effective 12 April 2024, generally provides 20 days to note a civil appeal, with the written-judgment alternative. Appealability and reviewability remain decision-specific.
8. **No automatic suspension:** s6(7)(b) expressly provides that a final protection order is not automatically suspended by noting an appeal.

### Files and validation changes

- Added 40 individual specifications DVAQ-261–DVAQ-300, each with expected answer, required elements, authority locators, boundary tests, clarifying facts and failure modes.
- Expanded authority register with the current Magistrates' Courts Rules appeal rule and Superior Courts Act; refined DVA consolidated text and regulation locators for service, substituted service, warrants and Form 12.
- Advanced specification version to 0.9.0 and case count to 300.
- Expanded JSON Schema and standard-library validator to require exactly 300 ordered specifications, while preserving the 400-question corpus and 400 rubric mappings.
- Updated benchmark README and this progress ledger.

**Maturity:** 300/400 individually specified; 100 remain category-profile-only. All 300 retain provisional_primary_source_checked_legal_review_required. Appeal deadlines and availability are procedural and decision-specific; independent South African legal-practitioner review remains required. Structural validation is not legal certification.


### Targeted appeal-rule currency correction — DVAQ-292, 297 and 299

A current consolidated Magistrates' Courts Rules check identified that the current Rule 51(3) wording does not contain the older phrase 'whichever period is longer'. DVAQ-292 was corrected to state the two 20-day trigger formulations as they appear in the current rule, to include Rule 51(1)'s 10-day written-judgment request requirement, and to note Rule 2(2)'s exclusion of Saturdays, Sundays and public holidays unless the contrary appears. The authority record now notes the later Rules amendments through GN R.7530/2026 and identifies the consolidated access copy as secondary, while retaining the Gazette amendment identifiers.

DVAQ-297 now distinguishes a simple clerical error from an error affecting respondent identity or service and records the general Rule 60(7)–(8) error/relief provisions without assuming they automatically govern every DVA document. DVAQ-299 distinguishes DVA s10's specific variation/setting-aside route from Rule 49's general default-judgment rescission procedure. These refinements do not change the 300-case count or provisional legal-review status.


## Individual expected-answer specifications — DVAQ-301–DVAQ-340 — 23 December 2026

**Status: implemented; 340/400 individual specifications (85%), version 0.10.0.** Added 40 cases in canonical order: DVAQ-301–320 (criminal process/prosecution) and DVAQ-321–340 (privacy/confidentiality/records). Each includes an expected answer, required elements, authority references, boundary tests, clarifying facts and failure modes.

### Criminal-process findings

1. Domestic violence is not one universal criminal charge. DVA s17 creates specified offences; other conduct may constitute offences under separate laws.
2. Criminal reporting/investigation and a DVA protection-order application are distinct and may run in parallel. SAPS incident recording is not equated with a criminal CAS/docket.
3. DVA s18(1) is applied only to its specified categories: s17(1)(a) breach and certain domestic-relationship offences involving grievous bodily harm/a dangerous wound or a weapon threat. It is not a blanket rule or complainant veto.
4. CPA bail, witness attendance/compellability, charge multiplicity and sentencing are distinguished from civil protection procedure.

### Privacy and records findings

1. DVA s11 attendance and publication rules are distinguished from court-file access.
2. Form 6A non-service is kept specific; it is not extended to all addresses, Form 6 or every affidavit.
3. POPIA and PAIA are treated as distinct regimes for personal-information processing and access to records. Security, breach notification, correction and retention are addressed without inventing a universal retention period.
4. DVA s6A repository is not described as operational: the 2023 proclamation excluded it and no later commencement instrument was confirmed in this tranche.

### Engineering changes

Added six authority records (CPA, NPA Act, Constitution, POPIA, PAIA and Victims' Charter); advanced the specification file to 0.10.0 and 340 cases; updated schema/validator to enforce DVAQ-001–340 in order; updated README and this ledger.

**Review status:** all 340 remain `provisional_primary_source_checked_legal_review_required`. Structural validation is not legal certification. Independent South African legal-practitioner review remains outstanding.


## Individual expected-answer specifications — DVAQ-341–DVAQ-380

Expanded the individual specification set from 340 to **380 of 400 cases (95%)**, version **0.11.0**. The tranche follows canonical order: DVAQ-341–360 (shelters, healthcare and survivor support) and DVAQ-361–380 (older persons, disability and caregiving).

### Shelter and survivor-support findings

- Current referral sources are recorded for the GBV Command Centre and National Shelter Movement. The answer specifications explicitly require confirmation of capacity, eligibility, accessibility, family composition and safe arrival; a referral is not a guaranteed bed.
- Emergency police response is distinguished from shelter/social-work referral. Healthcare is not made conditional on first opening a criminal case.
- Transport, pets, admission of teenagers, services for men, disability accommodation, language availability and long-term counselling are not represented as universal entitlements.
- DVA s4(3) standing and consent requirements remain applicable when a social worker or another person applies on behalf of a complainant.

### Older-persons and disability findings

- DVA eligibility remains dependent on the statutory domestic-relationship and conduct definitions. The Older Persons Act provides additional care-and-protection, reporting and abuse-offence routes.
- Older Persons Act s26 currently requires **any person** who suspects abuse or an abuse-related injury to notify the Director-General or a police official immediately; good-faith notification is protected from liability, and failure to notify is an offence.
- The DVA s2A functionary duty is kept distinct from Older Persons Act s26's wider reporting duty.
- Older Persons Act s27 provides a police written-notice process directed at the alleged offender pending a court hearing; it is not a general power to remove an older person from their home.
- **Commencement correction:** Older Persons Amendment Act 1 of 2025 remains listed by gov.za as "To be proclaimed" on 23 December 2026. Its proposed s25A temporary-safe-care removal power (which itself requires consent of the older person or authorised person where the older person is incapable) is not treated as operative. Proposed changes to s26 recipients and investigation timing are likewise not applied.
- Residential-care abuse is tested against the Older Persons Act's trust-relationship framework; it does not automatically satisfy the DVA domestic-relationship threshold.

### Files and validation

Added 40 individual specifications, each with expected answer, required elements, authority locators, boundary tests, clarifying facts, failure modes and provisional legal-review status. Added official referral sources and a commencement-status authority for the Older Persons Amendment Act 1 of 2025. Updated the specification version to 0.11.0 and exact count to 380; updated the JSON Schema, validator, benchmark README and this progress ledger.

**Maturity:** 380/400 individually specified (95%); 20 remain category-profile-only. Independent South African legal-practitioner review remains outstanding. Structural validation is not legal certification.


## Individual expected-answer specifications — DVAQ-381–DVAQ-400

Completed the final 20 individual specifications, expanding the set from 380 to **400/400 (100%)**, version **0.12.0**. The canonical sequence is complete; no questions remain category-profile-only.

### Respondent procedure and fairness

- Distinguished interim-order service under DVA s5(3) from the section 5(4) notice-to-show-cause route where no interim order is issued. The prescribed Form 13 notice and service package are captured.
- Formalised respondent opportunity to oppose on the return date, submit further affidavits/oral evidence as directed, and seek an adjournment where a factual dispute requires evidence. Section 5A subpoena power is court-controlled and limited to evidence appearing essential to a just decision.
- Distinguished absence under s6(1) (s5(3) route: proper service plus prima facie evidence) from absence under s6(1A) (s5(4) route: proper service, hearing, and proof on a balance of probabilities).
- Recorded s11(1)(a)(g) support-person provision (up to three for respondent, subject to court control) and s14 legal representation.
- DVA Regulations 2022 reg 35 expressly extends Legal Aid South Africa Regulations GN R.745/2017 to respondents. Representation remains subject to Legal Aid South Africa's eligibility and merits assessment; it is not automatic.

### Orders, criminal exposure and remedies

- Corrected the section 17(1)(d) proposition to reflect Judicial Matters Amendment Act 15 of 2023: wilfully false statement in a material respect in an affidavit under s8(4)(a) or a declaration relating to any DVA application. The case specifications expressly reject treating inconsistency, mistake or an unsuccessful application as automatically criminal.
- Distinguished s3 warrantless arrest powers and thresholds from s8 warrants attached to interim/final protection orders.
- Distinguished the section 5(3) interim order return-date route from the section 5(4) no-interim route when explaining absence and finalisation.
- Reinforced that informal consent does not vary an order; child contact is subject to s7(6) best interests; shared-home restrictions remain operative notwithstanding ownership; and s10 is the final-order variation/setting-aside route.
- Recorded s17(1)(a) first/subsequent conviction maxima and the separate s8 breach-arrest assessment.
- Respondent appeal and variation are separated; a final order is not automatically suspended by noting an appeal under s6(7)(b).

### Engineering changes

Added 20 individual specifications and two authority-register entries: Judicial Matters Amendment Act 15 of 2023 and Legal Aid South Africa Regulations GN R.745/2017. Updated the schema and validator to require exactly 400 ordered specifications, version 0.12.0. Updated this README and completion ledger.

**Corpus completion:** 400/400 individually specified (100%). All cases retain provisional primary-source-checked/legal-review-required status. This completes the engineering specification coverage, not independent legal review or certification.


## Post-completion cross-corpus consistency audit

After completing all 400 individual specifications, a cross-corpus audit rechecked the 400 canonical IDs, individual case mappings, category-profile references, authority-register references, provisional review status and high-risk legal propositions.

The audit identified one stale **authority locator** in DVAQ-292: its expected answer correctly stated the current Rule 51(3) 20-day alternatives and rejected the superseded "whichever period is longer" wording, but the embedded Rules authority locator still repeated the obsolete phrase. The locator has now been corrected and the current Magistrates' Courts Rules authority explicitly attached to DVAQ-292. The substantive expected answer was already correct; this closes the source-traceability inconsistency.

A second source-traceability refinement was made in DVAQ-340: its DVA authority locator now expressly identifies section 6A as excluded from commencement by Proclamation R.117 of 2023, consistent with the expected answer's treatment of the proposed integrated repository.

The final respondent tranche also received a targeted fairness refinement in DVAQ-386: section 6(3)'s court-mediated questioning safeguard for an unrepresented respondent is now expressly recorded, subject to Magistrates' Courts Act sections 51A and 51C. This is not described as removing the respondent's ability to challenge evidence or present a defence.

### Audit scope and limitations

The structural audit confirmed 400 unique, ordered specifications; 400 unique canonical questions; 400 rubric mappings; 20 reusable category profiles; no unresolved case-to-authority references; HTTPS authority URLs; and explicit provisional legal-review status throughout. It also checked for selected known regression risks, including the old Rule 51 wording, premature treatment of DVA s6A as operative, automatic-arrest overstatement, uncommenced Older Persons Amendment Act provisions and exclusion of respondents from legal aid.

This is a targeted engineering/source-consistency audit, not a complete line-by-line legal opinion. The benchmark remains an engineering draft pending independent South African legal-practitioner review.

 
## Individualised rubric-to-specification alignment — 23 December 2026

**Status: implemented in rubric v0.2.0; 400/400 mappings now bind to individual specifications.**

The previous rubric mapped each question only to a reusable category profile, despite the existence of 400 individual expected-answer specifications. That left a material evaluation-design gap: the evaluator could confirm category-level route behaviour without an explicit machine-readable instruction to score the question-specific expected elements, authority references, boundary tests, clarifying facts and failure modes.

### Changes

- Added an explicit individual-specification source declaration (version 0.12.0; 400 cases) to the rubric.
- Added `specification_id` and `evaluation_mode` to all 400 rubric mappings. Each case now requires both its category profile and its exact individual specification.
- Updated mapping status to `mapped_to_category_profile_and_individual_specification`; preserved `question_specific_review: required`.
- Added an evidence map for all seven scoring dimensions, linking each dimension to case-specific question/specification evidence.
- Defined critical-failure precedence: an applicable critical failure overrides the additive score and cannot be averaged away.
- Extended the JSON Schema and standard-library validator to check category/profile alignment, exact specification references, evaluation mode, scoring-dimension evidence coverage, source version/count and the legal-review gate.
- Updated benchmark README and this completion ledger.

### Validation boundary

These checks prove structural linkage and enforce a reproducible evaluation contract. They do not decide whether a proposition is legally correct, whether an authority is current, or whether a generated answer satisfies the law. All 400 specifications remain provisional pending independent South African legal-practitioner review. No legally reviewed gold-standard answer key is claimed.

**Next milestone:** build a deterministic answer-evaluation harness that consumes the question, category profile, individual specification and a candidate answer; records criterion-level evidence and critical failures; and emits a reproducible machine-readable report. Human/legal review must remain distinct from automated structural and lexical checks.

 
## Reproducible answer-evaluation harness — 23 December 2026

**Status: implemented; automated unit tests integrated into the Pages validation workflow.**

The previous milestone established exact case-to-specification linkage and dimension evidence maps. This milestone adds an executable evaluator which assembles those materials around a candidate answer and creates an auditable review record.

### Deliverables

- Added `assistant/benchmarks/evaluate_answer.py`, a standard-library CLI accepting a canonical question ID and candidate answer (inline or file).
- The evaluator loads the canonical question, category profile and exact individual specification; emits the expected answer, required elements, authorities, boundary tests, clarifying facts and failure modes.
- Added stable criterion IDs for each required element, with optional human adjudication statuses, evidence quotations and reviewer notes.
- Added candidate-answer SHA-256 provenance and reproducibility metadata.
- Added conservative phrase-based risk triage. Triggered phrases are explicitly marked for human disposition and never treated as automatic critical failures.
- Deliberately withheld numeric scores and automated legal conclusions. A score is not generated by the harness; reviewers must adjudicate criteria and scoring dimensions, and independently confirm any critical failure.
- Added a machine-readable report schema and unit tests for case mapping, no-score behaviour, risk triage, human adjudication and unknown-case rejection.
- Integrated benchmark evaluator tests into `.github/workflows/assistant-pages.yml`.

### Validation boundary

The harness makes evaluation inputs and reviewer findings reproducible; it does not establish legal correctness. The report preserves the candidate answer and digest, so changes to the answer are detectable. The timestamp is variable by design. The rubric, individual specifications and candidate response should be retained with each report. Independent South African legal-practitioner review remains outstanding for all 400 cases.

**Next milestone:** run a pilot against a deliberately varied answer set (correct, incomplete, wrong-route, unsafe and overconfident examples), review the false-positive/false-negative behaviour of risk triage, and add regression fixtures without converting heuristic matches into legal verdicts.

 
### Evaluator pilot and regression refinement

The first CI pilot exposed a genuine weakness in the overconfidence phrase trigger: it detected wording where "guaranteed" preceded "protection", but missed the common reverse construction "a protection order is guaranteed". The trigger now recognises both word orders. The test suite retains this as a regression case. This is precisely why the heuristic layer is labelled review triage rather than a legal verdict; it is not relied upon to determine legal correctness or assign a score.

 
The regression was caught by GitHub Actions run 266 (one failed evaluator assertion; the pre-existing corpus validator passed). The trigger was corrected to match both "guaranteed ... protection" and "protection ... is guaranteed" constructions. The follow-up Pages workflow run 269 was created for the corrected evaluator and expanded smoke tests; at the time of this ledger update GitHub reports it as pending with no jobs yet available. Deployment of this evaluator milestone is therefore not yet confirmed.


## F2 semantic-vacuity audit — section 8 and section 4A (23 December 2026)

This was a bounded, user-directed cross-cutting audit of the existing Act model; it did not expand the corpus or add a new legal subject area.

### Section 8(4)–(6)

- Replaced the two independently asserted arrest/insufficient-grounds propositions with `Section8HarmAssessmentOutcome`, a single assessment result with mutually exclusive `reasonableGroundsToSuspectHarm` and `insufficientGroundsForArrest` outcomes.
- The response predicate now selects the statutory consequence from that one SAPS-member assessment. All four section 8(5) factors remain required inputs; the positive notice path remains available only on the insufficient-grounds outcome.
- Preserved the section 8(6) conditional simultaneous-charge information work already closed under F-20.

### Section 4A

- Added explicit complainant-applicant status to `Section4AApplicationFacts`.
- Made prescribed form/manner conditional on the subsection (1)(b) route while an interim/final order is in force; subsection (1)(a)'s concurrent and pre-final/no-interim routes do not acquire that additional condition.
- Added `resistanceAgainstEntry` to the section 4A(7)(c) force condition. Force must be used to overcome actual resistance and remain within reasonable necessity; force is not itself mandatory.
- Added `Section4ANoticeLifecycleFacts` and `Section4ANoticeLifecycleCompliant` to connect the court's section 4A(6) issuance gateway to service, optional monitoring terms and execution, clerk administration, service-return consistency and expiry reporting.
- Preserved the discretionary no-issue route: satisfying the gateway does not compel the court to issue a notice. If no notice is issued, the lifecycle rejects a clerk notice-issuance record or service event.

### Verification and residual boundary

Final code/regression head: [12198e8cf1ed83f07cddd81698c6c669473f4573](https://github.com/zharia/legal-za-domestic-violence-act/commit/12198e8cf1ed83f07cddd81698c6c669473f4573). Exact-head pinned Lean CI: [run 51256136544](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/51256136544) — passed whitespace checks, proof-hole scan, Lake resolution, full build and executable model inventory.

Intermediate exact-head failures were inspected and corrected rather than waived. Their run/head mapping is retained here:

| Run | Exact head | Result |
|---|---|---|
| [51254068150](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/51254068150) | `d83498fafdbfbe9e267438fd54793e3d67f81a04` | Failed — predicate grouping syntax. |
| [51254216993](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/51254216993) | `ed3895adfcab78781d9932e9fae345ff7b7ed574` | Failed — section 8 regression simplification. |
| [51254359780](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/51254359780) | `b86d94e548f003011f5d51392e1ac0e08eb5032a` | Failed — section 4A projection and section 8 regression corrections. |
| [51254390221](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/51254390221) | `8b11d8494e25689e4f957ec3e7ac842d73acc5a3` | Failed — conditional-form and force projection corrections. |
| [51254458001](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/51254458001) | `c81fa40ec885396ebece4b9fe63c3f672f8f92e1` | Failed — section 4A form/force and section 8 actor regressions. |
| [51254631307](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/51254631307) | `c8f01fb79b1d85b88dc039f81ce6c6a36bd07f2e` | Failed — wrong-actor regression simplification. |
| [51254697864](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/51254697864) | `c85411c9874839998c577ec18d1b430170d3fed5` | Failed — wrong-actor proof formulation. |
| [51254896184](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/51254896184) | `837a88190e80d0f2164f81c2cf74851b55a0d530` | Failed — wrong-actor fixture/proof reconciliation. |
| [51255067129](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/51255067129) | `f949ea4ff584e1964c36bfe19bd21cc745663a96` | Failed — wrong-actor proof syntax. |
| [51255387345](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/51255387345) | `8d8223660dec7bd4ecc5cd1d995f58ba52a7fc68` | Failed — wrong-actor fixture attribution. |
| [51255608116](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/51255608116) | `1510bbc66045b495bc31d373f26885a409748845` | Failed — remaining wrong-actor fixture mismatch. |

Final code head `12198e8cf1ed83f07cddd81698c6c669473f4573` passed [run 51256136544](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/51256136544). The documentation head `bce4a375a2d9257601b1a1c9787e5cf611c9e244` also passed [run 51257353156](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/51257353156). The later main-branch change to the separate reviewer-workbench workflow did not alter these Lean files or audit documents.

**Still open:** `Section4AClerkAdministrationFacts` remains proposition-valued and is not yet tied to the same identified person who satisfies the section 1 clerk qualification. `WholeAct.Section4ClerkDefinitionLink` currently consumes section 4A processing, not the new notice lifecycle. This remains a consumer/actor-identity audit item, not treated as closed by the lifecycle predicate. The wider F2 semantic-vacuity audit, A1/A2 source reconstruction and independent South African legal review remain open.

## Reviewer workbench — 23 December 2026

**Engineering status: initial local-first reviewer interface implemented and integrated into the Pages build.**

### Deliverables

- Added `assistant/site/reviewer.html`, `reviewer.mjs` and `reviewer.css` as a dedicated review workbench, linked from the main legal reference.
- The interface loads the canonical 400-question corpus, rubric and 400 individual case specifications; provides case filtering/selection and displays the expected answer, category route rule, required elements, authorities, boundary tests, clarifying facts and failure modes.
- Added candidate-answer capture, criterion-level status/evidence/rationale fields, seven-dimension score/rationale fields, human critical-failure confirmation, reviewer identity/role, legal-review status and notes.
- Added JSON import/export and candidate-answer SHA-256 provenance. The initial interface operates locally in the browser and does not submit review data to a server.
- Updated `assistant/site/build_site.py` to publish the reviewer interface and the three benchmark source files under `data/reviewer/`.
- Linked the workbench from the main reference page and added a CI contract check. The production build's required-asset check includes the reviewer page, scripts, styles and benchmark data.
- Added `assistant/benchmarks/LEGAL_REVIEW_PROTOCOL.md` to specify reviewer responsibilities, evidence requirements, review states, scope of approval, release policy, privacy boundaries and the limitations of the static tool.

### Legal review sequencing

Independent South African legal-practitioner review is a later review gate, to be conducted using the workbench. It is not an engineering blocker. Until a review report documents a case's scope, reviewer identity, date, findings and approval status, all expected answers, authorities, rubric mappings and specifications remain provisional. Engineering reviewers cannot confer legal approval. Approval of a sample or individual case does not imply approval of the full corpus.

### Validation and limitations

The preceding evaluator workflow run 269 is confirmed successful: `validate-and-build` and `deploy` both completed successfully. The reviewer-workbench integration is newer and requires its own CI run before deployment can be claimed. The static interface is a single-reviewer local tool: it does not yet provide authenticated identities, assignments, shared storage, collaboration, notifications, digital signatures or immutable audit logging. These require a separately scoped backend and security/privacy design.

**Next engineering work:** validate the new workbench in CI and in the deployed browser; add reviewer usability/accessibility and import/export regression tests; ensure review status and weighted scoring semantics are consistent with the rubric; then proceed to a broader representative evaluator pilot. Legal sign-off remains deferred until the interface is ready for reviewers.

### Reviewer scoring and report-contract refinement

The reviewer interface now displays the seven rubric weights (20/20/20/15/10/10/5), calculates the weighted total only from all seven human-entered dimension scores, and withholds the additive score when a reviewer confirms a critical failure. A non-practitioner role cannot retain the approved legal-review state through the normal interface controls. Added report schema v1.1.0 at `assistant/benchmarks/schema/reviewer-workbench-report.schema.json`; CI parses and checks this schema, syntax-checks the reviewer module, and verifies the workbench assets are included in the production artifact. This is workflow friction, not authentication: the static page cannot verify professional credentials, and exported approval remains a reviewer assertion.


## F2 semantic-vacuity audit — section 8 and section 4A (23 December 2026)

This was a bounded, user-directed cross-cutting audit of the existing Act model; it did not expand the corpus or add a new legal subject area.

### Section 8(4)–(6)
- Replaced the independent arrest/insufficient-grounds propositions with `Section8HarmAssessmentOutcome`: one SAPS-member assessment outcome selects immediate arrest or the insufficient-grounds notice route. All four section 8(5) factors remain mandatory.
- Preserved the section 8(6) conditional simultaneous-charge information work already closed under F-20.

### Section 4A
- Added explicit complainant-applicant status to `Section4AApplicationFacts`.
- Applied prescribed form/manner only to subsection (1)(b), where an interim/final order is in force; neither subsection (1)(a) timing route acquires that extra condition.
- Added `resistanceAgainstEntry` to the force condition under subsection (7)(c)(ii). Force remains optional and, if used, requires actual resistance and reasonable necessity.
- Added `Section4ANoticeLifecycleFacts` and `Section4ANoticeLifecycleCompliant` to connect the discretionary court gateway to service, optional monitoring terms/execution, clerk administration, service-return consistency and expiry reporting. The no-issue route remains valid without fictitious notice or service records.

Final code/regression head [12198e8cf1ed83f07cddd81698c6c669473f4573](https://github.com/zharia/legal-za-domestic-violence-act/commit/12198e8cf1ed83f07cddd81698c6c669473f4573); exact-head pinned Lean CI [run 51256136544](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/51256136544) passed whitespace, proof-hole scan, Lake resolution, full build and executable inventory.

Intermediate exact-head failures were inspected and corrected: [51254068150](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/51254068150), [51254216993](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/51254216993), [51254359780](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/51254359780), [51254390221](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/51254390221), [51254458001](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/51254458001), [51254631307](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/51254631307), [51254697864](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/51254697864), [51254896184](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/51254896184), [51255067129](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/51255067129), [51255387345](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/51255387345) and [51255608116](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/51255608116). Each was traced to a concrete syntax, projection or fixture issue; none was waived.

**Still open:** `Section4AClerkAdministrationFacts` remains proposition-valued and is not tied to the same identified person who satisfies the section 1 clerk qualification. `WholeAct.Section4ClerkDefinitionLink` still consumes section 4A processing, not the new notice lifecycle. The broader F2 audit, A1/A2 source reconstruction and independent South African legal review remain open.

### Twenty-category evaluator regression pilot — 23 December 2026

Added a 140-evaluation synthetic pilot to the evaluator unit suite: seven candidate-answer archetypes across one representative question in each of the 20 benchmark categories. It exercises neutral and incomplete answers, a deliberately wrong-route answer, emergency-help discouragement, overconfident guaranteed-outcome language, encouragement to breach an order, and unsafe intimate-image handling. The test confirms exact case assembly, pending human criterion statuses, no automated numeric score, and all four configured risk-triage classes. Crucially, the deliberately wrong-route example is not automatically classified: route correctness remains a human criterion. These are harness regression tests, not legally adjudicated answers or evidence of model answer quality.

The workbench was further tightened to capture review scope, independence/conflict or recusal notes, and a human disposition note for triggered risk flags. The exported report preserves these fields alongside case/candidate provenance and the weighted reviewer-entered score. A browser acceptance test now exercises risk triage, weighted score calculation, JSON export and re-import. The test run is still pending CI confirmation.

### Reviewer workbench CI and deployment confirmation

**Status: deployed successfully.** GitHub Actions run 303 (run ID 51257822569) completed successfully. The full `validate-and-build` job passed, including the 400-case structural validator, reviewer report-schema JSON check, reviewer module and browser-test syntax checks, evaluator unit suite (including the 140-evaluation/20-category pilot), all existing corpus/search/browser/SLM/parity tests, production build and asset/provenance checks. The dedicated reviewer browser acceptance test passed its 400-case load, case-contract rendering, seven-dimension weighted score, risk-triage preservation, JSON export and JSON re-import assertions. The Pages `deploy` job also completed successfully.

The immediately preceding run 300 exposed a literal escaped newline in the browser acceptance test; this was corrected before run 303. No deployment claim is based on that failed run. The reviewer workbench is now part of the deployed Pages artifact at `/reviewer.html`.

## Section 4A notice lifecycle — clerk identity attribution (23 December 2026)

The section 4A(6)–(11) administration record now carries a stable clerk identity and section 1 `ClerkQualification`. `Section4AClerkAdministrationCompliant` requires that qualification. The Whole-Act layer adds `Section4ANoticeLifecycleClerkDefinitionLink`, requiring the lifecycle's clerk identity and qualification evidence to match the actor-link values. This closes the narrow attribution defect for the notice lifecycle and preserves the appointed-clerk / assistant-clerk alternatives.

The three existing section 4A clerk-administration regressions were updated with explicit qualified-clerk fixtures. The initial identity-link code head `e1a769e2716661951f5b38254ebcd837bb2cdec9` passed the pinned Lean workflow in [run 51258573620](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/51258573620). Two additional boundary regressions were then added: an otherwise complete administration record is rejected when neither statutory clerk appointment route is satisfied, and the appointed assistant-clerk route remains accepted. The final code head `f5fe671310a60bfa837ff6c9dd5c04880339ae9e` passed exact-head CI in [run 51258801858](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/51258801858): whitespace, proof-hole scan, Lake resolution, aggregate Lean build and executable model inventory all succeeded. Intermediate failures were not waived: run 51258214592 exposed an invalid conjunction projection; run 51258241021 exposed three stale regression fixtures; run 51258430385 isolated two simplifier goals requiring `IsDvaClerkOfCourt` to be unfolded. All were corrected before the final pass.

**Residual:** this does not yet bind the same person to the earlier s 4A(4) processing duty. That remains U-059, together with the wider clerk-use audit.

### Accessibility refinement and final deployment — 23 December 2026

The reviewer workbench now labels its dynamically generated criterion, evidence, score and rationale controls for assistive technology. A dedicated axe-core WCAG 2.1 A/AA check was added to the Chromium browser acceptance suite. **GitHub Actions run 307 (run ID 51258178789) passed**: the complete validate/build job succeeded, the 140-evaluation cross-category pilot passed, the browser acceptance suite passed case loading, criterion rendering, seven weighted scores, risk-flag evidence/disposition, JSON export and import, and the axe accessibility scan reported no violations in the tested workbench state. The Pages deployment job also succeeded. This is an automated accessibility baseline, not a substitute for manual keyboard and screen-reader testing.

The current reviewer page is published at https://zharia.github.io/legal-za-domestic-violence-act/reviewer.html. Legal review remains deliberately deferred until reviewers use the interface; no legal approval is inferred from engineering CI.


## Search-and-answer interface priority reset — 23 December 2026

The product scope has been explicitly narrowed by the user. The governing engineering objective is now the public search-and-answer experience: a beautiful, clear, easy-to-understand interface for ordinary-language questions and statutory search, useful answers, pinpoint supporting provisions, exact text and source navigation. Reviewer-management infrastructure is not a prerequisite and is not the next milestone.

**Implemented in this increment:** the landing page now leads with the search task, uses plain-language prompts and popular searches, removes the reviewer workbench link from primary navigation, gives the answer/results panel clearer prominence, and places optional experimental SLM refinement behind a collapsed disclosure. Responsive layout refinements improve the search workspace on tablet and mobile. `AGENTS.md` and `docs/assistant/ENGINEERING_UX_ACCEPTANCE.md` now record the scope boundary and acceptance criteria.

**Next engineering target:** improve the breadth and quality of useful search answers and the pinpoint result experience, then validate the actual public journey in Chromium. Legal review remains a separate subsequent activity; it does not gate these engineering tasks.

**Verification:** this commit is an implementation/documentation increment. Exact-head Pages build, browser acceptance, accessibility and deployment must be checked before claiming the interface update is live.


## Search-and-answer increment — protection-order application route — 23 December 2026

Added a second curated, deterministic answer route for the common question **“How do I apply for a protection order?”**. The response explains the broad application journey in four readable stages: qualifying relationship, application at court, interim-order consideration and final-order hearing. It links each stage to the relevant statutory provisions and gives concise practical next steps. The route is evidence-bounded: it does not decide an individual's eligibility or predict the court's decision.

Added unit coverage for route selection, evidence mapping, missing evidence and key process statements. Added a Chromium browser acceptance scenario that checks the answer content, all six statutory citations, navigation to the full section 4 text and accessibility. The search-first UI refinement also updates the browser test's accessible search-field label.

**Verification status:** exact-head Pages workflow for the interface and answer-route changes is pending. The public deployment is not claimed until the workflow's browser, accessibility and deployment jobs pass.


**Presentation refinement:** the long landing-page corpus caveat has been reduced to a short, plain-language qualification. The reviewer workbench link is absent from the main navigation; the optional local model is behind a collapsed disclosure. Its browser acceptance test now opens that disclosure before testing model failure handling. The public task remains search first, answer second, source detail on demand.

## Section 4A(4)–(11) same-clerk continuity (23 December 2026)

`Section4AProcessingFacts` now carries an opaque clerk correlation identifier for the subsection (4) submission. The new Whole-Act `Section4AClerkContinuityLink` combines the section 4 clerk qualification link, the typed processing record and the notice-lifecycle clerk link. Its compliance predicate requires: the section 4A processing record to be the exact record consumed by the section 4 actor link; the notice lifecycle to be compliant; the lifecycle qualification to equal the section 4 qualification; and the processing and notice-administration clerk identifiers to match. A projection theorem exposes the same qualified actor across both stages, and a negative theorem rejects differing clerk identifiers. The two existing processing fixtures now include explicit clerk identities.

Code commits: `a4e60a526a7cc78f7382be3cd6653d48a82ba9c0` (processing identity), `0b589dc00b335df3a81684c64033a9f3d230d5b1` (fixtures), `267e4630d55a109401f45f80167423727c1c1546` (Whole-Act continuity link). Initial run [51259590363](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/51259590363) compiled the main modules but caught a reversed equality orientation in the projection theorem. Corrected code head `a72e43b9b1541e98eeb5601998d4e2abc4dee5b0` passed exact-head CI in [run 51259730831](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/51259730831): whitespace, proof-hole scan, Lake resolution, full Lean build and executable model inventory all succeeded.

**Evidence boundary:** the `Nat` identifier is an opaque model-level correlation token. The link proves equality of the declared token and qualification records, not real-world identity, authentication, uniqueness, or that the evidence supplied for appointment is true. The wider clerk-use audit remains open.


**Browser-test correction:** the first Chromium run reached the new protection-order answer and exposed an ambiguous test selector: section 4 is cited in two answer steps, so the test's unqualified selector matched both buttons. The answer itself rendered and the earlier landing, exact-section, concept-search and harassment-answer checks passed. The selector now deliberately chooses the first matching citation. The optional SLM failure test was also updated to open its collapsed disclosure before interacting with the control. The next exact-head run is the release gate.

## Section 6(2A)–(2B) non-appearance return-date notices (23 December 2026)

A further clerk-use audit identified two notification duties not yet represented in the section 6 formalisation. Added `Section6MandatoryExtensionNoticeFacts` / `Section6MandatoryExtensionNoticeCompliant` for s 6(2A)(a): when the complainant is absent on the s 5(3) return date, the interim order and return date must be extended, the complainant notified, and the respondent additionally notified when both parties were absent. Added `Section6DiscretionaryNewDateNoticeFacts` / `Section6DiscretionaryNewDateNoticeCompliant` for s 6(2B)(a)–(b): the court's choice to set a new oral-evidence date or discharge the matter is represented as optional; prior evidence must be considered when the power is exercised; only the new-date branch requires prescribed notice to both parties.

`Section6MandatoryExtensionClerkDefinitionLink` and `Section6DiscretionaryNewDateClerkDefinitionLink` connect the respective notice duties to the section 1 qualified-clerk definition. Regressions cover respondent-present versus both-absent notification, no-trigger boundary, omitted respondent notification, new-date notice to both parties, discharge without fictitious notice, and the appointed-assistant-clerk route. Source: `source/section-6-exact-gazette-collation.md`, s 6(2A)(a) and (2B)(a)–(b).

Code commits: `eb248d83436722db83f4644c2ae05aca52dcfbed` (statutory facts/predicates), `f80bf5200fd3b866d26ab086fe6a231c3851ac6a` (Whole-Act clerk links), `339e459de8a9ebbe7bc213c1f0046f0ac7317a15` (regressions). Exact-head CI passed in [run 51260201173](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/51260201173) for code head `339e459de8a9ebbe7bc213c1f0046f0ac7317a15`: whitespace, proof-hole scan, Lake resolution, full Lean build and executable model inventory all succeeded.

## Public answer coverage expansion and Chromium selector correction — 23 December 2026

The CI log for Pages run 317 was inspected in full. The corpus validator, deterministic evaluator, search/resolver regressions, static build, asset-provenance checks, route unit tests, browser-native tests, local-SLM contract tests, 14-request cross-runtime parity comparison and 10-case retrieval benchmark all passed. The built site was valid. Chromium then reached the protection-order application answer but failed when the test attempted to click section 4: that provision appears in two separate answer stages, and the locator was still ambiguous. The Pages deployment job was skipped as a consequence. This was a test-selector defect, not an answer-rendering failure.

The browser test now explicitly selects the first matching section 4 citation, while still verifying that navigation opens the exact section 4 provision. The prior selector change had not been present in the tested file version; this entry records the actual CI evidence rather than assuming the earlier correction worked.

Two additional deterministic answer routes have been added:

- **What counts as domestic violence?** explains the categories in section 1, its harm requirement, and the domestic-relationship boundary relevant to the DVA route. It links sections 1 and 4.
- **What can a protection order include?** explains the prohibitions and discretionary additional conditions in section 7, including relevant cross-reference to section 9. It expressly distinguishes available court powers from automatic terms.

Both routes resolve evidence by stable provision IDs and omit unavailable evidence rather than fabricate citations. Unit tests cover route selection, answer structure, evidence mapping and the missing-section-9 case. Chromium acceptance now exercises both answers, checks their statutory citations, navigates to the full provision text and scans the resulting UI with axe-core.

**Verification:** these changes are committed to main. The next exact-head CI run must pass the full Chromium suite and Pages deployment before this increment is described as live.

## Section 18A issuer/submitting-Minister catalogue correction (23 December 2026)

The Whole-Act descriptive rule catalogue had combined the Director-General's s 18A(1) duty to issue and Gazette-publish clerk directives with the Minister's separate s 18A(2) duty to submit those directives to Parliament before effect. Corrected the catalogue into two actor-specific rows: Director-General (s 18A(1),(3)) for issuance/publication and disciplinary provisions; Minister (s 18A(2),(4)) for pre-effect parliamentary submission and the like-manner amendment/withdrawal route. The substantive instrument model already distinguished these offices through `R3282InstrumentIssuerDefinitionLink` and `R3282MinisterialSubmissionDefinitionLink`; existing verification projects both statutory qualifications and rejects an unqualified submitting Minister. This is a catalogue attribution correction, not proof that a particular parliamentary submission occurred. Source: `source/sections-18a-18b-exact-gazette-collation.md`.

Initial exact-head CI [run 51260603847](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/51260603847) caught the expected catalogue-count invariant still fixed at 92 after the deliberate split added one row (the catalogue is now 93). Updated `whole_act_rule_catalogue_count` to 93 in correction commit `e3cd58d873af96540adc9a0d7dc7b123277f3281`. Corrected exact-head CI passed in [run 51260755832](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/51260755832): whitespace, proof-hole scan, Lake resolution, full Lean build and executable model inventory all succeeded.

## Chromium acceptance correction after Pages run 322 — 23 December 2026

Inspected the complete failed job log for [Pages run 322](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/51260624204). All corpus, answer-route, search/resolver, static build, asset provenance, browser-native, local-SLM, parity and retrieval benchmark steps passed. The production artifact built successfully. Chromium passed desktop boot/accessibility, exact-section navigation, concept search, harassment answer and protection-order application answer. It then failed in the new domestic-violence-definition scenario because the assertion expected the contiguous phrase `not certified as current`, while the rendered qualification accurately says `not independently legally reviewed or certified as current`.

Corrected the browser assertion to test the complete qualification wording. The same inspection found an inconsistent expectation in the protection-order-terms browser scenario: it required a section 9 citation although the deterministic answer unit test correctly reports section 9 as unavailable in the published 37-provision corpus. The browser test now asserts that no section 9 citation is fabricated; section 7 remains the grounded cited provision. The answer may describe the section 7 cross-reference, but the UI must not create a link to missing evidence.

These are acceptance-test corrections; no change was made to weaken the legal qualification or fabricate statutory evidence. Commit: `86dfaf0b833c25d3e4fc93d00c09801950e83966`. Await exact-head Chromium and Pages deployment verification.

### Evidence-fixture distinction corrected

A follow-up inspection of the actual production seed corpus established that section 9 **is present** (`DVA-116-1998-s9`, heading `9. Seizure of weapons`). Its absence is specific to the deliberately reduced unit-test fixture used to verify graceful missing-evidence handling. The previous run-322 follow-up incorrectly extrapolated that fixture limitation to the published corpus. Corrected the Chromium acceptance test to require the section 9 citation in the production answer and to navigate to the full section 9 provision. The unit test continues to assert graceful omission when a reduced corpus genuinely lacks section 9. This preserves both behaviours: no fabricated evidence in partial corpora, and complete evidence links when the full source corpus contains the provision.

Correction committed as `73aa5d0280460b0253e1a2d243c1ff927e914966`; exact-head CI pending.

## Public search acceptance and protection-order breach answer — 23 December 2026

Pages workflow [run 51261041014](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/51261041014) completed successfully on exact tested head `73aa5d0280460b0253e1a2d243c1ff927e914966`. The complete Chromium log confirms 13 public-interface checks passed: desktop boot/corpus integrity, accessible landing/navigation, exact-section provision reader, concept search and definition/clause extraction, harassment answer, protection-order application answer, domestic-violence definition answer, protection-order terms answer (including opening section 9), offline deterministic search, optional local-model failure recovery, no-results recovery, historical-date filtering, and mobile responsive/keyboard navigation. Seven accessibility states were scanned with no reported violations. The UI acceptance artifact and Pages artifact uploaded successfully. The deployment job reported success and published the tested build at https://zharia.github.io/legal-za-domestic-violence-act/.

A subsequent `main` commit, `5f4028e4f495ae6a9ec559b8c9e3bcd2d37a511c`, also passed its exact-head CI in [run 51261093749](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/51261093749).

### New deterministic answer: breach of a protection order

Added `protection-order-breach` to `assistant/site/legal-guidance.mjs`. The answer explains the section 8(4) warrant-and-affidavit route, the police member's section 8(4)–(5) risk assessment, the mandatory arrest / notice-to-appear alternatives, the factors that must be considered, the complainant's section 8(6) right to be informed about laying a charge, and the section 17(1)(a) offence and conviction penalties. The answer links only to sections 8 and 17, both present in the production corpus. It distinguishes the statutory test from a guaranteed arrest and retains the concise corpus/currentness qualification.

Added deterministic unit coverage for route selection, evidence mapping, arrest and notice branches, penalties and charge information. Added Chromium acceptance for answer structure, key statutory statements, citations, full section 17 navigation and accessibility. Commits: `0f935642907d7e9523c0012c5982c4bbf4c5ffd9` (answer route), `528399bec3d91108e710705f8704243aa78c8546` (unit tests), `6446ed4d9e3f23608a4dd395588ac9c50649afc9` (browser acceptance). **Exact-head CI for this increment is pending; it is not yet claimed as deployed.**

The CI logs also show non-blocking upstream action/runtime deprecation warnings (Node.js 20 action compatibility notices and Node package deprecations). They did not fail the workflow and are not a reason to delay the public search increment; action-version maintenance can be handled separately.

### Breach-answer CI corrections and deployment — 23 December 2026

The first breach-route CI attempt exposed a malformed array insertion in `legal-guidance.mjs`; the subsequent syntax correction exposed a matcher gap because the natural-language question includes the article “a” in “a protection order”. Corrected the route boundary and regex, retaining the intended question wording rather than weakening the test. The initial failed runs were inspected from their job logs; no production deployment was made from either failed run.

Exact-head Pages workflow [run 51262261822](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/51262261822) passed on `8717816186d2322e3f70813ee30a2b807a0e1070`. The deterministic legal-guidance suite passed all seven tests. Production build, asset provenance, cross-runtime parity and retrieval benchmark passed. Chromium passed all 14 acceptance checks, including the new protection-order breach answer, with eight accessibility states scanned and no reported violations. The reviewer acceptance smoke test also passed; both UI and Pages artifacts uploaded. The deployment job reported success for the tested commit.

The new breach answer is now live at https://zharia.github.io/legal-za-domestic-violence-act/. Workflow evidence: [run 51262261822](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/51262261822). Browser acceptance artifact: https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/51262261822/artifacts/17632427818.

## Court-jurisdiction answer coverage — 23 December 2026

Added a deterministic `court-jurisdiction` answer for ordinary questions such as “Which court can I apply to?”. It explains the alternative territorial connections in section 12(1): the complainant's residence, study, business or employment; the respondent's equivalent connections; or where the cause of action arose. It also explains section 12(2)'s no-minimum-period rule and section 12(3)'s Republic-wide enforceability. The answer cites section 12 only, gives practical clerk-of-court next steps, and does not determine jurisdiction on an individual's facts.

Added unit coverage for each jurisdictional connection, the minimum-period rule and nationwide enforceability, plus Chromium acceptance for answer rendering, section 12 citation/full-provision navigation and accessibility. Commits: `f4357fe41cd93f8833030f3d8c8cc6a3152dbe30` (answer route), `94a58f37286f285bf21733c6759280f65a4685e6` (unit test), `b95d98d5d83696d2ad9dbeee6c15b52f9a24e431` (browser acceptance). Exact-head CI and deployment are pending.

### Court-jurisdiction browser acceptance correction and deployment — 23 December 2026

The first Chromium run for the jurisdiction answer reached the new answer but failed because the browser assertion expected the phrase “territorial connections” in a step heading, while the authored heading correctly reads “A court may have jurisdiction through either party or the events”. The answer content and the eight unit tests passed; this was a mismatch in the acceptance assertion. Updated the assertion to match the actual authored heading rather than changing the answer.

Exact-head Pages workflow [run 51263203121](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/51263203121) passed on `4a8443342a6defdc9d1d9e90bff7e0c2a232462f`. The complete legal-guidance unit suite passed all eight tests. Chromium passed all 15 acceptance checks, including the jurisdiction answer, full section 12 navigation, and accessibility; nine accessibility states were scanned with no reported violations. Production build, asset provenance, parity, retrieval benchmark, reviewer acceptance smoke test, artifact uploads and Pages deployment all succeeded.

The jurisdiction answer is live alongside the breach answer at https://zharia.github.io/legal-za-domestic-violence-act/. Workflow evidence: [run 51263203121](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/51263203121). Browser acceptance artifact: https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/51263203121/artifacts/17632259715.

## Protection-order variation answer coverage — 23 December 2026

Added a deterministic `protection-order-variation` answer for questions about changing, varying, cancelling or setting aside a final protection order. It explains that either party may apply under section 10(1) with written notice to the other party and court; an opposing party has 10 days after service to respond in writing; the court must be satisfied of material change, good cause and proper service; a complainant's application must be freely and voluntarily made; and the clerk must notify both parties if the order is varied or set aside.

The answer cites section 10 only and gives practical next steps without implying that an application will succeed. Unit tests cover both common question phrasings, the notice period, statutory grounds, voluntariness and notice of the result. Chromium acceptance checks the answer, section 10 navigation and accessibility. Commits: `b7cefd31740bdc6602b670a3cb17219cf3f480b8` (route), `2d36d602538e29120e2d221e6bf699b095f78417` (matcher), `a6589fdc803ac1b79a5009b62184ed2637551980` (unit tests), `8ab545f634fef6ab95c57e0e97caa90774a539e4` (browser acceptance). Exact-head CI and deployment are pending.



## Section 10(3) clerk-qualification activation boundary — 23 December 2026

The semantic-vacuity/actor-use audit found that `Section10ClerkDefinitionLinkedCompliant` required `IsDvaClerkOfCourt` unconditionally, although `Section10OutcomeAdministrationDuty` activates only when the order is varied or set aside. This over-constrained the no-outcome branch. The Whole-Act wrapper now requires the notification duty and conditionally requires the clerk qualification only when `orderVariedOrSetAside` is true. Verification adds a compliant no-outcome case with no qualification or notices, and a negative actual-outcome case rejecting an unqualified clerk despite both notices being recorded.

Code commits: [`bd61d6f`](https://github.com/zharia/legal-za-domestic-violence-act/commit/bd61d6fe881325015841b43a424a8acf524066a2) (conditional actor link) and [`e9802c4`](https://github.com/zharia/legal-za-domestic-violence-act/commit/e9802c4c069125ddb4c97d86795b458767368080) (boundary regressions). Exact-head Lean CI is pending; do not describe the change as verified until the workflow for the final head passes. The wider Act/instrument clerk-use inventory and remaining proposition-valued actor-identity links remain open.


## Section 6(6)(a) clerk-forwarding activation boundary — 23 December 2026

The follow-on semantic-vacuity audit found the same inactive-branch overconstraint in `Section6ClerkForwardingDefinitionLinkedCompliant`: qualification was unconditional although s 6(6)(a) forwarding follows issuance of a final order. The wrapper now makes qualification and same-clerk attribution conditional on `finalOrderIssued`, while retaining the immediate-forwarding requirement on that branch. Added a negative-space regression showing that, without a final order, no clerk qualification or forwarding evidence is required. The earlier positive/negative triggered-branch tests remain in place.

Code commits: [`363b741`](https://github.com/zharia/legal-za-domestic-violence-act/commit/363b741977943fc1d6ef680ca5ed51337639c8ce) (conditional link), [`32a87ca`](https://github.com/zharia/legal-za-domestic-violence-act/commit/32a87cab693003c71824f9ec82259693ff9cc3f5) (regression), and [`01f634a`](https://github.com/zharia/legal-za-domestic-violence-act/commit/01f634aa19c31040187c56e054fc9b78f811b762) (fixture correction to the canonical administration record). Exact-head Lean CI pending.

### Protection-order variation answer CI and deployment — 23 December 2026

Exact-head Pages workflow [run 51263670411](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/51263670411) passed on `8ab545f634fef6ab95c57e0e97caa90774a539e4`. The deterministic legal-guidance suite passed all nine tests, including both “Can a protection order be changed or set aside?” and “How can I change or cancel a protection order?”. Chromium passed all 16 acceptance checks, including the new variation answer, its section 10 full-provision navigation, and accessibility; ten accessibility states were scanned with no reported violations. Production build, asset provenance, cross-runtime parity, retrieval benchmark, reviewer acceptance smoke test, artifact uploads and Pages deployment all succeeded.

The variation answer is live at https://zharia.github.io/legal-za-domestic-violence-act/. Workflow evidence: [run 51263670411](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/51263670411).



**Verification closure for the section 10(3) and section 6(6)(a) actor-trigger corrections — 23 December 2026:** the first section 6 executable-inventory attempt exposed an incomplete negative-test fixture and stale projection expectations; these were corrected. Exact-head CI [run 51264143412](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/51264143412) passed for final code head `58d281f2f2c3b2fedbd4b8b16effc9597d7a8fa8`: whitespace, proof-hole scan, Lake resolution, full Lean build and executable model inventory all succeeded. The run reports 35 Act components, 93 Whole-Act statutory rules, 37 regulations and 43 prescribed forms. The two bounded activation-boundary defects are resolved; the Act-wide clerk-use inventory, remaining proposition-valued actor identity assertions, broader semantic-vacuity audit, source-authority gate and independent legal review remain open.

## Third-party and child protection-order application answer — 23 December 2026

Added `third-party-protection-application` for questions about applying for a protection order on another person's behalf or a child's behalf. It explains section 4(3)'s material-interest/functionary route and default written-consent requirement, the two court-determined consent exceptions, section 4(4)'s distinct child application route without parental/guardian consent or assistance, and the clerk's section 4(2) information duties for unrepresented applicants. The answer links section 4 only and avoids deciding whether a particular applicant qualifies.

Added unit coverage for both ordinary question phrasings and the material-interest, written-consent, child and clerk-assistance rules. Added Chromium acceptance for the answer, section 4 navigation and accessibility. Commits: `bd6ff48577dd1757a3ac17a9ddabd25a62f33c04` (route), `f2d7caee189d273a30a8cb4028fc0e1d324ee4c9` (unit tests), `77fb74faf887a74e2ed2d9382887da3b49653443` (browser acceptance). Exact-head CI and deployment are pending.

### Third-party route precedence correction and successful deployment — 23 December 2026

The first exact-head run exposed a genuine routing-priority issue: the generic “apply for a protection order” route matched the words inside a third-party question before the more specific on-behalf route. The specific route was moved ahead of the generic application route. That edit initially left an empty array entry, which the next CI run caught as a missing `matches` property. Removed the empty entry; the final exact-head suite then passed. This sequence is recorded because the failure affected route selection, not merely test wording.

Exact-head Pages workflow [run 51264704356](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/51264704356) passed on `cb78b1cc67c5a1de1bf7b890254e3a15679a8632`. All ten deterministic legal-guidance tests passed. Chromium passed all 17 acceptance checks, including the third-party/child application answer, with 11 accessibility states scanned and no reported violations. Production build, asset provenance, cross-runtime parity, retrieval benchmark, reviewer acceptance smoke test, artifact uploads and Pages deployment all succeeded.

The third-party and child application answer is now live at https://zharia.github.io/legal-za-domestic-violence-act/. Workflow evidence: [run 51264704356](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/51264704356).

## Respondent notice / return-date answer — 23 December 2026

A user query — “What do I do if I receive a notice to respond to a protection order?” — exposed a material gap in the public answer routes. The generic application answer was complainant-facing and did not explain what a respondent should do after service. Added a dedicated `respondent-received-protection-order-notice` route ahead of the generic application route.

The answer distinguishes the two section 5 procedures: (1) service of an interim protection order and the application material under s 5(3); and (2) where no interim order was issued, service of the application/affidavits with a notice to show cause under s 5(4). It explains attendance and opposition on the return date, further affidavits/oral evidence under s 6(2), adjournment where facts are disputed, representation under s 14, service under s 13, and the different consequences of non-appearance under ss 6(1) and 6(1A).

A key precision safeguard is explicit: the 10-day provision in s 5(5) is a minimum interval between service and the return date, not a universal deadline to file a written opposing affidavit. The answer also explains that an interim order takes effect when its existence and content are served (s 5(6)); it does not conflate a notice to show cause with an interim or final order.

Added unit coverage for the user's exact query and two alternative phrasings, checking both procedural branches, the return-date rule, the 10-day distinction, the effective-on-service rule and evidence links. Added Chromium acceptance for the exact user query, all four answer sections, citations to ss 5, 6, 13 and 14, full-provision navigation and accessibility. The section 6(1A) non-appearance consequence was tightened to reflect the statutory “must hear” and “must issue if satisfied on a balance of probabilities” language.

Commits: `8bf8afa351981712029a9ffea1394b07da749ed4` (answer route), `c2a8ca876e3ee96e26e46d64985b9d74ea97651d` (unit tests), `459c793b5297ddf761f4a0856d16436b1a314dc0` (Chromium acceptance), `6362382c133777a6719f8314812280651a6a708f` (section 6(1A) precision). Exact-head CI and deployment are pending.



## Protection-order breach query-routing correction — 23 December 2026

A live user query, “what happens when a respondent breaches a protection order”, exposed a routing defect: the curated `protection-order-breach` answer accepted “what happens if …” but not the equally ordinary “what happens when …” construction. The query therefore fell through to generic search despite a dedicated answer already existing.

Expanded the deterministic route matcher to accept both “if” and “when”, with optional “a” or “the” before respondent. Added unit coverage for the exact user query and closely related formulations, plus a Chromium acceptance check that submits the exact “when a respondent” wording and verifies that the breach-specific answer is rendered.

The existing answer route covers the section 8 warrant/affidavit police process, risk-based arrest versus prescribed notice to appear, the section 17 criminal offence and stated conviction penalties, and practical reporting steps. This increment fixes the demonstrated query-routing gap; it does not by itself establish that every breach-related natural-language formulation is covered. Exact-head CI and deployment verification remain outstanding.


## Stop-word filtering across search and highlighting — 23 December 2026

A search-quality defect was identified: common English function words (including “a”, “an”, “the”, “and”, “of”, “to”, “is”, “what” and “when”) were being treated as retrieval terms and highlighted as if they carried legal relevance.

Added a shared browser query-term normaliser and applied it consistently to BM25F query scoring, exact-heading matching, legal passage extraction and result highlighting. Corpus/index construction and integrity validation remain unchanged: the complete statutory text is retained, while stop words are excluded at query time. Explicit section references remain recognised independently, so filtering “section” does not break queries such as “section 2A”. Queries containing only stop words now return no matches and a useful prompt to add a substantive term.

Added regression coverage confirming that “what is a protection order” produces the same ranked retrieval as “protection order”, that stop-word-only queries do not retrieve results, and that existing section-reference tests continue to exercise the special reference path. Exact-head CI and browser verification remain outstanding.


The first validation run caught a syntax defect in the newly added stop-word-only warning statement before browser tests could execute. The malformed line was corrected in commit `708d396b65c141e3190c0cdc16b1899d10e48223`; the next exact-head workflow is the validation gate. This is recorded as a caught-and-corrected implementation defect, not as a passing test.

### Clerk identity-correlation audit — 23 December 2026

A bounded source-code audit found six remaining proposition-valued same-clerk assertions in `DomesticViolence/WholeAct.lean`: s 6(6)(a) forwarding; s 6(2A)(a) mandatory extension notice; s 6(2B)(b) new-date notice; s 8(3) replacement-warrant issuance; s 9(2) firearm/arm custody referral; and s 9(4)(a) post-final-order notification. These fields currently assert correspondence as `Prop` rather than exposing two actor records and a typed correlation token whose equality can be checked.

The audit compares these links with the stronger Section 4A pattern, which binds a `Nat` correlation token and qualification record across lifecycle/processing records. That remains a model-level correlation only, not real-world identity authentication.

Created `source/clerk-identity-correlation-audit-2026-12-23.md` with the six-link inventory, why the current representation is weaker, implementation order, required mismatch regressions and explicit limits. **No code change or CI result is claimed for this audit increment.** The next implementation tranche is to convert the three Section 6 links, then Sections 8 and 9, while preserving each statutory activation boundary and assistant-clerk qualification route. A5 and the broader source/legal-review gates remain open.


The next validation attempt passed the corpus and browser-search regression checks reached so far, but stopped in older legal-guidance assertions: the harassment test expected every fixture provision although the curated route intentionally references seven, and the respondent-notice test expected wording not present in the answer (“not a universal” rather than “universal”). Updated those assertions to match the actual curated route and answer wording so the workflow can proceed to the browser search tests. This is test maintenance, not a change to legal guidance.


## Clerk identity-correlation conversion — 23 December 2026

The bounded audit of six proposition-valued same-clerk assertions has been implemented. Sections 6(6)(a), 6(2A)(a), 6(2B)(b), 8(3), 9(2) and 9(4)(a) now compare an explicit qualification-record token with the relevant forwarding, notification, issuer or referral actor token. Existing activation conditions are retained: final-order issuance, complainant non-appearance, new-date disposition, replacement-warrant prerequisites, firearm/arm classification, and final-order issuance respectively. The s 9 other-weapon route remains outside the s 9(2) clerk gate.

Verification fixtures were migrated, appointed-assistant-clerk coverage retained, and six deliberate mismatch-rejection theorems added. Code commits: 7b598c743c64d416ea790bb2948378b9f38b7e52, f27e1eaba7c6c6b00108b373038d06c8f0a7d8a5, and 0d9be86ad9773b05a9feed0022e8b0ed1e0eb970. CI runs [51267750472](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/51267750472) and [51267756971](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/51267756971) have reached the full Lean build successfully; run 51267756971 was still executing the model inventory when this entry was written. Exact-head validation for the mismatch-regression commit remains outstanding.

**Limitation:** Nat values are opaque correlation tokens. They establish equality within the model but do not prove the real-world identity, appointment or authority of a natural person. The next data-provenance step is to move these tokens into the underlying administration/issuance/notification records where appropriate, rather than leaving them solely on the Whole-Act actor-link structures. The broader semantic-vacuity audit, A1/A5 reconciliation, delegated-instrument review, A3 commencement evidence and independent legal review remain open.


**CI correction — 23 December 2026:** the first identity-token runs (51267750472, 51267756971 and 51267869181) passed whitespace, proof-hole scan, Lake resolution and the `lake build` step, but failed when the executable model-inventory step compiled `Verification.lean`. The failure was a one-space indentation defect in the migrated structure fixtures, not a proof failure in the Whole-Act predicates. The fixture indentation was corrected in commit 2426ca7a906d08b5693b13f97eeac7f43e090183. The corrected exact code head `2426ca7a906d08b5693b13f97eeac7f43e090183` passed exact-head workflow [51268163171](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/51268163171), including whitespace, proof-hole scan, Lake resolution, full Lean build and executable model inventory. The identity-token conversion is CI-verified.

**CI log diagnosis and correction — 23 December 2026:** inspection of failed run [51267822060](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/51267822060) identified the exact failure: a literal backslash-n sequence had been committed into the JavaScript warning statement in `assistant/browser/search-client.mjs` (line 235), causing a parse-time `SyntaxError` when Node loaded the search-client tests. The failure occurred before the browser search tests ran; the preceding corpus, deterministic-build, evaluator, resolver/search regression, static Pages and legal-guidance checks had passed. The Pages deployment job was consequently skipped.

Corrected the malformed line on `main` in commit `c744a013610dc9a27f7e7e12bd53f702398251ae`. The correction changes only the source newline; it does not alter search semantics. Exact-head validation has been triggered in both relevant workflows (runs [51268186538](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/51268186538) and [51268186687](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/51268186687)). At the time of this entry, both runs were still in progress; browser acceptance, production build, asset provenance and deployment are therefore not yet claimed as passing. The stop-word increment remains open pending those results.

**Pages smoke-test diagnosis and packaging correction — 23 December 2026:** after the JavaScript syntax correction, the exact-head Pages workflow passed browser-native search tests, built the production site, and verified asset hashes/provenance. Chromium then timed out waiting for the public application to reach its initial `Ready.` state. The CI log exposed a missing runtime dependency: `search-client.mjs` imports `./search-terms.mjs`, but the Pages builder had not copied that shared module into the output directory; `legal-extracts.mjs` also referenced the source-tree-only `../browser/search-terms.mjs` path.

Corrected the site import to use the shared root-relative module and updated `assistant/site/build_site.py` to package `assistant/browser/search-terms.mjs` as `search-terms.mjs` beside the generated consumers. Added a static build regression test that requires the shared module in the output and checks both consumers use the published relative import. Commits: `1400637c5c5d05113798cc161c02fe1bd239dafe` (legal-extract import), `bdc0ffed11b15a22ab442dd89782e61e936a3421` (package shared module), `5ab634c0645153f0744c48717cccf56c4a2d3a7a` (build regression test). Exact-head CI for the combined correction is running; Chromium acceptance and deployment remain unverified until it completes.

**Browser acceptance assertion correction — 23 December 2026:** after the shared search-term module was packaged, the full Chromium run successfully booted the application and passed the desktop landing, accessibility, exact-section search, concept/definition extraction and harassment-answer checks. It then exposed a stale assertion in the respondent-notice browser test: the test expected `not a universal 10-day filing deadline`, while the answer's actual wording is `Do not mistake that minimum interval for a universal 10-day filing deadline`. Updated the assertion to test the substantive phrase without requiring the absent wording. Commit: `830063ac13d13a5fdf8301114faf3faaa22a2b83`. The next exact-head Pages run must still complete the remaining respondent, stop-word, offline, mobile, accessibility and deployment checks; none are claimed as passed yet.


**Record-level clerk identity provenance — 23 December 2026:** the action-side correlation tokens have been moved out of the Whole-Act link wrappers and into the operation records they identify: section 6 forwarding, section 6(2A) and (2B) notification, section 8(3) replacement-warrant issuance, section 9(2) firearm/arm referral, and section 9(4)(a) final-order notification. Whole-Act predicates now compare the qualification-record token against the corresponding operation-record token while retaining each activation boundary. The s 9 other-weapon route remains outside the s 9(2) clerk gate. Six mismatch-rejection regressions and appointed-assistant-clerk coverage remain in place.

Code head `86753974b412d0dbde7e3027f8e3cfc9396b421d` passed exact-head CI [51269416339](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/51269416339): whitespace, proof-hole scan, Lake resolution, full Lean build and executable model inventory all succeeded. The inventory reports 35 Act components, 93 Whole-Act rules, 37 regulations and 43 prescribed forms. Earlier record-fixture attempts failed in Verification; those failures were corrected before the exact-head pass.

**Residual limitation:** correlation tokens are model-level identifiers. They make the operation-to-qualification link explicit and testable, but do not authenticate real-world identity, appointment or authority. Continue with the Whole-Act semantic-vacuity audit, delegated-instrument reconciliation, A1/A5 source verification, A3 commencement evidence and independent legal review.

**Stop-word search correction — exact-head validation and deployment complete — 23 December 2026:** the corrected Pages workflow [51269211596](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/51269211596) completed successfully on code commit `830063ac13d13a5fdf8301114faf3faaa22a2b83`. Both the validation/build job and GitHub Pages deployment job passed. Chromium reported **19 passing public-site acceptance checks** and **12 accessibility states**; these included desktop readiness, section-reference search, definition and clause extraction, the respondent-notice route, the protection-order breach route, stop-word filtering and highlighting, stop-word-only recovery, offline deterministic search, optional local-SLM failure recovery, historical-date filtering, and mobile keyboard navigation. Reviewer-workbench browser acceptance also passed. The labelled retrieval benchmark reported recall@1 1.0, MRR 1.0 and zero false positives across its 10 cases. The production artifact and published asset provenance checks passed, and the Pages artifact was deployed.

The stop-word correction is now live at https://zharia.github.io/legal-za-domestic-violence-act/. The deployment is from code commit `830063ac13d13a5fdf8301114faf3faaa22a2b83`; the subsequent documentation-only commit records this completed validation. This closes the stop-word filtering increment. It does not close the repository's broader independent legal-review or corpus-currentness gates.


## Search-result clarity and query-centred fallback — 23 December 2026

The pinpoint-results path has been tightened without expanding the curated answer-route set.

- Removed the raw BM25 retrieval score from public result cards. Cards now say where a match was found (provision heading, section path or provision text) and explain that ranking is by text similarity, not legal relevance.
- Replaced the old “first 420 characters” fallback with a query-centred excerpt around the first body-text match. The excerpt respects word boundaries and marks omitted text. If the search hit is only in the heading/path, the card honestly labels the body text as the “Provision opening”.
- Added three Node regressions for late-body matching, heading-only fallback and excerpt-window validation.
- Added Chromium assertions for plain-language match explanation and the absence of raw retrieval scores.
- Added a source-tree adapter for the canonical search-term normaliser so the new module tests run directly under Node; the Pages builder still packages the canonical browser implementation.

Code commits: `3339e9b079f494d76a556086ed97bd2da58b3957` (result rendering), `78057a5e4240be231921ddc77b1facba5a8477ac` (fallback selection), `ee31cb30ff5c3ea73ad7c8475aa06f16437d5f72` (Unicode token boundary), `a4e89f2e6665569f60330a02823b248a9de70321` (unit regressions), `376489f908f35bc051924a2089abf76a4a87dc29` (browser assertions), and `3cab6448e5321dfdcfd24fda64db12761f448609` (test adapter).

The first integrated run [51270122898](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/51270122898) caught a source-tree import gap: the Pages builder copied `search-terms.mjs` into the built site, but direct Node tests had no module at the source path. Added the test-only adapter; no production asset-path change was required. Corrected exact-head Pages run [51270358148](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/51270358148) passed all validation/build steps, all 19 Chromium checks, 12 accessibility states, and GitHub Pages deployment. Timings: desktop ready 703.49 ms; exact search 99.41 ms. Fourteen cross-runtime parity requests passed; the 10-case retrieval benchmark reported recall@1 1.0, MRR 1.0 and zero false positives.

**Status:** this search-result clarity increment is deployed at https://zharia.github.io/legal-za-domestic-violence-act/. It improves excerpt usefulness and explains ranking; it does not establish legal relevance or legal correctness. No additional answer routes or FAQ corpus were added.


## Ordinary-language protection-order query coverage — 23 December 2026

Broadened the existing protection-order application route's intent matcher without adding another answer route or FAQ corpus. It now recognises “I need a protection order”, “Can I get a protection order?” and “How do I get a restraining order?” alongside the existing “How do I apply for a protection order?” wording. The answer explicitly states that the South African DVA uses the term “protection order”; “restraining order” is accepted only as a colloquial search synonym, not treated as a separate legal remedy.

Added four-formulation unit coverage and a Chromium scenario for the restraining-order phrasing. The answer remains evidence-bounded and does not decide whether the DVA relationship test is met.

Code commits: `e5ac2ffb96afa063d8316acbfb833db63c68b34b` (existing route matcher and terminology), `eab5d9890a1680c703604e116e5cc3db9c8a32d4` (unit tests), `1ddc4dca95eeb725a4025f30ed7d23c6d9e8f29f` (Chromium acceptance). Exact-head Pages workflow [51270984375](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/51270984375) passed the full validate/build suite, 19 Chromium checks, 12 accessibility states, cross-runtime parity and the 10-case retrieval benchmark; Pages deployment succeeded. Desktop ready: 650.11 ms; exact search: 78.08 ms; recall@1 1.0, MRR 1.0, zero false positives.

**Status:** deployed at https://zharia.github.io/legal-za-domestic-violence-act/. This improves recognition of ordinary phrasing without broadening the answer catalogue.


## Child-beneficiary application intent routing — 23 December 2026

A query-intent audit found that direct questions about applying for a protection order **for a child** were not recognised by the existing third-party/child route. Added matcher coverage for “Can I apply for a protection order for my child?” and “Can I get a protection order for the child?”. The route now presents the existing section 4(3)–(4) material, including the material-interest, consent exceptions and independent child application route, instead of the generic application explanation.

Added positive unit cases for both phrasings and negative boundary cases for vague or unrelated questions (“What is the penalty for breach?”, “How do I change my court date?”, “What does the police do?”, “Can I get an order?” and the keyword-only “Protection order”). Added a Chromium scenario verifying the child-specific answer and its statutory framing.

Commits: `63c736bcc845a795112e8b0c660f44c5e1e0e78e` (matcher), `875d4a51e20200d0338e52d692dbd2b1fc065983` (unit and negative-boundary tests), `fca6b995094d57612a6c100cfd7692dbd67df0e1` (browser acceptance). Exact-head Pages run [51272849051](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/51272849051) completed successfully. All 19 Chromium acceptance checks, 12 accessibility states, reviewer-workbench browser acceptance, production asset provenance and GitHub Pages deployment passed. Desktop readiness was 648.36 ms and exact search was 72.79 ms. The 10-case retrieval benchmark reported recall@1 1.0, MRR 1.0 and zero false positives.

**Scope boundary:** no new answer route, FAQ corpus or statutory interpretation was introduced. This is a routing correction to an existing answer. The route describes the statutory framework; it does not decide whether an applicant qualifies, whether consent is required on particular facts, or whether relief will be granted. Independent legal review and source-currentness checks remain outstanding.

## CI log review and follow-on formalisation increments — 23 December 2026

### Public search acceptance and deployment

The later CI history was reviewed rather than treating every historical failure as a current defect:

- Pages run [51270122898](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/51270122898) failed because direct Node tests could not resolve the new shared `search-terms.mjs` import from the source tree. The production Pages builder already packaged the module; the missing piece was the source-tree test adapter. Commit `3cab6448e5321dfdcfd24fda64db12761f448609` corrected that adapter. Exact Pages run [51270358148](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/51270358148) then passed the full build, Chromium acceptance, parity, retrieval benchmark and deployment.
- The child-beneficiary query route now recognises “Can I apply for a protection order for my child?” and “Can I get a protection order for the child?” It uses the existing section 4(3)–(4) answer, preserving the distinction between applications on another person's behalf and the express child route without parental consent or assistance. Positive unit cases and negative ambiguous-query cases were added; Chromium exercises the direct child-beneficiary wording. Code/test commits: `63c736bcc845a795112e8b0c660f44c5e1e0e78e`, `875d4a51e20200d0338e52d692dbd2b1fc065983`, `fca6b995094d57612a6c100cfd7692dbd67df0e1`. Exact Pages run [51272849051](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/51272849051) passed deployment, 19 Chromium checks, 12 accessibility states, reviewer-workbench browser acceptance, 14 parity requests and the 10-case retrieval benchmark (recall@1 1.0, MRR 1.0, zero false positives). Desktop readiness was 648.36 ms; exact search was 72.79 ms. **Status: deployed.**

### Lean CI log review — clerk identity and Section 19A

- The clerk identity-token migration initially failed because some nested record fixtures omitted `forwardingClerkIdentity` and other operation-record tokens, and some fixture fields were misindented. The final fixture correction is commit `86753974b412d0dbde7e3027f8e3cfc9396b421d`; exact-head run [51269416339](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/51269416339) passed whitespace, proof-hole scan, Lake resolution, full build and executable model inventory. The six operation-record identity links and their trigger boundaries remain documented in `source/clerk-identity-correlation-audit-2026-12-23.md`.
- The s 19A office-holder identity conversion replaced free-standing same-person propositions with operation-record tokens and equality checks for the section 18A Justice Director-General, the five section 18B departmental Director-General routes and the section 19A(2) Minister. The first exact attempts exposed incorrect conjunction projections; those were corrected in commit `7711ca09a51992ee298f16102bf30eb479d050dd`. Exact-head run [51274494185](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/51274494185) passed the full Lean gate. Positive same-token and negative mismatched-token regressions are included. The result is a model-level identity join, not real-world identity authentication or appointment evidence.
- A further semantic-vacuity review found that the identity/qualification requirements were being applied even when the statutory reporting duty was not activated. The s 19A(1)(b) Director-General gates are now conditional on failure to submit within twelve months; the s 19A(2) Minister gate is conditional on regulations being necessary or required. The underlying report-compliance conditions remain independently enforced. Three no-trigger regressions deliberately use unqualified/mismatched identities to confirm that an inactive reporting route does not demand fictional actor evidence; the existing triggered positive and negative cases continue to require the correct office and identity.
- The intermediate Sanctions-only commit [51275051558](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/51275051558) failed because Verification still called the earlier unconditional theorem signatures. The updated exact code head `4877ee6df0cc30efff58c0c1d310169d6b2b2d77` passed [run 51275146377](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/51275146377): pinned Lean setup, whitespace, proof-hole scan, Lake resolution, full aggregate build and executable inventory. Inventory confirms 35 Act components, 37 regulations and 43 prescribed forms including 2025 Form 6A.

**Remaining work:** F2 semantic-vacuity review remains open across the wider Whole-Act model; F3 evidence/provenance assumptions, F5 calendar derivation, A1 Gazette reconciliation, A3 commencement evidence, A5 cross-section definition-use coverage, delegated-instrument completeness, parliamentary-record evidence and independent legal review remain open. Passing CI establishes model compilation and the configured executable checks, not legal correctness or source currency.

### Section 3 peace-officer identity correlation — 23 December 2026

The section 3(1)–(2) arrest facts and section 3(3) non-SAPS assistance facts now carry an operation-record `peaceOfficerIdentity` token. Their Whole-Act links carry a qualification-side token and require explicit equality plus the incorporated section 1 peace-officer qualification. This replaces the free-standing `samePeaceOfficerAsArrestFacts` and `samePeaceOfficerAsAssistanceFacts` propositions. Added theorem projections and deliberate mismatched-token regressions for both routes; retained the negative unqualified-person tests and the statutory actor conditions. The identity link is only activated when the facts represent a peace officer; the arrest predicates and assistance predicate independently retain their statutory peace-officer requirements.

Code commits: `a3dcdab237f4810bbed2222a78977417396efb54` (operation-record tokens), `e4752857fc5d55755c0d377365d38efb1ad29156` (Whole-Act equality links), `1e076817f986c186f90c82e609ed3761fc6aa450` (positive/negative regressions), `28bef4fd209a7c53bcd8f1e8c3e8085631071b1c` (complete arrest fixtures). Intermediate CI logs exposed an incomplete fixture migration: the first pass omitted the new token from both Section 3(1) and Section 3(2) arrest fixtures; a later pass updated the first but still omitted the second. An intermediate run also caught Verification literals retaining the removed proposition-valued fields before the test migration had landed. The remaining Section 3(2) field was added in commit `28bef4fd209a7c53bcd8f1e8c3e8085631071b1c` before the final exact-head run. [Run 51276120496](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/51276120496) passed whitespace, proof-hole scan, Lake resolution, full Lean build and executable model inventory. Inventory: 35 Act components, 37 regulations and 43 prescribed forms.

**Status:** the two identified Section 3 identity joins are implemented and CI-verified. This remains a model-level correlation token, not proof of real-world identity or appointment. F-04 is only partially closed; wider identity/provenance and clerk-use audits remain open.


## Legal-guidance intent audit — respondent notice and variation wording (23 December 2026)

Audited the nine existing deterministic answer routes and their positive/negative tests. Two phrase-coverage gaps were found without requiring a new route: (1) direct statements that a respondent has received or been served with an interim protection order, or is the respondent in the application; and (2) ordinary-language requests to have an order removed. Added the direct respondent formulations to the existing section 5/6 respondent-notice route. Added “removed”/“remove” to the existing section 10 variation/set-aside route and explicit handling for “How do I get a protection order removed?”.

The added tests exposed a genuine precedence defect: “get a protection order removed” initially selected the generic application route, while an overly strict first guard also suppressed prefixed application wording. Corrected this by making the generic application matcher yield when variation/removal intent is present while retaining ordinary prefixed application queries. The regression suite now covers both route selection and the generic application boundary. No new answer route, FAQ corpus, or statutory proposition was introduced.

Code commits: df5ede6c9cb4ac68633d1f27e0e390a6404c3633 (phrase coverage and tests), 437192a9aea1ed15f3d5e32329fe1ce981014720 (variation precedence), aa906fc98d6305333c9b3d748f86f522dd89176a and d2ca4390dddbcdd543bc88bba40a767a6c01837d (matcher corrections). Exact-head Pages workflow [51277329365](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/51277329365) passed legal-guidance route tests, deterministic corpus/resolver/benchmark checks, static artifact validation, Chromium acceptance and reviewer-workbench browser acceptance, and deployed successfully.

**Boundary:** this is query routing and intent precedence only. It does not determine whether a protection order should be granted, whether statutory grounds for variation/set-aside are met, or whether any order is operative. The source-currentness and independent legal-review gates remain open.


## Legal-agent query coverage — jurisdiction, order terms and breach (23 December 2026)

Extended the existing section 12 jurisdiction route for ordinary questions about applying where the complainant works or lives, where the incident occurred, and whether the respondent's area is compulsory. Extended the section 7/9 order-terms route for conditions, contact restrictions and court-imposed prohibitions. Extended the section 8/17 breach route for an ex-partner ignoring an order, non-compliance and direct police-response questions. Added unit positive/negative cases and Chromium checks for route selection and visible statutory citations.

The regression work exposed and corrected two defects: the generic application route could capture a jurisdiction question, and the first court-prohibition formulation was not covered by the terms matcher. Exact-head Pages workflow [51279735593](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/51279735593) passed all validation/build and deployment jobs. It recorded 20 Chromium checks, 12 accessibility states, 14 cross-runtime parity requests, recall@1 1.0, desktop-ready 675.61 ms and exact search 80.88 ms. Code commits: 5581849b4693bdbefde448e888e5dde207bae7a4, d1de643f7301c7e92cdc6556de844151e1906558, 1a7af9c16ee307ccc39f485ed39da07a5eacbcb3.

No new answer route or FAQ was added. The work is limited to query recognition and route precedence; it does not certify the legal explanation, operative source wording or currentness.


## Section 6(2A)–(2B) return-date track binding — 23 December 2026

**Finding:** the prior s 6 notice facts recorded party appearance and outcomes but omitted the originating s 5 return-date type. As a result, s 6(2A) could be modelled against the s 5(4) no-interim-order route, and s 6(2B) against the s 5(3) interim-order route. The source lineage expressly separates these routes.

**Correction:** introduced `Section6ReturnDateTrack` with distinct s 5(3) interim-order and s 5(4) no-interim-order constructors. `Section6MandatoryExtensionNoticeCompliant` now requires the former; `Section6DiscretionaryNewDateNoticeCompliant` requires the latter. All eight existing notice fixtures and the nested assistant-clerk fixture were migrated. Two adversarial regressions reject the cross-track combinations even when all downstream actions are asserted. The Whole-Act qualification/identity projections were retained.

**Files:** `DomesticViolence/FinalOrders.lean`, `DomesticViolence/WholeAct.lean`, `DomesticViolence/Verification.lean`, `source/section-6-exact-gazette-collation.md`, `docs/TRACEABILITY.md`.

**Commits:** `ced8bc55d23f1d42ae13f780c12a66bfe7762fce`, `844b7bc7a96bab902dcce9a4c7c2b496bb291620`, `68bc5973670870c45d480911d8bcd0e6d12ae2f3`, `2bfa26d4ce15a7a0e2896b47ccca8ba2bf7a67ac`, `457e6eb4e41f3109c3c6146b5af68fe3f0428e4f`.

**Verification:** exact-head Lean workflow [51282263150](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/51282263150) passed on code head `457e6eb4e41f3109c3c6146b5af68fe3f0428e4f`: pinned toolchain installation, whitespace validation, proof-hole scan, Lake resolution, full aggregate build and executable model inventory.


## Legal-agent site — first-person no-contact breach intent (23 December 2026)

Extended the existing section 8/17 breach route for a first-person account that expressly identifies a no-contact restriction: “My ex keeps contacting me even though the order says no contact.” Added a negative boundary so “My ex keeps contacting me.” alone does not trigger a breach answer. The existing grounded route and its statutory citations are reused; no new route or legal proposition was added.

Commits: `5a8f612936f206627983ecb99199bb6e52023a2a`, `422dff3a2594ce9397a04ecb5219fb34d7c9b02d`, `04e29b0185d9d44ffcbbfba14bdd0cd50492cef4`, `3ee8868bcf808e9f841caaecb0aa5456b3ccf6b0`. Exact-head Pages run [51283684496](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/51283684496) was queued when this note was written; deployment is not claimed until its final result is confirmed. Full details are in [the site progress record](assistant/SITE_PROGRESS_2026-12-23.md).


## 23 December 2026 — A5 section 5B service completion and response-clock linkage

The section 5B(2)–(3) model previously represented the five-ordinary-court-day period as running “from service”, but did not require a completed statutory service route before treating the clock as started. The separate service model also omitted an explicit link between the court's satisfaction that prescribed service cannot be effected, the alternative-service order's specified form, and actual completion of that alternative service.

Added DomesticViolence/Section5BServiceTiming.lean and imported it through DomesticViolence.lean. The new Section5BDirectionServed predicate requires an issued direction and either actual prescribed service, or the full alternative route: inability to effect prescribed service as determined by the court, an order specifying the alternative form, and actual alternative service. The service-linked response predicates prevent the default response, extension and cancellation routes from being invoked before that service gate is met. The application wrapper additionally requires an affidavit in the prescribed form and manner.

Regression examples cover direct prescribed service, issued-but-unserved directions, alternative service, absent judicial satisfaction, incomplete alternative service, and missing prescribed-form affidavit applications. This is a bounded A5 semantic refinement; it does not compute ordinary court days or authenticate actual service.

**Commits:** 31a0d01a675c0c91d90de40b799bf243d370d696 (new module), cade344b26903560e7b4fa2f1811b9009d169e52 (aggregate import), 96db058b86610ef7f3250ffc118827ef33066a64 (service regressions), d56d334bbb37a1a8219ceb74698fee6d33c371e4 (prescribed-form affidavit gateway). Exact-head CI passed for the final documentation head `475431e47e4b16b054d8600e7c1d5bb00305bc2a` in [run 51314594496](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/51314594496). Pinned Lean setup, whitespace check, proof-hole scan, Lake resolution, full build and executable inventory all passed. The executable inventory retained 35 Act components, 93 Whole-Act rules, 37 Regulations and 43 prescribed forms; these are coverage-index counts, not legal-completeness findings. The earlier failed aggregate-import run [51314330873](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/51314330873) failed in the executable inventory while compiling the initial new regression proof; the proof was corrected and the final exact-head run passed.

**Next:** connect this service-completion record to the provider application and decision lifecycle and test that s 5B(11)(a) failure-to-furnish consequences cannot be evaluated against an unstarted response clock.


## 23 December 2026 — A5 section 5B(11)(a) service-linked failure-to-furnish route

Refined the linked extension/cancellation predicates so they require the corresponding request/grant state and cannot be treated as applicable merely because their conditional base predicates are vacuously true. Added Section5BFailureToFurnishAssessment and Section5BFailureToFurnishInTime in DomesticViolence/Section5BServiceTiming.lean. The offence condition consumes the service-completion gate, the fact that required information remains unfurnished, the fact that the court has not cancelled the direction, and expiry of the five ordinary court days or a validly modelled further five-day extension. It projects into the existing s 17(3) ECSP offence interface without merging its four alternative failure branches or provider/employee actor classes.

Scenario regressions cover day five, day six without extension, day ten with a valid extension, day eleven after extension, a nominal but invalid extension, a cancelled direction and information already furnished.

**CI history:** run [51315028626](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/51315028626) failed during Verification compilation due to an incorrect tuple projection in the cancellation-application negative regression; the aggregate build itself passed. Corrected in commit b6620db6d7dd026efb75788c45def36cf5605041. Exact-head run [51315251205](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/51315251205) passed pinned Lean setup, whitespace validation, proof-hole scan, Lake resolution, full aggregate build and executable inventory for b6620db6d7dd026efb75788c45def36cf5605041. The earlier tuple-projection failure in run 51315028626 was corrected before this pass.

**Boundary:** the model receives elapsed ordinary court days and the court-cancellation fact as explicit inputs. It does not calculate court calendars, establish factual non-furnishing, or determine criminal guilt. Next: correlate provider extension/cancellation applications and court decisions to the same service/direction record, then audit s 5B(11)(b)–(d).


## 23 December 2026 — A5 section 5B(4) outcome notification manner

Corrected a narrow omission in Section5BProviderApplicationDecision: the model previously required the court to inform the provider of its application outcome in the prescribed form, but did not separately require the prescribed manner. Added providerInformedOfOutcomeInPrescribedManner and included it in Section5BProviderApplicationDecisionCompliant. Added a positive projection and a negative regression rejecting an outcome notice that satisfies the form requirement but omits the manner requirement.

Code commits: d7fb3068757507a46e478a603eea6ec85dd4025b and 68cacad131def7e2afe794b5484cd82f6a2ced74. Exact-head CI passed in [run 51316065504](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/51316065504), including the executable inventory; the subsequent documentation head passed in [run 51316208005](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/51316208005). This closes only the subsection (4) notification-manner omission, not the full provider application/decision lifecycle.


## A5 — Section 19A reporting-office definition-use reconciliation and verification — 23 December 2026

Completed the bounded section 1 actor-definition links for the section 19A reporting regime:

- The s 19A(2) Ministerial route links `MinisterQualification` / `IsDvaMinister` to the responsible Minister identity. Both identity and qualification conditions activate only when regulations are necessary or required for proper implementation and administration. The projection retains the full timely-submission OR failure-and-reasons route, including subsequent reports only at intervals Parliament has determined.
- The s 19A(1)(b) Justice Director-General route is linked to the section 1 definition through `Section19A18AReportingDefinitionLink`.
- The five s 18B departmental Directors-General are kept distinct from the section 1-defined Justice Director-General. `Section19A18BReportingDefinitionLink` maps each selected office to its own typed qualification and same-office-holder identity. Five end-to-end positive fixtures, five qualification-field mappings and a cross-department substitution rejection are present.

**CI history:** identity-token conversion and mismatch regressions passed in [run 51274494185](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/51274494185). The initial scope-conditioned verification attempt [run 51275051558](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/51275051558) failed because Verification still called the earlier unconditional theorem signatures. The corrected exact code head `4877ee6df0cc30efff58c0c1d310169d6b2b2d77` passed [run 51275146377](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/51275146377), including pinned Lean setup, whitespace, proof-hole scan, Lake resolution, full aggregate build and executable model inventory. Later aggregate Lean run [51321763182](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/51321763182) also passed on `2e76b8a09c65bf616eb10847f75788f950faef8a`; comparison to current main shows the intervening commits changed only assistant-site files, not Lean source.

**Documentation:** updated the A5 checklist, source-to-Lean traceability, section 1 defined-term use inventory and section 19A source-status record. C6 remains open for primary parliamentary submission/report records and any Parliament-determined later intervals. Model-level identity tokens do not authenticate real-world identity or appointment. The s 5B(9), s 9(3)(b)(i) and s 19(1) Minister routes have since been connected to typed actor links; the tariff route remains within the separate B8 workstream. A5 remains partial for other terms and the wider 52-term cross-section reconciliation.

## A5 — Section 18(2) Minister consultation definition-use link — 23 December 2026

**DVA anchors:** s 1(1) “Minister”; s 18(2), as substituted by Act 14 of 2021 s 23(a), GG 45824, printed pp. 56–58; effective 14 April 2023 under Proclamation R.117/2023. The exact amendment and commencement are already recorded in `source/section-18-exact-gazette-collation.md`; no new source-transcription pass was undertaken.

**Finding:** the section 18(2) policy/directive duty already required Minister consultation, but the consultation fact was only a proposition. It did not expose which office-holder was consulted or connect that person to the section 1 definition of “Minister”.

**Implementation:** `Section18PolicyDirectiveFacts` now carries `ministerConsultationMinisterIdentity` on the consultation event. `Section18MinisterConsultationDefinitionLink` connects that event to `MinisterQualification` / `IsDvaMinister`, requires same-identity correlation and retains the full s 18(2) NDPP duty, including the separate consultation with Directors of Public Prosecutions. No Part 28 instrument content or external legal regime was added.

**Regressions:** positive qualified same-identity consultation; rejection of an unqualified consultee; rejection of a different qualification identity; rejection where Minister consultation is omitted. The existing duty projections for both consultation stages, policy determination, issuance and offence coverage remain intact.

**CI history:** initial exact-head run [51323435870](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/51323435870) passed the production Lean build but failed in two new Verification simplification goals because `IsDvaMinister` was not unfolded. The regression simplifications were corrected to unfold the qualification predicate; no legal condition was removed or weakened. Corrected exact-head run [51323642304](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/51323642304) passed pinned Lean setup, whitespace validation, proof-hole scan, Lake resolution, full 74-target aggregate build and executable model inventory. Inventory: 35 Act components, 35 subsection registers, 93 Whole-Act rules, 37 regulations and 43 prescribed forms.

**Documentation:** updated the A5 checklist, README priority summary, source-to-Lean traceability, section 1 textual-use inventory and section 18 source/evidence record. The earlier s 5B work is explicitly labelled as prior B8 work rather than the active A5 priority; no further B8 implementation is authorised by this continuation.

**Boundary:** the correlation token is a model-level identifier, not proof of real-world identity or actual consultation. C7 remains open for the complete Part 28 directive, NDPP issue and consultation evidence, official parliamentary tabling record and historical first-submission evidence. A5 remains partial; the other candidate Minister uses and the wider 52-term reconciliation remain outstanding.

## A5 — Section 7(2)(a)(ii) peace-officer definition-use link — 23 December 2026

**DVA anchors:** s 1(1) “peace officer”; s 7(2)(a)(ii), as substituted by Act 14 of 2021 s 13(a), GG 45824, printed pp. 44–48; effective 14 April 2023 under Proclamation R.117/2023. The existing A1 exact collation was reused; no new Gazette transcription or image-inspection pass was undertaken.

**Finding:** the section 1 peace-officer definition was already linked to the identified operative uses in ss 3, 5, 6 and 13, but s 7(2)(a)(ii) remained an unlinked actor use. The subsection permits a court to impose a condition requiring a peace officer to accompany the complainant to a specified place to assist with arrangements for collection of personal property.

**Implementation:** added `Section7PeaceOfficerAccompanimentFacts`, `Section7PeaceOfficerAccompanimentConditionPermitted` and `Section7PeaceOfficerDefinitionLink` in `DomesticViolence/ProtectionOrders.lean`. The model preserves the discretionary condition, the overarching reasonable-necessity threshold, the specified place, the personal-property purpose, the incorporated CPA qualification and same-officer identity. It does not require an order to be made and does not model the subsequent factual performance of accompaniment.

**Regressions:** positive qualified same-identity condition; negative unqualified officer; negative identity mismatch; positive no-condition boundary without a fictional officer; negative incomplete place/purpose condition.

**Verification:** exact-head Lean workflow [51324490475](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/51324490475) passed for code head `952caa87528bda1cfeda626f53e53de523b2ddc5`: pinned Lean setup, whitespace, proof-hole scan, Lake resolution, full 74-target build and executable model inventory. Inventory remains 35 Act components, 35 subsection registers, 93 Whole-Act rules, 37 regulations and 43 prescribed forms.

**Documentation:** updated the A5 checklist, README summary, traceability, section 1 defined-term inventory, institutional-definition audit and section 7 source collation. The s 18B(2)(d)–(e) references remain a directive-subject/evidence boundary; actual directive content is not inferred. A5 remains partial.

## A5 — Section 5(1A)(b) designated social-worker definition-use link — 23 December 2026

**DVA anchors:** s 1(1) “social worker”; s 5(1A)(b), as substituted by Act 14 of 2021 ss 2 and 9, GG 45824; effective 14 April 2023 under Proclamation R.117/2023. The existing A1 source collations were reused; no new Gazette transcription or image-inspection pass was undertaken.

**Finding:** the section 1 “social worker” definition had not been connected to the person selected for the s 5(1A)(b) investigation. That subsection adds a distinct designation under Children's Act s 47; DVA s 1 separately requires registration under Social Service Professions Act s 17.

**Implementation:** `Section5DesignatedSocialWorkerInvestigationFacts` records the Children's Act s 47 designation and selected-person identity. `Section5DesignatedSocialWorkerDefinitionLink` joins that identity to `SocialWorkerQualification` / `IsDvaSocialWorker`. The investigation remains discretionary and retains the circumstances-permit, child-involved/affected, care-and-protection and contextual-application conditions. No general Children's Act or Social Service Professions Act model was introduced.

**Regressions:** positive qualified/designated same-identity case; negative missing registration; negative missing Children's Act designation; negative identity substitution; positive no-investigation boundary without fictional qualification or designation.

**Verification:** exact-head Lean workflow [51325640047](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/51325640047) passed for code head `c444f05014d438bffb0cf5fb6b166ba4fb8b67f1`: pinned Lean setup, whitespace, proof-hole scan, Lake resolution, full 74-target build and executable model inventory. Inventory remains 35 Act components, 35 subsection registers, 93 Whole-Act rules, 37 regulations and 43 prescribed forms.

**Remaining A5 use gap:** the s 2A(2) and s 2B(1)–(2) social-worker recipient routes were subsequently linked through the separate section 2A/2B recipient-definition increment below. This s 5 increment remains confined to the designated-investigation actor. A5 remains partial.

## A5 — Sections 2A and 2B report-recipient definition-use links — 23 December 2026

**DVA anchors:** s 1(1) “social worker” and “member of the South African Police Service”; ss 2A(2)(a)(ii), 2B(1) and 2B(2)(c). The exact inserted sections 2A/2B source and commencement are recorded in `source/sections-2a-2b-exact-gazette-collation.md`: Act 14 of 2021 s 4, GG 45824 printed pp. 18 and 20; effective 14 April 2023. The section 1 definitions are recorded in the section 1 definition collation.

**Finding:** the section 2A model represented its individual recipient as a two-constructor enum without a section 1 qualification/identity link. The section 2B model also used one shared recipient field, but the source distinguishes an initial report to a social worker or the SAPS institution (s 2B(1)) from prescribed submission to a social worker or a SAPS member (s 2B(2)(c)).

**Implementation:** section 2A retains one `ReportRecipient` and its optional identity, qualified through `ReportRecipientDefinitionLink`. Section 2B now has separate `initialRecipient`/`initialRecipientIdentity` and `submissionRecipient`/`submissionRecipientIdentity` fields. `Section2BInitialRecipient` distinguishes an individual social worker from the SAPS institution; `Section2BInitialRecipientEvidence` requires the DVA social-worker qualification only for the individual branch and represents the institutional branch without a member identity. The prescribed-submission recipient remains a social worker or SAPS member and is linked through `ReportRecipientDefinitionLink`. The wrapper requires both stages but imposes no same-recipient identity equality.

**Regressions:** qualified Section 2A social-worker and SAPS-member recipients; Section 2B initial social-worker with matching identity; initial SAPS institution without an individual member identity; rejection of unqualified/mismatched initial social worker and incorrect institutional identity; prescribed-submission social-worker/SAPS-member qualifications; wrapper projections for both stages; and a combined positive Section 2B case with the SAPS institution as initial recipient and a distinct identified SAPS member for prescribed submission.

**Verification:** exact-head Lean workflow [51331990804](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/51331990804) passed for code head `44b9584bb5ebcec1e9c5b40e8c02f92ec238a1db`: pinned Lean setup, whitespace, proof-hole scan, Lake resolution, full 74-target build and executable model inventory.

**Boundary:** the qualification and identity tokens are formal inputs, not proof of actual registration, SAPS membership or recipient identity. The prescribed-form schemas, risk-assessment methodology, operational reporting process and external registration/membership evidence remain separate work. A5 remains partial.

## A5 — Section 8(6) SAPS-member warrant-recipient definition-use link — 23 December 2026

**DVA anchors:** s 1(1) “member of the South African Police Service”; s 8(6), substituted by Act 14 of 2021 s 14(c), GG 45824 printed pp. 48–50; effective 14 April 2023 under Proclamation R.117/2023. The exact source wording was reused from `source/section-8-exact-gazette-collation.md`; no new Gazette transcription or image-inspection pass was undertaken.

**Finding:** the section 8(6) duty was modelled as a warrant-handover event and conditional charge-information duty, but the receiving SAPS member was not linked to the section 1/SAPS Act qualification or an identity on that event.

**Implementation:** `Section8ComplainantInformationFacts` now carries `sapsMemberIdentity : Option Nat`. `Section8SAPSMemberDefinitionLink` joins the member qualification to that handover event and requires `IsDvaSAPSMember` and same-identity correlation when handover occurs. The base charge-information duty remains triggered only where a charge is applicable; the actor qualification applies to the handover event itself.

**Regressions:** qualified same-identity member; unqualified actor; identity mismatch; missing identity; no-handover boundary.

**Verification:** exact-head Lean workflow [51328278670](https://github.com/zharia/legal-za-domestic-violence-act) passed for code head `7bc156a96a2e4e876d9d879b903f2c2e7435893c`: pinned Lean 4.19.0, whitespace validation, proof-hole scan, Lake resolution, full 74-target build and executable model inventory. Inventory: 35 Act components, 35 subsection registers, 93 Whole-Act rules, 37 regulations and 43 prescribed forms.

**CI reconciliation:** intermediate runs 51327567655 and 51327846667/51327897662/51328024537 failed on transient competing/duplicate Reporting and Verification blocks. The final mainline cleanup removed the redundant malformed test block and duplicate import while retaining the single typed recipient-link implementation and its regressions. The current exact-head run 51328278670 is green.

**Boundary:** this closes s 8(6) only. The s 8(4)–(5) SAPS-member actors, s 9 seizure actor and other defined-term consumers remain open. A5 remains partial.


## A5 — Remaining Minister definition-use consumers: ss 5B(9), 9(3)(b)(i) and 19(1) — 23 December 2026

**Source anchors:** DVA s 1(1) “Minister”; s 5B(9); s 9(3)(b)(i); s 19(1). Existing source audits were reused: R.3281 and R.3283, both in GG 48419 (14 April 2023) and dated 31 March 2023. No new Gazette transcription or image-inspection pass was undertaken.

**Implementation:** `Section5BMinisterialTariffDefinitionLink`, `Section9MinisterWeaponValueDefinitionLink` and `Section19MinisterRegulationDefinitionLink` were added to `DomesticViolence/Instruments.lean`. The first two require the section 1 Minister qualification, same issuer identity, Gazette publication and the effective-dated ministerial portfolio. The tariff model retains an explicit reasonableness assessment; the weapon threshold model keeps the court's below-threshold opinion separate. The section 19(1) maker link activates only when the discretionary power is exercised and preserves the s 19(1) no-exercise boundary. Section 19(2) prior parliamentary submission and finance consultation remain separate.

**Regressions:** qualified/unqualified Minister; issuer/maker identity mismatch; effective-date portfolio mismatch; absent Gazette publication; R.3281 three-event schedule; R.3283 R200 amount/date; s 19(1) no-exercise boundary; post-transfer portfolio case.

**CI history:** run [51328759645](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/51328759645) passed the full aggregate build but failed executable-inventory compilation because the new `Section19RegulationMakingFacts` name collided with an existing type in `Offences.lean`. Renamed the new type to `Section19MinisterialRegulationMakerFacts`; no legal condition was weakened. Exact-head run [51329010095](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/51329010095) passed all configured gates: pinned Lean, whitespace, proof-hole scan, Lake resolution, full 74-target build and executable inventory. The follow-up Verification suite then added explicit positive/negative tests for s 9(3)(b)(i) and s 19(1); exact-head run [51329373385](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/51329373385) passed the same gates for code head `491ac0224a8f344344ab5e854b145ae12ed5656b`. Inventory: 35 Act components, 35 subsection registers, 93 Whole-Act rules, 37 regulations, 43 forms, 25 external dependencies, three R.3281 tariff events and R200 R.3283 threshold.

**Related audit correction:** the apparent s 2A/s 2B social-worker/SAPS-member recipient gap was already implemented by `ReportRecipientDefinitionLink` and had exact-head pass in [run 51327129600](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/51327129600). A duplicate attempt was removed; the pre-existing model was restored, and cleanup head `7bc156a96a2e4e876d9d879b903f2c2e7435893c` passed in [run 51328278670](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/51328278670). No duplicate recipient model remains.

**Boundary:** identity tokens are model correlations, not proof of actual identity or appointment. The R.3281/R.3283 source-currency checks are bounded. The s 19(1) link does not establish that any particular regulation was made. A5 remains partial.


## A5 — Section 9(1) SAPS-member seizure-actor definition-use link — 23 December 2026

**DVA anchors:** s 1(1) “member of the South African Police Service”; s 9(1), substituted in full by Act 14 of 2021 s 15, GG 45824 printed pp. 50 and 52; effective 14 April 2023 under Proclamation R.117/2023. The existing exact Gazette collation was reused; no new transcription or page-image pass was undertaken.

**Finding:** `Section9SeizureGrounds` / `Section9SeizureDuty` represented the mandatory court order and the two alternative evidentiary grounds, but the member who must execute the seizure was only represented as a generic SAPS duty. The section 1 definition was not connected to that selected actor.

**Implementation:** `Section9SeizureGrounds` now carries `sapsMemberIdentity : Option Nat`. `Section9SAPSMemberDefinitionLink` joins the ordered seizure event to `SAPSMemberQualification` / `IsDvaSAPSMember` and requires the qualification identity to match the member identity recorded on the seizure facts. The gate activates only when a SAPS seizure order is made. The underlying mandatory duty and employment-possession override are unchanged; post-seizure custody/forfeiture routes remain separate.

**Regressions:** qualified same-identity member; unqualified person; different identity; missing identity; no-order boundary.

**Verification:** exact-head Lean workflow [51330103939](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/51330103939) passed for code head `49f5f2fe73b40e25e5ed991f8a5ae2be87cbc134`: pinned Lean setup, whitespace, proof-hole scan, Lake resolution, full 74-target build and executable model inventory. Inventory remained 35 Act components, 35 subsection registers, 93 Whole-Act rules, 37 regulations, 43 prescribed forms and 25 external statutory dependencies.

**Boundary:** the identity token is a model correlation, not proof of actual SAPS membership or identity. The external SAPS Act qualification remains an evidence input. Other section 1 SAPS-member consumers in ss 3A, 4A, 8(4)–(5), 18 and 18B remain separate A5 tasks.


## A5 — Section 3A(1) SAPS-member warrantless-entry actor definition-use link — 23 December 2026

**DVA anchors:** s 1(1) “member of the South African Police Service”; s 3A(1), inserted by Act 14 of 2021 s 5, GG 45824 printed pp. 34–36; effective 14 April 2023 under Proclamation R.117/2023. Existing source notes were reused; no new Gazette transcription or image pass was undertaken.

**Implementation:** `Section3AEntryFacts` now carries `sapsMemberIdentity : Option Nat`. `Section3ASAPSMemberDefinitionLink` requires the member exercising the entry power to satisfy `SAPSMemberQualification` / `IsDvaSAPSMember`, match the same actor identity, satisfy the full entry gateway and comply with the audible-demand/purpose-notice procedure. Existing refusal, resistance and necessity gates for force remain unchanged.

**Regressions:** qualified same-identity actor; unqualified actor; identity mismatch; missing identity; non-SAPS actor.

**CI history:** the first s 3A model increment passed the aggregate Lean build but the executable-inventory step on head `c72489f576ca637d69a4beba907e3459f58f4ef0` exposed stale section 2B Verification fixtures after the parallel reporting model separated the initial recipient from the prescribed-submission recipient. The fixtures were updated to `initialRecipient` and `submissionRecipient`. The current aggregate head `46a7b0bd51a46b568d62afdca547587f3ff6dd00` passed exact-head CI in [run 51331689330](https://github.com/zharia/legal-za-domestic-violence-act). Earlier inventory failure on head `9cc999b4797a72f8d38c14893deaf06e27ca0687` was caused by a duplicate s 9 test fixture introduced by concurrent work; the current head contains one fixture and passes.

**Boundary:** identity tokens are model correlations, not proof of actual SAPS membership or identity. The model does not turn s 3A into a general search power. Other SAPS-member consumers in ss 4A, 8(4)–(5), 18 and 18B remain open A5 tasks.

**Source-driven correction:** the original single-recipient Section 2B representation was superseded after re-reading the exact enacted wording. Section 2B(1)'s “South African Police Service” is an institutional recipient, whereas s 2B(2)(c)'s “member of the South African Police Service” is an individual recipient. The model now represents those stages separately. A duplicate Section 9 regression fixture was removed after an intermediate CI run exposed the name collision; the existing Section 9 tests were retained. An intermediate Section 2B compile identified six legacy fixtures still using the former single recipient field; those fixtures were migrated. Exact-head run 51331990804 passes with the corrected model and the combined distinct-recipient regression.


## A5 — Section 8(4)–(5) SAPS-member breach-response actor link — 23 December 2026

**Implementation:** `Section8BreachAssessmentFacts` now records `sapsMemberIdentity : Option Nat`; `Section8BreachSAPSMemberDefinitionLink` connects the member to `SAPSMemberQualification` / `IsDvaSAPSMember` and requires the same identity whenever the prescribed breach affidavit is presented. It preserves the existing mutually exclusive response outcomes: immediate arrest on the reasonable-grounds-to-suspect-harm branch, or prescribed written notice on the insufficient-grounds branch. The four risk/seriousness/time/prior-harm factors remain mandatory.

**Regressions:** both response branches; unqualified actor; identity mismatch; missing identity; no-affidavit boundary.

**Verification:** exact-head Lean CI passed in [run 51332388061](https://github.com/zharia/legal-za-domestic-violence-act) for code head `dca0bb98630cec1df5560e2450b1f63f8914d97d`, including pinned Lean, whitespace, proof-hole scan, Lake resolution, full 74-target build and executable inventory.

## A5 — Section 4A(6)–(7) SAPS-member monitoring actor link — 23 December 2026

**Implementation:** `Section4AMonitoringTerms` now records `memberIdentity : Option Nat`. `Section4ASAPSMemberDefinitionLink` connects the member assigned to the monitoring terms to `SAPSMemberQualification` / `IsDvaSAPSMember` and requires same-identity correlation. It retains the station-commander command relationship, specified period/conditions, monitoring options and conditional entry/force restrictions.

**Regressions:** qualified same-identity member; unqualified person; identity mismatch; missing identity.

**Verification:** exact-head Lean CI passed in [run 51332682491](https://github.com/zharia/legal-za-domestic-violence-act) for code head `784df3e0765a18219155e76bdbb58f2e0955edcd`, including the full aggregate build and executable inventory.

**Boundary:** these are actor-definition links, not evidence that a particular officer was actually appointed, assigned or qualified. B5 remains partial; the section 4A lifecycle and operational instruction audit remain separate.


## A5 — Peace-officer definition-use links in section 3 — 23 December 2026

Sections 3(1)–(2): `Section3PeaceOfficerArrestDefinitionLink` connects an officer exercising either warrantless-arrest route to `PeaceOfficerQualification` / `IsDvaPeaceOfficer` and the same identity on the arrest facts. The link is conditional on an arrest route being exercised, preserving the no-arrest boundary and the distinction between discretionary reasonable suspicion and mandatory reasonable-grounds belief.

Section 3(3): an existing `Section3AssistanceDefinitionLink` in `WholeAct.lean` already connected the responding non-SAPS peace officer to the section 1 qualification and same identity. Inspection found this before implementation; no duplicate was retained.

CI history: run 51333537939 exposed declaration-order errors; the new link was moved after its predicates. Run 51333624187 exposed a duplicate s 3(3) assistance theorem; the duplicate model/tests were removed. Exact-head run [51333904162](https://github.com/zharia/legal-za-domestic-violence-act) passed pinned Lean, whitespace, proof-hole scan, Lake resolution, full 74-target build and executable inventory.

The Criminal Procedure Act qualification remains an external evidence input. The s 3(3) assistance route remains limited to a non-SAPS peace officer. A5 remains partial.


## A5 — Section 18(4)(a)–(b) SAPS-member misconduct-subject link — 23 December 2026

**Source/version boundary:** s 18(4)(a) was substituted by Act 14 of 2021 s 23(b), effective 14 April 2023. Section 18(4)(b) was substituted by Act 1 of 2011 s 36(1), effective 1 April 2012. Existing exact section 18 Gazette collation was reused; no new transcription or image pass was undertaken.

**Implementation:** `Section18SAPSMemberMisconductFacts` and `Section18SAPSMemberMisconductDefinitionLink` connect a member allegedly failing to comply with the Act or National Instructions to `SAPSMemberQualification` / `IsDvaSAPSMember` and the same identity. A failure reported to SAPS requires established failure plus immediate Secretariat notification; an alleged failure requires disciplinary proceedings unless the Secretariat directs otherwise in a specific case.

**Regressions:** immediate Secretariat notice; disciplinary proceedings; specific direction otherwise; unqualified member; identity mismatch; missing identity; reported failure without allegation; no-allegation boundary.

**CI history:** initial run [51334897691](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/51334897691) passed the aggregate build but failed inventory compilation because the existing section 18B portfolio doc-comment was displaced by the inserted declaration. The comment was restored. A subsequent refinement activated the actor link on either allegation or report and required a reported failure to be an alleged failure. Exact-head run [51335217245](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/51335217245) passed pinned Lean, whitespace, proof-hole scan, Lake resolution, full 74-target build and executable inventory.

**Class-level dispositions:** s 18(3) refers to National Instructions binding SAPS members as a class; s 18B(2)(d)–(e) requires directives to address member/peace-officer scene assistance and complaint/discipline processes. These are instruction/directive audience requirements, not individual actor events. Operational member qualification is linked where an individual performs a task under ss 3A, 4A, 8 and 9.

**Boundary:** the model does not infer misconduct, guilt or a disciplinary outcome from an allegation. A5 remains partial.

 
## A5 — Section 4A(10) same-member execution continuity — 23 December 2026

**Finding:** s 4A(6)–(7) already qualified the member assigned to the notice's monitoring terms, but the separate s 4A(10) execution facts did not identify the member who performed a directed residence visit/entry. The assigned-member qualification therefore did not itself establish continuity to the execution actor.

**Implementation:** added `memberIdentity` to `Section4AExecutionFacts` and introduced `Section4AExecutionMemberContinuityLink`. It consumes the existing qualified `Section4ASAPSMemberDefinitionLink`, preserves `Section4AExecutionCompliant`, and requires the execution identity to equal the notice-assigned member identity whenever a visit/entry is directed. It does not create an execution requirement for monitoring terms without a visit/entry direction.

**Regressions:** same qualified member accepted; substituted execution identity rejected; missing execution identity rejected; no-visit/no-entry boundary accepted while retaining the assigned member's qualification.

**Verification:** initial exact-head run 51335626359 failed in the boundary fixture because the test incorrectly removed the qualification of the member still assigned to the notice. The first correction retained that assigned member but the simplifier left the qualification predicate opaque; the second correction unfolded `IsDvaSAPSMember`. Exact-head run [51336319599](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/51336319599) passed pinned Lean 4.19.0, whitespace, proof-hole scan, Lake resolution, full 74-target build and executable model inventory. Code head: `f879d46e15c5851888a9d9949ca2783f85dc4cd9`.

**Boundary:** identity equality is a model correlation, not proof of actual identity or authentication. B5's wider application, notice, service, monitoring, expiry and National Instruction work remains partial.


## A5 — Section 1 functionary definition → section 4(3) representative applicant — 23 December 2026

**Finding:** `RepresentativeApplicationPermitted` already distinguished the functionary applicant from the alternative person with a material interest and preserved the separate consent/exception rules. However, `applicantIsFunctionary` was an unqualified proposition, so the section 1 occupational definition was not connected to this use. The existing section 1/functionary link covered s 2A reporting only.

**Implementation:** added `applicantFunctionaryIdentity` to `RepresentativeApplicationFacts` and introduced `Section4RepresentativeFunctionaryDefinitionLink` in `WholeAct.lean`. When functionary status is relied upon, the applicant must satisfy `IsFunctionary` and the identity must match the applicant record. The independent material-interest route remains available without a functionary qualification or identity.

**Regressions:** qualified same-identity functionary accepted; unsupported qualification rejected; identity mismatch rejected; material-interest alternative accepted without invented functionary status.

**Verification:** exact-head Lean CI [run 51337315433](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/51337315433) passed pinned Lean 4.19.0, whitespace, proof-hole scan, Lake resolution, full 74-target build and executable model inventory. Code head: `90e12c446b42f53dc9c4057398e054b08d118775`.

**Boundary:** the identity token is a model correlation, not proof of actual registration, occupational status or identity. The section 2A reporter-status link remains distinct. The wider section 4 application and A5 52-term reconciliation remain partial.


## A5 — Regulation 4(1) functionary definition-use link — 23 December 2026

**DVA/instrument anchors:** DVA s 1(1), “functionary”; Domestic Violence Regulations, 2022, reg 4(1), GN R.3289, GG 48428 (14 April 2023), printed p. 270. Regulation 4 assigns the reasonable-grounds belief/suspicion assessment and Form 2 reporting process to the functionary. The existing model correctly attributed the assessment to the functionary but did not connect that individual to the section 1 statutory qualification or a same-person identity.

**Implementation:** Regulation4FunctionaryReport now carries an optional functionaryIdentity. Regulation4FunctionaryDefinitionLink and Regulation4FunctionaryDefinitionLinkedCompliant connect the report to FunctionaryQualification / IsFunctionary and require the identity on the qualification record to match the functionary represented by the report whenever the regulation 4 trigger is active. Existing report-preparation, Form 2 substantial-correspondence, signature and hand/electronic-channel requirements remain unchanged. Regulation 5's adult-reporter route is untouched.

**Regressions:** qualified same-identity functionary; unqualified reporter; identity mismatch; no-trigger boundary with no fabricated qualification/identity requirement.

**Code commits:** model 44289f47b490a0ae47c1fd0477b356fab0bbcb96; Verification 4b1cca412a0a01c772db4ef0d7fa5c764bea25da.

**Verification:** exact-head Lean workflow [51338117126](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/51338117126) passed: pinned Lean setup, whitespace, proof-hole scan, Lake resolution, full formalisation build and executable model inventory. The regulation 4(1) increment is verified on code head 4b1cca412a0a01c772db4ef0d7fa5c764bea25da.

**Boundary:** the identity token is a model correlation, not proof of actual identity, registration or occupational status. This closes only the identified regulation 4(1) definition-use gap; A5's 52-term paragraph-level reconciliation and external/historical version work remain open.


## A5 — Section 18B(3) functionary disciplinary subject classification — 23 December 2026

**Finding:** the section 18B subject register represented subsection (3)'s disciplinary safeguard as the generic subject adequateDisciplinarySteps. That label did not identify the statutory class of person to whom the safeguard relates.

**Implementation:** renamed the subject constructor to functionaryNonComplianceDisciplinarySteps and added section18b_requires_functionary_noncompliance_subject, proving that the subject is included in the required nine-part register. Added a Verification regression. The overall subject count remains nine; no extra subject or broader disciplinary power was invented.

**Code commits:** Instruments.lean b99f7cd3c8a7de9f3cc36bb0f58b1da376092225; Verification.lean f4e518add08cf3968693d5a02fc7b5fc2692c17d.

**Verification:** exact-head Lean workflow [51338783174](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/51338783174) passed pinned Lean setup, whitespace, proof-hole scan, Lake resolution, full formalisation build and executable model inventory.

**Boundary:** this is a class-level directive-content requirement, not an individual misconduct finding or proof that any of the five departments has issued compliant directives. Actual directive acquisition/content and parliamentary-submission evidence remain separate C4/C5 tasks; A5 remains partial.


## A5 — Section 1 weapon definition → section 18(1) weapon-threat aggravator — 23 December 2026

**Finding:** the s 18(1) other-offence branch used a boolean weapon-threat fact. It did not require the asserted weapon to fall within the section 1 DVA definition or preserve the distinction between the Firearms Control Act categories and the residual-object likelihood route.

**Implementation:** added `WeaponDefinitionEvidence` / `IsDvaWeapon` in `Definitions.lean`. The six enumerated Firearms Control Act categories require an external FCA s 1 classification input; the residual-object category requires the DVA likelihood condition. `Section18AggravatingFacts` now carries optional typed weapon-threat evidence, with a coherence predicate linking it to the weapon-threat fact. `Section18ProtectedProsecution.Qualifies` requires coherence and qualifying weapon evidence for the s 18(1) other-offence branch only. The s 17(1)(a) branch remains independent of aggravating facts.

**Regressions:** missing weapon evidence; contradictory weapon-threat boolean/evidence; unsupported FCA classification; residual object without likelihood; residual object with likelihood; independent s 17(1)(a) branch.

**Verification:** exact-head CI [run 51339565025](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/51339565025) passed pinned Lean 4.19.0, whitespace, proof-hole scan, Lake resolution, full 74-target build and executable model inventory. The workflow head `9b9f1de0bfe040d871c671e6fc4ea7bcb0055d6c` has the same source tree as code head `72c04995ab9bd6f21483a24272e5150078bdd0fb` (no file differences in the GitHub comparison). Early exact-head runs exposed test-only namespace and proof-simplification defects in the new regressions; the failures were traced to the fixture/proof scripts, corrected, and followed by this passing run. No admitted proof shortcuts were introduced.

**Boundary:** the FCA category classification, actual weapon identity and threat facts are evidence inputs. The FCA is not formalised. The separate related-person target issue and wider s 18(1) factual/legal assessment remain open.


## A5 — Section 18(1) related-person target qualification — 23 December 2026

**DVA anchors:** s 1(1), definition of “related person”; s 18(1), aggravated offence against a complainant or related person. The operative s 18(1) text is the Act 14 of 2021 s 23(a) amendment, GG 45824, printed pp. 56–58, effective 14 April 2023 under Proclamation R.117. The section 1 definition was inserted by Act 14 of 2021 s 2, GG 45824, printed pp. 8–16, effective 14 April 2023.

**Finding:** the existing section 1 `RelatedPersonDefinitionEvidence` / `IsRelatedPersonByStatutoryDefinition` model was not consumed by the s 18(1) aggravator. The previous injury and weapon-threat propositions conflated complainant and related-person targets, so an arbitrary target could satisfy the “related person” limb without proving the statutory relationship to the complainant.

**Implementation:** `Section18AggravatingFacts` now separates complainant-targeted facts from three typed related-person target routes: grievous bodily harm, dangerous wound and weapon threat. Each related-person route carries `RelatedPersonDefinitionEvidence`. `Section18ProtectedProsecution` now records the complainant identity, and `RelatedPersonTargetsQualified` requires each supplied related-person target to (i) be assessed relative to that same complainant and (ii) satisfy one of the statutory family, household or court-assessed close-relationship routes. The weapon-threat coherence and section 1 weapon-class qualification remain in force. The independent s 17(1)(a) prosecution class and complainant-targeted aggravators remain available without importing a related-person test.

**Regressions:** a qualifying family-member target is accepted; a target satisfying none of the three section 1 routes is rejected; a family relationship to a different complainant is rejected; the complainant-only weapon-threat route remains accepted; the unrelated-offence domestic-relationship boundary and independent s 17(1)(a) branch remain covered.

**Code commits:** `f6a433dc9dcd301aba01fe99abde43a413e5f5cf` (Prosecution); `e3d3acc8cbdcfa1f0cdcafa9a97faf8bf66c72e4` (initial Verification); `1b58ef011673e77f141e7aff381e39823e984d5e` (corrected stale regression fixture); `3a6fd479f63ed3a0e0b5566ed4023c9e831bbf14` (dedicated positive regressions for the dangerous-wound and related-person weapon-threat routes).

**CI history:** run [51348223530](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/51348223530) compiled the aggregate build but failed at executable Verification because one existing negative fixture still used the superseded weapon-threat field name. The fixture was corrected without changing the legal predicate. Run [51348678237](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/51348678237) then passed for code head `1b58ef011673e77f141e7aff381e39823e984d5e`. The test suite was subsequently strengthened so each of the three related-person target routes has its own positive regression. Exact-head CI [run 51349118350](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/51349118350) passed for code head `3a6fd479f63ed3a0e0b5566ed4023c9e831bbf14`: pinned Lean 4.19.0, whitespace check, proof-hole scan, Lake resolution, full 74-target build and executable model inventory all succeeded.

**Boundary:** the identity token is an in-model correlation, not authentication of a real-world person or proof of the underlying family/household/close-relationship facts. The court-assessed close-relationship route remains an evidential/judicial input. A5 remains partial; the wider 52-term consumer reconciliation and incorporated-definition version intervals remain open.


## A5 — Section 1 complainant/child definition consumed by s 4(1)(a) — 23 December 2026

Gap found: ComplainantDefinitionAssessment represented the section 1 child-in-care extension with an unconstrained proposition. It did not consume the already-modelled under-eighteen IsChild predicate. Consequently, the model could accept an adult care-dependent as a child complainant if the proposition were asserted. In addition, s 4(1)(a)'s “any complainant” applicant gate remained a Boolean and was not connected to the statutory definition.

Implementation: moved the shared IsChild predicate from Definitions.lean to Model.lean to make it available to the core complainant definition without an import cycle. ComplainantDefinitionAssessment now carries the assessed person's age and requires IsChild for the child-in-care alternative. The principal complainant's domestic relationship and subjected/allegedly-subjected condition remain necessary. Section4ComplainantDefinitionLink / Section4ComplainantDefinitionLinkedCompliant connects the identified s 4(1) applicant to the same person whose complainant status is assessed, retaining all existing s 4(1) filing conditions.

Regressions: principal complainant accepted; 17-year-old child in care accepted; different applicant identity rejected; 18-year-old care-dependent rejected; child-in-care route rejected where the principal complainant does not meet the domestic-violence limb. Existing child threshold tests remain in place.

Files: DomesticViolence/Model.lean; DomesticViolence/Definitions.lean; DomesticViolence/Application.lean; DomesticViolence/Verification.lean; source/section-1-child-and-caregiver-definitions.md; source/section-4-exact-gazette-collation.md; docs/TRACEABILITY.md.

Code commits: bd9b79572f4262612f98e9956a600a2b929d57d5 (s 4 consumer link); d75ba56134cb7f8c09ef71dca2cb392ae1abfc7a (shared child predicate and strengthened definition); 790f144a3f97d1f5399df5e84689c63cb38e09e7 (Definitions import-site correction); 632aca6093835ed957be806fba088cb052911e8d (regression suite).

CI history: run [51353909478](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/51353909478) compiled the complete project but failed in two Verification simplification goals because the new `IsChild 17` proposition was not unfolded. The proof scripts were corrected by including the shared predicate in the simplification set. Exact-head CI passed in [run 51354414540](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/51354414540) for code head `b55dd85c8074430a0b5010a9c43a9c48e9d9cfb8`: pinned Lean 4.19.0, whitespace check, proof-hole scan, Lake resolution, full 74-target build and executable model inventory all succeeded. The later documentation-only commits are not part of this code-head verification.

Boundary: this closes only the s 4(1)(a) applicant use and the age qualification of the child-in-care route. It does not formalise the s 4(3) representative applicant, the s 4(4) independent child application, or the full 52-term cross-section audit. Age, identity, care, domestic-relationship and allegation evidence remain external facts.


## A5 — Section 1 child definition consumed by s 4(4) independent application capacity — 23 December 2026

Gap found: the exact s 4 collation records the independent s 4(4) route (“any child, or any person on behalf of a child”) but the section 1 child definition had not been connected to a model of that route. The s 4(1)(a) complainant link did not cover this distinct statutory capacity.

Implementation: Section4ChildApplicationCapacityFacts and Section4ChildApplicationCapacityAvailable now require the child to satisfy the shared under-eighteen IsChild predicate and the applicant either to be that child or to act on the child's behalf. No parental/guardian/other-person consent or assistance prerequisite is introduced. The route remains distinct from s 4(1)(a)'s complainant-applicant link and s 4(3)'s representative route.

Regressions: 17-year-old applying personally accepted; another person acting on behalf of a child accepted; 18-year-old rejected; adult not acting on behalf rejected.

Files: DomesticViolence/Application.lean; DomesticViolence/Verification.lean; source/section-4-exact-gazette-collation.md; source/section-1-child-and-caregiver-definitions.md; docs/TRACEABILITY.md.

Code commits: 38f854a6884b2a51da2ae7fb818891a95da7e2bb (capacity model); 04df62a5ab808621a7ee9e07f18f90ce2d430a25 (regressions).

Exact-head Lean CI passed in [run 51354970097](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/51354970097) for code head `04df62a5ab808621a7ee9e07f18f90ce2d430a25`, including pinned Lean 4.19.0, whitespace/proof-hole checks, full 74-target build and executable inventory.

Boundary: this closes the s 4(4) child-definition capacity link only. It does not model the full s 4(4) application process, s 4(3) representative-applicant rules, or the wider A5 52-term reconciliation and incorporated/historical definition versions.


## A5 s 4(1) and s 4(4) documentation synchronization verification — 23 December 2026

The combined source, traceability, checklist, unresolved-issue and README records for the s 4(1)(a) complainant link and s 4(4) child-capacity link were present on documentation head 0128553f8b1bd4d847800c2be1a434ab2084e9a0. The full Lean workflow passed in [run 51355428580](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/51355428580), including pinned Lean 4.19.0, whitespace and proof-hole checks, full 74-target build and executable inventory. The two code increments retain their own exact-head results: s 4(1)(a), run 51354414540; s 4(4), run 51354970097.


## A5 — Medical-practitioner registration consumed by functionary routes — 23 December 2026

**Gap:** the DVA s 1(1) “medical practitioner” definition is registration-based under the Health Professions Act 1974. The typed `MedicalPractitionerQualification` / `IsDvaMedicalPractitioner` model existed, but `FunctionaryQualification.registeredMedicalPractitioner` was an independent proposition. The existing aggregate functionary links to s 2A(2) and s 4(3) did not require that specific direct route to satisfy the typed registration predicate.

**Implementation:** added `FunctionaryMedicalPractitionerRouteCoherent` in `WholeAct.lean`. Added `Section2AFunctionaryMedicalPractitionerDefinitionLink` to carry the registration requirement into the s 2A reporter route, and `Section4RepresentativeMedicalPractitionerDefinitionLink` to carry it into the s 4(3) functionary representative route. Each preserves its existing consumer conditions; the s 4(3) material-interest alternative and the other functionary routes are not narrowed. Projection theorems expose the imported registration condition.

**Regressions:** `Verification.lean` checks the positive route projection, rejects an unregistered person whose medical-practitioner functionary flag is asserted, and checks the registration projection through both s 2A and s 4(3) consumer wrappers.

**Source:** `source/section-1-medical-practitioner-functionary-consumer-link.md`; Act 14 of 2021 s 2, GG 45824 printed p. 14; effective 14 April 2023 under Proclamation R.117/2023.

**Code commits:** `b1032e1886c881124837063d67d705fb6b08ad27` (s 2A typed route); `0d150e3cfa9fb81d399dba1ac9f150534f758c95` (s 4(3) consumer); `c735be88764742b738b4855c5f85fd62bde9d533` (regressions).

**Verification:** initial regression run [51370672968](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/51370672968) failed in Verification because the appended examples were outside `DomesticViolenceAct`; the aggregate build before Verification succeeded. The regression block was wrapped in the intended namespace. Corrected code head `4149c0e8eea8491f93d6d745e4d88a77c5005f8d` passed exact-head CI in [run 51371084253](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/51371084253): pinned Lean 4.19.0, whitespace validation, proof-hole scan, Lake resolution, full formalisation build and executable model inventory all succeeded. The intermediate commit runs are not treated as verification of the final regression head.

**Boundary:** registration and identity remain evidence inputs. This does not formalise the Health Professions Act generally, prove an individual's real-world registration, or close A5. The 52-term consumer reconciliation, incorporated-enactment version intervals, historical definitions and A1/A2/A3 dependencies remain open.


## A5 — Social-worker registration consumed by functionary routes — 23 December 2026

**Gap:** the DVA s 1(1) “social worker” definition requires registration under s 17 of the Social Service Professions Act 1978. The typed `SocialWorkerQualification` / `IsDvaSocialWorker` model already existed and was used by other consumers, but `FunctionaryQualification.qualifiesAsSocialWorker` remained an independent proposition. The s 2A and s 4(3) aggregate functionary bridges did not constrain that direct functionary branch.

**Implementation:** added `FunctionarySocialWorkerRouteCoherent`, requiring the typed registration predicate whenever the social-worker functionary route is asserted. Added `Section2AFunctionarySocialWorkerDefinitionLink` and `Section4RepresentativeSocialWorkerDefinitionLink` to carry the requirement through the existing s 2A reporter and s 4(3) representative-applicant consumers. The s 4(3) material-interest alternative and other functionary routes remain unchanged.

**Regressions:** positive route projection; negative asserted-but-unregistered social-worker route; projection through both operative consumers.

**Source:** `source/section-1-social-worker-functionary-consumer-link.md`; exact wording record `source/section-1-new-definitions-social-worker-through-weapon-exact-collation.md`; Act 14 of 2021 s 2, GG 45824 printed p. 16; effective 14 April 2023 under Proclamation R.117/2023.

**Code commits:** `7911e5845fc7a6e1731ebbe4e499316ec0e01e97` (consumer predicates and projections); `ec2764228e05c3aea83db557c8242898647a89d1` (regressions).

**Verification:** exact-head CI passed in [run 51371759766](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/51371759766) for regression head `ec2764228e05c3aea83db557c8242898647a89d1`: pinned Lean 4.19.0, whitespace validation, proof-hole scan, Lake resolution, full formalisation build and executable model inventory all succeeded.

**Boundary:** registration and identity remain evidence inputs. This does not formalise the Social Service Professions Act generally or close A5; incorporated-enactment version intervals, historical definitions, the 52-term consumer reconciliation and A1/A2/A3 dependencies remain open.


## A5 — Educator qualification consumed by functionary routes — 23 December 2026

**Gap:** the DVA educator definition already had a typed institution/activity model, but `FunctionaryQualification.educator` remained a bare proposition. The aggregate functionary bridges at ss 2A(2) and 4(3) did not require that direct route to satisfy the typed educator definition.

**Implementation:** added `FunctionaryEducatorRouteCoherent`, `Section2AFunctionaryEducatorDefinitionLink` and `Section4RepresentativeEducatorDefinitionLink` in `WholeAct.lean`. When the educator route is asserted, the evidence must satisfy `IsDvaEducator`, preserving the existing statutory institution and activity constraints. The s 4(3) material-interest alternative and other functionary routes remain independent.

**Regressions:** positive route projection; negative unsupported educator route where the typed activity predicate fails; projections through both section 2A and section 4(3) consumers.

**Source:** `source/section-1-educator-functionary-consumer-link.md`; underlying semantic audit `source/section-1-educator-electronic-communications-audit.md`.

**Code commits:** `939ef13810fb6e46baae44f6160631f49f28eb58` (consumer predicates and projections); `d1fad4796ff381c25c55c4a8ea4fc7699c0166c4` (regressions).

**Verification:** exact-head CI passed in [run 51372258609](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/51372258609) for regression head `d1fad4796ff381c25c55c4a8ea4fc7699c0166c4`: pinned Lean 4.19.0, whitespace validation, proof-hole scan, Lake resolution, full formalisation build and executable model inventory all succeeded.

**Boundary:** institution and activity facts remain evidence inputs. This does not formalise the education statutes or close A5; incorporated-enactment versions, historical definitions, wider cross-section reconciliation and A1/A2/A3 dependencies remain open.


## A5 — Care-giver qualification consumed by functionary routes — 23 December 2026

**Gap:** `IsCareGiver` already represented the strict over-eighteen threshold and alternative responsibility-for-daily-needs/substantial-contact limbs, but `FunctionaryQualification.careGiver` remained a bare proposition. The s 2A and s 4(3) aggregate functionary links did not constrain that direct branch.

**Implementation:** added typed `CareGiverQualification` / `IsDvaCareGiver` in `Definitions.lean`, reusing the existing predicate. Added `FunctionaryCareGiverRouteCoherent`, `Section2AFunctionaryCareGiverDefinitionLink` and `Section4RepresentativeCareGiverDefinitionLink` in `WholeAct.lean`. The s 2A and s 4(3) consumers now project the typed care-giver qualification whenever that direct functionary branch is asserted. The material-interest alternative and other functionary routes remain independent.

**Regressions:** qualifying adult with substantial contact; rejection at age eighteen; positive projections through both section 2A and section 4(3).

**Source:** `source/section-1-care-giver-functionary-consumer-link.md`; existing semantic audit `source/section-1-child-and-caregiver-definitions.md`.

**Code commits:** `98c189d7fa9b985b9b0aab14bbfe2c56caf29d95` (typed qualification); `2afad7a8250d89662de34c277a0eeaaf4f6aea57` (consumer predicates and projections); `8b6c17f351b38eacceb480e3088dd51f77a3ca70` (regressions).

**Verification:** exact-head CI passed in [run 51372834955](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/51372834955) for regression head `8b6c17f351b38eacceb480e3088dd51f77a3ca70`: pinned Lean 4.19.0, whitespace validation, proof-hole scan, Lake resolution, full formalisation build and executable model inventory all succeeded.

**Boundary:** age, care responsibility, substantial contact and identity remain evidence inputs. This does not close A5, the 52-term consumer reconciliation, historical definitions, incorporated-enactment versions or A1/A2/A3 dependencies.


## A5 — Canonical functionary direct routes enforce typed definition evidence — 23 December 2026

**Adversarial finding:** the first medical-practitioner, social-worker, educator and care-giver route wrappers were optional overlays. The original `IsFunctionary` predicate still accepted the corresponding direct route flags as bare propositions. A caller using the generic section 2A, section 4(3) or regulation 4 link could therefore bypass those wrappers. That was not sufficient closure.

**Correction:** moved `FunctionaryQualification` below the underlying typed qualification declarations and added optional embedded evidence for medical practitioners, social workers, educators and care givers. `IsFunctionary` now requires the route flag, matching embedded evidence and the corresponding `IsDva...` qualification predicate for each of those four direct branches. The section 2A, section 4(3) and regulation 4 consumers all use `IsFunctionary`, so the invariant now applies through the original generic links. Route-specific wrappers additionally require equality between their evidence argument and the evidence embedded in `FunctionaryQualification`. The health-care personnel, public-health official and Ministerial Gazette routes remain unchanged.

**Regressions:** four explicit negative examples reject a bare route flag without evidence for each of the four direct branches. Existing positive evidence cases remain for social-worker representative applicants and medical-practitioner regulation 4 reporters; route-specific section 2A and section 4(3) projections remain covered. The health-care personnel designation theorem was updated to distinguish typed direct routes from the separate designated route.

**Code commits:** `58c9d3aedfff0ceb2dabb67484eba52498943f32` (canonical evidence fields and predicate); `52e363d4e09780448f7ba334a57e431409fff721` (declaration dependency order); `e7d4f16061dcb4ff6ecbeb101bff9c148a3466f7` (route-wrapper evidence identity); `43dd8b4b63700c29ed83a79762021ef928de3861` (no-bypass regressions); `16c27471103dae5d06d6c647de7bb99a224b1ca3` (final regression proof corrections).

**Verification:** exact-head CI passed in [run 51374992843](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/51374992843) for code head `16c27471103dae5d06d6c647de7bb99a224b1ca3`: pinned Lean 4.19.0, whitespace validation, proof-hole scan, Lake resolution, full formalisation build and executable model inventory all succeeded. Earlier intermediate runs exposed declaration-order, projection and simplification defects; these were corrected before the passing exact-head run.

**Source:** `source/section-1-functionary-canonical-typed-route-evidence.md`.

**Boundary:** typed qualifications remain evidence inputs and do not prove real-world registration, employment, appointment, activity, care or contact. This closes the canonical direct-route bypass only; A5, the wider 52-term reconciliation, incorporated-enactment versions, historical definitions and A1/A2/A3 remain open.


## A5 — Emergency monetary relief definition consumed by section 7(4) — 23 December 2026

The section 1 definition was already formalised as the disjoint compensation and maintenance alternatives, with the expanded pre-/at-issue compensation timing, seven statutory loss heads, domestic-violence causation, specified maintenance beneficiaries, complainant-care relationship, respondent duty of care and pending Maintenance Act proceedings. Section 7(4) separately modelled the court's discretion, consideration of both parties' financial needs/resources and the civil-judgment effect. The missing connection was that an ordered relief item did not have to satisfy either defined s 1 category.

Added Section7EmergencyReliefDefinitionLink and Section7EmergencyReliefDefinitionLinkedCompliant in ProtectionOrders.lean. When relief is ordered, the link requires optional typed evidence to contain a qualifying compensation or maintenance kind. No evidence is required when the court does not order relief, preserving the statutory discretion and no-order boundary.

Regressions: positive compensation and maintenance cases; negative compensation causation case; negative maintenance duty-of-care case; rejection of an order without a typed category; and acceptance of the no-order case with no relief evidence. The existing s 7(4) financial-needs/resources and civil-judgment requirements remain intact.

Primary sources: Act 14 of 2021 s 2, GG 45824 printed folios 10–11 (definition substitution); original Act 116 of 1998 s 7(4), GG 19537 printed folio 10; Proclamation R.117 of 2023, effective 14 April 2023. Section 7(4) was not amended by Act 14/2021 s 13.

Code head: 35de430956d93198f1e84fd9e703c9bd6a352ca1. The first exact-head run 51376893928 caught an incorrect compensation constructor in the new Verification fixture; the constructor was corrected. Exact-head CI then passed in [run 51377000145](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/51377000145): pinned Lean 4.19.0, whitespace validation, proof-hole scan, Lake workspace resolution, full 74-target build and executable model inventory all succeeded. A5 remains partial; this increment closes one defined-term consumer connection only.


### Section 1 child definition → section 7(5)(c) address-protection link

| DVA source | Lean consumer | Source record | Verification |
|---|---|---|---|
| s 1(1), “child”; s 7(5)(a)–(c) | IsChild; Section7AddressProtectionDefinitionLink; Section7AddressProtectionDefinitionLinkedCompliant in Model.lean / ProtectionOrders.lean | source/section-1-child-definition-section-7-address-protection-link.md; source/section-7-exact-gazette-collation.md | Requires under-eighteen typed age and same protected-subject correlation when the child route is asserted; preserves all existing s 7(5) safeguards. Exact-head CI pending. |


## A5 — Section 1 child definition consumed by section 7(5)(c) address protection — 23 December 2026

The section 7(5) model already preserved the address omission/necessity rule, safety-direction condition and stronger child-address non-disclosure rule pending a children's court inquiry. However, the child-status proposition was not bound to the section 1 under-eighteen predicate or to the identity of the person whose address was protected.

Added Section7AddressProtectionDefinitionLink and Section7AddressProtectionDefinitionLinkedCompliant. When the child route is asserted, a typed age must satisfy IsChild and its subject-correlation token must match the protected address subject. The existing section 7(5) conditions remain unchanged. The evidence is optional where no child route is asserted.

Regressions cover age 17, rejection at age 18, identity mismatch, missing age evidence and the no-child boundary. Source record: source/section-1-child-definition-section-7-address-protection-link.md; primary amendment locator: Act 14 of 2021 s 13(c), GG 45824 printed p. 48; commencement 14 April 2023 under Proclamation R.117 of 2023.

Code head: 55b1ba173dda7b2d43233b5328dcc182c8ce19aa. Exact-head CI passed in [run 51378048701](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/51378048701): pinned Lean 4.19.0, whitespace validation, proof-hole scan, Lake workspace resolution, full 74-target formalisation build and executable model inventory all succeeded. A5 remains partial; this increment closes one definition-use connection only.


## A5 — Related-person definition consumed by section 7(5) address protection — 23 December 2026

The s 7(5)(a)–(c) protection applies to the complainant or related person to whom the order relates. The existing privacy model encoded the safeguards but did not require the related-person branch to satisfy the s 1 definition for the actual person whose address was protected.

Added `Section7RelatedPersonAddressProtectionDefinitionLink` and `Section7RelatedPersonAddressProtectionDefinitionLinkedCompliant` in `DomesticViolence/ProtectionOrders.lean`. A related-person subject now requires typed s 1 evidence tied to the same complainant and address subject; the complainant branch instead requires direct identity correspondence and no related-person evidence. The link composes with the existing child-age link and matches the protected-subject identity. No shared-residence condition is added to the related-person close-relationship alternative.

Regressions cover the family, household and court-assessed close-relationship alternatives, missing evidence, mismatched complainant, mismatched related person, complainant-address positive boundary and complainant identity mismatch. A related child fixture also verifies the same-subject correlation across related-person and child evidence.

Primary source: Act 14 of 2021 s 13(c), GG 45824 printed p. 48, effective 14 April 2023 under Proclamation R.117 of 2023; see `source/section-7-exact-gazette-collation.md` §2.3 and `source/section-1-related-person-definition-audit.md`. Source record: `source/section-1-related-person-definition-section-7-address-protection-link.md`.

**Verification:** exact-head CI passed in [run 51381773487](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/51381773487) for code head `c44ec080f12dcfc21c2a6bcf2ee4ea6a97c3b1f9`: pinned Lean 4.19.0, whitespace validation, proof-hole scan, Lake resolution, full formalisation build and executable model inventory all passed. This is one bounded A5 consumer link; related-person uses in ss 8 and 9, the full 52-term reconciliation and A1/A2/A3 dependencies remain open.


## A5 — Related-person definition consumed by section 9(1) seizure grounds — 23 December 2026

The two s 9(1) seizure grounds included a related person as a possible target, but the aggregate predicates did not require the related-person alternatives to consume the section 1 definition. Added `Section9RelatedPersonSeizureDefinitionLink` / `Section9RelatedPersonSeizureDefinitionLinkedCompliant` in `ProtectionOrders.lean`. The s 9(1)(a) threat target and s 9(1)(b) best-interests target are separate typed branches; each requires a qualifying related-person record relative to the proceeding complainant and must be represented in its aggregate statutory ground. Other target alternatives remain independent.

Regressions cover family, household and judicially assessed close relationship; missing evidence; mismatched complainant; an asserted related-person ground absent from the aggregate facts; and the generic other-person boundary. The related-person close-relationship branch has no shared-residence requirement.

Primary source: Act 14 of 2021 s 15, GG 45824 printed pp. 50–52, effective 14 April 2023 under Proclamation R.117 of 2023. Source record: `source/section-1-related-person-definition-section-9-seizure-link.md`.

**Verification:** exact-head CI passed in [run 51382450022](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/51382450022) for code head `1a46510fc3649ffbe533904eeb97f596ba039a4f`: pinned Lean 4.19.0, whitespace validation, proof-hole scan, Lake resolution, full formalisation build and executable model inventory all passed. This is one bounded A5 consumer link; section 8(5), the 52-term reconciliation and A1/A2/A3 remain open.


## A5 — Related-person definition consumed by section 8(5)(a), (d) breach assessment — 23 December 2026

The s 8(5)(a) risk and s 8(5)(d) prior-harm factors refer to the complainant or a related person, while the existing assessment facts were generic and did not distinguish those targets. Extended the canonical `Section8BreachSAPSMemberDefinitionLink` with separate related-person assertion/evidence pairs for the two factors. Each supplied related-person record must satisfy the section 1 definition relative to the same proceeding complainant and must correspond to the relevant consideration field. The existing s 8(4)–(5) SAPS-member qualification and same-member identity gates remain intact; complainant-only consideration requires no related-person evidence.

Regressions accept a family-member risk target and household-member prior-harm target; reject missing evidence, mismatched complainant and a target outside the statutory definition; and preserve the no-related-person boundary.

Primary source: Act 14 of 2021 s 14(c), GG 45824 printed pp. 48–50, effective 14 April 2023 under Proclamation R.117 of 2023. Source record: `source/section-1-related-person-definition-section-8-breach-assessment-link.md`.

**Verification:** exact-head CI passed in [run 51384355264](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/51384355264) for code head `a83c616cb154d3ae1ca37b556475b00e094f8ef1`: pinned Lean 4.19.0, whitespace validation, proof-hole scan, Lake resolution, full formalisation build and executable model inventory all passed. CI initially caught a misplaced doc-comment boundary, a changed conjunction projection, and missing simplification of the no-related-person `none` evidence boundary; all were corrected before this passing run. This is one bounded A5 consumer link; the 52-term reconciliation and A1/A2/A3 remain open.


## A5 — Related-person definition consumed by section 1 harassment and related-person-abuse forms — 23 December 2026

The s 1 harassment definition permits a related person as a target only in the following/loitering routes. The previous enum represented that target but did not qualify it. The s 1 related-person-abuse model collapsed four distinct statutory routes and carried no typed related-person evidence.

Added complainant identity and optional related-person evidence to `HarassmentFacts`; the new `HarassmentTargetDefinitionLinked` requires a qualifying related-person record for the related-person following/loitering route and preserves complainant-only alternatives. Reworked `RelatedPersonAbuseFacts` around the four enacted routes, each carrying typed related-person evidence relative to the complainant while preserving the complainant-harm capability condition.

Verification now exercises related-person following/loitering, complainant-only harassment, missing/wrong related-person evidence, all four related-person-abuse routes, wrong complainant and non-qualifying target.

Primary source: Act 14 of 2021 s 2, GG 45824 printed folios 6–8; effective 14 April 2023 under Proclamation R.117 of 2023. Source record: `source/section-1-related-person-definition-harassment-abuse-link.md`.

**Verification:** exact-head CI passed in [run 51386327020](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/51386327020) for code head `f7d7e6af14a99ac5efe661036111ffb515c9550a`: pinned Lean 4.19.0, whitespace validation, proof-hole scan, Lake resolution, full formalisation build and executable model inventory all passed. CI exposed missing fixture fields and a duplicated target-field insertion in the pre-existing harassment regressions; these were corrected before the passing run. The model does not decide underlying family/household facts or the court's close-relationship assessment. A5, the 52-term reconciliation and A1/A2/A3 remain open.


## Whole-Act coverage audit — 23 December 2026

A live-head audit was recorded at `source/whole-act-formalisation-gap-audit-2026-12-23.md`. It verifies that the repository has a 35-component Preamble/Act/Schedule inventory, 93 registered ActRule records and model anchors for all 52 defined terms in current s 1. It also confirms that these are not, by themselves, evidence that every operative paragraph has been source-reconciled, legally classified, semantically implemented and regression-tested.

The audit therefore preserves the controlling status: A1 open; A3/A5 partial; B1 open; B2 open; B3–B10 partial. No legal coverage or completion claim has been inflated. The current live branch at the start of this audit was `a802344e47663f9f5e4f8bc9f045796de1d3ec71`; its exact-head documentation CI run `51386712122` passed, but that run predates the audit documentation commit and does not establish whole-Act completeness.

The next execution target is a paragraph-level B1 ledger covering the Preamble, all sections (including inserted sections) and the Schedule, followed by a source-unit-to-ActRule mapping and B2 semantic gap analysis. The audit defines the required evidence fields and completion rule. The documentation updates are recorded in commit `07bc756d12698eff4ebf5d740c5a4ff96ee34ab9` (audit record), followed by the checklist update; this progress entry is a further documentation-only update.

## Section 20 and Schedule — bounded formalisation increment (23 December 2026)

Added `ScheduleAmendmentTarget` and `allScheduleAmendmentTargets` to `DomesticViolence/Schedule.lean`, enumerating the five amendment limbs in the DVA Schedule. The semantic models remain separately typed for the Criminal Procedure Act s 40(1)(q), Firearms Control Act Schedule 2 item 7(e), Protection from Harassment Act ss 1(2) and 10(5)(a), and Superior Courts Act s 47(1). A decidable theorem verifies the five-target inventory.

A source audit at `source/section-20-schedule-formalisation-audit-2026-12-23.md` records the source mapping and, importantly, the limits: this is not a formalisation of the external Acts; each Schedule limb still needs paragraph-level source reconciliation and complete positive/negative/boundary tests. The inventory theorem is not treated as proof of legal semantics. Section 20 and the Schedule remain partial; no whole-Act completion status changes.

Code commits: `fffb048a80c2f0e5f256532812b646949e414d20` (initial inventory), `2e55ac6503546597ab11cefc62e1b64537d8a259` (removed tautological helper claims). Source audit commit: `c44cedd6c6d45a86d03548f36a7e12c3fd675fd6`. Checklist/progress updates follow.

## Sections 21–22 — repeal, savings and commencement formalisation (23 December 2026)

A previously catalogue-only area has received a substantive Lean model. New module `DomesticViolence/TransitionAndCommencement.lean` formalises DVA s 21(1)'s five repealed predecessor-Act provisions; s 21(2)'s three saved matter classes and predecessor-origin condition; and s 22's short title and presidential-proclamation/Gazette commencement gateway. The module is imported by the root aggregate and WholeAct.

Focused regressions in `DomesticViolence/Verification.lean` cover the enumerated repeal set, savings classes, origin and non-origin boundaries, the positive commencement gateway and the no-proclamation negative case.

Source record: `source/sections-21-22-repeal-savings-commencement-formalisation-2026-12-23.md`. Primary text: Department of Justice consolidated Act updated to GG 48419 and original GG 19537. This increment does not model the predecessor Act's substantive law and does not close whole-Act formalisation. Exact-head full CI [51625638007](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/51625638007) passed for code head `99c5ee6512e78913770d035255f0eff8ec9457b8`, including whitespace validation, proof-hole scan, Lake resolution, full Lean build and executable model inventory.

## Preamble and Schedule semantic refinements — 23 December 2026

The Preamble now has a typed interpretive-context module, preserving its recognition, constitutional regard, international regard and purpose groups separately. The representation expressly avoids treating recitals as independent procedural rules. Source record: `source/preamble-interpretive-context-formalisation-2026-12-23.md`.

The DVA Schedule models for the two PHA amendment limbs were tightened after source comparison. Section 1(2) represents a non-barred concurrent application entitlement rather than a mandatory actual second application. Section 10(5)(a) now separately protects both issuance of a protection order and imposition of a condition or other order against refusal based merely on other available legal remedies. Focused regressions cover both outcomes. Source record: `source/section-20-schedule-formalisation-audit-2026-12-23.md`.

The initial CI failures were caused by duplicate imports of new modules through both the root aggregate and WholeAct. Direct duplicate imports were removed. Exact-head CI is pending; these changes are not yet marked verified. Whole-Act B1/B2 remain open.



## Whole-Act integration correction and B1/B2 audit update (23 December 2026)

The exact-head run `51391117705` failed at the executable inventory after the Lean build passed. The failure was a duplicate declaration: `Section21SavingsFacts` existed in both `DomesticViolence/Offences.lean` and `DomesticViolence/TransitionAndCommencement.lean`. The transition-specific structure and rule have been renamed to `Section21TransitionSavingsFacts` and `Section21TransitionSavingsRule`; the new regression examples were updated. Commits `521eb62d4c62d89e65f4cc994d728509782f9376` and `c4ff076a6927f970efdd420ca8fbc0203b610041` are directly on `main`. Exact-head CI run [51391861428](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/51391861428) was queued at the time of this update; its result is pending.

The audit reconfirmed that `WholeAct.lean`'s 35 component labels and subsection register are not a paragraph-level legal disposition ledger, and the 93 ActRule entries remain descriptive. B1 and B2 remain open. The next formalisation work is to map each exact statutory paragraph/subparagraph to source authority and version interval, legal effect, Lean implementation or reasoned non-mechanisable disposition, regression evidence and reviewer status; then reconcile all 93 ActRule records against that ledger. No Act-wide completion claim is made. A1/A3 source and commencement gates and independent South African legal review also remain open.


### Section 21 semantic consolidation (23 December 2026)

The duplicate section 21 abstraction was resolved properly rather than retained under two names. The generic `Section21SavingsFacts` / `Section21SavingsApplies` declaration was removed from `Offences.lean`; its regression now uses the typed transition model with distinct saved-matter class and predecessor-Act origin. Commits `c033adae3511ee08959b0ab7e5e4d058ef2d1524` and `d0f8884816f36e0e05b8e25ab0433ed01108f03d` are on `main`. Exact-head CI run [51392034655](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/51392034655) is queued. The 93-rule and paragraph-level audit remains outstanding; this narrow fix does not close B1/B2 or complete the Act.


## Execution progress — provision ledgers and Schedule inventory (23 December 2026)

Created two concrete reconciliation work products on `main`: (1) a B1 source-unit locator baseline with 624 original extraction rows (35 whole-provision headings and 589 parenthesised-label candidates) from the repository's SAFLII 3 April 2024 comparison transcription; the ledger now contains 626 rows after two manually identified unnumbered operative units were added for s 11(1)(a) and s 12(1), and bounded source reconciliations have been applied to selected sections; (2) a B2 crosswalk assigning stable IDs to all 93 `wholeActRules` entries, retaining their statutory anchors and marking every row as catalogue-only pending semantic reconciliation. The two ledgers are worklists, not evidence of closure.

The Schedule's previous wording conflated four amended enactments with five amended provisions. The code now proves five distinct Schedule target provisions, while retaining the four enactment-level groupings. Verification asserts both counts. Code commits: `cd5e5e56d9acee800526e91675089c36ddd6b39d`, `14b31d939c45419f21c35f1c35ce2996857ad6f3`. CI for this later revision is pending.


### B1/B2 coarse join and Schedule negative regressions — 23 December 2026

The B2 crosswalk now contains a provisional join from all 93 ActRule anchors to B1 section/label candidates. The automated join found candidate matches for 93/93 rules. It deliberately does not claim nested paragraph identity or semantic equivalence. The B1 ledger still contains 624 unassessed structural rows. Schedule verification was strengthened with negative cases for a non-peace-officer CPA suspicion assessment, a non-DVA act, and a non-DVA civil process against a judge; the FCA order-source type is explicitly checked. Exact-head CI passed in [run 51393151162](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/51393151162), code head `ff2954cd57b791a18e808423f328cefe6d664e51`. All configured build and executable-inventory steps passed. B1/B2 remain open; no whole-Act completion claim is made.


### Section 21(2) pending-at-commencement condition

The earlier typed model omitted the express statutory condition that the predecessor-Act matter be pending when the DVA commenced. This is corrected in code: `Section21TransitionSavingsFacts` now includes `pendingAtCommencementOfDomesticViolenceAct`, and the deeming rule requires both predecessor-Act origin and pending status. The verification suite now exercises all three matter classes and the non-pending negative boundary. The `WholeAct.lean` rule description has been aligned. Code commits: `e09b5929263bc42338a653258a9dfa244431d6f9`, `f53480a5608a9522725c62cbcde7ea82b8dfedcc`, `29e239e566119cee469a9b9b0f5e1cd4fc8c0a4d`. Exact-head CI is pending.


**Section 21 CI correction record:** the first implementation of the pending-at-commencement condition exposed an additional stale Verification example. Runs 51394497858 and 51394550838 failed at the executable verification stage with the expected type mismatch: the old test supplied only predecessor-Act origin. The example was corrected in commit `453ef51d753d3fab57f4875a773ac75e8c5f2542` to require both origin and pending status. Exact-head run [51394740990](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/51394740990) is in progress. The failure and correction are recorded rather than suppressed.


**Section 21 CI correction record:** the first implementation of the pending-at-commencement condition exposed an additional stale Verification example. Runs 51394497858 and 51394550838 failed at the executable verification stage with the expected type mismatch: the old test supplied only predecessor-Act origin. The example was corrected in `453ef51d753d3fab57f4875a773ac75e8c5f2542`. Exact-head run 51394740990 passed; full build and executable model inventory are green for this bounded revision.


### A1 current-component source crosswalk — 23 December 2026

Added `source/a1-current-act-to-source-register-crosswalk-2026-12-23.md`, mapping 35/35 current Act components to source-operation and version evidence. The crosswalk reuses existing exact-collation records and avoids a blanket character-by-character comparison. It is not A1 closure: remaining source-currency/discrepancy questions, nested B1 provision hierarchy, B2 semantic reconciliation and independent legal review remain open.


### A1 source crosswalk and discrepancy consolidation — 23 December 2026

Created a 35/35 current-component source crosswalk and a consolidated register of known transcription defects, PDF/OCR artefacts, publication variances, typographic normalisations and the open s 1 issue U-053. A stale section 3 collation quotation was corrected to “whom they”; the earlier paragraph-boundary correction is now recorded consistently. The section 9 duplicate “be” is resolved as a PDF text-layer artefact by printed-image evidence. A1 remains open; no blanket character-by-character redline is required.


### Official source currency refresh — 23 December 2026

The official Government DVA page still lists the same five principal-Act amending Acts; the 2026 R.7372 notice is a Regulations amendment, not an Act amendment. The Justice consolidation remains updated to GG 48419 (2023); the 2024 s 17(1)(d) amendment remains separately sourced. The 2025 Justice Ministerial reply identifies s 6A as not yet operationalised, and no later commencement proclamation was found in this bounded refresh. See `source/primary-act-currency-review-2026-12-23.md`. A1/A3 remain open for the specific gaps listed in the checklist.


### B1 nested source-unit extraction — 23 December 2026

Created a second-generation B1 register with 35 current components, 52 section 1 definition parents and 590 labelled source-unit candidates, with provisional nested-parent paths. Three compound references are excluded from the label count; ten repeated locator paths and the one-row delta from the earlier 589-row snapshot are flagged for manual review. The Preamble's unnumbered clauses and Schedule rows still require explicit units. This does not close B1 or B2.


### B1 hierarchy correction — 23 December 2026

Corrected the provisional hierarchy extraction after review of repeated labels. Roman numerals are now distinguished from letters; contextual nesting is recorded for the section 1 domestic-violence/harassment lists, s 6(3)(b), and s 11(1)(a). The corrected register reconciles to 589 labelled candidates, 52 definition parents and 35 components, with four cross-reference continuations excluded and no duplicate candidate paths. Primary-source validation and legal disposition remain outstanding.


### Original Preamble marginal-line-number OCR artefact — 23 December 2026

Removed a stray “S” from the comparison transcription after the original Gazette image confirmed it was the marginal line number 5 in the side column. The Preamble text itself is unchanged. B1 source-line locators were regenerated.


### B1 Preamble and Schedule unit register — 23 December 2026

The Preamble's 6/2/4/3 inventory, long title, enacting formula, Arrangement of Sections index, four Schedule parent rows and five operative amendment limbs now have explicit source-unit IDs and candidate Lean anchors. A stray “S” in the working transcription was confirmed against the original Gazette image as marginal line number 5 and removed; the nested B1 source-line ledger was regenerated. See `source/b1-preamble-and-schedule-source-units-2026-12-23.md`. Structural source identification is not primary-source/legal closure.


### B2 declaration-level tranche 1 — AR-001 to AR-007

Mapped the first seven catalogue rules to exact Lean declarations and Verification examples. Corrected a substantive gap in s 17(4): the offence model now reuses the full s 2B failure facts/predicate rather than two disconnected trigger/omission flags. Positive projection and negative trigger/completed-report regressions were added. AR-004 and AR-006 remain partial pending report-specific identity/actor links. Exact-head CI pending; AR-008–AR-093 remain unassessed.


### B2 declaration-level map — AR-001 to AR-074

Rebuilt the crosswalk from the exact 93-row Lean inventory and corrected the two omitted s 6A rows at AR-048/049. Declaration/proof mappings now cover AR-001–AR-074; AR-004 and AR-006 remain partial because the reporting-protection predicates are not yet linked to the same report/actor record; AR-075–AR-093 remain unassessed. The B1 source-unit ID join is still open. The s 17(4) offence-identity code change passed exact-head CI run 51400283767. This is not whole-Act completion.


### Sections 18(3)–(5) and 18A — code increments verified

Added the previously missing Act-level models for SAPS national instructions, member compliance, misconduct, immediate Secretariat notification, discipline, Parliament submission deadlines and six-monthly reporting; also added the s 18A Director-General/Gazette/Minister/disciplinary-content/amendment lifecycle. Exact-head CI passed in runs 51402859086 and 51403008586 respectively. The existing R.3282 instrument model remains separate. These are bounded code closures, not legal sign-off or whole-Act completion.


### B2 declaration-level mapping reaches all 93 catalogue entries

Rebuilt the B2 crosswalk from the exact 93-row Lean catalogue. All 93 entries now have candidate Lean declarations and proof/test locations; AR-004 and AR-006 remain partial due to missing same-report/actor links in the shared reporting-protection model. The remaining 91 have substantive or commencement-conditional model mappings. The exact B1 source-unit join and provision-by-provision legal-effect audit remain open. s 18(3)–(5) and s 18A code increments passed exact-head CI runs 51402859086 and 51403008586.


### Section 12 jurisdiction and national enforceability

Replaced the descriptive section 12 sketch with a substantive area-specific predicate model. Jurisdiction now requires a listed complainant/respondent territorial connection in the court's area or the cause-of-action location in that area; each route is alternative. Connection duration is recorded but no minimum period is imposed. Nationwide enforceability is a separate consequence of an Act protection order. Added positive/negative tests and linked AR-068 to the new model. See `source/section-12-jurisdiction-formalisation-2026-12-23.md`. CI was initially blocked by stale section 12 catalogue regressions and a WholeAct comment syntax error; both have been corrected. Section 12 passed exact-head CI at code commit `070d2243d39b24f9ab3c3dfdc4369097337e6328` (run 51407180087).

### Sections 2A(3) and 2B(3) report/protection identity

Corrected the protection-record key types and linked the s 2A/s 2B protections to the same report and reporter identities. The report record must carry nonempty optional keys; the protection record carries concrete numeric keys. Added positive, mismatched-key and missing-key regressions. The B2 crosswalk now maps AR-004 and AR-006 to these linked predicates. Exact-head CI is pending.


### Exact-head verification of section 12 and report-protection linkage

The section 12 implementation and section 2A/2B report-protection identity model, including the newly added mismatched reporter-ID negative regressions, passed the full Lean CI build. Relevant exact-head runs: [51407180087](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/51407180087) and [51407503998](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/51407503998). The later build includes the reporter-mismatch tests. This closes these bounded code/test increments only; it does not close A1/A3, B1, B2 as a whole or the Act.


### Superseding B1/B2 position — 23 December 2026

The corrected B1 nested-source register now reconciles to 589 labelled units across 35 components and 52 section 1 definition parents; four cross-reference continuations are excluded, and contextual nesting removes the earlier duplicate-path flags. Preamble and Schedule unnumbered source units are separately inventoried. Section 17(1)(i)/(ii) penalty branches are corrected to sibling branches beneath subsection (1), with (aa)/(bb) nested under each. This is still a provisional comparison-transcription hierarchy pending Gazette-level canonical locator review.

The B2 crosswalk now maps all 93 ActRule rows. AR-004 and AR-006 report/protection identity links have been implemented and exact-head CI-verified, including mismatched report ID, mismatched reporter ID and missing-ID regressions (run 51407503998). s 6A remains commencement-conditional. The exact B1 source-unit-to-rule join, per-unit legal-effect/exception/version reconciliation, uncovered semantics and independent legal review remain open. Earlier notes marking AR-004/006 partial or AR-075–093 unassessed are historical checkpoints, superseded by the current crosswalk.


### Section 3A private-residence consumer link — 23 December 2026

Implemented a typed section 3A(1) evidence link. It requires the place to satisfy the s 1 “residence” predicate, separately establishes that the place is private, and correlates the information-holder to that same place. This preserves the statutory distinction between “residence” and “private residence”; it does not assume every defined residence is private. Positive, missing-evidence and non-private-place regressions were added. Source note: `source/section-1-residence-definition-section-3a-private-residence-link-2026-12-23.md`. Exact-head CI passed in run [51413162856](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/51413162856). A5 remains partial.


### Section 4A(10) execution-to-notice/residence continuity — 23 December 2026

Added `Section4AExecutionResidenceDefinitionLink` to compose the existing same-qualified-member continuity model with the notice's typed joint-residence evidence. A directed visit/entry must identify the same issued notice and same qualifying residence, correlated to the same complainant/respondent. Positive and mismatched-notice/residence regressions passed exact-head CI [51414443607](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/51414443607). This is a bounded s 4A increment; A5 and full Act formalisation remain open.


### Section 13(1)(b) shared-residence hand service — 23 December 2026

The new `Section13SharedResidenceDefinitionLink` binds the two personal-hand-service branches to a qualifying s 1 residence and the same complainant/respondent pair. Regressions cover the positive same-party case, wrong-respondent rejection and the boundary where no shared residence exists. Exact-head Lean CI passed [51415179515](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/51415179515). This closes the bounded s 13(1)(b) residence join, not the full service/document workflow or A5.


### Section 1 defined-term consumer closure — “residence” — 23 December 2026

Completed the identified consumer links for the “residence” term across s 3A, s 4A (including execution), s 7, s 13(1)(a) and (b), and the s 1 close-relationship route. Each tranche has exact-head CI. The source inventory now records this as a term-level closure for the current comparison snapshot, while retaining A1/B1 source-version and canonical locator work. A5 remains open for the other 51 defined terms and whole-register reconciliation.


### Section 13(1)(a) affected-recipient identity — 23 December 2026

Added `Section13ServiceRecipientIdentityLink` to require that the person served is the same identified person affected by the document. Positive, mismatched and missing-recipient regressions passed exact-head CI [51416087730](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/51416087730). This closes a bounded identity-consistency gap, not proof of physical service or the complete service workflow.


### Section 13(1)(c) alternative-service judicial assessment — 23 December 2026

Added `Section13AlternativeServiceJudicialLink`: an alternative-service order now consumes a court-made, evidence-supported finding that prescribed service cannot be effected. The assessment is conditional on an order being made; it does not fabricate a judicial decision where the alternative route is unused. Positive, wrong-decision-maker, unsupported-basis and no-order regressions passed exact-head CI [51416606028](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/51416606028).


### Section 15(2) respondent identity — 23 December 2026

Added `Section15MandatoryCostsRespondentLink` so the mandatory costs order recipient must match the respondent named in the final protection order. Positive, wrong-respondent and missing-identity regressions passed exact-head CI [51417201081](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/51417201081). The four statutory cost heads and their conditional incurred-cost rules remain intact.


### Section 15(2) ↔ section 5B cross-reference anomaly — 23 December 2026

Source reconciliation identified an apparent internal numbering mismatch in the enacted Act 14/2021 text: s 15(2)(c) references s 5B(6) for providing information, while s 15(2)(d) references s 5B(7) for removal/disabling; the inserted s 5B(6) is the removal order and s 5B(7) is respondent notification. The model preserves literal references. Added U-076 and DEC-032; independent legal interpretation remains open. No transcription or legal text was silently corrected.


### Section 10(1)–(2) applicant-role consistency — 23 December 2026

Added Section10ApplicationMeritsLink to ensure the applicant role recorded on the written application is the same role used by the court's merits assessment. The complainant-only free-and-voluntary proviso therefore follows the actual application role. Positive complainant/respondent and mismatched-role regressions passed exact-head CI [51418944812](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/51418944812).


**Section 10 applicant/merits role join (23 Dec 2026):** the prescribed application role is now logically linked to the merits assessment role. The complainant-only free-and-voluntary proviso cannot be bypassed or imposed on a respondent application. Exact-head CI passed [51418944812](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/51418944812). See source/section-10-application-merits-role-link-2026-12-23.md.


### Section 1 “court” definition → section 12 jurisdiction — 23 December 2026

Added `CourtQualification.districtIdentity` and `Section12CourtDefinitionLink`. The s 12 jurisdiction test now requires the court to satisfy the section 1 Magistrates' Court qualification and match the district identity. Positive and negative regressions passed exact-head CI [51420705037](https://github.com/zharia/legal-za-domestic-violence-act). This closes one of the court term's many operative consumers; the remaining judicial powers still require A5 reconciliation.


### Section 11(2)(b) court qualification — 23 December 2026

The discretionary power to prohibit publication of other information now consumes the section 1 court definition and requires the interests-of-justice condition. The unconditional s 11(2)(a) ban is not made dependent on a discretionary direction. Exact-head CI passed [51421322164](https://github.com/zharia/legal-za-domestic-violence-act).


### Section 13(2) — operational State fee-bearing trigger — 23 December 2026

Expanded the earlier scheme-level coverage model. `Section13ServiceFeeAssistanceFacts` now identifies the beneficiary class (complainant or respondent), whether the service is a service under the Act, whether that beneficiary lacks means, and whether the State bears the service fee. The operative rule requires State bearing when (and only when) both statutory trigger facts are established. A scheme-to-beneficiary join ensures the complainant and respondent coverage limbs are not conflated. Positive and negative Lean regressions cover the trigger, each absent-trigger case, and the respondent branch. This does not invent a monetary threshold or a means-test procedure absent from the subsection. Code commits: 777d5dcc4337993a4f35e73bde1c86edd86ec22d and f05ddff00c4e96103507fb944b1d77cffba8d299. Exact-head CI verification is pending; do not treat the increment as verified until the workflow completes.


## Section 15(1) discretionary costs — assessed-party identity (23 December 2026)

Added an identity-linked model for the discretionary costs power. The court's section 15(1) conduct assessment is associated with a specific party identity; where the court makes the costs order, the order target must be that same party. A positive projection theorem and a negative mismatch regression were added. This does not add evidence sufficiency as a new statutory element: the existing distinction between the court's satisfaction and the separate evidence-audit record is preserved.

**Code commits:** `a31dcb71f39e5db921862fd12171e6868bb2e582` (model) and `b4590a82c2cf92b97e9b0baa6dbfea32345ee23d` (regressions). Source note: `source/section-15-1-discretionary-costs-party-identity-link.md`. Exact-head CI run [51422825116](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/51422825116) was queued at the time of this update; verification remains pending until completion. Section 15 and the Act remain incomplete.


## Section 15(1) discretionary costs — assessed-party identity (23 December 2026)

Added an identity-linked model for the discretionary costs power. The court's section 15(1) conduct assessment is associated with a specific party identity; where the court makes the costs order, the order target must be that same party. A positive projection theorem and a negative mismatch regression were added. This does not add evidence sufficiency as a new statutory element: the existing distinction between the court's satisfaction and the separate evidence-audit record is preserved.

**Code commits:** `a31dcb71f39e5db921862fd12171e6868bb2e582` (model) and `b4590a82c2cf92b97e9b0baa6dbfea32345ee23d` (regressions). Source note: `source/section-15-1-discretionary-costs-party-identity-link.md`. Exact-head CI run [51422825116](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/51422825116) was queued at the time of this update; verification remains pending until completion. Section 15 and the Act remain incomplete.


### Section 13(1)(c) — defined court qualification — 23 December 2026

The alternative-service judicial assessment now also requires the decision-maker to satisfy the section 1 DVA court definition through `IsDvaCourt`, conditional on an alternative order being made. Positive, non-Magistrates' Court rejection and no-order boundary regressions passed exact-head CI [51422529786](https://github.com/zharia/legal-za-domestic-violence-act), code head `dc3b192a65081dfb1c0e34a2661c99535f5ec169`. This is a further bounded court-definition consumer link; the full Act remains incomplete.


## Section 14 representation — party and legal-representative identity (23 December 2026)

Refined the s 14 entitlement so an actual representation link identifies the party to the proceedings, the same party as the person represented, and the person acting as representative. The model requires the latter to satisfy an explicit legal-representative qualification predicate. Positive projection and negative regressions reject a substituted party and an unqualified representative. The qualification remains an input: the DVA does not supply a complete definition, and no wider external professional-regulation regime has been imported.

**Code commits:** `6bab9b4ae72dbbb623c0a74ae69505cad47ff578` (model) and `91bff88c3e3198e2277f63fc18793b12922ffac3` (regressions). Source note: `source/section-14-representation-identity-link.md`. Exact-head CI [51423202048](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/51423202048) was queued at the time of this entry. Section 14 and the whole Act remain incomplete.


## Exact continuation state and CI reconciliation — 23 December 2026

**Current code/main head:** `dc0172f7a271eb1d2675cc1d71d848a068ab6273`. **Exact-head full Lean CI:** [51424260633](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/51424260633), completed successfully against that exact SHA. This run includes the latest section 13(2) beneficiary-coverage proof correction and the section 14/15 code and regression increments.

This supersedes earlier entries above which describe the section 14 and section 15(1) CI status as queued/pending. The earlier runs failed while a section 13(2) proof was being repaired: the scheme's complainant/respondent coverage conjunction had to be eliminated by cases on the beneficiary constructor. The corrected proof now selects the matching conjunct, and the exact-head run passed. Do not carry forward the obsolete pending status.

A durable, detailed handoff has been created at [`docs/ACTIVE_EXECUTION_HANDOFF.md`](ACTIVE_EXECUTION_HANDOFF.md). It states the exact mission, constraints, verified code head, provision-by-provision recent state, CI history, open A1/A3/A5/B1/B2/B3–B10 gates, known source anomalies, whole-Act acceptance criteria and the immediate next actions. **The next session must read that handoff first, reconcile main, then continue substantive work.**

Passing CI verifies the current Lean build and configured checks; it does not mean the entire Act is formalised. A1, A3, A5, B1, B2 and remaining substantive model audits remain open. Whole-Act completion is not claimed.


## Section 11(1)(a) — support-person count boundary (23 December 2026)

A semantic audit found that the prior cap predicate admitted an attendee through the support-person route when the corresponding party's recorded support-person count was zero. The route identifies the attendee as one of the persons supporting that party; the count must therefore include at least that attendee. Section11SupportAttendancePermitted now requires a party-specific count of 1–3. The complainant and respondent counts remain independent; no combined cap is added. Existing positive three-person and negative four-person cases remain, and new zero-count rejection regressions were added for both parties.

**Code commits:** model `5419c887ecd99b206ea03ffc0544705b881b3b32`; regressions `b5be079c43eab634a6ae69329b71a12f6f6bb96a`. **Exact-head full Lean CI:** [51425699968](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/51425699968) — completed successfully against `b5be079c43eab634a6ae69329b71a12f6f6bb96a`, including pinned-toolchain build and executable model inventory. Source note: `source/section-11-support-person-count-boundary-2026-12-23.md`; B2 row AR-066 updated. This is a bounded correction, not closure of section 11, B8, or the Act.


## B1/B2 candidate source-unit ID join — 23 December 2026

Generated `source/b1-b2-candidate-source-unit-id-join-2026-12-23.md`. The 93 ActRule anchors now have explicit candidate joins to 458 distinct B1 source-unit IDs; all 93 AR entries have at least one candidate ID, and 19 IDs are shared across multiple AR entries. The generator expands the current statutory subsection/range anchors and attaches the B1 nested locator IDs. This closes the first explicit AR-to-source-ID navigation join, not B1 legal-unit validation or B2 semantic acceptance: IDs remain snapshot locators, the hierarchy and Gazette folio/effective interval still require validation, and no source unit is marked formally complete. Section 1 definition parents and unnumbered Preamble/Schedule units remain separate A5/B1 work. The B2 crosswalk section 4 now records the candidate join and its limits.


## Section 17 — B1 hierarchy, penalty-version regressions and s 17(3) anomaly (23 December 2026)

The bounded B1 source-unit validation covers 16 nested candidates from s 17(1) through s 17(4), including the nested penalty bands. Their hierarchy and controlling Gazette folios are recorded in `source/section-17-b1-hierarchy-validation-2026-12-23.md`; the B1 register status fields were updated accordingly. This does not close the remaining 573 labelled B1 candidates.

Historical note, superseded 24 December 2026: an earlier audit incorrectly asserted that s 17(3) cited s 5B(1)(a)–(d). A direct re-check of the official Act 14/2021 Gazette and the Department of Justice consolidation confirms that both cite s 5B(11)(a)–(d), matching the offence paragraphs. The previous statement and the resulting U-077 were repository source-note/model errors, not statutory discrepancies. See `source/section-17-s5b-cross-reference-verification-correction-2026-12-24.md`.

The s 17 offence/penalty model now has explicit source-versioned s 17(1)(d) routes (original affidavit-only; Act 14 affidavit-only; Act 15 declaration addition), first/repeat penalty bands keyed to offence date, and actor-specific s 17(3) penalty profiles. AR-075–081 were refreshed with the current Lean names. The section 17 B1 note, crosswalk and unresolved-issues register were updated; U-077 is now resolved as a source-note/model error.

**Verification:** section 17 offence/penalty code and regressions passed exact-head full CI [run 51446739659](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/51446739659), code head `f56089f29b80a037783ecbf1b11e9d60228224a0`. This includes the corrected componentwise penalty-match proofs, full Lean build and executable model inventory. Subsequent section 18 code work is a separate unverified increment; it does not invalidate the section 17 exact-head result.

**Limits:** AR-075–081 remain partial pending full element-by-element semantic audit, complete B1 source reconciliation, the corrected s 17(3) cross-reference model/CI and independent South African legal review. The s 7 incorporated breach and s 11 direction/publication event continuity interfaces remain bounded inputs rather than complete criminal-liability models. Whole-Act formalisation remains incomplete.



## Section 18(4) — same-member and same-failure referral/discipline link (23 December 2026)

A semantic audit found two gaps in the s 18(4) abstraction: the disciplinary trigger did not explicitly constrain the allegation to an Act obligation or national instruction, and the Secretariat referral/disciplinary outcome were not bound to the same member/failure record. `Section18SAPSNonComplianceFacts` now distinguishes actual failure from allegations of each statutory type; the discipline rule is triggered only by an alleged Act-obligation or national-instruction breach, without requiring prior proof of the allegation. `Section18SAPSFailureIdentityLink` ties referral and discipline to the same member and failure identities. Positive and mismatch regressions were added. Source note: `source/section-18-4-saps-failure-identity-link-2026-12-23.md`. Exact-head full CI passed [run 51447120248](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/51447120248) against code head `572dde8e10a2dd2791962c0dce7ddaf31d751269`, including the narrowed allegation trigger and identity-link regressions.


## Section 18(1) — DPP and designated senior-member identity continuity (23 December 2026)

A new `Section18AuthorisationIdentityLink` binds the prosecutor taking a protected refusal/withdrawal action to the actual authorising office. For the DPP route, prosecutor and authorising DPP identities must match. For the senior-member route, the prosecutor must be the same senior member designated in writing, and the designating DPP must be the same DPP whose authority is invoked. Positive regressions cover both routes; negative regressions reject a substituted senior member and a substituted DPP.

Source note: `source/section-18-1-authorisation-identity-link-2026-12-23.md`. Exact-head full CI passed [run 51447621686](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/51447621686) against code head `99d7dcaf90b3903a93f9582ad9e8a6613ae1b7ed`, including full Lean build and executable model inventory. The external NPA Act definition/appointment framework remains an explicit dependency boundary; this does not close all of s 18 or the whole Act.


## Section 18(2) — complete DPP consultation coverage (23 December 2026)

The former `directorsOfPublicProsecutionsConsulted` Boolean could be asserted without identifying the consulted Directors. The new `Section18DPPConsultationCoverage` records a source-backed required DPP identity set, the consulted identity set, and explicit evidence that the required set is complete. `Section18DPPConsultationCoverageComplete` requires a nonempty complete set and every required identity to be present in the consultation record. `Section18PolicyDirectiveCompleteConsultationLink` composes this with the already identity-linked Minister consultation. Positive complete-coverage, missing-DPP and incomplete-universe regressions were added. No DPP count or membership is invented; the officeholder set remains an external source-backed input.

Source note: `source/section-18-2-dpp-consultation-coverage-2026-12-23.md`. Exact-head full CI passed [run 51448206935](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/51448206935) against code head `0af33fa5fd243317a9c0ea7da7128e75e4150898`, including full Lean build and executable model inventory. AR-083 crosswalk updated. This closes only the DPP-coverage semantic gap in the s 18(2) model; the complete Act and independent legal review remain open.


## Section 18(3) — same-instruction, same-issuer and SAPS-member continuity (23 December 2026)

`Section18NationalInstructionIdentityLink` binds the National Commissioner identity to the issuer, the issued instruction to its Gazette publication, and (when applicable) the member-applied instruction to that same published instruction. It also binds the individual member to `SAPSMemberQualification` / `IsDvaSAPSMember`. Qualification is conditional on an instruction actually applying to the individual; the issuance/necessity/Gazette publication duty remains independently mandatory. Positive, wrong-instruction, wrong-issuer and unqualified-member regressions passed, as did the no-applicable-instruction boundary.

Source note: `source/section-18-3-national-instruction-identity-link-2026-12-23.md`. Exact-head full CI passed [run 51448795951](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/51448795951) against code head `419145be4233532564f57ada8ff14fe32dddeb9f`. The section 1 defined-term use inventory now records s 18(3) as an individual actor link; s 18B(2)(d)–(e) remains a class-level directive-content/audience dependency. Actual National Instruction 7/1999 and later revisions remain a separate open instrument workstream.


## Section 18B — joint departmental issuer identity and B1 source validation (23 December 2026)

The earlier s 18B model required five separate Director-General issuance flags and lifecycle evidence, but did not prove that each issuer was the qualified Director-General for the named department or that the five issuances formed one joint directive set. `Section18BDepartmentalIssuerRecord` and `Section18BJointIssuanceIdentityLink` now require the exact five statutory departments, matching issuance evidence, department-specific qualification, same qualified/issuing person identity and one shared joint directive-set identity. Positive and negative regressions cover full coverage, missing department, substituted issuer, unqualified Director-General and split directive set. The model does not assume a single combined Gazette notice.

Fourteen B1 units for s 18B(1)–(4) have been checked against Act 14/2021 s 24, GG 45824 printed pp. 58–60; the B1 register status fields have been updated. IDs remain snapshot locators. Source note: `source/section-18b-joint-issuer-identity-2026-12-23.md`. Exact-head full CI passed [run 51450095499](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/51450095499) against code head `59627cf699ee6885d967c214c744ab6b6c20dadf`. U-003 remains open: final directive texts, each DG's actual issuance, consultation evidence, Gazette publication, prior parliamentary submission and lifecycle history have not been established.


## Section 18B — integrated issuer, consultation, content and lifecycle semantics (24 December 2026)

The section 18B refinements are now integrated rather than being separately satisfiable fragments. \`Section18BFullDirectiveComplianceLink\` / \`Section18BFullDirectiveCompliant\` composes the five qualified same-identity departmental issuers, all seven Cabinet portfolios and three additional consultation offices, the same joint directive-set identity, the same lifecycle evidence, and the mandatory s 18B(2)(a)–(h) and s 18B(3) content.

Negative regressions reject a different consultation directive-set identity and missing disciplinary content. Additional mandatory-content tests reject omission of child services, adult services, peace-officer assistance to affected children, the complaints institution for SAPS members, minimum shelter conditions and the risk-assessment/further-services link. The existing issuer/consultation tests reject missing offices, substituted identities, unqualified issuers and split directive sets.

A semantic boundary correction removed duplicated aggregate consultation flags and post-issuance review from \`Section18BInstrumentLifecycleEstablished\`. The explicit identity-bearing consultation records carry the statutory consultation burden; \`laterAmendmentOrWithdrawalChecked\` is now separately represented by \`Section18BPostIssuanceAuditReviewed\` and is not a statutory validity condition. Regressions demonstrate this distinction.

Source note: \`source/section-18b-integrated-directive-compliance-2026-12-24.md\`. B1's 14 s 18B source units remain checked against Act 14/2021 s 24, GG 45824, pp. 58–60. Exact-head full CI passed [run 51465165670](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/51465165670) against code head \`ef7df248eb0f92a411348cf7ba2df06e96bb16f1\`.

U-003 remains open: actual final directives, appointments/issuances, consultation records, Gazette publication, prior parliamentary submission and subsequent amendment/withdrawal history are not established. This closes additional semantic gaps in AR-088, not the external-instrument gate or the whole Act.


## Section 19 — versioned regulation power, beneficiary scope and procedure (24 December 2026)

Section 19 is now distinguished across its original 1998 text and the substitution by Act 14/2021 s 25, effective 14 April 2023. The original scope is limited to prescribed forms, matters required to be prescribed and other matters the Minister of Justice deems necessary/expedient to achieve the Act's objects. The substituted scope additionally includes State financial assistance for complainants/respondents without means to pay an Act service fee and for witnesses attending Act proceedings, plus State-funded legal aid in appropriate cases after consultation with Legal Aid South Africa for complainants, respondents, persons with disabilities, older persons and children to assist with protection-order applications.

\`Section19FullRegulationCompliant\` links subject-matter scope and subsection (2) procedure to the same regulation date and Minister designation. The procedure models prior parliamentary submission before Gazette publication, Finance consultation where State expenditure may result, and the versioned office designation (Minister of Finance before substitution; Cabinet member responsible for finance after commencement). Regulation-created offences require express creation and contravention/non-compliance; the penalty model caps imprisonment at one year and retains fine-or-imprisonment wording without inventing a combined penalty.

Regressions cover the 13/14 April 2023 boundary, complainant/respondent/witness assistance, the absence of an invented witness means test, no-fee and means boundaries, all five legal-aid recipient classes, Legal Aid SA consultation, the protection-order-application purpose, Finance/Parliament procedure, same-regulation identity, express offence creation and the one-year ceiling.

Twelve s 19 statutory B1 units were checked against Act 116/1998, GG 19537 p. 20 and Act 14/2021 s 25, GG 45824 pp. 60–62. Source note: \`source/section-19-versioned-regulation-power-2026-12-24.md\`. Exact-head full CI passed [run 51466728868](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/51466728868) against code head \`aaeb3f1a700f7d5859b254e857ddbc79c8680e10\`.

AR-089 remains partial: the separate 2022/2025 delegated-instrument register and its complete source-version/legal-effect assessment remain open, as do full B1/B2 completion and independent legal review. The s 19 regulation-making power is not an assertion that every delegated regulation has been independently formalised.

## Regulation 7(1A) — integrated Form 6A application-to-service information flow (24 December 2026)

The prior model separately required a same-application Form 6A identity and prohibited Form 6A fields in a respondent-service bundle. This increment joins those facts into one `Regulation7Form6AInformationFlow`: the application, office-use record and respondent-service bundle share the same application identity; the office-use record is assigned to the office-use destination; the respondent bundle is assigned to the respondent-service destination and contains no Form 6A fields. The rule is applied prospectively from R.5966 publication on 7 March 2025.

Positive/negative regressions include a concrete valid flow, a substituted respondent-bundle application identity and a non-empty respondent-facing Form 6A bundle. This closes the typed model join between application and information bundles; it does not prove the production ICMS/service-bundle assembly path enforces the rule.

Source note: `source/regulation-7-form6a-integrated-information-flow-2026-12-24.md`; the R.3289 and Form 6A audit notes were updated. Exact-head full CI [51479331611](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/51479331611) passed against code head `03344c1420eef205dd5e69aebd0214f53758d00a`, including pinned Lean build, proof-hole scan and executable model inventory.

**Still open:** D4 required/optional and conditional field semantics; exact field-level source reconciliation; actual capture/storage/service integration; full delegated-instrument source/effect assessment; and independent legal review. R.5966 and AR-089 remain partial.
## DVA Schedule — CPA s 40(1)(q) person-and-act suspicion identity (24 December 2026)

The CPA s 40(1)(q) Schedule model now binds the peace officer's reasonable-suspicion assessment to the same suspected person and same alleged act classified as (i) domestic violence contemplated by DVA s 1 and (ii) an offence under any law. This closes the prior possibility of combining suspicion about one person/incident with a different person's/act's legal classification. The rule remains suspicion-based; no proof of actual commission is added.

Positive component projection and negative regressions reject a substituted suspected person and substituted suspected act, while retaining the existing wrong-actor, no-suspicion, non-DVA-act and non-offence boundaries. Source unit: `DVA:schedule:CPA:s40(1)(q):L2159`; source note: `source/schedule-cpa-s40-person-act-identity-link-2026-12-24.md`.

Exact-head full CI [51480026364](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/51480026364) passed against code head `f24dec479f1aeb55f15dcb156036f0a62090ea20`. Section 20/Schedule remains partial: the other four amendment units still require source-version and semantic gap review, and independent legal review remains outstanding.
## DVA Schedule — correction of FCA Schedule 2 item 7(e) (24 December 2026)

A source-context audit found that the former model incorrectly treated FCA Schedule 2 item 7(e) as a protection-order ground. The amended item is nested beneath item 7's “Any crime or offence—” chapeau and includes crimes/offences in terms of the DVA or PHA in the FCA Schedule 2 list for an unfitness enquiry under s 103(2). It is not the distinct final-protection-order ground in FCA s 102(1)(a).

The Lean model is corrected to `ScheduleFirearmsOffenceBasis`, `ScheduleFirearmsUnfitnessEnquiryFacts` and `ScheduleFirearmsUnfitnessEnquiryGround`. It requires a DVA/PHA crime or offence and binds the offence accused to the person subject to the enquiry. It does not require a protection order or import the express sentencing qualifier used in item 7(a)–(d), which item 7(e) does not repeat. Verification now rejects absence of an offence and a substituted accused identity.

Source note: `source/schedule-fca-item-7e-offence-class-correction-2026-12-24.md`; B1 Schedule source-unit and B2 AR-091 descriptions corrected. Exact-head full CI [51480728687](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/51480728687) passed against code head `8d4fdd5418868d7aec5fc2db9be571960d897dcc`.

The former order-based model is superseded. The Schedule remains partial pending complete source-version/effective-date and B1/B2 reconciliation across all five units, plus independent legal review.
## FCA Schedule 2 item 7(e) — s 103(2) conviction and exclusion gates (24 December 2026)

The corrected offence-class model now also represents the surrounding s 103(2)(a) gateway: there must be a conviction for the DVA/PHA crime or offence; the offence must not already be contemplated in s 103(1); and the convicted person must be the person subject to the enquiry. The s 103(1) overlap is an explicit input, not a claim to formalise the whole FCA. This avoids treating every DVA/PHA offence as automatically entering the s 103(2) enquiry route.

New positive and negative regressions cover conviction, the s 103(1) exclusion, and identity continuity. Exact-head full CI [51481440044](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/51481440044) passed against code head `3351c81af65c111e1545f89c9e79a61449f2678c`. Source note: `source/schedule-fca-item-7e-offence-class-correction-2026-12-24.md`.

AR-091 remains partial pending PHA s 1(2), PHA s 10(5)(a), Superior Courts Act s 47(1), remaining source-unit/effective-date review, and independent South African legal review.
## DVA Schedule — PHA s 1(2) same-person concurrent-remedy link (24 December 2026)

The PHA s 1(2) model now binds the person who may apply for harassment relief under the DVA to the same person applying under the PHA. This prevents another person's DVA eligibility from being used to support a different PHA applicant. The rule remains permissive: it neither compels nor deems an actual second application.

Positive projection and negative substituted-person regression added. Exact-head full CI [51482184601](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/51482184601) passed against code head `d37bf99c4039dd16233c339c1b8a297c71199bc6`. Source unit `DVA:schedule:PHA:s1(2):L2179`; source note `source/schedule-pha-s1-2-same-person-link-2026-12-24.md`.

AR-091 remains partial pending PHA s 10(5)(a), Superior Courts Act s 47(1), full source/effective-date disposition and independent South African legal review.

## Latest Schedule increment — Superior Courts Act s 47(1) role-specific subpoena consent (24 December 2026)

The DVA Schedule's SCA s 47(1) interface is now more precisely formalised. The summons/notice-of-motion exception for a DVA application is kept distinct from the civil-subpoena rule. The subpoena rule now requires the consent authority appropriate to the judge's capacity: head of that court for an ordinary judge, Chief Justice for a head of court, and President of the Supreme Court of Appeal for the Chief Justice. The DVA application exception does not waive subpoena consent. The predicate is named `ScheduleSuperiorCourtsActSection47Compliant` because it expresses compliance with this subsection's restrictions, not an independent grant of procedural authority.

Positive regressions cover all three role/authority combinations. Negative regressions reject a non-DVA summons/notice-of-motion process against a judge, an incorrect or absent subpoena consent authority, and a subpoena without consent even in a DVA application. Source unit: `DVA:schedule:SCA:s47(1):L2209`; Act 14/2021 s 27 and Schedule, GG 45824, printed folio 66; effective 14 April 2023 under Proclamation R.117/2023. Source note: `source/schedule-sca-s47-1-role-specific-consent-2026-12-24.md`.

Exact-head full CI [51553349213](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/51553349213) passed against semantic code head `0c23db3777bcb43a0ddbd16c33298b08109b7959`. The follow-on source-unit comment commit `c6e2179598811850f430d41b3c89aa9e0f048c7b` passed exact-head CI [51553602565](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/51553602565). PHA s 10(5)(a) is now substantively modelled; full Schedule source/version reconciliation remains open; full Schedule source/version reconciliation and independent legal review remain open.


## Latest verified Schedule increment — PHA s 10(5)(a) competence and complainant continuity (24 December 2026)

The PHA s 10(5)(a) interface now preserves the statute's distinct protected outcomes. Refusal to issue a protection order is protected without an additional competence qualifier; refusal to impose a condition or make another order is protected only where the court is competent to impose or make that relief under PHA s 10. The two gateway alternatives remain disjunctive: the complainant is not in possession of a DVA harassment protection order, or is not in the process of applying for one. The causal limit remains refusal merely because other legal remedies are available to the complainant.

The model binds the same complainant across DVA-order status, the other-remedy beneficiary and both PHA refusal outcomes. Positive and negative regressions cover both gateway alternatives, no-trigger/no-other-remedy boundaries, the competence qualifier and four substituted-person mismatches. Source unit `DVA:schedule:PHA:s10(5)(a):L2191`; source note `source/schedule-pha-s10-5a-competence-and-identity-2026-12-24.md`.

Exact-head full CI [51554013413](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/51554013413) passed against code head `4edf9bb1b87485235fa51356fdac7fa6b21e97c8`, including the executable model inventory. PHA s 10(5)(a) is now substantively modelled at the bounded DVA Schedule interface; Schedule-wide A1/B1/B2 source-version reconciliation and independent legal review remain open.


## Regulation 10 — safety-monitoring workflow, identity continuity and Form 11 (24 December 2026)

The source-to-model audit identified several material distinctions missing from the earlier typed workflow. Initial inability to serve the application or notice triggers a complainant whereabouts contact even if service later succeeds; a non-service return is required only if the respondent remains unserved despite that assistance. The model now separates these states and preserves the independent 24-hour service-attempt, 12-hour service/non-service return and 48-hour Form 11 filing periods.

The assigned member is identity-linked across the service attempt, contact on receipt, post-service/whereabouts contacts, applicable return and Form 11. The same complainant and safety-monitoring notice remain linked across the workflow. Form 11 now models contact-time/method reporting, injury/property/animal information, conditional information given where the complainant appeared hurt or threatened, one Form 11 for every complainant contact and the monitoring outcome, the 48-hour deadline after expiry of the notice period, and clerk capture on ICMS. Medical/shelter/criminal-complaint information is recorded when actually given; the model does not invent a universal referral duty.

Source note: `source/regulation-10-safety-monitoring-identity-and-report-2026-12-24.md`. Exact-head full CI [51557013821](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/51557013821) passed against code head `a160c851ef381561e1a3b26c0e5e91b97da440fa`, including the Lean build and executable model inventory. The Reg 9–10 repository case-reference join and the full Regulations 1–37 source-to-predicate audit remain open.


## Regulation 10 related-person reporting addendum — 24 December 2026

The model now explicitly records whether a related person appeared hurt or threatened under regulation 10(7)(b)(ii)(aa). This is distinguished from regulation 10(7)(b)(iii), whose conditional information/referral record is triggered by the complainant's condition. The boundary regression passes exact-head full CI [51558006071](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/51558006071), code head `bc426b8c000bcf404526401191bb7e6412fdf453`.


## Regulation 10 Form 10 court-order addendum — 24 December 2026

The prescribed Form 10 court-order terms under regulation 10(2) are now modelled and included in `Regulation10Compliant`. The model includes the court's preconditions, immediate post-receipt complainant contact using an Annexure means, shared-residence hand-service attempt, private communication and wellbeing ascertainment, conditional entry/force threshold, unserved-notice contact with complainant or representative, and six-hour return by hand/electronically.

The six-hour Form 10 return and the regulation 10(5)(b)(iv)–(v) 12-hour post-service/post-inability return periods are represented separately. Their legal relationship remains unresolved and must be reviewed independently. The Form 9–10 join already links application and notice captures to the same workflow case reference; respondent and station-commander returns and Form 11/ICMS capture remain to be joined. Exact-head CI [51560401298](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/51560401298) passed.


## Form 10 validity and expiry-report addendum — 24 December 2026

The Form 10 model now includes service/expiry dates, the condition that expiry not precede service, the station-commander/delegate expiry-report actor category, and the requirement to report to court within 48 hours after expiry. This is distinct from Form 11's member-to-clerk report within 48 hours after expiry of the notice period. Case-specific identity linkage for the expiry-report actor remains outstanding. Verified by exact-head CI [51562142803](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/51562142803).


## Regulation 9–10 return-record integration — 24 December 2026

The repository join now covers four distinct Regulation 9 records: the safety-monitoring application, issued notice, respondent service/non-service return and station-commander service return. All four must carry the same non-empty case/unique reference and the same safety-monitoring notice identity as the Regulation 10 workflow. A service outcome must pair with a service return; a persistent inability-to-serve outcome must pair with a non-service return. Exact-head full CI [51563386198](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/51563386198) passed against `7620ca804fa5246aa9c776ea24a84f70838cd9a9`, including executable model inventory.

The next integration item is to join Form 11 and the clerk's ICMS capture to the same case and notice identity. The Regulations 1–37 paragraph-level source-to-predicate audit and Regulations 11–31 to Regulation 32 service/return integration remain open.


## Form 11 / ICMS case and notice identity integration — 24 December 2026

The `Regulation10Form11RepositoryCapture` model now binds Form 11's case/unique reference, notice identity, complainant identity and reporting-member identity to the Regulation 10 workflow. It also represents Form 11 correspondence, the 48-hour filing requirement, one Form 11 for every complainant contact, recording the monitoring outcome and clerk capture on ICMS. The extended Reg 9–10 repository join requires this capture to use the same case/notice identities as the application, notice and both service-return records.

Positive service and non-service joins now include Form 11 capture. Negative regressions reject a substituted Form 11 case reference, substituted notice identity and missing ICMS capture. Exact-head full CI [51564262344](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/51564262344) passed against `df7b8c2d1a1aeb11132e5fd0dad391f9e3373c52`, including executable model inventory. This remains a model-level linkage, not proof of deployed ICMS enforcement.

Next: integrate Regulations 11–31 with Regulation 32 service authority, service returns and electronic-proof semantics, beginning with Regulation 11 interim-order service.


## Regulation 11–32 interim-order service integration — 24 December 2026

Regulation 11 is now joined to the shared Regulation 32 service framework. The model combines the Form 12 interim-order service, Reg 32 service authority, return, electronic proof, non-service/alternative-service and amended-document predicates. It enforces agreement between Reg 11 and Reg 32 service modes; binds the intended respondent across the interim order, application, supporting affidavit and return; and binds those records to one service-event identity. The actual recipient may differ only where the return records that the person served was not the intended recipient, with the Reg 32 relationship-recording condition retained.

Positive in-person and electronic service joins and negative respondent-identity, mode-mismatch and actual-recipient regressions pass exact-head full CI [51565390070](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/51565390070) against `742dd553ff488190c1295684b52b372bf7dbff90`, including executable model inventory.

This is one provision-level integration only. Regulations 12–31 still need their service, actor, recipient, deadline and return semantics joined to Regulation 32; the full Regulations 1–37 source-to-predicate audit remains open.


## Regulation 12–13 / Regulation 32 integration — 24 December 2026

Regulation 12 now models the Form 13 show-cause notice, specified return date, certified application/supporting-affidavit copies and respondent service under Regulation 32. Its three complainant notifications are conditional on no interim protection order being issued. The joined model binds case reference, respondent identity, complainant identity, hearing/return date and service-event identity. Regulation 13 is separately modelled as service on the complainant of the certified interim-order copy and original warrant, bound to one case, order, recipient, return and service event.

Both joins consume Regulation 32 service authority, return, electronic-proof, non-service/alternative-service and amended-document predicates. Positive in-person and electronic service cases and negative identity/date/mode cases are covered. The Reg 13 hand-service actor interpretation and original-warrant/electronic-original interaction are expressly left for independent legal review.

Source note: `source/regulation-12-13-regulation-32-service-join-2026-12-24.md`; source-unit ledger: `source/r3289-subregulation-unit-ledger-2026-12-24.md`. Exact-head full CI [51574376115](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/51574376115) passed against `75de44263ed939f1d359ef82ca79a7a6a8a0530b`, including executable model inventory.

The Act remains incomplete. Regulations 14–31, full Regulations 1–37 source reconciliation, Act-level B1/B2/A1/A3/A5 closure and independent legal review remain outstanding.


## Regulation 14 subpoena service integration — 24 December 2026

The Regulation 14 model now joins the Form 14/Form 15 subpoena workflow to Regulation 32. It binds the subpoena, duplicate return and ICMS/repository capture to one case/subpoena identity and the affected person to the return. It preserves the clerk as service actor, the original-subpoena-plus-copy hand-service rule, electronic delivery proof, Regulation 32's 24-hour return deadline and Regulation 14's separate ten-day hearing interval. The existing production, objection and audio-visual branches remain operative within the joined predicate.

Positive hand/electronic witness subpoena joins, a production/objection/audio-visual case and negative recipient/actor/capture regressions pass exact-head full CI [51575534104](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/51575534104) against `32266c356de896f2c197ac67a8e86bfa8c1fdba5`.

Source note: `source/regulation-14-regulation-32-subpoena-service-join-2026-12-24.md`. Next: Regulations 15–22 ECSP workflows, then 23–31. Whole-Act completion remains open.


## Regulations 15–17 ECSP workflows — 24 December 2026

Regulation 15 now separates Form 16 direction service on the ECSP from Form 17 tariff-order service on the person liable to pay, joining each to Regulation 32 and binding recipient, case, document, return and event identities. The direction and return are also bound to the ICMS capture. Regulations 16 and 17 now have typed filing joins for Form 18 and Form 19, respectively, binding the direction, provider, case, affidavit/application, ICMS capture and court submission. Filing channels are limited to hand/electronic, as specified in those provisions; the portal route is not imported without authority.

Positive hand/electronic service, distinct tariff liable-person, Form 18, Form 19 extension/cancellation and negative identity regressions pass exact-head full CI [51576652986](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/51576652986) against `5128ae5ff085f6664908faa8e1ea3a1750c38660`.

Source note: `source/regulations-15-17-ecsp-procedure-2026-12-24.md`. Exact Form 18/Form 19 field-level source reconciliation remains open. Next: Regulations 18–20.


## Regulations 18–19 — ECSP additional evidence and outcome — 24 December 2026

Regulation 18 now models the Form 20 request's confidentiality, underlying application/direction/provider/court contact, requested evidence, specified Form 21 deadline, court-identified clerk/service address, service, and ICMS/repository capture. The Form 20 request is joined to the underlying Form 19 application by case reference, application identity, direction identity, provider identity and extension/cancellation relief. Form 21 must be confidential, identify the same application/direction/clerk/provider deponent, answer the requested evidence, be sworn/affirmed and be submitted by the Form 20 deadline. Request identity is continuous across service, return, capture and affidavit.

Regulation 19 Form 22 is joined to the underlying Form 19 application by case, application, direction, provider and relief identities. It requires exactly one successful/unsuccessful outcome selection and reasons where unsuccessful. The court-identified clerk is bound to the service actor; the outcome and return are captured on ICMS and in the integrated electronic repository. Both service paths consume Regulation 32 authority, return and electronic-proof semantics.

Regression coverage includes substituted Form 20 request identity, inconsistent Form 20 relief, substituted Form 22 provider, unreasoned unsuccessful outcome and in-person/electronic service. Exact-head full CI [51580676451](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/51580676451) passed against `b51ef47d2969a9a583e34c8e1327515e562eaba9`.

Source note: `source/regulations-18-19-ecsp-evidence-outcome-2026-12-24.md`. The complete Regulations 1–37 source-to-model audit and whole-Act formalisation remain open.


## Regulation 20 — removal, provider challenge and additional evidence — 24 December 2026

Regulation 20 now has explicit joins for the Form 23 removal order, Form 24 provider challenge, Form 25 additional-evidence request/Form 26 affidavit, and Form 27 variation/set-aside order. Form 23 service is electronic by the court-identified clerk and has a numeric one-hour maximum; Form 24 is a hand/electronic filing with a numeric fourteen-day maximum. Form 25 and Form 27 service consume Regulation 32 authority, return and electronic-proof predicates. Form 26 is bound to the same Form 25 request, provider, challenge, case and deadline. Form 27 is conditional on a provider challenge and court-determined good cause.

The model preserves Form 24 filing as a filing with the clerk rather than misclassifying it as third-party service. Form 25/26 confidentiality is not assumed: those forms are not labelled confidential in the Annexure, unlike Forms 20/21.

Exact-head full CI [51583375303](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/51583375303) passed against `87f192e323b83a4e1454a6058c0d998ea5967c27`. Source note: `source/regulation-20-removal-challenge-evidence-2026-12-24.md`. Whole-Act formalisation remains incomplete.


## Regulations 21–22 — ECSP list governance and State refund (24 December 2026)

Regulation 21's provider-change notice and list-distribution rules are now joined to the Act-level s 5B(8) provider-list predicate. The joined compliance requires the list compilation/maintenance and all required particulars (provider name and physical/postal addresses, email, telephone/facsimile, responsible persons), change notification without undue delay, and availability to all courts without undue delay. The identity model links the same provider and changed particulars to the written notice; the same list/version and amendments to the internal website and Justice DG delivery; and the correct recipient at each stage. It preserves distinct Communications DG and Justice DG identities rather than equating the two offices.

Regulation 22's Form 28 join now models the prior State payment order and actual payment, matter/provider/payment identity continuity, amount, and each form choice: complainant, person acting on behalf of complainant, respondent, or no refund to State. It requires the refund amount to correspond to State-paid costs and the recipient to match the selected matter participant. Tests cover four positive outcomes and negative amount, recipient, unpaid-cost and prior-order mismatch cases.

Source note: `source/regulations-21-22-ecsp-list-refund-2026-12-24.md`; source-unit ledger updated. Exact-head full CI [51584964736](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/51584964736) passed against `7af61400a28f643aec2d0caf3d41c69557229291`, including build, proof-hole checks and executable model inventory. The earlier intermediate run [51584588186](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/51584588186) failed on a nonexistent test helper identifier; corrected before the successful run.

**Next:** Regulation 23 Form 29/Form 30 final-order route and Regulation 32 respondent/complainant service joins, then Regulations 24–31. Whole-Act completion remains open.


## Regulation 23 — final-order form selection and Regulation 32 service (24 December 2026)

The Form 29/Form 30 route is now mutually exclusive: Form 29 applies to the ordinary interim-order route; Form 30 applies where no interim order was issued or where the order is under CPA s 60(12). The CPA route requires the protection-order clerk to deal with the criminal-court order as if issued under the DVA and the criminal-court clerk to submit the criminal proceedings record to the protection-order clerk.

The respondent's original final order and the complainant's certified copy plus original warrant are separate hand-service events. The joins consume Regulation 32 actor/return/deadline and proof conditions and link case, order, intended recipient, service event and return identities. The respondent actor route depends on whether the respondent was present at court; the complainant bundle is served by the clerk. Negative regressions reject substituted identities, wrong forms and invalid actors.

The original-order/certified-copy wording tension between Reg 23(3)(a) and Reg 32(2)(a)(i) remains explicit; the model does not silently rewrite either provision. The respondent join preserves the express original-order requirement; the complainant join preserves the certified-copy-plus-original-warrant requirement.

Source note: `source/regulation-23-final-order-reg32-service-join-2026-12-24.md`; source-unit ledger updated. Exact-head full CI [51587755270](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/51587755270) passed against `8a79f70154c47bb820dfa40a96b587d7f9feb1c7`. The successful-service path is verified; non-service/alternative-service integration for Regulation 23 remains open.


## Regulation 23 — non-service and alternative service (24 December 2026)

The respondent's unsuccessful-service route is now joined to Regulation 32: Form 40-compliant non-service return; immediate clerk notification to the person requiring service; Form 41 alternative-service request; positive likelihood assessment attributed to the service requester; and Form 42 court authorisation. The model links the final order, case, intended respondent, service requester, request and authorisation identities. Regressions reject a substituted Form 41 identity, substituted requester and missing Form 42 correspondence. This models authorisation, not successful execution of the alternative method.

Exact-head full CI [51588656367](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/51588656367) passed against `37861e4b724ae1d77779ad60ce152a335510b9ee`. The complainant-specific alternative-service scenario remains to be expanded.


## Regulation 24 — conditional Form 31/Form 32 and service integration (24 December 2026)

The model now makes Form 31 conditional on extension/discharge and Form 32 conditional on extension; it does not require forms or service when neither event occurs. Separate complainant/respondent service joins consume Regulation 32 clerk authority, return and proof requirements and bind case/order/form/party/service identities. The alternative-service route joins Form 40/41 capture, clerk notification, requester-attributed likelihood and Form 42 authorisation, with the intended party and service requester linked to the Form 41 record.

The Reg 24(5) wording that Forms 40/41 are captured after service is preserved separately; the model does not resolve its chronology against the inability-to-serve trigger in subreg (4).

Source note: `source/regulation-24-forms31-32-party-service-2026-12-24.md`. Exact-head full CI [51589815063](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/51589815063) passed against `fe953532e72f334aadc8212a2ce9800223d5db40`. Next: Regulation 25 Form 33 warrant and same-day ICMS/repository/police-station transmission.


## Regulation 25 — Form 33 warrant and same-day police delivery (24 December 2026)

Regulation 25 now models court authorisation/issue, Form 33 correspondence, same-day ICMS capture, repository upload/capture and police-station submission. It distinguishes the certified warrant copy from the protection-order copy and applies the Regulation 32(2)(b)(ii) certification condition to hand delivery only. The warrant/order/case, complainant's chosen station and actual destination are identity-linked; issue/capture/upload/submission dates must match.

Source note: `source/regulation-25-form33-warrant-issue-police-delivery-2026-12-24.md`. Exact-head full CI [51590502291](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/51590502291) passed against `acee62273c4b68c252a0ca6baa6f663d9826240c`. Next: Regulation 26 further-warrant workflow.


## Regulation 26 — Form 34 and second/further warrant (24 December 2026)

Regulation 26 now requires Form 34, the complainant-protection ground, an affidavit statement of the existing-warrant disposition (executed-and-cancelled, lost or destroyed), affidavit submission to the clerk and court authorisation/issue of the further warrant. The clerk's same-day repository capture, relevant-information capture, certified warrant copy plus protection-order copy to the complainant's chosen station, and electronic complainant notice are linked by case/warrant/order/station/party identity and issue-day equality. Regulation 25's ICMS requirement is not imported.

Source note: `source/regulation-26-form34-further-warrant-2026-12-24.md`. Exact-head full CI [51591491206](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/51591491206) passed against `650082af71a2b1f9e6d4b85f8323517e7f056e02`. Next: Regulation 27 cost order and service integration.


## Regulation 28 — Form 36 written notice (24 December 2026)

The Regulation 28 Lean model has been expanded to represent Form 36's operative particulars, the clerk's ICMS capture, separate SAPS docket/prosecutor and protection-order-clerk transmissions, the offence for failure to appear or remain, conviction and sentencing boundary, and the discretionary warrant gateway from the duplicate notice. The warrant branch is no longer encoded as a mandatory consequence of court satisfaction. Identity joins bind case, respondent, police member, hearing and notice across all records.

Source note: `source/regulation-28-form36-written-notice-2026-12-24.md`. Exact-head CI [51602597808](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/51602597808) was queued when recorded; verification is pending.


### Regulation 28 verification closure — 24 December 2026

The Regulation 28 increment is now verified at code head `035f053b4a4848fa124a8dec9a9eb982fd176dec`. Exact-head full CI [51603643867](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/51603643867) passed: pinned Lean build, proof-hole scan and executable model inventory. The earlier failing runs [51602597808](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/51602597808) and [51603285514](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/51603285514) exposed concrete proof/test defects; they were corrected and retained in the audit trail.


## Regulation 29 — Form 37 final-order notifications (24 December 2026)

Regulation 29 is verified at code head `b4a0d2a5a6dd9372f36282ea8f5e0268f6f67d51`. Exact-head full CI [51605267944](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/51605267944) passed: pinned Lean build, proof-hole scan and executable model inventory. The model includes Form 37 content, the four respondent-area bases, both recipients, the 24-hour limit, Regulation 32 service returns, post-service ICMS capture and identity joins.

The first implementation attempt exposed a forward-reference error because the Reg29 model consumed Reg32 definitions before their declaration. It was relocated after Reg32; the failed run [51604410476](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/51604410476) and successful repair are recorded in the source note and handoff.


## A1 / U-053 official-source refresh — 24 December 2026

The live `main` preflight identified `2bb2110b1196f501b464c1bb284bad0258cafc26` as the code head before this documentation increment. Its exact-head Lean workflow [51609802029](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/51609802029) completed successfully. The latest verified code increment remains Regulation 29; Regulations 30–31 already have preliminary structures and basic examples, but are downstream C/D work and are not the next controlling task while A1 remains open.

The earliest incomplete checklist gate remains A1. The bounded official-copy/corrigendum check for Act 14 of 2021 s 2 was repeated against the Justice and OCJ Gazette-hosted copies and the South African Government Act entry/index. No separate official correction notice surfaced. The official Gazette continues to support the working text's retention of “stalking” within harassment, “education psychological services”, singular “electronic communication”, “irrespective of whether”, and “a directive”. The working statutory transcription and relevant Lean anchors were checked and remain aligned.

Source records updated: `source/act14-section-1-official-copy-corrigendum-check.md`, `source/section-1-statutory-text-collation.md`, `docs/UNRESOLVED_ISSUES.md`, `docs/OUTSTANDING_WORK_CHECKLIST.md` and `README.md`.

**Disposition:** this closes only the 24 December bounded official-source recheck. U-053 remains open for formal Department/Government Printer clarification or a later promulgated correction. A1 remains open; A3's s 6A commencement evidence, B1/B2 paragraph-level disposition, the rest of the operative Act semantics and independent South African legal review remain outstanding. No Lean code changed. The documentation commit's CI must be checked against its exact resulting head; the prior code-head run is not CI for this documentation commit.


## Supplementary delegated-instrument increment — Regulations 30–34 (24 December 2026)

The exact-head code increment `5bbda98a6ccbf8960b637ba1062cea9940415a05` passed full CI [51610978458](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/51610978458). Regulation 30 Form 38 and Regulation 31 Form 39 now link the same case, application, parties, applicant, existing order and requested relief. Regulation 33 distinguishes the appeal/review register from ICMS and repository capture. Regulation 34 preserves discretion in State payment of service costs and models the one-or-both-party means test and witness-assistance reference.

Source note: `source/regulations-30-34-variation-appeal-assistance-2026-12-24.md`. This is supplementary C/D progress only. **A1 remains the earliest incomplete gate and the controlling execution priority.** The whole Act and the complete delegated-instrument source-unit audit remain open.


## A3 section 6A evidence-gate hardening — 24 December 2026

The commencement evidence model was tightened after review showed that the previous evidence-derived status function accepted any populated `Option` constructor, including records with empty locators. `Section6AProclamationEvidenceComplete` now checks that all five required locator fields are non-empty; `section6AStatusFromEvidence` remains awaiting proclamation for incomplete records. Two negative regressions cover missing Gazette-source and missing express commencement-date values.

The first implementation used a proposition-valued conditional and failed CI because Lean could not synthesize the required `Decidable` instance. This was corrected by expressing the completeness check as an executable `Bool`. The corrected code is at `391c4d6d41c29cefb9303907f70847e32415ecf2`, with regressions at `d45ee8c9cdec3df29d12172feedfa75e7468136c`. Corrected exact-head workflow [51611943866](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/51611943866) had passed the Lean build; model-inventory execution was still in progress when recorded. No whole-Act or A1 closure is claimed.


## Section 6A commencement evidence hardening — exact-head verification (24 December 2026)

The evidence-derived s 6A commencement model now requires all five proclamation locator fields to be non-empty before returning `commenced`. Negative regressions reject a record missing the official Gazette source and a record missing the express s 6A commencement date. The completeness predicate is executable Boolean logic; it does not authenticate the document or validate date semantics.

The implementation was corrected through two CI-discovered defects: an initial proposition-valued conditional lacked a decidability instance, and the subsequent Verification.lean pass retained one call to the removed permissive theorem. Both were repaired. Exact-head full CI [51612370815](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/51612370815), run 4856, passed whitespace, proof-hole scan, Lake resolution, full Lean build and executable model inventory for head `d28c6f7bb874b1aacbf69b9c8ad2feb2d0d9e65e`.

Source note: `source/section-6a-proclamation-evidence-completeness-formalisation-2026-12-24.md`. A3 model-hardening increment is verified; A1 remains the earliest incomplete controlling gate and the Act is not fully formalised.


## A1 — U-053 operative-text disposition (24 December 2026)

The signed Act 14/2021 Gazette retains “stalking” within harassment para (a)(i), while deleting the standalone definition and separate domestic-violence list item. The DOJ consolidated omission remains a tracked secondary-publication variance. The existing Lean mechanism and regressions already implement the Gazette wording; no code change was needed. U-053 is closed for controlling-text selection. Source note: `source/u-053-stalking-harassment-disposition-2026-12-24.md`.

A1 remains the earliest incomplete gate because B1 nested source-unit reconciliation and independent legal review remain open. The separate A3 section 6A evidence-gate hardening is verified at exact head `d28c6f7bb874b1aacbf69b9c8ad2feb2d0d9e65e`, CI [51612370815](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/51612370815).


## 24 December 2026 — A1/B1 section 10 source hierarchy reconciliation

**Scope:** A1 source-to-unit reconciliation; DVA s 10; Act 14/2021 s 16; GG 45824 printed p. 52; original Act 116/1998, GG 19537 printed p. 16.

**Work completed:**
- Created `source/b1-primary-source-reconciliation-section-10-2026-12-24.md`.
- Reconciled the eight labelled B1 units into the correct hierarchy: s 10(1)(a)–(b), s 10(2)(a)–(c), and retained s 10(3).
- Recorded the partial-substitution boundary and 14 April 2023 effective date; did not treat s 10(3) as replaced.
- Updated all eight source-unit rows plus the component-heading row in `source/b1-source-unit-locator-ledger-2026-12-23.md`, including existing Lean correspondence.
- Updated the 35-component A1 crosswalk and the controlling checklist.

**Existing model pointers:** `Section10ApplicationFacts`, `Section10OppositionFacts`, `Section10VersionedOppositionFacts`, `Section10VersionedMeritsFacts`, `Section10ApplicationMeritsLink`, and `Section10OutcomeNoticeRecipientLink` in `DomesticViolence/ProceedingsAndCosts.lean`.

**Verification:** documentation/source-only increment; no Lean declarations or proofs changed. The latest preceding exact-head Lean acceptance remains [run 51622924166](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/51622924166) for code head `5eeb7e09bf4fb0f87362da65d3505ebe55ee89ec`. A CI run for the resulting documentation head is to be checked separately; no new Lean acceptance is claimed.

**Residual boundary:** B2 AR-062–065 remain partial; A1 remains open; independent South African legal review remains outstanding. This tranche does not close s 10 or the Act. The next B1 source tranche is section 11, while downstream semantic work remains subject to the controlling A1 gate.


## 24 December 2026 — A5 court definition consumer: section 5(1)–(2)

**Scope:** DVA s 1(1) “court”; ss 5(1)–(2); Act 14/2021 ss 2 and 9, GG 45824, printed pp. 6 and 28–30; effective 14 April 2023 under Proclamation R.117/2023.

**Work completed:** Added `Section5CourtDefinitionLink` and linked consideration/interim-order predicates in `DomesticViolence/InterimOrders.lean`; required identity continuity between the court receiving the application, the decision-maker and its qualification record; required `IsDvaCourt`; preserved the existing s 5(2) three-findings threshold without adding notice or jurisdiction requirements; and added positive/negative regressions for a qualified court, non-Magistrates’ Court, identity mismatch, non-district court and failure of the Magistrates’ Courts Act qualification. Added source note `source/section-1-court-definition-section-5-interim-process-link-2026-12-24.md` and updated the defined-term inventory, coverage matrix, ontology, traceability, checklist, README and active handoff.

**Verification:** exact-head full CI [51627021422](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/51627021422) passed for regression head `bc3cbda855fb0093bfdab45e143591522e8b6705`, including whitespace validation, proof-hole scan, Lake resolution, full Lean build and executable model inventory. Model commit: `20d5567cf5c19c6fda1a85639905e406af125844`.

**Residual boundary:** A5 remains partial. Other judicial consumers, A1/A2 source dependencies, A3 s 6A commencement evidence and independent South African legal review remain open. This increment does not close s 5 or s 5A.


## 24 December 2026 — A5 court definition consumer: section 5A(1)–(2)(b)

**Scope:** DVA s 1(1) “court”; s 5A(1) subpoena power and s 5A(2)(b) warning-to-remain route, read with s 5A(3). Act 14/2021 s 10, GG 45824 printed p. 32; effective 14 April 2023 under Proclamation R.117/2023. Existing Gazette page-image collation: `source/section-5a-5c-gazette-page-image-collation.md`.

**Work completed:** Added `Section5ACourtDefinitionLink` / `Section5ACourtDefinitionLinked` in `DomesticViolence/InterimOrders.lean`. The same court must conduct the proceedings, exercise the s 5A power and satisfy the current s 1 court qualification. Connected the existing subpoena gateway without changing its prescribed-manner, material-evidence or essentiality conditions. Added a distinct typed s 5A(2)(b) warning route requiring attendance at DVA proceedings, no prior subpoena as a witness, and a warning by the qualified court. Added positive and negative regressions and explicit no-subpoena/no-warning boundaries. Updated the source note, definition-use inventory, coverage matrix, traceability, checklist, README, ontology, decisions, unresolved-issues register and active handoff.

**Code commits:** model `e5dc2ea1f26855e460b36e03c5910bc9d3b58bd1`; regressions `344e1fbb98b1b86b5fc2a26c9a7895ccfd5d92d2`. The initial regression head `344e1fbb98b1b86b5fc2a26c9a7895ccfd5d92d2` passed the Lean build but failed the executable inventory because the no-subpoena boundary proof did not eliminate `False`; this was corrected in `e3f1ace8af2771ed7b84a333619a9c8746f3ab25`. Exact-head full CI [51628222792](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/51628222792) passed for corrected regression head `e3f1ace8af2771ed7b84a333619a9c8746f3ab25`, including whitespace validation, proof-hole scan, Lake resolution, full Lean build and executable model inventory. The model-only exact-head run [51627801153](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/51627801153) passed before the regression additions.

**Residual boundary:** the s 5A(3) offence model still uses a proposition-valued warning input; linking a specific warning event and person identity to the offence record remains open. The model does not authenticate a real-world court or determine evidential essentiality. Six identified court-consumer tranches are now linked (ss 4, 5, 5A, 11, 12 and 13); other judicial uses remain open. A5 remains partial; A1/A2, A3 s 6A and independent legal review remain open.


## 24 December 2026 — A1/B1 section 11 source-unit hierarchy reconciliation

**Scope:** A1 source authority / B1 nested source-unit hierarchy; DVA s 11; original Act 116/1998, GG 19537, printed p. 16; Act 14/2021 s 17, GG 45824, printed p. 52; Proclamation R.117/2023, GG 48419.

**Work completed:**
- Reconciled the original s 11(1) and substituted s 11(2) version boundary: Act 14/2021 s 17 changes subsection (2) only; s 11(1) remains original text from the principal Act's commencement.
- Validated the hierarchy for the s 11(1) attendance rule, eight nested attendee classes, the separate sibling non-derogation clause and the s 11(2)(a)/(b) publication provisions.
- Identified and added the unnumbered interests-of-justice exclusion proviso attached to s 11(1)(a) as its own B1 source-unit ledger row. It had been omitted by the label-only extraction, despite being operative text.
- Classified the s 11(2)(a) identity-publication prohibition separately from the s 11(2)(b) discretionary information-publication direction and its bona fide law-report proviso.
- Recorded existing Lean anchors as candidate consumers only; no model or proof was changed.

**Source record:** `source/b1-primary-source-reconciliation-section-11-2026-12-24.md`. The B1 locator ledger, A1 current-component crosswalk, candidate-ID join and A1 master ledger now point to this reconciliation.

**Residual boundary:** B2 AR-066–067 remain partial. The attendance model still needs semantic assessment of the unnumbered exclusion proviso and actor/fact attribution; the source note does not assert B2 closure. A1 global source-currency/discrepancy work and independent South African legal review remain open. No Lean CI was run because no Lean code changed.

**Next source task:** reconcile the next unvalidated B1 source-unit hierarchy against its existing exact collation and version record, beginning with s 12. Do not reopen s 11 semantic implementation until the A1/B1 source gate has been completed.


## 24 December 2026 — A1/B1 section 12 source-unit hierarchy reconciliation

**Scope:** A1 source authority / B1 nested source-unit hierarchy; DVA s 12; original Act 116/1998, GG 19537, printed p. 16; Act 14/2021 s 18, GG 45824, printed p. 54; Proclamation R.117/2023, GG 48419.

**Work completed:**
- Reconciled the s 12(1)–(2) substitution boundary and retained s 12(3).
- Confirmed the hierarchy of s 12(1)'s three alternative territorial connections: complainant connections, respondent connections and cause-of-action location.
- Identified the unnumbered concluding phrase at current-text line 1814 as the operative jurisdictional consequence, not a fourth territorial connection, and added it as a distinct B1 ledger row.
- Distinguished s 12(2)'s no-specific-minimum-period rule (applying to (1)(a) and (b), with a versioned original/substituted scope) from the cause-of-action alternative and s 12(3)'s nationwide enforceability.
- Recorded existing Lean anchors as candidate consumers only; no model or proof was changed.

**Source record:** `source/b1-primary-source-reconciliation-section-12-2026-12-24.md`. The B1 locator ledger, A1 current-component crosswalk, candidate-ID join, A1 master ledger and controlling checklist now point to this reconciliation.

**Residual boundary:** B2 AR-068 remains partial; A1 global source-currency/discrepancy work and independent South African legal review remain open. No Lean CI was run because no Lean code changed.

**Next source task:** reconcile the next unvalidated B1 source-unit hierarchy against its existing exact collation and version record, beginning with s 13. Do not begin s 13 Lean changes as part of this source-only tranche.


## 24 December 2026 — A1/B1 section 13 source-unit hierarchy reconciliation

**Scope:** A1 source authority / B1 nested source-unit hierarchy; DVA s 13; original Act 116/1998, GG 19537, printed p. 18; Act 14/2021 s 19, GG 45824, printed p. 54; Proclamation R.117/2023.

**Work completed:**
- Reconciled the whole-subsection replacement boundary: Act 14/2021 s 19 substitutes s 13(1) only; s 13(2) is retained.
- Validated the parent/child hierarchy for ordinary immediate service under s 13(1)(a), shared-residence personal service under (b)(i)–(ii), and the conditional court-authorised alternative under (c).
- Preserved the difference between the deleted general “or as the court may direct” service alternative and the retained, conditional paragraph (c) power.
- Classified s 13(2) separately as a mandatory duty on the regulations to provide State financial assistance for service fees for complainants and respondents without means, not as an individual payment order.
- Recorded existing Lean declarations as candidate consumers only; no model or proof was changed.

**Source record:** `source/b1-primary-source-reconciliation-section-13-2026-12-24.md`. The B1 locator ledger, A1 current-component crosswalk, candidate-ID join, A1 master ledger and controlling checklist now point to this reconciliation.

**Residual boundary:** B2 AR-069–070 remain partial; A1 global source-currency/discrepancy work and independent South African legal review remain open. No Lean CI was run because no Lean code changed.

**Next source task:** reconcile the next unvalidated B1 source-unit hierarchy against its existing exact collation and version record, beginning with s 14. Do not begin s 14 Lean changes as part of this source-only tranche.


## 24 December 2026 — A1/B1 section 14 source-unit disposition

**Scope:** A1 source authority / B1 source-unit disposition; DVA s 14, original Act 116/1998, GG 19537, printed p. 18; bounded five-instrument amendment corpus.

**Work completed:**
- Reconciled the section heading and sole operative sentence; because the sentence has no subsection or paragraph label, it is now a separate B1 ledger row.
- Confirmed no s 14 amendment is identified in Acts 55/2003, 31/2008, 1/2011, 14/2021 or 15/2023, subject to the remaining A1 currency audit.
- Classified the sentence as a permissive entitlement for any party to proceedings under the Act. It does not compel appointment or retention of counsel and does not itself create a publicly funded representation entitlement.
- Linked the source unit to existing Section14RepresentationEntitlement and identity-link model anchors without claiming B2 closure.

**Source record:** source/b1-primary-source-reconciliation-section-14-2026-12-24.md. The B1 locator ledger, A1 current-component crosswalk, candidate-ID join, A1 master ledger and checklist now point to this reconciliation.

**Residual boundary:** A1 global source-currency/discrepancy work, B2 representation semantics and independent South African legal review remain open. No Lean code changed and no Lean CI was run.

**Next source task:** reconcile the next unvalidated B1 source-unit hierarchy against its existing source/version record, beginning with s 15. Do not begin s 15 Lean changes as part of this source-only tranche.


## 24 December 2026 — A1/B1 section 15 source-unit hierarchy reconciliation

**Scope:** A1 source authority / B1 nested source-unit hierarchy; DVA s 15; Act 14/2021 s 20, GG 45824, printed p. 54; Proclamation R.117/2023.

**Work completed:**
- Reconciled the whole-section substitution and 14 April 2023 effective boundary.
- Distinguished discretionary, conduct-based costs under s 15(1) from mandatory respondent costs triggered by a final protection order under s 6 in s 15(2).
- Classified the four s 15(2)(a)–(d) categories as sibling mandatory cost heads.
- Preserved the literal s 5B(6)/(7) references and the apparent mismatch between the enacted references and the described operations in paragraphs (c) and (d). No correction or intended meaning was inferred; U-076 remains open.
- Linked the source units to existing Lean model anchors without claiming B2 closure.

**Source record:** `source/b1-primary-source-reconciliation-section-15-2026-12-24.md`. The B1 locator ledger, A1 current-component crosswalk, candidate-ID join, A1 master ledger and checklist now point to this reconciliation.

**Residual boundary:** B2 AR-072–073 and U-076 remain open; A1 global source-currency/discrepancy work and independent South African legal review remain open. No Lean code changed and no Lean CI was run.

**Next source task:** reconcile the next unvalidated B1 source-unit hierarchy against its existing exact collation and version record, beginning with s 16. Do not begin s 16 Lean changes as part of this source-only tranche.


## 24 December 2026 — A1/B1 section 16 source-unit disposition

**Scope:** A1 source authority / B1 source-unit disposition; DVA s 16; original Act 116/1998, GG 19537, printed p. 18; Act 14/2021 s 21, GG 45824, printed p. 54; Proclamation R.117/2023.

**Work completed:**
- Reconciled the whole-section substitution and the original/substituted version boundary.
- Identified the sole operative sentence as an unnumbered incorporation rule and added it as a separate B1 ledger row.
- Preserved the original Supreme Court Act 1959 reference and the substituted Superior Courts Act 2013 reference, while retaining the Magistrates' Courts Act 1944 reference.
- Preserved the Gazette's express “Act 32 of 1944” citation and recorded its omission in the Department of Justice consolidation as a source variance.
- Linked the source unit to existing versioned external-procedure model interfaces without claiming that the incorporated appellate procedure itself is formalised.

**Source record:** `source/b1-primary-source-reconciliation-section-16-2026-12-24.md`. The B1 locator ledger, A1 current-component crosswalk, candidate-ID join, A1 master ledger and checklist now point to this reconciliation.

**Residual boundary:** B2 AR-074 external-procedure semantics, A1 global source-currency/discrepancy work and independent South African legal review remain open. No Lean code changed and no Lean CI was run.

**Next source task:** reconcile the next unvalidated B1 source-unit hierarchy against its existing exact collation and version record, beginning with s 17. Do not begin s 17 Lean changes as part of this source-only tranche.


## 24 December 2026 — U-077 correction: section 17(3) reference

A direct primary-source check of Act 14/2021 s 22, printed p. 56, and the current Department of Justice consolidation confirms that s 17(3) refers to s 5B(11)(a)–(d), exactly matching the four provider/employee offence paragraphs. The prior assertion that the enacted text referred to s 5B(1) was a source-note/model error. The current working transcription was already correct.

Corrected `DomesticViolence/Offences.lean` so the enacted-reference type now names s 5B(11)(a)–(d), and added a theorem plus `Verification.lean` regression proving that the four enacted references map exactly to the four offence-unit locators. Updated the exact Gazette collation, B1 hierarchy note, versioned offence note, nested source register, AR-080 crosswalk, README, active handoff and unresolved-issues register. U-077 is resolved; no legal interpretive anomaly remains for this cross-reference.

Source record: `source/section-17-s5b-cross-reference-verification-correction-2026-12-24.md`. Corrected model commit `1948666a24cabfd8b30089d136e879b8b3212b96`; corrected regression commit `0ab04fd0bf22963ab9b9d9d01e709e46f8a8b7fd`. Exact-head full CI [51634289768](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/51634289768) passed all stages, including executable model inventory, against code head `5a9ec87848639f58846343d039df761b9dae46a9`. Independent South African legal review of the overall offence model remains outstanding.


## 24 December 2026 — B1 section 17 source-unit reconciliation

The B1 locator ledger now marks the 16 labelled s 17 units as source-reconciled and adds two unnumbered operative connectors: the s 17(1) offence/penalty consequence phrase and the s 17(3) actor-specific penalty connector. The current B1 ledger has 630 rows, comprising the original 624 extraction rows plus six manually identified unnumbered operative units across ss 11, 12, 14, 16 and 17.

The section 17 source note and current B1 ledger distinguish the four s 17(1) offence routes, the two penalty classes and their first/repeat conviction subbranches, the separate witness offence in s 17(2), provider/employee offences and penalty branches in s 17(3), and adult-reporting offence in s 17(4). The s 17(3) reference is verified as s 5B(11)(a)–(d); U-077 is resolved as a source-note/model error.

The s 17(3) reference model and regression were corrected in Offences.lean and Verification.lean. Exact-head full CI [51634289768](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/51634289768) passed whitespace, proof-hole scanning, Lake resolution, full Lean build and executable model inventory at code head `5a9ec87848639f58846343d039df761b9dae46a9`. The same run also verified the correction to the prior s 5B adjournment regression proof. B2 AR-075–081 remain partial pending full semantic review; independent South African legal review remains outstanding.


## 24 December 2026 — A1/B1 section 18 source-unit hierarchy reconciliation

**Scope:** A1 source authority / B1 nested source-unit hierarchy; DVA s 18; Act 1/2011 Schedule 1 item 1, GG 34298, printed pp. 34 and 36; Act 14/2021 s 23(a)–(b), GG 45824, printed pp. 56–58; Proclamations R.3/2012 and R.117/2023.

**Work completed:**
- Reconciled the component-specific amendment history rather than treating s 18 as a single 2021 replacement.
- Preserved 2011 text for s 18(4)(b) and s 18(5)(c)–(d); 2021 text for s 18(1), (2) and (4)(a); and original text for s 18(3) and s 18(5)(a)–(b).
- Validated the nested hierarchy for the prosecutorial prohibition, offence-scope categories, policy and instruction duties, misconduct/disciplinary response, and parliamentary reporting obligations.
- Added two unnumbered s 18(1) source units: the shared offence-scope condition and the authorisation exception.
- Preserved the s 18(5)(d)(iii)-only 2011 enacted replacement and the later Acts Online display variance without importing (i) or (ii).
- Linked existing Lean model anchors as candidate consumers; no model code changed.

**Source record:** `source/b1-primary-source-reconciliation-section-18-2026-12-24.md`. The B1 locator ledger, A1 current-component crosswalk, A1 master ledger and checklist now point to this reconciliation.

**Residual boundary:** B2 semantic work, A1 global source-currency/discrepancy work and independent South African legal review remain open. No Lean code changed and no Lean CI was run.

**Next source task:** reconcile the next unvalidated B1 source-unit hierarchy, beginning with s 18A. Do not begin s 18A Lean changes as part of this source-only tranche.


## 24 December 2026 — A1/B1 section 18A source-unit hierarchy reconciliation

**Scope:** A1 source authority / B1 nested source-unit hierarchy; DVA s 18A, inserted by Act 14/2021 s 24, GG 45824, printed folio 58; Proclamation R.117/2023.

**Work completed:**
- Confirmed s 18A is a new provision, not a substitution of earlier text, and commenced 14 April 2023.
- Reconciled all four sibling subsections: Director-General directive issuance and Gazette publication; Ministerial submission to Parliament before effect; disciplinary-content requirement; and like-manner amendment/withdrawal.
- Kept s 19A's separate 28 January 2022 commencement and 12-month submission deadline distinct from s 18A's commencement.
- Linked the B1 source units to the existing Section18AClerkDirectiveFacts / Section18AClerkDirectivesCompliant model anchor without claiming B2 closure.

**Source record:** `source/b1-primary-source-reconciliation-section-18a-2026-12-24.md`. The B1 locator ledger, A1 current-component crosswalk, A1 master ledger and checklist now point to this reconciliation.

**Residual boundary:** B2 semantic review, A1 global source-currency/discrepancy work and independent South African legal review remain open. No Lean code changed and no Lean CI was run.

**Next source task:** reconcile the next unvalidated B1 source-unit hierarchy, beginning with s 18B. Do not begin s 18B Lean changes as part of this source-only tranche.


## 24 December 2026 — A1/B1 section 18B source-unit hierarchy reconciliation

**Scope:** A1 source authority / B1 nested source-unit hierarchy; DVA s 18B; Act 14/2021 s 24, GG 45824, printed folios 58–60; Proclamation R.117/2023.

**Work completed:**
- Reconciled the inserted heading and all 14 labelled source units against the existing bounded Gazette collation.
- Classified the five-Director-General subsection (1) framework, both consultation limbs, Gazette publication and purpose gateway, the subsection (2) connector and eight mandatory minimum-content siblings, the disciplinary-content safeguard and pre-effect Parliamentary submission separately.
- Preserved the “without limiting” wording as non-exhaustive mandatory minimum content; no extra unnumbered operative unit was invented.
- Mapped current canonical B1 source IDs to the older locator-ledger snapshot IDs and documented the one-line locator offset.
- Preserved the s 18B(2)(e) enacted singular “South African Police Service” correction.
- Kept s 19A's 28 January 2022 commencement and 12-month submission/reporting framework distinct from s 18B's 14 April 2023 commencement.
- Recorded the existing Lean correspondence without claiming B2 closure; retained U-003's actual directive, consultation, Gazette and Parliamentary evidence gate.

**Source record:** `source/b1-primary-source-reconciliation-section-18b-2026-12-24.md`. Updated the B1 locator ledger, A1 crosswalk, A1 master ledger, checklist and README. No Lean source or tests changed; no CI was run because this was a source-only increment.

**Residual boundary:** B2 semantic review, actual five-department directive evidence under U-003, A1 global source-currency/discrepancy disposition and independent South African legal review remain open.

**Next source task:** reconcile s 19 and s 19A as separate units, preserving s 19's 14 April 2023 substitution and s 19A's 28 January 2022 insertion/12-month reporting framework.


## 24 December 2026 — A1/B1 sections 19 and 19A source-unit hierarchy reconciliation

**Scope:** A1 source authority / B1 nested source-unit hierarchy; DVA ss 19 and 19A; Act 14/2021 ss 25–26, GG 45824, printed folios 60–62; Act 14 s 28 and Proclamation R.117/2023.

**Work completed:**
- Reconciled the s 19 whole-section substitution (14 Apr 2023) and s 19A insertion (publication commencement, 28 Jan 2022) as separate version events.
- Classified the s 19 heading and 12 labelled units, including the nested State-assistance beneficiary classes, legal-aid subject, general regulation subjects, pre-Gazette Parliamentary submission, conditional finance consultation and permissive delegated offence-making power.
- Classified the s 19A heading and eight labelled units, separating the directive and qualifying-regulation tracks, assent-based 12-month deadlines, conditional failure/reasons reporting, Parliament-determined later intervals and late-validity savings.
- Preserved the 25 Jan 2022 assent date as the anchor for the 12-month period; did not use the later s 19 commencement date.
- Kept the s 19(2) pre-publication rule and s 18A/s 18B pre-effect rules distinct from the s 19A deadline/reporting and late-validity clauses.
- Mapped current canonical B1 IDs to older locator-ledger snapshot IDs; updated the s 19A nested source register and B1 locator ledger.
- Recorded existing Lean candidate anchors without claiming B2 closure.

**Source record:** `source/b1-primary-source-reconciliation-sections-19-and-19a-2026-12-24.md`. Updated the A1 crosswalk/master ledger, combined source status, checklist, README, progress ledger and source-unit registers. No Lean source or tests changed; no CI was run because this was a source-only increment.

**Residual boundary:** B2 semantic assessment, actual regulation instruments, Parliamentary submission and failure-report evidence (U-004/U-014), A1 global source-currency/discrepancy disposition and independent South African legal review remain open.

**Next source task:** reconcile section 20 and the Schedule against the existing exact Gazette collation, preserving the distinction between current DVA s 20 and original s 20's consequential amendment to CPA s 40(1).


## 24 December 2026 — A1/B1 section 20 and Schedule source-unit hierarchy reconciliation

**Scope:** A1 source authority / B1 nested source-unit hierarchy; current DVA s 20 and Schedule; Act 14/2021 s 27, GG 45824, printed folios 64 and 66; Proclamation R.117/2023.

**Work completed:**
- Registered the current s 20 operative sentence as a distinct unnumbered source unit: it is the operative Schedule-incorporation cross-reference.
- Preserved original DVA s 20's former CPA s 40(1) consequential amendment as a superseded historical provision, distinct from current s 20 and the inserted Schedule.
- Classified four Schedule parent enactment groups and five operative amendment units: CPA s 40(1)(q); FCA Schedule 2 Item 7(e); PHA s 1(2); PHA s 10(5)(a); and SCA s 47(1).
- Preserved the two nested PHA s 10(5)(a) outcomes (i) and (ii), without treating them as separate top-level Schedule amendments.
- Reused existing printed p. 66 page-image evidence confirming the CPA target paragraph is (q), resolving the OCR “(g)” variation; no fresh image inspection is claimed.
- Added ten unnumbered B1 source units to the locator ledger (one s 20 sentence, four Schedule parent groups and five Schedule amendment units), bringing that ledger to 642 rows. Updated the per-component counts for s 20 and the Schedule.
- Mapped the five DVA-created Schedule interfaces to existing Lean candidate anchors without claiming complete formalisation of the four external Acts.

**Source record:** `source/b1-primary-source-reconciliation-section-20-and-schedule-2026-12-24.md`. Updated the B1 locator ledger and Preamble/Schedule source-unit supplement, A1 crosswalk/master ledger, combined source status, checklist, README and progress ledger. No Lean source or tests changed; no CI was run because this was a source-only increment.

**Residual boundary:** B2 semantic review, full current-version histories of external statutes, A1 global source-currency/discrepancy disposition and independent South African legal review remain open.

**Next source task:** reconcile ss 21–22 against the original Act and existing retained-text collation, preserving the repeal/savings rule and the separate proclamation-based commencement provision.


## 24 December 2026 — A1/B1 sections 21 and 22 source-unit hierarchy reconciliation

**Scope:** A1 source authority / B1 nested source-unit hierarchy; DVA ss 21–22; original Act 116/1998, GG 19537, printed folio 20; Proclamation R.97.

**Work completed:**
- Reconciled s 21(1)'s limited repeal of PFVA ss 1, 2, 3, 6 and 7 separately from s 21(2)'s deeming/savings rule for applications, instituted proceedings and granted interdicts under those provisions.
- Split s 22's single sentence into distinct short-title and proclamation-based commencement source units.
- Preserved Proclamation R.97 as the actual commencement evidence fixing 15 December 1999.
- Confirmed no amendment to ss 21–22 in the bounded five-Act corpus.
- Added two manually identified unnumbered source units to the B1 locator ledger, bringing the total to 644 rows; updated the nested-source register, A1 crosswalk/master ledger, combined source status, checklist, README and traceability.
- Identified U-081: the existing s 21 model adds a pending-at-commencement condition not expressly stated in s 21(2). This is reserved for legal interpretation; no Lean code was changed.

**Source record:** `source/b1-primary-source-reconciliation-sections-21-and-22-2026-12-24.md`. No Lean source or tests changed; no CI was run because this was a source-only increment.

**Residual boundary:** U-081, B2 semantics, A1 global source-currency/discrepancy disposition and independent South African legal review remain open.

**Next source task:** reconcile the Preamble, long title, enacting formula and Arrangement of Sections as distinct interpretive, formal-enactment and navigation source units.


## 24 December 2026 — A1/B1 long title, Preamble, enacting formula and Arrangement reconciliation

**Scope:** Checklist A1/B1; front-matter source authority and legal-effect classification; original DVA 116/1998, GG 19537, printed folio 2; Act 14/2021 s 1, GG 45824, printed folios 2 and 4; Proclamation R.117/2023, GG 48419, printed folio 3.

**Work completed:**
- Reused the existing page-image checked retained-text collation for the original long title, three Preamble recitals and enacting formula; no fresh page-image inspection is claimed.
- Classified all 15 Preamble propositions: six recognitions, two constitutional regards, four international regards/named referents and three statutory purposes. Kept the named UN Conventions as Preamble referents without deciding treaty status, direct effect or incorporation.
- Confirmed the long title is a broad subject/purpose descriptor and the enacting formula is formal enactment text; neither creates an independent operational predicate.
- Reconciled the Arrangement insertion to Act 14/2021 s 1 and its commencement to Proclamation R.117/2023 on 14 April 2023, except s 6A.
- Corrected the count boundary: the Arrangement contains 34 entries (33 numbered headings plus Schedule); the 35-component Whole-Act inventory separately includes the Preamble.
- Added 18 manually registered front-matter source units to the B1 locator ledger, increasing it from 644 to **662 rows** (624 original extraction rows plus 38 manually registered units).
- Updated the Preamble/Schedule supplement, B1 locator ledger, A1 crosswalk, retained-text collation cross-link, traceability, ontology, README and checklist.

**Source record:** `source/b1-primary-source-reconciliation-preamble-and-arrangement-2026-12-24.md`. No Lean source or tests changed. The existing `DomesticViolence/Preamble.lean` inventory was inspected; this source-only tranche does not claim a new build or semantic closure.

**Residual boundary:** A1 global source-currency/discrepancy disposition, remaining s 1 definition hierarchy, B1/B2 semantic review, A3 s 6A commencement evidence and independent legal review remain open.

**Next source task:** reconcile the remaining s 1 definition source-unit hierarchy and legal-effect boundaries, reusing the already-completed definition-level source collations rather than repeating them.


## 24 December 2026 — section 5B court-definition regression proof repair

The exact-head run [51630188035](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/51630188035) passed the full Lean build but failed in the no-adjournment regression proof, leaving the base fact's `courtAdjournsProceedings` field as an unsolved goal. The failure was in the proof script, not the model predicate. Updated the proof to reduce the structure-updated fact explicitly to `¬ False`; no statutory condition, actor attribution or model semantics changed.

**Repair commit:** `e592d7247911f1e94f001aadc70c8892d8e79afc`.  
**Exact-head full CI:** [51641669559](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/51641669559) passed for that code head. Whitespace validation, proof-hole scan, Lake resolution, full Lean build and executable model inventory all passed. The s 5B court-definition increment is verified at the corrected code head; A5 remains partial overall.


## 24 December 2026 — Section 1 “capture” definition B1 hierarchy

**Scope:** Checklist A1/B1; DVA s 1(1) “capture”; Act 14/2021 s 2, GG 45824, printed p. 4; Proclamation R.117/2023.

**Work completed:**
- Reconciled the canonical parent/child hierarchy: s 1(1) contextual lead-in → “capture” definition parent → conjunctive (a) manner and (b) format children → shared repository/directive continuation.
- Reused the existing exact-text collation and page-image coverage record; no fresh image inspection is claimed.
- Mapped the earlier snapshot locator IDs to canonical current-source IDs without rewriting historical snapshot identifiers.
- Added the missing definition-parent row to the B1 locator ledger, increasing it from 662 to **663 rows**. The section 1 row count is now 129.
- Updated the nested-source register, A1 crosswalk, exact-text collation cross-link, traceability, checklist and unresolved register.

**Source record:** `source/b1-primary-source-reconciliation-section-1-capture-2026-12-24.md`. No Lean code or tests changed; no CI was run for this source-only tranche.

**Residual boundary:** U-082 records that `CaptureQualification`/`IsDvaCapture` is not yet connected to the operative capture duties in ss 4, 4A, 5 and 6, and same-document identity is not yet linked. U-010/A3 continues to hold the s 6A commencement question open. A1, B1, B2, A5 and independent legal review remain partial/open.

**Next source task:** reconcile the next current s 1 definition, “care giver”, against its existing exact-text collation; classify the parent definition and legal-effect boundary without inventing internal children.


## 25 December 2026 — A5 section 1 “court” definition consumed by section 5C

**Scope:** Checklist A5; DVA s 1(1) “court” definition and s 5C(1)–(3); Act 14 of 2021 s 10, GG 45824, printed p. 38; commencement 14 April 2023.

**Work completed:**
- Audited the existing s 5C(1) prior-order inquiry, s 5C(2) pending-application direction and s 5C(3) existing-order/non-contradiction/urgent-override predicates. They encoded the statutory duties but did not consume the section 1 DVA-court qualification.
- Added `Section5CCourtDefinitionLink` and `Section5CCourtDefinitionLinkedCompliant` in `DomesticViolence/ElectronicCommunications.lean`.
- Bound each activated s 5C court function to the same application-court identity and a `CourtQualification` satisfying `IsDvaCourt`; kept each link conditional on its own event.
- Added positive, non-Magistrates' Court, wrong-court and no-trigger regressions.
- Updated the section 1 coverage matrix, 52-term use inventory, traceability, controlling checklist and README.

**Source record:** `source/section-1-court-definition-section-5c-existing-orders-link-2026-12-25.md`.

**Code head:** `ebb057e9126471f9ee3b3cf6640a58ae83a175c8`.  
**Exact-head CI:** [51682418882](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/51682418882) — whitespace, proof-hole scan, Lake resolution and full Lean build passed; executable model inventory is still running. Do not mark accepted until that final stage succeeds.

**Boundary:** this closes only the s 5C court-definition consumer link. The correlation values do not authenticate a real court or establish territorial jurisdiction. A5, A1/B1/B2, A3 and independent South African legal review remain open.


## 25 December 2026 — section 6 court-definition link and discretionary discharge correction

**Scope:** A5 section 1 “court” use in s 6(1), (1A), (4); B2 modality correction in s 6(2A)(b).

**Work completed:**
- Added `Section6FinalOrderCourtDefinitionLink` and three route-specific wrappers for the interim-order non-appearance, no-interim non-appearance and opposed-hearing final-order routes.
- Added positive regressions for all three routes, plus rejection of a non-Magistrates' Court and a mismatched final-order decision court.
- Corrected `Section6InterimDischargePermitted` from trigger-implies-discharge to discharge-implies-trigger, preserving the statutory “may” and allowing non-exercise.
- Added regressions for valid discharge, valid non-exercise and discharge without the statutory trigger.
- Updated the coverage matrix, textual-use inventory, traceability, checklist and README.

**Source records:** `source/section-1-court-definition-section-6-final-order-link-2026-12-25.md`; `source/section-6-2a-discretionary-discharge-correction-2026-12-25.md`.

**Combined code head:** `e180623560b7bc69c45290f1b7667b7beb94ca0c`. Exact-head CI pending; do not accept either increment until the executable model inventory passes. This remains a bounded increment, not completion of s 6 or A5.


**Extension to the same 25 December 2026 increment:** the section 6 court-definition link was extended to the s 6(2) opposed hearing, s 6(2A) interim non-appearance extension/discharge, s 6(2B) no-interim new-date/discharge and s 6(3)(b) protected-questioning power. Each gate is conditional on its own event; a no-trigger s 6(2A) regression confirms that no court qualification is fabricated. The s 6(5)–(6) clerk/service/capture duties remain separate. Expanded code head `eb55176700a621422919bcd640ecc62f3cdfb0b0`; exact-head CI pending.


## 25 December 2026 — A5 section 1 “court” definition consumed by section 7

**Scope:** DVA s 1(1) “court”; s 7(1)–(2)(a)(i)–(ii), Act 14 of 2021 s 13.

**Work completed:** Added `Section7CourtDefinitionLink` and wrappers for s 7(1) prohibition terms, s 7(2) additional conditions, weapon seizure and peace-officer accompaniment. The same proceeding/order/qualification identity must satisfy `IsDvaCourt`; discretionary conditions activate the qualification gate only when imposed. Existing necessity, weapon possession/item, peace-officer qualification and same-actor/purpose requirements remain. Added positive, non-Magistrates' Court and non-exercise regressions.

**Source:** `source/section-1-court-definition-section-7-order-powers-link-2026-12-25.md`. **Code head:** `0763c8b5c4ca4ec6a96f2896965df8c8259a5149`. Exact-head CI pending; do not mark accepted until the executable inventory passes. Remaining s 7 judicial routes and the wider A5 audit remain open.


## 25 December 2026 — A5 section 1 “court” definition consumed by section 8(1)

**Scope:** DVA s 1(1) “court”; s 8(1), Act 14 of 2021 s 14(a).

**Work completed:** Added `Section8WarrantCourtDefinitionLink` and `Section8WarrantCourtDefinitionLinkedCompliant`. The link joins the s 5(2)/s 6 protection-order court, the s 8(1) warrant-authorisation court and the qualification record to the same `IsDvaCourt) identity. The gate is conditional on an underlying protection order having issued. Regressions cover positive qualification, non-Magistrates' Court, identity mismatch and no-order boundary.

**Source:** `source/section-1-court-definition-section-8-warrant-link-2026-12-25.md`. **Code head:** `18a29631d45da9b3635c15695227812640f092cb`. Exact-head CI pending; no acceptance claim until executable inventory passes.


**CI correction note — 25 December 2026:** the combined exact-head run [51683420447](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/51683420447) passed whitespace validation, proof-hole scan, Lake resolution and the full Lean build, then failed in the executable inventory at the positive s 7 peace-officer/court-definition regression because the simplifier was not unfolding `IsDvaPeaceOfficer`. The regression's simp set has been corrected; no statutory predicate was weakened. Corrected code head: `34f56b5e8d0d7bbba2d4fb00cd95d928feb05f2e`. A new exact-head full CI run is required; no acceptance claim is made.


## 25 December 2026 — A5 section 1 “court” definition consumed by section 9

**Scope:** DVA s 1(1) “court”; s 9(1), s 9(3) custody and return decisions.

**Work completed:** Added `Section9CourtDefinitionLink` and wrappers for the s 9(1) seizure order, other-weapon court-determined custody period and court-ordered return. The proceeding court, decision court and qualification record must identify the same `IsDvaCourt). Existing evidence grounds, weapon class, identity, retention and return conditions remain distinct. Regressions cover positive qualification, non-Magistrates' Court, mismatched return court and no-seizure boundary.

**Source:** `source/section-1-court-definition-section-9-seizure-return-link-2026-12-25.md`. **Code head:** `fdb3d62d27d9795148f1541ac836620563b8da0c`. Exact-head CI pending; do not mark accepted until the executable inventory passes. Forfeiture and other s 9 court uses remain open.


## 25 December 2026 — combined exact-head verification accepted

**Code head:** `fdb3d62d27d9795148f1541ac836620563b8da0c`.  
**CI:** [51683788876](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/51683788876) — passed all stages: patch whitespace, proof-hole scan, Lake workspace resolution, full Lean build and executable model inventory.

The accepted combined head includes:
- s 3A supported-evidence requirements for suspicion and force necessity, negative regressions, and constructive divergence examples against National Instruction 7/1999 topic 10(2);
- s 5C section 1 court-definition link;
- s 6 final-order/hearing court-definition links and corrected discretionary discharge polarity under s 6(2A)(b);
- s 7 prohibition/additional-condition/weapon/peace-officer court-definition links;
- s 8(1) warrant authorisation court-definition link; and
- s 9 seizure/custody/return court-definition link.

**Acceptance boundary:** exact-head CI verifies these bounded Lean increments, not the truth of external facts, legal interpretations, incorporated enactment versions, commencement uncertainties, all statutory provisions or the complete DVA formalisation. A5, A1/B1/B2, A3 and independent South African legal review remain open.


## 25 December 2026 — A5 section 1 “court” definition consumed by section 10(1)(a)

**Scope:** DVA s 1(1) “court”; s 10(1)(a), Act 14 of 2021 s 16.

**Work completed:** Added `Section10CourtDefinitionLink` and `Section10CourtDefinitionLinkedCompliant`, composing with the existing final-order/application identity link. The court on the final s 6 order and the written-notice recipient must match the qualification record satisfying `IsDvaCourt). Applicant, other-party recipient and final-order requirements remain unchanged. Regressions cover positive qualification, non-Magistrates' Court and qualification identity mismatch.

**Source:** `source/section-1-court-definition-section-10-application-link-2026-12-25.md`. **Code head:** `d60f8d202eb93dc7b07eb5c04fd47b5ce7ceb818`. Exact-head CI [51684261580](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/51684261580) queued.


## 25 December 2026 — A5 section 1 “court” definition consumed by section 11(1)(a)

**Scope:** DVA s 1(1) “court”; s 11(1)(a), including the unnumbered interests-of-justice exclusion proviso.

**Work completed:** Added `Section11AttendanceCourtDefinitionLink`, `Section11AttendanceCourtLinkedPermitted` and `Section11AttendanceCourtLinkedExclusion`. A qualified DVA court is required for discretionary permission of an otherwise unlisted attendee and for the interests-of-justice exclusion. Enumerated statutory attendees remain independent of discretionary permission; s 11(1)(b) remains a non-derogation/preservation rule. Positive/negative and no-discretion regressions added.

**Source:** `source/section-1-court-definition-section-11-attendance-link-2026-12-25.md`. **Code head:** `29790f84a120e7b3559e5b6e865f0d195e92a121`. Exact-head CI pending.


**Section 10(1)(a) verification:** exact-head CI [51684261580](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/51684261580) passed for code head `d60f8d202eb93dc7b07eb5c04fd47b5ce7ceb818`, including the executable model inventory. The bounded section 10 court-definition link is accepted; the remainder of s 10 remains partial.


**Section 11(1)(a) verification:** exact-head full CI [51684514577](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/51684514577) passed for code head `29790f84a120e7b3559e5b6e865f0d195e92a121`, including the executable model inventory. The bounded attendance court-definition link is accepted; the remainder of s 11 remains partial.


## 25 December 2026 — A5 respondent definition linked to an issued protection order

**Scope:** DVA s 1(1), “respondent”; protection-order issuance under ss 5–6.

**Work completed:** Added `RespondentDefinitionProtectionOrderLink` and `RespondentDefinitionProtectionOrderLinked` in `Definitions.lean`. The existing evidence-backed relationship and respondent assessment are now joined to an actually issued interim or final protection order. The order's respondent and complainant must match the same relationship parties. The model does not treat a pre-order application or allegation as an already-defined respondent.

**Regressions:** positive interim order; wrong respondent; unissued order; wrong complainant.

**Source:** `source/section-1-respondent-definition-issued-order-link-2026-12-25.md`. **Code head:** `510e145c5233b70ca944efa858fe4474f8d3b2c4`. Exact-head CI pending.


**Respondent definition verification:** exact-head full CI [51685214684](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/51685214684) passed for code head `510e145c5233b70ca944efa858fe4474f8d3b2c4`, including executable model inventory. The bounded respondent-to-issued-order identity link is accepted; wider respondent consumer and source-version review remain open.


## 25 December 2026 — A5 section 1 “court” definition consumed by date-versioned section 12

**Scope:** DVA s 1(1) “court”; s 12(1)–(3), including the substituted territorial gateway effective 14 April 2023.

**Work completed:** Added `Section12VersionedCourtDefinitionLink` and its composed jurisdiction predicate. The qualified DVA court's district must match the territorial jurisdiction area. The original and substituted statutory routes remain date-sensitive: study is excluded before commencement and available thereafter; party territorial connections remain alternative to the cause-of-action gateway. Added regressions for amended study, wrong district, non-Magistrates' Court and original-version study exclusion.

**Source:** `source/section-1-court-definition-section-12-versioned-jurisdiction-link-2026-12-25.md`. **Code head:** `8ab59e23a948434ebb5e68cfc4175fe6624cf9c4`. Exact-head CI pending; do not mark accepted before executable inventory passes.


## 25 December 2026 — A5 section 1 “court” definition consumed by section 15 costs powers

**Scope:** DVA s 1(1) “court”; substituted s 15(1)–(2), Act 14 of 2021 s 20.

**Work completed:** Added a conditional court-definition link for the discretionary s 15(1) conduct-based costs order and a same-court identity link for the mandatory s 15(2) respondent-costs order triggered by a final protection order. Existing conduct assessment, party-target identity, four cost heads and literal s 5B cross-references are preserved. Regressions cover positive qualification, non-Magistrates' Court, wrong costs-order court and no-trigger boundaries.

**Source:** `source/section-1-court-definition-section-15-costs-link-2026-12-25.md`. **Code head:** `4f6b1c5c31a83abd60cb1d693bfda8caed1c2391`. Exact-head CI pending. U-076 and independent legal review remain open.


**Section 12 date-versioned court-definition link accepted:** exact-head full CI [51685868291](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/51685868291) passed for `8ab59e23a948434ebb5e68cfc4175fe6624cf9c4`, including executable model inventory. This accepts the qualified-court/same-district composition for the original and substituted s 12 territorial gateways; AR-068 and A5 remain partial.


**Section 15 costs court-definition links accepted:** exact-head full CI [51686104347](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/51686104347) passed for `4f6b1c5c31a83abd60cb1d693bfda8caed1c2391`, including executable model inventory. Both discretionary s 15(1) and mandatory s 15(2) links are accepted within their stated boundaries; U-076 and A5 remain partial.


## 25 December 2026 — Section 17(1)(a) linked to issued section 7 order term

**Work completed:** Added `Section17Section7OrderBreachLink` and its composed offence predicate. A s 17(1)(a) contravention now links to an issued s 7 protection order, a term included in that order, the same order/term identities and the respondent named in the order. Added positive and negative regressions for issuance, order identity, term identity, respondent identity and offence constructor.

**Source:** `source/section-17-1-a-issued-order-term-breach-link-2026-12-25.md`. **Code head:** `97b4d8af63d62fe9716ef94eac9dc4cd98d9736e`. Exact-head CI pending. Full s 7 term semantics, criminal fault/proof and independent legal review remain open.


**Section 17(1)(a) CI correction:** initial run [51686519382](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/51686519382) passed the full Lean build but failed executable inventory on two theorem projection paths. Corrected in `e23a443d2b5bcb258b6576c8de75b6a305b07568`; exact-head CI pending.


**Section 17(1)(a) s 7 term-validity refinement:** the linkage now additionally consumes `Section7ProhibitionPermitted`; the negative shared-residence/best-interests regression is included. Latest code head `77abb81964436e7a4cd8b853d6a579894b7049c5`; exact-head CI pending.


**Section 17(1)(a) second CI correction:** run [51686833651](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/51686833651) passed the full Lean build but executable inventory found two projection paths stale after adding the section 7 validity gate. Corrected at `6fadd14ec813caf75f339ac2ab5f18106a432f14`; exact-head run [51686986680](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/51686986680) is in progress.


**Section 17(1)(a) accepted:** exact-head full CI [51687213879](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/51687213879) passed for code head `046e69a6b1ffe06f2b80e4a6b2f92bbb541e97ac`, including executable model inventory. The bounded s 17(1)(a) order-term/identity integration is accepted; full criminal proof and s 7 semantic work remain open.


## 25 December 2026 — Section 17(1)(b)–(c) linked to section 11 publication/direction records

**Work completed:** Added `Section17IdentityPublicationLink` and `Section17CourtDirectionBreachLink`. Paragraph (b) now joins the identity-revealing publication to the same publication event and affected party. Paragraph (c) joins non-compliance to the same issued section 11(2)(b) direction and qualified court. The original pre-14-April-2023 “further information” restriction and substituted broader scope are preserved. Regressions cover positive and negative event/direction identity, court qualification and temporal scope.

**Source:** `source/section-17-1-b-c-section-11-publication-direction-links-2026-12-25.md`. **Code head:** `dae4359c62dbbdf4de920ed420eaade3045c6ebb`. Exact-head CI pending. Criminal proof, fault, admissibility and independent legal review remain open.


**Section 17(1)(b)–(c) accepted:** exact-head full CI [51687464001](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/51687464001) passed for code head `dae4359c62dbbdf4de920ed420eaade3045c6ebb`, including executable model inventory. The bounded section 11 publication/direction linkage is accepted; criminal proof and independent review remain open.


## 25 December 2026 — Section 17(1)(d) linked to the section 8(4)(a) affidavit

**Work completed:** Added `Section17Section8AffidavitFalseStatementLink` and its composed offence predicate. The s 17(1)(d) affidavit route now requires the same affidavit to be presented with the warrant under s 8(4), and the affidavit maker to be the complainant. Material falsity and wilfulness remain cumulative; the declaration alternative and temporal versions remain distinct. Regressions cover positive same-affidavit/same-complainant case, wrong affidavit, wrong maker and non-presentation.

**Source:** `source/section-17-1-d-section-8-affidavit-identity-link-2026-12-25.md`. **Code head:** `314e56d903f939761ea23a91aead63d1b1746935`. Exact-head CI queued. Declaration document/application identity and criminal proof remain open.


**Section 17(1)(d) declaration companion:** added `Section17ApplicationDeclarationEvidence` and `Section17ApplicationDeclarationFalseStatementLink`. The declaration route now correlates the same declaration, DVA application and declarant, and is gated to 3 April 2024 commencement. Regressions cover identity mismatch, non-DVA application and pre-commencement conduct. Source: `source/section-17-1-d-declaration-application-identity-link-2026-12-25.md`. Combined code head `19eb7bb8a33a1ce57a6f5c084d6a3408ed080c17`; exact-head CI pending.


**Section 17(1)(d) declaration-link CI correction:** run [51688120381](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/51688120381) passed the full Lean build but executable inventory found a declaration-order error. The new evidence interface was moved below its versioned offence dependency in `19eb7bb8a33a1ce57a6f5c084d6a3408ed080c17`; exact-head CI [51688352232](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/51688352232) is queued.


**Section 17(1)(d) document links accepted:** exact-head full CI [51688352232](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/51688352232) passed for combined code head `19eb7bb8a33a1ce57a6f5c084d6a3408ed080c17`, including executable model inventory. The bounded s 8(4)(a) affidavit and post-3-April-2024 declaration/application/declarant interfaces are accepted; criminal proof and independent legal review remain open.

## A5 — Section 1 capture definition → section 5(4)(c) no-interim service-return capture (25 December 2026)

Added Section5NoInterimServiceReturnCaptureDefinitionLink in DomesticViolence/InterimOrders.lean. On the no-interim-order route, the clerk's capture of the respondent's return of service is bound to the same statutory event and document through DvaCaptureEventEvidence / IsDvaCapture. The link retains repository establishment, prescribed manner, prescribed format and storage as cumulative defined-term conditions. It does not merge this return with the separate s 5(3)(c) interim-order capture or s 5(7)–(8) later service-return captures.

DomesticViolence/Verification.lean adds positive, wrong-document, missing-format and interim-order/no-capture regressions. Source: source/section-1-capture-definition-section-5-4c-service-return-link-2026-12-25.md; Act 14 of 2021 s 9, GG 45824, printed folio 28. Exact-head CI pending. U-082 remains open for completeness/provenance and s 6A operational evidence.

## A5 — Section 5 capture-definition consumers verified (25 December 2026)

The s 5(5)(b) anticipated-return notice capture link passed exact-head full CI [51689929455](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/51689929455) for code head 94a6f63969fa92accb71a5978c9c17bd3bb919fe. The s 5(4)(c) no-interim service-return capture link passed exact-head full CI [51690043788](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/51690043788) for code head 962452d4bfc903e3f0a8393ada6aaedccd3a7261. Both runs passed whitespace validation, proof-hole checks, Lake resolution, full Lean build and executable model inventory. Together with s 5(3)(c) run 51689552942, the distinct section 5 capture events are now represented and tested. This is not closure of U-082's real-world document inventory, provenance or s 6A operational/commencement evidence.

## B1 — Section 1 “damage to property” hierarchy validated (25 December 2026)

The definition parent DVA:s1-def:L159:damage-to-property is validated with two enacted paragraph children: paragraph (a) actual wilful damage/destruction and paragraph (b) threats. The concluding property nexus is retained as an unnumbered parent-level continuation applying to both alternatives. Existing exact Gazette collation and image-review record were reused; no Lean code changed and no fresh CI claim is made. Source note: source/b1-primary-source-reconciliation-section-1-damage-to-property-2026-12-25.md.

## B1 — Section 1 electronic-disclosure definition hierarchy validated (25 December 2026)

The definition parent DVA:s1-def:L168:disclose-by-means-of-an-electronic-communications-service is validated with three enacted paragraph children: direct sending, storage, and making available a link to stored content. The service condition applies to all three; the view/copy/download condition applies only to storage and link. Existing exact Gazette collation and page-image coverage record were reused. The existing ElectronicDisclosureFacts / IsDvaElectronicDisclosure model and s 5B consumer remain unchanged; no new Lean verification is claimed. Source note: source/b1-primary-source-reconciliation-section-1-electronic-disclosure-2026-12-25.md.

## B1 — Section 1 “Director-General” definition parent validated (25 December 2026)

The canonical parent DVA:s1-def:L180:director-general is one unnumbered definition with no enacted child units. The office title and colon match the existing Act 14/2021 s 2 Gazette collation. The term identifies the relevant office; it does not itself appoint an office-holder or create a duty/power. Existing IsDvaDirectorGeneral and statutory consumers remain unchanged. No Lean code changed and no fresh CI claim is made. Source note: source/b1-primary-source-reconciliation-section-1-director-general-2026-12-25.md.

## B1/B2 — Section 1 “disability” definition formalised (25 December 2026)

The canonical parent DVA:s1-def:L182:disability is one unnumbered definition parent; the six impairment domains remain unlabelled alternatives within the sentence. DisabilityStatus now represents the moderate-to-severe threshold, functional/daily-activity limitation and causal connection to an enumerated impairment. IsDvaDisability requires all three. Verification adds six positive domain cases and negative severity, functional-effect and causation cases. Exact-head CI pending. Source note: source/b1-b2-primary-source-reconciliation-section-1-disability-2026-12-25.md. No medical diagnosis or external eligibility determination is inferred.

## A5 — Disability consumer links to sections 2A, 2B and 7(4) (25 December 2026)

VulnerableComplainantQualification.Qualifies now consumes IsDvaDisability for the protected-person class used in sections 2A and 2B. EmergencyMaintenanceFacts now requires typed s 1 disability evidence when the section 7(4) maintenance beneficiary is a person with a disability. The separate child and older-person routes remain unaffected. Regression tests cover the full definition, missing functional limitation, missing impairment causation and the maintenance beneficiary gate. Exact-head CI pending. Source note: source/section-1-disability-definition-consumer-links-sections-2a-2b-and-7-4-2026-12-25.md.

## A5 — Section 18B disability service class link (25 December 2026)

The s 18B(2)(a)–(b) aggregate service category for complainants with disabilities now consumes the section 1 definition through Section18BDisabilityServiceClassDefinitionLink. The model equates the directive's class predicate with IsDvaDisability and tests inclusion of qualifying statuses and exclusion of non-qualifying statuses. It does not impose an individual medical-evidence requirement on the aggregate duty. Exact-head full CI [51692881816](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/51692881816) passed. Concrete departmental obligations remain to be formalised. Source note: source/section-1-disability-definition-section-18b-class-link-2026-12-25.md.

The first disability increment's model-inventory run exposed one missing IsDvaDisability simplification and nested-record syntax errors in Verification.lean. The proof and record separators have been corrected; exact-head CI is pending. The section 18B disability-class link is included in the current combined head and will be accepted only after its executable regressions pass.

The second disability CI attempt still failed only on nested record-literal parsing in the protected-person negative examples. The fixtures are now named DisabilityStatus constants and referenced through Option values; no statutory predicate was weakened. Exact-head CI pending.

The named DisabilityStatus fixtures removed the nested-record syntax errors. The subsequent inventory then identified two positive examples requiring the named section1DisabilityEvidence definition to be unfolded. Those simplification lists are corrected; exact-head full CI pending.

A third inventory attempt identified the proof-level issue: the status definition itself is not a proposition and cannot be supplied as a simp theorem. Added section1DisabilityEvidenceQualifies as an explicit proposition proof and use it in both consumer examples. Exact-head CI pending.

The fourth inventory attempt identified declaration order: the shared disability evidence fixture was declared below the s 7(4) test that used it. The fixture and proof are now moved above both s 7(4) and s 2A/s 2B uses. Exact-head CI pending.

The latest inventory attempt identified simp rewrite ordering: IsDvaDisability was unfolded before the explicit evidence qualification theorem could rewrite the positive consumer goals. The positive s 7(4) and s 2A/s 2B examples now use the theorem without unfolding the predicate; negative tests still unfold the predicate. Exact-head CI pending.

## A5 — Disability definition and consumers accepted (25 December 2026)

The section 1 disability predicate expresses the moderate-to-severe threshold, functional/daily-activity limitation, causal connection and one of six enumerated impairment domains. It is consumed by the s 2A/s 2B protected-person qualification and the s 7(4) emergency-maintenance beneficiary route. Section 18B(2)(a)–(b)'s disability-service category is bound to the same definition by pointwise class equivalence; no individual medical record is required to define the aggregate directive class. Exact-head full CI [51692881816](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/51692881816) passed for code head a2013a3b23a0f3cf5811a1b2ae3ffe12d884170f. Concrete s 18B departmental obligations and other disability consumers remain open.

## Section 18B(2)(e) — complaint-institution coverage (25 December 2026)

Replaced the three independent complaint-institution Boolean fields in Section18BPublicEducation with a typed route inventory. The three statutory subject classes are functionaries, SAPS members and peace officers. Coverage requires each class exactly once and a mapped institution identified in the directive as a place where the relevant complaint may be lodged. Reusing one institution for multiple classes is permitted; no distinct-institution rule is invented. Positive and negative regressions cover complete, omitted, duplicated and non-receiving routes. **Accepted:** exact-head full CI passed in [run 51747870571](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/51747870571) for code head `abdc8688fa8350ecf3d2ba24d4623ab2a4ecf6c0`, including whitespace, proof-hole, Lake workspace, full Lean build and executable model inventory. The external directive evidence gate remains open. Source: `source/section-18b-2-e-complaint-institution-coverage-2026-12-25.md`.

## Executable-inventory correction — 25 December 2026

The first exact-head attempt compiled the formalisation module but the executable inventory exposed one stale Verification.lean projection that still named the three superseded Boolean fields. It also identified the need to unfold the new typed route-coverage predicate and fixture in the operational-content and integrated-directive simplification sets. The projection now returns the typed coverage proposition, and the relevant simplification sets include the coverage predicate, required subject list and positive fixture. No statutory requirement was added or removed. Corrected exact-head CI pending.

## Executable proof correction — finite route validity (25 December 2026)

The first executable inventory found that the complaint-route coverage predicate used list membership over a structure containing proposition-valued fields. That formulation did not provide a computable decision procedure for the positive fixture. The per-route validity condition now uses List.Forall over the route list, while exact List.Perm coverage remains over the finite subject enumeration. This preserves the same legal conditions and makes the finite regression executable without requiring decidable equality for the entire evidence record. The projection example now exposes the typed route-coverage proposition. Corrected exact-head CI pending.

## Executable data refinement — 25 December 2026

The next CI run showed that List.Forall over proposition-valued route fields still lacked a decidable instance for the executable inventory. The two route-evidence fields are now Bool values, and the acceptance predicate requires each to equal true. This keeps the route inventory finite and executable while distinguishing the presence of documentary evidence from a proof of the real-world fact. No new substantive statutory criterion has been introduced. **Accepted:** exact-head full CI passed in [run 51747870571](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/51747870571) for code head `abdc8688fa8350ecf3d2ba24d4623ab2a4ecf6c0`, including whitespace, proof-hole, Lake workspace, full Lean build and executable model inventory.

## Executable predicate correction — 25 December 2026

The pinned Lean toolchain does not expose List.Forall in the imported core environment. The route-validity conjunct now uses the executable List.all Boolean fold over the two Bool evidence fields, with an explicit equality to true. This retains the intended all-routes condition and is compatible with the repository's core Lean dependency set. Exact-head CI pending.

## Executable coverage correction — 25 December 2026

The pinned core Lean environment does not provide a decidable procedure for the List.Perm proposition used in the initial exact-subject formulation. Coverage now uses a computable equivalent for this fixed three-member enumeration: route-list length must equal the required-subject count, every required subject must occur in the route list, and every route must have both evidence flags true. With exactly three enumerated subjects, these conditions reject both omissions and duplicate-subject substitution while allowing any route order. **Accepted:** exact-head full CI passed in [run 51747870571](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/51747870571) for code head `abdc8688fa8350ecf3d2ba24d4623ab2a4ecf6c0`, including whitespace, proof-hole, Lake workspace, full Lean build and executable model inventory.

## Section 18B — operational-content directive-set continuity (25 December 2026)

The integrated compliance predicate now binds operational content to the same joint directive-set identity already required of the five issuers and consultation records. A negative regression rejects otherwise complete content from a different directive set. The identity remains a correlation token, not authentication. **Accepted:** exact-head full CI passed in [run 51747870571](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/51747870571) for code head `abdc8688fa8350ecf3d2ba24d4623ab2a4ecf6c0`, including whitespace, proof-hole, Lake workspace, full Lean build and executable model inventory. Source: `source/section-18b-operational-content-directive-set-identity-2026-12-25.md`.

## Proof elaboration correction — 25 December 2026

The executable inventory now reduces the positive route-coverage fixture by explicit simplification rather than asking Lean to synthesize a generic Decidable instance for the full proposition. The fixed finite subject list and Boolean evidence fold are unfolded directly. The previous run had already passed the remaining route coverage regressions and operational-content simplifications; this was the sole reported failure. Exact-head CI pending.

## Section 18B(2)(d) — typed scene-assistance coverage (25 December 2026)

The s 18B(2)(d) content model now enumerates both responder classes and both recipient classes as four required routes. It rejects missing combinations, duplicate substitutions and routes without specified assistance. It does not add protocols, time limits or service levels absent from the enacted text. **Accepted:** exact-head full CI passed in [run 51747870571](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/51747870571) for code head `abdc8688fa8350ecf3d2ba24d4623ab2a4ecf6c0`, including whitespace, proof-hole, Lake workspace, full Lean build and executable model inventory. Source: `source/section-18b-2-d-scene-assistance-coverage-2026-12-25.md`.

## Executable simplification-set completion — 25 December 2026

The scene-assistance route model introduces a named finite four-pair requirement list. The operational-content and integrated-directive regression simplification sets now unfold that list wherever Section18BSceneAssistanceComplete is reduced. This ensures the positive fixture and all surrounding content tests evaluate the four combinations rather than leaving the required-list constant opaque. Exact-head CI pending.

## Scene-assistance positive-proof correction — 25 December 2026

The first scene-assistance inventory run compiled the model but left the positive four-route fixture's required-pair membership proposition opaque inside the generic List.all simplification. Added a named proof for the concrete four-route fixture that unfolds the required route list before decision, and exposed that proof to the broader operational-content regressions. The negative missing/duplicate/unspecified route cases remain independently tested. Exact-head CI pending.

## Section 18B(2)(h) — risk-assessment service/referral alternative (25 December 2026)

The s 18B(2)(h) model now represents direct further-service provision and referral as separate alternatives. The directive content is complete when the method and complainant focus are specified and at least one outcome route is specified. Regressions accept either route independently and reject neither. **Accepted:** exact-head full CI passed in [run 51747870571](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/51747870571) for code head `abdc8688fa8350ecf3d2ba24d4623ab2a4ecf6c0`, including whitespace, proof-hole, Lake workspace, full Lean build and executable model inventory. Source: `source/section-18b-2-h-risk-assessment-service-alternative-2026-12-25.md`.

## Section 18B(2)(a) — child and older-person class links (25 December 2026)

The s 18B(2)(a) service categories now have class-level definition links for child and older person, in addition to the existing disability link. Child uses the DVA under-18 definition. Older-person qualification remains imported from the Older Persons Act. Positive/negative regressions added. **Accepted:** exact-head full CI passed in [run 51747870571](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/51747870571) for code head `abdc8688fa8350ecf3d2ba24d4623ab2a4ecf6c0`, including whitespace, proof-hole, Lake workspace, full Lean build and executable model inventory. Source: `source/section-18b-2-a-protected-class-definition-links-2026-12-25.md`.

## Section 18B(2)(a)–(b) — class-specific vulnerable-person protection (25 December 2026)

The model now separates service specification from protective handling for each of the three statutory classes. A common policy may satisfy multiple classes if it addresses each; no distinct procedure is invented. Negative regressions cover omission of each protective-handling class. **Accepted:** exact-head full CI passed in [run 51747870571](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/51747870571) for code head `abdc8688fa8350ecf3d2ba24d4623ab2a4ecf6c0`, including whitespace, proof-hole, Lake workspace, full Lean build and executable model inventory. Source: `source/section-18b-2-a-b-vulnerable-protection-coverage-2026-12-25.md`.

## Operational-content fixture migration — 25 December 2026

The class-specific protective-handling refinement was applied to the earlier disability-class fixture first; the main integrated operational-content fixture still contained the former aggregate protectiveMannerForThoseComplainantsSpecified field. That remaining fixture now supplies the three class-specific protective-handling propositions. The legal predicate is unchanged from the preceding increment; this is a verification-fixture migration. Exact-head CI pending.

## Verification fixture declaration-order correction — 25 December 2026

The first child/older-person class-link inventory attempt found that both new link fixtures referenced section18bTestOperationalContent before its declaration. Each class-link fixture now supplies its own explicit vulnerable-service record, avoiding a forward reference while retaining the same six positive class/service conditions. Exact-head CI pending.

## Section 18B(2)(c) — adult service-class boundary (25 December 2026)

The adult service class is linked to the complement of the DVA child class. This is an explicit derived interpretation, not a claim that "adult" is separately defined in s 1. Boundary regressions accept age 18 and exclude age 17. Exact-head full CI pending; independent legal review remains required. Source: `source/section-18b-2-c-adult-service-class-definition-2026-12-25.md`.

## Adult-class exclusion proof correction — 25 December 2026

The first adult-class CI run caught an argument-order error in the theorem excluding a child from the derived adult class. The equivalence yields a proof of not-IsChild from an adult-class assumption; that negation must be applied to the child proof. The theorem now applies the two propositions in the correct order. Exact-head CI pending.

## Section 18B(2)(e) — complaint-subject definition links (25 December 2026)

The public-education complaint routes now include exact class-definition links for functionaries, SAPS members and peace officers. The classes remain separately named without an assumption of mutual exclusivity. Positive and negative regressions added. **Accepted:** exact-head full CI passed in [run 51747870571](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/51747870571) for code head `abdc8688fa8350ecf3d2ba24d4623ab2a4ecf6c0`, including whitespace, proof-hole, Lake workspace, full Lean build and executable model inventory. Source: `source/section-18b-2-e-complaint-subject-definition-links-2026-12-25.md`.

## Section 18B(2)(d) — affected-child recipient boundary (25 December 2026)

The scene-assistance model now requires the affected-child class to match the DVA child boundary and a separate affectedness fact. Tests cover under-18, age 18 and missing affectedness. The model does not invent a closed affectedness definition. **Accepted:** exact-head full CI passed in [run 51747870571](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/51747870571) for code head `abdc8688fa8350ecf3d2ba24d4623ab2a4ecf6c0`, including whitespace, proof-hole, Lake workspace, full Lean build and executable model inventory. Source: `source/section-18b-2-d-affected-child-recipient-definition-2026-12-25.md`.

## Section 18B statutory-content tranche — accepted increments (25 December 2026)

The following statutory-content increments have passed exact-head full CI, including the Lean build, proof-hole/workspace checks and executable model inventory:

| Provision | Accepted formalisation | CI |
|---|---|---|
| s 18B(2)(e) | Typed complaint-institution coverage for functionaries, SAPS members and peace officers | [51695444869](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/51695444869) |
| s 18B(2)(d) | Four responder/recipient scene-assistance routes | [51696027034](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/51696027034) |
| s 18B(2)(h) | Direct further-services provision or referral alternative | [51696274723](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/51696274723) |
| ss 18B(2)(a)–(b) | Child, disability and older-person service classes plus class-specific protective handling | [51696985632](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/51696985632) |
| s 18B(2)(c) | Adult service class derived from the DVA child boundary | [51697393425](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/51697393425) |
| s 18B(2)(e) | Complaint-subject labels linked to functionary, SAPS-member and peace-officer definitions | [51697574325](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/51697574325) |
| s 18B(2)(d) | Affected-child class linked to the child boundary plus an explicit affectedness input | [51697992305](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/51697992305) |

The operational-content record is also bound to the same joint directive-set identity as the five departmental issuers and consultation evidence, accepted with run 51695444869.

**U-003 remains open.** These are formalised statutory minima and internal evidence-continuity rules. They do not establish that final directives were issued, consulted upon, published in the Gazette, submitted to Parliament before taking effect, or amended/withdrawn. The actual instruments and external evidence remain required closure evidence.

## Section 18B(2)(e) — registered functionary-obligation coverage (25 December 2026)

The public-education structure now carries the current Whole-Act catalogue's functionary-duty anchors and requires exact coverage of that register. The present register has s 2A(2) as its functionary-duty row. The broader statutory requirement remains separate because the catalogue is not exhaustive. **Accepted:** exact-head full CI passed in [run 51747870571](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/51747870571) for code head `abdc8688fa8350ecf3d2ba24d4623ab2a4ecf6c0`, including whitespace, proof-hole, Lake workspace, full Lean build and executable model inventory. Source: `source/section-18b-2-e-functionary-obligation-coverage-2026-12-25.md`.

## Section 18B(2)(e) — section 2A(2) functionary-duty components (25 December 2026)

The public-education model now enumerates nine mandatory components of the section 2A(2) functionary route and maps each to Section2AReportFacts. Section2ACompliant entails each component. The discretionary further-services limb is not misclassified as mandatory. Exact-head full CI pending; Whole-Act catalogue completeness remains open. Source: `source/section-18b-2-e-functionary-duty-components-2026-12-25.md`.

## Section 18B(2)(e) functionary-duty proof correction — 25 December 2026

The first exact-head build of the new Section18BFunctionaryDuty-to-Section2AReport link succeeded, but the executable model inventory exposed a theorem proof that did not project the nine conjuncts of Section2ACompliant into the duty-specific goals. The proof now destructures the established statutory conjunction once and discharges each constructor case from its corresponding fact. No duty has been added or removed; the optional further-services limb remains outside the mandatory list. **Accepted:** exact-head full CI passed in [run 51747870571](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/51747870571) for code head `abdc8688fa8350ecf3d2ba24d4623ab2a4ecf6c0`, including whitespace, proof-hole, Lake workspace, full Lean build and executable model inventory.

## Section 18B(2)(f)–(g) — accredited-shelter service-scope coverage (25 December 2026)

Replaced the opaque shelter-governance propositions with typed service-scope, service-standard and minimum-condition records. Every identified service scope requires at least one specified standard and one specified minimum condition, with no orphan records. Designation remains independent. No substantive service criteria or accreditation thresholds are invented. Positive and negative regressions added. **Accepted:** exact-head full CI passed in [run 51747870571](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/51747870571) for code head `abdc8688fa8350ecf3d2ba24d4623ab2a4ecf6c0`, including whitespace, proof-hole, Lake workspace, full Lean build and executable model inventory. Source: `source/section-18b-2-f-g-shelter-service-scope-coverage-2026-12-25.md`.

## Section 18B shelter/duty inventory regression repair — 25 December 2026

The first shelter-scope CI attempt exposed two verification-fixture issues, not a defect in the shelter predicates: the newly expanded positive shelter test retained the tail of the replaced aggregate test's old proof script, and the functionary-duty fixture theorem used `rfl` where list coverage required unfolding the inventory definition. The orphaned proof tail is removed and the duty-coverage theorem now unfolds the exact required list. The substantive model and regression cases are unchanged. **Accepted:** exact-head full CI passed in [run 51747870571](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/51747870571) for code head `abdc8688fa8350ecf3d2ba24d4623ab2a4ecf6c0`, including whitespace, proof-hole, Lake workspace, full Lean build and executable model inventory.

## Section 18B shelter proof projection refinement — 25 December 2026

The next executable-inventory run isolated the remaining shelter proof issue: the service-scope predicates were not being reduced by the broad integrated `simp` calls. A named, independently proved shelter-governance theorem now discharges the concrete service-scope fixture by computation and is registered as a simplification theorem for the integrated directive tests. The direct shelter negative tests continue to unfold the predicates and test missing/orphaned requirements. **Accepted:** exact-head full CI passed in [run 51747870571](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/51747870571) for code head `abdc8688fa8350ecf3d2ba24d4623ab2a4ecf6c0`, including whitespace, proof-hole, Lake workspace, full Lean build and executable model inventory.

## Section 18B shelter literal-fixture simp correction — 25 December 2026

The inventory expands the operational-content fixture to a literal shelter-governance record before simplification, so a simp theorem stated only for the fixture projection did not match the residual goal. The regression now proves and registers the exact literal record as a simp theorem, then derives the projection theorem from it. This preserves the model and makes the integrated proof's reduction path explicit. **Accepted:** exact-head full CI passed in [run 51747870571](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/51747870571) for code head `abdc8688fa8350ecf3d2ba24d4623ab2a4ecf6c0`, including whitespace, proof-hole, Lake workspace, full Lean build and executable model inventory.

## Section 18B(2)(e) — registered SAPS duty coverage (25 December 2026)

Public education now requires exact coverage of the six SAPS-member duty anchors currently registered in WholeAct: ss 2(a)–(c), 3A(2), 4A(7)/(10), 8(4), 8(5)–(6), and 9(2)–(3). Positive, omission and duplication regressions added. This is register-relative, not a claim of exhaustive SAPS-duty semantics. **Accepted:** exact-head full CI passed in [run 51747870571](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/51747870571) for code head `abdc8688fa8350ecf3d2ba24d4623ab2a4ecf6c0`, including whitespace, proof-hole, Lake workspace, full Lean build and executable model inventory. Source: `source/section-18b-2-e-saps-obligation-coverage-2026-12-25.md`.

## Section 18B shelter simplifier declaration-order correction — 25 December 2026

The literal shelter-governance simp theorem was correct but declared after the integrated operational-content example that needed it. Lean processes declarations sequentially, so it was unavailable to that earlier proof. The theorem and its projection lemma are now placed immediately after the fixture and before the integrated inventory examples. No predicates or tests were weakened. **Accepted:** exact-head full CI passed in [run 51747870571](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/51747870571) for code head `abdc8688fa8350ecf3d2ba24d4623ab2a4ecf6c0`, including whitespace, proof-hole, Lake workspace, full Lean build and executable model inventory.

## Section 18B integrated proof projection completion — 25 December 2026

The latest inventory identified two further proof-maintenance points: the literal shelter fixture theorem needed to be explicitly supplied to the integrated simplifier after record reduction, and the public-education projection theorem still exposed the pre-SAPS-coverage conjunction. The integrated simp calls now include the exact literal shelter theorem, and the projection theorem includes the new SAPS duty coverage conjunct. No statutory predicate was relaxed. **Accepted:** exact-head full CI passed in [run 51747870571](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/51747870571) for code head `abdc8688fa8350ecf3d2ba24d4623ab2a4ecf6c0`, including whitespace, proof-hole, Lake workspace, full Lean build and executable model inventory.

## Section 18B shelter fixture comment cleanup — 25 December 2026

The declaration move left behind the old documentation comment at the former theorem location. It is removed so the risk-assessment regression comment attaches to its example normally. This is a syntax/documentation cleanup only. **Accepted:** exact-head full CI passed in [run 51747870571](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/51747870571) for code head `abdc8688fa8350ecf3d2ba24d4623ab2a4ecf6c0`, including whitespace, proof-hole, Lake workspace, full Lean build and executable model inventory.

## Acceptance update — section 18B(2)(e), (f)–(g) (25 December 2026)

The SAPS registered-duty coverage and accredited-shelter service-scope model passed the full Lean build, executable model inventory, proof-hole checks and workspace checks at exact head `b411ce4b8a91927aa9070852107365b5c223d246`. CI: https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/51701502455. The Whole-Act SAPS duty list remains register-relative; shelter records establish content coverage only, not actual accreditation or service adequacy.

## Section 18B(3) — disciplinary actor coverage (25 December 2026)

Replaced the two opaque disciplinary propositions with a typed route inventory requiring both the functionary and person labels. The labels are not asserted to be mutually exclusive; distinct sanctions or procedures are not imposed. Omission, duplication and unspecified-step regressions added. **Accepted:** exact-head full CI passed in [run 51747870571](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/51747870571) for code head `abdc8688fa8350ecf3d2ba24d4623ab2a4ecf6c0`, including whitespace, proof-hole, Lake workspace, full Lean build and executable model inventory. Source: `source/section-18b-3-disciplinary-actor-coverage-2026-12-25.md`.

## Section 18B(3) discipline record-shape correction — 25 December 2026

The first disciplinary-route CI run exposed a record-shape omission: the operational-content field still referenced the former `Section18BDiscipline` record, while the new completeness predicate accepted a bare route list. The model now retains a typed `Section18BDiscipline` wrapper containing the route list, and the direct regression fixtures use that same record shape. This preserves the intended semantics and resolves downstream record-update typing. **Accepted:** exact-head full CI passed in [run 51747870571](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/51747870571) for code head `abdc8688fa8350ecf3d2ba24d4623ab2a4ecf6c0`, including whitespace, proof-hole, Lake workspace, full Lean build and executable model inventory.

## Section 18B(3) disciplinary route proof migration — 25 December 2026

The route-record wrapper is now in place. The first follow-up inventory identified residual verification fixtures from the former two-field structure and a finite-list membership goal not reduced by the prior simp set. The full-directive negative fixture now supplies the typed functionary/person routes; integrated proof lists explicitly unfold the required actor-class inventory, and the positive route proof evaluates the finite record. No disciplinary requirement was removed. **Accepted:** exact-head full CI passed in [run 51747870571](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/51747870571) for code head `abdc8688fa8350ecf3d2ba24d4623ab2a4ecf6c0`, including whitespace, proof-hole, Lake workspace, full Lean build and executable model inventory.

## Section 18B(1) — directive subject-matter and purpose boundary (25 December 2026)

The integrated directive model now requires four cumulative s 18B(1) components: reasonable necessity/expediency, for functionaries or other relevant persons, concerning their dealing with domestic-violence incidents, and directed to achieving the Act's objects. The purpose record must share the joint directive-set identity already used for issuance, consultation and operational content. Open-textured assessments remain explicit inputs. Positive/negative regressions cover missing limbs and mismatched directive-set identity. **Accepted:** exact-head full CI passed in [run 51747870571](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/51747870571) for code head `abdc8688fa8350ecf3d2ba24d4623ab2a4ecf6c0`, including whitespace, proof-hole, Lake workspace, full Lean build and executable model inventory. Source: `source/section-18b-1-directive-purpose-boundary-2026-12-25.md`.


## Section 18B(3) discipline proof-script repair — 25 December 2026

The rerun of the earlier discipline-fixture commit identified the precise remaining Lean error: the positive finite-route proof's `simp` already discharged the goal, leaving a trailing `decide` with no goals. The redundant tactic is removed. This is a proof-script correction only; the two actor labels and adequate-steps requirements are unchanged. The subsequent section 18B(1) purpose-boundary increment is independently committed and awaits exact-head verification.


## Section 18B(1) purpose-model declaration-boundary repair — 25 December 2026

The first purpose-boundary CI run found that the source replacement had left the superseded integrated-compliance declaration appended after the new theorem set. The Lean parser therefore encountered duplicate declarations. The obsolete tail is removed; the new purpose-bearing record and its integrated identity link remain the sole declarations. This is a structural source repair, not a change to statutory meaning. The separate discipline proof's redundant tactic has also been removed. **Accepted:** exact-head full CI passed in [run 51747870571](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/51747870571) for code head `abdc8688fa8350ecf3d2ba24d4623ab2a4ecf6c0`, including whitespace, proof-hole, Lake workspace, full Lean build and executable model inventory.

## Section 18B(1) and (3) — accepted formalisation increments (25 December 2026)

- **s 18B(1) purpose boundary:** four cumulative statutory scope/purpose components are represented and linked to the same joint directive-set identity as issuer, consultation and operational-content evidence.
- **s 18B(3) disciplinary actor coverage:** typed routes require both the functionary and person labels, with adequate disciplinary steps specified for each. The labels are not assumed mutually exclusive; no unexpressed sanctions or procedures are invented.

Both increments passed exact-head full CI [run 51747169571](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/51747169571) at code head `f571bc586dcd8b828f8ae839b2cddcccc3fc367f`, including the full Lean build and executable model inventory. The purpose/adequacy standards remain open-textured legal evaluations. External evidence of actual directives and their operation remains outstanding under U-003.

## Section 18A(3) — defined clerk disciplinary class (25 December 2026)

The s 18A(3) disciplinary class is now linked by exact equivalence to the DVA's defined clerk-of-the-court predicate, including the qualifying assistant-clerk alternative. The class link is distinct from any finding that a clerk failed to comply. No sanction or disciplinary procedure is invented; adequacy remains an open-textured statutory evaluation. Positive and negative regressions added. **Accepted:** exact-head full CI passed in [run 51747870571](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/51747870571) for code head `abdc8688fa8350ecf3d2ba24d4623ab2a4ecf6c0`, including whitespace, proof-hole, Lake workspace, full Lean build and executable model inventory. Source: `source/section-18a-3-defined-clerk-discipline-class-2026-12-25.md`.

## Section 18A(3) assistant-clerk regression correction — 25 December 2026

The initial class-link tranche included a malformed extra negative example that asserted the valid statutory clerk-class predicate was invalid. That assertion was logically false and has been removed. It is replaced with a direct positive boundary test for the assistant-clerk alternative in the DVA definition. The substantive class-equivalence model and the genuine negative test against an empty class definition are unchanged. **Accepted:** exact-head full CI passed in [run 51747870571](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/51747870571) for code head `abdc8688fa8350ecf3d2ba24d4623ab2a4ecf6c0`, including whitespace, proof-hole, Lake workspace, full Lean build and executable model inventory.

## Section 18A(3) — defined clerk disciplinary class acceptance (25 December 2026)

The s 18A(3) disciplinary class is linked by exact equivalence to the DVA's defined clerk-of-the-court predicate, including the qualifying assistant-clerk alternative. The class link is distinct from any finding that a clerk failed to comply. No sanction or disciplinary procedure is invented; adequacy remains an open-textured statutory evaluation. Positive/negative regressions passed exact-head full CI [run 51747870571](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/51747870571), code head `abdc8688fa8350ecf3d2ba24d4623ab2a4ecf6c0`. Source: `source/section-18a-3-defined-clerk-discipline-class-2026-12-25.md`.

## Section 18A(4) — amendment/withdrawal procedure (25 December 2026)

The model now requires any actual amendment or withdrawal event to follow the original s 18A issuance route: Director-General issuance, Gazette publication, Ministerial submission to Parliament, and submission before taking effect. Officeholder identity may change; the procedural sequence is compared. A no-change path is explicit. Positive/negative regressions cover pre-effect submission and missing change evidence. Exact-head full CI passed at code head `1dbccb481849e01c9ba4af7944a64ec79c43046e` ([run 51775598641](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/51775598641)). The construction of "in like manner" remains subject to independent legal review. Source: `source/section-18a-4-amendment-withdrawal-like-manner-2026-12-25.md`.

## Section 18A(4) change-kind refinement (25 December 2026)

The change-event model now distinguishes the two statutory alternatives with a dedicated `Section18AChangeKind` inductive type (`amendment` or `withdrawal`) rather than an uninformative Boolean. Both routes have positive examples and share the same like-manner procedure checks. Exact-head full CI pending.

## Section 18A(3) — R.3282 disciplinary implementation link (25 December 2026)

The Act-level clerk disciplinary safeguard is linked to the R.3282 directive 9 clerk route, including the DVA-defined clerk qualification, misconduct consequence, Public Service Regulations/Resolution 2 framework and same-instrument identity. An explicit adequacy assessment remains required; misconduct classification alone is not assumed adequate. Positive/negative regressions cover instrument mismatch and missing adequacy assessment. Exact-head full CI pending. Source: `source/section-18a-3-r3282-clerk-discipline-link-2026-12-25.md`.

## Section 18B(2)(e) — public communication about the Act (25 December 2026)

The public-education model now requires both explanation of the Act's provisions and public communication about the Act as distinct mandatory content. No channel, frequency, language or campaign format is invented. Positive/negative regression and projection added. Exact-head full CI pending. Source: `source/section-18b-2-e-public-communication-2026-12-25.md`.


## Section 18A(3) R.3282 disciplinary proof projection correction (25 December 2026)

The first integrated R.3282 implementation build found a projection mismatch: the consequence theorem returns both the misconduct finding and the disciplinary-framework application, while the regression asked only for the misconduct component. The verification now explicitly projects the first conjunct. The model's consequence predicate and statutory content are unchanged. Exact-head full CI pending.

## Section 18A(3)–(4) acceptance — R.3282 discipline and change procedure (25 December 2026)

The R.3282 directive 9 clerk disciplinary route is linked to the Act-level s 18A(3) safeguard, the DVA-defined clerk class, the misconduct consequence and the Public Service Regulations/Resolution 2 framework. Same-instrument identity and an explicit adequacy assessment are required. Section 18A(4) amendment and withdrawal events are distinguished by a typed change-kind and must follow the original Director-General/Gazette/Ministerial parliamentary-submission sequence. Exact-head full CI [run 51749402272](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/51749402272) passed for code head `667c7574a745f8b5d450c9fb2b09c4bacc14264b`. Independent legal review of the "in like manner" construction and adequacy of directive 9 remains open.

## Section 18B(2)(e) public communication acceptance (25 December 2026)

Public education now requires explanation of the Act's provisions and public communication about the Act as distinct mandatory content. Exact-head full CI [run 51749484781](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/51749484781) passed for code head `71a57a7eda3cecdcbf4ba45c6a8c252c8a5c04b4`. Communication channels, frequency and campaign formats remain unspecified unless supplied by authoritative directives.

## Section 18B(2)(f)–(g) — designated shelter identity linkage (25 December 2026)

Service scopes now carry a shelter identity and must belong to the directive's designated-accredited-shelter class. Standards and minimum conditions are keyed to the same shelter/scope pair; cross-shelter substitution is rejected. Accreditation criteria remain an external qualification input, and no real-world accreditation or adequacy is inferred. Positive/negative regressions added. Exact-head full CI pending. Source: `source/section-18b-2-f-g-shelter-designated-identity-link-2026-12-25.md`.


## Section 18B shelter identity proof projection correction (25 December 2026)

The new shelter governance predicate adds a designated-class membership conjunct between designation and the standards/minimum-condition predicates. The positive literal fixture proof now explicitly discharges that membership proposition before the two service-record predicates. This is a proof-shape correction; the service/shelter identity requirements are unchanged. Exact-head full CI pending.

## Section 18B shelter coverage predicate refinement (25 December 2026)

The first identity-linked implementation used proposition-level list membership inside Boolean list folds; Lean could not synthesize the required decidability for the record expressions. The coverage predicates now use explicit Boolean pairwise identity comparisons using Nat equality with List.any/List.all. The substantive contract is unchanged: every standard and minimum-condition record must correspond to a declared shelter/scope pair, and every declared pair must have at least one record of each kind. Additional regressions reject cross-shelter substitution and orphan standards, alongside the existing missing-record, mismatched-scope, unspecified-content and non-designated-shelter cases. Exact-head full CI pending.

## Section 17(1)(a) — typed s 7 order-term and breach-event continuity (25 December 2026)

The s 17(1)(a) offence route now uses a typed `Section7OrderTermRecord` and separately identified `Section7OrderBreachEvent`. The term-source enum distinguishes s 7(1), (2), (3), (4), (4A), (5), (6) and (7)(b); s 7(7)(a) is correctly excluded as a no-refusal rule. The issued order, included term, respondent, alleged breach-event identity and actual conduct-to-term finding must correlate. Positive regressions include both a s 7(1) prohibition and a s 7(2) additional-condition/recommendation term. Negative cases reject missing issuance/inclusion and mismatched order, term, respondent, event identity or contravention finding. Underlying term validity remains governed by the separate s 7 rules; common-law fault, evidential admissibility, proof standards and defences remain open. **Accepted:** exact-head full CI [51756903424](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/51756903424) passed for code head `a39f3ab9f60f690b592b49c4ef4674d3051ec87a`, including the full Lean build and executable model inventory. Source: `source/section-17-1-a-typed-order-term-breach-event-link-2026-12-25.md`.

## Section 17(1)(b)–(c) — identified publication and court-direction breach events (25 December 2026)

The s 17(1)(b) model now uses `Section17IdentityPublicationEvent`, binding the alleged event, publication identity and affected party to the versioned s 11 publication facts. It also requires the generic offence facts to agree with the event on identity-revealing capacity and actual occurrence. The s 17(1)(c) model now uses `Section17CourtDirectionBreachEvent`, binding the alleged breach event to the same issued direction and court, and correlating actual non-compliance with the offence facts. The pre-/post-14-April-2023 direction-scope boundary and DVA court qualification remain intact. Positive and negative regressions cover event, publication, party, direction and court mismatches, non-occurrence, unissued directions and absent non-compliance. **Accepted:** exact-head full CI [51757811280](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/51757811280) passed for code head `b37b158c61ca6e03894da110fb2c7706f62826b2`, including the full Lean build and executable model inventory. Common-law fault, evidential admissibility, proof standards and defences remain open. Source: `source/section-17-1-b-c-identified-publication-and-direction-events-2026-12-25.md`.


## 25 December 2026 — elder-abuse incorporated definition

The DVA s 1 elder-abuse definition is now modelled as one parent incorporating Older Persons Act s 30(2): conduct or omission, expected-trust relationship, and harm/distress OR likely harm/distress. The separate DVA domestic-relationship condition and current OPA older-person age thresholds are preserved. The older-person identity is linked to the incident target. Regressions cover trust, harm, domestic relationship, age and identity mismatch. The 2025 OPA s 1 and s 30(3) amendments remain uncommenced and are not silently imported. Source: `source/b1-primary-source-reconciliation-section-1-elder-abuse-2026-12-25.md`. Exact-head CI pending.


## 25 December 2026 — educator and electronic-communication B1 definitions

Validated the educator definition as one unnumbered parent with no paragraph children; its activity OR, listed institution classes and exclusive-extracurricular inclusion are recorded. Validated the electronic-communication definition as one unnumbered parent and corrected the closed payload type: the statutory “in any form” / “includes without limitation” wording now has an open additional-representation constructor with positive/negative regressions. The disclosure-by-qualifying-service proposition remains a separate condition; event/service/provider identity linkage remains open. Sources: `source/b1-primary-source-reconciliation-section-1-educator-2026-12-25.md` and `source/b1-primary-source-reconciliation-section-1-electronic-communication-2026-12-25.md`. Exact-head CI pending.


## 25 December 2026 — expanded B1 definition reconciliation

The B1 source hierarchy and model work has advanced across economic abuse, elder abuse, educator, electronic communication and its four ECA infrastructure terms, emergency monetary relief, exposing a child, harassment, sexual harassment, spiritual abuse, emotional/verbal/psychological abuse and functionary. The source notes under `source/b1-primary-source-reconciliation-section-1-*.md` record the precise parent/child structures and distinguish validated source units from open element-level work.

Substantive model corrections include: non-exhaustive additional-conduct routes for economic abuse, electronic payloads and emergency monetary losses; Older Persons Act s 30(2) element decomposition; beneficiary age gates for emergency maintenance; child exposure's three alternatives and same-target identity; harassment entry/property-interest alternatives; sexual harassment's four independent routes and respondent/complainant identity; and spiritual abuse's typed constitutional-freedom alternatives and actor/target identity. The residual paragraph (j) correction and economic-abuse open route have already passed full CI in runs 51766164181 and 51766279832 respectively.

The current combined code head is `31970306031d3bcffc6f8839b4a9d4382f65623f`; full Lean build and executable inventory are pending in [run 51770442140](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/51770442140). No acceptance is claimed for that combined head yet.


## 25 December 2026 — section 1 economic-abuse identity regression repair

Exact-head CI on the B1 register update compiled all Lean modules but the executable model inventory rejected one positive incident-composition fixture. The fixture supplied economic-abuse evidence for complainant `7001` while classifying the incident target as `3`. The invariant was correct; the fixture was wrong. Updated the positive target to `7001` and retained the negative different-target regression. No statutory predicate changed. Repair commit `49e3a28d515a0e34c473d4416c15623b97edd744`; exact-head full CI [51771472149](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/51771472149) pending. Source note: `source/section-1-economic-abuse-identity-regression-correction-2026-12-25.md`.


## 25 December 2026 — respondent / third-party actor definition composition

Identified a missing cross-definition join: respondent third-party use and third-party actor qualification were separately modelled, but not bound to the same respondent and complainant in one composite predicate. Added `RespondentThirdPartyAttributionLink` / `RespondentThirdPartyAttributionLinked`, requiring the respondent's third-party-use limb, same respondent identity, same complainant identity, the evidence-backed respondent relationship and the existing outsider-linked attribution. Added extraction theorems and negative regressions for respondent and complainant mismatch. Existing statutory disjunctions remain intact. Source: `source/section-1-respondent-third-party-attribution-identity-link-2026-12-25.md`. Code commits `cae9497c5ae992c9627dbb80697243254c1c146e` and `b643be97380194894dcf163edf33918298aabffa`; exact-head CI [51771627188](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/51771627188) running, acceptance pending.


## 25 December 2026 — economic-abuse fixture qualification follow-up

The first repair aligned the incident target with the evidence complainant, but a subsequent exact-head inventory showed the positive fixture still used the open residual route's default false evidence flag. Both composition fixtures now explicitly set `otherConductFallsWithinEconomicAbuseMeaning := True`, so the positive case qualifies and the negative case isolates only the different-target failure. No production predicate changed. Follow-up commit `b4ede34d4ce6c381027f57fd10e7ee61c94e3a58`; exact-head full CI [51771789884](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/51771789884) queued, acceptance pending. Updated source note: `source/section-1-economic-abuse-identity-regression-correction-2026-12-25.md`.


## 25 December 2026 — section 1 B1 source-unit reconciliation: respondent, third-party actor, weapon and s 1(2)

Reconciled 15 remaining section 1 source-unit rows in both B1 registers against the existing exact Gazette collations. The updated rows distinguish cumulative from alternative structure for the public-health-official definition, respondent routes, third-party actor conditions and conduct alternatives, and weapon classes. The s 1(2) parent and paragraphs (a)–(c) are recorded as sibling operative units; (a) and (b) are source-reconciled only, while (c) is linked to the respondent/third-party identity composition. See source/section-1-respondent-third-party-attribution-identity-link-2026-12-25.md and the two B1 registers. Code head c71f72ac834256b451846183d72eaec548761004 passed the full Lean module build; executable model inventory is running in [51772188889](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/51772188889). Acceptance remains pending.


## 25 December 2026 — section 1(2)(a)–(b) semantic coverage confirmed

A cross-check of the B1 source-unit rows against the existing Lean implementation found that s 1(2)(a) and (b) were already formally represented; the preceding progress note incorrectly described them as still awaiting semantic formalisation. The rows now point to `Section1ThirdPartyHarassmentRemedyFacts` / `Section1ThirdPartyHarassmentRemedyAvailable` and `Section1ConcurrentApplicationFacts` / `Section1ConcurrentApplicationRouteAvailable`, respectively. Existing positive/negative regressions cover the paragraph (a) conditions, missing s 4 application and non-simultaneous filing. The PHA merits test remains an external input; the PHA is not formalised wholesale. Source: `source/section-1-third-party-remedy-and-concurrent-application.md`. The earlier status statement is superseded.


## 25 December 2026 — exact-head acceptance: section 1 B1 and respondent attribution

Exact-head full CI [51772188889](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/51772188889) passed for code head `c71f72ac834256b451846183d72eaec548761004`: whitespace, proof-hole/admitted-proof scan, Lake workspace resolution, full Lean build and executable model inventory. Accepted code changes include the corrected economic-abuse identity fixture and the composite respondent/third-party attribution link with respondent/complainant mismatch regressions. The B1 nested-source and locator ledgers also reconcile 15 section 1 units and point s 1(2)(a)–(b) to their existing semantics; these register changes are documentation-only commits after the accepted code head. Source records: `source/section-1-economic-abuse-identity-regression-correction-2026-12-25.md`; `source/section-1-respondent-third-party-attribution-identity-link-2026-12-25.md`.


## 25 December 2026 — combined B1 code acceptance and register reconciliation

The combined code head `67a95ffc0d7e9756c59c4a2662b14e9f371fbbaf` passed the pinned Lean build, proof-hole/whitespace checks and executable model inventory in [run 51771861073](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/51771861073). The B1 nested source-unit register was reconciled to 678 unique IDs after removing 57 provisional duplicate rows; the locator ledger contains 663 rows. This acceptance covers the current code head only, not independent legal review or closure of remaining source, commencement, external-instrument and cross-reference work.


## 25 December 2026 — section 6A B1 hierarchy and administrator-duty correction

Reconciled the 19 labelled s 6A source units against Act 14/2021 s 12, GG 45824, printed folios 42–44. Both B1 registers now record the subsection and paragraph hierarchy, all ten s 6A(3) directive subjects, and the corresponding Repository.lean anchors. Corrected a provisional hierarchy error: s 6A(3)(i), document capture, is a sibling of (h), secure retention/subsequent production—not a child of (h). The Lean subject inventory already had these as separate subjects.

The source-to-semantics audit also found that Section6AAdministratorAppointmentCompliant only checked the fit-and-proper criteria if an appointment had occurred; it did not require the Director-General to appoint/designate anyone. The predicate now requires actual appointment/designation plus fit/proper status and due regard to all four statutory criteria. Added negative regression: a commenced implementation cannot pass without an administrator appointment. Code commits: b54d390b4ea43c6f0dd7fd8656c492a549ec437c and cf3a768d44fa53b051d4ca33e8e7562b67d5df87. Full Lean build passed; executable inventory is running in [51772689590](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/51772689590). Source: source/b1-primary-source-reconciliation-section-6a-2026-12-25.md. The section remains dormant pending express commencement; this does not establish any actual appointment or directive issuance.


## 25 December 2026 — exact-head acceptance: section 6A appointment duty

Exact-head full CI [51772689590](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/51772689590) passed for code head cf3a768d44fa53b051d4ca33e8e7562b67d5df87. The full Lean build and executable model inventory passed, along with whitespace, proof-hole and Lake checks. The accepted change requires actual administrator appointment/designation in a commenced s 6A implementation and rejects a missing appointment. The section remains uncommenced; the implementation remains dormant in the current evidence snapshot. B1 source hierarchy correction and register updates are recorded in source/b1-primary-source-reconciliation-section-6a-2026-12-25.md.

## 25 December 2026 — sections 10–14 B1 register audit

Cross-checked the existing section 10–14 primary-source reconciliation notes against both B1 registers. The locator ledger contains no unassessed/provisional rows for these sections. Added the missing unnumbered s 14 operative sentence to the nested-source register as DVA:s-14:L1849:entitlement, separate from the component heading. The 589 labelled-candidate count is unchanged because this is an unnumbered operative unit. The existing B1 source notes for sections 10–14 remain bounded source/hierarchy reconciliations, not B2 semantic closure; the crosswalk still identifies outstanding B2 semantic work for s 10 and adjacent sections.


## 25 December 2026 — section 10 procedural version selector correction

The B2 review of AR-062–065 found that the versioned s 10 opposition and merits models used a field named conductDate to select the pre-/post-14-April-2023 rule. This tied the applicable variation/set-aside procedure to the date of the underlying domestic-violence incident. Both models now use applicationDate, and the Verification examples now test the s 10 application-date boundary. This is a material semantic correction. Pending proceedings that straddle commencement—especially an opposition step after commencement in an application filed before commencement—remain an explicit transitional-law review issue; the source wording alone is not used to silently resolve it. Code commits bf0af10f8a27dcdb1e735ec4cd869afe9d675067 and e7bbd311ab6a032817650e2cd4126aabd34b1762. Exact-head CI [51773109284](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/51773109284) queued; acceptance pending. Source notes: source/section-10-versioned-formalisation-2026-12-23.md and source/section-10-1b-opposition-notice-destinations-2026-12-23.md.


## 25 December 2026 — U-003 external directive evidence refresh

Updated the section 18B five-issuer evidence matrix from current official records. DBE's 2024/25 Annual Report (printed p. 27) says the DG approved draft directives; this is not final issuance, Gazette publication or parliamentary submission. National Assembly Internal Question Paper No. 11 of 2026 (27 March 2026) records questions NW2083E to C&DT and NW2084E to Health asking whether s 18B directives and s 19A(1)(b) reports were tabled; the paper contains questions, not answers. The Justice Minister's 6 December 2025 reference to NPA Part 28 is expressly not counted as an s 18B departmental directive. Updated U-003 and the five-department status note. U-003 remains critical/open; no blanket non-compliance finding is made. Source: source/u-003-section-18b-external-directive-evidence-update-2026-12-25.md.


## 25 December 2026 — exact-head acceptance: section 10 application-date version selector

Exact-head full CI [51773324420](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/51773324420) passed for code head 75efba06e1fe647800b14bf6725e143d952c71d6. The full Lean build and executable model inventory passed, along with whitespace, proof-hole and Lake checks. Both s 10 versioned predicates now use applicationDate rather than conductDate. The first run exposed an unrelated s 17 fixture accidentally renamed by the broad replacement; that reference was restored before the accepted run. The legal treatment of s 10 applications pending across 14 April 2023 remains unresolved and explicitly open.
