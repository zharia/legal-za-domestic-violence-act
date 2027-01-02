## Current status — 2 January 2027

**Verified main head:** `2d0aeb994347165fb62ca0e6d59ee6252c514b21`; exact-head full CI [53352266587](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/53352266587) passed.

- Section 1 detailed semantic tranche: **184/184 accepted**.
- Whole-Act unit-level evidence: **720/720 accepted**; source-path mapping: **720/720**.
- A5 candidates: **52/52 inventoried; 50/52 dispositions accepted; 2/52 open** (U-078 harassment and U-083 close relationship).
- Prescribed-use sites: **72/72 inventoried and operationally joined**; U-157's unique consumer-edge and reverse-declaration completeness remains a separate audit.
- DVA-only module reachability: **201/201** (199 direct core imports plus two transitive dependencies).
- Batch 16A–16D: **4/4 bounded packages accepted**.
- Batch 16E–16F: **0/2 global packages accepted**. U-374, U-375 and U-376 are accepted bounded fixture/identity sub-audits within 16E; the global 201-module semantic-vacuity/unused-fact and U-157 consumer-edge audit remains open.

The 184/184, 720/720 and 201/201 results are bounded evidence inventories; they do not establish whole-core semantic non-vacuity or prove that every reachable declaration/field is consumed. No aggregate completion percentage is claimed.

**Accepted hygiene work:** U-372 removed 26 proof-shortcut tactic uses and hardened the CI scan; U-373 removed the two resulting unused binders and a redundant s 9 proof command. U-374 removed implicit qualification and prescribed-notification fixture defaults; its two failed CI attempts were corrected and final exact-head CI [53351215445](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/53351215445) passed. U-375 removed implicit clerk-qualification and repository-identity defaults from the capture fixture; exact-head CI [53351404994](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/53351404994) passed. U-376 reviewed 11/11 high-risk conditional event-identity families and added s 4A(10)/s 5(2) zero-identity regressions; exact-head CI [53352266587](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/53352266587) passed with zero Lean compiler warnings.

**Still open:** U-157 / Batch 16E whole-core declaration/field consumption, semantic-vacuity and reverse-use audit; Batch 16F global correction/reverse-traceability sweep; U-056/U-076/U-078/U-083/U-096/U-177/U-299 interpretation holds; U-055/s 6A and other commencement intervals; independent qualified South African legal review.

---

---

---


## U-299 — section 6(3)(b) witness and “domestic relationship” scope — OPEN

Section 6(3)(b) permits a request by a witness who is in a domestic relationship with the respondent. The unresolved question is whether “domestic relationship” imports the section 1 complainant/respondent defined-term structure or is used in its ordinary relational sense where the witness is distinct from the complainant in the proceeding.

U-371 represents both interpretations in `DVASection6DomesticRelationshipWitnessInterpretation`:
- `section1DefinedTerm`: the witness occupies the complainant-side role in typed section 1 relationship evidence, joined to the proceeding respondent.
- `ordinaryRelationalMeaning`: a separate witness identity and respondent identity are carried; the request must identify that witness and the evidence must identify the proceeding respondent. The witness need not be the proceeding complainant. The relationship proposition remains opaque and imports no external test.

The section 1 reading remains the provisional compatibility default. Neither reading is selected as law. Positive/negative regressions cover witness/requester identity, respondent identity and relationship qualification.

**Required:** qualified South African legal interpretation of the phrase in its s 6 context. U-299 remains OPEN until that interpretation is obtained and documented. Compilation does not close this issue.

Source: `source/dva-section6-3-b-witness-domestic-relationship-definition-scope-hold-2027-01-02.md` and `source/a5-u371-section6-3-b-witness-scope-alternatives-2027-01-02.md`.

## 2 January 2027 — U-292 to U-298 technical closures; U-299 legal hold

U-292 Director-General: 13/13 literal occurrences classified; exact-head CI [53294934071](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/53294934071) passed.

U-293/U-297 functionary consumer: all seven section 1 functionary routes now have positive end-to-end s 18B(3) coverage; U-293 educator-specific and U-297 five remaining route regressions passed exact-head CI [53295161006](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/53295161006) and [53296897363](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/53296897363).

U-294/U-295 domestic relationship: s 9(2)(a)–(b) and s 8(5)(d) now bind same-party typed DVA relationship evidence; combined full CI [53296127462](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/53296127462) passed.

U-298 s 18(1)(b): offence-victim identity is bound to one of the DVA relationship parties; child-in-care cases use the primary complainant/respondent pair. Exact-head CI [53297161329](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/53297161329) passed.

U-299 remains OPEN: the statutory scope of “a witness who is in a domestic relationship with the respondent” in s 6(3)(b) requires qualified legal interpretation. Current formalisation is not treated as a final legal determination.

**Quantified boundary:** Director-General 13/13 and domestic relationship 10/10 literal hits classified; functionary consumer 7/7 routes exercised through s 18B(3). The global A5 per-use acceptance numerator is not asserted. 52/52 candidate inventory, 72/72 prescribed-use inventory, 184/184 detailed section 1 source-unit mapping, 185/185 structural section 1 hierarchy, 720/720 whole-Act source-path mappings and 93/93 ActRule batch acceptance remain the accepted bounded inventories.

**Still open:** exhaustive A5/U-157 per-occurrence consumer/proof/test/reverse-declaration closure; Stage 1 semantic/version/proof/test acceptance across 720 units; global Batch 16A–16F semantic-vacuity, identity, chronology and reverse traceability; U-056/U-076/U-078/U-083/U-096/U-177, U-299 and s 6A source/commencement holds; independent qualified South African legal review. Project remains **IN PROGRESS — NOT COMPLETE**.

## 2 January 2027 — current accepted state after U-292 to U-295

**Latest implementation/repair head:** `ad3a661665543c206e50ba93875432bdb2239330`. Exact-head full CI [53296127462](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/53296127462) passed all stages, including DVA-only import boundary, whitespace, proof-hole scan, pinned toolchain/Lake resolution, full 406-target Lean build and executable model inventory.

**Accepted increments:** U-292 Director-General 13/13 literal hits classified (CI [53294934071](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/53294934071)); U-293 educator route functionary/s 18B(3) regressions (CI [53295161006](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/53295161006)); U-294 s 9(2)(a)–(b) same-party domestic-relationship evidence; U-295 s 8(5)(d) same-pair prior-harm context and respondent continuity. All four bounded increments are accepted.

**A5 quantified boundary:** Director-General 13/13 and domestic relationship 10/10 literal hits have bounded per-use dispositions. U-293 adds five route/consumer regression examples. The global 52-term per-use acceptance numerator is deliberately not asserted. The 52-term candidate inventory is 52/52; prescribed-use inventory 72/72; detailed section 1 definition-unit mapping 184/184; structural section 1 hierarchy 185/185; whole-Act source-path mappings 720/720; ActRule batch acceptance 93/93.

**Still open:** exhaustive A5/U-157 per-occurrence consumer/proof/test/reverse-declaration closure across the 52 candidates and 184 definition units; Stage 1 semantic/version/proof/test acceptance across all 720 source units; global Batch 16A–16F semantic-vacuity, actor/protected-person, order/court/proceeding, chronology and reverse-traceability assurance; U-056/U-076/U-078/U-083/U-096/U-177 and s 6A source/commencement holds; independent qualified South African legal review.

**Project status: IN PROGRESS — NOT COMPLETE.** Green CI proves the encoded model and acceptance gates, not the correctness of unresolved statutory interpretations or external facts.

## U-271 weapon parent and two alternative paragraphs — ACCEPTED

## 2 January 2027 — U-271 weapon parent and two alternatives — IMPLEMENTATION ACCEPTED; DOCUMENTATION CI PENDING

Two paragraph units map to seven weapon classes: six opaque Firearms Control Act classes in (a), and the residual-object class in (b), which excludes (a) and retains the grievous-bodily-harm OR dangerous-wound threshold. Implementation CI [53274227702](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/53274227702) and documentation-synchronised exact-head CI [53274415271](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/53274415271) passed, including executable model inventory. U-271 is accepted.

## U-325 — third-party actor paragraph (c)(i) source-ID reconciliation — CLOSED

The B1 nested-unit register and B2 matrix identify paragraph (c)(i) as `DVA:s-1:L572:i`. The previously accepted U-270 module and source note used `DVA:s-1:L573:i`. The source-unit ID, exact-ID theorem, active-core projection and Main inventory were corrected to L572:i. Documentation-synchronised exact-head full CI [53307508754](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/53307508754) passed, including executable model inventory. U-325 is closed; the substantive third-party actor cumulative limbs and alternatives remain unchanged.

## 2 January 2027 — U-270 third-party actor parent and nested participation units — ACCEPTED

Three cumulative limbs map to outsider status, respondent nexus and participation/aiding; paragraph (c) has two nested alternatives. CI [53274057827](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/53274057827) and [53274147965](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/53274147965) passed. Accepted coverage: 133/184 (72.28%).

## 2 January 2027 — U-269 respondent parent and common-object continuation — ACCEPTED

Two alternative routes map to direct commission and third-party actor use; the unnumbered common object applies to both, not as a third route. CI [53273883200](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/53273883200) and [53273957156](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/53273957156) passed. Accepted coverage: 127/184 (69.02%).

## 2 January 2027 — U-268 sexual-abuse parent and non-limitation clause — ACCEPTED

Four effect routes remain disjunctive; the non-limitation clause proves external offence status is not a DVA qualification threshold. CI [53273726237](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/53273726237) and [53273957156](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/53273957156) passed. Accepted coverage: 123/184 (66.85%).

## U-260 economic-abuse parent and nested coercion targets — accepted

Four numbered routes and two nested coercion targets are mapped; the open-ended “includes” route is not a fifth paragraph. CI [53271702259](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/53271702259) and [53271793139](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/53271793139) passed.

## U-260 economic-abuse parent and nested coercion targets — accepted

Four numbered routes and two nested coercion targets are mapped; the open-ended “includes” route is not a fifth paragraph. CI [53271702259](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/53271702259) and [53271793139](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/53271793139) passed.

## U-260 economic-abuse parent and nested coercion targets — accepted

The four numbered routes and two nested coercion targets are mapped; open-ended “includes” evidence is not a fifth paragraph. CI [53271702259](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/53271702259) and [53271793139](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/53271793139) passed.

## U-260 economic-abuse parent and nested coercion targets — accepted

## 2 January 2027 — U-260 economic-abuse parent and nested coercion targets — ACCEPTED

The parent maps four numbered routes; paragraph (d) maps to two nested coercion targets. The non-exhaustive `otherIncluded` route is not counted as a fifth numbered paragraph. Exact-image proofs, route projection and active-core/Main inventory are recorded.

Source: `source/stage1-section1-economic-abuse-source-units-2027-01-02.md`. Implementation CI [53271702259](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/53271702259) and documentation/source synchronisation CI [53271793139](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/53271793139) passed. U-260 is accepted.

**Quantification:** 62/184 nodes (33.70%) in accepted detailed tranches; 122/184 outside them. This is not the global A5 acceptance numerator.

## U-259 functionary parent and two paragraph source units — accepted

The two paragraph units map to six direct occupational/care routes and the separate s 2A(1) designation route. Exact-image theorem, active-core projection and executable inventory are recorded in `source/stage1-section1-functionary-source-units-2027-01-02.md`; CI [53271484060](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/53271484060) and [53271564378](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/53271564378) passed.

## U-258 child-exposure parent and two paragraph source units — accepted

Paragraph (a) maps to see OR hear; paragraph (b) maps to experience-effects. CI [53271279969](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/53271279969) and [53271372350](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/53271372350) passed.

## U-257 domestic-violence parent and sixteen forms — accepted

The sixteen top-level units map bijectively to the sixteen forms; paragraph (i)'s two nested entry units remain separate. CI [53270858825](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/53270858825) and [53271179394](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/53271179394) passed.

## U-256 domestic-relationship parent and six routes — accepted

The six route units map bijectively to the six relationship routes. CI [53254109991](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/53254109991) passed.

## U-255 damage-to-property parent and two mechanism source units — CLOSED (U-313/U-314)

The section 1 parent `DVA:s1-def:L159:damage-to-property` and numbered children (a) and (b) are now mapped explicitly: (a) wilful damaging/destruction; (b) threats to damage/destroy. Both share the four unnumbered property-nexus alternatives, retained as a separate typed inventory. Added forward/reverse source-unit mappings, round-trip proofs, exact-image proof, active-core projection `act_only_core_s1_damage_to_property_source_units_map_bijectively_to_mechanisms`, and Main inventory output listing the parent and child IDs. Existing same-actor, same-property, same-complainant, nexus and event regressions remain unchanged.

Source record: `source/stage1-section1-damage-to-property-source-units-2027-01-02.md`. Implementation commits: `a3d74ecb`, `fba7395a`, `2adef914`. Exact-head full CI [53253620066](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/53253620066) passed at source/matrix head `190ccc87b426110467b3e1d0a92ef62a1a0ae2ae`; documentation-synchronised head `8665879d76864864617c1792b3e58b77cc881322` passed [53253918104](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/53253918104), including executable model inventory. U-255 is accepted.

**Quantification:** six accepted detailed semantic tranches cover 20/184 definition-unit nodes (10.87%). U-255 adds three parent/child nodes under verification; if accepted, the explicit tranche count will be 23/184 (12.5%). This is not the global A5 accepted numerator.

## U-254 controlling-behaviour parent and four illustration source units — CLOSED (U-313/U-314)

The section 1 controlling-behaviour parent `DVA:s1-def:L146:controlling-behaviour` and its four nested units (a)–(d) are now mapped explicitly. The parent retains the dependence OR subservience effect gateway; the four child source units map bijectively to the four enacted “includes” illustrations. Added forward/reverse mappings, round-trip proofs, exact-image proof, active-core projection `act_only_core_s1_controlling_behaviour_source_units_map_bijectively_to_illustrations`, and Main inventory output listing all four canonical IDs. The examples remain illustrative, not mandatory; the existing predicate and positive/negative semantic tests are unchanged.

Source record: `source/stage1-section1-controlling-behaviour-source-units-2027-01-02.md`. Implementation commits: `fff9f8ec`, `f9ef2b81`, `f2e23648`. Exact-head full CI [53253202644](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/53253202644) passed at implementation head `8c6237d8a479bdeda07939c680fc154981af535d`; documentation-synchronised head `36fbe9d98e918d6629d1f5b2be03143eb32ff50b` passed [53253425897](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/53253425897), including executable model inventory. U-254 is accepted.

**Quantification:** five accepted detailed semantic tranches cover 15/184 definition-unit nodes (8.15%). U-254 adds five parent/child nodes under verification; if accepted, the explicit tranche count will be 20/184 (10.87%). This is not the global A5 accepted numerator.

## U-253 communication definition parent source-unit reconciliation — CLOSED (U-316/U-317)

The section 1 source unit `DVA:s1-def:L138:communication` is now explicitly identified in `DVAActOnly/Harassment.lean` and `Main.lean`. The existing model distinguishes the DVA's non-electronic “communication” class from the separately defined electronic-communication class and preserves the typed harassment event alternatives in paragraphs (c), (d), (h) and (i). Cross-class substitution is rejected and event identity is preserved. The residual “other means” medium is explicitly typed as `otherNonElectronicMeansOfImpartingInformationOrIdeas`, with positive and negative regressions.

The definition expressly applies to harassment; it is not extended to s 7(1)(gA), whose “communication” order term remains opaque. Source record: `source/stage1-section1-communication-source-unit-2027-01-02.md`. Implementation commits: `7d779a3c`, `3eb55d64`. Existing model CI [52283035544](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/52283035544) passed the typed-class regressions; exact-head full CI [53252134519](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/53252134519) passed at source head `4da37cacc0866cb1ab883dfe6623c930cd36dc98`, including executable model inventory. Documentation-synchronised exact-head CI remains required before U-253 is accepted.

**Quantification:** the four accepted detailed semantic tranches cover 14/184 definition-unit nodes (7.61%). U-253 adds one definition parent and U-254 adds five parent/child nodes under verification; if both are accepted, the explicit tranche count will be 20/184 (10.87%). This is not the global A5 accepted numerator.

## U-252 coercive-behaviour parent source-unit reconciliation — CLOSED (U-316/U-317)

The section 1 source unit `DVA:s1-def:L135:coercive-behaviour` is now explicitly identified in the active module and executable inventory. The existing DVA-only model preserves the two direction-specific routes, common compulsion/force condition and route-matched lawful-right condition. The active core exposes the two-route inventory and the no-invented-actor boundary. The form is consumed through the domestic-violence umbrella and typed complainant/respondent links in the s 4 allegation, s 5 interim-order and s 6 capture/final-order routes; a textual search miss outside s 1 is not treated as absence of typed use.

The definition itself does not identify an actor; no actor field is added. Respondent/third-party attribution remains at the separate respondent-evidence-link layer. The lawful-right condition and Act 14/2021 commencement remain opaque/unresolved. Source record: `source/stage1-section1-coercive-behaviour-source-unit-2027-01-02.md`. Implementation commits: `a4411a7a`, `5b78068b`. Exact-head full CI [53251707125](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/53251707125) passed at implementation/source head `f4197725643684ea169bcf3c6432729e39e6bc81`; documentation-synchronised head `792a77af8a21df2226070f5fdadd8069d2bd841f` passed [53251998295](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/53251998295), including executable model inventory. U-252 is accepted.

## U-251 five close-relationship child source-unit mappings — five child source units must map bijectively to the enacted criteria

The five nested source units under the section 1 “close relationship” definition are now mapped separately and bijectively to the five criterion constructors in `DVAActOnly/Relationships.lean`: paragraph (a) trust, (b) dependence/commitment, (c) length, (d) frequency and (e) intimacy. Paragraph (b) remains one criterion/source unit; no cumulative or alternative legal threshold is inferred.

Added forward and reverse source-unit mappings, two round-trip theorems, an exact five-unit inventory proof, active-core projection `act_only_core_s1_close_relationship_source_units_map_bijectively_to_criteria`, and executable Main inventory output listing all five canonical IDs. The existing assessment semantics remain unchanged; U-083's interpretation of “with regard to” and the terminal “or” remains open.

Source record: `source/stage1-section1-close-relationship-child-units-2027-01-02.md`. Implementation commits: `d53903da`, `7cd40aaf`, `5fb8bf14`. Exact-head full CI [53251314523](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/53251314523) passed at implementation/source head `a059d3f25b5825f5c00a2f715dbce318ef288a26`; documentation-synchronised head `e1dc7118696c24d7da702d18f16be3c21a46806c` passed [53251585249](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/53251585249), including executable model inventory. U-251 is accepted.

**Quantification:** the two earlier semantic tranches cover 8/184 definition-unit nodes (4.35%). U-251 adds five child units; the three accepted detailed semantic tranches now cover 13/184 (7.07%), with 171/184 nodes outside these tranches. This is not the global A5 accepted numerator.

## U-250 — section 5(1A)(a) Family Advocate identity and territorial-context integrity — CLOSED

The s 5(1A)(a) model previously represented the Family Advocate's external qualification and the proposition that the application court lies within that advocate's area as uncorrelated propositions. It now carries identity-bearing qualification facts and area facts. The qualification identity must equal the Family Advocate identity; the area record must identify both that advocate and the exact application court; and the court-within-area proposition must hold.

Added extraction theorems for the actor identity, court identity and area condition. Positive fixture updated. Negative regressions reject a different qualification person, false external qualification, different area advocate, different court, and false area condition. The referenced Mediation in Certain Divorce Matters Act remains opaque.

Source record: `source/dva-section5-family-advocate-identity-and-area-2027-01-02.md`. Implementation commits: `bf92ee43`, `56fc08b8`, `6fa2d306`. Exact-head full CI [53249985648](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/53249985648) passed every gate, including executable model inventory, at implementation head `6fa2d30698efa452c3ca4d270657bd2a0d489dcf`. Documentation-synchronised exact-head full CI [53250587463](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/53250587463) passed at head `d0cea6d3795faa8a5c48fc9c909b0b160baa97bf`, including the complete Lean build and executable model inventory. U-250 is accepted.

**Boundary:** U-250 is a bounded section 5(1A)(a) correction; it does not close A5/U-157, whole-Act Stage 1, Batch 16A–16F, legal/source/commencement holds or independent South African legal review.

## U-249 — section 5(1A)(b) designated social-worker identity continuity — CLOSED

The s 5(1A)(b) designated-social-worker investigation route previously carried a worker identity and an uncorrelated qualification proposition under Children's Act s 47. The route now carries both the canonical DVA s 17 social-worker registration evidence and identity-bearing opaque s 47 designation evidence. Both evidence identities must equal the same designatedSocialWorkerIdentity. This preserves the existing cumulative s 17 + s 47 treatment recorded in the section 1 coverage matrix; neither external Act is formalised.

Added extraction theorems for both identity joins and active-core projection `act_only_core_s5_1a_b_designated_social_worker_requires_same_person_for_s17_and_s47`. Positive fixture updated; negative regressions reject a mismatched s 17 identity, a mismatched s 47 identity, and failed s 47 qualification. The source record is `source/dva-section5-designated-social-worker-identity-2027-01-02.md`.

Implementation commits: `d30d67ba`, `418b545b`, `885165d2`. The first implementation run exposed a proof projection mismatch; it is retained as repair history. Corrected implementation exact-head full CI [53249692654](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/53249692654) passed at code head `885165d276c7d343f91ebce43dd588d74e1bd519`. The combined active-core projection commit `ed91162c53477526a14586e59f8a610ff9b90b3d` passed [53250348734](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/53250348734); documentation-synchronised head `8b10f0b1a98f3ebe75d59758b95505e14a9df763` passed [53249826336](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/53249826336). U-249 is accepted.

**Boundary:** this closes neither the 52-term/184-node A5 audit nor whole-Act Stage 1, Batch 16A–16F, source/commencement holds or independent qualified South African legal review.

## U-248 — protected-person status evidence must bind the same subject (2 January 2027)

**DVA anchors:** s 1(1) protected-person classes and care-giver; ss 2A(2), 2B(1)–(4), 4(3), 7(4)(b).  
**Category:** DVA-only semantic identity continuity.  
**Status:** CLOSED — implementation head 9274c502 passed exact-head full CI 53247920356; documentation-synchronised head 1d57b13c passed exact-head full CI 53248355700, including executable model inventory.

The previous model carried child/disability/older-person status evidence without an identity inside the evidence value. Sections 2A and 2B therefore could not prove that the evidence referred to the report subject. Care-recipient and emergency-maintenance records had outer identities, but did not bind the nested status evidence to them.

**Correction:** DVASection1ProtectedPersonFacts carries personIdentity with the status evidence. The s 2A and s 2B offence/report predicates require equality with protectedPersonIdentity. The s 2B procedure and recipient links now require the same identity-bound predicate. Care-recipient evidence must match personIdentity; emergency-maintenance evidence must match beneficiaryEvidenceIdentity, which must match beneficiaryIdentity. Section 4 on-behalf, functionary care-giver and section 7 consumers were migrated. Four mismatched-identity negative regressions and identity-extraction theorems were added. Main.lean's executable inventory now reports the identity-bound paths.

**Source:** source/dva-section1-protected-person-identity-bound-consumer-2027-01-02.md.  
**Verification:** implementation head 9274c502efa62326b3782819a19da4910c47fb9c passed exact-head full CI 53247920356; documentation-synchronised head 1d57b13c0255c7d6097052d728a92e008b290a9f passed exact-head full CI 53248355700, including executable model inventory. Earlier proof/fixture/projection failures are recorded in the source note and were corrected.

**Boundary:** the external Older Persons Act qualification remains opaque. This closes neither A5/U-157 globally nor the 184-node Stage 1 audit, Batch 16A–16F, source/commencement holds or independent legal review.

---

## U-247 — s 1 social-worker functionary evidence must bind the same person (2 January 2027)

**DVA anchors:** s 1(1), definitions of “social worker” and “functionary”; ss 2A(1)–(2), 2B(1)–(2), 4(3), 18B(3).  
**Category:** DVA-only semantic identity continuity.  
**Status:** CLOSED — exact-head full CI passed at de984411b396a613777d1129b1257d84a247e251 in run 53244045092.

The active DVA-only detailed functionary record previously represented the social-worker route with a bare `Prop`, without tying the external registration qualification to the identified functionary. This allowed a qualification proposition about an uncorrelated person to satisfy the route.

**Correction:** `DVASection1SocialWorkerFacts` now carries a person identity and an opaque external-registration qualification. The detailed functionary route requires equality with the functionary identity. The simple section 1 functionary evidence constructor also consumes the typed facts. Sections 2A, 2B, 4(3) and 18B(3) fixtures/consumers were updated. Positive same-person, negative mismatched-person and negative failed-qualification regressions plus an extraction theorem were added.

**Source:** `source/dva-section1-social-worker-identity-bound-functionary-2027-01-02.md`.  
**Closure evidence:** exact-head full CI run 53244045092 passed the import boundary, whitespace, proof-hole scan, pinned toolchain, complete Lean build and executable model inventory; the documentation-synchronised U-247 head 7d5c58ae1b5314b1df499b0e76556a8ab46489ed also passed full CI run 53244562174. The final active DVA-only consumer changes and regression proofs are recorded in the linked source note. The external Social Service Professions Act remains opaque and is not formalised. This closes neither A5 nor U-157 globally.

---

## 2 January 2027 — U-239 s 10(3) outcome notice / s 13(1)(a) ordinary-service composition — ACCEPTED

Added `DVASection10Section13OutcomeNoticeServiceCompliant`. When a s 10(3) varied/set-aside outcome triggers the clerk's notice to both parties, each s 13(1)(a) ordinary-service record must use that exact notice and the correct complainant/respondent recipient. Each service record independently satisfies the s 13 actor qualification and prescribed-manner requirements. The s 10(3) prescribed-notice evidence is bound to the same notice facts. The clerk's s 10(3) responsibility to cause service is not misread as requiring the clerk personally to perform both s 13 services; the statutory clerk, sheriff or peace-officer service routes remain available. Separate service event identities are retained without imposing an unsupported same-event or distinct-event rule. No s 13 service requirement is imposed when the s 10(3) trigger is absent.

Source record: `source/b2-s10-3-outcome-notice-s13-ordinary-service-lifecycle-join-2027-01-02.md`. Code commits: `c1e84fcf` initial composition; `a46af392` source-accurate actor correction; `efc796b8` corrected active-core projection. Corrected exact-head full CI [53234234828](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/53234234828) passed every gate, including executable model inventory. The initial stale-projection failure [53234222897](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/53234222897) is retained as repair history, not acceptance evidence. The s 1 clerk consumer matrix and A5 service-actor reconciliation record now include the s 10(3) consumer.

Whole-project status remains **IN PROGRESS — NOT COMPLETE**. Batch 16A–16F global assurance, U-157 nested-unit reverse traceability, statutory interpretation/commencement holds and independent qualified South African legal review remain open.


The quantified controlling completion ledger is `docs/WHOLE_ACT_AGGREGATE_STATUS_AND_COMPLETION_PLAN.md` (2 January 2027). It distinguishes the 52 definition candidates, 184 section 1 definition-unit nodes, 72 prescribed-use sites, 720/720 accepted source-path mappings, and 693 total nested-register units (structurally mapped with reverse-ID traceability; 483 AR-attached, 210 unattached, 22 multiply attached, zero unknown). The open gate is Stage 1 semantic/version/proof/test acceptance, not missing source-path IDs.

## 2 January 2027 — U-240 s 4A(8) notice / s 13(1)(a) ordinary-service composition — ACCEPTED

Added `DVASection4ASection13NoticeServiceCompliant`. The s 4A(8) notice's station-commander and respondent service records are joined to the corresponding s 13(1)(a) ordinary-service records by exact notice document, recipient and event identity. Both s 13 service records independently retain immediate-service, prescribed-manner and permitted-actor qualification. The s 4A(8) two-recipient and confidential-annexure requirements remain intact. No same-actor or same-event/distinct-event rule is inferred.

Source record: `source/b2-s4a-8-notice-s13-ordinary-service-lifecycle-join-2027-01-02.md`. Code commits: `5409b1fa` (composition), `a2b8ac48` (active-core projection), `b3807683` (corrected tuple projection). Corrected exact-head full CI [53234898809](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/53234898809) passed every gate, including executable model inventory. The initial tuple-projection failure [53234750549](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/53234750549) is retained as repair history, not acceptance evidence. The section 1 clerk, sheriff and peace-officer consumer matrix and A5 service-actor reconciliation record now include this s 4A(8) consumer.

Whole-project status remains **IN PROGRESS — NOT COMPLETE**. The quantified remaining-work ledger is in `docs/WHOLE_ACT_AGGREGATE_STATUS_AND_COMPLETION_PLAN.md`; global Batch 16A–16F, A5/U-157, source/version and commencement holds, and independent qualified South African legal review remain open.


## 2 January 2027 — U-241 s 5(7)(c) complainant-side order/warrant / s 13(1)(a) ordinary-service composition — ACCEPTED

Added `DVASection5ComplainantOrdinaryServiceLifecycleCompliant`. The s 5(7)(c) certified interim-order copy and original warrant are represented as separate s 13(1)(a) ordinary-service documents. Both are bound to the complainant from the same s 5 application and to the same s 5(7)(c) service event. Each s 13 service independently requires a qualified permitted actor and typed prescribed-manner evidence. The s 5 clerk's responsibility to cause service is retained without imposing an unsupported same-actor requirement. The s 13(1)(b)(ii) shared-residence and s 13(1)(c) alternative-service routes remain separate.

Source record: `source/b2-s5-7-c-complainant-order-warrant-s13-ordinary-service-join-2027-01-02.md`. Code commits: `47cb7bf3` initial composition; `6a4d5685` typed prescribed-use evidence; `b12f72c2` projection repair; `9fe160ce` initial positive-fixture and extraction repair; `54fe6903` expanded definition reductions; `1c3f2d8f` complete positive fixture; `68e5384c` active-core projection. Corrected exact-head full CI [53236428227](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/53236428227) passed every gate, including executable model inventory. **U-241 is accepted.** The section 1 clerk, sheriff and peace-officer consumer matrix and A5 reconciliation now include this consumer.

Whole-project status remains **IN PROGRESS — NOT COMPLETE**. The quantified remaining-work ledger is in `docs/WHOLE_ACT_AGGREGATE_STATUS_AND_COMPLETION_PLAN.md`; global Batch 16A–16F, A5/U-157, source/version and commencement holds, and independent qualified South African legal review remain open.


---
---

---

---

---

## Latest continuation — U-238 s 11 publication trigger independence

U-238 adds three regression witnesses distinguishing the s 11(2)(a) identity-publication restriction from the conditional s 11(2)(b) court-direction route. The tests establish no-direction/no-extra-court-gate, no-publication/no-identity-breach, and identity restriction independent of a court direction. Existing compliance predicates are unchanged. Source: `source/b2-s11-publication-independent-trigger-regressions-2027-01-02.md`.

Implementation head `062db1bac9e3a677be8f24094820c10054ea4cb9`; exact-head CI [53226953447](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/53226953447) completed successfully, including executable model inventory. U-238 is accepted for this bounded regression. The s 11(2) commencement interval remains separately unresolved under the permitted-source boundary. U-096 is a distinct s 18(1) trailing-authorisation interpretation hold; this technical regression does not address it. The other statutory interpretation/commencement holds, global Batch 16A–16F, A5/U-157 and independent qualified South African legal review remain open.

## Latest checkpoint — 2 January 2027: U-237 accepted; s 1 form inventory exhaustiveness

**Accepted code head:** `d16df4827da428a7dbefd2bdd2fe81fa9c2492d5`; exact-head full CI [53223416421](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/53223416421) passed every gate, including executable model inventory. The declared 16-form s 1 domestic-violence inventory is now proved duplicate-free and exhaustive over the declared form type. The section 1 matrix and source record were updated; the proof's limits are explicit: it does not establish that the declared type is legally exhaustive or close every definition consumer.

**Accepted bounded work now recorded through U-237**, including the U-219–U-221 s 9 model-integrity corrections and U-232–U-236 s 13/service-actor consumer joins. The latest code acceptance head above is the U-237 increment; later documentation-only commits are subject to exact-head CI.

**Remaining completion gates (not waived):**
1. **A5/U-157:** exhaustive reconciliation of all 52 section 1 definition candidates and every operative use, including current-source/version disposition, active DVA-only consumer, exact predicate/proof/test, and reverse declaration-to-source mapping. The 185-node section 1 source hierarchy and 72/72 prescribed-use slice are accepted bounded outputs, not completion of U-157.
2. **Batch 16A–16F:** cross-section semantic-vacuity, same-identity/event/document/order/court/party continuity, conditional-trigger and chronology assurance across all operative provisions; record positive witnesses, negative counterexamples and reasoned non-formalisations.
3. **Statutory interpretation and commencement holds:** U-056, U-076, U-078, U-083, U-096, U-177 and s 6A commencement/transition evidence. Resolve only from authoritative current statutory and commencement sources; preserve genuine legal questions for qualified review.
4. **Independent qualified South African legal review:** obtain and record external review of the source baseline, contested interpretations, operative semantics and residual limitations. This cannot be self-certified by formalisation or CI.
5. **Final release gate:** synchronize all documentation and run full CI on the final exact main head.

**Project status: IN PROGRESS — NOT COMPLETE.** No legal-completeness claim is made.

---

## Latest verification checkpoint — 2 January 2027: positive service-lifecycle witnesses accepted

**Latest accepted code head:** `076c7c7936317800a516a4b41d1ad6264e2bfb5f`; exact-head full CI [53221500353](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/53221500353) passed the DVA-only import boundary, whitespace, proof-hole scan, pinned Lean/Lake resolution, full build and executable model inventory.

Additional positive satisfiability witnesses now complement the U-233/U-234 extraction and negative regressions:
- U-233 `u233PositiveFixture` proves the s 5(2) interim-order lifecycle and s 13(1)(a) ordinary-service record can be satisfied with the same sheriff identity/route, respondent, order document and event. Exact-head CI [53221398693](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/53221398693) passed.
- U-234 `u234PositiveFixture` proves the triggered s 5(4)(a) clerk-service and s 13(1)(a) record can be satisfied with the same notice, respondent, event and DVA clerk facts. Exact-head CI [53221500353](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/53221500353) passed.

U-231–U-234 remain accepted. The A5/U-157 clarification also stands: the 52-term candidate inventory, source-first dispositions, 185-node section 1 source map and 72/72 prescribed-use slice are accepted bounded outputs; exhaustive per-use definition-consumer, proof/test, source-version and reverse declaration mapping remains open. See `source/a5-section1-service-actor-definition-consumer-reconciliation-2027-01-02.md`.

Whole-project status remains **IN PROGRESS — NOT COMPLETE**. Global Batch 16A–16F, U-157, statutory interpretation/commencement holds and independent qualified South African legal review remain open.

---

## U-157 / A5 status clarification — 2 January 2027

The 52 section 1 definition candidates have been inventoried and given source-first, candidate-level dispositions; the 185-node section 1 source hierarchy is mapped; and the 72/72 prescribed-use slice is operationally joined. These are accepted bounded outputs, **not proof that every definition has every active consumer linked**. The section 1 coverage matrix correctly remains marked **A5 PARTIAL**. The remaining U-002/U-157 work is exhaustive per-use consumer reconciliation for the definition units, active DVA-only predicate/proof/test mapping, source/version disposition and reverse declaration-to-source coverage, together with global cross-section semantic-vacuity/identity assurance.

A new bounded service-actor consumer tranche is recorded in `source/a5-section1-service-actor-definition-consumer-reconciliation-2027-01-02.md`: the clerk, sheriff and peace-officer service routes are reconciled across ss 5, 6 and 13 (U-232–U-234). This does **not** close A5 or U-157 globally.

---

## Superseding continuation — 2 January 2027: U-231–U-234 accepted; Section 13 ordinary/shared/alternative service lifecycle integrity

**Latest accepted code head:** `30c2caa18b7ec101d3779429d951faeffcc8a7c2`; exact-head full CI [53220304543](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/53220304543) passed all gates, including the executable model inventory. U-231 [53218995490](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/53218995490), U-232 [53219431882](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/53219431882), and U-233 [53219806612](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/53219806612) also passed exact-head CI. U-231–U-234 are accepted bounded corrections.

**U-231 — s 13(1)(a)–(b) shared-residence prescribed service:** prescribed-manner evidence is tied to the exact affected-recipient facts consumed by the complete shared-residence route; extraction binds use-site, service event and document; detached-recipient rejection and active-core projection included. Source: `source/b2-s13-shared-residence-prescribed-service-end-to-end-2027-01-02.md`.

**U-232 — s 13(1)(a) service of the s 6(5)(a) original order:** ordinary service is joined to the same s 6 final-order lifecycle, respondent, document, event and actor identity/route. Negative regressions reject substituted document, recipient, event and actor. Source: `source/b2-s13-ordinary-s6-original-order-service-lifecycle-join-2027-01-02.md`.

**U-233 — s 13(1)(a) service of the s 5(2) interim order:** ordinary service is joined to the full s 5 interim-order lifecycle, respondent, order, event and actor. Negative regressions reject substituted order, respondent, event and actor. Source: `source/b2-s13-ordinary-s5-interim-order-service-lifecycle-join-2027-01-02.md`.

**U-234 — s 13(1)(a) service of the s 5(4)(a) show-cause notice:** when the court-directed clerk-service trigger is present, ordinary service is tied to the same show-cause notice, respondent, event and clerk facts. The no-service branch remains conditional; court-authorised alternative service remains separate under U-230. First CI exposed a projection error; corrected without weakening the predicate. Source: `source/b2-s13-ordinary-s5-no-order-show-cause-service-lifecycle-join-2027-01-02.md`.

**Accepted bounded work:** U-219–U-234. This is not whole-Act completion.

**Remaining project gates:** Batch 16A–16F global assurance; U-157 substantive reverse assurance of every operative source unit to an active predicate/test or reasoned non-formalisation, plus cross-section semantic-vacuity/identity/source-version audit; statutory interpretation/commencement holds U-056/U-076/U-078/U-083/U-096/U-177 and s 6A; independent qualified South African legal review; and exact-head CI after this documentation synchronization. Project status remains **IN PROGRESS — NOT COMPLETE**.

---

## Superseding continuation — 2 January 2027: U-231–U-232 accepted; s 13/s 6 service lifecycle integrity

**Latest accepted code head:** `db96693d98a139183ff09aabf9a87f8dfc3480cd`; exact-head full CI [53219431882](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/53219431882) passed all gates, including executable model inventory. U-231’s supporting implementation and active-core projection passed [53218378387](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/53218378387) and [53218995490](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/53218995490), respectively. U-231 and U-232 are accepted bounded corrections.

**U-231 — s 13(1)(a)–(b) shared-residence prescribed service:** the prescribed-manner evidence now uses the exact affected-recipient facts consumed by the complete shared-residence service route. The extraction theorem binds use-site, service event and document identity; a detached-recipient rejection and active-core projection are included. Source record: `source/b2-s13-shared-residence-prescribed-service-end-to-end-2027-01-02.md`.

**U-232 — s 13(1)(a) ordinary service of the s 6(5)(a) original order:** a separate composition now binds the ordinary immediate-service record to the s 6 final-order lifecycle's respondent-side original order, affected/served respondent, service event and actor identity/route. Negative regressions reject a substituted document, recipient, event or actor. It does not conflate ordinary service with shared-residence hand service, alternative service, or complainant-side copy/warrant service. Source record: `source/b2-s13-ordinary-s6-original-order-service-lifecycle-join-2027-01-02.md`.

**Accepted bounded work:** U-219–U-232. This is not whole-Act completion.

**Remaining project gates:** global Batch 16A–16F assurance; U-157 substantive reverse traceability; statutory interpretation/commencement holds U-056/U-076/U-078/U-083/U-096/U-177 and s 6A; independent qualified South African legal review; and exact-head CI after this documentation synchronization. Project status remains **IN PROGRESS — NOT COMPLETE**.

---

## Superseding continuation — 2 January 2027: U-231 accepted; s 13 prescribed/shared-residence service continuity

**Latest accepted code head:** `dc9ddea6728588f984a21ce120071e47fdc4ff33`; exact-head full CI [53218995490](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/53218995490) passed all gates, including the executable model inventory. The supporting U-231 implementation at `e9955630e17290e1f2ff2b286e189c2bea778e78` also passed full CI [53218378387](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/53218378387). Source record: `source/b2-s13-shared-residence-prescribed-service-end-to-end-2027-01-02.md` (commit `1e498caf4e5a178db7cbe4f66aa605bc9f972dbc`).

**U-231 — s 13(1)(a)–(b) shared-residence prescribed service:** added `DVASection13SharedResidencePrescribedEndToEndFacts` and its compliance predicate. The typed prescribed-manner evidence must now refer to the exact affected-recipient facts consumed by the complete shared-residence service route. Extraction binds prescribed use-site, service event and document identity; a detached-recipient regression rejects a second service record. Added active-core projection `act_only_core_s13_shared_residence_prescribed_service_uses_same_event_and_document`. Statutory triggers and the distinction between ordinary service and shared-residence hand service are preserved.

**Accepted bounded work:** U-219–U-231. This is not whole-Act completion.

**Remaining project gates:** global Batch 16A–16F assurance; U-157 substantive reverse traceability; statutory interpretation/commencement holds U-056/U-076/U-078/U-083/U-096/U-177 and s 6A; independent qualified South African legal review; and exact-head CI after this documentation synchronization. Project status remains **IN PROGRESS — NOT COMPLETE**.

---

## Superseding continuation — 2 January 2027: U-225–U-230 cross-section lifecycle compositions accepted

**Latest accepted code head:** `1230ea51de431a3ddfaefebd7f5971d0a7d2cd45`; exact-head full CI [53217904181](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/53217904181) passed every gate, including executable model inventory. U-219–U-230 are accepted bounded technical corrections.

**U-225 — s 10(1)(a) prescribed application evidence:** wrappers for variation-application, court-decision and clerk-notice routes require the typed prescribed-use record to contain the exact application facts used by the corresponding s 10/s 6 lifecycle. Extraction binds use-site, application-notice event and protection-order matter to the same s 6 final order; detached-application rejection and active-core projections are included. Exact-head CI [53215006925](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/53215006925) passed at `87ab7d632111c304f2e38a7ecfd94b40915b7ec4`.

**U-226 — s 10(3) prescribed outcome notice:** the s 10/s 6 clerk-notice composition requires prescribed notice evidence to use the exact notice facts in the same clerk-notice lifecycle. Extraction binds use-site, notice event and protection-order matter to the same s 6 final order. Negative theorems reject detached notice facts, wrong notice event and wrong order. The trigger remains conditional on variation or setting aside. Exact-head CI [53215427012](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/53215427012) passed at `70974cbf74df3dcf524d0c1c95dc2e3cde0733e5`.

**U-227 — s 9(4)(a) prescribed final-order notification:** the typed prescribed-notification record is joined to the same notification facts used by the s 9(4)(b) station-commander lifecycle and the s 6 final-order lifecycle. Extraction binds use-site, notification event and order identity to the same s 6 final order. Negative theorems reject detached notification facts, wrong event and wrong order. The s 9(4)(a) trigger remains conditional. Exact-head CI [53215967654](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/53215967654) passed at `c2aadf80b40254fb995b57cc1e00332e715bb5e1`.

**U-228 — s 13(1)(c) alternative service of a s 6 document:** added a cross-section composition requiring effected alternative-service execution and prescribed evidence to concern the same s 6 document, affected party and service event. The document route distinguishes the respondent-side original order from the complainant-side certified copy/warrant. No unsupported same-court condition is added. Negative theorems reject detached prescribed facts, wrong s 6 service event and wrong document/party. The prescribed-use evidence trigger remains tied to the court making the alternative-service order; actual execution is separately required. Exact-head CI [53216919709](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/53216919709) passed at `d3d3766162381894de5832479eef10261e0b905a`.

**U-229 — s 13(1)(c) alternative service of a s 5 interim order:** added a composition requiring the effected alternative-service execution and prescribed evidence to concern the exact s 5 interim-order document and one of its application parties. The s 5 capture/notification record has no service-event field, so no false event equality is asserted; the alternative-service execution retains its own positive event identity. Exact-head CI [53217353391](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/53217353391) passed at `e130df7fbb0a5a94199a54769057c59642bb012f`.

**U-230 — s 13(1)(c) alternative service of the s 5(4)(a) show-cause notice:** added an explicit alternative-service branch for the no-interim-order route. It preserves the prescribed notice-form requirement and service of the application/supporting affidavits, but does not incorrectly require ordinary `serviceEffectedInPrescribedManner` alongside a court-ordered alternative. It binds the alternative execution to the same show-cause notice, respondent and s 5 service event, with detached-execution, wrong-document, wrong-event and wrong-respondent rejections. Exact-head CI [53217904181](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/53217904181) passed at `1230ea51de431a3ddfaefebd7f5971d0a7d2cd45`.

Source records:
- `source/b2-s10-prescribed-application-s6-lifecycle-composition-2027-01-02.md`
- `source/b2-s10-outcome-notice-s6-lifecycle-composition-2027-01-02.md`
- `source/b2-s9-final-order-prescribed-notification-s6-lifecycle-2027-01-02.md`
- `source/b2-s13-alternative-service-section6-document-lifecycle-join-2027-01-02.md`
- `source/b2-s13-alternative-service-section5-interim-order-lifecycle-join-2027-01-02.md`
- `source/b2-s13-alternative-service-section5-no-order-show-cause-lifecycle-join-2027-01-02.md`

**Remaining project gates:** global Batch 16A–16F assurance; U-157 substantive reverse traceability; statutory interpretation/commencement holds U-056/U-076/U-078/U-083/U-096/U-177 and s 6A; independent qualified South African legal review; and exact-head CI after this documentation synchronization. Project status remains **IN PROGRESS — NOT COMPLETE**.


## Current continuation — 1 January 2027

Latest accepted code head remains `0a83facab60f747f29cef3760020866ceabccbfe`, exact-head full CI [53206570859](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/53206570859) passed all gates. U-213, U-214, U-215 and U-216 are accepted bounded Section 8 closures.

**U-217 — implemented; CI pending:** further-warrant processing under s 8(3) is now composed separately with the source-specific s 5(2) interim-order and s 6 final-order lifecycles. When the s 8(3) trigger is present, the prior warrant, protection order, issuing court, complainant and respondent must match the selected lifecycle and s 1 order-source/use-context. The existing conditional trigger is preserved. Source: `source/b2-s8-3-source-order-lifecycle-join-2027-01-01.md`. Working code head `111f9139cceb9583a02dddbbeb57fcb803ee83a3`; exact-head CI [53206997115](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/53206997115) has passed the boundary, proof-hole, whitespace, toolchain and full Lean build gates; executable model inventory is still running.

The whole project remains **IN PROGRESS — NOT COMPLETE**. Global Batch 16A–16F, U-157 substantive reverse traceability, retained statutory interpretation/commencement holds and independent qualified South African legal review remain open.

---

## Superseding accepted checkpoint — 1 January 2027

**Latest accepted code head:** `0a83facab60f747f29cef3760020866ceabccbfe`; exact-head full CI [53206570859](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/53206570859) passed every gate: DVA-only import boundary, whitespace, proof-hole scan, pinned Lean/Lake resolution, full formalisation build and executable model inventory.

**Accepted Section 8 Batch 16 closures:**
- **U-213:** s 8(1)(a) prescribed warrant form is composed with both the s 5(2) interim-order and s 6 final-order lifecycles, using the same authorisation facts.
- **U-214:** s 8(4)(a) prescribed breach affidavit and s 8(4)(c) prescribed notice are bound to the same breach-response records and both order lifecycles.
- **U-215:** triggered s 8(3) further-warrant processing is bound to the same previously issued s 8(1)/(2) warrant, protection order and court.
- **U-216:** the s 8(3) prescribed affidavit is bound to the exact further-warrant facts used by the prior-warrant lifecycle.

All four are bounded technical closures, not global Batch 16 acceptance. The verification repair history for U-215 is retained in its source record.

**Still open:** source-sensitive s 5(2)/s 6 party/order joins for the further-warrant branch; global Batch 16A–16F assurance and U-157 substantive reverse traceability; unresolved statutory interpretation/commencement holds (including U-056/U-076/U-078/U-083/U-096/U-177 and s 6A); independent qualified South African legal review; exact-head CI on the fully synchronised final tree. Project status remains **IN PROGRESS — NOT COMPLETE**.

---

## Superseding accepted checkpoint — 1 January 2027

**Latest accepted code head:** `13ad19a97a450d6ead01b244fe57fd93eb9e952d`; exact-head full CI [53205718026](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/53205718026) passed all gates, including executable model inventory. U-214 is accepted. U-213 is also accepted at `3f10d87e5f8ede4758c5b6d2812502005e99bec7`, exact-head CI [53205327583](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/53205327583).

**U-213:** composed the s 8(1)(a) prescribed-form evidence with both s 5(2) and s 6 warrant lifecycles, binding it to the same authorisation facts.

**U-214:** composed the s 8(4)(a) prescribed breach affidavit and s 8(4)(c) written notice with the exact breach-response handover/notice records and then with both s 5(2) and s 6 lifecycles. All statutory triggers remain conditional. Source: `source/b2-s8-breach-response-prescribed-lifecycle-join-2027-01-01.md`.

**Still open:** global Batch 16A–16F assurance and U-157 substantive reverse traceability; unresolved statutory interpretation/commencement holds (including U-056/U-076/U-078/U-083/U-096/U-177 and s 6A); independent qualified South African legal review; final exact-head CI on the fully synchronised tree. Project status remains **IN PROGRESS — NOT COMPLETE**.

---

## Current execution checkpoint — 1 January 2027

**Latest accepted code head:** `3f10d87e5f8ede4758c5b6d2812502005e99bec7`; exact-head full CI [53205327583](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/53205327583) passed all gates, including executable model inventory. U-213 is accepted.

**Current working code head:** `13ad19a97a450d6ead01b244fe57fd93eb9e952d`. Exact-head full CI [53205718026](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/53205718026) has passed the DVA-only boundary, whitespace, proof-hole scan, pinned toolchain/Lake resolution and complete Lean build; executable model inventory is in progress. U-214 remains unaccepted pending that final gate. Source: `source/b2-s8-breach-response-prescribed-lifecycle-join-2027-01-01.md`.

**U-213 finding and correction:** s 8(1)(a) prescribed-form evidence existed separately from the s 5(2) and s 6 warrant lifecycles. Added both lifecycle compositions and active-core projections, requiring exact authorisation-facts identity while preserving conditionality. U-213 exact-head CI passed.

**Recently verified:** U-210 regression hardening [53203335480](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/53203335480) passed; U-212 [53203421097](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/53203421097) passed; U-209's integrated s 7 lifecycle [53203950384](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/53203950384) passed. The latest documentation head before this checkpoint also passed [53204848550](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/53204848550).

**Remaining work is not discharged:** global Batch 16A–16F audit and final reverse traceability; U-157 substantive assurance; all retained statutory interpretation and commencement holds (including U-056/U-076/U-078/U-083/U-096/U-177 and s 6A); independent qualified South African legal review; exact-head CI on the final synchronised tree. Project status remains **IN PROGRESS — NOT COMPLETE**.

---

## Current authoritative implementation checkpoint — 1 January 2027

**Latest accepted code head:** `c8b5b5208c852fa2bf0925219923770a036ab1c4`; exact-head full CI passed [53203950384](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/53203950384). **Current documentation/main head:** `89f7b827cad0d42dad11513adb62e5ff090b98b9`; exact-head full CI passed [53204519055](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/53204519055).

**Focused Batch 16 closures:** U-209 (section 7 order/court/party lifecycle integration and conditionality); U-210 (section 2B reporting/protection/procedure continuity); U-211 (section 2A reporting/protection active-core projection); U-212 (section 4A(11) expiry-report prescribed-information/manner active-core projection). Each is a bounded technical acceptance, not global Batch 16 completion.

**Still open:** Batch 16A–16F global actor/protected-person, order/court/proceeding, incident/document chronology, statutory alternatives/conditionality, semantic-vacuity/unused-fact and reverse-traceability assurance; U-157 substantive assurance; U-177 legal interpretation; retained statutory interpretation and commencement holds; independent qualified South African legal review. Project status remains **IN PROGRESS — NOT COMPLETE**. A green Lean build is not a legal-completeness certificate.

---

## 1 January 2027 — current implementation checkpoint

**Latest accepted code head:** `4d54b805537615c68c29e99a451ff736c0dad21a` on `main`. Exact-head full CI [53174571034](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/53174571034) passed the DVA-only import boundary, whitespace validation, proof-hole scan, Lake resolution, full Lean build and executable model inventory.

**Batch 16 focused closures:** U-180 structural inventories; U-181 conditional s 4A(9)(a) notification/forwarding event identities; U-182 conditional s 4(2) clerk-information event identity; U-183 positive s 8(3) affidavit/existing-warrant/further-warrant correlation identities on the triggered branch; and U-184 positive s 4A(8) service-event identities for both mandatory recipients. These are internal correlation metadata, not real-world identity/authentication proofs or additional statutory duties. The s 4A(8) model permits shared event identity.

**Still open:** Batch 16A–16F global actor/protected-person, order/court/proceeding, chronology/evidence, statutory alternatives/conditionality, semantic-vacuity and reverse-traceability review; U-157 assurance; retained legal/commencement holds; independent qualified South African legal review. Project status remains **IN PROGRESS — NOT COMPLETE**.

## Current authoritative status — 1 January 2027

Latest accepted code head `685c9ee2c69ec71cc08bb82625053f7669555ede` passed exact-head full CI [53171768001](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/53171768001), including full Lean build and executable model inventory. U-180–U-182 are accepted focused Batch 16 technical closures. Batch 16 remains open globally; U-157 remains partially closed. U-177 remains open for independent interpretation of s 6(5) recipient-specific actor continuity. Other retained legal/commencement holds remain open, including U-056/U-076/U-078/U-083/U-096 and s 6A commencement. Independent qualified South African legal review remains outstanding.

---
## 31 December 2026 — current implementation checkpoint (supersedes earlier counts below)

**Latest accepted code head:** f16444dfcf8a8bac001ea86560e98d95026770ac on main. Exact-head full CI [53033913564](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/53033913564) passed: DVA-only import boundary, whitespace validation, proof-hole scan, Lake resolution, full Lean build and executable model inventory. The later documentation/crosswalk updates also passed exact-head full CI [53034081534](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/53034081534).

**Prescribed-use status:** 72/72 distinct operative use-sites are joined across ss 2, 2A, 2B, 3, 4, 4A, 5, 5A, 5B, 6, 8, 9, 10 and 13. The s 19(1)(a)/(d) references are regulation-authority scope descriptions, not additional consumer sites; s 19(1)(e) uses the verb “prescribe”. U-107's prescribed-use audit is closed. Fifteen negative Lean theorems protect the five latest s 9/10/13 joins.

**Semantic batch 1:** AR-001–AR-010 is accepted at the exact-head CI above. The batch corrected s 2A discretionary further-service semantics, designation identity/route evidence, s 2A/s 2B report and recipient identity links, s 2A(3) report-linked immunity, s 3 arrest/assistance separation, and s 3A suspicion identity continuity. The s 13 shared-residence end-to-end model now binds immediate service and personal hand-service to one service-event identity. The full review is recorded in source/b2-ar001-ar010-semantic-review-2026-12-31.md.

**U-124 status: CLOSED.** Recipient and same-notice identity conditions are explicit in `DVASection3AssistanceCompliant`; negative regressions reject a wrong list recipient, wrong notice recipient, wrong explained notice and wrong explanation recipient. Exact-head full CI passed at `29ee5bc159d687514992fcd088ba8eae8f27a028` ([53110222352](https://github.com/zharia/legal-za-domestic-violence-act)). Batch 1's 40-unit source/model/test matrix and reverse traceability are recorded in `source/b2-ar001-ar010-semantic-review-2026-12-31.md`.

**Remaining work:** continue AR-011–AR-020 (s 3A, s 4 and s 4A), then ten-rule batches through AR-093; complete the remaining section 1 definition-consumer audit beyond “prescribed”; reconcile all 693 nested units to predicates/proofs/tests and the 720-row reverse traceability register; finish semantic-vacuity and cross-section identity review; resolve bounded commencement/interpretation holds; obtain independent South African legal review. A successful Lean build is not legal completeness.

# Unresolved issues register

**Last reviewed:** 2 January 2027  
**Overall status:** Open — the current-Act formalisation is incomplete. Historical-version and external-instrument tasks are excluded from the completion denominator. Historical out-of-scope work is quarantined and excluded from the completion denominator; see `docs/OUT_OF_SCOPE_QUARANTINE_REGISTER_2026-12-29.md`.

**Current-Act update — 30 December 2026:** AR-050 / s 7(1)(d) had a concrete same-residence identity defect: the model stored the shared-residence identity but did not bind the specified part to that exact residence. The active predicate now requires equality between the specified-part parent residence and the order's shared-residence identity, with a negative mismatched-parent regression. Source: `source/dva-section7-1d-shared-residence-identity-2026-12-30.md`. Exact-head full CI [52684144367](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/52684144367) passed all gates, including executable inventory. This does not close AR-050 or U-001/U-002.

This register is intentionally conservative. “Not located” means that the specified permitted source evidence has not been verified in the repository; it does not prove that an instrument or report does not exist.

> **Binding scope reclassification — 29 December 2026:** This register predates the DVA-only mandate in `docs/DVA_SCOPE_MANDATE.md`. Rows concerning actual directives, reports, prescribed forms, National Instructions, delegated instruments, external statutes, proclamation searches and external ministerial transfers are now marked **OUT OF SCOPE — QUARANTINED** and are not completion blockers. The DVA's own statutory duties referring to those subjects remain in scope only to the extent stated in Act 116 or its amending Acts. The controlling quarantine and active-core boundary are documented in `docs/OUT_OF_SCOPE_QUARANTINE_REGISTER_2026-12-29.md`.


**Whole-Act inventory reconciliation (29 December 2026):** the structural three-register crosswalk is complete and all 720/720 source paths now have accepted canonical statutory IDs, with zero unmatched rows and zero destination collisions. The historical 676-row B1–B2 input membership is reconstructed row-by-row from the exact 686-row register snapshot; the 693-row current output attachment relation is regenerated against the complete crosswalk (483 attached, 22 multiply attached, 210 unattached, zero unknown). The sole operative s 14 and s 16 sentences are now additionally attached to AR-071 and AR-074; the component-versus-operative attachment gap is closed. This resolves the structural path-mapping and B1–B2 input/output provenance subtasks. Stage 1 remains open for B2 semantic acceptance, per-unit Lean proof/test coverage, bidirectional traceability, A1/A2 source/version closure and independent review. The provision audit also found that the independent s 4(4) child route lacked an explicit DVA-defined destination-court identity link; its correction is recorded in `source/dva-section4-4-court-definition-and-child-route-closure-2026-12-29.md`. See `source/whole-act-nested-unit-audit-2026-12-29.md`, `source/b1-locator-to-nested-register-candidate-crosswalk-2026-12-29.md`, `source/b1-b2-676-row-generator-input-manifest-2026-12-29.md` and `source/b1-b2-row-level-attachment-manifest-2026-12-29.md`.

| ID | Priority | Unresolved issue | Evidence / current state | Required closure evidence |
|---|---|---|---|---|
| U-001 | Critical | Whole-Act semantic coverage | 93 `ActRule` records identify actors, force, effects, triggers, consequences and anchors, but many remain descriptive catalogue rows rather than formal predicates or transition semantics. A targeted audit corrected the two s 6A rows to a dedicated repository-governance effect and added a regression; this does not close the remaining catalogue-wide semantic review. | Provision-by-provision disposition for every subsection/paragraph; substantive Lean model or justified non-mechanisable classification; proofs and negative/boundary tests. |
| U-002 | Critical | Bidirectional source-to-Lean traceability | The 720-unit B1 locator/nested/Preamble-Schedule crosswalk now supplies unique canonical statutory IDs and bounded source-path acceptance, and all 93 ActRule rows have active-module routing. What remains incomplete is the per-unit mapping from each canonical source ID and text version to the exact operative predicate/declaration, its proofs and regressions, and the reverse declaration-to-source coverage report. The 184 unattached nested-register IDs are section 1 definition units. Their source hierarchy and candidate-level A5 dispositions are mapped, but exhaustive consumer-to-active-predicate/proof/test coverage and reverse declaration-to-source mapping remain open. The other 26 unattached IDs are component roots now explicitly classified as structural heading/container nodes with no independent operative proposition; see `source/b1-b2-unattached-component-root-disposition-2026-12-29.md`. | Complete per-unit semantic/version/declaration/proof/test dispositions; generate a deterministic source-to-declaration and declaration-to-source report; validate zero unexplained gaps, duplicate ownership or unknown IDs. Canonical ID freeze/migration policy: `source/canonical-statutory-id-governance-2026-12-29.md`. |
| U-003 | OUT OF SCOPE — QUARANTINED | Actual section 18B directive texts and operational compliance evidence | Actual departmental directives, their contents, Gazette publication and parliamentary tabling are outside the permitted DVA source corpus and excluded from the completion denominator. The DVA's own s 18B(1)–(4) statutory issuance, consultation, minimum-topic, disciplinary and submission requirements remain in scope and are formalised in `DVAActOnly.Section18BDirectives`. | None for the external directives. Continue only DVA s 18B text-to-model and proof/traceability review under U-001/U-002. |
| U-004 | OUT OF SCOPE — QUARANTINED | Actual section 19A reports and parliamentary records | Actual failure reports, parliamentary records and subsequent operational intervals are not sources of DVA law and are outside the permitted corpus. The DVA s 19A deadlines, responsible actors and report/failure-report duties stated in the Act remain in scope. | None for actual reports. Complete only the DVA s 19A statutory semantic and source-to-Lean review. |
| U-005 | OUT OF SCOPE — QUARANTINED (external records only) | Actual section 18(5) submissions and recurring reports | The DVA s 18(5) reporting duties and their statutory content remain in scope. Actual reports, external directives, parliamentary submissions and evidence of operational compliance are outside the permitted source corpus. The principal Act commencement date is unresolved because s 22 requires an excluded proclamation; no first-report deadline date is inferred. | No external report search. Verify the DVA s 18(5) wording and its actor/period/content predicates against the permitted Act text only. |
| U-006 | OUT OF SCOPE — QUARANTINED (external directive only) | Actual section 18(2) National Policy Directives | The contents, approval, tabling, commencement and amendment history of actual National Policy Directives are outside the permitted corpus. The DVA's own s 18(2) statutory duty remains in scope and must be formalised only from the DVA text. | None for the external directive. Continue only the DVA s 18(2) statutory proposition review. |
| U-007 | OUT OF SCOPE — QUARANTINED | Prescribed court forms and field schemas | Prescribed forms and their field layouts are excluded. DVA references to a prescribed form may be represented only as an opaque prescribed-form condition where the Act itself requires it. The Form 6A and Forms 1–42 schemas are not DVA completion work. | None. Remove form-schema work from the active denominator and public completion claims. |
| U-008 | OUT OF SCOPE — QUARANTINED | Form 6A verification and privacy flows | The Form 6A PDF, field schema, rendering, service, disclosure and privacy flows are outside the permitted corpus. DVA s 6A text itself remains in scope, with its commencement interval unresolved under the permitted source boundary. | None for the form. Review only DVA s 6A statutory propositions and the unresolved commencement status. |
| U-009 | OUT OF SCOPE — QUARANTINED | National Instruction 7/1999 and revision | The National Instruction and its topic/paragraph contents are external instruments and excluded. The DVA's own s 4A(12) and s 18(3) instruction-issuance duties remain in scope; instruction content is opaque. | None for National Instruction 7/1999. Continue only DVA statutory text modelling and traceability. |
| U-010 | OUT OF SCOPE — QUARANTINED (commencement evidence) | Section 6A commencement proclamation | Proclamation searches and any proclamation-based commencement assertion are excluded. DVA s 6A was inserted by Act 14/2021 s 12; Act 14 s 28(1) makes commencement proclamation-dependent, so the effective interval is unresolved. Do not infer commenced or uncommenced status. | No proclamation search. Preserve `commencementDate = none` / unresolved status from permitted Act text only. |
| U-011 | PARTIALLY CLOSED — IN SCOPE | DVA section 20 Schedule amendments | The five DVA Schedule operations are formalised in `DVAActOnly.Schedule`, including the s 20 exact third-column incorporation connector, with positive/negative/boundary tests. External target Acts and their wider legal regimes are excluded. | Complete the DVA-only element-by-element B2 semantic review, per-unit proof/test traceability and independent review. |
| U-012 | OUT OF SCOPE — QUARANTINED | External statutory dependencies | External statutory definitions, powers, procedures, conflict rules and amendment histories are not formalised. The DVA's own cross-references remain opaque inputs/literal symbols; active modules must not import or explain external law. | None for external statutes. Audit only that every DVA cross-reference remains opaque and no external proposition enters the active core. |
| U-013 | Critical — IN SCOPE | Proportionate source consolidation audit | The source corpus and 720/720 source-path mapping are recorded. A1 uses the proportionate standard: exact provision-level collation of amended/inserted DVA text, focused retained-text checks at partial amendment/version boundaries, targeted page-image checks for material/OCR-sensitive passages, and explicit discrepancy disposition. No blanket page-by-page or character-by-character redline is required. | Complete the current-Act-to-permitted-source coverage reconciliation and resolve specifically identified source/transcription variances; keep proclamation-dependent intervals unresolved. See `source/a1-master-collation-ledger.md` and `source/a1-gazette-page-image-coverage-register.md`. |
| U-014 | OUT OF SCOPE — QUARANTINED | Delegated instrument currency | Regulations, forms, tariffs, directives, determinations and delegated-instrument amendments are outside the permitted corpus. Historical source records remain quarantined and are excluded from DVA progress accounting. | None. No further Gazette search or delegated-instrument modelling. |
| U-015 | Critical | Semantic-vacuity audit | Targeted corrections now cover the section 8(4)(b)–(c) assessment outcome, section 4A(1) applicant/form gates, section 4A(7)(c) resistance condition, section 4A(6)–(11) notice lifecycle and section 4A clerk continuity. The later `Section4AClerkContinuityLink` binds the exact processing record, section 1 clerk qualification and notice-administration identity token; the former residual claim that this linkage was absent is superseded. The s 7(2) paragraph (a)/(b) branch evidence selectors were also found to accept absent nested order/recommendation records through implication vacuity; the selected branch now explicitly requires `orderImposed` or `recommendationMade`, with negative regressions in code commit `5b3031728018492179b2e285cd5cd1d8b5f5cbb7` (exact-head CI [52616487008](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/52616487008) pending). F2 remains open across the wider model: tautological implications, underconstrained assumptions, unused fields, trigger mismatches, orphaned predicates and semantically empty compliance paths have not been exhausted. | Continue theorem-by-theorem review of operative compliance consumers, record assumptions/provenance, add counterexample tests for activation boundaries and cross-section invariants, and maintain an explicit disposition for each audited predicate. Model-level `Nat` equality is not real-world identity or appointment evidence. |
| U-016 | High — IN SCOPE (DVA text only) | DVA procedural and remedy completeness | DVA-stated pathways, duties, exceptions, deadlines and remedies remain in scope and require full semantic/proof coverage. External service methods, court rules, appointment procedures, prescribed forms and other external procedural dependencies are excluded and remain opaque. | Complete the DVA-only statutory pathway map and positive/negative/boundary suite; remove external procedural dependencies from the active denominator. |
| U-017 | Critical — IN SCOPE | DVA offences and penalties | The DVA-only offence routes and penalty branches are formalised, including the later Act 15/2023 s 19 text substitution to s 17(1)(d). Its commencement date is unresolved because the permitted Act text does not state it. | Reconcile every DVA offence element, actor, fault standard, route and penalty against the permitted Act/amending-Act text; complete proof/test and reverse traceability. Do not use an external commencement date. |
| U-018 | Critical | Independent legal review | No complete independent South African legal review is recorded. | Qualified reviewer sign-off with issue log, corrections and scope limitations. |
| U-019 | High | CI and source governance | Lean build and executable pass, but source-to-code traceability and automated source-currency checks are not yet part of CI. | Deterministic traceability/schema checks, source manifest validation, regression suite and CI artifact reporting. |

## Closure protocol

An item closes only when its closure evidence is linked here and in the progress ledger. A code change without authoritative source evidence, or a source note without a model/test where required, is not closure. A legal-review item cannot be closed by Lean compilation.

| U-020 | OUT OF SCOPE — QUARANTINED | External ministerial-transfer instrument | Proclamation 199 of 2024 and its effective-dated transfer of ministerial responsibility are outside the permitted corpus. The DVA's own s 1 functional definition of Minister remains in scope; no external ministerial portfolio interval is formalised. | None for Proclamation 199 or external transfer dates. Preserve the DVA-defined Minister predicate only. |
| U-021 | OUT OF SCOPE — QUARANTINED | Prescribed-form issuer and availability semantics | Form inventory, issuer classification, field metadata and public/court-official form availability are excluded. The DVA's own prescribed-form references remain opaque. | None. Remove form metadata and schemas from the DVA completion denominator. |


| U-022 | OUT OF SCOPE — QUARANTINED (legacy model) | Legacy external prosecution model | The cited `DomesticViolence/Prosecution.lean` model is in the quarantined legacy tree and is not imported by the active core. The DVA's own s 18(1) prosecutorial restriction remains in scope and is represented by the DVA-only section 18 prosecution module. | None for the legacy model or external prosecution instruments. Review only the DVA s 18(1) text and its DVA-only model. |
| U-023 | OUT OF SCOPE — QUARANTINED (external directive only) | Actual National Policy Directives / Part 28 | The actual directive, approval, issue and parliamentary tabling records are external instruments and excluded. The DVA's own s 18(2) duty remains in scope. | None for the directive text or tabling records. Complete only the DVA s 18(2) statutory formalisation. |


| U-025 | High — IN SCOPE (DVA text only) | Sections 2A and 2B reporting semantics | DVA s 2A and s 2B duties, triggers, recipients, risk-assessment reference, immunity and offence consequences remain in scope. Prescribed Form 2/Form 3 schemas, actual directives, information-retention practice and external service procedures are excluded; prescribed manner remains opaque where the Act so states. | Complete DVA-only source/version, semantic, proof/test and reverse-traceability review; do not build form schemas or external directive/procedure models. |


| U-026 | High — IN SCOPE (DVA text only) | Sections 3 and 3A arrest and evidence-entry semantics | DVA ss 3 and 3A statutory powers, duties, triggers and conditions remain in scope. CPA arrest/custody/release rules and National Instruction 7/1999 are external and excluded; their cross-references remain opaque. | Complete DVA-only source/version, semantic, proof/test and reverse-traceability review; do not formalise external arrest procedure or National Instructions. |


## CI status confirmation — 19 December 2026

The section 3/3A exact-code workflow [50411152816](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/50411152816) completed successfully for `9a1178063ade50492759ef05c51511c7ec432564`. This resolves the pending CI-status question only. It does not resolve any substantive legal/source blocker. The repository remains not release-ready pending the open checklist, especially full Act currency reconciliation, operative sections 4–19A, missing departmental/prosecutorial instruments and reports, form schemas, source-to-Lean coverage, semantic audit and independent legal review.


## U-027 — Section 4 and 4A operative procedure coverage — CLOSED FOR CURRENT-ACT MODEL/TRACEABILITY SCOPE

**Closure basis:** Batch 12 (AR-011–AR-020) accepted the 49 unique source units covering s 3A, s 4 and s 4A(1)–(8), with source/model/test and reverse module-to-source mapping. Batch 13 (AR-021–AR-030) accepted the s 4A(7)–(12) units and associated s 5/s 5A interfaces. Both batches passed exact-head full CI at `29ee5bc159d687514992fcd088ba8eae8f27a028` ([workflow 53110222352](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/53110222352)).

The current DVA-only implementation therefore covers the identified s 4 and s 4A operative procedure, jurisdictional gateways, actor/recipient links, prescribed-use and capture consumers, and mapped positive/negative/boundary regressions. The former U-027 worklist is superseded by the accepted AR batch matrices and A5 definition-consumer audit.

**Boundary:** this closes U-027's bounded current-Act implementation and traceability scope only. The whole-core Batch 16A–16F semantic-vacuity/cross-section audit, source-version/commencement holds, real-world evidence/authentication limits and independent South African legal review remain separate programme gates. Prescribed-form schemas, external service procedures and the actual SAPS National Instruction remain outside the DVA-only formalisation boundary where the Act refers to them opaquely.

## Additional unresolved issues — 19 December 2026

| ID | Priority | Issue | Current evidence | Required closure |
|---|---|---|---|---|
| U-028 | PARTIALLY CLOSED | Sections 5B–5C completeness | All 19 s 5B prescribed-use constructors now have typed operational joins with event/matter identity continuity. The four s 5B offence routes remain linked through `Section17ECSP` and s 17(3) actor penalties. `Section5CExistingAndReciprocalOrders` retains positive/negative fixtures for ss 5C(1)–(3), including role reversal, no-pending/different-party boundaries, joint-handling/adjournment/directions, non-urgent non-contradiction, urgent-override safeguards and same-court identity. Prescribed forms remain opaque; actual live provider-list evidence remains outside the DVA-only completion criterion. | Complete per-unit source/version/declaration traceability for ss 5B–5C, final extension/cancellation cross-scenario source review, and independent legal review. See `source/dva-section1-prescribed-s5b-full-operational-closure-2026-12-31.md`, `source/section5b-end-to-end-provider-link-2026-12-29.md` and `source/section5c-scenario-regression-audit-2026-12-29.md`. |
| U-029 | High — IN SCOPE (DVA text only) | Sections 7–16 DVA procedural and remedy semantics | Current DVA-only modules cover principal order terms, warrant/breach, weapon seizure, variation, attendance/publication, service, representation, costs and appeal interfaces. The previous references to external Firearms Control Act, Magistrates' Courts Act, Superior Courts Act and Criminal Procedure Act interfaces are not DVA completion work; those cross-references remain opaque. | Complete DVA-only nested-unit source/version dispositions, operative predicate/proof/test coverage, semantic-vacuity checks and reverse traceability for ss 7–16. No external statute formalisation or delegated-rule review. |
| U-030 | PARTIALLY CLOSED — IN SCOPE (DVA text only); external evidence quarantined | Section 6A repository-governance text and commencement boundary | The DVA s 6A statutory governance predicates are represented in the active DVA-only core. Its effective interval remains unresolved because Act 14/2021 s 28(1) requires a proclamation but the permitted source corpus does not provide the date. Actual administrator appointment, regulations, directives, parliamentary submissions and proclamation records are external evidence and excluded. | Complete only s 6A's DVA-text nested-unit semantic/proof/test and reverse-traceability review; preserve unresolved commencement. No appointment, directive, regulation, parliamentary-record or proclamation search. |
| U-031 | OUT OF SCOPE — QUARANTINED | National Instruction 7/1999 and revisions | The National Instruction, its 57-page contents, operational workflows and conflicts with DVA wording are external instruments and excluded. The DVA's own s 4A(12) and s 18(3) duties to issue instructions remain in scope; instruction content is opaque. | None for the National Instruction. Complete only DVA statutory text, proof/test and traceability review for the instruction-issuance duties. |
| U-032 | OUT OF SCOPE — QUARANTINED | Prescribed form field schemas | Forms 1–42 and Form 6A, field inventories, layouts, privacy flows and validation schemas are outside the permitted DVA source corpus. DVA references to prescribed forms remain opaque conditions where the Act requires them. | None. Remove form-schema work from the active denominator and public completion claims. |
| U-033 | IN SCOPE — current text; commencement unresolved | Current DVA s 17(1)(d) wording substituted by Act 15 of 2023 s 19 | The exact amendment text is collated and the active DVA-only predicate models the affidavit OR declaration route with material falsity AND wilfulness. Act 15 s 35(2) does not state a commencement date for s 19; no 3 April 2024 commencement date or historical selector is used. | Complete per-unit source-to-predicate/proof/test and reverse-traceability acceptance for the current text. Do not reconstruct historical offence versions or infer commencement. |
| U-034 | OUT OF SCOPE — QUARANTINED (external records only) | Actual section 18B and Part 28 instruments and reports | Actual departmental directives, Part 28 prosecution-policy instruments, approval/consultation records, parliamentary tabling evidence and operational reports are external materials and excluded. The DVA's own s 18B statutory issuance, consultation, minimum-topic, disciplinary and submission requirements, and s 18(2) duty, remain in scope and have active DVA-only models. | None for external instruments or reports. Continue only DVA-text semantic, proof/test and source traceability review. |

These issues are tracked in the controlling checklist. Passing Lean CI closes compilation and inventory verification only, not these legal/source dependencies.

| U-015 | High | R.3282 section 18A legal-effect and instrument currency | All nine directives in Gazette 48419 pp. 6–9 are now modelled. The Gazette establishes issuer and publication, but not the date/fact of prior parliamentary submission required by Act s 18A(2); later amendment/withdrawal and current Code of Conduct text are also unverified. | Obtain the Minister's pre-effect parliamentary submission and tabling record; verify effective date, subsequent amendment/withdrawal and current Code; independent legal review. |


| U-035 | OUT OF SCOPE — QUARANTINED (actual reports only) | Actual section 19A failure reports and recurring parliamentary records | Actual failure reports, parliamentary receipts, subsequent interval determinations and compliance evidence are not DVA law and are excluded. The DVA s 19A statutory submission and failure-reporting duties, actors and deadlines remain in scope in the active model. | None for actual reports or parliamentary records. Complete only DVA s 19A statutory source-to-model, proof/test and reverse-traceability review. |


| U-036 | OUT OF SCOPE — QUARANTINED (external directive only) | Actual section 18(2) Part 28 National Policy Directives | The contents, approval, consultation records, issue and parliamentary tabling of the actual directives are external instruments and excluded. The DVA's own s 18(2) statutory consultation/policy-direction duty is modelled in `DVAActOnly/MinisterConsumers.lean`; NDPP qualification and directive content remain opaque. | None for the actual directive or tabling records. Complete only DVA s 18(2) semantic, proof/test and traceability review. |


| U-037 | OUT OF SCOPE — QUARANTINED | National Instruction 7/1999 conflicts and operational interpretation | National Instruction wording and any SAPS correction/clarification are external instruments and excluded. The DVA's own s 3(2), s 3A and s 17 wording controls the DVA-only formalisation; external operational text is not imported or reconciled as a DVA proposition. | None for the National Instruction or SAPS clarification. Preserve the DVA statutory predicates and opaque external references. |


| U-038 | OUT OF SCOPE — QUARANTINED | Future currency checks for delegated tariffs and weapon-threshold determinations | R.3281, R.3283 and later delegated determinations are outside the permitted DVA source corpus. The DVA's own references to Gazette determinations remain opaque inputs. | None. No delegated-instrument currency monitoring is a DVA project completion task. |


| U-039 | OUT OF SCOPE — QUARANTINED | Exhaustive delegated-instrument discovery | Regulations, forms, tariffs, directives, determinations and other delegated instruments are outside the permitted corpus. The DVA's statutory powers and references to those instruments remain in scope only as expressed in Act 116 and its amending Acts. | None. No exhaustive delegated-instrument or Gazette discovery task. |


| U-040 | OUT OF SCOPE — QUARANTINED | Prescribed form inventory metadata and field schemas | Form titles, versions, page locators, issuer classification, field metadata and court/public availability are outside the permitted DVA corpus. DVA prescribed-form references remain opaque. | None. Remove form metadata and schemas from the DVA completion denominator. |


| U-041 | OUT OF SCOPE — QUARANTINED | R.3289 regulations and their operative semantics | Domestic Violence Regulations and their amendment instruments, including R.3289, are delegated legislation and excluded. DVA ss 18A, 18B and 19 statutory duties and references to regulations remain in scope; the content and validity of regulations are not modelled. | None for regulations. Complete only the DVA Act's own statutory text and traceability review. |


| U-042 | OUT OF SCOPE — QUARANTINED | Detailed Form 6 and Form 6A page/field validation | Prescribed forms, field schemas, coordinates, conditionality, validation and privacy/service flows are excluded. | None. No form-schema completion is required. |


| U-043 | IN SCOPE — current text only; historical redline excluded | Current amended Act source reconciliation | The current wording is derived from Act 116/1998 and the provisions of amending Acts that amend it; the current currency check identifies Act 15 of 2023 as the latest amendment. The full historical version-by-version redline is not a deliverable. Proclamation-dependent effective intervals remain unresolved. | Complete proportionate current-text source-to-model reconciliation and disposition of identified transcription discrepancies. Do not reconstruct historical versions or import proclamation-derived dates. |
| U-044 | OUT OF SCOPE — QUARANTINED | Parliamentary answer and actual report corpus for ss 18B and 19A | Parliamentary questions, answers, receipts and actual departmental reports are external records, not DVA statutory sources. The Act's own s 18B and s 19A duties remain in scope. | None for parliamentary answers or actual reports. Complete only the DVA statutory predicates and traceability. |


| U-045 | OUT OF SCOPE — QUARANTINED | Delegated instrument headings and chronology | Regulation/form titles and delegated-instrument commencement chronology are outside the permitted DVA corpus. The DVA Act's own headings and text-version operations remain in scope; commencement is assigned only where the permitted Act text expressly supplies it. | None for regulation/form title or chronology validation. Complete only DVA Act source and text-version traceability. |


| U-046 | OUT OF SCOPE — QUARANTINED | Form 6 detailed field schema | Form field groups, page coordinates, repeatability, requiredness, signatures, validation and privacy/service flows are prescribed-form content and excluded. | None. No form schema is part of DVA completion. |


| U-047 | OUT OF SCOPE — QUARANTINED | National Instruction topic/page coverage | The National Instruction's topic/page structure and paragraph-level workflows are external instrument content and excluded. The DVA's own instruction-issuance duties remain in scope. | None for National Instruction coverage. Continue only the DVA Act's own statutory review. |


| U-048 | OUT OF SCOPE — QUARANTINED (actual records only) | Actual section 18(5) submissions and periodic reports | Actual first instruments, parliamentary submissions, periodic reports and receipt records are external evidence and excluded. The DVA s 18(5) statutory duties, actors, periods and required report content remain in scope. | None for actual submissions/reports. Complete only the DVA s 18(5) text-to-model, proof/test and reverse-traceability review; do not infer compliance from missing records. |


| U-049 | OUT OF SCOPE — QUARANTINED | R.7372 regulations and associated parliamentary submission | R.7372 and its submission/committee records concern delegated regulations and are outside the permitted DVA Act corpus. The DVA s 19A(2) statutory submission and failure-reporting duties remain in scope. | None for R.7372 or its parliamentary records. Complete only the DVA s 19A statutory review. |
| U-050 | OUT OF SCOPE — QUARANTINED | NPA directive tabling record | Actual NPA directives and parliamentary tabling records are external materials and excluded. The DVA's s 18(2) duty remains in scope and is represented in the DVA-only model. | None for NPA directives or tabling proof. Complete only the DVA s 18(2) statutory review. |
| U-051 | OUT OF SCOPE — QUARANTINED | National Instruction terminology and alleged drafting error | National Instruction wording and any SAPS erratum/clarification are external instrument matters and excluded. The DVA-only formalisation does not import or correct the National Instruction. | None. Preserve the DVA statutory wording and leave the external instrument outside scope. |


| U-052 | OUT OF SCOPE — QUARANTINED (external statutes) | FCA s 102 and CPA ss 181/183 interfaces | External Firearms Control Act and Criminal Procedure Act rules, Registrar processes, witness interfaces and National Instruction material are outside the permitted DVA source corpus. The DVA's own Schedule instructions that amend the FCA are in scope and are formalised only as literal DVA Schedule instructions; the external target Acts are not formalised. | None for external FCA/CPA procedures. Continue only the DVA Schedule instruction review under AR-091. |

| U-053 | RESOLVED (29 Dec 2026) | DVA s 1 enacted wording versus secondary Justice consolidation | Act 14 of 2021 s 2 is the permitted enacted source and expressly retains “stalking” in the harassment definition while deleting the standalone stalking definition and separate list item. The Justice consolidation is a secondary comparison text and is excluded from the DVA source corpus. The working transcription and Lean harassment mechanism preserve the enacted Gazette wording. Other recorded consolidation differences are likewise resolved by using the enacted DVA text. | Closed for DVA formalisation. No external clarification, corrigendum search or secondary consolidation is required or used. Preserve the secondary-publication variance as historical provenance only. |


| U-054 | OUT OF SCOPE — QUARANTINED (proclamation metadata) | Act 31/2008 Proclamation R.41 publication-date metadata conflict | Proclamation R.41 and Government/secondary metadata about its publication are outside the permitted source corpus. The DVA s 1 “court” text-version operation remains in scope; its commencement interval is unresolved because Act 31/2008 s 11(1) requires an excluded proclamation. | None for proclamation metadata. Preserve the DVA text-version sequence without an effective date in `source/dva-provision-version-interval-register.md`. |
| U-055 | High — routing closed; semantic acceptance open | Active DVA-only module alignment for B2 AR-001–AR-093 | All **93/93** ActRule rows now map to exact active `DVAActOnly` declarations imported by `DomesticViolenceActCore`; the 93-row alignment audit and B2 crosswalk are updated. Exact-head full CI [52494207544](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/52494207544) passed at code head `599b407501fd341bd7aa9cd1fd3dec265b59041e`, including full Lean build and executable model inventory. | Complete element-by-element statutory comparison for each AR row, nested source-unit mapping, source/version acceptance, positive/negative/boundary proof/test dispositions, and reverse traceability. Declaration routing is not semantic completion. See `source/b2-active-module-alignment-audit-2026-12-29.md`. |

## U-055 — DVA s 6A commencement not established (20 December 2026)

**Severity:** High  
**Category:** Primary-source / commencement  
**Anchor:** Act 14 of 2021 s 12 (inserting DVA s 6A); Act 14 s 28; Proclamation R.117 of 2023, GG 48419.

Proclamation R.117 expressly fixes 14 April 2023 as the commencement date for Act 14 of 2021 **with the exception of section 6A**. A targeted 20 December 2026 review again found no later Gazette proclamation expressly commencing section 6A. New implementation evidence does not alter that legal result: the Department of Justice 2025/2026 Annual Report (progress as at June 2026) says Integrated Electronic Repository development was achieved, Phase 2 was finalised, and the administrator still had to be hired. The Minister's 3 December 2025 National Assembly reply also described section 6A as the outstanding section dealing with the administrator and repository.

**Disposition:** do not assign DVA s 6A an effective start date of 14 April 2023. Preserve its status as enacted but not verified as commenced. Treat project development, Phase 2 completion and administrator recruitment as implementation milestones, not commencement instruments. Do not infer that the exception suspends repository-capture obligations independently imposed by other DVA provisions that did commence.

**Closure evidence required:** locate and inspect the primary Gazette instrument expressly proclaiming commencement (if issued), record its exact date and scope, and update the effective-version chronology. The negative search is bounded evidence only and does not prove that no proclamation exists.

Source audit: `source/section-6a-commencement-status-update-2026-12-20.md`; also `source/act14-2021-sections-9-to-18-amendment-audit.md`.

**Follow-up source check (22 December 2026):** a further targeted search of the official Justice and South African Government domains for a section 6A commencement proclamation located no later instrument. The official R.117/2023 Gazette remains explicit that 14 April 2023 commencement excludes section 6A. Current official consolidated material continues to label the section's commencement as “to be proclaimed”. This is an updated bounded negative search, not proof that no later proclamation exists. No effective date has been assigned.

**Follow-up source and model check (24 December 2026):** the Justice Department's official Gazette notices index was refreshed. Its 2026 archive is labelled current as at 7 December 2026 and the displayed entries run through 4 December 2026 (GG 55824); none is a DVA s 6A commencement proclamation. The current South African Government DVA Act page continues to list the five identified amending Acts, and the Justice consolidated Act continues to state its update boundary as GG 48419 of 14 April 2023. This is a bounded index result, not universal absence proof. The source audit now records this refresh in `source/section-6a-commencement-audit-2026-12-19.md`.

The Lean commencement evidence gate was also hardened: all five evidence locators must be non-empty before the evidence-derived status can become `commenced`; regressions reject missing Gazette-source and express commencement-date values. This is structural validation only, not authentication. Exact-head full CI [51612370815](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/51612370815) passed. Formalisation record: `source/section-6a-proclamation-evidence-completeness-formalisation-2026-12-24.md`. U-055 remains open until a valid commencement proclamation is located and inspected.


**Current-status re-check — 31 December 2026:** the official Justice consolidated Act PDF continues to mark s 6A as pending insertion/commencement with the date not determined; Proclamation R.117/2023 expressly excepts s 6A; and the Minister's 3 December 2025 National Assembly reply still describes s 6A as outstanding and identifies proclamation as a remaining step. A targeted official-domain search on 31 December 2026 found no later commencement proclamation. This is bounded negative-search evidence, not proof that no later Gazette instrument exists. Source record: `source/current-act-currency-check-2026-12-31.md`. U-055 remains open; do not assign an effective date absent the primary Gazette instrument.

**Official-source recheck — 2 January 2027:** rechecked the official Justice consolidated Act, the official R.117/2023 Gazette, the South African Government Act 14 page and the Minister's 3 December 2025 parliamentary reply. No later s 6A commencement proclamation was located; the Justice Domestic Violence page continues to link the Act and 2023 regulations but does not identify a later commencement instrument. This remains bounded negative evidence only. Source record: `source/section-6a-commencement-status-recheck-2027-01-02.md`. U-055 remains OPEN.

## U-056 — Transitional application to pending DVA proceedings requires legal qualification (20 December 2026)

**Severity:** High  
**Category:** Amendment chronology / temporal interpretation  
**Anchors:** Act 31 of 2008 s 9(1); DVA s 5C inserted by Act 14 of 2021 s 10; Act 14 s 28 and Proclamation R.117 of 2023; Act 15 of 2023 s 19.

The source register at `source/transitional-and-savings-effects-register.md` identifies three distinct questions that must not be collapsed:

1. Whether Act 31/2008 s 9(1), which preserves proceedings instituted in former Administration Amendment Act 9 of 1929 s 10 courts and left unconcluded at commencement, applies to a particular DVA proceeding instituted in such a court before 9 August 2010.
2. Whether DVA s 5C, commenced 14 April 2023, applies to a matter already pending on that date where another s 5(1) application between the same parties is pending or an existing order may bear on the application.
3. How the Act 15/2023 s 19 substitution of DVA s 17(1)(d), effective 3 April 2024, applies to conduct or prosecutions spanning that date.

The source texts establish the provisions and dates but do not settle these case-sensitive temporal questions. Act 1/2011 s 35(6) is separately classified as an ICD/Secretariat institutional transition; it is not treated as a general DVA proceeding saving.

**Disposition:** no retrospective or savings selector is coded. Preserve the effective text versions and require South African legal analysis against the facts of any affected proceeding. Do not infer that silence in an amending Act creates a saving or that a procedural provision necessarily applies retrospectively in every posture.

**Closure evidence required:** a reasoned legal memorandum addressing each statutory transition and its scope, supported by primary sources and representative procedural postures; any resulting model must encode the legal rule and boundary cases rather than a blanket retroactivity assumption.

Source record: `source/transitional-and-savings-effects-register.md`.

## U-057 — RESOLVED: section 1 violence-form qualification predicates (20 December 2026)

**Severity at discovery:** High  
**Category:** A5 definition-to-model completeness  
**Anchors:** DVA s 1(1), constituent forms within the definition of “domestic violence”.

The initial audit found four categories represented only by ViolenceForm/mechanism enums: physical abuse, economic abuse, harassment and spiritual abuse. This was a genuine semantic coverage gap because an enum alone did not encode the statutory qualifying conditions.

**Resolution implemented:**
- Physical abuse now requires complainant-directed conduct; substance-administration alternatives additionally require a qualifying statutory substance class and absence of consent.
- Economic abuse now preserves all five statutory routes and their distinct legal-entitlement/necessity, property-interest/permission, unauthorised-use and coercion conditions.
- Harassment now preserves the special unreasonableness and belief-of-harm threshold for following/loitering, complainant-only routes, unreasonable property interference, and distinct disclosure effects for communications to the complainant and to another person.
- Spiritual abuse now requires complainant-directed conduct across its alternatives; hatred advocacy also requires the religious/spiritual-belief nexus and incitement to cause harm. Prevention of constitutional freedom/external manifestation and manipulation to justify/rationalise abuse remain separate routes.
- DomesticViolenceFormEvidence maps all sixteen constituent evidence constructors to the corresponding ViolenceForm value. DomesticViolenceDefinitionQualifies requires form/classification agreement, satisfaction of the constituent predicate, and the paragraph (j) residual condition only when the residual constructor is selected.
- Positive, negative and boundary regressions cover the statutory qualifiers, target restrictions, disclosure-effect distinctions, form mismatch and missing residual paragraph (j) threshold.

**Verification:** exact-head CI passed in [run 50562262392](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/50562262392) for commit `32c6259552ba0f3f5c2cc5b1a342c4d5ad37d1eb`, including whitespace, proof-hole scan, Lake resolution, Lean build and executable model inventory. Two intermediate runs failed because the evolving SpiritualAbuseFacts record shape had not yet been propagated to every Verification example; the missing field was corrected and the final exact-head run passed.

**Disposition:** this specific four-predicate/composition gap is resolved. A5 remains partial: complete 52-term cross-section reconciliation, functionary-route linkage, incorporated-definition version intervals, historical definitions and source discrepancies remain open.

Source records: `source/section-1-zero-hit-definition-use-disposition.md`; `source/section-1-defined-term-textual-use-inventory.md`.


## U-058 — RESOLVED: DVA s 18(5)(d) over-inclusive consolidated text (20 December 2026)

**Severity at discovery:** High  
**Category:** A1 primary-source transcription / A2 amendment lineage  
**Anchor:** Act 1 of 2011 Schedule 1 item 1(b); DVA s 18(5)(d).

The working consolidated text retained original s 18(5)(d)(i) and (ii) (complaints received; disciplinary proceedings and decisions) alongside the 2011 replacement's subparagraph (iii). The official Gazette says paragraphs (c) and (d) are substituted. The replacement paragraph (d), on GG 34298 printed pp. 34 and 36, contains the six-monthly reporting lead-in and only subparagraph (iii), concerning steps taken following Secretariat recommendations.

**Resolution:** removed original subparagraphs (i) and (ii) from `source/domestic-violence-act-116-of-1998.md`; corrected the 2011 amendment audit and s 13–22 lineage record; created `source/section-18-5d-gazette-substitution-correction.md` with the Gazette locator, page-image verification and temporal boundary. Act 14/2021 s 23 does not amend s 18(5)(d).

**Verification:** the official Gazette page images and text layer were compared. The correction is limited to the enacted replacement text; the legal effect on historic reporting obligations, reports already submitted or administrative practice is not decided.

**Disposition:** the identified transcription discrepancy is resolved. A1/A2 remain open for the wider source reconciliation and historical-version map.

Sources: Act 1 of 2011, GG 34298, Schedule 1 item 1(b), https://www.gov.za/sites/default/files/gcis_document/201409/a12011.pdf ; `source/section-18-5d-gazette-substitution-correction.md`.

## U-059 — Section 4A clerk continuity: model token versus real-world identity (23 December 2026)

**Severity:** Medium  
**Category:** Actor identity / evidence provenance

**Model-level status:** the identified gap between s 4A(4) processing and the s 4A(6)–(11) notice lifecycle has been addressed by `Section4AClerkContinuityLink` in `WholeAct.lean`. `Section4AProcessingFacts` now carries a clerk correlation token; the composite link requires the exact processing record to be the one consumed by `Section4ClerkDefinitionLink`, requires the same s 1 clerk qualification across the two links, and requires equality of the processing and notice-administration tokens. The mismatch theorem rejects unequal tokens.

**Remaining boundary:** `Nat` is an opaque in-model correlation token. Its equality does not prove real-world identity, uniqueness, authentication, actual appointment or the truth of the appointment evidence. Those are source/evidence and operational identity controls, not established by this formal predicate. The wider clerk-use inventory across the Act and delegated instruments remains open.

**Evidence:** `Application.lean` (`Section4AProcessingFacts`, `Section4AClerkAdministrationFacts`); `WholeAct.lean` (`Section4AClerkContinuityLink`, `Section4AClerkContinuityLinkedCompliant`). The initial exact-head run 51259590363 caught an identity-equality orientation error in the projection theorem; that proof was corrected in commit `a72e43b9b1541e98eeb5601998d4e2abc4dee5b0`. Corrected exact-head CI passed in [run 51259730831](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/51259730831), including the aggregate Lean build and executable inventory. The remaining U-059 boundary is evidence provenance and real-world identity/authentication, not model-level token continuity.


## U-028 follow-up — section 5B service/response sequence refinement (23 December 2026)

The former gap between a response-period value and the service event has been addressed at the model boundary by Section5BDirectionServiceCompletion and Section5BDirectionServed in DomesticViolence/Section5BServiceTiming.lean. The new service-linked default, extension and cancellation predicates cannot be satisfied before actual prescribed service or completed court-authorised alternative service. Provider extension/cancellation applications are also gated by the prescribed manner, affidavit and prescribed form.

**Resolved narrowly:** service completion as a precondition to the modelled response clock.

**Still open under U-028:** the provider application and court-decision lifecycle is not yet fully correlated to the same direction/service record; the base component predicates remain independently expressible; ordinary-court-day arithmetic is not implemented; the downstream offence route must consume the service-linked clock; same-direction application/decision correlation and typed outcome handling under subsection (4) remain open; and the complete subsection/form/provider-list/service/costs scenario audit remains open. Exact-head CI passed in [run 51314594496](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/51314594496) for `475431e47e4b16b054d8600e7c1d5bb00305bc2a`.


## U-028 follow-up — section 5B(11)(a) offence consumer linkage (23 December 2026)

The service-linked response model now has a bounded s 5B(11)(a) failure-to-furnish route that projects into the existing s 17(3) provider/employee offence interface. It distinguishes the five-ordinary-court-day default from a valid further five-day extension and excludes a direction cancelled by the court or information already furnished.

**Resolved narrowly:** model-level connection of completed service, response-period expiry and the s 5B(11)(a) offence branch.

**Still open:** correlation of provider extension/cancellation applications and court decisions to the same direction/service record; evidence provenance for service and non-furnishing; ordinary-court-day arithmetic; equivalent semantic/scenario audits for s 5B(11)(b)–(d); same-direction application/decision correlation under s 5B(4); and the wider U-028 source/form/provider-list/service/costs audit. Exact-head workflow 51315251205 passed for b6620db6d7dd026efb75788c45def36cf5605041, including the executable inventory. The preceding tuple-projection failure was corrected.


## U-028 follow-up — section 5B(4) outcome notice manner (23 December 2026)

The provider-decision predicate now requires both prescribed form and prescribed manner when the court communicates the outcome of an application under s 5B(3)(b). A negative regression rejects form-compliant but manner-deficient notification.

**Resolved narrowly:** omission of the prescribed-manner limb from the s 5B(4) provider outcome notice predicate.

**Still open:** correlation of the provider application, additional affidavit evidence, court decision, extension/cancellation outcome and service/direction record; typed application-kind and outcome; factual proof of service/non-furnishing; ordinary-court-day arithmetic; and equivalent s 5B(11)(b)–(d) audits. Exact-head code CI passed in [run 51316065504](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/51316065504); documentation-head CI passed in [run 51316208005](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/51316208005).


## U-061 — Section 18(1) related-person target definition-use link — RESOLVED NARROWLY (23 December 2026)

**DVA anchors:** s 1(1), “related person”; s 18(1), aggravating injury/weapon-threat targets. **Source:** Act 14 of 2021 ss 2 and 23(a), GG 45824; commencement 14 April 2023 under Proclamation R.117.

The previous `Section18AggravatingFacts` used undifferentiated propositions for harm or threat against “the complainant or a related person”. Those propositions did not identify the target or establish that a related-person target met the statutory definition relative to the complainant.

**Resolution:** the model now separates complainant-targeted facts from typed related-person evidence for grievous bodily harm, dangerous wound and weapon threat. The prosecution record carries the complainant identity. Every related-person target record must match that complainant and satisfy `IsRelatedPersonByStatutoryDefinition` (family member, household member or court-assessed close relationship). The existing weapon-class gate remains active for weapon threats; the complainant-only route and independent s 17(1)(a) offence class are preserved.

**Regressions:** positive examples exercise each of the three related-person target routes (grievous bodily harm, dangerous wound and weapon threat); negative examples reject a target with no qualifying statutory relationship and a target whose relationship evidence refers to another complainant. Exact-head CI passed in [run 51349118350](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/51349118350) for code head `3a6fd479f63ed3a0e0b5566ed4023c9e831bbf14`.

**Remaining boundary:** this resolves only the s 18(1) consumer link. It does not establish the underlying relationship facts, authenticate identity tokens, complete all s 18(1) proof/authorisation semantics, or close the wider A5 52-term use audit. No Firearms Control Act formalisation or other adjacent-statute expansion is undertaken.


## U-062 — Section 1 child-in-care complainant extension lacked age qualification / s 4(1) consumer link — RESOLVED NARROWLY (23 December 2026)

Anchors: DVA s 1(1), “complainant” and “child”; s 4(1)(a), as substituted by Act 14 of 2021 s 7, GG 45824, printed pp. 22–24; commencement 14 April 2023 under Proclamation R.117/2023.

Finding: ComplainantDefinitionAssessment previously accepted personIsChildInCareOfPrincipal without consuming the section 1 under-eighteen child threshold. Separately, s 4(1)(a)'s “any complainant” applicant condition was represented by a Boolean and was not connected to the section 1 definition.

Resolution: IsChild is now a shared core predicate in Model.lean. ComplainantDefinitionAssessment carries the assessed person's age and requires under-eighteen status for the child-in-care alternative; the principal complainant's domestic relationship and subjected/allegedly-subjected status remain necessary. Section4ComplainantDefinitionLinkedCompliant binds the identified applicant to the assessed complainant and retains the complete s 4(1) application conditions.

Regressions: principal complainant and 17-year-old child-in-care positive cases; wrong-applicant identity, age-18 and missing principal status negative cases.

Verification: exact-head CI passed in [run 51354414540](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/51354414540) for code head `b55dd85c8074430a0b5010a9c43a9c48e9d9cfb8`; pinned Lean 4.19.0, whitespace/proof-hole checks, full 74-target build and executable inventory all succeeded. The earlier run 51353909478 exposed two unexpanded `IsChild 17` simplification goals; the regression proofs were corrected without weakening the statutory predicate.

Boundary: this resolves only the s 4(1)(a) definition-use link and the child-in-care age condition. It does not close the s 4(3) representative route, s 4(4) independent child route, historical section 1 versions or the complete A5 consumer audit.


## U-063 — Section 1 child definition not consumed by s 4(4) independent application capacity — RESOLVED NARROWLY (23 December 2026)

Anchors: DVA s 1(1), “child”; s 4(4), as substituted by Act 14 of 2021 s 7, GG 45824, printed pp. 22–24; commencement 14 April 2023 under Proclamation R.117/2023.

Finding: the s 4 source collation recorded the independent child-application route, but no dedicated capacity predicate connected the defined under-eighteen child class to either permitted applicant route.

Resolution: Section4ChildApplicationCapacityAvailable requires the child to be under eighteen and the applicant either to be the child or to act on the child's behalf. The predicate does not make parental, guardian or other-person consent/assistance a precondition. It remains separate from s 4(1)(a) complainant status and s 4(3) representative eligibility.

Regressions: child aged 17 applying personally and another person acting on behalf are accepted; age 18 and an adult not acting on behalf are rejected.

Exact-head Lean CI passed in [run 51354970097](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/51354970097) for code head `04df62a5ab808621a7ee9e07f18f90ce2d430a25`, including pinned Lean 4.19.0, whitespace/proof-hole checks, full 74-target build and executable inventory.

Boundary: this resolves the s 4(4) capacity link only, not the full application procedure or the wider A5 consumer/version audit.


## U-058 — Section 1 weapon definition / section 9 custody consumer correspondence (23 December 2026)

**Severity:** Medium  
**Category:** A5 definition-to-use traceability  
**Anchors:** DVA s 1(1), definition of “weapon”; ss 9(2)–(3), as substituted by Act 14 of 2021 ss 2 and 15, effective 14 April 2023.

**Prior gap:** the definition predicate `IsDvaWeapon` represented the two statutory qualification routes, and the section 9 custody model represented two custody classes, but no explicit consumer link required the same item to satisfy the definition and follow the corresponding custody regime.

**Implemented:** `Section9CustodyClassForWeapon` maps the six FCA-referenced paragraph (a) categories to the s 9(2) route and the residual-object paragraph (b) category to the s 9(3) route. `Section9WeaponDefinitionLink` requires definition qualification, same-item identity and the matching custody class. Positive and negative regressions are recorded in `DomesticViolence/Verification.lean`.

**Source:** `source/section-1-weapon-definition-section-9-consumer-link.md`, read with `source/section-9-exact-gazette-collation.md` and the section 1 omission/definition collation.

**Disposition:** resolved narrowly at the model/traceability level; not a closure of A5, E2 or the general Firearms Control Act interface. Exact-head Lean CI passed in [run 51359391528](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/51359391528) for regression commit `740fe15b37cf8b8bde154da9e3bf03579b4a4d96`, including pinned Lean 4.19.0 installation, whitespace and proof-hole checks, the full formalisation build and executable model inventory. The technical-verification subtask is therefore closed; the substantive gap is resolved narrowly. This does not close A5 or the wider external-law interface.


## U-064 — Section 1 communication definitions / section 7(1)(gA) consumer correspondence (23 December 2026)

**Severity:** Medium  
**Category:** A5 definition-to-use traceability  
**Anchors:** DVA s 1(1), “electronic communication” and “communication”; s 7(1)(gA), substituted by Act 14 of 2021 ss 2 and 13(a), GG 45824; effective 14 April 2023.

**Prior gap:** the s 1 definitions represented electronic and general communication as distinct concepts, and the s 7 prohibition catalogue represented a specified-communication prohibition, but no explicit link required the correct definition branch to be consumed by that prohibition.

**Implemented:** `Section7CommunicationEvidence` is a disjoint evidence sum for electronic communication and non-electronic communication. `Section7CommunicationDefinitionLink` requires the s 7(1)(gA) prohibition, an order-specified communication, same-item identity and satisfaction of the selected s 1 definition. Regressions cover both positive branches and the order-specification, identity, object-classification and wrong-prohibition negatives.

**Source:** `source/section-1-communication-definition-section-7-consumer-link.md`, read with the exact s 1 definition collation and `source/section-7-exact-gazette-collation.md`.

**Disposition:** resolved narrowly at model/traceability level. Exact-head Lean CI passed in [run 51367606350](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/51367606350) for regression commit `05792992103152b655c55ac837314307dd71b885`. Pinned Lean 4.19.0 installation, whitespace validation, proof-hole scan, Lake resolution, full formalisation build and executable model inventory all passed. The technical-verification subtask is closed; the substantive gap is resolved narrowly. This does not close A5, A1/A2/A3 or the ECA interface. This does not close A5, A1/A2/A3 or the ECA interface.


## U-065 — Medical-practitioner functionary route must consume HPA registration — RESOLVED NARROWLY

**Severity:** Medium  
**Category:** A5 definition-to-use traceability  
**Anchors:** DVA s 1(1), definitions of “medical practitioner” and “functionary”; s 2A(2); s 4(3). Act 14 of 2021 s 2, GG 45824 printed p. 14; effective 14 April 2023 under Proclamation R.117/2023.

**Prior gap:** `MedicalPractitionerQualification` / `IsDvaMedicalPractitioner` represented the incorporated Health Professions Act registration condition, but `FunctionaryQualification.registeredMedicalPractitioner` was a bare proposition. Existing aggregate functionary links at ss 2A(2) and 4(3) did not bind that specific direct route to the typed registration predicate.

**Implemented:** `FunctionaryMedicalPractitionerRouteCoherent` requires the typed medical-practitioner qualification whenever the corresponding functionary route is asserted. `Section2AFunctionaryMedicalPractitionerDefinitionLink` and `Section4RepresentativeMedicalPractitionerDefinitionLink` carry this condition through the two existing consumers. Positive and negative regressions are in `DomesticViolence/Verification.lean`. Source note: `source/section-1-medical-practitioner-functionary-consumer-link.md`.

**Disposition:** resolved narrowly at model/traceability level. The initial run 51370672968 identified a namespace-placement error in the appended Verification examples; this was corrected. Corrected code head `4149c0e8eea8491f93d6d745e4d88a77c5005f8d` passed exact-head CI in [run 51371084253](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/51371084253), including the full executable model inventory. The technical-verification subtask is closed. Registration and identity remain evidence inputs; the Health Professions Act is not formalised generally. This issue does not close A5 or E2.


## U-066 — Social-worker functionary route must consume registration — RESOLVED NARROWLY

**Severity:** Medium  
**Category:** A5 definition-to-use traceability  
**Anchors:** DVA s 1(1), definitions of “social worker” and “functionary”; ss 2A(2) and 4(3). Act 14 of 2021 s 2, GG 45824 printed p. 16; effective 14 April 2023 under Proclamation R.117/2023.

**Prior gap:** the s 1 social-worker definition and `SocialWorkerQualification` / `IsDvaSocialWorker` predicate were represented, but `FunctionaryQualification.qualifiesAsSocialWorker` was a bare proposition. The aggregate functionary links at ss 2A(2) and 4(3) did not bind that direct branch to registration under Social Service Professions Act s 17.

**Implemented:** `FunctionarySocialWorkerRouteCoherent` requires the typed registration qualification when the direct social-worker functionary route is asserted. `Section2AFunctionarySocialWorkerDefinitionLink` and `Section4RepresentativeSocialWorkerDefinitionLink` carry the condition through the two consumers. Regressions cover positive/negative route qualification and both consumers. Source: `source/section-1-social-worker-functionary-consumer-link.md`.

**Disposition:** resolved narrowly at model/traceability level. Exact-head CI passed in [run 51371759766](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/51371759766) for regression commit `ec2764228e05c3aea83db557c8242898647a89d1`, including the full executable model inventory. The technical-verification subtask is closed. Registration and identity remain evidence inputs; the external Act is not formalised generally. This issue does not close A5 or E2.


## U-067 — Educator functionary route must consume the DVA educator qualification — RESOLVED NARROWLY

**Severity:** Medium  
**Category:** A5 definition-to-use traceability  
**Anchors:** DVA s 1(1), definitions of “educator” and “functionary”; ss 2A(2) and 4(3).

**Prior gap:** the DVA educator definition was typed as `EducatorQualification` / `IsDvaEducator`, but `FunctionaryQualification.educator` remained a bare proposition. The aggregate functionary links at ss 2A(2) and 4(3) did not bind the direct educator branch to the defined institution/activity scope.

**Implemented:** `FunctionaryEducatorRouteCoherent` requires the typed educator qualification whenever the educator branch is asserted. `Section2AFunctionaryEducatorDefinitionLink` and `Section4RepresentativeEducatorDefinitionLink` carry that condition through the two consumers. Regressions cover positive/negative route qualification and both consumer projections. Source: `source/section-1-educator-functionary-consumer-link.md`.

**Disposition:** resolved narrowly at model/traceability level. Exact-head CI passed in [run 51372258609](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/51372258609) for regression commit `d1fad4796ff381c25c55c4a8ea4fc7699c0166c4`, including the full executable model inventory. The technical-verification subtask is closed. Institution and activity facts remain evidence inputs; the external education statutes are not formalised generally. This issue does not close A5 or E2.


## U-068 — Care-giver functionary route must consume the defined age and care/contact test — RESOLVED NARROWLY

**Severity:** Medium  
**Category:** A5 definition-to-use traceability  
**Anchors:** DVA s 1(1), definitions of “care giver” and “functionary”; ss 2A(2) and 4(3).

**Prior gap:** `IsCareGiver` represented the strict over-eighteen threshold and alternative daily-needs/substantial-contact limbs, but `FunctionaryQualification.careGiver` was a bare proposition. The aggregate functionary links did not bind the direct care-giver branch to that typed qualification.

**Implemented:** added `CareGiverQualification` / `IsDvaCareGiver`, reusing `IsCareGiver`; added `FunctionaryCareGiverRouteCoherent`, `Section2AFunctionaryCareGiverDefinitionLink` and `Section4RepresentativeCareGiverDefinitionLink`. Regressions cover a qualifying adult, age-18 rejection and both consumers. Source: `source/section-1-care-giver-functionary-consumer-link.md`.

**Disposition:** resolved narrowly at model/traceability level. Exact-head CI passed in [run 51372834955](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/51372834955) for regression commit `8b6c17f351b38eacceb480e3088dd51f77a3ca70`, including the full executable model inventory. The technical-verification subtask is closed. Factual age, care and contact evidence remain external inputs. This issue does not close A5 or E2.


## U-069 — Generic functionary consumers could bypass typed direct-route evidence — RESOLVED NARROWLY

**Severity:** Medium  
**Category:** A5 definition-to-use model integrity  
**Anchors:** DVA s 1(1), definitions of “functionary”, “medical practitioner”, “social worker”, “educator” and “care giver”; ss 2A(2), 4(3); GN R.3289 regulation 4(1).

**Prior gap:** the initial route-specific wrappers for the medical-practitioner, social-worker, educator and care-giver branches were optional. The canonical `IsFunctionary` predicate still accepted the four corresponding bare propositions, allowing the original generic s 2A, s 4(3) and regulation 4 links to bypass the typed wrappers.

**Implemented:** `FunctionaryQualification` now carries optional typed evidence for all four direct routes. `IsFunctionary` requires the relevant route flag, a matching embedded evidence value and satisfaction of the corresponding section 1 predicate. Existing generic consumers inherit this condition. Route-specific wrappers require equality with the embedded evidence. Four negative regressions reject unsupported bare flags. Source: `source/section-1-functionary-canonical-typed-route-evidence.md`.

**Disposition:** resolved narrowly at canonical model/consumer level. Exact-head CI passed in [run 51374992843](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/51374992843) for code head `16c27471103dae5d06d6c647de7bb99a224b1ca3`, including the full executable model inventory. This closes only the bypass for the four direct occupational/care routes. It does not close A5, external-enactment version work or A1/A2/A3.


## U-070 — Emergency monetary relief definition not consumed by section 7(4) — RESOLVED NARROWLY (23 December 2026)

Severity: Medium  
Category: A5 definition-to-use traceability  
Anchors: DVA s 1(1), “emergency monetary relief”, substituted by Act 14 of 2021 s 2, GG 45824 printed folios 10–11; s 7(4), original Act 116 of 1998, GG 19537 printed folio 10; commencement of the substituted definition 14 April 2023 under Proclamation R.117 of 2023.

Prior gap: QualifiesAsEmergencyMonetaryRelief represented the two statutory branches, and Section7EmergencyReliefPermitted represented the s 7(4) discretion and order effects, but the section 7 consumer did not require an ordered relief item to satisfy the section 1 definition.

Implementation added: Section7EmergencyReliefDefinitionLink requires a qualifying typed compensation or maintenance category whenever relief is ordered. The no-order route requires no relief-kind evidence, preserving discretion. The existing financial-needs/resources and civil-judgment conditions remain required for an order.

Regressions added: both positive branches; compensation causation failure; maintenance duty-of-care failure; missing category evidence when relief is ordered; and no-order/no-evidence boundary.

Source records: source/section-1-electronic-disclosure-emergency-relief-audit.md; source/section-1-emergency-monetary-relief-emotional-abuse-exact-collation.md; source/section-7-exact-gazette-collation.md.

Disposition: resolved narrowly at model/consumer/verification level. Corrected exact-head CI passed in [run 51377000145](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/51377000145) for code head 35de430956d93198f1e84fd9e703c9bd6a352ca1, including the full pinned Lean workflow and executable model inventory. The initial run 51376893928 caught an incorrect compensation constructor in the new regression fixture; the fixture was corrected before the passing run. The Maintenance Act remains an external evidence/version dependency; no general Maintenance Act formalisation is implied. This does not close A5, the wider 52-term audit or A1/A2/A3.

**Act-only core closure update — 28 December 2026:** the s 7(4) consumer is now implemented in `DVAActOnly/Section7EmergencyMonetaryRelief.lean`, imported into `DomesticViolenceActCore`. It consumes the section 1 relief union, binds complainant and maintenance-respondent identity, checks the maintenance beneficiary against the DVA child/disability definitions or the opaque older-person qualification, preserves the court's discretion/no-order boundary, requires regard to both parties' financial needs/resources and assigns the civil-judgment effect only to an issued order. Exact-head full CI [52209573090](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/52209573090) passed at `c00d5a1ab0c26a8c58d5933159a854148656846d`, including full Lean build and executable inventory. U-070 remains **resolved narrowly** at the DVA-only model/consumer level; the Maintenance Act and Older Persons Act remain opaque external qualifications.


## A5 — Section 1 child definition consumed by section 7(5)(c) address protection — 23 December 2026

The existing section 7(5) model correctly preserved the address omission/necessity rule, safety-direction condition and stronger child-address non-disclosure rule pending a children's court inquiry. However, the child-status proposition was not bound to the section 1 under-eighteen predicate or to the identity of the person whose address was protected.

Added Section7AddressProtectionDefinitionLink and Section7AddressProtectionDefinitionLinkedCompliant. When the child route is asserted, a typed age must satisfy IsChild and its subject-correlation token must match the protected address subject. The existing section 7(5) conditions remain unchanged. The evidence is optional where no child route is asserted.

Regressions cover age 17, rejection at age 18, identity mismatch, missing age evidence and the no-child boundary. Source record: source/section-1-child-definition-section-7-address-protection-link.md; primary amendment locator: Act 14 of 2021 s 13(c), GG 45824 printed p. 48; commencement 14 April 2023 under Proclamation R.117 of 2023.

Code head: pending. Exact-head CI: pending. A5 remains partial; this is one bounded definition-use increment only.


## U-071 — Section 7(5)(c) child-address safeguard did not consume section 1 child qualification — RESOLVED NARROWLY (23 December 2026)

Severity: Medium  
Category: A5 definition-to-use traceability  
Anchors: DVA s 1(1), “child”; s 7(5)(a)–(c), substituted by Act 14 of 2021 s 13(c), GG 45824 printed p. 48; commencement 14 April 2023 under Proclamation R.117 of 2023.

Prior gap: Section7AddressProtectionFacts used a child-status proposition and Section7AddressProtectionCompliant enforced the address restriction, but no link required the asserted child to satisfy the section 1 under-eighteen threshold or correlated the age evidence with the protected address subject.

Implementation added: Section7AddressProtectionDefinitionLink requires typed IsChild age evidence and same-subject correlation whenever the child route is asserted. The existing s 7(5)(a)–(c) conditions remain intact; age evidence is not required where no child route is asserted.

Regressions added: age 17 positive; age 18 negative; identity mismatch negative; missing age evidence negative; no-child boundary positive.

Source: source/section-1-child-definition-section-7-address-protection-link.md; source/section-7-exact-gazette-collation.md.

Disposition: resolved narrowly at model/consumer/verification level. Exact-head CI passed in [run 51378048701](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/51378048701) for code head 55b1ba173dda7b2d43233b5328dcc182c8ce19aa, including the full pinned Lean workflow and executable model inventory. The model's identity values are correlation tokens, not proof of real-world identity; age and inquiry facts remain evidence inputs. This does not close A5, the wider 52-term audit or A1/A2/A3.


## U-072 — Section 7(5) related-person address subject not linked to section 1 definition — RESOLVED NARROWLY (23 December 2026)

Severity: Medium  
Category: A5 definition-to-use traceability  
Anchors: DVA s 1(1), "related person"; s 7(5)(a)–(c), substituted by Act 14 of 2021 s 13(c), GG 45824 printed p. 48; commencement 14 April 2023 under Proclamation R.117 of 2023.

Prior gap: the s 7(5) privacy conditions applied to the complainant or related person, but the model did not require the related-person subject to satisfy the section 1 definition or tie that evidence to the protected address subject.

Implementation: Section7RelatedPersonAddressProtectionDefinitionLink requires family, household or valid court-assessed close-relationship evidence for the same complainant and address subject. The complainant branch is separate and does not require related-person evidence. The wrapper composes with the child-definition link and correlates the protected-subject identity. No shared-residence condition is added to the related-person close route.

Regressions: positive family, household and court-assessed close relationship; positive related-child cross-link; negative missing evidence, wrong complainant, wrong related person and complainant/address identity mismatch.

Source: source/section-1-related-person-definition-section-7-address-protection-link.md; source/section-7-exact-gazette-collation.md; source/section-1-related-person-definition-audit.md.

Disposition: resolved narrowly. Exact-head CI passed in [run 51381773487](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/51381773487) for `c44ec080f12dcfc21c2a6bcf2ee4ea6a97c3b1f9`, including the full executable model inventory. This resolves only the s 7(5) consumer, not other "related person" uses in ss 8 and 9 or the wider A5/A1/A2/A3 work.


## U-073 — Section 9(1) related-person target not linked to section 1 definition — RESOLVED NARROWLY (23 December 2026)

Severity: Medium  
Category: A5 definition-to-use traceability  
Anchors: DVA s 1(1), "related person"; s 9(1)(a)–(b), substituted by Act 14 of 2021 s 15, GG 45824 printed pp. 50–52; commencement 14 April 2023 under Proclamation R.117 of 2023.

Prior gap: the aggregate s 9 seizure grounds did not distinguish a related-person target from the respondent, a person in the domestic relationship or another person, and did not require the related-person alternatives to satisfy the section 1 definition.

Implementation: Section9RelatedPersonSeizureDefinitionLink separates the s 9(1)(a) threat target and s 9(1)(b) best-interests target. Each asserted branch requires typed related-person evidence tied to the proceeding complainant and inclusion in its corresponding aggregate ground. Other statutory target alternatives remain independent.

Regressions: positive family, household and court-assessed close relationship; negative missing evidence, wrong complainant and asserted-but-absent aggregate ground; positive generic other-person boundary.

Source: source/section-1-related-person-definition-section-9-seizure-link.md; source/section-9-exact-gazette-collation.md.

Disposition: resolved narrowly. Exact-head CI passed in [run 51382450022](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/51382450022) for `1a46510fc3649ffbe533904eeb97f596ba039a4f`, including the full executable model inventory. This resolves only s 9(1), not s 8(5), the wider A5 audit or A1/A2/A3.


## U-074 — Section 8(5) related-person assessment targets not linked to section 1 definition — RESOLVED NARROWLY (23 December 2026)

Severity: Medium  
Category: A5 definition-to-use traceability  
Anchors: DVA s 1(1), "related person"; s 8(5)(a), (d), substituted by Act 14 of 2021 s 14(c), GG 45824 printed pp. 48–50; commencement 14 April 2023 under Proclamation R.117 of 2023.

Prior gap: the s 8(5)(a) risk and s 8(5)(d) prior-harm assessment fields were generic and did not distinguish the complainant from a related-person target.

Implementation: the canonical Section8BreachSAPSMemberDefinitionLink now carries separate related-person assertion/evidence pairs for the risk and prior-harm factors. Supplied evidence must satisfy the section 1 definition relative to the same complainant and align with the corresponding consideration field. Complainant-only routes remain valid.

Regressions: positive family-member risk and household-member prior-harm; negative missing evidence, wrong complainant and non-qualifying related person; positive no-related-person boundary.

Source: source/section-1-related-person-definition-section-8-breach-assessment-link.md; source/section-8-exact-gazette-collation.md.

Disposition: resolved narrowly. Exact-head CI passed in [run 51384355264](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/51384355264) for `a83c616cb154d3ae1ca37b556475b00e094f8ef1`, including the full executable model inventory. This resolves only s 8(5)(a), (d), not the wider A5/A1/A2/A3 work.


## U-075 — Section 1 harassment and related-person-abuse targets not linked to the related-person definition — RESOLVED NARROWLY (23 December 2026)

Severity: Medium  
Category: A5 definition-to-use traceability  
Anchors: DVA s 1(1), definitions of "harassment" and "related person abuse", substituted by Act 14 of 2021 s 2, GG 45824 printed folios 6–8; commencement 14 April 2023 under Proclamation R.117 of 2023.

Prior gap: HarassmentTarget admitted a related-person target without typed s 1 qualification; RelatedPersonAbuseFacts collapsed four statutory routes and did not identify or qualify the related person.

Implementation: HarassmentFacts now carries complainant identity and optional typed related-person evidence, required only for the following/loitering related-person route. RelatedPersonAbuseFacts now carries one of four route constructors and mandatory typed related-person evidence relative to the complainant, alongside the complainant-harm capability condition.

Regressions: positive related-person following/loitering, complainant-only harassment, all four related-person-abuse routes; negative missing/wrong complainant evidence and a target outside the statutory definition.

Source: source/section-1-related-person-definition-harassment-abuse-link.md; source/section-1-definition-identity-crosswalk.md; source/domestic-violence-act-116-of-1998.md.

Disposition: resolved narrowly. Exact-head CI passed in [run 51386327020](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/51386327020) for `f7d7e6af14a99ac5efe661036111ffb515c9550a`, including the full executable model inventory. This resolves only the s 1 harassment and related-person-abuse consumers, not the wider A5/A1/A2/A3 work.


## U-076 — Section 15(2) cross-references to section 5B(6) and (7) appear inconsistent — OPEN

**Severity:** High  
**Category:** A1 source discrepancy / B2 cross-provision semantic traceability  
**Anchors:** current DVA s 15(2)(c)–(d), substituted by Act 14 of 2021 s 20, GG 45824 printed folio 54; current DVA s 5B(6)–(7), inserted by Act 14 of 2021 s 10, GG 45824 printed pp. 34–38. The effective interval is unresolved under the permitted source boundary because Act 14 s 28(1) requires an excluded proclamation.

**Observed source facts:**
- s 15(2)(c) requires costs in respect of “providing of the information referred to in section 5B(6)”.
- s 15(2)(d) requires costs in respect of removal/disabling access “contemplated in section 5B(7)”.
- In the enacted s 5B sequence, subsection (6) is the provider removal/disabling order and subsection (7) is the provider's 48-hour notification to the respondent.

**Issue:** the s 15(2)(c) and (d) cross-references appear inconsistent with the subject matter of the referenced s 5B subsections, and may be transposed. Both provisions were enacted in the same amending Act. The exact source wording must be preserved; no silent correction or assumed judicial correction is permitted.

**Formalisation disposition:** Section15MandatoryFinalOrderCosts continues to retain the literal section5B_6ReferencedCosts and section5B_7ReferencedCosts fields. A separate typed source map now distinguishes the s 15 cost-head text, the literal enacted cross-reference, and the actual s 5B subsection operation: Section15MandatoryCostHead, Section5BSubsectionReference, Section5BSubsectionOperation, Section15CostHeadLiteralCrossReference, Section15CostHeadDescribedOperation, Section5BSubsectionEnactedOperation, and Section15CostHeadReferenceMatchesDescribedOperation. Proofs record that s 15(2)(c) describes information provision but cites s 5B(6) (removal/disabling), while s 15(2)(d) describes removal/disabling but cites s 5B(7) (respondent notification); s 15(2)(b)'s s 5B(1)(b) reference matches information provision. This formalises the discrepancy without selecting a correction or deciding the intended legal effect. The typed source map passed exact-head full CI at code head `61acc0186521cf6ff40fbd6fa0b7c892c19b89e6`, [run 51440747392](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/51440747392). This verifies compilation and the explicit source-mismatch proofs, not the legal interpretation. The respondent-identity link remains separate.

**Verification:** literal-reference preservation in the Lean source passed exact-head CI [51418489028](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/51418489028). This is a build result only, not a legal resolution.

**Next action:** obtain independent South African legal interpretation of the enacted cross-reference; then decide whether the model should preserve two literal reference labels, map the costs to the apparent intended operations, or represent both the enacted reference and interpretive mapping as separate data. Do not change the enacted source transcription before that disposition.

**Sources:** source/section-15-exact-gazette-collation.md; source/sections-5b-5c-electronic-communications.md; official Act 14/2021 PDF pp. 34–38 and 54.


## U-077 — Section 17(3) / section 5B cross-reference — RESOLVED (24 December 2026)

**Disposition:** Resolved as a repository source-note and Lean-model error; no enacted statutory cross-reference anomaly exists.

**Prior erroneous claim:** An earlier source-note paragraph asserted that s 17(3), substituted by Act 14 of 2021 s 22, referred to s 5B(1)(a)–(d), while the four provider/employee offences were in s 5B(11)(a)–(d).

**Primary-source re-check:** The official Act 14/2021 Gazette, s 22, printed p. 56, expressly states that s 17(3) refers to s 5B(11)(a), (b), (c) or (d). The same Gazette inserts s 5B(11)(a)–(d) as the four provider/employee offence paragraphs. The Department of Justice consolidation updated to GG 48419 reproduces the same s 5B(11) reference and offence paragraphs. The current working transcription was already correct.

**Correction made:** The contradictory source-note claim, B1 hierarchy note and downstream AR-080 text have been corrected. `DomesticViolence/Offences.lean` now records the s 17(3) reference as s 5B(11)(a)–(d), and `Verification.lean` proves that the enacted reference maps exactly to the four offence-unit locators. The provider/employee penalty distinction remains unchanged.

**Source record:** `source/section-17-s5b-cross-reference-verification-correction-2026-12-24.md`; corrected collation `source/section-17-exact-gazette-collation.md`; corrected B1 note `source/section-17-b1-hierarchy-validation-2026-12-23.md`.

**Verification:** Exact-head full CI [51634289768](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/51634289768) passed whitespace, proof-hole scanning, Lake resolution, full Lean build and executable model inventory against code head `5a9ec87848639f58846343d039df761b9dae46a9`. Independent South African legal review of the overall s 17 offence/penalty formalisation remains outstanding, but no separate legal interpretation is required to resolve this particular cross-reference.

**Primary authorities:**
- Act 14 of 2021, ss 8 and 22, GG 45824, printed pp. 34–38 and 56: https://www.justice.gov.za/legislation/acts/2021-014.pdf
- Department of Justice consolidated DVA, updated to GG 48419, ss 5B(11) and 17(3): https://www.justice.gov.za/legislation/acts/1998-116.pdf

## U-078 — Section 1(1)(a) harassment belief-clause scope — OPEN

**Severity:** High  
**Category:** A1 source interpretation / B1 nested source-unit hierarchy / A5 definition semantics  
**Anchors:** current DVA s 1(1), “harassment” definition, para (a)(i)–(ii); Act 14 of 2021 s 2, GG 45824 printed pp. 10–12. The effective interval is unresolved under the permitted source boundary because Act 14 s 28(1) requires an excluded proclamation.

**Observed source facts:** Paragraph (a) begins “the unreasonable—”, contains following/watching/stalking/pursuing/accosting in subpara (i), and loitering in subpara (ii). The trailing “which inspires the belief…” clause appears immediately after the subpara (ii) place description. Candidate B1 IDs: `DVA:s-1:L363:a`, `DVA:s-1:L365:i`, `DVA:s-1:L368:ii`. The trailing clause is an unnumbered continuation.

**Interpretive issue:** The relative clause may qualify both alternatives under paragraph (a), or only the immediately preceding loitering alternative. No authoritative interpretation resolving this precise scope question was identified in this increment.

**Formalisation disposition:** `HarassmentParagraphABeliefScope` and `HarassmentQualifiesUnder` now represent both readings. `HarassmentQualifies` retains the common-scope reading as its explicit default pending independent legal review. Regressions prove the readings diverge for unreasonable following without a belief finding, while loitering requires the belief condition under both readings. Source note: `source/section-1-harassment-belief-clause-scope-2026-12-24.md`.

**Required closure:** independent South African legal interpretation of the relative clause's scope. Do not silently alter the source transcription or treat either interpretation as settled before review.


**CI correction trail:** exact-head run [51615656314](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/51615656314) failed because existing regression proofs did not unfold the new parameterised predicate. Twenty-eight proof sites were corrected in commit `255c40e0809781a41fe6b27958f6c0f04e711e27`; exact-head run [51615886231](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/51615886231) is pending. The source-unit audit itself is recorded in the B1 register; U-078 remains open.


**Verification:** exact-head full CI [51615886231](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/51615886231) passed against code head `255c40e0809781a41fe6b27958f6c0f04e711e27`, including Lean build, proof-hole scan and executable model inventory. The B1 register's four corresponding rows were updated in `ce07f060e26f66ae7b87f9b475cbb9f4c9c8ffdb`.


## U-079 — Section 1 court definition not connected to section 5A witness powers — RESOLVED NARROWLY (24 December 2026)

**Severity at discovery:** Medium  
**Category:** A5 definition-to-use traceability  
**Anchors:** DVA s 1(1), definition of “court”; s 5A(1), s 5A(2)(b), read with s 5A(3); Act 14 of 2021 s 10, GG 45824 printed p. 32; effective 14 April 2023 under Proclamation R.117/2023.

**Prior gap:** The s 5A(1) subpoena predicate recorded that the court issued the subpoena but did not connect that judicial actor to the current section 1 defined court class. The warning-to-remain route in s 5A(2)(b) was represented only as a warning flag within the offence antecedent, without a separate court-qualified warning event.

**Resolution:** `Section5ACourtDefinitionLink` / `Section5ACourtDefinitionLinked` now require the same proceedings court, power-exercising court and qualification record, with `IsDvaCourt`. The link is consumed by the s 5A(1) subpoena gateway and a new s 5A(2)(b) warning-to-remain predicate. The warning route preserves the statutory distinction between an attendee who was not subpoenaed and a subpoenaed witness. Regressions cover qualified and disqualified courts, identity mismatch, district/framework failures, absent attendance, already-subpoenaed attendance, and no-subpoena/no-warning boundaries.

**Residual boundary:** This resolves only the defined-court qualification at the two judicial powers. The person/event identity join from a particular s 5A(2)(b) warning to the s 5A(3) offence record remains open; the model does not authenticate a real-world court or decide evidential essentiality. A5 remains partial.

**Source/model:** `source/section-1-court-definition-section-5a-witness-powers-link-2026-12-24.md`; `DomesticViolence/InterimOrders.lean`; `DomesticViolence/Verification.lean`. Model commit `e5dc2ea1f26855e460b36e03c5910bc9d3b58bd1`; initial regression commit `344e1fbb98b1b86b5fc2a26c9a7895ccfd5d92d2` failed the executable inventory due to a proof error in the no-subpoena boundary, corrected in `e3f1ace8af2771ed7b84a333619a9c8746f3ab25`. Exact-head full CI [51628222792](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/51628222792) passed for corrected regression head `e3f1ace8af2771ed7b84a333619a9c8746f3ab25`, including whitespace validation, proof-hole scan, Lake resolution, full Lean build and executable model inventory.


## U-080 — Section 1 court definition not connected to section 5B(1) judicial powers — RESOLVED NARROWLY (24 December 2026)

**Severity at discovery:** Medium  
**Category:** A5 definition-to-use traceability  
**Anchors:** DVA s 1(1), definition of “court”; s 5B(1)(a)–(b); Act 14 of 2021 s 10, GG 45824 printed pp. 32–38; effective 14 April 2023 under Proclamation R.117/2023.

**Prior gap:** The s 5B adjournment and provider-direction models did not bind the exercising judicial actor to the s 1 defined court class.

**Resolution:** `Section5BCourtDefinitionLink` binds the proceedings court, power-exercising court and qualification record by identity and requires `IsDvaCourt`. `Section5BAdjournmentCourtDefinitionCompliant` applies the link when the discretionary adjournment is exercised, preserving the s 4 application, qualifying electronic-communication and necessity conditions. `Section5BDirectionCourtLinkedPermitted` composes the same court qualification with the existing direction gateway; the provider-belief condition remains separate. Regressions cover a valid qualified court, non-Magistrates’ Court, identity mismatch, missing electronic-communication trigger and no-adjournment boundary.

**Residual boundary:** This closes only the s 5B(1) court-definition link. It does not complete s 5B's provider process or all court-definition consumers; opaque identity tokens do not authenticate a real court. A5, A1/A2, A3 and independent legal review remain open.

**Source/model:** `source/section-1-court-definition-section-5b-judicial-powers-link-2026-12-24.md`; `DomesticViolence/InterimOrders.lean`; `DomesticViolence/Verification.lean`. Model commit `540ed5017d711f2f2449224848260cd07b313327`; final regression head `a7d277af402c1d0fd36ce38bcb2d7864cc737610`. Exact-head CI [51630188035](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/51630188035) was queued at the time of this update. Earlier runs exposed a module dependency/proof issue and two regression-proof defects, all corrected; a separate regression now rejects an adjournment without the statutory electronic-communication trigger. Do not mark the CI acceptance complete until the final executable inventory passes.


## U-081 — Section 21(2) model adds an express pending-at-commencement condition not stated in the text — RESOLVED

**Current-Act scope:** Act 116 of 1998, s 21(2). The repealed Act is represented only as the opaque predecessor named by the current DVA text; no historical substantive law is formalised.

**Defect:** a legacy transition predicate imposed a separate pending-at-commencement condition. Section 21(2) says “Any application made, proceedings instituted or interdict granted in terms of the Act referred to in subsection (1)” is deemed to have been made, instituted or granted under the DVA. The text does not state a pending-at-commencement condition.

**Correction:** the active DVA-only model in `DVAActOnly.ClosingProvisions` replaces the legacy predicate. It requires predecessor-Act origin, excludes the `.other` class, and matches the statutory verb to the relevant class: application made, proceedings instituted, or interdict granted. It does not require pending status. The three positive fixtures and negative origin/class/verb mismatch regressions exercise this distinction. The active model does not import or formalise the predecessor Act's substantive law.

**Verification:** section 21 module build and regression proofs passed on code head `b2d39bfe47b3a8715398f5971c5b914aa4845d8e`; the first full integration run exposed a stale core projection, corrected at `7a7babd722838e775bad76ff06a1456d88f49c2e`. Exact-head full CI for the corrected projection is pending: [52951989926](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/52951989926). Do not treat this as CI-accepted until that run passes the full executable model inventory.

**Disposition:** the statutory model no longer adds the unsupported pending condition. The earlier 23 December interpretation is superseded and is not current-law completion evidence. Section 22 commencement-date evidence remains separately unresolved; it does not affect the s 21(2) predicate.

## U-082 — capture consumer links implemented; external completeness and provenance remain open

**Severity:** High  
**Category:** A5 definition-use / B2 semantic coverage and document identity  
**Anchors:** DVA s 1(1), definition “capture”; s 4(7)(a); s 4A(9)(b); s 5 capture duties; s 6(6)(b); DVA s 6A(3)(i) reference.

**Source position:** The defined term “capture” means storing documents in the integrated electronic repository in both the manner and format that may be provided for in the directives contemplated in s 6A(3)(i). The two internal limbs (a) “manner” and (b) “format” are conjunctive. The definition is not itself a duty; the operative sections identify the actors, records and triggers for each capture duty.

**Current model position:** `CaptureQualification` and `IsDvaCapture` represent repository establishment, prescribed manner, prescribed format and document storage. `DvaCaptureEventEvidence` now binds each capture event to its statutory section, responsible actor, document identity and qualification. Document-specific consumer wrappers have been added for s 4(7)(a), s 4A(9), ss 5(3)(c), 5(4)(c), 5(5)(b), 5(7)–(8) and s 6(6)(b), including conditional triggers and clerk continuity. The three additional s 5 links bind the interim order, no-interim service return and anticipated-date notice to their own statutory triggers and same-document capture evidence. Exact-head full CI passed for s 5(3)(c) at [51689552942](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/51689552942), s 5(5)(b) at [51689929455](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/51689929455), and s 5(4)(c) at [51690043788](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/51690043788), each including the full Lean build and executable model inventory. The four-cluster implementation tranche passed exact-head full CI at code head `20c983461e9a83604d9fe38384dc367f8bdc2268` in [run 51655691226](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/51655691226), including the Lean build and executable model inventory. The identified statutory consumer-link layer is now implemented in the model. This is not proof of the real-world document universe or repository/directive availability; inventory completeness, omission/duplication resistance, provenance and source-level acceptance remain open.

**Required closure:** Review each document inventory against the complete statutory record classes and aggregate event facts; address possible omission/duplication and evidence provenance; and keep repository establishment, prescribed manner/format and s 6A directive availability evidence-gated. The identified s 4, s 4A, s 5 and s 6 model consumer links are present; do not re-open them absent a concrete source or counterexample. Positive and negative regressions cover wrong-document identity, missing manner/format and the active notice/service/order triggers. Preserve the distinction between operative capture duties and the repository/directive framework in s 6A.

**Commencement boundary:** s 1 was substituted with effect from 14 April 2023, but Proclamation R.117/2023 expressly excepted s 6A. Do not infer that the s 6A repository or directives commenced merely because the capture definition and the other amended sections commenced. U-010/A3 remains the separate commencement-evidence issue.

**Source record:** `source/b1-primary-source-reconciliation-section-1-capture-2026-12-24.md`; exact-text collation `source/section-1-new-definitions-capture-through-controlling-behaviour-exact-collation.md`. B1 hierarchy is reconciled for this term. U-082 remains open for external completeness, provenance and operational evidence, not for the identified statutory consumer-link layer.


## U-083 — Scope of judicial consideration in the s 1(1) “close relationship” definition

**Severity:** Medium  
**Category:** B2 semantic interpretation / legal review  
**Anchors:** DVA s 1(1), definition “close relationship”, paragraphs (a)–(e); Act 14 of 2021, s 2, GG 45824, printed folio 4; `CloseRelationshipJudicialAssessment.CriteriaConsidered` and `.Valid` in `DomesticViolence/Model.lean`.

**Enacted wording:** The court, “with regard to the following criteria”, may consider the relationship as a close relationship. The five criteria are degree of trust; each person's dependence on and commitment to the other; duration; frequency of contact; and intimacy. The text places “or” between paragraphs (d) and (e).

**Previous model:** `Valid` required all five criteria to have been considered. This imposed a cumulative five-factor consideration gateway not stated expressly in the enacted wording.

**Current provisional model:** `CriteriaConsidered` is a disjunction over the five listed criteria; `Valid` requires at least one criterion to inform the assessment and a positive court evaluation. Evidence for all five factors is not required. The model preserves the court's evaluative role and the exact statutory list.

**Interpretive reservation:** The phrase “with regard to the following criteria” may be argued to require the court to consider the list more collectively than the current minimum one-or-more predicate. The terminal “or” is relevant but does not, by itself, settle every question about the list's legal operation. The provisional model is deliberately less restrictive than the former all-five gateway; it is not a final legal conclusion.

**Required closure:** Obtain a reasoned South African legal opinion on whether the court must consider all five criteria, some relevant subset, or whether the criteria operate as alternative considerations. Then either retain the non-empty subset predicate with its interpretive basis or revise it and its regressions. Do not silently reinstate an all-five condition or treat this issue as settled by Lean compilation.

**Source record:** `source/b1-primary-source-reconciliation-section-1-close-relationship-2026-12-24.md`; exact wording in `source/section-1-new-definitions-capture-through-controlling-behaviour-exact-collation.md`.

## U-084 — Typed communication evidence in the harassment definition

**Severity:** Medium  
**Category:** A5 operative-use traceability / B2 semantic formalisation  
**Anchors:** DVA s 1(1), definitions “communication” and “electronic communication”; definition “harassment”, paragraphs (c), (d), (h) and (i); `CommunicationQualification`, `ElectronicCommunicationQualification`, `HarassmentFacts` and `HarassmentQualifiesUnder` in `DomesticViolence/Definitions.lean`.

**Enacted structure:** The defined “communication” is anything used to impart information or ideas, includes specified examples, and expressly excludes an “electronic communication”. Harassment paragraph (c) refers to repeated sending/delivery of communications; paragraph (d) distinguishes access to a complainant’s communication or electronic communication; paragraph (h) distinguishes disclosure of an electronic communication to the complainant from causing the complainant to receive a communication; paragraph (i) distinguishes disclosure of an electronic communication from making a communication available to another person concerning the complainant.

**Current model position:** `CommunicationQualification` and `IsDvaCommunication` correctly model information/idea use and the electronic exclusion at definition level. `HarassmentFacts`, however, represents the relevant event and disclosure routes using untyped proposition fields. The paragraph (h) and (i) alternatives are not joined to the corresponding typed communication classes; paragraph (d) similarly does not distinguish the two access classes; paragraph (c) does not consume typed non-electronic communication evidence. The separate s 7(1)(gA) communication link does not close these harassment consumers.

**Required closure:** Add typed, same-item evidence to the relevant harassment routes. Preserve the separate alternatives for electronic disclosure versus non-electronic receipt/making-available, and communication versus electronic communication in unauthorised access. Link repeated-delivery communication evidence in paragraph (c). Add positive/negative regressions for wrong class, missing evidence, wrong item identity and each independent alternative. Do not collapse the alternatives or add electronic-service conditions to the non-electronic route.

**Source record:** `source/b1-primary-source-reconciliation-section-1-communication-2026-12-24.md`; exact harassment collation: `source/section-1-harassment-intimidation-physical-abuse-exact-collation.md`. This issue does not dispute the enacted source text; it records a model-to-operative-use gap. A5 remains partial.


**Implementation progress (24 December 2026):** typed event evidence has been added in `DomesticViolence/Definitions.lean`. It distinguishes the non-electronic and electronic content classes and the separate paragraph (c), (d), (h) and (i) event alternatives. A shared event/evidence identity join is required. Regressions cover both alternatives, missing evidence, wrong identity and wrong class. Exact-head CI [51647360579](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/51647360579) passed the formalisation build; executable inventory was still in progress at this update. Keep U-084 open until full CI passes and the final source-to-model comparison is checked. See `source/b1-primary-source-reconciliation-section-1-communication-2026-12-24.md`.


**Latest implementation state (24 December 2026):** paragraph (c) now keeps repeated sending/delivery and leaving-for-discovery as separate typed events; package/other-object routes remain distinct. Paragraph (d) accepts typed non-electronic or electronic access. Paragraphs (h) and (i) preserve electronic-disclosure versus non-electronic receipt/availability alternatives. All typed event records are identity-joined. CI attempts exposed missing simplification of the typed qualification predicates; the proof lists were corrected in code head `f0024a42b079b4cb1e3005c1ac5131c08371632c`. Exact-head run [51647544684](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/51647544684) was queued at this update. Keep U-084 open until full CI passes.


**Disposition — RESOLVED (bounded communication-to-harassment tranche), 24 December 2026.** Exact-head CI [51647544684](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/51647544684) passed at code head `f0024a42b079b4cb1e3005c1ac5131c08371632c`, including whitespace validation, proof-hole scan, Lake resolution, full Lean build and executable model inventory. The typed event/content classes and identity join are now accepted for the identified paragraph (c), (d), (h) and (i) routes. This closes U-084 only; it does not close all harassment semantics or the wider A5 52-term consumer audit.


## U-085 — Domestic-relationship qualification inside the complainant definition — RESOLVED (bounded section 4 consumer)

**Severity:** Medium  
**Category:** B2 semantic formalisation / A5 definition dependency  
**Anchors:** DVA s 1(1), definitions “complainant” and “domestic relationship”; `ComplainantDefinitionAssessment` in `DomesticViolence/Model.lean`; `DomesticRelationshipEvidence` / `DomesticRelationshipEstablished` and `DomesticRelationshipResidenceDefinitionLink` in `DomesticViolence/Definitions.lean`; `Section4ComplainantDefinitionLinkedCompliant` in `DomesticViolence/Application.lean`.

**Current model position:** `ComplainantDefinitionAssessment.Qualifies` requires the principal complainant identity to match the supplied `DomesticRelationship.complainant`, requires the assessed person to be the principal complainant or a child in that complainant’s care under 18, and requires the principal complainant to have been or allegedly been subjected to domestic violence. The `DomesticRelationship` record, however, is an abstract route-labelled value in `Model.lean`; the assessment does not consume the route-specific facts in `DomesticRelationshipEvidence` or `DomesticRelationshipEstablished` in `Definitions.lean`.

**Potential gap:** the close-relationship-and-shared-residence route can be supplied as a `DomesticRelationship.basis` without the complainant assessment itself requiring the court's close-relationship evaluation and shared/former-shared residence. The model may intend `principalRelationship` as an already-established legal fact supplied by an upstream process, but that contract is not explicit at this consumer boundary.

**Required closure:** Decide and document whether the complainant assessment receives a prequalified domestic relationship or must establish one itself. If prequalified, define the producer contract and require the upstream value to originate from `DomesticRelationshipEstablished`. Otherwise, connect the complainant assessment to same-party `DomesticRelationshipEvidence` and `DomesticRelationshipEstablished`, preserving the six statutory routes and the close-relationship/shared-residence conjunction. Add regressions for mismatched complainant/respondent identity, each route's required facts, and the close-relationship route without court assessment or shared residence.

**Source record:** `source/b1-primary-source-reconciliation-section-1-complainant-2026-12-24.md`; the existing s 4(1) applicant link and child-in-care regressions remain documented in `source/section-1-child-and-caregiver-definitions.md`. This issue does not dispute the enacted wording.


**Implementation update (24 December 2026):** Section4ComplainantDefinitionLinkedCompliant now consumes DomesticRelationshipResidenceDefinitionLink, requires same complainant/respondent identities and exact route correspondence via RelationshipBasis.toStatutoryRoute, and requires DomesticRelationshipResidenceDefinitionLinked. This makes all six statutory relationship routes evidence-backed at the s 4(1) complainant consumer; route (f) retains court assessment, shared/formerly-shared residence, qualifying residence and same-party residence relation. The adjacent RespondentDefinitionRelationshipLink applies the same route/identity/evidence contract to the respondent definition. Regressions cover all six mappings, the close-route court and residence conditions, and respondent identity mismatch. Run [51650628753](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/51650628753) compiled but exposed four unfinished simp goals because the reusable marriage fixture was not unfolded. The proof lists were corrected at code head `83f370734b3e3d0d7d2e1ed8812ed1bc47c79cf2`. Exact-head run [51650965786](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/51650965786) passed the full Lean build; executable inventory remains in progress. Keep U-085 open until the exact-head run succeeds.

## U-086 — third-party actor outsider status lacks route-specific identity evidence — RESOLVED

**Severity:** Medium  
**Category:** B2 semantic formalisation / definition dependency  
**Anchors:** DVA s 1(1), definition “third-party actor”; ThirdPartyActorDefinitionAssessment and ThirdPartyAttribution in DomesticViolence/Model.lean.

**Current model position:** Both structures represent the outsider condition as a single proposition (isOrWasInDomesticRelationshipWithComplainant / actorIsOrWasInDomesticRelationshipWithComplainant). ThirdPartyAttribution separately models the respondent-link alternatives (conspired, procured or used) and conduct alternatives (committed or aided), but the outsider proposition is not tied to the actor/complainant identities or to the six route-specific DomesticRelationshipEvidence alternatives.

**Required closure:** Introduce an identity-bound outsider qualification contract that accounts for all six domestic-relationship routes for the same actor/complainant pair, while preserving the existing OR alternatives for respondent involvement and actor conduct. Add positive outsider, negative qualifying relationship on each route, wrong-identity, and route-completeness regressions. Do not infer outsider status merely from absence of a supplied positive relationship record.

**Source record:** source/section-1-complainant-respondent-third-party-definitions.md. This is a model-evidence issue, not a dispute about the statutory wording.


**Disposition — RESOLVED (bounded section 4 complainant consumer), 24 December 2026.** Exact-head full CI [51650965786](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/51650965786) passed at code head `83f370734b3e3d0d7d2e1ed8812ed1bc47c79cf2`, including whitespace validation, proof-hole scan, Lake resolution, full Lean build and executable model inventory. The section 4(1) complainant consumer now requires a same-party, route-matched, evidence-backed domestic relationship; all six statutory route branches have positive evidence regressions, and the close-relationship route has negative court-assessment and shared-residence boundary regressions. U-085 is closed for this bounded consumer. This does not close the full s 1 consumer audit, independent legal review or the distinct third-party actor outsider-evidence issue U-086.


**Implementation update (24 December 2026):** `DomesticRelationshipOutsiderEvidence` now records actor and complainant identities plus six separate negative relationship-route propositions. `DomesticRelationshipOutsiderEstablished` requires all six conjunctively; linked wrappers apply the contract to both `ThirdPartyActorDefinitionAssessment` and `ThirdPartyAttribution`. Verification examples cover positive outsider status, omission of each route exclusion independently, actor/complainant identity mismatches, and both definition-level and attribution-level links. Existing respondent involvement (conspiracy/procurement/use) and actor conduct (commission/aiding) disjunctions remain intact. Source note: `source/section-1-third-party-actor-outsider-evidence-2026-12-24.md`. Exact-head CI for code head `a121292ab100ba58976346fad91c53b5d07cce02` is pending; keep U-086 open until the full Lean build and executable inventory pass. The evidence propositions are formal inputs, not real-world authentication or legal findings.


**Verification correction (24 December 2026):** CI for `a121292ab100ba58976346fad91c53b5d07cce02` showed a namespace-placement error in `Definitions.lean`; the model declarations were outside `DomesticViolenceAct`, so the imported model types/predicates were not resolved. The declarations and appended verification suite have now been placed inside the namespace. Corrected code head `6e78a2820de497e853e61c113f2641cfe416dcbd` is pending exact-head CI. U-086 remains open.


**Verification progress (24 December 2026):** exact-head full CI [51652148213](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/51652148213) passed for the corrected core U-086 model and initial identity/route regressions at `6e78a2820de497e853e61c113f2641cfe416dcbd`. Further independent regressions now cover conspiracy, procurement, use, commission and aiding without changing the statutory alternatives. Expanded code head `d2b939206c1468cf29d05c7616a6e544f6852459` has passed the Lean build; executable model inventory remains in progress in [51652300281](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/51652300281). U-086 remains open pending that exact-head result.


**U-086 acceptance — 24 December 2026:** exact-head full CI [51652300281](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/51652300281) completed successfully for code head `d2b939206c1468cf29d05c7616a6e544f6852459`, including the Lean build and executable model inventory. U-086 is **resolved for the bounded definition-level and attribution-level outsider contract**: actor/complainant identities are bound to six conjunctive route exclusions, and the separate respondent-involvement and actor-conduct alternatives remain independently available. The propositions are model inputs, not authenticated real-world evidence or judicial findings. This does not close the complete third-party actor fact/provenance question, wider section 1 A5 audit, A1 source authority, A3 commencement or independent legal review.

**A5 consumer increment — section 5(5)(b), 25 December 2026:** Section5AnticipatedNoticeCaptureDefinitionLink now binds the anticipated-date notice, responsible clerk and same notice document to the defined capture requirements. The 24-hour and dual-recipient notice conditions remain in Section5ReturnDateCompliant; the ordinary ten-day route remains outside the capture trigger. Positive, wrong-document, wrong-actor, missing-manner and no-capture ordinary-route regressions were added. Exact-head CI pending. This adds s 5(5)(b) alongside the s 5(3)(c) link; U-082 remains open for document-universe assurance, provenance and s 6A commencement/operability.


**Previous A5 consumer increment — section 5(3)(c), 25 December 2026:** `Section5InterimOrderCaptureDefinitionLink` now binds the issued interim order, clerk, same document and defined capture qualification for the section 5(3)(c) order-capture duty. The no-interim-order route remains outside this trigger. Positive, wrong-document, wrong-actor, missing-format and no-order regressions were added. Code head `d3d058ed0960c9ea6f519c71dac9ca6cbfbea424`; exact-head CI [51689552942](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/51689552942) passed. This adds the s 5(3)(c) event to the existing s 5(7)–(8) capture links; it does not close document-universe assurance, evidence provenance or the s 6A commencement/operability issue.


**Historical U-082 audit baseline — superseded 24 December 2026:** the initial search found no operative capture consumer. The later implementation recorded below supersedes that finding: document-specific event links now exist for ss 4, 4A, 5 and 6 and passed exact-head full CI in run 51655691226. U-082 remains open only for complete document-universe assurance, omission/duplication resistance, provenance and external repository/directive evidence. Keep the s 6A commencement boundary separate.


**Implementation tranche — section 4(7)(a), 24 December 2026:** added `DvaCaptureEventEvidence` to bind the statutory section, responsible-actor identity, document identity and `CaptureQualification`; the capture qualification must name the same document, and an occurred event requires capture completion under `IsDvaCapture` (repository, manner, format and storage). Added `Section4RepositoryCaptureEvidence` to enumerate the application and lists of supporting-affidavit / prescribed-information document instances, with explicit list counts and section/clerk identity checks. Added `Section4ClerkCaptureDefinitionLink` to connect this evidence to a qualified clerk and the existing section 4 capture record. Regressions cover positive evidence, wrong document identity, missing manner and missing format. The initial implementation head was superseded by the integrated four-cluster implementation and exact-head CI acceptance in run 51655691226. The residual issues are document-universe assurance, omission/duplication resistance, provenance and external repository/directive evidence; section 6A commencement remains separate.


**Integration refinement — 24 December 2026:** `Section4ClerkDefinitionAndCaptureLink` now composes the existing `Section4ClerkDefinitionLink` with the new document-specific capture link. It requires the same clerk qualification and exact equality of the existing section 4 capture-duty record, so the new evidence is no longer only a parallel standalone wrapper. This intermediate integration note is superseded by the later four-cluster implementation and exact-head CI acceptance in run 51655691226. U-082 remains open for the external evidence and completeness limits described above.


**Implementation update — 24 December 2026:** all four identified capture clusters now have document-specific model links. Section 4 maps aggregate application, affidavit and prescribed-information flags to its enumerated documents; section 4A maps application, notice and service-return records to their event triggers; section 5 separates respondent and complainant returns; section 6 enumerates final order, warrant and service returns and requires a non-empty complainant-return inventory when triggered. The wrappers retain the same clerk qualification/identity where the statutory administration path identifies a clerk. Exact-head full CI passed in run 51655691226; U-082 remains open for the remaining completeness limits and external evidence. Source: `source/b1-primary-source-reconciliation-section-1-capture-2026-12-24.md`.

**Close-relationship consumer refinement — 24 December 2026:** `DomesticRelationshipEvidence` now requires a present, valid `CloseRelationshipJudicialAssessment` for s 1(1)(f), in addition to shared/formerly-shared residence. The former untyped Boolean placeholder has been removed; a present valid typed assessment is now the sole judicial-evaluation input, and its absence fails even where residence evidence is complete. The related-person close-relationship route remains free of a shared-residence requirement. U-083 remains open for legal interpretation of the statutory criteria; this implementation does not settle it. Source: `source/section-1-close-relationship-definition-audit.md`.


**U-082 implementation acceptance — 24 December 2026:** exact-head full CI [51655691226](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/51655691226) passed at code head `20c983461e9a83604d9fe38384dc367f8bdc2268`, including whitespace validation, proof-hole scan, Lake resolution, full Lean build and executable model inventory. The s 4 aggregate/document correspondence and s 4A/s 5/s 6 event-specific links are now in the model. U-082 remains open for complete inventory assurance and the external evidence/commencement boundary; do not infer that the integrated repository or directives are actually operational.



**Current-Act closure — 31 December 2026.** The active DVA-only model now requires six separately typed, same-party relationship records and proves the absence of each statutory domestic-relationship route before an actor can qualify as a third-party actor. Six route-specific negative regressions, wrong-identity coverage and current consumer integration are accepted. The independent respondent-nexus and actor-conduct alternatives remain intact. Source: `source/dva-section1-third-party-actor-six-route-outsider-evidence-2026-12-31.md`. Exact-head full CI [52997096618](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/52997096618) passed at code head `417ad33e273aca4a220610984aa3198ea2624116`, including full Lean build and executable model inventory. U-086 is closed as a bounded current-Act semantic defect; AR-068 and independent legal review remain open.

## U-087 — Evidence provenance and assessment boundary for section 4 allegations / section 5 prima facie evidence — RESOLVED (DVA statutory lifecycle)

**Severity:** Medium  
**Category:** A5 consumer traceability / evidence provenance  
**Anchors:** DVA s 1(1) definitions “complainant” and “domestic violence”; ss 4(1) and 5(2).

**Model increment:** `Section4ComplainantAllegationLink` binds the section 1 complainant assessment to a typed allegation, same principal complainant/respondent relationship, same complainant target, and direct-respondent or statutory third-party attribution. `Section5InterimDomesticViolenceEvidenceLink` binds the section 5(2) prima facie proposition to a typed incident classification, matching constituent-form evidence, complainant target and respondent attribution. It expressly preserves the separate s 5(2) harm and immediate-necessity findings.

**Boundary preserved:** the s 4 link represents an allegation, not a merits finding. The s 5 link represents supplied prima facie evidence, not a judicial determination that the evidence is admissible or sufficient. Neither model authenticates identity, incident occurrence, evidence provenance or the court's assessment. The s 5 link does not require final proof of the constituent definition predicate.

**Verification:** the first integrated head exposed two missing simplification unfoldings; these were corrected. Positive third-party-attribution fixtures were added for both consumers, including the controlling-behaviour no-listed-example boundary. Exact-head full CI passed at code head `1438c95f6ed2ba375e90d43af35790d68cc96413` in [run 51657087659](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/51657087659), including whitespace validation, proof-hole scan, Lake resolution, full Lean build and executable model inventory.

**Disposition:** the DVA statutory lifecycle is represented and exact-head CI-verified. Section 4(6) keeps supporting affidavits permissive; s 4(7)(a)–(b) separates capture from ordinary-route immediate submission and binds the complete captured affidavit set; s 5(1) preserves discretionary receipt, oral/affidavit forms, initial-consideration stage and same-item record inclusion; s 6(1A)/s 6(2) distinguish prior s 5(1) evidence from separately directed further hearing evidence and bind the same item to the hearing record. Exact-head full CI passed for code head `c1b62083e1c1bb651caaece514ba234387de0f83` in [run 51675417813](https://github.com/zharia/legal-za-domestic-violence-act), including whitespace, proof-hole, Lake, full Lean build and executable model inventory. Source audit: `source/section-4-5-allegation-prima-facie-provenance-audit-2026-12-24.md`; lifecycle source record: `source/section-4-to-6-evidence-continuity-2026-12-25.md`.

Authentication, admissibility, truth, evidential weight and final findings are not additional elements imposed by the cited DVA provisions. The model does not infer them from identity equality, receipt or record inclusion. No general law-of-evidence model is added. U-087 is **RESOLVED for the DVA statutory lifecycle**; external evidence law and real-world source authentication remain outside this Act-specific increment. U-082 separately remains open for real-world document-universe assurance, repository/directive operation and s 6A commencement.


## U-088 — Child identity continuity across section 5(1A) investigation routes — RESOLVED (bounded DVA consumers)

**Severity:** Medium  
**Category:** A5 definition-use / actor and subject identity  
**Anchors:** DVA s 1(1), “child”; s 4(4); s 5(1A)(a)–(b).

**Current model:** s 4(4) has `Section4ChildApplicationCapacityFacts` / `Section4ChildApplicationCapacityAvailable`, using the under-18 predicate and allowing personal or on-behalf application without importing parental consent. Section 5(1A)(a) and (b) have separate discretionary predicates for Family Advocate and designated social-worker investigations. The social-worker identity/qualification link is separately represented.

**Gap:** the s 5(1A) `childAffectedByProceedings` and `childInvolvedOrAffectedByProceedings` propositions are not joined to a typed child identity; the “appears to be in need of care and protection” assessment is also not bound to the same child. A generic truth-valued proposition can therefore be supplied without proving subject continuity.

**Audit:** `source/section-1-child-consumer-audit-sections-4-and-5-2026-12-24.md`.

**Required closure:** introduce a source-grounded child identity record; bind each route's subject to the relevant proceeding; bind the care/protection appearance assessment to that same child; preserve the two discretionary routes independently; do not reduce the court's evaluative “appears” threshold to age or a final Children's Act finding. Verify the imported Children's Act definition/version under E2. Add positive, wrong-child, route-independence and relevant age-boundary regressions.

**Disposition — A5 DVA consumer link accepted (25 December 2026); E2 external version review remains open.** The s 4(4) child-subject link and both s 5(1A) investigation-route same-child links are implemented and passed exact-head full CI [51657087659](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/51657087659) at code head `1438c95f6ed2ba375e90d43af35790d68cc96413`, including the executable model inventory. The remaining issue is limited to verifying the incorporated Children’s Act definition/version and any additional source-grounded consumer not already inventoried. The DVA-side typed identity gap described above is closed.

## U-087 / U-088 implementation increment — 24 December 2026

Implemented on `main` in `DomesticViolence/InterimOrders.lean`:

- **s 5(1) evidence record continuity:** `Section5AdditionalEvidenceRecordLink` binds the identity of each received additional-evidence item to the item included in the record. This is strictly a receipt/record inclusion link. It does not establish authentication, admissibility, truth, weight or a final finding.
- **s 5(1A)(a) Family Advocate route:** `Section5FamilyAdvocateChildIdentityLink` requires the affected child and investigation-subject child to be the same child when the court orders the investigation.
- **s 5(1A)(b) designated social-worker route:** `Section5DesignatedSocialWorkerChildIdentityLink` requires the proceedings child and the child to whom the care-and-protection appearance relates to be the same child when the investigation is ordered.

Each implementation includes same-identity extraction, wrong-identity rejection and a proof that no evidence/no investigation order does not activate the corresponding identity condition. The existing facts structures and consumers were left intact. Family Advocate and designated-social-worker routes remain separate; the court's statutory discretion and the “appears to be in need” threshold are not converted into a mandatory investigation or final Children’s Act finding.

Source/implementation record: `source/section-5-identity-continuity-and-record-link-implementation-2026-12-24.md`. Exact-head CI is pending; do not close U-087 or U-088 until the full workflow and executable inventory pass. U-087 remains open for source-grounded provenance stages beyond receipt/record inclusion; U-088 remains open for full E2 Children’s Act effective-version verification and wider consumer audit.
## U-088 implementation increment — section 4(4) and section 5(1A) child identity/age — 24 December 2026

The child consumer gap has been narrowed in code on main:

- Section4ChildApplicationSubjectLink binds the s 4(4) child to the application subject and the child identified in the application record. It preserves personal application and application by another person on the child's behalf.
- Section5FamilyAdvocateChildIdentityLink and Section5DesignatedSocialWorkerChildIdentityLink now require both same-child identity and IsChild (under 18) when the respective court investigation is ordered.
- Regression examples cover valid 17-year-old routes, age-18 rejection, wrong-child rejection, both s 4(4) applicant modes, and no-order cases showing that discretionary s 5(1A) routes do not activate identity/age conditions absent an order.

The supplied age remains an input, not independently authenticated age evidence. Identity tokens remain correlation values, not real-world identity verification. E2 Children's Act effective-version and s 47 designation review remains open. The bounded s 4/s 5 identity-and-age implementation passed exact-head full CI [51662262757](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/51662262757) at code head `3eb4f70392becf8afb8f82eb2e3e4ef55f072835`, including the executable model inventory. The implementation tranche is accepted; U-088 remains OPEN only for E2 Children’s Act effective-version/s 47 designation verification and the wider child-consumer audit. Source: source/section-4-5-child-identity-age-continuity-2026-12-24.md.

## U-087 source-boundary refinement — sections 4 to 6 evidence lifecycle (24 December 2026)

The source audit `source/section-4-6-evidence-lifecycle-source-boundary-audit-2026-12-24.md` now distinguishes:
- s 4(6) optional supporting affidavits by persons with knowledge (not a universal filing precondition);
- s 4(7)(a) repository capture and s 4(7)(b) immediate submission as distinct sibling duties with different application scope;
- s 5(1) application consideration, discretionary receipt of additional oral/affidavit evidence and conditional record inclusion;
- s 5(3) service-packet record of evidence and s 6(1A)/6(2) hearing-stage further evidence as later, distinct lifecycle stages;
- Form 6 application, separate office-use Form 6A and Form 3 adult reporter affidavit without inventing a universal Form 3 = s 4(6) supporting-affidavit mapping.

No provenance code was added from this audit. In particular, the model must not infer authenticity, admissibility, truth, judicial weight or actual repository operation from an identity token or capture duty. U-087 remains OPEN pending staged source-grounded lifecycle modelling, A1/A3 source/commencement verification and regression coverage for wrong-stage substitution, optional affidavits, oral evidence and court discretion.


## U-087 — staged evidence lifecycle implementation increment (24 December 2026)

The earlier source-boundary audit is now followed by a bounded implementation in `DomesticViolence/InterimOrders.lean` and `DomesticViolence/FinalOrders.lean`:

- `DvaEvidenceForm` `DvaEvidenceLifecycleStage` explicitly distinguish affidavit/oral evidence and application accompaniment/s 5 initial consideration/s 6 hearing.
- `Section5AdditionalEvidenceLifecycleLink` binds evidence received under s 5(1) to the same record item and stage, while leaving receipt discretionary.
- `Section6FurtherEvidenceLifecycleLink` binds court-directed further hearing evidence, when adduced, to the same item in the proceedings record at the s 6 hearing stage.
- `Verification.lean` contains positive oral/affidavit examples, wrong-stage and wrong-item negatives, and inactive-trigger examples for absent s 5 receipt and absent s 6 direction.

This does not establish source authenticity, admissibility, truth, judicial weight or merits. Exact-head CI for code head `a9ca8d111efc92afadecdb31ce844cbcb3f9e867` has not yet been returned; acceptance is withheld. U-087 remains OPEN.


## U-087 — section 6 evidence discretion and lifecycle join correction (24 December 2026)

The first lifecycle tranche has been extended and a pre-existing overconstraint corrected:

- `Section6NoAppearanceWithoutInterim` and `Section6OpposedHearing` now distinguish the court's discretionary direction for further evidence from the duty to consider evidence once directed. Further oral/affidavit evidence is no longer a universal precondition to either route; prior s 5(1) evidence remains independently required.
- `Section6NoAppearanceEvidenceLifecycleLinkedCompliant` and `Section6OpposedHearingEvidenceLifecycleLinkedCompliant` join each hearing route's direction fact to the per-item evidence lifecycle record. When further evidence is adduced, it is linked to the same item in the s 6 proceedings record.
- Regressions cover no-direction/no-further-evidence acceptance, direction without consideration rejection, positive per-item hearing linkage and a mismatch between the route's direction flag and lifecycle record.

This is a substantive correction to the earlier AR-043/AR-044 description: further evidence is not mandatory in every case. Exact-head CI is still outstanding for code head `e94c00ee7070e4de2ef114362187cc156ef17fa4`. U-087 remains OPEN.


## U-087 — CI failure diagnosis and section 5B identity increment (24 December 2026)

The exact-head run 51663690246 for the section 6 lifecycle tranche failed at the verification theorem projection in `DomesticViolence/Verification.lean:2460`. The section 6 model files compiled; whitespace, proof-hole scan, Lake resolution and the full Lean build passed. The executable inventory step exposed an over-deep conjunction projection. Corrected in `428adf5551ce9a5d89401efb70ec1bcd36c3359f`; acceptance awaits exact-head CI for the current combined code.

A second Act-only increment adds provider identity continuity for DVA s 5B: the believed-capable provider, direction target and responding provider; the provider actually served (which starts the five-ordinary-court-day clock); and the hosting/disclosing provider that receives the removal/disable-access order. Positive and mismatched-identity regressions are in `Verification.lean`. Source note: `source/section-5b-provider-identity-continuity-2026-12-24.md`. U-087 remains OPEN until exact-head CI succeeds and the evidence lifecycle coverage is reconciled. No regulations or forms are being formalised in this increment.


## U-087 — section 6 correction verified; section 5B identity chain extended (24 December 2026)

The section 6 projection correction at code commit `428adf5551ce9a5d89401efb70ec1bcd36c3359f` has exact-head workflow run 51666910424 completed successfully: whitespace, proof-hole scan, Lake resolution, full Lean build and executable model inventory all passed. This supersedes the earlier failed run 51663690246, whose sole blocking error was the over-deep projection at Verification.lean:2460.

The subsequent section 5B identity increment now joins direction and service provider identities as one chain, while keeping the hosting/disclosure provider for a s 5B(6) removal order distinct where appropriate. Current code head: `2b0a24ec44740eabe0f8f518cacfb930731a18de`. Exact-head CI is not yet confirmed for this later head. U-087 remains OPEN.


## Section 5B(7)-(8) and section 17(3) implementation update — 24 December 2026

The latest Act-only increment adds respondent-notification identity and offence-path continuity:

- Section 5B(7): the provider furnishing information, the provider sending the electronic notice, the intended respondent, and the information item notified are separately identified and linked. The existing notification contract retains the 48-hour limit and required notice contents. A notice one hour beyond the limit is rejected.
- Section 5B(8): the provider identity, maintained-list entry and provider submitting a change notice are linked. The existing list-content and “without undue delay” duties remain explicit. The model does not simulate the Director-General's administrative system or claim that list distribution actually occurred.
- Section 5B(11)(b): the false-affidavit route is restricted to the two statutory affidavit contexts: the extension/cancellation application under s 5B(3)(b) and the removal-order challenge under s 5B(6)(b).
- Section 5B(11)(c): the non-compliance offence now depends on the s 5B(6) removal-order provider identity link, rather than an unqualified Boolean.
- Section 5B(11)(d): the notification-failure route is conditional on information having been furnished to the court; it does not create a notification offence before the statutory trigger.
- All three newly explicit offence routes project separately into the existing s 17(3) offence interface. The earlier s 5B(11)(a) response-time projection remains separate.

The source-to-model note is source/section-5b-notification-and-section-17-offence-continuity-2026-12-24.md. Exact-head CI for the latest code head is pending; this increment is implemented but not yet CI-accepted. Continue U-087 and the broader Act-wide source/semantic audit.


## U-082 / U-087 — section 4 route-bound capture and submission (24 December 2026)

Added Section4BApplicationRoute and Section4CaptureSubmissionBoundaryLink in DomesticViolence/Application.lean. Both s 4(1)(b)(i) ordinary and s 4(1)(b)(ii) urgent direct routes remain subject to s 4(7)(a) repository capture. Only the ordinary (b)(i) route activates s 4(7)(b) immediate submission. The submitted application identity must equal the captured application identity. The urgent direct route requires its urgent/out-of-hours-or-non-court-day/court-direction gateway and does not activate the ordinary-route submission duty.

This tightens the earlier aggregate capture/submission representation without asserting that a repository is operational or that external directives have been issued. The s 6A commencement and directive dependencies remain open. Source note: source/section-4-capture-submission-and-section-1-close-relationship-2026-12-24.md. Exact-head CI for the current code head is pending.

## U-087 — s 6 direction/adduction trigger correction (24 December 2026)

The s 6 further-evidence contract has been tightened after source-to-model review. A court direction alone no longer forces an evidence-form or record-item entry where no evidence is adduced; adduced evidence now requires the direction, an oral/affidavit form, same-item record identity and s 6 hearing-stage linkage. Added regressions for direction-without-adduction acceptance and adduction-without-direction rejection. The model is limited to the DVA s 6 further-evidence route and does not exclude evidence received under a separate procedural power. Exact-head CI must be obtained before acceptance.

## U-082 — section 4(7)(a) duplicate-identity resistance (24 December 2026)

The section 4(7)(a) inventory now requires unique document identities across the application, all supporting affidavits and all prescribed-information records, in addition to list/count agreement and per-item capture qualification. A regression rejects reuse of the application identity as a separately enumerated affidavit. U-082 remains OPEN: this does not establish real-world inventory completeness, prevent upstream omission before model entry, verify repository operation, or resolve s 6A commencement/directive availability. Exact-head CI is pending.

## U-082 verification correction — 24 December 2026

The first exact-head run for the duplicate-identity increment failed only in the positive capture-fixture proof: the new identity-list helper was not unfolded, so Lean retained a `List.Nodup` goal. The model and all other modules compiled. The proof now unfolds `Section4RepositoryCaptureDocumentIdentities`; the corrected head is `a5505aff02e06c40db39d96d472c7af69220904e`. Re-run full CI including executable inventory before acceptance.

## U-087 — section 5 evidence-form and record projection (24 December 2026)

The s 5(1) lifecycle now has an explicit theorem projecting the form, record-inclusion, same-item and initial-consideration-stage obligations under the actual submission/receipt triggers. A negative regression rejects a received item without an identified oral/affidavit form; the no-receipt branch remains accepted. This is a conditional statutory-duty projection, not a mandatory evidence-receipt rule and not a finding about authenticity, admissibility, truth or weight. Exact-head CI pending.

## U-082 / U-087 verification checkpoint — 24 December 2026

U-082 duplicate-identity inventory correction is verified at code head `a5505aff02e06c40db39d96d472c7af69220904e` by exact-head run [51672647618](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/51672647618), all stages including executable inventory passed. The later s 5 evidence-form/record projection at code head `d13fa8c8fa5796652ce042cbad96d31451620e96` is under exact-head run [51672818537](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/51672818537); Lean build passed, executable inventory was still running at last check. Do not extend U-082 acceptance to the newer code head or mark the U-087 increment accepted until that run completes.


## U-087 / U-082 follow-up — cross-stage evidence and affidavit submission continuity (25 December 2026)

Two bounded model gaps have been addressed:
- Section 5(1) additional-evidence identity is now joined to its consideration as prior evidence at the s 6 hearing for both s 6(1A) and s 6(2), without conflating it with further evidence newly directed at the hearing.
- The ordinary s 4(1)(b)(i) submission route now correlates every captured supporting affidavit with the complete set submitted to court. The urgent direct route remains outside s 4(7)(b)'s immediate-submission duty.

Implementation and regression record: `source/section-4-to-6-evidence-continuity-2026-12-25.md`. Exact-head full CI is pending for code head `24900931046ddc8f01f6598b1bcc483faad31411`, workflow [51675242674](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/51675242674). Neither issue is closed: upstream inventory completeness, source reconciliation and operational evidence remain outstanding.

**Verification correction — 25 December 2026:** workflow 51675242674 failed only in executable inventory after the Lean build; two malformed section 6 projection proof blocks were corrected in `c1b62083e1c1bb651caaece514ba234387de0f83`. Exact-head CI for the corrected head is pending in [run 51675417813](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/51675417813). U-082 and U-087 remain open.

## Section 2A–2B reporter qualification follow-up — 25 December 2026

Added a same-identity link from the s 2A functionary reporter record to an evidence-backed section 1 functionary qualification, and a same-identity age ≥18 qualification for the s 2B adult reporter. Regressions reject mismatched identities and an under-age reporter. These links do not establish actual appointment/age documentation, course-of-duties, epistemic threshold or report receipt. Exact-head CI is pending in [run 51675816001](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/51675816001). Do not close the broader reporting audit or source-authority gate on this increment.

**Section 2A consumer correction:** workflow 51675816001 failed only in executable inventory due to stale WholeAct consumers of the former reporter-link fields. `WholeAct.lean` was reconciled to the new canonical identity-linked structure in `272e3a629ec7d96fae31029032149c3d313d5aa1`. Corrected exact-head workflow [51676005079](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/51676005079) is queued. Broader reporting source reconciliation remains open.

## Section 2A–2B identity continuity increment — 25 December 2026

The s 2A verification consumers have been reconciled to the canonical identity-linked functionary structure. The s 2B protection and failure-offence paths now each require the same adult reporter identity and an age witness of at least 18. Positive, wrong-identity and under-age regressions are present. Exact-head CI [51676394246](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/51676394246) is queued for code head 0150674cf111d196c227ce48c0dd235c0a9bc3c2; this increment remains unaccepted pending the executable model inventory.

Remaining boundaries are deliberate: no authentication of real-world identity or age, no finding of actual good faith, and no criminal guilt inference. The broader s 2A/2B statutory-source reconciliation, A1 source authority, A3 s 6A commencement and independent legal review remain open.


**Verification correction — 25 December 2026:** run 51676394246 failed in Verification.lean after the full build because four section 4 representative tests referenced the wrong nested qualification field. Restored the section 4-specific field in code head 114504e8da4090e66c227ce48c0dd235c0a9bc3c2. Exact-head workflow [51676576954](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/51676576954) is running. This is a verification-consumer correction, not a change to the statutory model.


## Section 2A–2B follow-up — 25 December 2026

The s 2A(2)(c) further-services record is now bound to the same report and functionary identities as the originating compliant report. The model keeps service/referral provision discretionary and does not make it a reporting-duty prerequisite. Section 2B now has a full recipient-stage example in which a social worker receives the initial report and a separately qualified SAPS member receives prescribed submission; the identities may differ, and a wrong initial-recipient identity is rejected. Exact-head CI for `eb637f98db3bf00e6b8baeefcf1f1f68947945d1` is pending. The preceding tranche passed exact-head CI 51676576954; this newer increment is not yet accepted.


**Exact-head CI checkpoint:** workflow [51677340679](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/51677340679) for code head `eb637f98db3bf00e6b8baeefcf1f1f68947945d1` has passed whitespace validation, proof-hole scan, Lake workspace resolution and full Lean build. The executable model inventory is still running; the tranche is not yet accepted.


## Section 1–2 reporting-definition linkage — 25 December 2026

The section 2A and 2B reporting facts now carry incident and complainant identity keys and each route has a link to qualifying section 1 definition evidence. Both links require exact incident and target identity continuity. Regressions reject wrong incident, wrong complainant, and (for s 2A) a residual-conduct form that lacks paragraph (j)'s own harm/reasonable-belief threshold. This formalises the relation between a report and its cited definition evidence; it does not establish that an allegation is true or that a court has made a finding. Code head `eca78df44f301f3a8576472fadd4e2729b358fa0`; exact-head CI has not yet been returned. The previous increment passed workflow 51677340679.


**Exact-head CI:** workflow [51677895741](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/51677895741) is queued for the updated `main` head. The current section 1–2 report-definition increment remains unaccepted pending all checks, including executable model inventory.


**CI correction:** initial workflow [51677895741](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/51677895741) built the base module but failed while compiling `Reporting.lean`: the new s 2B link had been placed before `Section2BReportFacts` and `Section2BCompliant` were declared. Moved the s 2B link block after those declarations in commit `495179ae33f1151852664bff8f64c28653869e06`. A subsequent exact-head workflow [51677977398](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/51677977398) has passed the full Lean build; executable inventory is running. Acceptance remains withheld pending its success.


**CI status correction:** run [51677977398](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/51677977398) also checked out the pre-relocation source and failed in executable inventory with the same declaration-order error (`Section2BCompliant` referenced before declaration). The source relocation is in commit `495179ae33f1151852664bff8f64c28653869e06`. Corrected-head workflow [51678117508](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/51678117508), triggered after that correction, is queued. Acceptance remains withheld pending this run's full success.


## Protected complainant status — 25 December 2026

The reporting model now requires an evidence-bearing qualification for the protected class asserted under ss 2A/2B and binds it to the complainant identity and section 1 definition target. Older-person status remains an imported-law predicate, not an assumed age. The implementation and regressions are awaiting exact-head CI at `1c9f61f235b2405c5514d305edefffa885b99163`. Previous increment passed workflow 51678117508. This is a formal model relation, not authentication of identity or a real-world medical/legal determination.


**CI correction record:** workflow [51678589072](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/51678589072) passed the Lean build but failed executable inventory because the new s 2B protected-complainant predicate preceded the s 2B report-definition predicate it consumes. Relocated that block after the s 2B report-definition declaration in commit `cb4c79ef1918a09642326dcbf2b3a19309a16f52`. Exact-head CI for the corrected source is pending; do not treat the earlier build as acceptance.


**Second CI correction record:** corrected-head workflow [51678734363](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/51678734363) built the project but executable inventory found an orphaned section 2B documentation comment left at the old insertion point after relocating the declaration. Removed that orphan in commit `36b7edf12e7955b3ba4d1ea71804c22e04ddb21e`. The actual s 2B protected-person predicate is now after its s 2B report-definition dependency. Exact-head CI for this cleanup is pending; acceptance remains withheld.


## Reporting qualification and identity checkpoint — 25 December 2026

The bounded section 2A/2B qualification and identity links are implemented and their current exact-head executable inventory passed in workflow [51678849950](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/51678849950). Do not keep the already implemented reporter qualification, protected-complainant linkage or independently qualified section 2B recipient stages listed as unimplemented gaps.

The following remain unresolved and must not be inferred from that pass:

- complete primary-source reconciliation of sections 2A–2B and their prescribed forms/manner;
- authoritative instrument details for the prescribed submission route;
- A1 source-authority gate;
- A3 section 6A commencement and operative-date treatment;
- independent legal review.

The model binds record identities and supplied qualification evidence; it does not authenticate real-world persons, appointments, registration, age, actual delivery/receipt or the truth of a report. See `source/section-2a-2b-occupational-and-identity-safeguards-2026-12-25.md`.

## U-089 — Section 3(3) actor-to-arrest-route assessment continuity — RESOLVED (bounded DVA model)

**Status:** incident-continuity and supported-assessment implementation passed exact-head full CI at code head `5de82047ea8e3a49839bee660bc175081b8dde2c` in run [51775102401](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/51775102401). A further test-only increment adds explicit rejection of missing incident tokens on either record; exact-head full CI passed at code head `322588f1fc90410ee4b5b4ac26e3242e0946ddbf` in [run 51775213373](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/51775213373). External/source and interpretive questions remain open. The section 3(3) assistance route is joined to the qualifying officer circumstances in either subsection (1) or (2) and requires the same peace-officer identity; the link does not assert that an arrest was actually effected. The follow-on audit identified that officer identity alone could pair records from different incidents. Both arrest and assistance facts now carry optional incident-correlation tokens; the composite link requires both tokens to be present and equal. Missing tokens do not match by default; separate regressions reject an absent token on either side even when the other side has a value. The s 3(3)(b) trigger now preserves the statutory disjunction between no issued order and no pending application; regressions cover each single-absence case and the both-present boundary. The s 3(1) and (2) arrest predicates also require a supported evidential basis (source identified, facts available at decision, relevant factors considered); positive but unsupported suspicion/belief is rejected. Positive projection and negative mismatch/basis regressions are recorded in `DomesticViolence/Verification.lean`.

Source/implementation record: `source/section-3-assistance-arrest-actor-continuity-2026-12-25.md`.

**Disposition — RESOLVED for the DVA model:** the section 3(3) assistance route is joined to the qualifying arrest route, same peace-officer identity and same present incident token; missing/mismatched incident tokens and the statutory no-order/no-pending-application disjunction have regression coverage. Exact-head full CI [51775213373](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/51775213373) passed. The Criminal Procedure Act qualification and section 18B operational requirements are external/instrument content and are not imported under the DVA-only mandate. This model does not authenticate real-world records or prove incident identity; factual accuracy and independent legal review remain external assurance boundaries.
## U-090 — Section 3A evidential support and assessment sufficiency — RESOLVED (bounded model)

**Status — accepted for the bounded DVA model:** Section 3A rejects a bare reasonable-suspicion assertion unsupported by an identified source, facts available at decision time and consideration of relevant factors. Force, if used, additionally requires a supported necessity basis after refusal and resistance. The evidence-support predicate does not establish truth, completeness, admissibility or correct weighing. The DVA predicate remains distinct from SAPS National Instruction 7/1999 topic 10(2).

**U-089 verification acceptance — 25 December 2026:** exact-head full CI [51681183304](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/51681183304) passed at code head `61649f170a4eb6e1b7c4ec86f51240325a4f1b4b`, including the executable model inventory. The section 3(3) assistance-to-arrest actor continuity increment is accepted. Remaining U-089 concerns are the external Criminal Procedure Act qualification evidence and broader section 18B operational/source assurance; these are not defects in the bounded identity-link theorem.


**U-090 refinement — National Instruction 7/1999 topic 10(2):** the source/model boundary is now tested constructively. The Instruction's "element of violence" and SAPS-member suspicion predicate can pass where the Act-level model rejects either the absence of a physical-violence element or an unsupported evidence basis. The two witnesses are recorded in `source/section-3a-national-instruction-divergence-2026-12-25.md`. This does not resolve the legal hierarchy/interpretation question; no Instruction wording is imported into the Act. Combined exact-head CI passed in [run 51683788876](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/51683788876) for code head `fdb3d62d27d9795148f1541ac836620563b8da0c`.


**U-090 verification expansion:** a positive force-use case now demonstrates that supported, member-attributed necessity following refusal and resistance is accepted; no-force remains free of an artificial necessity requirement. The negative unsupported-basis cases remain. Exact-head CI [51682001245](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/51682001245) is queued; do not close U-090 until the executable inventory passes.


## U-091 — Section 17(1)(a) contravention-to-issued-order integration — RESOLVED (bounded DVA linkage)

**Status:** bounded linkage implemented; exact-head CI pending. `Section17Section7OrderBreachLink` now requires an issued s 7 protection order, an order term included in that order, same protection-order and term identities across order/breach records, the same respondent, and the selected s 17(1)(a) offence constructor. Negative regressions reject unissued orders, wrong order, wrong term, wrong respondent and wrong offence class. Source: `source/section-17-1-a-issued-order-term-breach-link-2026-12-25.md`.

**Disposition — RESOLVED for the bounded current-Act linkage:** the s 17(1)(a) offence is tied to an issued s 7 order, included term, same order/term/respondent and a term satisfying the existing s 7 validity predicate. Exact-head full CI [51687213879](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/51687213879) passed, and subsequent whole-project exact-head CI continues to compile and execute the model inventory. AR-050 remains the authority for full s 7 semantics. Criminal fault/proof, admissibility, real-world evidence and independent legal review are not additional statutory elements supplied by this linkage.


**U-091 CI correction:** initial run [51686519382](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/51686519382) passed the full Lean build but failed executable inventory because two theorem projections in `Offences.lean` selected the wrong conjunction components. The projections have been corrected in commit `e23a443d2b5bcb258b6576c8de75b6a305b07568`; no offence predicate or statutory condition was weakened. Corrected-head exact CI remains pending.


**U-091 section 7 term-validity refinement:** the linked offence predicate now additionally requires the modeled order term to satisfy `Section7ProhibitionPermitted`. A negative regression rejects a shared-residence exclusion where the s 7 best-interests condition is absent. Latest code head: `77abb81964436e7a4cd8b853d6a579894b7049c5`; exact-head CI pending.


**U-091 second CI correction:** run [51686833651](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/51686833651) passed the full Lean build but executable inventory identified two projection paths that were not updated after the s 7 validity conjunct was added. Corrected in code commit `6fadd14ec813caf75f339ac2ab5f18106a432f14`; latest exact-head run [51686986680](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/51686986680) is in progress. No statutory condition was removed.


**U-091 third CI correction:** run [51686986680](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/51686986680) passed the full Lean build but the executable inventory found the positive s 17(1)(a) fixture had not unfolded `Section7ProhibitionPermitted`. The verification simp set was corrected in commit `046e69a6b1ffe06f2b80e4a6b2f92bbb541e97ac`; latest exact-head CI is pending. The underlying statutory predicate remains unchanged.


**U-091 acceptance:** exact-head full CI [51687213879](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/51687213879) passed for code head `046e69a6b1ffe06f2b80e4a6b2f92bbb541e97ac`, including executable model inventory. The bounded s 17(1)(a) issued-order, term, respondent and s 7 validity linkage is accepted. The remaining criminal-proof, full s 7 semantics and legal-review boundaries remain open.


## U-092 — Section 17(1)(b)–(c) section 11 event/direction integration — RESOLVED (bounded DVA linkage)

**Status:** bounded implementation added; exact-head CI pending. Paragraph (b) is linked to the same section 11 identity-revealing publication event and affected-party identity. Paragraph (c) is linked to the same issued section 11(2)(b) direction and qualified court, with the original pre-14-April-2023 “further information” restriction and substituted broader scope preserved. Source: `source/section-17-1-b-c-section-11-publication-direction-links-2026-12-25.md`.

**Disposition — RESOLVED for the bounded current-Act linkage:** the s 17(1)(b) offence is joined to the same s 11 publication event and affected party; s 17(1)(c) is joined to the same issued s 11(2)(b) direction and court, preserving the text-sensitive scope distinction. Exact-head full CI [51687464001](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/51687464001) passed. Full s 11 source/semantic review remains within its own audit. Criminal proof, authenticity, evidential reliability and independent legal review remain external assurance boundaries, not missing DVA linkage predicates.


**U-092 acceptance:** exact-head full CI [51687464001](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/51687464001) passed for code head `dae4359c62dbbdf4de920ed420eaade3045c6ebb`, including executable model inventory. The bounded publication-event and direction-event integration is accepted; criminal proof, source reconciliation and independent legal review remain open.


## U-093 — Section 17(1)(d) affidavit/declaration document integration — RESOLVED (bounded DVA linkage)

**Status:** bounded s 8(4)(a) affidavit link implemented; exact-head CI queued. `Section17Section8AffidavitFalseStatementLink` joins the offence to the same breach affidavit presented with the warrant and to the complainant who made it. Material falsity and wilfulness remain cumulative. Source: `source/section-17-1-d-section-8-affidavit-identity-link-2026-12-25.md`.

**Disposition — RESOLVED for the bounded current-Act linkage:** the affidavit route is tied to the same s 8(4)(a) breach affidavit and complainant; the alternative declaration route is tied to the same DVA application and declarant and its current commencement boundary. Exact-head full CI [51688352232](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/51688352232) passed. The model does not infer falsity from presentation; criminal proof, authenticity, evidential reliability and independent legal review remain separate assurance boundaries.


**U-093 declaration companion:** `Section17ApplicationDeclarationFalseStatementLink` now joins the declaration to the same DVA application and declarant and requires conduct on or after 3 April 2024. Negative regressions cover declaration/application/declarant mismatch, non-DVA application and pre-commencement conduct. Combined code head `19eb7bb8a33a1ce57a6f5c084d6a3408ed080c17`; exact-head CI pending. This remains a typed evidence interface, not authentication or proof of falsity.


**U-093 CI correction:** initial run [51688120381](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/51688120381) passed the full Lean build but executable inventory found a declaration-order error: the new declaration link referenced the versioned offence type before its declaration. The evidence interface was moved below the versioned offence definition in `19eb7bb8a33a1ce57a6f5c084d6a3408ed080c17`. Latest exact-head CI [51688352232](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/51688352232) is queued. No statutory predicate was changed.


**U-093 acceptance:** exact-head full CI [51688352232](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/51688352232) passed for combined code head `19eb7bb8a33a1ce57a6f5c084d6a3408ed080c17`, including executable model inventory. The bounded s 8(4)(a) affidavit and post-3-April-2024 declaration/application/declarant links are accepted. Criminal proof, document authenticity, evidential reliability and independent legal review remain open.

**A5 consumer increment — section 5(4)(c), 25 December 2026:** Section5NoInterimServiceReturnCaptureDefinitionLink now binds the no-interim-order service-return capture to the same clerk, statutory event and return document under the defined capture requirements. Positive, wrong-document, missing-format and interim-route boundary regressions were added. Exact-head CI pending. This supplements s 5(3)(c) and s 5(5)(b); U-082 remains open for document-universe assurance, provenance and s 6A commencement/operability.

**B1 source-parent increment — section 1 “clerk of the court”, 25 December 2026:** the unnumbered parent DVA:s1-def:L117:clerk-of-the-court is validated against the existing historical identity ledger and current 52-term sequence. The assistant-clerk inclusion is part of the same parent; no B1 child unit or locator count is invented. The appointment-based definition is unchanged by Act 31/2008 item 1 and retained without substantive amendment marking in Act 14/2021 s 2. Source note: source/b1-primary-source-reconciliation-section-1-clerk-of-the-court-2026-12-25.md. This does not close the remaining A1/B1/A5 work.

**A5 consumer increment — s 5 capture branches (25 December 2026):** The three section 5 capture events are now separately linked to the defined term: s 5(3)(c) interim-order capture, s 5(4)(c) no-interim return-of-service capture, and s 5(5)(b) anticipated-return notice capture. Exact-head full CI passed in runs 51689552942, 51690043788 and 51689929455 respectively, each including the executable model inventory. The identified statutory consumer links across ss 4, 4A, 5 and 6 are now implemented; U-082 remains open for complete real-world document inventory, omission/duplication resistance, provenance and s 6A commencement/operability evidence.

## U-094 — Disability definition remaining consumer reconciliation — RESOLVED (identified current consumers)

**Severity:** Medium  
**Category:** A5 definition-use traceability  
**Anchors:** DVA s 1(1), definition “disability”; DisabilityStatus and IsDvaDisability in DomesticViolence/Definitions.lean.

**Enacted structure:** The definition requires a moderate-to-severe limitation of a person's ability to function or perform daily activities as a result of an impairment in one of six domains: physical, sensory, communication, intellectual, mental or psychological. The six domains are alternatives; the severity, functional-effect and causal conditions are cumulative.

**Implementation:** DisabilityStatus now records the moderate-to-severe threshold, functional/daily-activity limitation, causal connection and one of the six typed domains. IsDvaDisability requires all three cumulative conditions. Verification adds six positive domain cases and negative cases for insufficient severity, no functional/daily-activity limitation and no impairment causation. The s 2A/s 2B protected-complainant class and s 7(4) emergency-maintenance beneficiary now consume this predicate. Exact-head full CI [51692881816](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/51692881816) passed for code head a2013a3b23a0f3cf5811a1b2ae3ffe12d884170f.

**Disposition — accepted for identified direct consumers:** the DVA section 1 disability definition is now consumed in the known operative routes: ss 2A(2) and 2B(1) protected-person qualification; s 7(4) emergency-maintenance beneficiary; s 18B(2)(a)–(b) service class; s 19(1)(c) legal-aid recipient; and the s 1 care-giver definition's protected-person referent. The s 18B route remains class-level; the s 19 route is recipient-specific; the care-giver route types child, disability and Older Persons Act referents. Exact-head full CI passed for the s 19 link [51807355881](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/51807355881) and care-giver referent [51807729837](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/51807729837), in addition to the earlier accepted s 2A/s 2B/s 7(4)/s 18B consumer head [51692881816](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/51692881816). **U-094 is closed for the identified statutory consumer set.** This does not close the wider A5 definitions audit, source/version reconciliation, the factual evidence dependencies or independent legal review. Do not treat the predicate as a diagnosis or authenticated medical finding.

**Source:** source/b1-b2-primary-source-reconciliation-section-1-disability-2026-12-25.md; existing exact Gazette collation source/section-1-new-definitions-disclosure-through-electronic-identity-number-exact-collation.md.

**A5 increment — s 18B disability service class, 25 December 2026:** the aggregate service category in s 18B(2)(a)–(b) is linked to the section 1 disability definition through Section18BDisabilityServiceClassDefinitionLink. This class-level link passed exact-head full CI [51692881816](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/51692881816). The actual service catalogues and departmental operational duties remain open. Source: source/section-1-disability-definition-section-18b-class-link-2026-12-25.md.

**A5 increment — s 19(1)(c) disability legal-aid recipient, 25 December 2026:** `Section19LegalAidWithinPower` now requires typed `IsDvaDisability` evidence for the person-with-disability recipient route, bound to the same recipient identity. Other statutory recipient routes remain independent. Positive/negative regressions cover valid evidence, missing evidence, identity mismatch and insufficient severity. **Accepted:** exact-head full CI [51807355881](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/51807355881) passed, including executable model inventory. Source: `source/section-1-disability-definition-section-19-legal-aid-link-2026-12-25.md`.

**A5 increment — care-giver protected-person referent, 25 December 2026:** `CareGiverProtectedPersonQualification` now types the child, disability and older-person referents. The disability route requires `IsDvaDisability`; child uses the under-eighteen definition; older person uses the Older Persons Act qualification. `IsDvaCareGiver` composes this with the unchanged care-giver age and care/contact conditions, and existing s 2A(2)/s 4(3) functionary consumers inherit the link. Positive and negative regressions cover all three referents. **Accepted:** exact-head full CI [51807729837](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/51807729837) passed, including executable model inventory.

**CI correction record — disability increment, 25 December 2026:** run 51691159152 passed the Lean build but failed the executable inventory on one missing IsDvaDisability simplification and malformed nested record separators in Verification.lean. Those proof/test defects are corrected in the subsequent combined commit; exact-head full CI remains pending. The model itself compiled before the inventory failure.

**CI correction record — disability regression fixtures, 25 December 2026:** run 51691562189 passed the full Lean build but the executable inventory still rejected three nested DisabilityStatus literals in Verification.lean. The tests now use named status constants; the semantic predicate and consumer conditions are unchanged. **Accepted:** exact-head full CI passed in [run 51747870571](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/51747870571) for code head `abdc8688fa8350ecf3d2ba24d4623ab2a4ecf6c0`, including whitespace, proof-hole, Lake workspace, full Lean build and executable model inventory.

**CI correction record — disability fixture unfolding, 25 December 2026:** run 51691865347 passed the full Lean build but failed two executable-inventory proof goals because section1DisabilityEvidence was not unfolded in the positive s 7(4) and protected-person examples. Both simp lists now unfold the named fixture; exact-head full CI pending.

**CI correction record — disability evidence proposition, 25 December 2026:** run 51692099236 passed the full Lean build but failed the executable inventory because a structure-valued definition was passed as a simp argument. A dedicated theorem now proves that fixture satisfies IsDvaDisability and is used in the two positive consumer examples. **Accepted:** exact-head full CI passed in [run 51747870571](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/51747870571) for code head `abdc8688fa8350ecf3d2ba24d4623ab2a4ecf6c0`, including whitespace, proof-hole, Lake workspace, full Lean build and executable model inventory.

**CI correction record — disability fixture declaration order, 25 December 2026:** run 51692364041 passed the Lean build but failed the executable inventory because the shared disability fixture was declared after the s 7(4) test that used it. The fixture and proof have been moved before both consumer examples. **Accepted:** exact-head full CI passed in [run 51747870571](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/51747870571) for code head `abdc8688fa8350ecf3d2ba24d4623ab2a4ecf6c0`, including whitespace, proof-hole, Lake workspace, full Lean build and executable model inventory.

**CI correction record — disability proof rewrite ordering, 25 December 2026:** run 51692623489 passed the Lean build but failed the executable inventory because IsDvaDisability was unfolded before the explicit section1DisabilityEvidenceQualifies theorem could rewrite the positive consumer goals. The two positive simp lists no longer unfold IsDvaDisability; negative tests remain fully expanded. Exact-head CI pending.

**Acceptance update — U-094, 25 December 2026:** the semantic predicate and bounded s 2A/s 2B/s 7(4)/s 18B(2)(a)–(b) consumer links passed exact-head full CI in [51692881816](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/51692881816), code head a2013a3b23a0f3cf5811a1b2ae3ffe12d884170f. U-094 remains open only for remaining statutory consumers, external qualification interfaces and source/version review; it is no longer an unimplemented semantic-predicate issue.

**U-003 statutory-content refinement — section 18B(2)(e), 25 December 2026:** the public-education complaint-institution requirement now has a typed inventory for complaints against functionaries, SAPS members and peace officers. Exact subject coverage prevents omission and duplicate substitution; each route must identify an institution that may receive the relevant complaint. One institution may serve multiple subject classes. Positive/negative regressions added; exact-head full CI pending. This does not establish the real-world institutions, their legal powers, or the final directive instruments. Source: `source/section-18b-2-e-complaint-institution-coverage-2026-12-25.md`.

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

**U-003 model refinement — operational-content directive-set identity (25 December 2026):** operational content now carries the same joint directive-set correlation identity required of issuer and consultation evidence. The integrated predicate rejects content from a different directive set; positive and negative regressions added. **Accepted:** exact-head full CI passed in [run 51747870571](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/51747870571) for code head `abdc8688fa8350ecf3d2ba24d4623ab2a4ecf6c0`, including whitespace, proof-hole, Lake workspace, full Lean build and executable model inventory. This is an internal evidence-continuity refinement and does not establish actual issuance or instrument contents. Source: `source/section-18b-operational-content-directive-set-identity-2026-12-25.md`.

## Proof elaboration correction — 25 December 2026

The executable inventory now reduces the positive route-coverage fixture by explicit simplification rather than asking Lean to synthesize a generic Decidable instance for the full proposition. The fixed finite subject list and Boolean evidence fold are unfolded directly. The previous run had already passed the remaining route coverage regressions and operational-content simplifications; this was the sole reported failure. Exact-head CI pending.

**U-003 statutory-content refinement — section 18B(2)(d), 25 December 2026:** scene assistance is now a typed four-route inventory over the two statutory responder classes and two recipient classes. Positive/negative regressions reject missing combinations, duplicate substitution and unspecified assistance. **Accepted:** exact-head full CI passed in [run 51747870571](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/51747870571) for code head `abdc8688fa8350ecf3d2ba24d4623ab2a4ecf6c0`, including whitespace, proof-hole, Lake workspace, full Lean build and executable model inventory. No operational protocol or service level is inferred. Source: `source/section-18b-2-d-scene-assistance-coverage-2026-12-25.md`.

## Executable simplification-set completion — 25 December 2026

The scene-assistance route model introduces a named finite four-pair requirement list. The operational-content and integrated-directive regression simplification sets now unfold that list wherever Section18BSceneAssistanceComplete is reduced. This ensures the positive fixture and all surrounding content tests evaluate the four combinations rather than leaving the required-list constant opaque. Exact-head CI pending.

## Scene-assistance positive-proof correction — 25 December 2026

The first scene-assistance inventory run compiled the model but left the positive four-route fixture's required-pair membership proposition opaque inside the generic List.all simplification. Added a named proof for the concrete four-route fixture that unfolds the required route list before decision, and exposed that proof to the broader operational-content regressions. The negative missing/duplicate/unspecified route cases remain independently tested. Exact-head CI pending.

**U-003 statutory-content refinement — section 18B(2)(h), 25 December 2026:** the risk-assessment content now separates direct provision of further services from referral and requires at least one route, preserving the enacted alternative. Regressions accept either route and reject neither. **Accepted:** exact-head full CI passed in [run 51747870571](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/51747870571) for code head `abdc8688fa8350ecf3d2ba24d4623ab2a4ecf6c0`, including whitespace, proof-hole, Lake workspace, full Lean build and executable model inventory. No clinical scoring method, threshold or service level is inferred. Source: `source/section-18b-2-h-risk-assessment-service-alternative-2026-12-25.md`.

**U-003 statutory-content refinement — section 18B(2)(a), 25 December 2026:** the child and older-person service categories now have class-level definition links, complementing the existing disability link. Child uses the DVA under-18 definition; older-person status remains imported from the Older Persons Act. Positive/negative regressions added. **Accepted:** exact-head full CI passed in [run 51747870571](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/51747870571) for code head `abdc8688fa8350ecf3d2ba24d4623ab2a4ecf6c0`, including whitespace, proof-hole, Lake workspace, full Lean build and executable model inventory. No individual evidence or invented age threshold is imposed on the aggregate directive class. Source: `source/section-18b-2-a-protected-class-definition-links-2026-12-25.md`.

**U-003 statutory-content refinement — section 18B(2)(a)–(b), 25 December 2026:** vulnerable-person service and protective-handling content is now represented separately for children, complainants with disabilities and older complainants. A common policy may cover multiple classes; no distinct treatment regime is invented. Negative regressions reject omission of any class's protective-handling coverage. **Accepted:** exact-head full CI passed in [run 51747870571](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/51747870571) for code head `abdc8688fa8350ecf3d2ba24d4623ab2a4ecf6c0`, including whitespace, proof-hole, Lake workspace, full Lean build and executable model inventory. Source: `source/section-18b-2-a-b-vulnerable-protection-coverage-2026-12-25.md`.

## Operational-content fixture migration — 25 December 2026

The class-specific protective-handling refinement was applied to the earlier disability-class fixture first; the main integrated operational-content fixture still contained the former aggregate protectiveMannerForThoseComplainantsSpecified field. That remaining fixture now supplies the three class-specific protective-handling propositions. The legal predicate is unchanged from the preceding increment; this is a verification-fixture migration. Exact-head CI pending.

## Verification fixture declaration-order correction — 25 December 2026

The first child/older-person class-link inventory attempt found that both new link fixtures referenced section18bTestOperationalContent before its declaration. Each class-link fixture now supplies its own explicit vulnerable-service record, avoiding a forward reference while retaining the same six positive class/service conditions. Exact-head CI pending.

**U-003 interpretive refinement — section 18B(2)(c), 25 December 2026:** the adult service class is explicitly modelled as the complement of the DVA under-18 child class. The subsection does not separately define "adult"; the derived boundary is recorded for independent legal review. Boundary tests accept age 18 and exclude age 17. **Accepted:** exact-head full CI passed in [run 51747870571](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/51747870571) for code head `abdc8688fa8350ecf3d2ba24d4623ab2a4ecf6c0`, including whitespace, proof-hole, Lake workspace, full Lean build and executable model inventory. Source: `source/section-18b-2-c-adult-service-class-definition-2026-12-25.md`.

## Adult-class exclusion proof correction — 25 December 2026

The first adult-class CI run caught an argument-order error in the theorem excluding a child from the derived adult class. The equivalence yields a proof of not-IsChild from an adult-class assumption; that negation must be applied to the child proof. The theorem now applies the two propositions in the correct order. Exact-head CI pending.

**U-003/A5 refinement — section 18B(2)(e), 25 December 2026:** complaint-subject labels now have exact definition links to functionary, SAPS-member and peace-officer qualification predicates. The model does not assume the classes are mutually exclusive. Positive/negative regressions added. **Accepted:** exact-head full CI passed in [run 51747870571](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/51747870571) for code head `abdc8688fa8350ecf3d2ba24d4623ab2a4ecf6c0`, including whitespace, proof-hole, Lake workspace, full Lean build and executable model inventory. Source: `source/section-18b-2-e-complaint-subject-definition-links-2026-12-25.md`.

**U-003/A5 refinement — section 18B(2)(d), 25 December 2026:** the affected-child scene-assistance recipient class now uses the DVA child boundary plus a separate affectedness input. The model does not define an exhaustive affectedness test. Positive/negative regressions added. **Accepted:** exact-head full CI passed in [run 51747870571](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/51747870571) for code head `abdc8688fa8350ecf3d2ba24d4623ab2a4ecf6c0`, including whitespace, proof-hole, Lake workspace, full Lean build and executable model inventory. Source: `source/section-18b-2-d-affected-child-recipient-definition-2026-12-25.md`.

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

**U-003/A5 refinement — section 18B(2)(e), 25 December 2026:** public education now covers the functionary-duty anchors currently registered in WholeAct (currently s 2A(2)). This is not claimed to be exhaustive; the broader functionary-obligation requirement remains open pending Whole-Act catalogue completeness and source reconciliation. **Accepted:** exact-head full CI passed in [run 51747870571](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/51747870571) for code head `abdc8688fa8350ecf3d2ba24d4623ab2a4ecf6c0`, including whitespace, proof-hole, Lake workspace, full Lean build and executable model inventory. Source: `source/section-18b-2-e-functionary-obligation-coverage-2026-12-25.md`.

**U-003/A5 refinement — section 18B(2)(e), 25 December 2026:** the registered s 2A(2) functionary duty is decomposed into nine mandatory education topics, each linked to Section2AReportFacts. Section2ACompliant entails each component. The discretionary further-services limb is excluded from the mandatory-duty list. Exact-head full CI pending; broader Whole-Act functionary-duty completeness remains open. Source: `source/section-18b-2-e-functionary-duty-components-2026-12-25.md`.

## Section 18B(2)(e) functionary-duty proof correction — 25 December 2026

The first exact-head build of the new Section18BFunctionaryDuty-to-Section2AReport link succeeded, but the executable model inventory exposed a theorem proof that did not project the nine conjuncts of Section2ACompliant into the duty-specific goals. The proof now destructures the established statutory conjunction once and discharges each constructor case from its corresponding fact. No duty has been added or removed; the optional further-services limb remains outside the mandatory list. **Accepted:** exact-head full CI passed in [run 51747870571](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/51747870571) for code head `abdc8688fa8350ecf3d2ba24d4623ab2a4ecf6c0`, including whitespace, proof-hole, Lake workspace, full Lean build and executable model inventory.

## Section 18B(2)(f)–(g) — accredited-shelter service-scope coverage (25 December 2026)

Replaced the opaque shelter-governance propositions with typed service-scope, service-standard and minimum-condition records. Every identified service scope requires at least one specified standard and one specified minimum condition, with no orphan records. Designation remains independent. No substantive service criteria or accreditation thresholds are invented. Positive and negative regressions added. **Accepted:** exact-head full CI passed in [run 51747870571](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/51747870571) for code head `abdc8688fa8350ecf3d2ba24d4623ab2a4ecf6c0`, including whitespace, proof-hole, Lake workspace, full Lean build and executable model inventory. Source: `source/section-18b-2-f-g-shelter-service-scope-coverage-2026-12-25.md`.

**U-003/A5 refinement — section 18B(2)(f)–(g), 25 December 2026:** shelter governance now has typed, scope-bound standard and minimum-condition records, separate from designation. This formalises coverage structure only; the actual directive's accreditation criteria, service taxonomy and substantive requirements remain unavailable for verification. No real-world shelter accreditation or compliance is inferred. **Accepted:** exact-head full CI passed in [run 51747870571](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/51747870571) for code head `abdc8688fa8350ecf3d2ba24d4623ab2a4ecf6c0`, including whitespace, proof-hole, Lake workspace, full Lean build and executable model inventory. Source: `source/section-18b-2-f-g-shelter-service-scope-coverage-2026-12-25.md`.

## Section 18B shelter/duty inventory regression repair — 25 December 2026

The first shelter-scope CI attempt exposed two verification-fixture issues, not a defect in the shelter predicates: the newly expanded positive shelter test retained the tail of the replaced aggregate test's old proof script, and the functionary-duty fixture theorem used `rfl` where list coverage required unfolding the inventory definition. The orphaned proof tail is removed and the duty-coverage theorem now unfolds the exact required list. The substantive model and regression cases are unchanged. **Accepted:** exact-head full CI passed in [run 51747870571](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/51747870571) for code head `abdc8688fa8350ecf3d2ba24d4623ab2a4ecf6c0`, including whitespace, proof-hole, Lake workspace, full Lean build and executable model inventory.

## Section 18B shelter proof projection refinement — 25 December 2026

The next executable-inventory run isolated the remaining shelter proof issue: the service-scope predicates were not being reduced by the broad integrated `simp` calls. A named, independently proved shelter-governance theorem now discharges the concrete service-scope fixture by computation and is registered as a simplification theorem for the integrated directive tests. The direct shelter negative tests continue to unfold the predicates and test missing/orphaned requirements. **Accepted:** exact-head full CI passed in [run 51747870571](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/51747870571) for code head `abdc8688fa8350ecf3d2ba24d4623ab2a4ecf6c0`, including whitespace, proof-hole, Lake workspace, full Lean build and executable model inventory.

## Section 18B shelter literal-fixture simp correction — 25 December 2026

The inventory expands the operational-content fixture to a literal shelter-governance record before simplification, so a simp theorem stated only for the fixture projection did not match the residual goal. The regression now proves and registers the exact literal record as a simp theorem, then derives the projection theorem from it. This preserves the model and makes the integrated proof's reduction path explicit. **Accepted:** exact-head full CI passed in [run 51747870571](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/51747870571) for code head `abdc8688fa8350ecf3d2ba24d4623ab2a4ecf6c0`, including whitespace, proof-hole, Lake workspace, full Lean build and executable model inventory.

## Section 18B(2)(e) — registered SAPS duty coverage (25 December 2026)

Public education now requires exact coverage of the six SAPS-member duty anchors currently registered in WholeAct: ss 2(a)–(c), 3A(2), 4A(7)/(10), 8(4), 8(5)–(6), and 9(2)–(3). Positive, omission and duplication regressions added. This is register-relative, not a claim of exhaustive SAPS-duty semantics. **Accepted:** exact-head full CI passed in [run 51747870571](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/51747870571) for code head `abdc8688fa8350ecf3d2ba24d4623ab2a4ecf6c0`, including whitespace, proof-hole, Lake workspace, full Lean build and executable model inventory. Source: `source/section-18b-2-e-saps-obligation-coverage-2026-12-25.md`.

**U-003/A5 refinement — section 18B(2)(e), 25 December 2026:** public education now carries exact coverage of the six SAPS-member duty anchors currently registered in WholeAct. Omission and duplication regressions are included. This does not close the wider SAPS/functionary duty catalogue or A5 source reconciliation. **Accepted:** exact-head full CI passed in [run 51747870571](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/51747870571) for code head `abdc8688fa8350ecf3d2ba24d4623ab2a4ecf6c0`, including whitespace, proof-hole, Lake workspace, full Lean build and executable model inventory. Source: `source/section-18b-2-e-saps-obligation-coverage-2026-12-25.md`.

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

**U-003/A5 refinement — section 18B(3), 25 December 2026:** disciplinary-content coverage now uses typed functionary/person routes, with omission, duplication and unspecified-step regressions. The model does not prescribe sanctions or actual disciplinary proceedings; actual directive text and implementation evidence remain external gates. **Accepted:** exact-head full CI passed in [run 51747870571](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/51747870571) for code head `abdc8688fa8350ecf3d2ba24d4623ab2a4ecf6c0`, including whitespace, proof-hole, Lake workspace, full Lean build and executable model inventory. Source: `source/section-18b-3-disciplinary-actor-coverage-2026-12-25.md`.

## Section 18B(3) discipline record-shape correction — 25 December 2026

The first disciplinary-route CI run exposed a record-shape omission: the operational-content field still referenced the former `Section18BDiscipline` record, while the new completeness predicate accepted a bare route list. The model now retains a typed `Section18BDiscipline` wrapper containing the route list, and the direct regression fixtures use that same record shape. This preserves the intended semantics and resolves downstream record-update typing. **Accepted:** exact-head full CI passed in [run 51747870571](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/51747870571) for code head `abdc8688fa8350ecf3d2ba24d4623ab2a4ecf6c0`, including whitespace, proof-hole, Lake workspace, full Lean build and executable model inventory.

## Section 18B(3) disciplinary route proof migration — 25 December 2026

The route-record wrapper is now in place. The first follow-up inventory identified residual verification fixtures from the former two-field structure and a finite-list membership goal not reduced by the prior simp set. The full-directive negative fixture now supplies the typed functionary/person routes; integrated proof lists explicitly unfold the required actor-class inventory, and the positive route proof evaluates the finite record. No disciplinary requirement was removed. **Accepted:** exact-head full CI passed in [run 51747870571](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/51747870571) for code head `abdc8688fa8350ecf3d2ba24d4623ab2a4ecf6c0`, including whitespace, proof-hole, Lake workspace, full Lean build and executable model inventory.

## Section 18B(1) — directive subject-matter and purpose boundary (25 December 2026)

The integrated directive model now requires four cumulative s 18B(1) components: reasonable necessity/expediency, for functionaries or other relevant persons, concerning their dealing with domestic-violence incidents, and directed to achieving the Act's objects. The purpose record must share the joint directive-set identity already used for issuance, consultation and operational content. Open-textured assessments remain explicit inputs. Positive/negative regressions cover missing limbs and mismatched directive-set identity. **Accepted:** exact-head full CI passed in [run 51747870571](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/51747870571) for code head `abdc8688fa8350ecf3d2ba24d4623ab2a4ecf6c0`, including whitespace, proof-hole, Lake workspace, full Lean build and executable model inventory. Source: `source/section-18b-1-directive-purpose-boundary-2026-12-25.md`.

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


## B1 and semantic issues retained open — 25 December 2026

- **U-078:** the scope of the trailing belief clause in harassment paragraph (a) remains an explicit model parameter; no definitive construction is selected pending independent legal interpretation.
- Emotional/verbal/psychological abuse: source children (a)–(h) are reconciled, but their individual qualifiers are not yet represented as typed evidence annotations. The “including” list remains non-exhaustive.
- Electronic communications: payload openness is modelled, but each disclosure event is not yet identity-joined to a particular qualifying network, service and provider. ECA version and licensing/exemption evidence remain E2 work.
- Emergency monetary relief: the assessment date for child/older-person beneficiary status during pending maintenance proceedings remains for legal review.
- Older Persons Act: the 2025 age-definition and s 30(3) amendments are not imported before commencement; commencement monitoring remains open.
- Educator and electronic communications infrastructure: incorporated education-statute/ECA currency and actual institution/provider status remain external-source obligations.
- Combined code head `31970306031d3bcffc6f8839b4a9d4382f65623f` remains unaccepted pending full CI run 51770442140.


## U-095 — OUT OF SCOPE / QUARANTINED — legacy section 10 commencement-version selector

**Disposition:** removed from the active DVA completion denominator under `docs/DVA_SCOPE_MANDATE.md`.

The historical versioned opposition/merits predicates reside in `DomesticViolence/ProceedingsAndCosts.lean`, outside the active DVA-only core. They select between text versions using a date derived from Proclamation R.117, a non-amending commencement instrument excluded by the binding mandate. The legacy module is not imported by `DomesticViolenceActCore.lean`; its source notes are now explicitly labelled historical/out-of-scope.

The active representation is `DVAActOnly/Section10Variation.lean`. It models the amended s 10(1)–(2) application, opposition and court-decision requirements and retained s 10(3) notice duty without assigning a proclamation-derived effective date. The effective interval for the former and substituted s 10(1)–(2) text remains unresolved within the permitted corpus.

The historical `applicationDate` correction and its prior CI result are retained only as provenance for quarantined legacy work; they do not establish a permitted commencement date or close any active DVA proposition. No external transitional-law analysis is imported. This item is excluded from active completion accounting.

## U-096 — Section 18(1) trailing authorisation proviso scope

**Severity:** High  
**Category:** B1 source hierarchy / B2 statutory interpretation  
**Anchors:** current DVA s 18(1), especially the final words of s 18(1)(b)(ii); Act 14 of 2021 s 23(a), GG 45824, printed pp. 56–58. The amendment's effective interval is unresolved under the permitted source boundary; no proclamation-derived date is used.

**Source fact:** the enacted words “unless authorised thereto, whether in general or in any specific case…” appear at the end of the weapon-threat subparagraph (ii). The preceding shared scope clause covers a contravention of s 17(1)(a), or an offence against a person in a domestic relationship involving either the grievous-harm/dangerous-wound branch (i) or weapon-threat branch (ii).

**Interpretive question:** does the trailing authorisation proviso qualify only the weapon-threat branch (ii), or does it qualify the entire s 18(1) prohibition, including the s 17(1)(a) alternative and branch (i)? The source hierarchy now records the words as a continuation within (ii); placement alone does not settle the broader legal effect.

**Current model assumption:** `Section18DecisionPermitted` requires valid authorisation for every `Section18ProtectedProsecution.Qualifies` case, including the s 17(1)(a) and branch (i) alternatives. This is a provisional broader reading, not a settled legal conclusion.

**Required disposition:** obtain independent South African legal interpretation before changing the predicate or declaring AR-082 complete. Preserve the current source text and model assumption explicitly; do not silently narrow or broaden the gate. No code change is authorised by this issue alone.

**Source notes:** `source/b1-primary-source-reconciliation-section-18-2026-12-24.md`; `source/section-18-1-authorisation-identity-link-2026-12-23.md`; `source/section-18-exact-gazette-collation.md`.


## U-097 — Section 19(1)(c) child legal-aid recipient definition link — RESOLVED

**Severity:** Medium  
**Category:** A5 definition-use / versioned regulation-power semantics  
**Anchors:** DVA s 1(1), definition “child”; s 19(1)(c), substituted by Act 14 of 2021 s 25, effective 14 April 2023.  
**Primary source:** Act 14/2021, GG 45824, s 2 printed p. 4 and s 25 printed pp. 60–62; Proclamation R.117/2023, GG 48419.

**Gap:** Section19LegalAidRecipient includes the child route, but Section19LegalAidWithinPower previously applied IsDvaDisability only to the person-with-disability route. The child recipient route could pass without an under-18 qualification or same-recipient identity link.

**Implementation:** Section19LegalAidScopeFacts now carries optional child-age evidence paired with an identity. The child route requires the evidence identity to equal recipientIdentity and the supplied age to satisfy IsChild. The predicate composes with the existing disability-recipient link; the other four recipient alternatives do not activate the child-age gate. The appropriate-case, State-expense, Legal Aid South Africa consultation and protection-order-application purpose conditions remain unchanged. The regulation-making power is not represented as an automatic individual entitlement.

**Regressions:** age 17 positive; missing evidence; identity mismatch; age 18; non-child route without child-age evidence; substituted regulation-subject wrapper propagation.

**Accepted:** exact-head full CI passed for corrected code head `9bb934e6743c2323e5b37623b76e5885ec0ca644` in [run 51814247743](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/51814247743), including whitespace, proof-hole scan, Lake resolution, full Lean build and executable model inventory.

**Disposition — RESOLVED:** the bounded DVA s 1 “child” → s 19(1)(c) legal-aid recipient link is closed. The older-person recipient qualification remains an external dependency; the other recipient classes remain independent. No general Children's Act formalisation or individual legal-aid entitlement is claimed. Source note: source/section-1-child-definition-section-19-legal-aid-link-2026-12-25.md.


## U-098 — Section 19(1)(c) complainant/respondent legal-aid recipient definition links — RESOLVED

**Severity:** Medium  
**Category:** A5 definition-use / versioned regulation-power semantics  
**Anchors:** DVA s 1(1), definitions “complainant” and “respondent”; s 19(1)(c), substituted by Act 14 of 2021 s 25, effective 14 April 2023.  
**Primary source:** Act 14/2021, GG 45824, s 2 printed pp. 4–6 and s 25 printed pp. 60–62; Proclamation R.117/2023, GG 48419.

**Implementation:** `Section19LegalAidScopeFacts` now carries optional `ComplainantDefinitionAssessment` and `RespondentDefinitionAssessment` evidence. For `.complainant`, the assessment person must equal `recipientIdentity` and `Qualifies` must hold; for `.respondent`, the same identity binding and `Qualifies` predicate apply. The complainant child-in-care alternative and respondent direct-act OR third-party-use alternative are preserved. The child, disability and older-person recipient routes do not activate either gate.

**Regressions:** positive complainant and respondent routes; absent evidence; identity mismatch; complainant missing the principal allegation; respondent with neither personal act nor third-party use; existing child/disability independence. The positive respondent fixture deliberately exercises the third-party-use alternative.

**Accepted:** exact-head full CI passed for code head `3c4473ce3b28fa73443d74a7ee018a98561b7600` in [run 51817055464](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/51817055464), including whitespace, proof-hole scan, Lake resolution, full Lean build and executable model inventory. An initial build exposed two regression examples that had not unfolded the shared base fixture; the fixture simplification was corrected without changing the statutory predicate.

**Disposition — RESOLVED:** the DVA section 1 complainant and respondent definitions are now consumed by the corresponding s 19(1)(c) recipient routes. Older-person qualification remains a separate external dependency; no broader Older Persons Act formalisation is claimed. Source note: `source/section-1-complainant-respondent-definition-section-19-legal-aid-link-2026-12-25.md`.


## U-099 — Section 19(1)(c) older-person legal-aid recipient qualification link — RESOLVED

**Severity:** Medium  
**Category:** A5 definition-use / external statutory interface  
**Anchor:** DVA s 19(1)(c), as substituted by Act 14 of 2021 s 25.  
**External-law boundary:** Older Persons Act qualification via the existing `OlderPersonStatus` interface; see `source/older-person-definition-external-statute-audit-2026-12-19.md`.

**Gap:** The `.olderPerson` recipient class was enumerated but did not require a same-recipient Older Persons Act qualification record.

**Implementation:** `Section19LegalAidScopeFacts` carries optional `(identity, OlderPersonStatus)` evidence. The older-person route requires identity equality with `recipientIdentity` and `qualifiesUnderOlderPersonsAct`. No age threshold is invented and no external-law formalisation is claimed.

**Regressions:** qualifying same-identity status; missing evidence; identity mismatch; failed external qualification. Other four recipient classes remain independent.

**Accepted:** exact-head full CI passed for code head `dad668ae702cd64e23065947212df25ee9a6f354` in [run 51818130657](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/51818130657), including whitespace, proof-hole scan, Lake resolution, full Lean build and executable model inventory. The initial inventory run revealed an older positive fixture that implicitly allowed an older-person recipient without evidence; it was corrected to a negative regression.

**Disposition — RESOLVED:** the fifth s 19(1)(c) recipient class now requires an external Older Persons Act qualification bound to the same recipient identity. The external statute's qualification remains an explicit interface, not a newly invented DVA age threshold. Source note: `source/section-19-older-person-legal-aid-recipient-link-2026-12-25.md`.


**U-090 bounded acceptance:** the positive supported-force path, no-force boundary and unsupported-suspicion/necessity negative cases passed exact-head full CI [51683788876](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/51683788876) at code head `fdb3d62d27d9795148f1541ac836620563b8da0c`, including executable model inventory. Constructive tests preserve the difference between DVA s 3A and National Instruction 7/1999 topic 10(2); the Instruction's lower/different operational threshold is not imported into the Act.

**Disposition — RESOLVED for the bounded model increment.** National Instruction source/version assurance, the legal hierarchy/discrepancy question, truth/completeness/admissibility/weight of real evidence, and independent South African legal review remain open. This closure does not assert that a supported evidence record proves the underlying facts.

## U-100 — Section 5A(2)(b) warning-to-s 5A(3) offence identity continuity — RESOLVED

**Severity:** Medium  
**Category:** A5 event/person continuity  
**Anchors:** DVA s 5A(2)(b) and s 5A(3), inserted by Act 14 of 2021 s 7; effective 14 April 2023.

**Gap:** The s 5A(3) offence predicate accepted the warned-person branch, while the separate s 5A(2)(b) court-warning record did not identify the same person and same warning event as the alleged offence record.

**Implementation:** `Section5AWarningOffenceIdentityLinked` composes the existing DVA-court warning qualification with the complete s 5A(3) offence predicate. It binds warned-person identity to offence-subject identity and requires the warning-event token to be present and equal. The warning-specific route also rejects a contradictory subpoena branch; subpoena-only offence treatment remains independent.

**Regressions:** positive same-person/same-event case; wrong warned person; wrong offence subject; event mismatch; missing event token; subpoena-branch substitution.

**Accepted:** exact-head full CI passed for code head `1d69f51e3d9c295ba725cd54c264af2b9fbdcf48` in [run 51819298604](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/51819298604), including whitespace, proof-hole scan, Lake resolution, full Lean build and executable model inventory.

**Disposition — RESOLVED:** the s 5A(2)(b) warning path is bound to the same person and same warning event in the s 5A(3) offence record. This is model-level continuity, not proof that a real warning was validly issued or that an offence occurred. Source note: `source/section-5a-warning-offence-identity-link-2026-12-25.md`.


## U-101 — Section 5A(1) subpoena-to-s 5A(3) offence identity continuity — RESOLVED

**Severity:** Medium  
**Category:** A5 event/person continuity  
**Anchors:** DVA s 5A(1) and s 5A(3), inserted by Act 14 of 2021 s 7; effective 14 April 2023.

**Implementation:** `Section5ASubpoenaOffenceIdentityLinked` composes the prescribed-manner, evidence-essentiality and qualified-court subpoena predicate with the s 5A(3) offence predicate. It binds subpoenaed-person identity to offence-subject identity and requires a present, matching subpoena-event token. The subpoena-specific route rejects warning-branch substitution; the separate warning route remains covered by U-100.

**Regressions:** positive same-person/same-event case; wrong subpoenaed person; wrong offence subject; event mismatch; missing event token; warning-branch substitution.

**Accepted:** exact-head full CI passed for code head `8609c8a0600ca95616e1af0a1f5f33859af78e60` in [run 51819827563](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/51819827563), including whitespace, proof-hole scan, Lake resolution, full Lean build and executable model inventory.

**Disposition — RESOLVED:** the s 5A(1) subpoena route is bound to the same subpoenaed person and same subpoena event in the s 5A(3) offence record. The warning route remains separately linked under U-100. This is model-level continuity, not proof of service, receipt, culpability or an actual offence. Source note: `source/section-5a-subpoena-offence-identity-link-2026-12-25.md`.


## U-102 — Section 5A(3)(d) non-production linked to specified subpoenaed material — RESOLVED

**Severity:** Medium  
**Category:** A5 specified-document identity continuity  
**Anchors:** DVA s 5A(1) and s 5A(3)(d), inserted by Act 14 of 2021 s 7; effective 14 April 2023.

**Gap:** The non-production offence limb was a Boolean; the particular book, document or object in the offence record was not bound to the material specified in the subpoena.

**Implementation under CI:** `Section5ASubpoenaMaterialOffenceIdentityLinked` composes the existing court-qualified, same-person/same-subpoena-event route and requires the s 5A(3)(d) failure plus equality of the subpoenaed-material and offence-material identities.

**Regressions:** positive same-material case; subpoena material mismatch; offence material mismatch; missing subpoena material identity.

**Source note:** `source/section-5a-subpoenaed-material-offence-link-2026-12-25.md`. **Accepted:** exact-head full CI [51823679810](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/51823679810) passed for corrected code head `68ecbf2b254a55b2c08f264119125cc4c5540c70`, including whitespace validation, proof-hole scan, Lake resolution, full Lean build and executable model inventory. The first regression fixture exercised failure to attend rather than non-production; a dedicated s 5A(3)(d) fixture corrected that mismatch without changing the statutory predicate.


**Disposition — RESOLVED:** the specified book/document/object identity is now continuous from the s 5A(1) subpoena to the s 5A(3)(d) alleged non-production event, on the same subpoenaed-person and subpoena-event link. Service, control, legal duty to produce, culpability and criminal proof remain separate evidential questions.

## U-103 — R.3282 directive 2 clerk training record lacks DVA-defined actor identity — RESOLVED

**Severity:** Medium  
**Category:** A5 defined-actor / delegated-instrument record continuity  
**Anchors:** DVA s 1(1), “clerk of the court”; s 18A(1)–(2); R.3282 directive 2(2), GG 48419, 14 April 2023.

**Gap:** `R3282TrainingAndCompliance` represented the aggregate clerk-compliance and annual-training duties, but an individual annual-training register entry was not bound to the same person who satisfies the DVA clerk-of-court definition.

**Implementation:** `R3282ClerkTrainingParticipantLink` carries the training facts, `ClerkQualification`, clerk identity, training-register identity and individual attendance-record evidence. The linked predicate requires the directive's clerk-compliance and all-role training requirements, same-identity equality, `IsDvaClerkOfCourt`, and an individual attendance record. The definition's appointed-clerk OR appointed-assistant-clerk alternatives are preserved.

**Regressions:** positive appointed clerk; positive appointed assistant clerk; register identity mismatch; neither statutory appointment route; missing individual attendance record.

**Accepted:** exact-head full CI [51824841247](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/51824841247) passed for code head `fd17c9a9f0f42aecfba18b4fc21f063a64341cbe`, including whitespace validation, proof-hole scan, Lake resolution, full Lean build and executable model inventory. The first build exposed an incorrect theorem projection for the attendance-record conjunct; it was corrected without changing the predicate.

**Disposition — RESOLVED:** the individual R.3282 directive 2 annual-training record is now linked to the same DVA-defined clerk identity. Identity is an in-model correlation, not authentication. This does not establish record genuineness, training adequacy or R.3282's effective date; s 18A(2) prior parliamentary-submission evidence remains unverified. Source: `source/section-18a-r3282-clerk-training-identity-link-2026-12-25.md`.


## U-104 — Section 4A application and notice decision lack DVA court-definition identity continuity — RESOLVED

**Severity:** Medium  
**Category:** A5 defined-actor / judicial decision identity continuity  
**Anchors:** DVA s 1(1), definition of “court”; s 4A(1)(b), (4)–(6), substituted by Act 14 of 2021 s 8; effective 14 April 2023.

**Gap:** The s 4A application model preserved territorial jurisdiction and the s 4A(6) notice gateway required court-attributed findings, but neither the application-receiving court nor the notice decision court was bound to the section 1 DVA court qualification.

**Implementation:** `Section4AApplicationFacts` carries optional `applicationCourtIdentity`; `Section4ANoticeIssuanceFacts` carries optional `decisionCourtIdentity`. `Section4ACourtDefinitionLink` composes the existing application-permission and notice-lifecycle predicates with `CourtQualification` / `IsDvaCourt`. The application court must equal the qualified court. If a notice is issued, the decision court must equal that same application court. The no-notice branch does not invent a decision-court event; the application court still requires qualification. The territorial-jurisdiction predicate remains independent.

**Regressions:** positive same-court application/notice; non-DVA court rejection; application/qualification identity mismatch; different decision court rejection; no-notice boundary without a fabricated decision identity.

**Accepted:** exact-head full CI [51825814800](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/51825814800) passed for corrected code head `b06285fda89566095714b88adfee802f5e5e7518`, including whitespace validation, proof-hole scan, Lake resolution, full Lean build and executable model inventory. An initial projection error was corrected using explicit conjunction elimination without changing the predicate.

**Disposition — RESOLVED:** the identified s 4A application and notice-decision uses are now linked to the DVA-defined court. Identity tokens do not authenticate a real court or prove territorial jurisdiction. This closes only the s 4A court-definition link; other A5, source and external-law work remains open. Source: `source/section-1-court-definition-section-4a-monitoring-link-2026-12-25.md`.


## U-105 — Section 5B disclosure event not joined to section 1 electronic infrastructure definitions — RESOLVED

**Severity:** Medium  
**Category:** A5 definition-to-operative-use / event identity continuity  
**Anchors:** DVA s 1(1), electronic disclosure, electronic communication, electronic communications identity number, network, service and service provider; s 5B(1)(b)(i).  
**Primary source:** Act 14 of 2021 ss 2 and 10, GG 45824, printed pp. 8–10 and 38–42.

**Gap:** the section 1 definitions had separate typed predicates and the s 5B provider link joined provider qualification to the direction gateway, but the selected disclosure event was not joined to the same typed communication, service, network, provider and originating identity-number record. In particular, the general identity-number definition permits origin OR destination, whereas s 5B(1)(b)(i) asks for the number from which the communication was disclosed.

**Implementation in progress:** `Section5BDisclosureInfrastructureLink` and `Section5BDisclosureInfrastructureLinkedPermitted` in `DomesticViolence/ElectronicCommunications.lean` compose the s 5B direction gateway with the section 1 disclosure, payload, service, network, provider and identity-number qualifications. Event/service/network/provider correlation tokens bind the records; the s 5B identity-number limb specifically requires `representsOrigin`. The provider's licence/exemption qualification remains distinct from the court's belief that the provider can furnish particulars. Source note: `source/section-1-electronic-disclosure-section-5b-infrastructure-link-2026-12-25.md`.

**Regressions accepted:** positive event; destination-only identity rejected; service/network mismatch rejected; provider substitution rejected; broadcasting service rejected; disclosure-event mismatch rejected. Exact-head full CI passed for code head `f50ec5b709e695ada00b97292b165250027e7c64` in [run 51830127862](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/51830127862), including whitespace validation, proof-hole scan, Lake resolution, full Lean build and executable model inventory.

**Disposition — RESOLVED (bounded s 5B consumer):** the event-level section 1 infrastructure join is accepted. This is only the s 5B(1)(b)(i) direction consumer, not a universal requirement for every electronic disclosure in the Act. ECA version/licensing evidence, actual provider capability, subscriber identity, authenticity and real-world event evidence remain external.


## U-106 — Section 1 protection-order context predicate not consumed by section 8(1) — RESOLVED

**Severity:** Medium  
**Category:** A5 definition-to-operative-use / contextual status  
**Anchors:** DVA s 1(1), definition “protection order”; ss 5(2), 6 and 8(1).  
**Primary source:** Act 116 of 1998 s 1; Act 14 of 2021 ss 2 and 14, GG 45824.

**Gap:** `ProtectionOrderDefinitionAssessment` / `IsDvaProtectionOrder` represented the context-sensitive rule that an interim s 5 order is included generally but excluded when s 6 uses “protection order”. No operative consumer used that predicate. Section 8(1) expressly applies whenever an interim or final protection order issues.

**Implementation in progress:** `DvaProtectionOrderDefinitionLink` / `DvaProtectionOrderDefinitionLinked` in `ProtectionOrders.lean` binds the context assessment to the same issued order identity. The interim route is s 5 context only; the final route is s 6 context and excludes interim status. `Section8WarrantProtectionOrderDefinitionLink` composes this with the existing s 8 court/warrant link and requires the warrant to refer to the same order. The contextual gate is conditional on the s 8 order-issued trigger. Source note: `source/section-1-protection-order-definition-section-8-warrant-link-2026-12-25.md`.

**Regressions accepted:** valid interim and final routes; interim order rejected in s 6 context; assessment/order mismatch; warrant/order mismatch; no-order boundary. Exact-head full CI passed for code head `36a60964ef9aff70bc590b887f956016fd6b1a8c` in [run 51830997026](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/51830997026), including whitespace validation, proof-hole scan, Lake resolution, full Lean build and executable model inventory.

**Disposition — RESOLVED (bounded s 8(1) consumer):** the section 1 context-sensitive protection-order definition is now consumed by the s 8(1) warrant route. Other occurrences of “protection order” require their own contextual analysis. The model does not prove real-world issuance, service, authenticity or legal effect.


## U-107 — Section 1 “prescribed” definition-to-use closure — RESOLVED

**Severity:** Medium  
**Category:** A5 definition-to-operative-use  
**Current-Act anchors:** DVA s 1(1) definition of “prescribed”; ss 2, 2A, 2B, 3, 4, 4A, 5, 5A, 5B, 6, 8, 9, 10, 13 and 19.

**Accepted model:** the finite DVASection1PrescribedConsumerUse inventory contains 72 distinct operative use-sites. Lean proves exact length, duplicate-freedom and constructor completeness. Each consumer link requires the canonical use-site and binds prescribed evidence to the relevant event and matter identities, including the s 1 definition's s 19 regulation condition. The five s 9/10/13 sites are linked by DVAActOnly/Section9To13PrescribedLink.lean.

**Section 19 disposition:** s 19(1)(a) and (d) describe subjects of the regulation-making power, not downstream operative uses of a prescribed form/manner/information requirement; s 19(1)(e) uses the verb “prescribe”. None is a further definition-consumer site. Source analysis: source/dva-section1-prescribed-s19-nonconsumer-disposition-2026-12-31.md.

**Verification:** the 72-entry inventory at code head e9ff9ceadeb03582faf00a4cba6765665577e4f0 passed exact-head full CI [53029102698](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/53029102698). The identity-boundary regression suite now contains 15 negative theorems and exact-head full CI [53029936199](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/53029936199) passed at code head `6481d69111daa08489f6c879740169e65b72f68b`.

**Disposition — RESOLVED:** the current “prescribed” definition-to-operative-use inventory is source-classified and every identified operative use-site has an identity-bound consumer link. This closes U-107 only. The broader A5 audit of other section 1 definitions, U-001 whole-Act semantics and U-002 bidirectional traceability remain open. Regulations, delegated instruments, prescribed-form schemas and external service procedures remain outside the DVA-only source boundary.

## U-028 follow-up — s 5B(11)(c) source-instrument provenance (25 December 2026)

The original Form 23 and Form 27 source-provenance layer is implemented, including explicit source-origin, authenticity-assessment and source/court-copy correspondence propositions. It composes with the accepted Regulation 20 lifecycle, but exact-head CI [51850758100](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/51850758100) failed in executable model inventory on two proof obligations retaining the issuance-event and command-event identity predicates. Correction commit `fcb5f7658c2a6c7df6bca2a5d6d1da30ed81d8bc` adds explicit unfolding to seven regression proof sets. **Accepted at model/verification level:** exact-head full CI [51851454762](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/51851454762) passed for code head `fcb5f7658c2a6c7df6bca2a5d6d1da30ed81d8bc`, including executable inventory. U-028 remains open for remaining documentary provenance and the full source/form/provider-list/service/costs scenario audit. The model does not establish instrument authenticity, actual issuance, service, delivery or reading merely from matching identifiers.


## 25 December 2026 — U-028 calendar provenance model advanced

The calendar model now requires source-linked weekday-anchor, public-holiday and court-specific closure records, with identity copies, date-list copies and coverage intervals. Exact-head full CI [51851318774](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/51851318774) passed. The fixture source identities are synthetic, so U-028 remains open for reconciliation against actual authoritative source documents and for the wider proportionate Regulation 20–22/Regulation 32/tariff/refund scenario audit. The model proves record continuity, not authenticity or source completeness.


## U-028 follow-up — s 5B(11)(a) documentary service packet (25 December 2026)

The new composite provenance link consumes the existing Regulation 15/Form 16 direction service join, Regulation 32 return, electronic transmission-proof artifact where applicable, and optional Regulation 16/Form 18 provider-response filing. It ties these records to the direction/provider/service-event values in the calendar-verified and actor-bound failure assessment. Source commit `f081eb50c3a19a1e5459ab6174fdc8d612db3fc7`; exact-head CI pending. This is a documentary continuity layer, not proof of source authenticity, delivery beyond the applicable service evidence, response sufficiency, or statutory non-compliance. U-028 remains open.


### U-028 s 5B(11)(a) verification correction — 25 December 2026

The first service-provenance regression attempt failed in model inventory because the tests preceded shared Regulation 15/16 fixture declarations and used incorrect event IDs. The implementation module itself built successfully. Corrected test placement and reused the actual calendar fixture's direction identity 700, service event identity 800 and provider identity 11. Code head `22a8eb4334f6c93e69eeeee7c79c87ef2778a444`; exact-head CI [51852228329](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/51852228329) queued. U-028 remains open; no acceptance claim is made.


### U-028 s 5B(11)(a) second proof correction — 25 December 2026

The corrected run [51852228329](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/51852228329) still failed in executable inventory after the full Lean build. The remaining failures were proof simplification only: outer fixture/base Regulation 15 definitions were not unfolded in two goals, and the unpaired response-source option branch was not discharged. Corrected in `039f29b1ef1be4686ec427c9ab85d15acf1e93a0`; exact-head CI pending. No substantive source predicate was weakened.


### U-028 s 5B(11)(a) third proof correction — 25 December 2026

The third exact-head attempt [51852488500](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/51852488500) passed the full Lean build but failed executable inventory on a remaining in-person branch reduction, an over-broad arithmetic proof, and a missing proof introduction. Corrected with explicit fixture unfolding, direct simplification and an explicit hypothesis introduction in commit `75bba3a3be2cd5d3f5a3aa3fded302cbffb12208`. Exact-head run [51852766212](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/51852766212) running; acceptance remains withheld.


### U-028 s 5B(11)(a) fourth proof correction — 25 December 2026

The fourth exact-head attempt [51852766212](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/51852766212) again passed the full Lean build but failed model inventory on proof discharge only. The event mismatch, artifact mismatch and optional response-pair negative regressions now use direct hypothesis extraction and contradiction. Correction head `ac9f2d6f2df9128146943003a8652e1755f89f44`; exact-head CI pending. No source predicates have been weakened.


### U-028 s 5B(11)(a) response-time semantics — next audit target

The current failure assessment carries a proposition named `requiredInformationFurnished`, while `Section5BFailureToFurnishInTime` uses its negation as the non-furnishing limb. Its intended meaning must be made explicit as **furnished within the applicable response period**, not merely furnished at some later point. The Form 18 source record currently identifies the filing/artifact and capture/submission copies but does not yet carry a filing timestamp joined to a second court-day calendar assessment. Next refinement: clarify the proposition name, retain the actual response date/time in source evidence, and join it to the same service-date anchor and applicable five-day/valid-extension deadline. Late furnishing must not erase an already accrued failure; a missing response artifact must not be treated as proof of non-response. This is separate from the outstanding Form 19/Form 22 grant/refusal source join.


### U-028 s 5B(11)(a) fifth proof correction — 25 December 2026

The fifth exact-head attempt [51852993777](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/51852993777) passed the module build but failed inventory on a tactic availability issue and incomplete source-fixture unfolding. Both are corrected in `8a81628232df998c3e002f520cb24abf66597759`; exact-head CI pending. No weakening of the provenance predicate.


### U-028 s 5B(11)(a) sixth proof correction — 25 December 2026

The sixth exact-head attempt [51853243808](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/51853243808) passed the full Lean build but left the negative service-event equality proof open. The proof now eliminates the impossible equality directly in commit `ee507d83e57cae7016539be821d5690eba963cc1`; exact-head CI pending.


### U-028 Regulations 21–22 source provenance

The existing Regulation 21 model captures list particulars, publication availability and the permitted DG distribution modes; the Regulation 22 model captures the Form 28 refund decision, amount and recipient constraints. The remaining evidence gap is a source-level packet for the actual list version/publication snapshot/change notice/distribution record, and for the underlying State payment plus Form 28/refund payment/receipt records. Semantic compliance and documentary identity do not establish that a list was actually published or that money was actually paid. These are follow-on evidence tasks after the s 5B(11)(a) response/extension chain.


### U-028 s 5B(11)(a) bounded provenance acceptance — 25 December 2026

Exact-head full CI [51853434677](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/51853434677) passed for `ee507d83e57cae7016539be821d5690eba963cc1`, including the executable inventory. Accepted: Form 16 direction, Regulation 32 return, conditional electronic transmission proof and optional Form 18 response source provenance joined to the failure identity/calendar chain. Still open: Form 19/Form 22 source join for relied-upon extension/cancellation; response timestamp and court-day derivation; broader Regulations 21–22 source provenance. U-028 remains open.


### U-028 s 5B(11)(a) response-time semantics refinement — 25 December 2026

The response proposition is now explicitly named `requiredInformationFurnishedWithinApplicablePeriod`; Form 18 source evidence carries a date/time and a response-date calendar linked to the service-date anchor. The model derives whether the response fell within five ordinary court days or a validly extended ten-day period. Late furnishing is retained as evidence but does not negate an accrued failure. Implementation commit `d63705ff870be9b90a29b24f76b47a70d51559f0`; exact-head CI pending. Form 19/Form 22 source provenance remains outstanding for extension/cancellation decisions.


### U-028 response-time provenance proof correction — 25 December 2026

The first response timestamp/calendar exact-head run [51853926174](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/51853926174) passed the module build but failed executable inventory on calendar validity simplification and proof reuse. Corrected with named source-link/timeliness lemmas and explicit fixture validity reduction in `e69e14d71308d9f15261b72b50210091485a06ee`; exact-head CI [51854233211](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/51854233211) queued.


### U-028 response-time calendar proof correction — 25 December 2026

The response timestamp/calendar run [51854233211](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/51854233211) passed module build but left one timeliness proof open because the six-day count hypothesis was not unfolded alongside the calendar fixture. Corrected in `fbe6cda4969a142d3af96dc2aaafa83858905714`; exact-head CI pending.


### U-028 response-time proof correction — wrapper fixture (25 December 2026)

The response-time run [51854539506](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/51854539506) passed module build but left one timeliness proof open because the calendar-verified failure fixture was not unfolded. Corrected in `f30df15165eef57571391293fdfb5fcd9396ee74`; exact-head CI pending.


### U-028 Form 18 response-time/calendar acceptance — 25 December 2026

Exact-head full CI [51854827630](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/51854827630) passed for `f30df15165eef57571391293fdfb5fcd9396ee74`, including model inventory. Form 18 response timestamps are now calendar-linked to the service-date anchor and checked against five ordinary court days or a validly extended ten. Remaining: prove the Form 19/Form 22 source join with positive/negative scenarios and ensure the extension/cancellation wrapper is the only evidence-grade route when those outcomes are relied upon.


### U-028 — Form 19/Form 22 source provenance verification

The source-evidence types and initial positive/negative fixtures have been added, but acceptance is pending exact-head CI. Remaining tests must reject substituted underlying application, direction, provider, service event and requested relief. The source packet must subsequently be composed into the s 5B(11)(a) response-time assessment; an abstract valid-extension predicate must not extend the deadline without the documentary Form 19/Form 22 chain. Source origin, authenticity, identity continuity, legal outcome and actual service remain distinct propositions.


### U-028 — Form 19/Form 22 source identity regression verification

The source packet now has negative regressions for wrong court artifact, application submission identity, service-return event identity and requested-relief mismatch. Exact-head CI is pending for `e25ccebc8caf35d57144d4f3a5a0ec5cf4abb1a8`. The earlier head's full Lean build passed, but its executable inventory had not completed at the time of this note. Direction/provider substitutions and direct outcome-identity mismatch remain to be checked explicitly.

### U-028 Form 19/Form 22 source scenario — 25 December 2026

Added the positive extension case linking Form 19 application source/affidavit to the Form 22 extension outcome and Regulation 32 service return, with a late Form 18 response after the extended period. The wrapper binds the decision to the original service clock and provider identity. Commit `dbb3119ad7e7b57155c688afb6fa84cc1547b4d9`; exact-head CI [51855406413](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/51855406413) queued. Negative substitution/refusal scenarios and exact-head acceptance remain outstanding.


### U-028 — s 5B Form 19/Form 22 source packet integration

The earlier generic source model has been removed after audit found the existing s 5B-specific source model. The correct predicate is `Section5BProviderApplicationDecisionSourceLinked`, which combines the identity-bound decision, Form 19 filing source, Form 22 outcome/service source, and granted/refused/cancelled outcome semantics. A positive extension packet and negative service-return-event substitution regression have been added to `Verification.lean`. Exact-head CI for `ed354dbcf3e5bd326275a011ccaa7f2dcfd3dc19` is pending. Remaining work is to extend negative coverage and make the failure-documentary packet consume the source-linked decision whenever an extension/cancellation is relied upon.

### U-028 Form 19/Form 22 scenario proof correction — 25 December 2026

Run [51855406413](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/51855406413) passed module build but failed Verification on a record-field mistake, source/calendar unfolding, the outcome-result match and duplicate declaration. Corrected in `f9b941f2b97dd67858f9ca8c2347ea0a83cb4693`; Form 22 artifact-to-capture identity equality was also strengthened. Exact-head CI [51855727227](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/51855727227) running.


### U-028 — Regulations 21–22 source evidence

The initial source-evidence predicates have been added but are not yet verified by exact-head CI or executable fixtures. Regulation 21 must preserve the distinction between internal website publication and actual distribution to the Justice DG, including sender/recipient identity and conditional change-notice evidence. Regulation 22 must preserve the distinction between a Form 28 refund order and subsequent actual payment; an absent payment record is not evidence that payment occurred or did not occur. Add fixtures and negative tests before accepting this increment.

### U-028 — Regulations 21–22 source fixture verification

Positive and negative source fixtures have now been added. Regulation 21 covers list publication, distribution, provider change notice and recipient identity. Regulation 22 covers Form 28, underlying State payment, optional actual refund payment and recipient identity. Exact-head CI is pending for `547035bbbdb1f8c1794fd9e6ac719d53015d6287`. Additional source mismatch cases remain outstanding; do not accept the increment until executable inventory passes.

### U-028 s 5B(3) extension-duration semantics — 25 December 2026

The earlier fixed ten-day branch incorrectly assumed every extension was the full five additional days. Corrected to use the actual further period granted, constrained to 1–5 ordinary court days. The failure predicate, Form 18 timestamp/calendar predicate and whole-act deadline projection now agree. Two-day boundary scenarios added. Commit `2416bdbb5a62af9ae8c2499682e8c75824f4f2f0`; exact-head CI [51856098495](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/51856098495) queued.


Regulation 21 source evidence now binds to the existing provider-list identity join, including the distinct Communications DG and Justice DG identities and the actual distribution mode. Regulation 22 source predicate syntax has been corrected. Exact-head verification remains pending under run [51856166602](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/51856166602).

### U-028 build correction — Regulation 22 refund evidence predicate

The latest run [51856098495](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/51856098495) exposed a pre-existing unmatched closing delimiter in the Regulation 22 refund source predicate. Corrected without changing semantics in `f3b25a7195122a3fa5b27d9d2f0bc6cf2c9df578`; exact-head CI pending.


The Regulation 21–22 source model's parser errors have been corrected at `9cf7a3cd5878cf4532e47bb60a83be41467d0072`. This does not constitute acceptance; full Lean build and executable model inventory remain required.

The Regulation 21–22 source regression suite now covers the main list publication/distribution identities and refund/payment identities, including the important case where an order exists but payment evidence does not. Exact-head CI is pending for `7036e7d67937dcb8be80725019cff2b80fc8f400`; do not accept until executable inventory passes.

### U-028 — s 5B extension/source regression verification

Run [51856366862](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/51856366862) failed model inventory on the extension-period bound, Form 18 source unfolding, Form 19/Form 22 outcome reduction, cancellation-state equivalence and deadline `Valid` decision procedures. The code corrections are at `794f74bee7ea8337c172f8fc0b835d80d8d1574b`; exact-head CI is queued. The model semantics remain unchanged except for correcting the theorem's bound from equality to the already-defined maximum of five days.

The remaining s 5B extension inventory proof obligations from run [51856743954](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/51856743954) have been corrected in `5580fe5ae656b2d84d723f422286bb807b22401b`. Verification remains pending.

Regulation 21 now has both changed-particulars and no-change positive cases. The latter expressly models absence of a notice rather than fabricating one. Exact-head verification pending.

### s 5B extension/source verification — closed bounded increment

The s 5B extension/source proof correction set passed exact-head CI [51856985549](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/51856985549), including executable inventory. This bounded increment is accepted. Broader negative source-identity tests and the Regulations 21–22 source provenance increment remain open.

### Regulations 21–22 source provenance — closed bounded increment

Exact-head CI [51857096614](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/51857096614) passed for `1caef4276d7fd221c9267902a83ef0228d6c94b3`. The initial source provenance models and scenario regressions for Regulations 21–22 are accepted. The next open documentary evidence gap is Regulations 23–24.

### U-028 — Regulation 23 source provenance

The first source-evidence layer now covers final order, original warrant and the separate respondent/complainant service returns. Positive and initial negative fixtures are added; exact-head CI pending for `00140bbf33560b381779a274c370b574f42ce885`. Do not accept until executable inventory passes. Remaining negative tests must cover Form 29/Form 30 substitution, court/officer identity, recipient substitution and return-artifact substitution.

Regulation 23 source tests now cover Form 29 route identity, issuing judicial officer, respondent return artifact and complainant recipient mismatches in addition to event/warrant substitution. Exact-head CI pending for `e70ec697c856a58354ffe0f24fff8d28acbcda05`.

The Regulation 23 respondent source proof's remaining actor predicate has been explicitly unfolded in `fc950244cd57a68eee5dd97296712eeeae38a`. Exact-head verification remains pending.

### Regulation 23 source provenance — closed initial increment

Exact-head CI [51857869220](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/51857869220) passed. Initial Form 29/Form 30, original warrant and respondent/complainant service-return source provenance is accepted. Regulation 24 party-service source evidence is now in progress; exact-head CI pending for `539724559f344fd8cb59449dfc7a825acb13b89f`.

Regulation 24 now has an initial Form 40/Form 41/Form 42 and requester-notification source packet, with positive and wrong-requester fixtures. Exact-head CI pending for `05c5f0f5c2f067dbb0a88f9c425994669906fc3c`. The separate textual issue concerning the Regulation 24(5) Forms 40/41 capture timing remains open; this model does not invent chronology.

The Regulation 24 alternative-source predicate's forward reference was corrected by moving it after the compliance definition. Verification remains pending at `fa917a3d95e473dcd101fcd5ff025a51d31fa2be`.

Regulation 24 alternative-service source tests now reject wrong requester, Form 40 repository artifact, Form 42 court artifact and requester-notification record. Exact-head CI pending for `09518031d935a6883bb83c7ff5fb597200d14e55`.

The Regulation 24 alternative-source predicate's mismatched identity-field names have been corrected at `8da38efadc7580051d4847bfc3ad69bb091f3b30`; verification pending.

Regulation 24 alternative-source predicate now ties the actual Form 41/Form 42 document identities to the request/order identities, not merely their copied identity fields. Exact-head verification pending.

Additional Regulation 24 negative tests now reject Form 41 document/request and Form 42 document/order identity mismatches. Exact-head verification pending.

### Regulation 24 source provenance — closed initial increment

Exact-head CI [51859049698](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/51859049698) passed. Regulation 24 party-specific and alternative-service source provenance is accepted. The textual timing issue under subregulation 24(5) remains open and is not resolved by the model.

### Regulation 25 source provenance

Initial Form 33 warrant, order, ICMS, repository and police-submission source evidence is implemented. Exact-head verification pending for `ab4e243b3a5111b43db4efe12153d7804d1dcdc6`.

Regulation 25 source provenance now rejects Form 33 court-record and chosen-station substitutions and requires positive source identities for the order/case/complainant/station. Exact-head CI pending.

### Regulation 25 source provenance — closed initial increment

Exact-head CI [51859439334](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/51859439334) passed. Initial Form 33 warrant, protection-order, ICMS, repository and police-submission source provenance is accepted.

### Regulation 26 source provenance

Form 34, existing-warrant disposition, further warrant, repository capture, police submission and complainant notification source evidence is implemented. Exact-head CI pending for `a3df100144582d6fd248b05cd8159589fcb891b3`.

### Regulation 25 source-event record aliasing — verification pending

The accepted base source predicate required positive identities for ICMS capture, repository upload and police submission, but did not prohibit two operational events from reusing the same record identity. The predicate now requires these three record identities to be pairwise distinct, with negative fixtures for each alias. Exact-head CI pending for `780de30af4856937cf3ea6411439d7def04de258` and `9a7304dcbd91c1d90f8f79774565e55139242cc7`. This is a record-identity constraint, not a claim that the underlying warrant identity changes across the three records.

### Regulation 26 source provenance

The semantic model already distinguishes Form 34 affidavit submission, existing-warrant disposition, further warrant issue, repository capture, police-station dispatch and complainant notification. Documentary provenance remains to be added. Keep the clerk submission, court-issued warrant, repository event, police delivery and complainant notification as distinct records. Regulation 26's repository capture wording must not be conflated with Regulation 25's ICMS plus repository sequence.


### Regulation 26 further-warrant source-event separation — verification pending

The source predicate now requires positive protection-order and chosen-station identities and distinct record identities for repository capture, police submission and complainant notification. Five negative regressions cover those constraints. Exact-head CI pending for `3540e6aadf15ed5bea9a44744ac08e94739ec4a1` and `cd7f1e7b775971b4c5832b033929815bfc6e0b5f`. Remaining audit: determine whether the source-origin/authenticity evidence is sufficiently explicit for relevant-information capture and whether the affidavit's recorded existing-warrant disposition needs a distinct evidence link. Do not infer additional statutory requirements.


### Regulation 25/26 refinement CI — duplicate declaration correction

The initial refinement CI failed because `Verification.lean` contained duplicate declarations for the Regulation 26 valid-warrant fixtures. The duplicate declarations have been removed without altering the original fixture or the new regression cases. Exact-head run `51860115464` for `1f5d8c19358ab5de2a00e10f1164d78313b3c3e9` is pending. The source-predicate changes remain unaccepted until this run passes.


### Regulation 27 Form 35 source provenance — verification pending

The first source packet now ties the affidavit, police receipt, protection-order copy, warrant and breach-report identities, with separate origin/authenticity propositions and conditional paper/electronic bundle handling. Positive fixtures cover both routes. Negative coverage currently includes substituted affidavit artifact and breach-event identity; order/warrant artifact and police receipt substitutions remain to be added. Exact-head CI pending for `f60733fd8cd7797b5764bcc4b783e238825be2df` and `f09db0411e712be1e0d140d7439acc708bd8a3a6`. The packet does not establish that the alleged breach occurred or that the respondent is guilty.


### Regulation 25/26 regression placement

Initial CI exposed forward references because the new negative tests preceded fixture declarations in the file's later namespace. Tests have been relocated to the appropriate Reg 25 and Reg 26 fixture sections. Exact-head runs `51860459517`, `51860490262` and `51860511513` are pending. No source predicates were weakened.

### Regulation 27 negative source suite

Expanded negative coverage for protection-order artifact, warrant artifact, police receipt identity, receipt source origin and warrant authenticity. Exact-head CI pending for `a540eee924d3751920b6b76cb2ec3c3ef3e08a79`.


### Regulations 25/26 refinement status

The corrected exact-head runs passed: Regulation 25 source-event distinctness in `51860490262`; Regulation 26 source identity/event separation in `51860511513`; fixture placement cleanup in `51860459517`. These bounded increments are accepted. No outstanding issue remains from the earlier forward-reference/duplicate-fixture corrections.


### Regulation 27 status

Regulation 27 Form 35 source provenance is accepted by exact-head full CI `51860583626` for `a540eee924d3751920b6b76cb2ec3c3ef3e08a79`. The model concerns source provenance and identity continuity, not proof of the alleged breach or criminal guilt.

### Regulation 28 status

The Form 36/duplicate-notice source packet is implemented. It links the notice and duplicate, ICMS capture, prosecutor docket filing, clerk dispatch, respondent handover and explanation certificates, and warrant-gateway content. Exact-head CI pending for `f1f4e1f58ad218b03d7c4e9cb270692a1af7cbf0` / run `51860764436`.


### Regulation 28 status

Accepted by exact-head full CI `51860764436` for `f1f4e1f58ad218b03d7c4e9cb270692a1af7cbf0`.

### Regulation 29 status

The Form 37/dual-service source packet is implemented. First CI `51860984972` failed during Lean toolchain installation; no code validation occurred. Exact-head rerun `51861016427` is queued. Do not classify the infrastructure failure as a Lean model failure.


### Regulation 30 status

The Form 38 application source packet is implemented, including clerk filing and forwarded-copy provenance, recipient identity and distinct record IDs. Exact-head verification pending for runs `51861155604` and `51861191125`.


### Regulation 29 status

Accepted by exact-head full CI `51861016427` for `943d28cdbd7a2cb8748229d174917d141c5afb54`.

### Regulation 31 status

The Form 39 source packet and separate complainant/respondent forwarding records are implemented. Exact-head CI pending for `51861317770` and the subsequent fixture/test commit `9c73af661b02868d0c0c3ae03537b6196e43ed74`.


### Regulation 30 status update

Accepted by exact-head full CI `51861155604` and `51861191125`.


### Regulation 31 status

Accepted by exact-head full CI `51861317770`.

### Regulation 33 status

The appeal/review register source packet is implemented, including conditional related-order evidence and the no-related-order route. Exact-head CI pending for `51861589241` and the fixture/test commit `c620423de9ad118585fd1e542d20abed230dc3f7`.


### Regulation 33 related-order source completeness

The optional related-order branch now requires an actual source document, artifact and register record; the no-order branch retains explicit absence. Three negative regressions cover missing each item. Exact-head verification pending for `51861747009` and the follow-up regression commit `7e65f32761dc6eab6ee38a1626b9fc9db5b5622b`.


Regulation 33 initial source packet passed exact-head CI `51861627601`. The tightened conditional-order evidence requirement is not yet accepted; exact-head run `51861747009` remains in progress.


Regulation 33 source provenance and conditional related-order completeness are accepted by exact-head full CI `51861747009`.


### Regulation 34 status

The first financial-assistance source packet is implemented with an identity-bound case/party/service/order/cost/means chain. Evidence requirements are conditional on an order actually being made; the no-order path has explicit absent records. Exact-head CI pending for `51862045029`, `51862074653`, `51862113009`, `51862145834`.


### Regulation 34 artifact-to-subject identity

The source predicate now binds the order, cost evidence and means-proof identities inside their respective documents/artifacts, not merely their file IDs. Exact-head verification pending in `51862258768` and `51862283312`.


### Regulation 34 verification fixture correction

The initial CI exposed forward references and missing fixture values for the newly added identity-to-artifact fields. The suite has been moved after semantic fixture declarations and all identity fields populated. The no-order proof now unfolds its base source fixture. Exact-head CI pending for `195fab933960ccb3587886dfdcc1c0aebf122961` and `cd74fe20e088b346e99df68b20e14a26164f98b9`.


Regulation 34 source evidence now ties each order/cost/means identity through the source document, artifact and court-record copy. Three negative mismatches are covered; exact-head CI pending for `51862752669`, `51862775542` and the follow-up test commit.


### Regulations 35–37

Added negative/conditional semantic coverage for Regulation 35 legal-aid scope, Regulation 36 transitional preservation and Regulation 37 commencement. Exact-head CI pending for `2497b35b6d3926072537eff3d3e43d363e8bf261`.


### Regulation 34 status update

Accepted by exact-head full CI `51862624419`, `51862775542` and `51862823345`, including the no-order route and court-record identity mismatch regressions.


### Regulations 35–37 status

Semantic regression coverage passed exact-head full CI `51862966106`. Remaining Regulation-level source provenance gaps are Regulations 21–22: actual provider-list publication/distribution evidence and State-payment/refund evidence.


### Current operational provenance status — Regulations 21–22

Regulation 22 Form 28/State-payment source provenance is accepted by exact-head full CI 51866879550 and 51866913659, including explicit no-order, no-refund and not-yet-paid routes and transaction-level refund-payment evidence.

Regulation 21's list/version, publication, distribution and conditional provider-change evidence is implemented. Website ownership correspondence passed 51867081738. The final archived-capture-to-exact-website identity refinement is awaiting exact-head verification in 51867286177; acceptance remains open until that run passes.

The next Act-level documentary target is s 5B(11)(a): direction, service, transmission, provider response and explicit distinctions between attempted transmission, delivery and reading.


### U-028 — Regulation 21–22 source provenance and s 5B(11)(a) extension chain

Regulation 21 source provenance is accepted by exact-head full CI `51867081738` and `51867286177`, including website ownership, archived capture identity, provider-list publication, Justice DG distribution and conditional provider-change notice. Regulation 22 Form 28/State-payment/refund provenance is accepted by `51866879550` and `51866913659`.

The bounded s 5B(11)(a) Form 16/Regulation 32/Form 18 source packet and response-time/calendar layer passed `51853434677` and `51854827630`. A positive Form 19/Form 22 extension source join is integrated and included in the full repository pass `51867286177`. New negative Form 19 artifact and Form 22 service-return-event substitutions await exact-head CI `eb1111f449f33273ebcd33ce95289b28c71fa2a8`. Remaining scenario coverage: refused extension, granted cancellation and refused cancellation.


U-028 Form 19/Form 22 source identity regressions passed exact-head full CI `51867929774`. Identity-level scenarios now cover refused extension, granted cancellation and refused cancellation, and reject mismatched application-kind/outcome pairings. Exact-head CI pending for `9533636da465f4d4c3ebcc0d652a9b43bc200541`.


U-028 now includes a source-linked refused-extension scenario: Form 19 filing, Form 22 refusal and Regulation 32 service-return evidence remain identity-linked, with no extension granted. Exact-head CI pending for `f08faf9aeab90fb4d7d09b3164a9677411fc633d`.


U-028 now includes source-linked Form 19/Form 22 scenarios for all four decision outcomes: extension granted, extension refused, cancellation granted and cancellation refused. Granted cancellation requires a permitted ground; refusal is not treated as cancellation. Exact-head CI pending for `72671015ee93e0ff7cd050d6be9f79a52a20f812`.


### U-028 — s 5B(11)(a) Form 19/Form 22 outcome verification

The four outcome scenarios have been implemented, but are not accepted pending CI. The initial runs found proof defects in outcome-join pairing and in the Regulation 19 refusal fixture: an unsuccessful Form 22 outcome must carry recorded reasons. The join pairing was corrected at `072d9bd4e8efdcd132b45f469d36bc122fb41535`, with exact-head run `51870821616` in progress at last inspection. A negative regression for an unreasoned unsuccessful outcome was added at `fc3434f8188925e5fce1cdf4f6ae7d3f75a7ceaf`; exact-head CI pending. Do not close this item until both exact-head checks pass.


The refused-cancellation theorem still failed in runs `51870821616` and `51870923466` because the final proof did not unfold its exact refused-cancellation join fixture. The proof's simplification set was corrected at `76e2412b31caf4f2e5ae22130c2b435ad13198c5`; exact-head verification pending.


Response-clock semantics have been strengthened with direct proofs that an ungranted extension cannot activate the further period and that non-furnishing after five ordinary court days (after completed service, absent cancellation) satisfies the failure predicate when no extension was granted. Head `188fe55f5f34444937432232938e3929a5f5a2c9`; exact-head run `51871488544` queued. The outcome/source matrix remains open pending CI.


The Form 19/Form 22 source-linked four-outcome matrix is now accepted: exact-head full CI `51871276907` passed at `76e2412b31caf4f2e5ae22130c2b435ad13198c5`, including the Regulation 19 negative test for an unsuccessful Form 22 without recorded reasons. The follow-on response-clock consequence proof is pending exact-head CI `51871488544`.


The s 5B(11)(a) response-clock consequence increment is accepted: exact-head full CI `51871488544` passed for `188fe55f5f34444937432232938e3929a5f5a2c9`. Refused/ungranted extension cannot activate the further period; non-furnishing after five ordinary court days from completed service, absent cancellation and a granted extension, satisfies the failure predicate. Remaining U-028 work moves to the Regulation 20/Form 24–26 and related service/cost scenarios plus source reconciliation.


s 5B(11)(b) follow-on: cross-route Form 24/Form 26 substitution, same-order/different-challenge and same-challenge/different-request negative regressions have been added at `e9e7ab7f597d5273616e509aea2fda6007814b18`. Exact-head full CI pending. This supplements the previously accepted four-route source joins and does not alter the authenticity/admissibility boundary.


Regulation 20 Form 25/Form 26 source provenance has been added at `e8d67319c598a97a5e921ea75a5f2232cf9a5e4c`. It distinguishes the request and affidavit instruments and binds their separate source documents/artifacts to court, service-return, capture and submission copies and to the same transaction context. Positive and negative artifact tests are included; exact-head CI pending.


s 5B(11)(b) cross-route and same-parent source substitutions are accepted by exact-head full CI `51872038073` (`e9e7ab7f597d5273616e509aea2fda6007814b18`). Remaining source refinement: Form 24 challenge/affidavit document and artifact provenance, distinct from the already linked Form 24 challenge and affidavit identities.


Regulation 20 Form 25/Form 26 source provenance is accepted by exact-head full CI `51872225535`. Form 24 now has a distinct source-provenance layer for the challenge form and supporting affidavit, including source-document/artifact identities and court-file/capture copies; exact-head CI `51872513065` pending for `f29b5adec4e60168273ec8d5413d5c21206f766d`.


Form 24 source-document/artifact provenance is accepted by exact-head full CI `51872513065`. The s 5B(1)(b) application/direction source link has now been extended to carry s 4 application, Form 16 direction and application-affidavit source documents/artifacts and their source-origin/authenticity/record-match propositions; negative artifact substitutions are added at `996b4fe8a93afa09ae5a59d1b7ac4c89c1f29fce`, exact-head CI pending.


Form 16 source provenance was refined to keep the legal direction identity distinct from its source artifact identity; the former links to the prescribed-direction record and the latter to the artifact court-record copy. Negative substitution coverage added. Corrected head `8494663a16d2355225cd18d23d0ade8689e6481b`; exact-head CI pending.


The Form 24 and Form 25/Form 26 documentary source packets are now composed directly with the corresponding s 5B(11)(b) affidavit/deponent source links, using `Section5BRemovalOrderChallengeAffidavitDocumentarySourceLinked` and `Section5BAdditionalEvidenceAffidavitDocumentarySourceLinked`. Positive composite examples are committed at `ee76a47f2b419e78ef37ea2c841fe502f72fd5a3`; exact-head CI pending.


s 5B(1)(b) application/direction source provenance is accepted by exact-head full CI `51873023892` (`8494663a16d2355225cd18d23d0ade8689e6481b`). The direction instrument and Form 16 artifact identities remain separate; s 4 application, Form 16 and application-affidavit source documents/artifacts have linked court/capture copies and explicit provenance propositions.


The composite Form 24 and Form 25/Form 26 s 5B(11)(b) documentary source links are accepted by exact-head full CI `51873233200`. Further hardening now requires nonzero source transaction identities and rejects Form 24/25/26 source-document and deponent substitutions; exact-head CI pending for `705d4027d8c46bf7d17bb4e2f838625ffc82f0e8`.


Form 24/25/26 source identity hardening passed exact-head full CI `51873586687`. A further increment ties the source artifact identities to the corresponding Regulation 20 identity-link copies (Form 24 challenge/affidavit, Form 25 request, Form 26 affidavit); exact-head CI pending for `97b28a1a08cba2591bb14a306313082af8fa8d0c`.


Form 24/25/26 source artifact joins to Regulation 20 identity-link copies are accepted by exact-head full CI `51873857067` (`97b28a1a08cba2591bb14a306313082af8fa8d0c`). Remaining U-028 work includes the source/legal review of Regulation 24(5)'s Form 40/41 capture timing; do not encode a chronology until the wording is resolved.


### Regulation 24(4)–(5) capture timing — conditional model added, integration open

The official text distinguishes inability to serve (subregulation (4), Forms 40/41 completion and court approach) from capture/recording after service under subregulation (3) (subregulation (5)). The new `Regulation24Subreg45CaptureTiming` model captures the distinction and tests partial service, total non-service and missing capture after service. It deliberately does not say capture is prohibited where no service under (3) occurs. The existing alternative-service source packet still requires integration with this conditional trigger; exact-head CI for `f77217e008d8b90141e068311f37fe7afb11190e` is pending (`51916537832`).


The Regulation 24(4)–(5) conditional timing layer passed full CI `51916537832`. The follow-on composition with optional Form 40/41/42 provenance is implemented at `74b74a1b9dd97ce35c3e5afd8279c49aa6d1cb85`; exact-head CI `51916912243` pending. Remaining work is to ensure the party-level service event used for `serviceEffectedUnderSubreg3` is itself joined to the successful service record, not merely represented as a free-standing proposition.


The original unconditional Form 40/41 capture requirement has now been removed from the base Regulation 24 predicate. Capture is governed by the separate subregulation (5) trigger; the source packet is optional where that trigger has not occurred and required where it has. A further composition binds partial service to the successful service of the other party, with matching case/order and distinct party identities. Exact-head verification remains pending at `3a9caa80f3a1da64774aec922fcc580f4e1e395a` (`51918316317`). The `serviceEffectedUnderSubreg3` proposition must remain grounded in the successful party-service join in the composite predicate.


Regulation 26 cross-regulation audit identified and corrected a missing Regulation 32(2)(b)(ii) condition: hand-forwarding the protection-order copy to the chosen police station now requires certification; electronic forwarding does not. Regression coverage added for both modes. Source evidence now requires positive case/issue-day identities and pairwise distinct warrant-capture, relevant-information-capture, police-submission and complainant-notification record IDs. Exact-head CI pending at `844a4072f8bac3549d58ea457422755802c39e50` (`51926619719`).


The first Regulation 26 certification run `51926619719` failed in `Verification.lean` because an older inline record literal omitted the new certification field; the semantic module compiled. The literal has been corrected at `97e8d809ea9c1897cebec6ab27cb899e156d63fd`. Exact-head CI is not yet visible; acceptance remains pending.


Regulation 25 source evidence now rejects zero-valued warrant and issue-day identities even when all copied values agree. Negative regressions added; exact-head CI pending at `44876378f642fb66817bddbe563e8dde4812734e` (`51927184980`). Regulation 26 hand-delivery certification correction and its fixture repair remain pending exact-head full CI.


Regulation 26's protection-order copy and further-warrant copy now have explicit artifact provenance in the police bundle, not merely logical order/warrant identity continuity. Court-record and police-bundle document/artifact keys are joined, with source-origin/authenticity and artifact-match propositions; negative substitution tests added. Exact-head CI pending at `f822ad14b48439c50ad2a65c3aacf636cdfadac6`.


Regulation 26 hand-forwarding certification and initial source-key hardening are accepted by exact-head full CI `51926962459` (`97e8d809ea9c1897cebec6ab27cb899e156d63fd`). Regulation 25 positive warrant/issue-day source-key guards and zero-value negative tests are accepted by exact-head full CI `51927184980` (`44876378f642fb66817bddbe563e8dde4812734e`). Expanded Regulation 26 protection-order/further-warrant police-bundle artifact provenance awaits exact-head CI `51927466113`.


Regulation 26 expanded protection-order/further-warrant police-bundle provenance is accepted by exact-head full CI `51927466113` (`f822ad14b48439c50ad2a65c3aacf636cdfadac6`). Regulation 27 remains the next detailed audit: Form 35 field-level reconciliation and the source receipt chain need explicit review.


Regulation 27 Form 35 field-level formalisation has been expanded to represent the prescribed fields in Parts A and B, including party particulars, protection-order court/date, breach dates/places, harm-risk reasons, attachments, police-station destination and deponent/oath certification. Negative regressions added. Exact-head CI pending at `3b544ef12c188d740c5c98cce296a3f7fa442c2e` (`51928035068`).


Form 35 Part A now explicitly requires the complainant as deponent. The harm-risk reasons field is conditional (“if any”), not a mandatory assertion; absence is permitted, while existing reasons must be recorded. Both branches have regression coverage. Exact-head CI pending for `3317693a0f7b2cb9e7179629d9cbedb34c500bf6`.


Regulation 27 Form 35 deponent identity is now required to equal the complainant identity and is copied through the Form 35 and police receipt records. A negative substituted-deponent regression was added. Exact-head CI pending at `e07f2ed0df14417524a6da7a10365e73d7c31e18`.


The Form 35 field-level model, complainant-deponent condition and conditional harm-risk reasons semantics passed exact-head full CI `51928373735` (`3317693a0f7b2cb9e7179629d9cbedb34c500bf6`). The further source identity join binding the deponent to the complainant and police receipt awaits exact-head CI `51928601936`.


Regulation 27 complainant/deponent identity continuity passed exact-head full CI `51928601936`. The next increment adds a distinct police receipt artifact, its record copy, authenticity assessment and match predicate; negative tests reject artifact substitution and missing authenticity assessment. Exact-head CI pending at `2af4c4f55e4bfca0dd05e6f8b7e83432bad56b42` (`51928976874`).


Regulation 27 Form 35 prescribed-field, optional-reasons, complainant/deponent identity and police-receipt artifact provenance layers have passed their exact-head CI runs, latest `51928976874` (`2af4c4f55e4bfca0dd05e6f8b7e83432bad56b42`). Regulation 28 Form 36 field-level reconciliation is the next detailed audit.


Regulation 28 Form 36 now separately models respondent home address, sex, occupation/status, ID/date of birth and the failure-to-appear warning; negative regressions added. Existing two-branch offence model and discretionary duplicate-notice warrant gateway remain unchanged. Exact-head CI pending at `4b1e438340cfbed21aec17187791dab78814cb9e` (`51929398239`).


Regulation 30 Form 38 field-level reconciliation now models applicant/respondent identity, available contact/work/address particulars, the underlying order's respondent, all three oath questions and commissioner particulars. The conditional variation-term rule is preserved. Exact-head CI pending for `8e529953fb9abbbc034950a8a0b7adc07a55e77b`.


Regulation 29 Form 37 now has six availability-conditioned recipient contact fields and a separate clerk date predicate. Tests cover omitted available channels, unavailable channels and omitted clerk date. Exact-head CI pending at `3d78f22c80f1e6a383e210ce2fa9bf74937b46fb` (`51937810430`).


Form 38 field-level CI has not yet passed: runs `51937516473` and `51937810430` failed because one regression referenced a removed unconditional address field. Corrected in head `54ab065fcbd46675bd9f0222f10300af45ce97e4`; exact-head run `51938122180` queued. Regulation 31 Form 39 party-ID, original-order court and order-place fields are implemented with negative regressions; exact-head run `51938337876` pending.


## Resolved bounded finding — section 1(2)(a) third-party actor identity consumer — 27 December 2026

The paragraph (a) remedy predicate previously accepted a bare actor-qualification proposition and did not bind it to the same actor and complainant recorded on the remedy facts. The remedy facts now carry ThirdPartyActorOutsiderDefinitionLink. Availability requires the canonical link, all six outsider-route exclusions, matching actor and complainant identities, the counterfactual DVA conduct condition, and the external PHA harassment condition. The PHA test remains an explicit external dependency.

Regressions cover a positive linked remedy; absent link; wrong actor; wrong complainant; each of six missing outsider exclusions; absent counterfactual DVA condition; and absent PHA harassment condition. Code head 06b49e76a5020a424dc6aa95e825957652877b54. Exact-head full CI and executable model inventory remain pending, so acceptance is withheld until they pass. This does not close A5, A1/A2/A3, PHA versioning or independent legal review.


## Resolved-in-code finding — section 1(2)(a)–(b) application composition — 27 December 2026

The paragraph (a) remedy no longer accepts a bare third-party qualification Boolean; it consumes the six-route identity-linked third-party actor definition. Paragraph (b) no longer accepts a bare “paragraph (a) application qualifies” proposition; it consumes the actual paragraph (a) remedy facts and requires the DVA s 4 application to concern the same complainant and to be made simultaneously. The PHA harassment merits test remains external. Regression cases cover each statutory gateway and identity boundary.

Latest code head: d70bcc009274d6ef2ee165bc6a89c6dd8c676338. Exact-head full CI run 52155708593 is queued. Run 52155153097 passed the full Lean build but failed during executable inventory in two existing Regulation 35 child-decision examples; those failures are outside the DVA s 1 increment and remain unresolved. Therefore this increment is not yet CI-accepted.


## Close-relationship assessment identity — correction in code, verification pending — 27 December 2026

The previous assessment record could be reused across different parties because it contained no assessed-party identities. The model now records assessed complainant/other-person identities and requires the exact pair at both operative s 1 consumers: domestic relationship (complainant/respondent, plus shared residence) and related person (complainant/related person, without shared residence). The new requirement is propagated through the existing s 4, s 7 and s 9 consumer fixtures.

Code head 1aaf9401f9552405f61864eeb10ac6abccd18017; exact-head full CI run 52156748150 is in progress. U-083 remains open for the independent interpretation of the statutory factors/list and is not resolved by this identity correction.


## Section 1(2)(a) respondent/actor attribution closure — 27 December 2026

The paragraph (a) remedy consumes the six-route, identity-linked third-party actor definition and a RespondentDefinitionProtectionOrderLink for the same complainant. The respondent's statutory third-party-use limb must be satisfied. A ThirdPartyAttributionOutsiderLink must then join that same respondent to that same actor and complainant, reuse the same outsider evidence, and align the statutory OR alternatives (conspired/procured/used; committed/aided) with the third-party actor assessment. The PHA harassment test and counterfactual DVA-conduct test remain separate conditions and the PHA itself is not formalised.

Positive and negative regressions cover the composed respondent/actor/complainant record, the six outsider routes, identity mismatch and absent/inconsistent attribution. Code head c7c1a4cfc8ce594af38ccd88b4673c3bc84294cd; exact-head full legacy verification run [52157767061](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/52157767061) passed whitespace, proof-hole scan, Lake resolution, full Lean build and executable model inventory. The current Act-only core head [023856e469b5cad89837f538abffd9e6a64388fe](https://github.com/zharia/legal-za-domestic-violence-act/commit/023856e469b5cad89837f538abffd9e6a64388fe) also passed exact-head workflow [52158046272](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/52158046272).


### DVA-only s 8(1)/s 6(5) consumer verification — 29 December 2026

The DVA-only context-sensitive protection-order predicate is now integrated into the s 8(1) warrant authorisation and s 6(5) final-order service lifecycle. It admits an interim s 5 order in general context, excludes it in s 6 context, and requires same-order identity continuity. Exact-head full CI [52417886500](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/52417886500) has passed Lean build and is running executable inventory; acceptance remains pending until the inventory finishes.

### U-026 active-build scope correction — 29 December 2026

The earlier U-026 narrative records work on the legacy `DomesticViolence/ArrestAndEntry.lean` and on CPA/National Instruction interfaces. Those legacy modules are not the active DVA-only build target. The current active s 3 model is `DVAActOnly.Section3ArrestAssistance`, imported by `DomesticViolenceActCore`; s 3A remains in `DVAActOnly.Section3APrivateResidenceEntry`. The source text's s 3(3)(b) condition is **disjunctive**: a protection order has not been issued **or** no application is pending. The source note has been corrected accordingly. External CPA custody/release and National Instruction obligations are excluded from the DVA-only project scope. The only identified active s 3 cross-section gap is the event-level proof that the further assistance input under s 3(3)(c) is satisfied by the relevant s 18B assistance event.


**s 4(6) traceability correction (29 December 2026):** `DVA:s-4:L794:6` is no longer unattached. It is attached to AR-017 (s 4(5)–(6)), with positive/negative/optionality examples in `DVAActOnly/Section4Applications.lean`. The output relation now has 461 attached and 232 unattached nodes. Exact-head full CI [52571015881](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/52571015881) passed at `ae9ec0b1142c8998bfa9de7ad83f075e199a28cb`, including whitespace validation, proof-hole scan, Lake resolution, full Lean build and executable model inventory.


**Current output relation (29 December 2026):** The current 693-node output attachment relation has 483 attached IDs, 210 unattached IDs, 22 multiply attached IDs and zero unknown IDs. The historical 676-row input membership is unchanged; 481 of those input IDs are attached and 195 are not attached to the 93 AR anchors. The 210 unattached current nodes are exactly 184 section 1 definition nodes and 26 component roots. The 18-node attachment closure passed exact-head CI [52576276029](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/52576276029). The s 5B(5)(a) affidavit-object identity refinement passed exact-head CI [52576567647](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/52576567647); the s 5B(12) host-definition attachment passed [52575243148](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/52575243148). Stage 1 remains open for per-unit semantic/version/proof/test acceptance and reverse traceability.


**Component-root disposition (29 December 2026):** The 26 unattached component roots are structural headings/container roots with no independent operative proposition. The remaining 184 nodes are section 1 definition units: their 52-term candidate-level A5 dispositions and 185-node source hierarchy mapping are accepted, but exhaustive per-use consumer-to-active-predicate/proof/test and reverse declaration mapping remain open. The raw 693-node attachment relation remains 483 attached / 210 unattached / 22 multiply attached / zero unknown. Disposition ledger: `source/b1-b2-unattached-component-root-disposition-2026-12-29.md`.


## Stage 1 continuation — s 5B(1)(b)(v) typed clue composition (29 December 2026)

The host/disclosure consumer and the six-category directed-particulars record previously qualified independently. The new composition module joins them by requiring identical direction gateways and exact ordered equality between the consumer's textual clue sequence and the particulars' s 5B(1)(b)(v) clue sequence. This removes the specific detached-parallel-record gap, but does not close U-001/U-002 or U-028. The code is at `427a4032cb395afbe86a8f1d05facaf3c5bd538b`; exact-head full CI [52597075275](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/52597075275) was still in progress when recorded. Negative regression coverage for detached clue lists and mismatched direction gateways must be checked before accepting the increment. Full s 5B source/version/semantic closure, reverse traceability and independent legal review remain open.


## s 5B(1)(b)(v) composition — bounded increment accepted; wider audit open

The typed host/disclosure consumer is now joined to the qualifying directed-particulars record through the same direction gateway and exact ordered equality of the s 5B(1)(b)(v) clue list. General negative theorems reject a different gateway and a detached clue sequence. Exact-head CI [52597343752](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/52597343752) passed all gates, including executable inventory, at code head `6f3572683e33646b0eff5abf7ee91e8fa1ae662e`. This closes only that integration defect. U-028 remains open for complete s 5B–5C per-unit source/version/semantic audit and independent legal review; Stage 1 reverse traceability and the remaining 184 section 1 definition consumer units also remain outstanding.


## s 5B(7) same-information notification — bounded increment accepted; wider audit open

The s 5B(7) model now requires equality among the information furnished to court, provided to respondent, and carried by the electronic communication. General negative theorems reject either a detached respondent-information identity or a channel carrying different information. The 48-hour, DVA electronic-communication, respondent recipient, same-provider, reference-number and issuing-court-address conditions remain in force. Code head 96c6cc3da80c7d1164e7981f522876bd666a47c2; exact-head CI [52603597325](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/52603597325) passed all gates including executable inventory. This closes only the s 5B(7) information-composition defect. U-028 remains open for complete s 5B–5C source/version/semantic review and independent legal review; Stage 1 reverse traceability and the remaining section 1 definition consumer units also remain outstanding.


## s 5C(2) direct respondent-evidence link — bounded increment accepted; wider audit open

The s 5C(2) same-party duty now requires both direct complainant evidence records to identify the respondent named by their respective applications. Negative regressions isolate each mismatch while retaining outer same-party identities. Child-in-care evidence remains admissible without adding a respondent condition that its evidence type does not carry. Code head e8a4d9c4e773b17df4190ac67b5b2dc5379a871d; exact-head CI [52606257755](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/52606257755) passed all gates including executable inventory. Full AR-040 source/version/semantic audit, remaining s 5C(1)/(3) review, U-028 and Stage 1 remain open.


## s 6 final-order conditions — bounded increment accepted; wider audit open

The final-order model now requires prescribed form for s 6(1), s 6(1A) and s 6(4); s 6(1A) requires the hearing to occur; and further evidence under s 6(1A)(b)/s 6(2)(b) is conditional on adduction. If adduced, it must be directed, considered and included in the proceedings record. A no-further-evidence regression ensures the model does not require evidence in every hearing. The s 6(1) route remains exempt from the further-evidence lifecycle. Exact-head CI [52608806774](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/52608806774) passed at e551e7f4f569110e3cb8513748c83eee430c7d90, including executable inventory. Full AR-042–AR-044 source/version/semantic audit and remaining Stage 1 work remain open.


## s 7(1) prohibition context — bounded respondent link accepted; wider audit open

The shared s 7(1) context now joins direct complainant evidence's respondent identity to the protection-order context respondent. The child-in-care route is preserved without adding a condition not carried by that evidence type. Exact-head CI [52610063947](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/52610063947) passed at f2affc46900c2067354cc24828952aa4ed65068d including executable inventory. Full AR-050 source/version/semantic review and remaining Stage 1 work remain open.


## U-108 — Section 7(2)(a)(i)–(ii) printed conjunction interpretation — RESOLVED

**Current-Act scope:** Act 116 of 1998, s 7(2)(a)(i)–(ii). Historical versions and external legal materials are not used.

**Textual disposition:** paragraph (a) describes a single order with two numbered components, joined by the enacted coordinating conjunction “and”: (i) weapon seizure as contemplated in s 9; and (ii) peace-officer accompaniment of the complainant to a specified place to assist with personal-property collection. On the ordinary grammatical reading of the current statutory sentence, both components are required when the paragraph (a) order is imposed. This does not remove the court's discretion whether to impose an additional condition, nor does it collapse the separate paragraph (b) recommendation route into paragraph (a).

**Correction:** removed `DVASection7_2OrderConjunctionReading` and the permissive either-term branch. `DVASection7_2OrderTermsCompliant` now requires both `weaponSeizureTerm.termImposed` and `peaceOfficerAccompanimentTerm.termImposed` whenever the paragraph (a) order is imposed. The core theorem `dva_s7_2_order_requires_both_subparagraph_terms` exposes both terms. Independent negative regressions reject a paragraph (a) order omitting either component. Existing identity, section 9 weapon linkage, DVA weapon definition, peace-officer qualification, complainant and specified-place constraints remain.

**Source note:** `source/dva-section7-2-conjunction-current-text-disposition-2026-12-31.md`. The older parameterised interpretation note is superseded for current-Act modelling.

**Verification:** exact-head full CI [52953197705](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/52953197705) passed at code head `0d35d4a31e7baf27d9cbbfc66f854b367d6d1a20`, including full Lean build and executable model inventory. Earlier failed attempts exposed and corrected a stale projection and a removed structure field.

**Disposition — RESOLVED:** the active predicate enforces both paragraph (a) terms and exact-head full CI passed. Broader AR-050 nested-unit source/reverse-traceability review remains open.

## Current-Act AR-050 bounded acceptance — section 7(1)(d) and (g)

The specified-part alternatives in s 7(1)(d) and (g) now bind the specified part to the same shared residence identified by the order. Both are linked to the DVA s 1 residence definition; s 7(1)(g) additionally binds the complainant's ordinary residence use. Exact-head full CI [52684144367](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/52684144367) passed at `8a51071aa7ae6616059a92678fe59506638ee9b8`. This resolves only these identity gaps; AR-050 remains open for the other statutory units, source comparison, proof/test completeness and reverse traceability.


## U-109 — Section 7(2) additional condition must be attached to a subsection (1) order — RESOLVED

**Current-law scope:** Act 116 of 1998, s 7(2). Historical versions are excluded.

**Defect:** The prior `DVASection7_2AdditionalConditionFacts` model carried a protection-order identity and source but did not require a qualifying subsection (1) prohibition context or an actual subsection (1) order. It could therefore accept an additional condition without establishing the statutory “in addition to any order referred to in subsection (1)” dependency.

**Correction committed:** The facts record now carries a qualifying `DVASection7_1ProhibitionContextFacts` and an affirmative `baseSection7_1OrderMade` proposition. The permission predicate binds the base order's identity, source, court, complainant and respondent to the additional-condition record. Negative regressions reject an absent subsection (1) order and a mismatched base-order identity. See `source/dva-section7-2-base-order-link-2026-12-30.md`.

**Verification:** exact-head full CI [52686699011](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/52686699011) passed all gates at code head `20ab570fd7a96e9b5b9630fd3b223a33d270563c`, including full Lean build and executable model inventory. Core projection theorems expose the base context and base-order requirements.

**Disposition — RESOLVED:** the active predicate now requires a qualifying s 7(1) context, matching order/source/court/complainant/respondent identities, and an affirmative base s 7(1) order-made fact. Negative regressions reject an absent base order and a mismatched base-order identity. Exact-head full CI [52686699011](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/52686699011) passed. U-108's separate printed-conjunction interpretation remains open.


## U-110 — Section 7(6) child-contact court and conditions gate — RESOLVED

**Defect:** the previous contact-power model accepted a best-interests decision without proving that the decision-maker was a DVA-qualified court, and it carried a contact-condition reference without requiring that any referenced conditions were specified by the court.

**Correction:** `DVASection7ChildContactPowerFacts` now carries court identity and qualification facts; the predicate binds the identity and requires `DVASection1CourtQualifies`. A present condition reference requires `contactConditionsSpecifiedByCourt`; no conditions are forced when none are specified. Positive and negative regressions cover the condition gate and existing child/identity/best-interests boundaries. See `source/dva-section7-6-child-contact-court-conditions-2026-12-30.md`.

**Verification:** final regression head `6c162eb00bd837460711105ca7a94d60fb452240` passed exact-head full CI [52687796761](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/52687796761), including the full Lean build and executable model inventory. The final set includes a positive contact order with no conditions selected and a negative non-DVA-court case. U-110 is resolved as a bounded s 7(6) correction; AR-050 remains open for the remaining section 7 nested units and whole-Act traceability. The later current-text boundary expansion separately rejects a missing best-interests finding, a non-qualifying DVA court, a respondent mismatch and an adult-age subject; exact-head full CI [52981098391](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/52981098391) passed at `9d7e0c6724bfa543efb0ddab6a02f98344cd0c8f`.


## U-111 — Section 7(5)(a) inclusion necessity must attach to each detail — RESOLVED

**Defect:** the prior model used one global necessity proposition whenever any protected address/contact detail was included. It did not prove that each particular included detail was necessitated by the nature of the protection-order terms.

**Correction committed:** the model now carries a set of detail kinds necessitated by the order terms and requires every included detail to be a member of that set. Default omission remains compliant when the inclusion list is empty. A negative regression rejects inclusion of a physical address when only a work address is identified as necessary. Source: `source/dva-section7-5a-per-detail-necessity-2026-12-30.md`.

**Verification:** exact-head full CI [52945849785](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/52945849785) passed all gates at code head `a68dd6b367b4055d8be3e39bfd453d5ac55b7391`, including full Lean build and executable model inventory. The run covers the corrected fixtures and the active model.

**Disposition — RESOLVED:** every included detail must be individually identified as necessitated by the nature of the protection-order terms. Default omission remains compliant. Positive, negative mismatch and empty-list regressions pass. Traceability, checklist and progress ledger updated. This closes U-111 only; AR-050 remains open for remaining nested-unit review.


## U-112 — Section 7(5)(c) child-address record lacks same-order identity continuity — RESOLVED

**Current-law scope:** Act 116 of 1998, s 7(5)(c), and the dependent s 7(4A)(e) production safeguard. Historical versions are not modelled.

**Defect:** the child-address facts required a DVA child and the correct complainant/related-person subject but did not bind the disclosure record to the same protection order and the order's complainant/protected-person identities. In the s 7(4A)(e) composition, the nested child-address facts could therefore identify a different order from the paragraph (a) appearance order.

**Correction:** `DVASection7ChildAddressNonDisclosureFacts` now requires equality of protection-order/disclosure-order identities and binds the order's complainant and protected-person identities to the child-address subject. The s 7(4A)(e) composition binds the nested facts' order identity to the outer child-address record and the same appearance order, while preserving child-age, complainant and protected-person continuity. Separate regressions cover each protected address class, the age-18 boundary, mismatched order/protected person, and a different nested order in the s 7(4A)(e) chain. Source: `source/dva-section7-5c-child-address-order-identity-2026-12-31.md`.

**Verification:** Exact-head full CI [52947787719](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/52947787719) passed at code head `f657c203a18fff9093e0691f215bd7fb3a471bb3`, including full Lean build and executable model inventory.

**Disposition — RESOLVED:** bounded s 7(5)(c)/s 7(4A)(e) identity continuity accepted. The children's court inquiry remains an opaque statutory event; no external procedure is imported. AR-050 and whole-Act semantic/source/version/reverse-traceability work remain open.


## U-113 — Section 7(7)(b) unsupported express-reference condition — RESOLVED

**Defect:** the prior predicate required `appropriateReliefUnderOtherRelevantLawIsReferenced`, although s 7(7)(b) requires an opportunity to seek appropriate relief in terms of the other relevant law and does not require the order to cite that law expressly.

**Correction:** removed the express-reference condition. The model now uses a typed `DVASection7_7OtherRelevantLaw` reference: the named Maintenance Act, 1998, is represented explicitly, while other relevant laws remain opaque. The opportunity must bind to the same typed law reference; positive coverage includes the Maintenance Act and a negative regression rejects a mismatch. Source: `source/dva-section7-7b-opportunity-law-identity-2026-12-31.md`.

**Verification:** exact-head full CI [52980219319](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/52980219319) passed at code head `e60cadd4aa4f92fb926bd4f9da719aff7c375fc9`, including full Lean build and executable model inventory.

**Disposition — RESOLVED:** no unsupported express-reference requirement remains. AR-050 and whole-Act semantic/source/reverse-traceability work remain open.

## U-114 — Section 7(6) refusal branch could carry contact conditions — RESOLVED

**Defect:** the prior model allowed a refusal of respondent contact to carry a contact-conditions reference, despite s 7(6)(a) and (b) being alternative outcomes.

**Correction:** refusal requires no contact-conditions reference. A contact order may have no conditions, or court-specified conditions. The core theorem exposes the decision-dependent rule. A negative regression rejects a refusal with purported conditions; positive refusal and contact-order cases remain. Source: `source/dva-section7-6-contact-decision-branch-2026-12-31.md`.

**Verification:** Exact-head full CI [52948996505](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/52948996505) passed at code head `7368b31bb5156412b99ae7bddc6419f3530d6f4d`, including full Lean build and executable model inventory.

**Disposition — RESOLVED:** section 7(6) outcomes and conditions are branch-consistent. AR-050 remains open.

## U-115 — Section 7(7)(a) refusal tests omitted condition/other-order branches — RESOLVED

**Defect:** the previous negative test exercised refusal to issue a protection order merely because other remedies existed, but did not separately exercise refusal to impose a condition or make another order under section 7.

**Correction:** added independent negative regressions for `.conditionUnderSection7` and `.otherOrderUnderSection7` refusal targets. The active predicate and core projection remain unchanged. Source: `source/dva-section7-7a-refusal-target-coverage-2026-12-31.md`.

**Verification:** Exact-head full CI [52948996505](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/52948996505) passed at code head `7368b31bb5156412b99ae7bddc6419f3530d6f4d`, including full Lean build and executable model inventory.

**Disposition — RESOLVED:** all three s 7(7)(a) protected decision classes have negative coverage. AR-050 remains open for full nested-unit review.


## U-116 — Section 7(4A)(c) report acquisition was not bound to the attached prosecutor identity — RESOLVED

**Current-Act scope:** Act 116 of 1998, s 7(4A)(c). The external report regime remains opaque.

**Defect:** `DVASection7_4AReportFacts.prosecutorIdentity` was unused. The report duty required an attached prosecutor and an obtained report, but did not bind the report acquisition to that prosecutor.

**Correction:** added `reportObtainedByProsecutorIdentity`; the active duty now requires equality with `prosecutorIdentity` whenever the paragraph (a) appearance order exists. The core projection exposes the equality. Added a negative regression rejecting a report attributed to a different prosecutor. Removed the unused `magistrateIdentity` field from the paragraph (b) warrant facts while retaining the statutory magistrate-of-relevant-court qualification proposition. Source: `source/dva-section7-4a-c-prosecutor-report-identity-2026-12-31.md`.

**Verification:** exact-head full CI [52954752370](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/52954752370) passed at code head `7329e7808d3922be76fdc8a10f6adf5c35f49073`, including full Lean build and executable model inventory. The later combined exact-head run [52955273333](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/52955273333) also passed at `c9d06582f0ae6d0449ecff15b3cd24b5e3364c71`.

**Disposition — RESOLVED:** report acquisition is bound to the attached prosecutor identity, the core projection exposes the equality, and the negative mismatch regression is included in the executable inventory.


## U-117 — Section 7(4A)(a) hearing evidence was not bound to the same hearing, order and respondent — RESOLVED

**Current-Act scope:** Act 116 of 1998, s 7(4A)(a). External substance-abuse statutory criteria remain opaque.

**Defect:** the appearance-order model required evidence at a section 6 hearing and a court satisfaction proposition, but did not bind the evidence to the same section 6 hearing, protection order and respondent identified by the appearance-order facts.

**Correction:** added `evidenceHearingIdentity`, `evidenceProtectionOrderIdentity` and `evidenceSubjectRespondentIdentity`; the appearance-order predicate requires equality with the corresponding hearing/order/respondent identities. The core projection exposes all three equalities. Negative regressions separately reject a different respondent, hearing or protection order. Source: `source/dva-section7-4a-a-evidence-identity-2026-12-31.md`.

**Verification:** exact-head full CI [52955273333](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/52955273333) passed at code head `c9d06582f0ae6d0449ecff15b3cd24b5e3364c71`, including full Lean build and executable model inventory.


## U-118 — Section 7(1)(f)/(h) target identity fields were unused — RESOLVED

**Current-Act scope:** Act 116 of 1998, s 7(1)(f) and (h).

**Defect:** the active paragraph (f) and (h) facts carried `placeIdentity` and `otherActIdentity`, but the permission predicates did not consume those identities. The statutory qualification propositions could therefore be accepted without proving that the target was the same place/act identified in the protection order.

**Correction:** paragraph (f) now requires `placeIdentity = orderPlaceIdentity`; paragraph (h) requires `otherActIdentity = orderSpecifiedActIdentity`. Core projections expose both equalities and negative regressions reject each mismatch. See `source/dva-section7-1-f-h-order-target-identity-2026-12-31.md`.

**Verification:** exact-head full CI [52974413882](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/52974413882) passed at code head `0cfe4ff6e866bdce50665ce4fdaac14a487427cf`, including full Lean build and executable model inventory.

**Disposition — RESOLVED:** the unused target identities are now enforced by the active predicates and covered by exact-head CI. AR-050 still requires full nested-unit semantic/source/reverse-traceability review.


## U-119 — Section 7(1)(d)/(g) specified-part identity was not bound to order target — RESOLVED

**Current-Act scope:** Act 116 of 1998, s 7(1)(d) and s 7(1)(g).

**Defect:** specified-part identities were recorded but not required to match the part identified by the protection order. The existing same-parent-residence tests did not by themselves establish target continuity.

**Correction:** paragraph (d) now requires `specifiedPartIdentity = orderSpecifiedPartIdentity`. Paragraph (g) now carries an optional order target: the whole-residence route requires both specified-part identities absent; the specified-part route requires the order target and specified part to match and retains the shared-residence parent link. Core projections and residence-definition composition were updated. Separate negative regressions reject mismatched order targets in both routes. See `source/dva-section7-1-d-g-order-target-identity-2026-12-31.md`.

**Verification:** exact-head full CI [52976408661](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/52976408661) passed at code head `57c8943c4efcfcbff7c8d3da6f6d122086fcf9b9`, including full Lean build and executable model inventory.

**Disposition — RESOLVED:** bounded target-identity defect closed. AR-050 remains open for full section 7 nested-unit semantic/source/reverse-traceability review.


## U-120 — Section 7(2)(b) relevant police station recommendation was under-specified — RESOLVED

**Current-Act scope:** Act 116 of 1998, s 7(2)(b).

**Defect:** the recommendation facts carried a relevant police station identity that was not consumed by the predicate, and the recommendation predicate did not expressly require that the complainant be advised to approach the relevant station.

**Correction:** the model now binds `relevantPoliceStationIdentity` to `recommendedPoliceStationIdentity` and requires `recommendsComplainantApproachRelevantPoliceStation`, in addition to the investigation purpose being prosecution of the respondent. Core projection and negative regressions cover mismatched station identity and omitted approach recommendation. See `source/dva-section7-2-b-police-station-recommendation-2026-12-31.md`.

**Verification:** exact-head full CI [52977027017](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/52977027017) passed at code head `ef296e14e1fcfd072b3584437765e0301c7c85bf`, including full Lean build and executable model inventory.

**Disposition — RESOLVED:** bounded paragraph (b) semantic/identity gap closed. AR-050 remains open for full section 7 nested-unit review.


## U-121 — Section 7(2)(a)(ii) accompaniment destination was not bound to specified place — RESOLVED

**Current-Act scope:** Act 116 of 1998, s 7(2)(a)(ii).

**Defect:** the accompaniment term carried a specified-place identity but did not require the accompaniment destination to be the same place.

**Correction:** the term now carries `accompanimentDestinationIdentity` and requires equality with `specifiedPlaceIdentity`. The core theorem exposes the equality; a negative regression rejects a different destination. Existing peace-officer qualification, complainant identity, accompaniment and personal-property collection assistance requirements remain. See `source/dva-section7-2-a-ii-accompaniment-destination-2026-12-31.md`.

**Verification:** exact-head full CI [52977533378](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/52977533378) passed at code head `a4b48c88dc4e0cff021383d32664625bd3e2eb83`, including full Lean build and executable model inventory.

**Disposition — RESOLVED:** bounded destination-identity gap closed. AR-050 remains open for full section 7 nested-unit review.


## U-123 — Section 7(7)(a) refusal facts carried non-statutory order metadata — RESOLVED

**Current-Act scope:** Act 116 of 1998, s 7(7)(a).

**Defect:** `DVASection7_7RefusalFacts` carried a protection-order identity and source even though a refusal to issue an order may occur before an order exists and the statutory refusal bar does not depend on an order identity/source. Those fields were not consumed by the active predicate.

**Correction:** removed the unused order identity/source fields and the now-unneeded Section 7 protection-order-source import. The refusal predicate remains tied to a DVA-qualified court, the actual refusal target class, and the prohibition on refusing merely because other legal remedies are available.

**Verification:** exact-head full CI [52980519095](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/52980519095) passed at code head `6d7a8105e67433486ab1647ca6b28b8bf94fb1ce`, including full Lean build and executable model inventory.

**Disposition — RESOLVED:** the refusal model no longer carries a fictional protection-order identity. AR-050 remains open for complete section 7 review.


## Current Act s 1(1) third-party actor — six-route evidence contract accepted — 31 December 2026

The active DVA-only model represents the outsider condition with `DVASection1ThirdPartyActorRelationshipEvidence` and `DVASection1ThirdPartyActorOutsiderEvidenceQualifies`. The contract contains six distinct route records, binds each to the same complainant and actor, and requires that no corresponding domestic relationship be established. Consumer fixtures have been migrated across the identified current actor-consuming DVA modules. Respondent nexus and actor conduct remain independent OR limbs. Exact-head full CI [52997096618](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/52997096618) passed at `417ad33e273aca4a220610984aa3198ea2624116`.

**Disposition:** the bounded current s 1(1) outsider-evidence implementation and identified consumer migrations are accepted. Residual work is the full A5 consumer-discovery/closure audit, full section 1 source and reverse traceability, whole-Act semantic closure, unresolved commencement intervals, and independent legal review. Evidence propositions are not factual authentication or judicial findings. See `source/dva-section1-third-party-actor-six-route-outsider-evidence-2026-12-31.md`.


## 31 December 2026 — s 5B(6)(a) prescribed removal-order join — ACCEPTED

Added `DVAActOnly/Section5BRemovalOrderPrescribedLink.lean` and imported it into `DomesticViolenceActCore.lean`. The wrapper composes the existing `DVASection5BRemovalOrderTargetQualifies` operational record with section 1 prescribed evidence for both the removal-order form and manner. Both evidence event and matter identities are bound to the actual `removalOrderIdentity`. Four negative theorems reject a substituted form event, form matter, manner event or manner matter. Regulation and form contents remain opaque.

Exact-head full CI [53015888694](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/53015888694) passed at `6092242010894f306a16cb28f3161b41c7f58351`, including DVA-only import boundary, whitespace validation, proof-hole scan, Lake resolution, full Lean build and executable model inventory.

**Updated prescribed-use position:** all 72/72 currently inventoried use-sites across ss 2–13 are operationally joined; s 19(1)(a)/(d) are explicitly dispositioned as regulation-authority scope references. U-107's “prescribed” slice is closed. The wider 52-term section 1 definition-consumer audit, 93-rule semantic review, 693 nested-unit proof/test acceptance, 720-row reverse traceability, bounded commencement/interpretation work and independent South African legal review remain open.




## U-124 — Section 3(3)(b) list, notice and explanation recipient identity — CLOSED — BATCH 2 ACCEPTED

**Current-Act scope:** Act 116 of 1998, s 3(3)(b)(i)–(iii).

**Correction:** the active predicate binds the prescribed list recipient to the DVA-defined complainant whenever the disjunctive gateway applies; binds the notice recipient to the same complainant when handing is reasonably possible; and binds the explanation to the same notice and complainant when explanation is reasonably possible. Four negative regressions reject substitution of the list recipient, notice recipient, explained notice and explanation recipient. The optional handover/explanation conditions remain conditional.

**Verification:** exact-head full CI [53039656114](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/53039656114) passed, including executable model inventory.

**Disposition:** implementation and exact-head CI are verified; Batch 2 source/semantic acceptance and reverse traceability are accepted. **Batch 2 closure:** this issue is closed for source/model/test semantics and reverse traceability under the accepted 49/49-unit AR-011–AR-020 review. Exact-head full CI passed at `29ee5bc159d687514992fcd088ba8eae8f27a028` ([workflow 53110222352](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/53110222352)).
## U-125 — Section 4A(7) allowed an empty monitoring-action selection — CLOSED — BATCH 2 ACCEPTED

**Current-Act scope:** Act 116 of 1998, s 4A(7).

**Defect:** the direction predicate checked every selected action but did not require any action to be selected. The universal condition was therefore vacuously true for an empty list, allowing a purported monitoring notice with no monitoring direction.

**Correction:** `DVASection4A7DirectionCompliant` now requires `f.actions ≠ []`. Added `dva_s4a_7_direction_requires_at_least_one_monitoring_action`. The three action classes remain independently selectable; “any or all” is not misread as requiring all three.

**Verification:** exact-head full CI [53039656114](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/53039656114) passed, including import-boundary, whitespace, proof-hole, Lake, full Lean build and executable model inventory.

**Disposition:** implementation and exact-head CI are verified; Batch 2 source/semantic acceptance and reverse traceability are accepted. **Batch 2 closure:** this issue is closed for source/model/test semantics and reverse traceability under the accepted 49/49-unit AR-011–AR-020 review. Exact-head full CI passed at `29ee5bc159d687514992fcd088ba8eae8f27a028` ([workflow 53110222352](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/53110222352)).
## U-126 — Section 4A(8) imposed distinct service-event identities without statutory basis — CLOSED — BATCH 2 ACCEPTED

**Current-Act scope:** Act 116 of 1998, s 4A(8).

**Defect:** the model required the station-commander and respondent service records to have different event identities. The Act requires service on both recipients in the prescribed manner but does not expressly require separate service events. The former predicate excluded a possible same-event service without textual authority.

**Correction:** removed the inequality from `DVASection4A8NoticeServiceCompliant` while retaining both recipient identities, both service duties, the common notice identity and prescribed manner. Added `dva_s4a_8_same_service_event_is_not_excluded` to demonstrate that equal service-event identities do not by themselves defeat compliance. Prescribed-use evidence remains bound to the corresponding recorded event identities.

**Verification:** exact-head full CI [53039656114](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/53039656114) passed, including executable model inventory.

**Disposition:** implementation and exact-head CI are verified; Batch 2 source/semantic acceptance and reverse traceability are accepted. **Batch 2 closure:** this issue is closed for source/model/test semantics and reverse traceability under the accepted 49/49-unit AR-011–AR-020 review. Exact-head full CI passed at `29ee5bc159d687514992fcd088ba8eae8f27a028` ([workflow 53110222352](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/53110222352)).


## U-127 — Section 4A(8) Annexure disclosure was only prohibited when an identity was present — CLOSED — BATCH 2 ACCEPTED

**Current-Act scope:** Act 116 of 1998, s 4A(8), proviso to the prescribed service rule.

**Defect:** the confidentiality condition was nested beneath `annexureIdentity.isSome`. A record with no Annexure identity could therefore set `annexureDisclosedToRespondent = True` and still satisfy the model. The statutory non-disclosure rule must not disappear because the model omitted the Annexure identity.

**Correction:** the predicate now separately requires that an identified Annexure be attached to the notice and unconditionally requires `¬ annexureDisclosedToRespondent`. Added a theorem rejecting disclosure even when no Annexure identity is supplied.

**Verification:** exact-head full CI [53039656114](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/53039656114) passed, including executable model inventory.

**Disposition:** implementation and exact-head CI are verified; Batch 2 source/semantic acceptance and reverse traceability are accepted. **Batch 2 closure:** this issue is closed for source/model/test semantics and reverse traceability under the accepted 49/49-unit AR-011–AR-020 review. Exact-head full CI passed at `29ee5bc159d687514992fcd088ba8eae8f27a028` ([workflow 53110222352](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/53110222352)).


## U-128 — Section 4A(7) did not identity-bind the commanded member to the specified station commander — CLOSED — BATCH 2 ACCEPTED

**Current-Act scope:** Act 116 of 1998, s 4A(7).

**Defect:** the direction facts recorded a station commander and a member, but represented the command relationship only as an unindexed Boolean proposition. The model did not expose which commander was responsible for the selected member.

**Correction:** added `memberCommandingOfficerIdentity` and require equality with `stationCommanderIdentity`. Added a projection theorem and a negative theorem rejecting a member whose command identity differs from the station commander named in the notice.

**Verification:** exact-head full CI [53039656114](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/53039656114) passed, including executable model inventory.

**Disposition:** implementation and exact-head CI are verified; Batch 2 source/semantic acceptance and reverse traceability are accepted. **Batch 2 closure:** this issue is closed for source/model/test semantics and reverse traceability under the accepted 49/49-unit AR-011–AR-020 review. Exact-head full CI passed at `29ee5bc159d687514992fcd088ba8eae8f27a028` ([workflow 53110222352](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/53110222352)).


## U-129 — Section 4A(6) made discretionary additional evidence a mandatory issuance condition — CLOSED — BATCH 2 ACCEPTED

**Current-Act scope:** Act 116 of 1998, s 4A(5)–(6).

**Defect:** s 4A(5) permits the court to consider additional evidence as it deems fit, but the s 4A(6) threshold model required `additionalEvidenceConsideredByCourt` to be true whenever a notice was issued. That converted the discretionary evidence power into a mandatory evidential precondition, even where the sworn application itself established the statutory grounds.

**Correction:** removed the additional-evidence Boolean from the s 4A(6) threshold. Issuance now requires a qualifying court, information on oath or affirmation in the application, reasonable grounds to believe the parties share a joint residence, and reasonable grounds to suspect a threat to the complainant's personal safety. The s 4A(5) consideration model continues to require any additional evidence actually considered to form part of the proceedings record. Added an issuance theorem for the no-additional-evidence boundary.

**Verification:** exact-head full CI [53039656114](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/53039656114) passed, including executable model inventory.

**Disposition:** implementation and exact-head CI are verified; Batch 2 source/semantic acceptance and reverse traceability are accepted. **Batch 2 closure:** this issue is closed for source/model/test semantics and reverse traceability under the accepted 49/49-unit AR-011–AR-020 review. Exact-head full CI passed at `29ee5bc159d687514992fcd088ba8eae8f27a028` ([workflow 53110222352](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/53110222352)).


## U-130 — Active DVA-only s 5A warning, subpoena, court, person and material continuity — CLOSED — BATCH 3 ACCEPTED

**Current-Act scope:** Act 116 of 1998, s 5A(1)–(3), with the s 17(2) offence interface.

**Defect:** the active DVA-only warning predicate was an implication, making “no warning” vacuously permissible. The active subpoena/warning routes also lacked DVA court identity, same-person/same-proceeding/process-event continuity and a link between s 5A(3)(d) non-production and the material specified in the subpoena. The warning route could therefore incorrectly support a material-production failure.

**Correction:** the active `DVAActOnly/Section5AWitness.lean` now requires an actual warning, a qualified DVA court, same court/proceeding/person/process identities, and a same-material link for production failure. The warning branch cannot support non-production. s 17(2) continues to consume the active s 5A(3) offence predicate.

**Important scope distinction:** earlier U-100/U-101/U-102 records describe accepted legacy `DomesticViolence` implementations. They did not close the active DVA-only core. U-130 records the active-core migration.

**Regressions:** positive subpoena and warning routes; no-process boundary; wrong person, court, proceeding/event and material; absent material identity; and warning-only non-production rejection.

**Verification:** exact-head full CI [53039656114](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/53039656114) passed, including executable model inventory.

**Disposition:** implementation and exact-head CI are verified; Batch 3 source/semantic acceptance and reverse traceability are accepted. **Batch 3 closure:** this issue is closed for source/model/test semantics and reverse traceability under the accepted 66-occurrence AR-021–AR-030 review. Exact-head full CI passed at `29ee5bc159d687514992fcd088ba8eae8f27a028` ([workflow 53110222352](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/53110222352)).


## U-131 — Section 4A(9)(a) imposed distinct notification events without statutory basis — CLOSED — BATCH 3 ACCEPTED

**Current-Act scope:** Act 116 of 1998, s 4A(9)(a)(i)–(iii).

**Defect:** the prescribed-use composition required the application-outcome notification, service/return notification and certified-copy forwarding to have different event identities whenever their triggers coexisted. The Act requires the three duties but does not state that they must be performed in separate events. A clerk could perform more than one duty together.

**Correction:** removed the three event-identity inequalities from `DVASection4AClerkNotificationPrescribedLinked`. Each triggered duty retains its own prescribed-form/manner evidence and corresponding event/matter bindings; a common event identity is not excluded. Replaced the negative alias theorem with an explicit same-event-identity non-exclusion theorem.

**Verification:** exact-head full CI [53039656114](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/53039656114) passed, including executable model inventory.

**Disposition:** implementation and exact-head CI are verified; Batch 3 source/semantic acceptance and reverse traceability are accepted. **Batch 3 closure:** this issue is closed for source/model/test semantics and reverse traceability under the accepted 66-occurrence AR-021–AR-030 review. Exact-head full CI passed at `29ee5bc159d687514992fcd088ba8eae8f27a028` ([workflow 53110222352](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/53110222352)).


## U-132 — Section 4A(11) delegate report was not identity-bound to the named station commander — CLOSED — BATCH 3 ACCEPTED

**Current-Act scope:** s 4A(11).

**Defect:** the active expiry-report predicate represented delegation only as an unindexed Boolean. It did not identify the delegate, the delegating commander or the particular delegation. A report could therefore be attributed to a delegate authorised by someone other than the station commander identified in the s 4A(7) direction.

**Correction:** the delegate branch now binds the submitter identity to the delegate identity, the delegating identity to the direction's station commander, and requires a positive delegation identity. The station-commander direct-submission branch remains separate. No unsupported written-form or qualification requirement is added.

**Verification:** exact-head full CI [53039656114](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/53039656114) passed, including executable model inventory.

**Disposition:** implementation and exact-head CI are verified; Batch 3 source/semantic acceptance and reverse traceability are accepted. **Batch 3 closure:** this issue is closed for source/model/test semantics and reverse traceability under the accepted 66-occurrence AR-021–AR-030 review. Exact-head full CI passed at `29ee5bc159d687514992fcd088ba8eae8f27a028` ([workflow 53110222352](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/53110222352)).
## U-133 — Section 4A(10) actual execution lacked a positive execution-event identity — CLOSED — BATCH 3 ACCEPTED

**Current-Act scope:** s 4A(10).

**Defect:** the execution facts carried an `executionEventIdentity` field but did not use it. An actual execution could therefore be recorded with the default zero identity, leaving the execution event unanchored.

**Correction:** where execution occurs, the predicate now requires a positive execution-event identity as well as prescribed manner. Where no execution occurs, neither condition is imposed. The existing restriction to joint-residence visit or conditional private-entry directions remains.

**Verification:** exact-head full CI [53039656114](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/53039656114) passed, including executable model inventory.

**Disposition:** implementation and exact-head CI are verified; Batch 3 source/semantic acceptance and reverse traceability are accepted. **Batch 3 closure:** this issue is closed for source/model/test semantics and reverse traceability under the accepted 66-occurrence AR-021–AR-030 review. Exact-head full CI passed at `29ee5bc159d687514992fcd088ba8eae8f27a028` ([workflow 53110222352](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/53110222352)).


## U-134 — Active s 5(1), s 5(1A) and s 5(2) predicates omitted the current DVA court qualification — CLOSED — BATCH 3 ACCEPTED

**Current-Act scope:** s 1 definition of “court”, consumed by ss 5(1), 5(1A) and 5(2).

**Defect:** earlier source notes described a court-definition link in the legacy `DomesticViolence/InterimOrders.lean` tree. That did not establish active DVA-only coverage. The active s 5(1) consideration and s 5(1A) Family Advocate/designated-social-worker investigation predicates carried court identity continuity but did not require the current DVA-defined court. The active s 5(2) interim-order predicate likewise lacked a court qualification/identity link.

**Correction:** added `DVAActOnly/Section5CourtDefinitionLink.lean` and imported it into `DomesticViolenceActCore.lean`. The wrappers require the current s 1 magistrates' court class, bind application and decision/investigation to the same court identity, and compose with the existing consideration, child-investigation and interim-order predicates without altering their statutory thresholds. Positive and negative examples cover qualified/non-qualifying courts and identity mismatch.

**Verification:** initial CI exposed a projection error in the s 5(2) wrapper. The projection and dependent consumers were corrected; exact-head full CI [53039656114](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/53039656114) passed, including executable model inventory.

**Disposition:** implementation and exact-head CI are verified; Batch 3 source/semantic acceptance and reverse traceability are accepted. **Batch 3 closure:** this issue is closed for source/model/test semantics and reverse traceability under the accepted 66-occurrence AR-021–AR-030 review. Exact-head full CI passed at `29ee5bc159d687514992fcd088ba8eae8f27a028` ([workflow 53110222352](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/53110222352)).


## U-135 — Section 5(2) compliance did not require the prescribed order form — CLOSED — BATCH 3 ACCEPTED

**Current-Act scope:** s 5(2).

**Defect:** the active facts contained `interimProtectionOrderInPrescribedForm`, but `DVASection5InterimProtectionOrderCompliant` ignored it and required only that an order be issued when the statutory threshold applied. The field also defaulted to `True`, so an omitted form assertion was silently treated as compliant.

**Correction:** the form field now defaults to `False` and the compliance consequence requires (i) issuance, (ii) prescribed form and (iii) a positive interim-order identity when the duty applies. Added positive and negative compliance regressions. The s 5 court-definition wrapper now projects the issuance result from the strengthened compliance tuple. The s 5(6) effect predicate and s 5(3) capture/notification lifecycle now consume the same compliant issuance condition and bind the order-facts identity to the order identity used for service and capture; the requirement therefore cannot be bypassed by downstream consumers.

**Verification:** exact-head full CI [53039656114](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/53039656114) passed, including executable model inventory.

**Disposition:** implementation and exact-head CI are verified; Batch 3 source/semantic acceptance and reverse traceability are accepted. **Batch 3 closure:** this issue is closed for source/model/test semantics and reverse traceability under the accepted 66-occurrence AR-021–AR-030 review. Exact-head full CI passed at `29ee5bc159d687514992fcd088ba8eae8f27a028` ([workflow 53110222352](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/53110222352)).


## U-136 — Section 5B(1)(b)(iv)–(v) allowed availability flags to contradict supplied identifying information — CLOSED — BATCH 4 ACCEPTED

**Current-Act scope:** s 5B(1)(b)(iv)–(v).

**Defect:** the directed-particulars predicate required a non-empty information list only when the corresponding availability flag was true. It nevertheless accepted a record with the availability flag false and a non-empty identifying-information list. For host/disclosure-provider clues it accepted a non-empty list containing only empty strings, which is not useful identifying information.

**Correction:** each availability flag is now equivalent to the existence of at least one non-empty corresponding information item. Host/disclosure clues are checked by their actual `information` values rather than list non-emptiness alone. Added negative regressions for unreported discloser information, unreported discloser-service-provider information and blank-only host clues. The no-information boundary remains valid.

**Verification:** exact-head full CI [53040324169](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/53040324169) passed, including executable model inventory.

**Disposition:** closed under accepted Batch 4 AR-031–AR-040 source/model/test mapping and reverse traceability. Batch 4 exact-head full CI passed at `53053096003` ([workflow](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/53053096003)); subsequent documentation head also passed at `53053381715` ([workflow](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/53053381715)).


## U-137 — Section 5B(6)(a) removal order was not fully joined to the same protection order or immediate-removal instruction — CLOSED — BATCH 4 ACCEPTED

**Current-Act scope:** s 5B(6)(a).

**Defect:** the target predicate required a protection order, a removal/disabling order and a same-time Boolean, but did not identify the protection order to which the removal order related. The removal-order identity was not required to be positive. The target did not qualify the issuing court under the DVA s 1 definition or bind the removal order to the same court that issued the protection order. The target also did not require the order to direct immediate removal/disablement. Although a separate prescribed-form/manner wrapper existed, the s 5B end-to-end composition consumed only the unwrapped target predicate, so the overall service/response/removal/notification path could be accepted without prescribed form and manner.

**Correction:** the target now requires positive removal/protection order identities, equality between the protection-order identity carried by the removal order and the protection order being issued, a qualifying DVA court and same-court identity, and an explicit immediate-removal/disablement instruction. The end-to-end composition now consumes `DVASection5BRemovalOrderPrescribedLinked`, binds its target to the same protection order, and exposes prescribed form, prescribed manner and immediate action through the core theorem.

**Verification:** exact-head full CI [53043008108](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/53043008108) passed at code head `9dd67b7f4809280dd1221c6c94066c91f6fd9031`, including DVA-only import boundary, whitespace, proof-hole scan, pinned Lake resolution, full Lean build and executable model inventory.

**Disposition:** closed under accepted Batch 4 AR-031–AR-040 source/model/test mapping and reverse traceability. Batch 4 exact-head full CI passed at `53053096003` ([workflow](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/53053096003)); subsequent documentation head also passed at `53053381715` ([workflow](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/53053381715)).


## U-138 — Section 5B(10)(b)–(d) cost inquiry and State-refund route lacked current DVA court and payment-order continuity — CLOSED — BATCH 4 ACCEPTED

**Current-Act scope:** s 5B(10)(b)–(d).

**Defect:** the discretionary ability-to-pay inquiry was represented without the current s 1 DVA court qualification or a same-court identity. The State-refund route carried a Boolean that the State had been ordered to pay and matching court identity tokens, but did not consume the qualifying s 5B(10)(c) payment-order facts or bind the refund direction to that payment-order identity.

**Correction:** a held cost inquiry now requires a qualifying DVA court and matching inquiry-court identity; the no-inquiry branch remains vacuous, preserving the statutory discretion. Payment orders carry positive identities. A refund decision now consumes the qualifying payment-order record, requires the State-payment branch, binds the payment-order identity to the refund's referenced order identity, and binds the court identity to the qualifying inquiry court. Added projections and a negative regression for payment-order substitution; the core exposes the joined result.

**Verification:** exact-head full CI [53043008108](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/53043008108) passed at code head `9dd67b7f4809280dd1221c6c94066c91f6fd9031`, including DVA-only import boundary, whitespace, proof-hole scan, pinned Lake resolution, full Lean build and executable model inventory.

**Disposition:** closed under accepted Batch 4 AR-031–AR-040 source/model/test mapping and reverse traceability. Batch 4 exact-head full CI passed at `53053096003` ([workflow](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/53053096003)); subsequent documentation head also passed at `53053381715` ([workflow](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/53053381715)).


## U-139 — Section 5B(10)(a) cost liability lacks typed direction/provider/communication nexus — CLOSED; EXACT-HEAD CI VERIFIED

**Current-Act scope:** s 5B(10)(a), read with ss 5B(1)(b), 5B(6)(a), 5B(7) and 5B(9).

**Source correction:** the current consolidated Act text does **not** state an express “unless the court orders otherwise” exception in s 5B(10)(a). Paragraph (a) states that the complainant is liable for the specified costs. Paragraphs (b) and (c) separately give the court discretion to hold an ability-to-pay inquiry and make an order relating to payment, including a State-payment order. That payment discretion must not be misrepresented as an express exception to paragraph (a)'s liability rule. The earlier issue wording asserting such an exception was inaccurate and is superseded by this correction.

**Defect:** the original cost-liability predicate required complainant liability for enumerated tariff categories, but did not bind the claimed costs to a positively identified direction, provider and communication, or require that costs were actually incurred.

**Correction in progress:** the active predicate now consumes a qualifying s 5B(1) direction gateway, binds the complainant, directed provider and communication identities, binds the cost event to the same direction identity, requires actual incurred costs and retains the statutory tariff-category coverage. Positive and negative regressions cover wrong complainant, provider, direction, communication and no-cost cases. The s 5B(10)(b)–(d) discretionary inquiry/payment/refund path remains separate; no paragraph (a) court-otherwise exception has been introduced.

**Remaining semantic check:** verify that cost categories for s 5B(7) notification and s 5B(6)(a) removal are not incorrectly forced onto the s 5B(1) directed provider where the statutory event/provider may differ. If necessary, split the cost-event provider links by statutory category and bind each to its own typed event.

**Verification:** exact-head full CI pending.

**Disposition:** partial implementation. Do not close U-139 or AR-037 until exact-head CI passes and the category-specific provider/event nexus is resolved.

## U-139 — 31 December 2026 exact-head verification repair note

Run [53044215978](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/53044215978) at `9dca7e6d5058fe39367fab923b78af10d0e12362` completed with failure at executable model inventory. The full Lean build passed; six cost-liability fixture proof obligations failed because the fixture's direction-gateway qualification was not simplified through the shared fixture projection. Commit `ccbdb9e2362049c279fc5c2ad9cd603753dcd702` adds an explicit simp theorem for that fixture projection. This does not alter or weaken the statutory predicate. Exact-head run [53044538631](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/53044538631) is queued/in progress and must pass all six CI gates before U-139 or U-140 is marked verified.

The category-specific semantic question remains unresolved: do not force s 5B(7) notification costs or s 5B(6)(a) removal costs onto the s 5B(1) directed provider/communication if the statutory event involves another provider? Resolve by tracing the actual statutory cost categories and their triggering events, then model distinct provider/event identities where required. No inferred exception to s 5B(10)(a) is permitted.

## U-139 — source-led category identity resolution — 31 December 2026

The current s 5B text permits a more precise decomposition than the original single-provider cost fixture:

1. **s 5B(9)(a) / s 5B(10)(a):** costs for furnishing the s 5B(1)(b) particulars belong to the provider directed to furnish those particulars.
2. **s 5B(9)(b) / s 5B(10)(a):** notification costs under s 5B(7) belong to the electronic communications service provider that furnished the s 5B(1)(b) information: subsection (7) expressly measures the provider's duty from its furnishing of that information. This is the same provider relationship, but the respondent notification is a distinct statutory event and must not be collapsed into the original furnishing event.
3. **s 5B(9)(c) / s 5B(10)(a):** removal/disablement costs belong to the provider subject to the s 5B(6)(a) removal order. The removal-order target may be a provider used to host or disclose the communication; the hosting provider can differ from the disclosure provider. Therefore this category must be linked to the removal-order provider and removal-order/communication identity, and must not be forced onto the s 5B(1)(b) directed provider.

The current model's single `costProviderIdentity` and `costCommunicationIdentity` are insufficient for the complete statutory category set. It also treats the tariff category set as a blanket list rather than recording which category-specific costs were actually incurred. The next implementation must represent category-specific incurred-cost events, retain the statutory complainant liability, bind (a) and (b) to the directed provider with distinct event identities, bind (c) to the removal-order provider/order/communication, and test omitted, mismatched and non-incurred categories. Do not infer that all three cost categories are necessarily incurred in every case.

**Disposition:** source interpretation narrowed; U-139 remains open pending typed category-event implementation, positive/negative/boundary regressions, full-core composition and exact-head CI.


## U-139 — category-event implementation continuation (31 December 2026)

The cost-liability record has been split into distinct s 5B(9) categories with separate incurred flags and event identities. The s 5B(7) category consumes the typed respondent-notification record and requires the information-provider identity to match the provider directed under s 5B(1)(b). The s 5B(6)(a) category consumes the typed removal-order target and binds its provider, removal-order identity and communication. The finite tariff-category list now has an exact-membership relationship to the incurred categories; it no longer requires all three categories to have been incurred.

The first positive regression currently exercises furnishing costs only. No-cost and phantom-category regressions are present. **Still open:** positive and negative notification/removal cost fixtures; the removal-only branch must not be made dependent on a s 5B(1)(b) direction unless the Act supports that dependency; and the complainant identity must be bound through the protection-order record for removal costs. Exact-head full CI for the current refactor is pending at [53045931519](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/53045931519). Do not close U-139 until those conditions and tests pass.


## U-139 — regression expansion and conditional direction correction (31 December 2026)

The predicate now requires a qualifying s 5B(1)(b) direction only when furnishing or respondent-notification costs are incurred. Removal-only costs do not inherit that precondition. The s 5B(6)(a) target now carries the protection-order complainant identity, and the removal-cost event binds that identity together with the removal order, provider and communication. The category list exactly tracks incurred categories.

Added regressions: positive furnishing-only, notification-only, removal-only (host provider distinct from the directed provider), and combined furnishing/notification with distinct event IDs; negative no-cost, phantom category, wrong notification provider/direction, duplicate event ID, wrong removal complainant/provider/order/communication. The current exact-head workflow [53047132390](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/53047132390) is queued for `bf5a7136f95cc6ed08b51aacedbd93262c0122dd`. **Verification pending; do not close U-139 until it passes.**


## 31 December 2026 — latest U-139 proof-integration checkpoint

The current implementation factors the s 5B(1)(b)/s 5B(7) direction context into a separate predicate so it is required only when those cost categories are incurred. The s 5B(6)(a) removal-only branch instead binds the complainant identity carried by the protection-order target, the removal order, provider and communication. Positive/negative regressions cover furnishing-only, notification-only, removal-only with a distinct hosting provider, combined furnishing/notification with separate event identities, duplicate event identity, category exactness, and mismatched provider/direction/complainant/order/communication.

Latest code head: `64cf91cf60b0aee615b0849e524b8179b1965d6b`. Exact-head workflow [53047435029](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/53047435029) is still in progress at the time of this update; do not treat the model as verified until the full inventory completes successfully. The next acceptance gate is full CI, followed by the outstanding source/semantic review, nested-unit reconciliation and reverse traceability. Batch 4 AR-031–040 remains open; Batch 5 AR-041–050 remains unstarted.


## 31 December 2026 — latest U-139 verification state

The category-specific cost implementation now uses a factored direction-context predicate. The s 5B(1)(b) direction gateway applies conditionally to furnishing and respondent-notification costs; removal-only costs are tied instead to the s 5B(6)(a) target and its protection-order complainant, removal-order, provider and communication identities. Separate incurred flags and event identities remain in force, and the tariff-category list must match the events actually incurred. Regressions cover the three individual categories, combined furnishing/notification, duplicate event identity, category exactness and provider/direction/complainant/order/communication mismatches.

Latest code head: `6f8e389c203053b78d67155487f6f8e270f46725`. Exact-head full CI [53047953665](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/53047953665) has completed the Lean build and is still executing the model inventory at the time of this note. U-139 is not verification-accepted until the inventory and full workflow pass. Batch 4 AR-031–040 remains open; Batch 5 AR-041–050 remains unstarted. Source/nested-unit/reverse-traceability review remains an acceptance gate.


## U-139 — category-specific cost model CLOSED; exact-head CI passed (1 January 2027)

The s 5B(9)–(10)(a) cost model is now category-specific and composed into the active DVA core. It represents separate incurred-cost events for (a) furnishing s 5B(1)(b) particulars, (b) s 5B(7) respondent notification, and (c) s 5B(6)(a) removal/disablement. Categories (a) and (b) are bound to the s 5B(1)(b) directed provider and direction, but retain distinct event identities. Category (c) is bound independently to the provider actually targeted by the removal order, the complainant identity carried by the protection-order target, and the removal-order/communication identities; it does not inherit an unnecessary s 5B(1)(b) direction precondition. The tariff-category membership is exact against costs actually incurred, and the complainant-liability requirement is retained. No paragraph (a) court-otherwise exception is introduced.

Positive and negative regressions cover furnishing-only, notification-only, removal-only with a hosting provider distinct from the disclosure provider, combined furnishing/notification, event identity collisions, phantom categories, no-cost cases, and wrong provider/direction/complainant/order/communication identities. Exact-head full CI **passed all gates** at code head `b252b8082901753f5733cf41b9065a567cf21f23`: [workflow https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/53053096003]. The DVA-only import boundary, whitespace check, proof-hole scan, pinned Lean/Lake resolution, complete Lean formalisation build and executable model inventory all succeeded.

**Disposition:** U-139 implementation and executable verification are closed. AR-037's remaining acceptance work is source/version/nested-unit review and reverse traceability; this does not invalidate the verified implementation. Batch 4 AR-031–040 remains **IN PROGRESS** until the complete nested-unit source/semantic/reverse-traceability review is accepted. Batch 5 AR-041–050 has not started and remains gated behind Batch 4 acceptance.


## Batch 4 AR-031–AR-040 acceptance — 1 January 2027

The 69-unit nested-source review is complete: 64 s 5B source-register rows (including the component heading) plus five s 5C(1)–(2) rows. Each canonical source-unit ID is mapped to active core model modules and theorem/regression evidence in `source/b2-ar031-ar040-nested-unit-review-2027-01-01.md`. All modules are reachable in the active core import graph; `Section5BDirectedParticulars` is transitively imported by `Section5BProviderDuties`. The 720/720 whole-Act source-path mapping remains distinct from full semantic acceptance.

**Batch 4 AR-031–AR-040 is accepted** for source-unit mapping, semantic model coverage and reverse traceability. U-139 is closed for implementation and executable verification. The exact-head full CI passes are [53053096003](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/53053096003) and the subsequent documentation head [53053381715](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/53053381715). Batch 5 AR-041–AR-050 is now the active batch; whole-Act final review gates remain open.


## U-141 — s 6A(3) directive-subject coverage CLOSED (1 January 2027)

**Issue:** The DVA-only model represented “directives issued as required by s 6A(3)” as one opaque proposition. That did not structurally prove coverage of the ten enacted subjects or distinguish paragraph (h) secure retention/subsequent production from paragraph (i) document capture.

**Correction:** `DVASection6ADirectiveSubject` now enumerates all ten s 6A(3)(a)–(j) subjects, including the full “persons or categories or class of persons” access subject. `DVASection6ARequiredDirectiveSubjects` fixes the statutory inventory. `DVASection6ADirectiveCoverageComplete` requires every subject and a duplicate-free list. `DVASection6ADirectivesCompliant` composes that coverage with actual issuance and both consultation requirements. Added a theorem exposing all ten required subjects and positive/negative regressions for complete coverage, missing capture, missing retention and duplicate subjects.

**Verification:** exact-head full CI passed at `544cd69e126b3f653aa3c720dcae4b5a746c1982`: [workflow https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/53055025068]. The complete Lean build and executable model inventory passed. **Disposition: CLOSED** for implementation and executable verification. s 6A commencement remains unresolved under Act 14/2021 s 28(1); this closure does not assert appointment, issued operational directives or a deployed repository.


## Batch 5 — AR-041–AR-050 ACCEPTED (1 January 2027)

The 82-unit nested source review is complete with active-core module and theorem/regression evidence, source/version reconciliation and reverse traceability: `source/b2-ar041-ar050-nested-unit-review-2027-01-01.md`. U-141 is closed after typed ten-subject s 6A(3) directive coverage and exact-head full CI at `ffe3859e213b823b08725728320383af0891ca01` ([workflow [53055456150](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/53055456150)]). s 6A commencement remains an explicit hold; no administrator appointment, issued directive or operational repository is inferred.

**Next active batch:** AR-051–AR-060, s 7(3)–(7), s 8(1)–(6), s 9(1)–(3); 49 nested source-register rows. PI: `docs/PROGRAM_INCREMENT_BATCH_6_AR051_AR060.md`.


## U-141 final verification and Batch 5 acceptance — 1 January 2027

U-141 is closed. The ten s 6A(3)(a)–(j) directive subjects are explicit constructors; the required list length is proved to be ten; compliance requires every subject and no duplicates; paragraph (h) secure retention/subsequent production is distinct from paragraph (i) document capture. Regressions cover complete coverage, missing capture, missing retention, missing authorised-access persons/categories/classes, missing the paragraph (j) catch-all and duplicate subjects. The full DVA-only core build and executable model inventory passed at code head `ffe3859e213b823b08725728320383af0891ca01`: [workflow https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/53055456150].

**Batch 5 AR-041–AR-050 is accepted** for its 82-unit source/model/test mapping, semantic boundaries and reverse traceability. This acceptance retains the s 28(1) commencement holds, the external s 9/51A/51C cross-reference boundaries and s 6(7)'s cross-reference inputs; it does not assert s 6A commencement, an administrator appointment or an operational repository.


## U-142 — s 7(6) child-contact respondent/protection-order identity link (1 January 2027)

**Finding:** The s 7(6) child-contact predicate required a DVA-qualified court, a child, a best-interests finding, and equality between the respondent identity and a duplicate contact-decision identity. It did not bind that respondent to the respondent named by the same protection-order context, nor bind the power to a defined protection-order identity. This allowed a structurally valid child-contact condition to be associated with a different respondent/order context.

**Correction:** `DVASection7ChildContactPowerFacts` now carries a typed `DVASection1ProtectionOrderFacts`, its order identity, and the protection-order respondent identity. The predicate binds the same order, requires the general s 7 use-context (not the s 6-only context), validates the section 1 protection-order definition, and binds the contact respondent to the order respondent. Added a theorem and negative regressions for mismatched order identity, mismatched respondent identity and an invalid s 6-only definition context. Existing positive/negative child-age, best-interests and contact-condition branches remain.

**Verification:** code commit `2c059317e620668a8b2de32b67f673c117852b89`; exact-head full CI is pending at the time of this entry. Do not close U-142 or re-accept AR-050 until the DVA-only boundary, full Lean build and executable model inventory pass.

**Disposition:** implementation submitted; verification pending. This reopens AR-050 only. The other Batch 5 source-unit mappings and U-141 remain accepted.


## U-142 verification follow-through

The first exact-head CI for U-142 failed in the executable model inventory after the formalisation build passed. The failure was limited to Section7ChildSafeguards proof projections and two fixtures that used a modified court record and had not received the new protection-order fields. Corrected the projections and completed those fixtures in code commit `2e173585bc8b51dff1f2e8fd7a9d2e540a929989`. The replacement exact-head workflow is running; U-142 and AR-050 remain open until it passes.


## U-143 — s 9(1) domestic-relationship target identity (1 January 2027)

**Finding:** The s 9(1)(a) threat-target and s 9(1)(b) best-interests subject models represented a person in the domestic relationship with an unconstrained proposition. The facts already carried the complainant identity, but the model allowed a different person identity to satisfy this category without the DVA section 1 relationship link. Under the section 1 definition, the domestic relationship is between the complainant and respondent; the "person in the domestic relationship" category therefore must bind to the complainant identity, while the respondent-self and related-person categories remain distinct.

**Correction:** Removed the opaque `targetIsPersonInDomesticRelationship` and `subjectIsPersonInDomesticRelationship` propositions. Both categories now require target/subject identity to equal the complainant identity. Updated the positive cases and added explicit negative mismatch and positive same-person regressions for both s 9(1)(a) and (b). The separate "other person" and related-person routes remain intact; the "whether or not by means of such weapon" rule remains unchanged.

**Verification:** code commit `b69ddcca64507598df7409255f1b02159cb3a0e4`; exact-head full CI pending. U-143 and AR-059 remain open until the DVA-only boundary, Lean build and executable model inventory pass.


## U-142 core-composition correction — 1 January 2027

The module-level s 7(6) implementation and its local regressions compile, but the first full-core integration run exposed a stale projection in `DomesticViolenceActCore.lean`. Updated the core theorem to expose the new protection-order identity, section 1 qualification/use-context and same-respondent constraints rather than projecting only the pre-U-142 fields. Code commit `0c8fab25f2a73052eeecb82feaf00c6e41fbf165`; exact-head full CI pending.


## U-142 closure — s 7(6) protection-order respondent identity (1 January 2027)

The typed protection-order context, same-order and same-respondent constraints, and negative mismatched-order/respondent/use-context regressions are complete. The active-core aggregate theorem was updated to expose the new link. Exact-head full CI passed at `0c8fab25f2a73052eeecb82feaf00c6e41fbf165` ([53056942230](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/53056942230)). **U-142 CLOSED** for implementation and executable verification; AR-050 is re-accepted. Commencement and independent legal-review holds are unchanged.

## U-143 closure — s 9(1) domestic-relationship identity (1 January 2027)

The opaque relationship-category booleans have been removed. Both the s 9(1)(a) threat-target and s 9(1)(b) best-interests subject categories now bind to the complainant identity under the section 1 domestic-relationship definition. Positive/negative same-person and mismatch regressions pass. Exact-head full CI passed at `0c8fab25f2a73052eeecb82feaf00c6e41fbf165` ([53056942230](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/53056942230)). **U-143 CLOSED** for implementation and executable verification; AR-059 remains open only for the wider Batch 6 source/semantic/reverse-traceability acceptance.


## U-144 — s 9(3) returned/forfeited weapon state conflict (1 January 2027)

**Finding:** `DVASection9ParagraphBWeaponCustodyCompliant` allowed `weaponReturned = True` and `forfeitureOrderIssued = True` in the same state, despite forfeiture being an order against a weapon still available for forfeiture to the State. The existing positive forfeiture fixtures inherited a returned-weapon fixture, masking this lifecycle inconsistency.

**Correction:** A forfeiture order now requires `¬ weaponReturned`. The three positive forfeiture fixtures explicitly represent a weapon not yet returned, and a negative regression supplies an otherwise valid court forfeiture order and statutory ground while marking the weapon as already returned.

**Verification:** code commit `e6029f08987ee5509ae728d74ef838c542167b9f`; exact-head full CI pending. U-144 and AR-060 remain open until executable verification passes.


## U-144 closure — s 9(3) return/forfeiture lifecycle (1 January 2027)

The forfeiture branch now requires `¬ weaponReturned`. The three positive forfeiture fixtures explicitly use a not-yet-returned weapon, and a negative regression rejects a returned weapon with an otherwise valid forfeiture order and ground. Exact-head full CI passed at code head `e6029f08987ee5509ae728d74ef838c542167b9f` ([53057417927](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/53057417927)). **U-144 CLOSED** for implementation and executable verification. AR-060 remains open only for Batch 6's wider source/semantic/reverse-traceability acceptance.


## U-145 — nested-source register / locator crosswalk reconciliation for AR-061–AR-070 (1 January 2027)

**Finding:** The 693-row nested-source register currently has section component roots for s 10, s 13 and most of s 11/s 12, while the 720-row locator ledger and the 29 December candidate crosswalk enumerate the detailed statutory paths. The crosswalk's accepted-path table contains 9 s 10 rows, 16 s 11 rows, 8 s 12 rows and 8 s 13 rows (41 paths); the nested register has only the component roots plus the separately recorded s 11(1)(a) proviso and s 12(1) conclusion. The crosswalk section heading says "42 additional units" for sections 10–14, but its table contains 43 rows (s 10: 9; s 11: 16; s 12: 8; s 13: 8; s 14: 2). This is an apparent register/schema/count discrepancy, not evidence that the Gazette source paths are unaccepted.

**Required resolution:** Reconcile source snapshot IDs, canonical statutory IDs, nested-register IDs, locator-ledger rows and B1–B2 ActRule attachments. Determine which units should be added to the nested register, which are represented through an intentional grouped/parent unit, and whether the "42" heading should be corrected. Do not claim one-to-one nested-register coverage until the per-unit join is demonstrated. Batch 7 AR-061–AR-070 includes 47 candidate statutory paths: six s 9(4) rows plus the 41 s 10–13 paths.

**Disposition:** Open; Batch 7 work package. No existing source-path acceptance is withdrawn pending reconciliation.


## Batch 6 acceptance and U-145 open

Batch 6 AR-051–AR-060 is accepted across 56 source units at exact-head full CI `65ea40cbb9c324a7a7bb36af7b6fe43a0b62a1f5` ([53058619786](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/53058619786)). U-142, U-143 and U-144 are closed for implementation and executable verification. U-145 is open as a separate structural reconciliation task for the detailed s 10–13 locator paths, the 693-row nested register and the 93-row B1–B2 ActRule join; do not treat 720/720 source-path acceptance as closure of this join.


## U-145 closure — schema-aware nested-register reconciliation (1 January 2027)

The apparent s 10–13 omission was a parsing error: the 693-row nested register contains both hierarchy-schema and source/version-schema tables. A schema-aware comparison confirms 47/47 Batch 7 destination IDs are unique and present in the nested register, and 47/47 locator source IDs are present in the 720-row ledger. The s 10–14 crosswalk's 43 rows consist of 42 statutory units plus the s 14 component heading, reconciling its "42 additional units" label. **U-145 CLOSED.** The 676-row B1–B2 processing-subset provenance remains a separate open task.


## U-146 — s 13(2) means-test correction — CLOSED; EXACT-HEAD CI VERIFIED (1 January 2027)

**Source correction:** The first U-146 interpretation incorrectly treated the retained s 13(2) as lacking a means test and introduced an unsupported court-appropriateness/court-qualification gate. The controlling consolidated Act text expressly requires State financial assistance for a complainant or respondent who does not have the means to pay fees of any service under the Act.

**Corrected model:** Scheme coverage is explicit for both statutory party classes lacking means. An individual fee route requires service under the Act, a payable fee and lack of means, and binds the beneficiary to the DVA-defined complainant or respondent. The model remains a representation of the mandatory regulation-making duty and statutory eligibility conditions; it does not invent a court determination, a self-executing payment order or a means-assessment procedure.

**Verification:** exact-head full CI passed at `e490629da79882bdfac6d668d0650d6b7c83ae5c`: [workflow 53102778196](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/53102778196). U-146 is closed for implementation and executable verification. Detailed s 19 regulations and evidential standards for lack of means remain outside the admitted source scope.

## U-146 source correction — s 13(2) means test (1 January 2027)

**Supersedes the preceding U-146 interpretation.** The controlling consolidated Act text expressly requires regulations under s 19 to provide State financial assistance to a complainant or respondent who does not have the means to pay fees of any service under the Act. The retained-text collation and B1 source reconciliation already record this means test. The earlier U-146 assertion that s 13(2) did not define a means criterion, and its court-determined-appropriateness/DVA-court gate, were source-inaccurate.

**Correction:** Removed the invented court-appropriateness and court-qualification gates. The scheme explicitly covers both statutory party classes who lack means. Individual fee facts require an Act service, payable fee and lack of means, and bind the beneficiary identity to the DVA-defined complainant or respondent. This remains a model of the mandatory regulation-making duty and statutory eligibility conditions, not a self-executing judicial payment order or an invented means-assessment procedure. The exact evidential test for lack of means and detailed regulations remain outside the admitted source scope. Positive/negative party-class, wrong-beneficiary-identity and no-means boundary regressions added.

**Implementation:** `cf2b363d78a2d86c85e515973f20027af410ff6b`, `f552a142d2d93271302d35fee54f83665ac4c186`, `9f50c73d6c65b335856c7bf6306b823556a8a1c7`. Exact-head full CI pending; U-146 remains open until build and executable inventory pass.


## U-146 closure — exact-head verification (1 January 2027)

The source-corrected means-based s 13(2) model passed all CI gates at `e490629da79882bdfac6d668d0650d6b7c83ae5c`: [workflow 53102778196](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/53102778196). Pinned Lean toolchain, whitespace, proof-hole/admitted-proof scan, Lake resolution, full formalisation build and executable model inventory all succeeded. U-146 is closed for implementation and executable verification. The legal meaning/evidence of lacking means and the detailed s 19 regulations remain outside the admitted source scope; no payment entitlement or means-assessment procedure is inferred.


## U-147 — s 15(2) same final-order/court identity — CLOSED; EXACT-HEAD CI VERIFIED (1 January 2027)

**Finding:** The mandatory s 15(2) cost-order predicate required a final s 6 order and the same respondent, but did not bind the costs order to the identity of the triggering final protection order or the court that issued it. This left the “where a final protection order is issued” duty open to a cost order associated with a different order/court.

**Correction:** `DVASection15MandatoryCostsFacts` now carries the final protection-order identity and court identity, plus the corresponding costs-order identities. When the s 6 final-order trigger applies, the predicate requires the costs order to bind to the same final order and court, the same respondent and all four enacted cost categories. Added projection theorem and negative regressions for mismatched final-order and court identities. The literal s 15(2)(c)–(d) cross-references to s 5B(6) and (7) remain unchanged under U-076.

**Verification:** implementation commits `aa9c35186b34e6a6f82899c620f796d71847e979`, `a11522c1532874fa22fb5daa6a56db60df7411b7`, `9cbda53b47cac8a95d924bfa4d8be3d0b22f8167`. Exact-head CI pending.

## U-148 — s 17(1)(a) typed order/term/breach identity — CLOSED; EXACT-HEAD CI VERIFIED (1 January 2027)

**Finding:** The paragraph (a) offence input was a bare `section7ContraventionEstablished` proposition. It did not expose which s 7 order and term were imposed, whether the term remained operative, or whether the breach concerned the same order, term and respondent.

**Correction:** Replaced the bare proposition with `DVASection17ParagraphAContraventionFacts`, enumerating prohibition/condition/obligation/order term kinds and binding the actual breach to the same s 7 order, term and respondent. The predicate requires an issued s 7 order, a term imposed in that order, current operativeness and an actual breach. Added negative regressions for wrong order, term, term kind, respondent, non-operative term, missing order, missing term and no breach. The projection is exposed in the active core.

**Verification:** implementation commits `55f07151f782625a11027429740cf5dbfec96321`, `9a30d53aff2c29ce23430e11ae9240af5b14a037`, `87fe6385828590f36e9bb5c257a4f17b7f57bf1a`, `44bdc821fb9a1f0e626b6a15c5e9dbe05799a3cd`. Exact-head CI pending.

## U-149 — s 17(1)(d) typed affidavit/declaration/application/declarant identity — CLOSED; EXACT-HEAD CI VERIFIED (1 January 2027)

**Finding:** The paragraph (d) facts previously used two unlinked booleans for an s 8(4)(a) affidavit or Act-related declaration, plus materiality and wilfulness. They did not bind the false statement to the same document or declarant, nor bind a declaration to the application it purported to concern.

**Correction:** The current paragraph (d) model now uses a typed affidavit/declaration route. It binds the statement to the same document and declarant; the declaration route binds the declaration to the same application identity and requires an application contemplated in the Act. Material falsity and wilfulness remain cumulative. Added identity and route-boundary regressions and an active-core projection.

**Verification:** implementation commits `11c28c2b4b2f6c940292851d70105787d9cf0463`, `da1f0fd672db5334ef7418cac46b23a87065fb9d`. Exact-head CI pending.


## U-147/U-148/U-149 closure — exact-head verification (1 January 2027)

All three Batch 8 corrections passed full CI at code head `18f37e9f8b9835324a815ba667d73be8e3d69380`: [workflow 53104451043](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/53104451043). The DVA-only import boundary, whitespace check, proof-hole scan, pinned Lean/Lake resolution, full formalisation build and executable model inventory all succeeded. U-147, U-148 and U-149 are closed for implementation and executable verification.


## U-150 — s 19 financial/legal-aid recipient coverage was incomplete — CLOSED; EXACT-HEAD CI VERIFIED (1 January 2027)

**Finding:** The s 19(1)(b)(i) scheme model used one boolean for financial assistance to a complainant or respondent, so it did not prove coverage of both statutory party classes. The s 19(1)(c) legal-aid model required only one covered recipient and embedded complainant evidence, leaving respondent, disability, older-person and child coverage unproved.

**Correction:** Split the means-based financial-assistance requirements into separate complainant and respondent routes and require both when the subject is selected. Legal-aid scheme compliance now requires all five enacted recipient classes: complainant, respondent, person with a disability, older person and child. Individual recipient predicates bind complainants and respondents to the DVA definitions, children to the DVA child definition, disability to the DVA disability definition, and older-person qualification to an identity-bound but externally opaque definition. Legal Aid South Africa consultation, appropriate-case limitation and assistance with a protection-order application remain required. Added positive/negative tests for both financial-assistance classes, all-five coverage, each identity route and the regulation integration.

**Verification:** exact-head full CI passed at `582ddd4c2592e860bfd93714a8d23f3f6e0dbf90`: [workflow 53105810499](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/53105810499). U-150 is closed for implementation and executable verification.


## U-151 — s 18(1) narrow-reading authorisation identity — CLOSED; EXACT-HEAD CI VERIFIED (1 January 2027)

The narrow s 18(1) reading previously accepted bare `DVASection18AuthorisationFacts`, leaving the authorising person unbound to the DPP or the senior member designated in writing by that DPP. It now consumes `DVASection18AuthorisationIdentityLink` and requires `DVASection18AuthorisationIdentityLinkedValid`, just as the broad reading does. Added positive/negative regressions for both DPP and designated senior-member routes and an active-core projection. U-096 remains open only as to which scope reading is correct; no interpretation is selected. Exact-head full CI passed at `08a704e2b9db985e949d18f26385493cdf276be4`: [workflow 53107011196](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/53107011196).

## U-152 — s 19A assent deadline and month-end report precision — CLOSED; EXACT-HEAD CI VERIFIED (1 January 2027)

The model conflated s 19A's publication/commencement date (28 January 2022) with the Act's assent date (25 January 2022). The 12-month submission deadline is now 25 January 2023. The failure report is due before the end of February 2023; 28 February remains only a calendar boundary marker, with a separate `failureReportBeforeMonthEnd` proposition required. Added 25/26 January submission boundary tests and a negative month-end timing test. s 19A was inserted by Act 14 s 26 and commenced on publication under s 28(2), not the general s 28(1) proclamation rule. Exact-head full CI passed at `08a704e2b9db985e949d18f26385493cdf276be4`: [workflow 53107011196](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/53107011196).


## Historical 676-row B1–B2 input provenance — CLOSED (1 January 2027)

The earlier open item concerned reconstruction of the historical 676-row generator input. `source/b1-b2-676-row-generator-input-manifest-2026-12-29.md` now enumerates the 676 IDs against the exact 686-row source-register snapshot and the documented extraction-category rule. It separately reconciles the 93/93 ActRule join, the current 693-row nested-register output relation, the supplemental s 14/s 16 operative units, and the 217 historical input IDs not attached to an AR anchor. The separate row-level output manifest reproduces the 693-node relation. This closes historical input membership and provenance only; it does not assert that un-attached units are legally irrelevant or that all 93 AR rows/693 units are semantically accepted.

**Verification boundary:** documentary reproducibility is established by the enumerated source manifests. Whole-Act semantic and independent legal review remain open.


## U-153 — s 18(5)(c) and (d) reporting frequency — CLOSED; EXACT-HEAD CI VERIFIED (1 January 2027)

The previous model required an interval of exactly six months, incorrectly excluding more frequent reports despite the enacted phrase “at least once every six months”. Both Secretariat and National Commissioner report predicates now require a positive interval no greater than six months. Positive regressions accept three- and six-month intervals; negative regressions reject zero and seven months. The core theorem names/projections express the maximum-interval rule. The Batch 9 matrix also corrects the s 18(2), s 18A and s 18B module/predicate mappings. U-153 is closed at exact-head full CI `141114191423a48bf79f04cd795aa38609fac90c` ([workflow](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/53108655703)).

## U-154 — s 22 commencement did not bind presidential fixing and Gazette publication to the same proclamation — CLOSED; EXACT-HEAD CI VERIFIED (1 January 2027)

The prior s 22 facts used separate booleans for presidential fixing and Gazette publication, permitting facts from different proclamations to be combined. Added `proclamationIdentity` and `publishedProclamationIdentity`; commencement now requires identity equality, presidential fixing, Gazette publication and a recorded date. The commencement-date projection returns no date where the proclamation identities differ. Added a negative mismatched-proclamation regression. U-154 is closed at exact-head full CI `141114191423a48bf79f04cd795aa38609fac90c` ([workflow](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/53108655703)).


## U-153 — s 18(5)(c)/(d) reporting cadence was over-constrained — CLOSED; EXACT-HEAD CI VERIFIED (1 January 2027)

**Finding:** Both report predicates required `reportingIntervalMonths = 6`, incorrectly rejecting more frequent reports despite the statutory requirement to report “at least once every six months”.

**Correction:** Secretariat and National Commissioner reporting now require a positive interval no greater than six months. The model accepts three- and six-month intervals and rejects zero- and seven-month intervals. The core theorem names and projections now express the maximum-interval rule. Added negative regressions for all other s 18B(1) issuance conjuncts and active-core projections for all four s 18B subsections; s 18A gained operative/publication negative regressions.

**Verification:** exact-head full CI passed at `141114191423a48bf79f04cd795aa38609fac90c`: [workflow 53108655703](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/53108655703). Batch 9 AR-081–AR-090 remains accepted for its 62-unit source/model/test/reverse-traceability scope.


## U-155 — s 3A typed domestic-violence evidence was not bound to the reported incident — CLOSED (1 January 2027)

The s 3A gateway already required the report incident and alleged-offence incident to match the incident under investigation, and required typed DVA s 1 domestic-violence facts. It did not bind that typed evidence record to the same incident identity. Added `domesticViolenceIncidentIdentity` to `DVASection3AEntryGatewayFacts`; the gateway now requires it to equal `incidentIdentity`. Added an exposing theorem, a negative mismatched-incident regression and an active-core projection. Exact-head full CI passed at code head `29ee5bc159d687514992fcd088ba8eae8f27a028` ([workflow](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/53110222352)), including the full Lean build and executable model inventory. U-155 is closed.

## U-156 — incident/report/suspicion uses of “domestic violence” — CLOSED BY SOURCE-BASED PROCEDURAL-STAGE DISPOSITION (1 January 2027)

The source-first scan records 46 current-text occurrences in the operative section 1–18B range. The s 1 typed umbrella is consumed by complainant/respondent qualification, s 1(2)(c), and the s 5(2)/s 6 interim/final order gateways. U-155 binds s 3A's typed evidence to the reported incident.

Provision-specific disposition:
- **s 2:** the assistance duty uses the incident-scene/as-soon-as-possible/reported-incident trigger and a DVA-qualified complainant. The Act does not require the act establishing complainant status to be the same act as every later assistance incident; no unsupported same-act identity is added.
- **s 2A:** the functionary's evaluated reasonable-grounds belief/suspicion about domestic violence against a protected person is the trigger. Report, reporter and protected-person identity remain linked; final proof of the underlying act is not required.
- **s 2B:** knowledge, belief and reasonable suspicion that a protected person is or has been subjected to domestic violence are separately represented. Adult-reporter and reporting-duty conditions remain distinct; no final adjudication is imported.
- **s 3:** the model requires a domestic-violence incident, an act contemplated in s 1, reasonable suspicion and (for mandatory arrest) the offence/violence element. The suspected act is identity-bound to the officer/respondent assessment.
- **s 3A:** typed s 1 domestic-violence facts are bound to the same reported/alleged-offence incident by U-155.
- **s 17(2) and (4):** the offence routes consume the specific s 5A(3) witness and s 2B(4) reporting offences; they are not generic free-standing domestic-violence offences.

**Disposition: CLOSED.** The DVA uses different thresholds at incident assistance, reporting, arrest, residence-entry and adjudicated protection-order stages. The models preserve those distinctions; no additional typed-act proof condition or final-order/criminal-conviction threshold is added where the text does not require it.

## U-157 — source-ledger and section 1 traceability reconciliation — PARTIALLY CLOSED (1 January 2027)

**Closed sub-gates:** 720/720 locator paths map uniquely: 693 to the nested register and 27 to the Preamble/Schedule register; zero unmatched locator paths or destination/canonical-ID collisions are reported by the existing crosswalk. The 693-to-AR output relation is reproduced as 483 attached, 22 multiply attached and 210 unattached; the latter are 26 structural component roots and 184 section 1 definition nodes. The 185-node section 1 matrix maps the component and all 184 definition nodes, with all 52 A5 definition parents cross-referenced. All 88 modules referenced by the matrix exist and are active-core imported. Batch 14 and Batch 10 map the 18 front-matter and nine Schedule units respectively. Exact-head full CI passed at `2930621000a5ae708a8dfe12ed1b10a6c4043e5e` ([53112271359](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/53112271359)).

**Still open under U-157:** full cross-section semantic-vacuity and identity/source-version integrity review; source-to-predicate/test review beyond the accepted AR batches and section 1; A1 retained-text/current-source/effective-interval reconciliation; U-083/U-096 independent legal interpretation; commencement holds; independent South African legal review. Do not convert the structural ledger reconciliation into a claim of substantive legal completeness.


## U-158 — s 8(1)–(2) warrant lifecycle composition — CLOSED; EXACT-HEAD CI VERIFIED (1 January 2027)

The module contained `DVASection8WarrantLifecycleCompliant`, whose purpose was to bind the s 8(1) authorisation and s 8(2) duration models to the same protection order and, when issued, the same warrant. The predicate had no regression examples and no active-core projection; the component predicates' separate tests did not establish the composition. Added a positive composed fixture, negative regressions for mismatched protection-order and warrant identities, an exposing theorem, and `act_only_core_s8_1_2_warrant_lifecycle_uses_same_order_and_warrant` in `DomesticViolenceActCore.lean`. Exact-head full CI is pending at `048e2539364019e5c95a075045ef044a963b42e3`; closure is conditional on success. This is a verification/traceability correction, not a change to the statutory rule.


**U-158 disposition: CLOSED.** Exact-head full CI passed at `048e2539364019e5c95a075045ef044a963b42e3` ([workflow 53115353201](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/53115353201)), including DVA-only import boundary, proof-hole scan, pinned toolchain, full Lean build and executable model inventory. The positive and two negative composition regressions and active-core projection are verified.


## U-159 — representative application capture/submission continuity — CLOSED

The s 4(3) representative-application path is now regression-tested through s 4(7)(a) capture and s 4(7)(b) immediate clerk submission. Negative cases reject a mismatched capture clerk, application identity, supporting-affidavit capture clerk and other-prescribed-information repository. Active-core projections expose the same application, clerk, destination court, complete affidavit inventory, and same repository across every supporting affidavit and prescribed-information capture. Exact-head full CI passed at `b8a5feea22292429bfabb29484dd1eaa346e95a2` ([workflow 53116531915](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/53116531915)).

## U-160 — four unused proof arguments / vacuous theorem surface — CLOSED

Resolved the four compiler-reported unused-variable warnings without suppressing the Lean linter: s 1 route exclusion is now part of the theorem result; the tautological s 4A(12) theorem was removed; the irrelevant s 2A trigger argument and s 4A(6) empty-evidence argument were removed. Exact-head full CI passed at `b8a5feea22292429bfabb29484dd1eaa346e95a2` ([workflow 53116531915](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/53116531915)); build log: zero unused-variable warnings. The broader semantic-vacuity audit remains open under Batch 16E.


## U-161 — s 4A(5)/(6) optional-evidence proof was tautological — CLOSED (1 January 2027)

**Finding:** The previous s 4A(5) theorem accepted `f.additionalEvidence = []` and returned that same assumption. Its example repeated the same tautology. The s 4A(6) theorem named “does not require additional evidence” was only an alias for the ordinary issuance-threshold theorem; it did not prove evidence optionality.

**Correction:** The s 4A(5) model now proves that an otherwise compliant consideration remains compliant after setting the additional-evidence list to empty. This preserves all mandatory application/submission/court/promptness conjuncts and discharges the record/uniqueness conditions for the empty list. The s 4A(6) theorem now composes that preservation result with the same notice threshold and proves the issued notice remains issued under the empty-evidence variant. Both propositions are projected through the active core. No statutory condition was added or removed.

**Verification:** exact-head full CI passed at `7e83868c90521604f21b948ffc9c334c509e4daa` ([workflow 53118109794](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/53118109794)); full Lean build and executable model inventory succeeded. **Disposition: CLOSED.** Broader Batch 16E review remains open.


## U-162 — duplicate active-core import — CLOSED (1 January 2027)

The active core imported `DVAActOnly.Schedule` twice. Removed the redundant second import. A reachability audit counted 154 DVA-only Lean modules: 152 unique direct imports and two transitive dependencies (`Reporting` through `Offences`; `Section5BDirectedParticulars` through the s 5B provider/particulars compositions). All 154 modules are reachable; no DVA-only module is orphaned from the active core.

Exact-head full CI passed at `242bb06b3ff6d6fac186bf7916a258b0fbdbeea9` ([workflow 53118562160](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/53118562160)), including the full Lean build and executable model inventory. **Disposition: CLOSED** for active-core import reachability. This does not close the separate semantic-vacuity or cross-section identity audit.


## U-163 — s 17(4) penalty overstated by active model — CLOSED (1 January 2027)

**Finding:** The active DVA-only model set `DVASection17Subsection4Penalty.maximumImprisonmentMonths` to 36. The permitted current Act text, s 17(4), states “a period not exceeding three months”. This overstated the statutory maximum by a factor of twelve.

**Correction:** Changed the active penalty profile from 36 to 3 months. Replaced `dva_s17_4_penalty_thirty_six_months` with `dva_s17_4_penalty_three_months`; added `dva_s17_4_penalty_is_not_thirty_six_months`. The active core now proves the exact three-month ceiling and rejects 36 months. Fine, imprisonment and both remain permitted, as the enacted “fine or imprisonment ... or both” wording requires.

**Cross-section exposure:** Added active-core theorems for the exact identity of the s 2B(4) failure offence and s 17(4) offence, and for the adult reporter/s 2A exclusion, protected-person class, knowledge/belief/reasonable-suspicion trigger and failure to meet the report duty.

**Verification:** exact-head full CI passed at `cec9c29f467747ef32c53db4e1a1afa2a4c3338c` ([workflow 53119026526](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/53119026526)); full Lean build and executable model inventory succeeded. Executable output: `Section 17(4) imprisonment ceiling (months): 3`. **Disposition: CLOSED.**


## U-164 — initial implementation checkpoint — SUPERSEDED BY VERIFIED CLOSURE

**Finding:** `DVASection5PostRespondentServicePrescribedLinked` correctly represented the prescribed notification form/manner evidence and its event/order identity. However, `DVASection5ServiceReturnLifecycleCompliant` composed only the lower-level `DVASection5ClerkPostRespondentServiceSatisfied` predicate with return capture and forwarding facts. It did not require the separately modelled prescribed-use link. The lifecycle could therefore be accepted without proof that the s 5(7)(b) notification was in the prescribed form and manner, even though s 5(7)(b) expressly requires that.

**Correction:** Added `DVASection5ServiceReturnPrescribedLifecycleFacts` and `DVASection5ServiceReturnPrescribedLifecycleCompliant`. This composes the service-return lifecycle with `DVASection5PostRespondentServicePrescribedLinked` and requires exact equality between the prescribed-link service facts and the lifecycle's post-respondent-service facts. The existing prescribed-link predicate then binds form and manner evidence to the same notification event and interim-order identity, and service-manner evidence to the same service event and order. Added a theorem proving the three prescribed qualifications and a negative theorem rejecting an unprescribed notification. Exposed the composition through the active core as `act_only_core_s5_7_8_lifecycle_requires_prescribed_notification_and_service`.

**Code heads:** module implementation `5b44a4d035249e04382a1291e799c0497c90adfd`; active-core projection `e2ef41258311b09f256d820ca02ee3abefd24bf3`. Full exact-head CI, including executable model inventory, is pending; do not close U-164 until it passes. This is a missing composition link, not a change to the statutory rule.


## U-164 — s 5(7)(b) prescribed notification bypass in service-return lifecycle — CLOSED; EXACT-HEAD CI VERIFIED (1 January 2027)

**Finding:** The base `DVASection5ServiceReturnLifecycleCompliant` joined the clerk's post-respondent-service facts, return captures and forwarding, but did not require the separately modelled `DVASection5PostRespondentServicePrescribedLinked` record. The s 5(7)(b) complainant notification could therefore pass through the composed lifecycle without its prescribed form/manner evidence.

**Correction:** `DVASection5ServiceReturnPrescribedLifecycleCompliant` now composes the lifecycle with the prescribed-use link and requires the exact same post-respondent-service facts. The link binds notification form and manner to the same notification event and interim-order identity, and complainant-service manner to the same service event/order. Added a positive composed regression and the negative `dva_s5_7_8_lifecycle_rejects_unprescribed_notification` theorem. The active core exposes `act_only_core_s5_7_8_lifecycle_requires_prescribed_notification_and_service`.

## U-165 — s 6(5)–(6)(a) prescribed service/forwarding evidence not composed into final-order lifecycle — CLOSED; EXACT-HEAD CI VERIFIED (1 January 2027)

**Finding:** `DVASection6FinalOrderCaptureLifecycleCompliant` joined final-order service, police-station forwarding and four repository capture records, but did not require the separately modelled s 6(5) service-manner and s 6(6)(a) forwarding-manner evidence. The underlying prescribed-link predicates existed, but were not required by the composed lifecycle.

**Correction:** `DVASection6FinalOrderPrescribedCaptureLifecycleCompliant` now composes the lifecycle with both prescribed-use links and requires exact equality of each embedded service/forwarding fact record with the corresponding lifecycle record. Both evidence links are tied to the same final-order identity and their respective service/forwarding event identities. Added a positive composed regression and a negative wrong-service-event regression. The active core exposes `act_only_core_s6_5_6_lifecycle_requires_prescribed_service_and_forwarding`.

**Verification for U-164 and U-165:** exact-head full CI passed at `d35454c2cb997f5689ee0fb4c2483b29067f453c` ([workflow 53131794618](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/53131794618)), including DVA-only import boundary, proof-hole scan, pinned Lean/Lake resolution, complete Lean build and executable model inventory. Both issues are closed for implementation and executable verification. Batch 16 remains open for the other actor, order, incident chronology, statutory alternative and semantic-vacuity audits; U-083/U-096, A1/source-currency, commencement and independent legal-review gates remain open.


## U-164 — s 5(7)(b)–(c), (8)(b) prescribed notification, service and forwarding — CLOSED; FULL CI VERIFIED

**Final scope:** The s 5 service-return lifecycle now composes (i) respondent-service notification form/manner and complainant-service manner, and (ii) the separate s 5(8)(b) police-station forwarding-manner link. Both links are bound to the exact service/forwarding fact records, event identities and interim-order identity. `DVASection5ServiceReturnPrescribedLifecycleCompliant` requires the base lifecycle, both prescribed links and exact record equality. The active core exposes the conditional evidence obligations. Positive composed fixture and negative unprescribed-notification/wrong-forwarding-event theorems are present. Exact-head verification is included in the Batch 16 run below.

## U-166 — s 5(2)–(3)(c) interim order form, notification and capture — CLOSED; FULL CI VERIFIED

The base interim-order notification/capture lifecycle did not require the separately modelled prescribed order-form and notification form/manner links. `DVASection5InterimOrderPrescribedCaptureNotificationCompliant` now composes both links with the exact lifecycle order and notification facts. Added route/event identity theorems, positive composed fixture and active-core projection. The respondent service/effect path is extended separately under U-168/U-169.

## U-167 — s 5(4)(a)–(c) no-interim-order service, notice and return capture — CLOSED; FULL CI VERIFIED

The no-order service, complainant notification and return capture were separately modelled without an end-to-end identity join. `DVASection5NoOrderPrescribedReturnLifecycleCompliant` now joins the service and notification prescribed-use links with the exact notification/return-capture lifecycle, binds both links to the same application identity and separately qualifies the clerk actors. It deliberately does **not** require the same natural-person clerk across the service and notification events; the Act specifies the clerk-of-court function, not that one individual must perform every step. Added positive fixture, wrong-notification-event negative regression and active-core projection.

## U-168/U-169 — s 5(2)–(3)(a), (6) interim order service/effect and respondent identity — CLOSED; FULL CI VERIFIED

The interim-order prescribed lifecycle now composes respondent-service manner evidence and s 5(6) order-effect facts with the same order identity, issuing-court identity, respondent identity and service event. The generic directed-service facts now include `servedRespondentIdentity`; the composite rejects a service record naming a different respondent. Positive full-lifecycle fixture and negative wrong-service-event/wrong-respondent theorems are present. Active-core projection exposes prescribed service, recipient identity and the conditional effect rule.

## U-170 — s 6(1), (1A), (4) final-order form route in service/forwarding/capture lifecycle — CLOSED; FULL CI VERIFIED

The route-specific final-order prescribed-form link existed separately from the s 6(5)–(6)(a) service/forwarding/capture lifecycle. `DVASection6FinalOrderFormPrescribedCaptureLifecycleCompliant` now binds it to the same final-order identity, complainant/respondent identities and issuance status. The theorem preserves the three statutory routes (ss 6(1), 6(1A) and 6(4)) and their distinct prescribed-form evidence. Added positive route fixture, wrong-order-identity rejection theorem and active-core projection.

**Exact-head verification for U-164 through U-170:** `c5652acda7062eff3754aba1f41a9b953309297b`, [workflow 53134649128](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/53134649128) — full CI passed, including DVA-only import boundary, proof-hole scan, pinned Lean/Lake resolution, complete Lean build and executable model inventory.

## U-171 — initial interpretation checkpoint — SUPERSEDED BY VERIFIED CLOSURE

The current s 6(5) service-actor model represents `.peaceOfficerIdentifiedByCourt` and `serviceActorIdentifiedByCourt` as a boolean qualification but does not carry an identifying-court identity to compare with the court associated with the final order. Determine from the enacted wording and the existing source hierarchy whether the identifying court must be the same court that issued the final order. Do not add an equality constraint until that statutory identity is confirmed. Record either a source-backed model correction or an explicit non-identity disposition with independent review.

Batch 16 overall remains open for U-171 and the remaining actor/protected-person, order/court/proceeding, incident/document chronology, statutory alternatives/conditions/exceptions/discretion and global semantic-vacuity audits. A1 effective-interval/source-currency, U-083/U-096, commencement/external-law and independent legal-review gates remain open.


## U-171 — s 6(5) peace-officer identifying-court identity — CLOSED; FULL CI VERIFIED (1 January 2027)

**Finding:** The s 6(5) peace-officer route was represented by `serviceActorIdentifiedByCourt` alone. It did not carry the identity of the court that made the identification or compare it with the final-order court.

**Correction:** `DVASection6FinalProtectionOrderFacts`, `DVASection6FinalOrderServiceFacts` and `DVASection6FinalOrderCaptureLifecycleFacts` now carry typed court identities. For the `.peaceOfficerIdentifiedByCourt` route, `DVASection6FinalOrderServiceActorQualifies` requires the identifying-court identity to equal the service/final-order court identity. The full final-order lifecycle additionally binds the prescribed-order facts and service facts to the same court. Added a theorem exposing the equality and a negative wrong-issuing-court regression.

**Verification:** exact-head full CI passed at `cc8122bd4ddd9a5cc25de0707f9d6733709bb094` ([workflow 53135913147](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/53135913147)), including the full Lean build and executable model inventory. U-171 is closed for implementation and executable verification. This closes the specific s 6(5) court-identity question; Batch 16 remains open for the wider actor/order/chronology/alternatives/vacuity audit.


## U-172 — s 8 member-of-SAPS definition link not projected through active core — CLOSED; FULL CI VERIFIED (1 January 2027)

The s 8(4)(a) member-of-SAPS link already existed in `DVAActOnly/Section8BreachResponse.lean`, with positive, wrong-identity, unqualified-member and no-handover regressions. The active core did not expose that typed link or its member-continuity theorem. Added two core theorems exposing (i) the typed DVA section 1 member qualification and identity equality with the handover actor, and (ii) same-member continuity through the s 8(5) assessment, conditional s 8(4)(c) notice and s 8(6) charge-rights explanation. Exact-head full CI passed at `05800494dc59203712d3d77ab4cfcb0561e2d792` [53140933259](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/53140933259). The external Police Service Act qualification remains opaque; the no-handover branch remains conditional. U-172 closed for active-core reachability; Batch 16A overall remains open.


## U-174 — s 4A(7) direction member identity/core projection — CLOSED; FULL CI VERIFIED

The active core now exposes the DVA-defined SAPS member qualification, equality of the qualification evidence identity with the directed member identity, and equality of the member's commanding-officer identity with the named station commander. Added a negative member-identity mismatch theorem. Exact-head full CI passed at `f2a822623b9b4cbda22a4004a12ce63306589c51` [53141973495](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/53141973495).

## U-175 — s 18B(2)(d) scene-assistance actor routes/core projection — CLOSED; FULL CI VERIFIED

The active core now exposes both distinct s 18B(2)(d) actor alternatives: DVA-defined member of SAPS and DVA-defined peace officer. Each route retains its typed identity equality and qualification evidence. Existing positive and negative route regressions remain in `DVAActOnly/Section18BSceneAssistanceActorLink.lean`. Exact-head full CI passed at `f2a822623b9b4cbda22a4004a12ce63306589c51` [53141973495](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/53141973495).


## U-173 — s 8 unused duplicate-original identity field — CLOSED; FULL CI VERIFIED (1 January 2027)

Removed the unconsumed duplicateOriginalIdentity field. The operative duplicateRefersToNoticeIdentity relation, immediate forwarding and conditional prima facie effect remain unchanged. Exact-head full CI passed at a6c2846fc4170a988afd24ca05d0e0ec58fbbc0c [53141297876](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/53141297876). U-173 closed; global semantic-vacuity review remains open.


## U-176 — s 6(5) final-order sheriff/peace-officer qualification — CLOSED; FULL CI VERIFIED (1 January 2027)

The final-order service actor predicate previously treated the sheriff route as any non-clerk actor and the peace-officer route as a court-identification flag without typed DVA section 1 peace-officer evidence. Added identity-bearing DVA sheriff and peace-officer evidence. The sheriff route now requires `DVASection1SheriffQualifies` and exact service-actor identity; the peace-officer route requires `DVASection1PeaceOfficerQualifies`, exact service-actor identity, and the same identifying/issuing court. Added positive sheriff and peace-officer fixtures, wrong-identity and unqualified regressions, theorem extraction and active-core projections. Exact-head full CI passed at `3e6f7cb9fe53d073850d3d6838c1b889b9194d32` [53143737201](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/53143737201). U-176 closed.


## U-177 — s 6(5) actor continuity across recipient-specific service — PARTIALLY CLOSED; MODEL SUPPORTS BOTH ARRANGEMENTS; LEGAL REVIEW OPEN

**Source question:** Section 6(5)(a) requires service of the original final order on the respondent; subsection (b) requires service of the certified copy and original warrant on the complainant. The common authorised-actor phrase follows both duties. It does not unequivocally say that the same natural person must perform both recipient-specific acts.

**Correction:** The DVASection6FinalOrderServiceFacts model now supports both possibilities without choosing between them. The existing serviceActor evidence remains the respondent-side actor. An optional complainantServiceActorOverride may carry a separate complainant-side actor. When absent, the same actor is used for both acts; when present, the complainant-side actor must independently satisfy the DVA section 1 clerk, sheriff or peace-officer definition and identity binding. A peace officer on either route remains bound to the issuing/service court. The duty composes both actor-qualification predicates.

**Regression evidence:** the positive end-to-end service case uses a peace officer for respondent service and a different, DVA-qualified sheriff for complainant service. Negative evidence regressions reject a sheriff identity mismatch and a peace officer identified by a different court. The active core exposes the separate actor qualification and same-court proof.

**Verification:** exact-head full CI passed at 6bb3e1f6fcef258cacf9337467273235255afa01, [full workflow 53146809825](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/53146809825). The DVA-only import boundary, proof-hole scan, complete Lean build and executable model inventory all passed.

**Disposition:** the technical overconstraint is removed and both same-actor and separate-actor arrangements are expressible. U-177 remains open only for independent South African legal interpretation of whether the enacted common actor phrase requires identity continuity or permits separately qualified actors. No legal conclusion is inferred from CI.


## U-178 — s 5(3)(a) / s 6(5) directed-service sheriff and peace-officer core links — CLOSED; FULL CI VERIFIED

The shared directed-service model already enforced typed sheriff and peace-officer evidence and actor identity; peace officers were also bound to the directing court. The active core lacked route-specific projections for those alternatives. Added extraction and wrong-identity theorems, positive/negative route regressions, and core projections. Exact-head full CI passed at `47e8fc53ba73f450cd5e6e5ef0733f519464f55e` [53144326307](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/53144326307). U-178 closed.


## U-179 — s 4A(7) station commander is not bound to the selected servicing police station — CLOSED; FULL CI VERIFIED (1 January 2027)

**Finding:** The direction model separately required (i) that the station commander was assigned to a police station and (ii) that the police station serviced the complainant's residential area. It did not require the station commander to be assigned to that same station. A boolean could therefore pass while the commander belonged to a different station.

**Correction:** `DVASection4A7DirectionFacts` now carries `stationCommanderAssignedPoliceStationIdentity` separately from `policeStationIdentity`. `DVASection4A7DirectionCompliant` requires exact identity equality between them. Added extraction and negative mismatch theorems, then projected both through the active core:
- `dva_s4a_7_station_commander_assignment_matches_servicing_station`
- `dva_s4a_7_rejects_commander_assigned_to_different_police_station`
- `act_only_core_s4a_7_station_commander_assignment_matches_servicing_station`
- `act_only_core_s4a_7_rejects_commander_assigned_to_different_police_station`

**Source basis:** s 4A(7) empowers the station commander of the police station servicing the complainant's residential area to direct a member under that command. The new equality models that exact institutional identity link; no external SAPS station-allocation rule is imported.

**Verification:** exact-head full CI passed at `f8dd5547e459d04800d6a1576857274780108689`, [workflow 53149874740](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/53149874740), including DVA-only import boundary, proof-hole scan, full Lean build and executable model inventory. **U-179 closed** for this source-backed identity gap. Batch 16A and Batch 16 remain open for the wider actor/protected-person and cross-section integrity audits.

## U-180 — exact Arrangement, coverage and Schedule metadata inventories — CLOSED; FULL CI VERIFIED

Count-only structural checks did not prove the identity/order/content of all stored rows. Exact ordered projections now validate all 34 Arrangement number/heading pairs, all 35 Act-component/subsection-label entries, all four Schedule Act/year/title/provision records and all five Schedule provision-level targets. Exact-head full CI passed at `0da6004653f228ac86aeaac6b679613b67c6095e` ([53151424340](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/53151424340)), including executable model inventory. This closes the three identified metadata-inventory gaps only; the global Batch 16E semantic-vacuity audit remains open. Source note: `source/dva-structural-inventory-exactness-batch16e-2027-01-01.md`.

## U-185 — s 5–6 triggered event-correlation and application continuity — CLOSED; EXACT-HEAD FULL CI VERIFIED (1 January 2027)

**Scope:** s 5(7)(b)–(c), s 5(8)(b), s 6(2A), s 6(2B), s 6(6)(a), and the s 5(4)(a)–(c) no-interim-order application/service/notification lifecycle.

**Implementation:** Triggered s 5(7)(b)–(c) notification/service, s 5(8)(b) forwarding, s 6(2A) extended return-date notification, s 6(2B) new return-date notification and s 6(6)(a) final-order forwarding now require positive internal event/date/order correlation identities. The s 6(2A) alternatives remain distinct; no event-distinctness or statutory numeric-ID requirement is introduced.

The s 5(4)(a)–(c) lifecycle now binds:
- the lifecycle application identity to the underlying s 4 direct-application record;
- the prescribed service link to that same lifecycle application;
- the s 5(4)(b) notification record and its application identity to that same lifecycle application.

Positive extraction, zero-sentinel rejection and wrong-application regressions are included. The application identity field is retained as correlation metadata for the prescribed-use join; no unsupported standalone statutory numeric-identity requirement is imposed.

**Source/model record:** `source/b2-s5-s6-event-correlation-integrity-2027-01-01.md`.

**Verification:** exact-head full CI passed at `c9c49fc2addb0fc56962bd53fa5253492b771340`, workflow [53188536560](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/53188536560). DVA-only import boundary, whitespace validation, proof-hole scan, pinned Lean/Lake resolution, full Lean build and executable model inventory all passed; no Lean warnings were reported.

**Disposition:** U-185 is closed for this bounded technical integrity increment. Batch 16A–16F global acceptance, U-157 substantive assurance, U-083/U-096/U-177 legal interpretation, commencement/source holds and independent South African legal review remain separate open gates.


## U-186 — s 13 ordinary/shared-residence service-event continuity — CLOSED; FULL CI VERIFIED (1 January 2027)

**Finding:** The s 13 service and shared-residence models did not require a positive internal event-correlation token on an effected service branch, and the end-to-end composition did not force ordinary and shared-residence service to refer to the same service event.

**Correction:** Added positive event-identity requirements to the applicable s 13 service predicates, positive extraction and zero-token rejection theorems, and an end-to-end equality join binding ordinary and shared-residence service to the same event. The no-shared-residence branch remains conditional; no extra service duty or event-distinctness requirement is introduced. The active core exposes the new integrity result.

**Verification:** exact-head full CI passed at `fba2a28168e7799c39cd14cc6cc65b72e7dbe4a5`, [workflow 53190575372](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/53190575372). **U-186 closed** for this bounded technical integrity gap.

## U-187 — s 6(5) issuing court/service court continuity — CLOSED; FULL CI VERIFIED (1 January 2027)

**Finding:** The final-order lifecycle carried an issuing-court identity and service facts carried a service-court identity, but the lifecycle did not bind the two. The peace-officer identifying-court condition could therefore be locally satisfied without proving continuity to the lifecycle's issuing court.

**Correction:** The s 6 final-order capture lifecycle now requires exact equality between the issuing court and service court. Added extraction and mismatch rejection through the lifecycle and active core. The peace-officer projection composes its identifying-court/service-court equality with the lifecycle's issuing/service-court equality.

**Verification:** exact-head full CI passed at `fba2a28168e7799c39cd14cc6cc65b72e7dbe4a5`, [workflow 53190575372](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/53190575372). **U-187 closed** for this technical continuity gap.

These focused closures do not constitute global Batch 16 acceptance. The remaining whole-Act audit and external legal/source gates remain open.


## U-188 — s 9(3) disconnected weapon-mark and retention-period metadata — CLOSED; EXACT-HEAD FULL CI PASSED (1 January 2027)

**Finding:** `DVASection9ParagraphBWeaponCustodyFacts` contained `distinctiveMarkIdentity` and `retentionPeriodIdentity`. Repository-wide exact-name search found each field only at its declaration and in the positive fixture. Neither field constrained a predicate, theorem, active-core projection or downstream consumer. They were disconnected metadata and implied identity assurance the model did not provide.

**Correction:** Removed both fields and their fixture assignments. The substantive requirements remain: a distinctive identification mark is assigned to the seized weapon; the weapon remains in police custody; the court determines the retention period; and the retention-period court is the seizure-order court. No numeric identifier, uniqueness rule or additional record-keeping duty was invented.

**Source boundary:** `source/section-9-exact-gazette-collation.md` records the statutory marking and court-determined retention-period duties without prescribing numeric identities. Detailed disposition: `source/b2-s9-unused-correlation-metadata-removal-2027-01-01.md`.

**Verification:** code commit `471fddef853d64e048424b06c9ce5026da1ff7ba`; exact-head workflow [53192880015](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/53192880015) has passed the import-boundary, pinned toolchain, whitespace, proof-hole and full Lean build stages; executable model inventory passed. **U-188 is closed** for this bounded technical integrity correction.


## U-189 — s 9(4)(a) final-order notification not joined to the s 6 lifecycle — CLOSED; EXACT-HEAD FULL CI VERIFIED (1 January 2027)

**Finding:** The s 9(4)(a) notification model carried a protection-order identity and a proposition that the final order was issued under s 6, but that proposition was not joined to the actual s 6 final-order lifecycle. The s 9 notification could therefore be modelled without proving continuity to the s 6 lifecycle's final-order identity, respondent and issuing court.

**Correction:** Added `DVASection9Section6FinalOrderNotificationLifecycleFacts` and its compliance predicate. The cross-section composition requires both the existing s 6 lifecycle and s 9 notification predicates and binds (i) order identity, (ii) respondent identity, (iii) issuing-court identity, (iv) the final-order-issued trigger, and (v) the s 9 “issued under section 6” proposition. Added positive extraction and negative mismatch-rejection theorems for order, respondent and court identities. Exposed the composition through the active core.

**Source/model record:** `source/b2-s9-final-order-section6-lifecycle-join-2027-01-01.md`.

**Verification:** exact-head full CI passed at `2600fa91623faec9b3e3181c4ebe4337c2a912f5`, [workflow 53193173174](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/53193173174). The module-level run [53193153101](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/53193153101) also passed. Full Lean build and executable model inventory passed. **U-189 closed** for this bounded cross-section identity gap.

This does not close Batch 16B globally or the remaining Batch 16A/16C/16D/16E/16F audit, U-157 substantive assurance, legal/commencement holds or independent legal review.


## U-190 — s 6(6)(a) forwarding record not joined to the s 6 final-order lifecycle — CLOSED; EXACT-HEAD FULL CI PASSED (1 January 2027)

**Finding:** `DVASection6PoliceForwardingFacts.finalOrderIdentity` was consumed by the s 1 prescribed-manner evidence link, and the lifecycle separately carried its own `finalOrderIdentity`, but `DVASection6FinalOrderCaptureLifecycleCompliant` did not require the two values to match. The forwarding prescribed-use record could therefore be associated with a different final order from the order served and captured by the lifecycle.

**Correction:** The s 6 final-order capture lifecycle now requires `forwardingFacts.finalOrderIdentity = finalOrderIdentity`. Added positive extraction, negative mismatch rejection and a fixture regression that changes the forwarding record to a different order. The active core exposes the equality. The existing forwarding trigger, chosen-station, immediacy and prescribed-manner requirements are unchanged.

**Source/model record:** `source/b2-s6-forwarding-final-order-identity-join-2027-01-01.md`.

**Verification:** code commits `2e01cd808b8b5291b73a4b714510d9cffa9f580f`, `9bde64cf37fedb0e5f26f1201734e0f99161c036` and projection correction `bd50951cea807ad935a4e25e14b424abb97b80d1`. Initial attempts exposed a shifted issuing-court theorem projection; the projection was corrected. Exact-head full CI [53193943686](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/53193943686) passed all gates, including executable model inventory. **U-190 closed** for this bounded technical integrity correction.


## U-191 — s 8(1) excluded the section 6 final-order route — CLOSED; EXACT-HEAD FULL CI VERIFIED (1 January 2027)

**Finding:** Act 14/2021 s 14(a) substitutes s 8(1) to apply whenever a court issues a protection order in terms of s 5(2) or s 6. The model added a condition requiring termUsedInSection6 to be false, thereby excluding the expressly included s 6 use-context. The earlier negative regression and section 6 fixture concealed the overconstraint.

**Correction:** Removed the unsupported exclusion. The s 6 final-order fixture and s 8 breach-response fixture now use the s 6 context; the s 5 interim route remains false. Added positive tests for both routes and a negative test rejecting a section 5 interim order incorrectly marked as a section 6 use-context. The wrong-order regression was kept in the valid s 6 context. Updated the active-core theorem and historical source/crosswalk records; the prior negative section 6-context conclusion is explicitly superseded.

**Source/model record:** source/b2-s8-1-final-order-coverage-2027-01-01.md; supersession recorded in source/dva-section8-warrant-lifecycle-2026-12-28.md; decision DEC-044.

**Verification:** exact-head full CI passed at 341666ad568b3103953b86c10ae26501db194156, workflow [53195627093](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/53195627093), including DVA-only import boundary, whitespace, proof-hole scan, pinned Lean/Lake, full Lean build and executable model inventory. **U-191 closed** for this bounded s 8(1) statutory-scope correction.


## U-193 — s 8 warrant lifecycle not joined to the s 6 final-order lifecycle — CLOSED; EXACT-HEAD FULL CI VERIFIED (1 January 2027)

**Finding:** The s 8 warrant lifecycle carried protection-order and court identities independently of the s 6 final-order lifecycle. It did not prove that a section 6 warrant authorisation concerned the same final order and issuing court. When a warrant was handed to a SAPS member, the handover respondent was not joined to the s 6 respondent.

**Correction:** Added the s 6-to-s 8 final-order lifecycle composition. It requires a compliant s 6 lifecycle, compliant s 8 warrant lifecycle, an issued s 6 protection order, the same order and court identities, and the s 6 final-order source/use-context. If handover occurs, the handover order and respondent must match the s 6 lifecycle and the full s 8 breach-response predicate must hold. Added order/court mismatch rejection and conditional respondent extraction/mismatch theorems. The active core exposes the join.

**Source/model record:** source/b2-s8-s6-final-order-warrant-join-2027-01-01.md.

**Verification:** exact-head full CI passed at d30edd4d1baa33e38a8418d04df74ca559f6a086, [workflow 53196258747](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/53196258747), including the full Lean build and executable model inventory. **U-193 closed** for this bounded cross-section identity gap.


## U-194 — s 8(1) interim-order route not joined to the s 5(2) lifecycle — CLOSED; EXACT-HEAD FULL CI VERIFIED (1 January 2027)

**Finding:** The s 8(1) warrant model supports a s 5(2) interim order, but its order/court identities and any later handover respondent were not joined to the actual s 5(2) issuance, clerk-notification and capture lifecycle.

**Correction:** Added the s 5-to-s 8 lifecycle composition. It requires compliant s 5(2) issuance/notification/capture, compliant s 8 warrant lifecycle, actual s 5 order issuance, the same order and court identities, and the correct s 5 interim source/use-context. If handover occurs, the handover order and respondent must match the s 5 lifecycle and the full s 8 breach-response predicate must hold. Added order/court mismatch rejection and conditional respondent extraction/mismatch theorems. The active core exposes the join.

**Source/model record:** source/b2-s8-s5-interim-order-warrant-join-2027-01-01.md.

**Verification:** exact-head full CI passed at 8d8b43cc0e1246f89c020232815f1b99cf5f445f, [workflow 53196441514](https://github.com/zharia/legal-za-domestic-violence-act), including full Lean build and executable model inventory. **U-194 closed** for this bounded s 5(2)-to-s 8 identity gap.



## 1 January 2027 — U-195 s 9(4)(b) station-commander decision joined to s 6 final-order lifecycle — ACCEPTED

**Finding:** U-189 joined the s 9(4)(a) clerk notification to the s 6 final-order lifecycle, but the downstream s 9(4)(b) station-commander decision did not have an explicit end-to-end composition proving that its consumed notification remained tied to the same s 6 order, respondent, issuing court and final-order trigger.

**Correction:** Added `DVASection9Section6StationCommanderDecisionLifecycleFacts` and `DVASection9Section6StationCommanderDecisionLifecycleCompliant` in `DVAActOnly/Section9Section6StationCommanderJoin.lean`. The composition requires both the s 6 final-order capture lifecycle and s 9(4)(b) station-commander decision to be compliant, then binds notification order, respondent, court and trigger to the s 6 lifecycle. Added extraction and wrong-order/respondent/court rejection theorems. The active core imports the module and exposes the joined invariant. Existing station-commander duties and decision criteria are unchanged.

**Source/model record:** `source/b2-s9-s6-station-commander-join-2027-01-01.md`.

**Verification:** code commits `82bb70c389c0748c6b7a87ae02b7c59e03ec8666` and `578217bc5ced37f3d5f9086c413cbcc0b44bc2a7`; exact-head full CI passed at `772a93a4167467bd57bf579c71366f63b2a27bf4`, [workflow 53196816939](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/53196816939). The DVA-only import boundary, whitespace, proof-hole scan, pinned Lean/Lake resolution, complete Lean build and executable model inventory passed. **U-195 is closed for this bounded technical continuity gap.**

This does not close Batch 16B globally, the global Batch 16A–16F audit, U-157 substantive assurance, outstanding source/commencement/interpretation holds or independent qualified South African legal review. Project status remains **IN PROGRESS — NOT COMPLETE**.


## U-195 — s 9(4)(b) station-commander decision not explicitly joined to the s 6 final-order lifecycle — CLOSED; EXACT-HEAD FULL CI VERIFIED (1 January 2027)

**Finding:** U-189 joined the s 9(4)(a) notification to the actual s 6 final-order lifecycle. The s 9(4)(b) station-commander decision consumed that notification, but the active core did not expose an end-to-end s 6-to-s 9(4)(b) composition proving the same order, respondent and court through the decision stage.

**Correction:** Added DVASection9Section6StationCommanderDecisionLifecycleFacts and its compliance predicate. It requires a compliant s 6 final-order lifecycle, a compliant s 9(4)(b) decision, and equality of notification order identity, respondent identity, issuing court and final-order trigger with the s 6 lifecycle. Added positive extraction and negative mismatch rejection for order, respondent and court. The active core exposes the combined result.

**Source/model record:** source/b2-s9-s6-station-commander-join-2027-01-01.md.

**Verification:** exact-head full CI passed at 772a93a4167467bd57bf579c71366f63b2a27bf4, [workflow 53196816939](https://github.com/zharia/legal-za-domestic-violence-act), including full Lean build and executable model inventory. **U-195 closed** for this bounded s 9(4)(b) continuity gap.


## U-196 — s 10 variation application not joined to the s 6 final-order lifecycle — CLOSED; EXACT-HEAD FULL CI VERIFIED (1 January 2027)

**Finding:** A s 10(1) application carried protection-order, court, complainant and respondent identities, but did not explicitly bind them to the actual s 6 final-order service/capture lifecycle.

**Correction:** Added DVASection10Section6VariationApplicationLifecycleFacts and its compliance predicate. It requires a compliant s 6 final-order lifecycle, a compliant and actually made s 10 application, the s 6 order-source condition, and exact equality of order, court, complainant and respondent identities. Added positive extraction and negative mismatch rejection for all four joins; exposed the result through the active core.

**Source/model record:** source/b2-s10-s6-variation-join-2027-01-01.md.

**Verification:** exact-head full CI passed at 9f4c82c54b2e25da781438c3daf1193bdd24130a, [workflow 53197085103](https://github.com/zharia/legal-za-domestic-violence-act), including full Lean build and executable model inventory. **U-196 closed** for this bounded s 10 application continuity gap.


## U-197 — s 10 court decision not joined end-to-end to the s 6 final-order lifecycle — CLOSED; EXACT-HEAD FULL CI VERIFIED (1 January 2027)

**Finding:** U-196 joined the s 10 variation application to the s 6 final-order lifecycle. The subsequent s 10 court-decision model consumed that application and tied the court order to the application identity, but the active core did not expose the complete s 6-to-s 10 court-decision chain.

**Correction:** Added DVASection10Section6CourtDecisionLifecycleFacts and its compliance predicate. It requires a compliant s 6 lifecycle, compliant s 10 court decision, actually issued court order and application, and equality of application order/court/complainant/respondent identities with the s 6 lifecycle. The resulting court-order protection-order identity must also equal the same s 6 final-order identity. Added extraction and negative mismatch rejection; exposed through the active core. The s 10(2) discretionary conditions remain unchanged.

**Source/model record:** source/b2-s10-s6-court-decision-join-2027-01-01.md.

**Verification:** exact-head full CI passed at d925f5b30aba41ef132deca70eea167bd4c2c6ba, [workflow 53197364444](https://github.com/zharia/legal-za-domestic-violence-act), including full Lean build and executable model inventory. **U-197 closed** for this bounded s 10 court-decision continuity gap.


## 1 January 2027 — U-198 s 2B(2) positive identity for an actually made report — CLOSED; EXACT-HEAD FULL CI PASSED

**Finding:** The s 2B report-procedure record carried a report correlation identity and was joined to the failure, recipient and protection records, but `DVASection2BReportProcedureCompliant` did not reject the zero/unset identity when `reportMade` was true.

**Correction:** The predicate now requires a positive internal report-correlation identity only on the actually-made-report branch. The no-report branch remains conditional and does not acquire an identity obligation. Added positive extraction and zero-identity rejection theorems, preserved the existing form/manner/reasons theorem's result shape, and exposed the invariant through `DomesticViolenceActCore.lean`.

**Source/model record:** `source/b2-s2b-report-positive-identity-2027-01-01.md`.

**Verification:** code commits `626a69bc615b0fb17acf433c7f08159a2e691327` and `d6235dad1373cccc9321e4b3f3c0382f3289b519`; exact-head full CI passed at `d6235dad1373cccc9321e4b3f3c0382f3289b519`, [workflow 53197343529](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/53197343529). The DVA-only import boundary, whitespace, proof-hole scan, pinned Lean/Lake resolution, complete Lean build and executable model inventory passed. **U-198 is closed** for this bounded technical report-identity gap.

The positive value is an internal correlation token, not a statutory numeric identifier, uniqueness rule, authentication claim or additional reporting duty. The s 2B(4) offence remains tied to failure to comply with subsection (1), not a separate offence for subsection (2).

This does not close Batch 16A–16F globally, U-157 substantive assurance, unresolved statutory interpretation/commencement holds or independent qualified South African legal review. Project status remains **IN PROGRESS — NOT COMPLETE**.


## 1 January 2027 — Batch 16B cross-section acceptance: U-199, U-200 and U-201 — CLOSED; EXACT-HEAD FULL CI PASSED

### U-199 — s 10(3) clerk notice to s 6 final-order lifecycle

Joined the s 10(3) clerk-notice record to the actual s 6 final-order lifecycle. The composition requires an actual varied/set-aside outcome and binds the s 10 application order, court and parties to the same s 6 order; the clerk court and notice recipients then resolve to that same order and parties. The notice duty remains conditional on the order being varied or set aside. Added order/respondent mismatch rejection and active-core projection.

Source/model record: `source/b2-s10-s6-clerk-notice-join-2027-01-01.md`. Code commits: `27c3c254138b4c958349db36f433b66fe8b86bcb`, `29385c099759303042c61be702a400a94ffd536e`, `7e41524164d25078da3102d094601fec3761c985`. **U-199 closed** for this bounded notice-continuity gap.

### U-200 — s 10 court-decision identity to the application and s 6 issuing court

Added `courtDecisionCourtIdentity` to the s 10 court-decision facts. Where a court order is issued, the decision court must equal the court to which the application was directed. The s 10-to-s 6 composition derives equality with the s 6 lifecycle issuing court. Added extraction and negative mismatch rejection, with active-core projections. The no-order branch remains conditional.

Source/model record: `source/b2-s10-s6-court-decision-issuing-court-join-2027-01-01.md`. Code commits: `ee972a1570583209d161744748403616cfa80dfb`, `293379444089f88d1633faeb708208f82e5e4120`, `4e4d4f4e8a86f7c97377edffb2d1a566469d1efe`, `fbadbbc2e1d2caa314cd404f8d1ce908e1259260`. **U-200 closed** for this bounded decision-court continuity gap.

### U-201 — s 13 shared-residence service document and recipient to s 6 final-order lifecycle

Joined the s 13 shared-residence document group to the corresponding s 6(5)(a) respondent-side order or s 6(5)(b) complainant-side order/warrant, and to the correct respondent or complainant recipient. The implementation uses the actual `recipientIdentity` field in the shared-residence record. Added negative rejection for a mismatched respondent recipient, complainant recipient, and complainant document matching neither the s 6 order nor warrant. The shared-residence and document-group conditions remain intact.

Source/model record: `source/b2-s13-s6-final-order-service-join-2027-01-01.md`. Code commits: `23f3650e40ff62294e0ec5aed5deb150bdf82961`, `02d2c73a137897c2b6b94114c3d4a2c5e85dd321`, `a3d5a8a928df262eed980b03305b0a84a2117361`, `4e4d4f4e8a86f7c97377edffb2d1a566469d1efe`, `fbadbbc2e1d2caa314cd404f8d1ce908e1259260`. **U-201 closed** for this bounded document/recipient continuity gap.

**Verification for all three:** exact-head full CI passed at `fbadbbc2e1d2caa314cd404f8d1ce908e1259260`, [workflow 53198545882](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/53198545882). DVA-only import boundary, whitespace, proof-hole scan, pinned Lean/Lake resolution, complete Lean build and executable model inventory passed.

These bounded technical closures do not complete Batch 16A–16F globally, U-157 substantive assurance, statutory interpretation/commencement holds, or independent qualified South African legal review. Project status remains **IN PROGRESS — NOT COMPLETE**.


## 1 January 2027 — U-202 s 6 service record bound to the same captured final-order identity — CLOSED; EXACT-HEAD FULL CI PASSED

**Finding:** The s 6 final-order capture lifecycle bound respondent-side service, complainant-side service, forwarding and capture document identities to the lifecycle's final-order identity, but did not bind `DVASection6FinalOrderServiceFacts.finalOrderIdentity` itself to that same lifecycle identity. The s 6 prescribed-manner evidence link consumes the service record's order identity, leaving a detached-record path.

**Correction:** `DVASection6FinalOrderCaptureLifecycleCompliant` now requires `serviceFacts.finalOrderIdentity = finalOrderIdentity`. Added extraction and mismatch-rejection theorems and active-core projections. Existing positive fixture already carries the same order identity; no statutory service condition was added.

**Source/model record:** `source/b2-s6-service-record-final-order-identity-join-2027-01-01.md`.

**Verification:** code commit `f38b9b30b44aa4510d9516258a562a7943fcdcec`; exact-head full CI passed at the same head, [workflow 53198956564](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/53198956564), including DVA-only import boundary, whitespace, proof-hole scan, pinned Lean/Lake resolution, complete Lean build and executable model inventory. **U-202 closed** for this bounded service-record/order continuity gap.

Batch 16A–16F global acceptance, U-157 substantive assurance, statutory interpretation/commencement holds and independent qualified South African legal review remain outstanding. Project status remains **IN PROGRESS — NOT COMPLETE**.


## 1 January 2027 — U-203 downstream joins require the full s 6 issued-order/form/service/capture lifecycle — CLOSED; EXACT-HEAD FULL CI PASSED

**Finding:** The s 8 warrant/breach-response, s 9 notification and station-commander, s 10 variation/decision/clerk-notice, and s 13 shared-residence service joins accepted the base s 6 service/forwarding/capture lifecycle. They did not require the separately formalised s 6 final-order issuance and route-specific prescribed-form lifecycle.

**Correction:** Each downstream join now carries the s 6 service-prescribed, forwarding-prescribed and final-order-prescribed link facts and requires `DVASection6FinalOrderFormPrescribedCaptureLifecycleCompliant`. This binds the actual s 6 order facts, route-specific prescribed form, service and forwarding evidence, order identity, court and parties to the same lifecycle before a downstream section can consume it.

**Source/model record:** `source/b2-s6-full-issued-order-lifecycle-in-downstream-joins-2027-01-01.md`.

**Verification:** code commit `e863ddf27ead92ff3f901d4916e4dba0f1c2f48d`; exact-head full CI passed at the same head, [workflow 53199425691](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/53199425691), including DVA-only import boundary, whitespace, proof-hole scan, pinned Lean/Lake resolution, complete Lean build and executable model inventory. **U-203 closed** for this bounded cross-section lifecycle gap.

Batch 16A–16F global acceptance, U-157 substantive assurance, statutory interpretation/commencement holds and independent qualified South African legal review remain outstanding. Project status remains **IN PROGRESS — NOT COMPLETE**.


## 1 January 2027 — Batch 16B/16D acceptance: U-204 and U-205 — CLOSED; EXACT-HEAD FULL CI PASSED

### U-204 — s 15(2) mandatory costs joined to the actual s 6 final-order lifecycle

Added `DVASection15MandatoryCostsSection6LifecycleFacts` and its compliance predicate. It requires the full s 6 final-order form/service/forwarding/capture lifecycle, the s 15(2) mandatory-costs predicate, and equality of the final-order trigger, order identity, issuing court and respondent. Added extraction and negative mismatch-rejection theorems and active-core projections. The four mandatory cost categories and the separate s 15(1) discretionary test remain unchanged.

Source/model record: `source/b2-s15-mandatory-costs-s6-lifecycle-join-2027-01-01.md`. Code commit: `d454d3fc98d8f190c8496a5810e31c034034b734`. **U-204 closed** for this bounded s 15(2) continuity gap.

### U-205 — s 6(6)(a) forwarding clerk identity traceability and regression isolation

The s 6 lifecycle predicate already required the forwarding record's clerk identity to equal the qualified lifecycle clerk/capture clerk. This increment makes that existing equality explicit through extraction, mismatch rejection and active-core projections. The positive and negative forwarding-duty fixtures identify the clerk where appropriate, so zero-identity and wrong-station regressions isolate their intended conditions. No new actor qualification rule was introduced.

Source/model record: `source/b2-s6-forwarding-clerk-identity-continuity-2027-01-01.md`. Code commits: `4b90de10bdcd29dc70695bab595138e3de929f2a`, `100d2f54cf2685f91aacec8f2095a752b1788be0`, `2a0a7b1bd5e17ca760f0945d9a887d1f576aa8cb`. **U-205 closed** for this bounded s 6(6)(a) traceability/regression increment.

**Verification for both:** exact-head full CI passed at `2a0a7b1bd5e17ca760f0945d9a887d1f576aa8cb`, [workflow 53200217900](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/53200217900), including DVA-only import boundary, whitespace, proof-hole scan, pinned Lean/Lake resolution, full Lean build and executable model inventory.

Batch 16A–16F global acceptance, U-157 substantive assurance, statutory interpretation/commencement holds and independent qualified South African legal review remain outstanding. Project status remains **IN PROGRESS — NOT COMPLETE**.


## 1 January 2027 — U-206 s 15(1) discretionary costs restricted to DVA proceedings — CLOSED; EXACT-HEAD FULL CI PASSED

**Finding:** The s 15(1) discretionary-costs predicate represented the court's conduct finding, regard to relevant party conduct and same-party identity, but omitted the statutory context that the costs order is made in proceedings under the DVA.

**Correction:** Added `proceedingsUnderThisAct` to `DVASection15DiscretionaryCostsFacts`. Where a costs order is made, the predicate now requires DVA proceedings alongside the existing conditions. The no-cost-order branch remains conditional. Added positive extraction, non-DVA rejection, active-core projections and fixtures isolating each condition. The s 15(2) mandatory-costs duty remains separate.

**Source/model record:** `source/b2-s15-discretionary-costs-dva-proceeding-scope-2027-01-01.md`.

**Verification:** code commits `1f1f0c7a8db5597737c853809ed1590d0b1664f2`, `c94dd58fe66f373c52906309ebab46cefd26be25`, `1755c432425ae8dde4f7044655eca7410d3944d3`, `90e5acc679207a2bd025962fa015402b0b0b8972`; exact-head full CI passed at `90e5acc679207a2bd025962fa015402b0b0b8972`, [workflow 53200626852](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/53200626852). DVA-only import boundary, whitespace, proof-hole scan, pinned Lean/Lake resolution, full Lean build and executable model inventory passed. **U-206 closed** for this bounded statutory-context correction.

Batch 16A–16F global acceptance, U-157 substantive assurance, statutory interpretation/commencement holds and independent qualified South African legal review remain outstanding. Project status remains **IN PROGRESS — NOT COMPLETE**.


## 1 January 2027 — U-207 s 13 shared-residence document source section disambiguation — CLOSED; EXACT-HEAD FULL CI PASSED

**Finding:** The s 13(1)(b) document groups combine section 5 and section 6 alternatives. The s 13-to-s 6 join bound document and recipient identities to the s 6 lifecycle but lacked explicit provenance identifying which underlying section supplied the document. A section 5 record could therefore be presented to the s 6 join if numeric identities coincided.

**Correction:** Added `DVASection13DocumentSourceSection` and `documentSourceSection` to shared-residence service facts. Existing base fixtures explicitly identify section 5 records. The s 6 join now requires `.section6` as well as the full s 6 issued-order/form/service/capture lifecycle and same-document/recipient conditions. Added extraction, section 5 rejection and active-core projections. The statutory document-group and recipient rules remain unchanged.

**Source/model record:** `source/b2-s13-document-source-section-disambiguation-2027-01-01.md`.

**Verification:** code commit `18d6f072c3ad8d615f4df6ae4e24301ba563c87c`; exact-head full CI passed at the same head, [workflow 53201201795](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/53201201795), including DVA-only import boundary, whitespace, proof-hole scan, pinned Lean/Lake resolution, full Lean build and executable model inventory. **U-207 closed** for this bounded source-provenance gap.

The s 13 section 5 routes remain represented in the base service model; a separate s 5 lifecycle join remains a candidate for the next cross-section batch. Batch 16A–16F global acceptance, U-157 substantive assurance, statutory interpretation/commencement holds and independent qualified South African legal review remain outstanding. Project status remains **IN PROGRESS — NOT COMPLETE**.


## 1 January 2027 — U-208 section 13 service joined to all section 5/6 document routes — CLOSED; EXACT-HEAD FULL CI PASSED

**Finding:** The s 13 shared-residence document groups combine section 5 and section 6 alternatives. A section-level discriminator was needed to prevent a section 5 document from satisfying an s 6 lifecycle join through coincident numeric identities. The section 5 source also needed to distinguish interim-order service from no-interim-order show-cause service.

**Correction:** Refined `DVASection13DocumentSourceSection` into `.section5InterimOrder`, `.section5NoInterimOrder` and `.section6FinalOrder`. Added:
- An s 5 interim-order join binding respondent-side s 13 service to the s 5 order, respondent, service event and service actor; and complainant-side service to the same order, complainant, post-respondent service event and clerk.
- An s 5 no-interim-order join binding respondent-side service to the show-cause notice, service event, clerk and primary respondent derived from application evidence.
- A base predicate guard preventing the s 5 no-interim-order route from using the complainant-side s 5(7)(c)/s 6(5)(b) document group.
- The s 6 join now requires `.section6FinalOrder` provenance.

**Source/model record:** `source/b2-s13-section5-interim-and-no-order-lifecycle-joins-2027-01-01.md`; follow-on provenance record `source/b2-s13-document-source-section-disambiguation-2027-01-01.md`.

**Verification:** implementation commits `d3aaa2bcdae8097bccb7393025868c0ff3c48240`, `f705bc02ff620650203e003e3d22ebbd06098082`, `d174268b04bfcd61fbf2da8ce66a3d2a6736665e`; exact-head full CI passed at `d174268b04bfcd61fbf2da8ce66a3d2a6736665e`, [workflow 53202249541](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/53202249541), including DVA-only import boundary, whitespace, proof-hole scan, pinned Lean/Lake resolution, full Lean build and executable model inventory. **U-208 closed** for this bounded s 13 route-lifecycle integration.

Batch 16A–16F global acceptance, U-157 substantive assurance, statutory interpretation/commencement holds and independent qualified South African legal review remain outstanding. Project status remains **IN PROGRESS — NOT COMPLETE**.


## 1 January 2027 — U-208 s 13 section 5 interim/no-order lifecycle joins and document-group integrity — CLOSED; EXACT-HEAD FULL CI PASSED

Added the two s 13-to-s 5 lifecycle joins: (1) interim-order route, joining the s 13 respondent-side order service and complainant-side post-respondent service to the same s 5 interim order, parties, service events and actors; and (2) no-interim-order route, joining the respondent-side s 13 service to the s 5 show-cause notice, service event, clerk and primary respondent. Refined the s 13 source discriminator to distinguish `.section5InterimOrder`, `.section5NoInterimOrder` and `.section6FinalOrder`. The base personal-service predicate now rejects the complainant-side s 13 document group for the no-interim-order route.

The first full CI exposed a proof-script issue in the negative document-group theorem; this was corrected by deriving and eliminating an explicit impossible equality between distinct constructors. Exact-head full CI passed at `d174268b04bfcd61fbf2da8ce66a3d2a6736665e`, [workflow 53202249541](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/53202249541), including DVA-only import boundary, whitespace, proof-hole scan, pinned Lean/Lake resolution, full Lean build and executable model inventory. **U-208 closed** for this bounded integration.

Source/model records: `source/b2-s13-document-source-section-disambiguation-2027-01-01.md` and `source/b2-s13-section5-interim-and-no-order-lifecycle-joins-2027-01-01.md`. Implementation commits: `d3aaa2bcdae8097bccb7393025868c0ff3c48240`, `f705bc02ff620650203e003e3d22ebbd06098082`, `370275cb4a20a2c5465741696b55968dc706612a`, `d174268b04bfcd61fbf2da8ce66a3d2a6736665e`.

Batch 16A–16F global acceptance, U-157 substantive assurance, statutory interpretation/commencement holds and independent qualified South African legal review remain outstanding. Project status remains **IN PROGRESS — NOT COMPLETE**.


## 1 January 2027 — U-209 s 7 protection-order context and emergency relief joined to s 5/s 6 lifecycle — CLOSED; EXACT-HEAD FULL CI PASSED

**Finding:** Section 7 prohibition context carried order identity, source, court and parties, while s 7(4) emergency monetary-relief facts carried court and party identities but no protection-order identity. Neither was required to resolve to the actual s 5 interim or s 6 final protection-order lifecycle.

**Correction:** Added a source-sensitive `DVASection7ProtectionOrderLifecycleFacts` selecting the full s 5 interim-order prescribed lifecycle or the full s 6 final-order form/service/forwarding/capture lifecycle and binding order identity, court, complainant and respondent. Added a prohibition-context lifecycle join. Added `protectionOrderIdentity` to s 7(4) emergency-relief facts and a join requiring the relief order to use the same protection order, court and parties. Added extraction and wrong-order rejection theorems and active-core projections.

**Source/model record:** `source/b2-s7-protection-order-and-emergency-relief-lifecycle-join-2027-01-01.md`.

**Verification:** code commit `09fadc30beb09337050fcf44d64b08c46f065e33`; exact-head full CI passed at the same head, [workflow 53202589563](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/53202589563), including DVA-only import boundary, whitespace, proof-hole scan, pinned Lean/Lake resolution, full Lean build and executable model inventory. **U-209 closed** for this bounded s 7 context/emergency-relief lifecycle link.

Section 7 additional-condition, shared-residence, housing-payment, address-protection and electronic-communication term joins are being strengthened in the follow-on batch. Batch 16A–16F global acceptance, U-157 substantive assurance, statutory interpretation/commencement holds and independent qualified South African legal review remain outstanding. Project status remains **IN PROGRESS — NOT COMPLETE**.

## 1 January 2027 — U-210 section 2B reporting/protection/procedure continuity — CLOSED; EXACT-HEAD FULL CI PASSED

Section 2B(1) report and reporter identities are now composed with the section 2B(2) procedure record and section 2B(3) protection record. The predicate preserves conditional procedure compliance and the existing section 2B(1) recipient/timing relation. Extraction and generic mismatch-rejection theorems are included, with an active-core projection. Source: `source/b2-s2b-reporting-protection-procedure-lifecycle-join-2027-01-01.md`. Exact-head full CI passed at `43ae059778b42e70350738dad44c67399d6bea02`, [workflow 53202981139](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/53202981139). U-210 is closed for this bounded technical gap.

## 1 January 2027 — U-211 section 2A reporting/protection/procedure active-core projection — CLOSED; EXACT-HEAD FULL CI PASSED

The existing section 2A(2)–(3) reporting/procedure/protection composition is now explicitly exposed by the active core. The projection returns the exact report/reporter identity equalities, reporting trigger and existing procedure/protection and delay equivalences; it does not strengthen the statutory predicate. Source: `source/b2-s2a-reporting-protection-active-core-projection-2027-01-01.md`. Exact-head full CI passed at `43ae059778b42e70350738dad44c67399d6bea02`, [workflow 53202981139](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/53202981139). U-211 is closed for this bounded active-core projection.

Both are bounded technical increments. Batch 16A–16F global acceptance, U-157 substantive assurance, the documented statutory interpretation/commencement holds and independent qualified South African legal review remain outstanding. Project status remains **IN PROGRESS — NOT COMPLETE**.

## U-212 — section 4A(11) expiry-report prescribed information/manner active-core projection — CLOSED

The expiry-report prescribed-information and prescribed-manner composition already existed in `Section4APrescribedLink.lean`, with each evidence record bound to the same report identity and negative mismatch theorems. The active core exposed the base expiry-report notice/clerk lifecycle but not this composed prescribed-use link. Added `act_only_core_s4a_11_expiry_report_uses_prescribed_information_and_manner` to expose the existing predicate unchanged. Source: `source/b2-s4a11-expiry-report-prescribed-active-core-2027-01-01.md`. Code commit: `976908f0088c905f23b43082224beac252dcfccf`; exact-head full CI [53203421097](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/53203421097) passed all gates, including executable model inventory. U-212 is accepted.



## 1 January 2027 — U-209 expanded section 7 order-context and lifecycle integrity — CLOSED; EXACT-HEAD FULL CI PASSED

The section 7 lifecycle integration now covers the source-sensitive s 5 interim-order / s 6 final-order context and the s 7(4) emergency monetary-relief order; the s 7(1)(a), (b), (d), (e), (f), (g), and (h) route contexts; the existing s 7(1)(c) shared-residence prohibition and s 7(3) housing-payment joins; s 7(2) additional conditions; s 7(5)(a)–(b) address omission/safety directions and (c) child-address non-disclosure; s 7(6) child-contact powers; and s 7(7)(b) limited-period continuation. Active-core projections expose the added joins.

Conditionality is preserved: safety-direction identity constraints apply only when a direction is issued; the s 7(7)(b) order/court join applies only when both statutory opinion predicates are formed. The attempted s 7(4A)-to-issued-final-order join was removed because the enacted paragraph requires evidence from a s 6 hearing but does not expressly require that a final protection order was issued; the existing s 7(4A) chain retains its internal same-hearing/order-reference/respondent/report/certification links. No new final-order prerequisite is inferred.

Code head: `c8b5b5208c852fa2bf0925219923770a036ab1c4`. Documentation-synchronised exact-head full CI passed at `59d5c5c18ebfee7426c42db7fbde8f5e02bb15c1`, [workflow 53203983930](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/53203983930). All gates passed: DVA-only import boundary, whitespace, proof-hole scan, pinned Lean/Lake resolution, full Lean build and executable model inventory. **U-209 closed** for this bounded section 7 order/court/party lifecycle integration.

Source/model record: `source/b2-s7-protection-order-and-emergency-relief-lifecycle-join-2027-01-01.md`. The global Batch 16A–16F review and U-157 substantive assurance remain open; this focused acceptance is not whole-Act completion.


## 2 January 2027 — U-242 s 6(5)(b) complainant copy/warrant prescribed-manner composition — ACCEPTED

U-235 joined s 13(1)(a) ordinary service of the s 6(5)(b) certified final-order copy and original warrant to the correct complainant, final-order lifecycle, event and effective actor, but represented the two service records only as affected-recipient facts. That left the typed s 1 prescribed-manner evidence unjoined for this pair. U-242 adds separate `DVASection13OrdinaryServicePrescribedLinkFacts` records for the copy and warrant, requires each to be compliant and exactly equal to its corresponding service facts, and exposes the typed prescribed-use site, service-event and document identities through extraction theorems and the active core. Detached copy/warrant prescribed facts are rejected. The U-177 same-actor/separate-actor interpretation remains deliberately unresolved.

Source record: `source/b2-s13-ordinary-s6-complainant-copy-warrant-prescribed-service-join-2027-01-02.md`. Code commits: `2dce34dc` (prescribed-link facts and lifecycle composition), `d190bf3c` (active-core projection), `05be963a` and `b3fc9b94` (proof repairs), `d7f65b9f297a1139c745af464a81605ca0055cd5` (accepted final code). Corrected exact-head full CI [53238935125](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/53238935125) passed every gate, including executable model inventory. **U-242 is ACCEPTED** for this bounded s 6(5)(b)/s 13(1)(a) prescribed-evidence composition. Failed earlier proof attempts remain in the source record as repair history.

Whole-project status remains **IN PROGRESS — NOT COMPLETE**. Global Batch 16A–16F assurance, A5/U-157 semantic and reverse mapping, statutory interpretation/commencement holds, U-177 legal interpretation and independent qualified South African legal review remain open.


## 2 January 2027 — U-243–U-246 s 5/s 6 ordinary-service prescribed-evidence sweep — ACCEPTED

The earlier s 5/s 6 ordinary-service joins already bound document, party, event and actor identities, but four paths lacked typed s 1 prescribed-manner evidence. Added `DVASection13OrdinaryServicePrescribedLifecycleSweep.lean` with four wrappers: U-243 s 6(5)(a) respondent original order; U-244 s 5(2)/(3)(a) respondent interim order; U-245 s 5(4)(a) clerk-directed show-cause notice; and U-246 s 5(4)(a) application/affidavit packet. Each wrapper binds prescribed-use evidence to the exact service facts; the two s 5(4)(a) paths remain conditional on the clerk-service trigger and do not invent a service where none is directed. Detached prescribed-link facts are rejected. Active-core projections expose all four evidence paths.

Source record: `source/b2-s13-s5-s6-ordinary-service-prescribed-evidence-sweep-2027-01-02.md`. Code commits: `220384dc` (four wrappers and regressions), `e442ec32c7f88d80d2c121bfab09726fc48be143` (active-core projections). Exact-head full CI [53239381599](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/53239381599) passed every gate, including executable model inventory. **U-243–U-246 are ACCEPTED** for these bounded prescribed-evidence compositions.

Whole-project status remains **IN PROGRESS — NOT COMPLETE**. Global Batch 16A–16F, A5/U-157 semantic and reverse mapping, statutory interpretation/commencement holds, U-177 legal interpretation and independent qualified South African legal review remain open.
