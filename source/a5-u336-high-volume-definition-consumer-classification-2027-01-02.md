# A5 U-336 — high-volume complainant, respondent, court and protection-order classification

**Date:** 2 January 2027  
**Status:** STAGED — source-first occurrence reconciliation and exact-head CI remain outstanding  
**Parent register:** `source/a5-remaining-29-term-occurrence-closure-register-2027-01-02.md`

## Scope and denominator discipline

This batch targets four high-volume candidate terms: complainant, respondent, court and protection order. The secondary comparison-text index reports 210, 108, 196 and 83 raw exact-string hits respectively. **These are not accepted denominators.** They include arrangement/headings, definition text, repeated statutory references and possible non-operative hits. No 210/108/196/83 closure claim is made.

The purpose of this tranche is to consolidate the already-existing source-backed definition models and provision-specific consumer links, expose gaps requiring source-first disposition, and prevent lexical hits from being mistaken for operative uses.

## 1. Complainant

**Current model:** `DVAActOnly/Complainant.lean`, with source mapping in `DVAActOnly/ComplainantSourceUnits.lean`.

**Definition semantics already represented:**
- direct complainant: person subjected, or allegedly subjected, to an act of domestic violence; same complainant/respondent identities; DVA domestic-relationship qualification; and DVA domestic-violence qualification;
- child-in-care extension: child under 18 and in the care of a qualifying primary complainant; the child is the complainant identity for the extension, while the relationship and alleged-act evidence remain tied to the primary complainant.

**Existing provision-level consumer map (not yet an exhaustive literal-hit list):**
- ss 2–3: assistance, information, arrest and complainant support;
- s 4: direct, representative/on-behalf and child-in-care application routes, lodgement and court links;
- s 4A: joint-residence monitoring application/notice routes;
- ss 5–6: interim/final order evidence and complainant/respondent identity continuity;
- s 5B: electronic-service-provider direction and disclosure routes;
- s 5C: existing/reciprocal applications between same parties;
- s 7: prohibition, shared-residence, address, child and other order terms;
- ss 8, 10, 12 and 13: warrant, variation, territorial connection and service/fees;
- s 18: prosecution/offence-victim safeguard;
- ss 11, 18B and 19: attendance/support-person class, directive subject-matter class and recipient category respectively; these are not all individual complainant-identity consumers.

Primary supporting audit: `source/a5-complainant-operative-consumer-audit-2026-12-29.md`. This audit itself records that its remaining source-first B1 nested-unit reconciliation and exhaustive per-occurrence verification were not closed. Do not mark complainant closed from the module search alone.

## 2. Respondent

**Current model:** `DVAActOnly/RespondentAttribution.lean`; source mapping in `DVAActOnly/RespondentSourceUnits.lean`; downstream typed links include `RespondentComplainantLink.lean`, `RespondentDomesticViolenceEvidenceLink.lean`, `Section12RespondentLink.lean`, `ThirdPartyDeeming.lean` and section-specific order/service modules.

**Definition semantics already represented:**
- shared DVA domestic-relationship gateway for the complainant/respondent pair;
- direct commission/alleged commission OR use/alleged use of a qualifying third-party actor;
- third-party actor qualification remains separate: outsider status against all six DVA relationship routes, respondent nexus and actor participation/aiding alternatives.

**Known consumer families:** ss 4–6 application/order evidence and attribution; s 5B provider directions/removal/notification; s 7 order terms; ss 8–10 warrant, breach and variation; s 12 territorial connection; s 13 service; s 17 offence attribution; s 18 prosecution safeguards; and other section-specific identity links. This is a family-level inventory, not a completed occurrence-by-occurrence schedule.

Primary source record: `source/b1-primary-source-reconciliation-section-1-respondent-third-party-actor-2026-12-27.md`. The older issued-order note in `source/section-1-respondent-definition-issued-order-link-2026-12-25.md` refers to legacy mixed-scope modules and must not be used as proof of current DVA-only closure without revalidation.

## 3. Court

**Current model:** `DVAActOnly/Court.lean`. The current definition is a magistrates' court for a district as contemplated under the referenced Magistrates' Courts Act. External classification remains opaque; superseded family-court alternatives are not active.

**Known consumer families:** sections 4, 4A, 5, 5A, 5B, 5C, 6–13 and 15. Section-specific authority, jurisdiction, identity and event triggers remain distinct. Examples include s 4 lodgement/jurisdiction; s 5 interim-order consideration; s 6 final-order decision; s 7 terms and safeguards; ss 8–10 warrant/breach/variation; s 11 direction-triggered exclusion; s 12 territorial jurisdiction; s 13 alternative service; and s 15 costs/directions.

Primary source record: `source/b1-primary-source-reconciliation-section-1-court-2026-12-28.md`. The source record says all DVA-only consumers use the single current predicate, but this does not itself classify all lexical hits in the primary Act. A section-by-section occurrence schedule and non-operative/heading disposition are still required.

## 4. Protection order

**Current model:** `DVAActOnly/ProtectionOrder.lean`. The definition recognises an order issued under s 5 or s 6; the interim s 5 order is excluded only when the defined term is used in s 6. The contextual qualifier must not be generalised to every later section.

**Known consumer families:**
- s 6(5): final-order service route, with same final order identity and s 6 context;
- s 8(1): warrant authorisation route, with both s 5(2) interim and s 6 final-order paths retained;
- s 7: order-term and child-contact pathways must be separately traced to the lifecycle/source identity rather than inferred from a lexical search;
- other occurrences must be classified as operative order reference, lifecycle event, cross-reference, heading/arrangement or non-operative text before any additional consumer is asserted.

Primary source record: `source/b1-primary-source-reconciliation-section-1-protection-order-2026-12-25.md`. The s 8(1) correction is documented in `source/b2-s8-1-final-order-coverage-2027-01-01.md`; it demonstrates why each consumer must preserve the definition's context-sensitive semantics.

## Acceptance gaps and next actions

| Gate | Status |
|---|---|
| Definition model and canonical source-unit references | Existing evidence identified |
| Complete primary-source literal occurrence denominator for these four terms | **Open** |
| Each occurrence classified by section/subsection and operative/non-operative role | **Open** |
| Each operative use linked to exact active DVA-only predicate/consumer | **Open** |
| Every distinct route has positive, negative and boundary evidence | **Open; existing tests require per-use reconciliation** |
| Reverse traceability from consumer/test to source occurrence | **Open** |
| Superseded/legacy mixed-scope links excluded from accepted evidence | **Open reconciliation** |
| Exact-head full CI after any repairs and documentation synchronisation | **Pending** |

## Acceptance decision

U-336 is **not accepted** and adds **zero** to the 23/52 accepted A5 term numerator. No raw-hit count is converted into an accepted denominator. The batch is a staged source/consumer reconciliation record and must be completed against the primary Act/amendment collations before closure.
