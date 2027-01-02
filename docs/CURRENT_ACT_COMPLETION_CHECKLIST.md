# Current execution checkpoint — 2 January 2027

**Repository:** `zharia/legal-za-domestic-violence-act`  
**Verified code baseline:** `6e71a7b9f781c0619141b35783a9b07a4edde888`; exact-head full CI [53355087351](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/53355087351) passed.

## Current quantified position

| Deliverable | Accepted / inventoried | Outstanding |
|---|---:|---:|
| A1 current-Act technical source evidence | Complete | Independent legal review remains external. |
| A2 amendment chronology/version index | Complete within identified five-amending-Act corpus | Textually unstated commencement intervals remain unresolved. |
| Section 1 detailed semantic tranche | 184/184 | 0 |
| Section 1 structural mapping | 185/185 | 0 |
| Whole-Act unit-level evidence | 720/720 | 0 |
| Whole-Act source-path mapping | 720/720 | 0 |
| ActRule inventory | 93/93 | 0 |
| Active DVA-only module reachability | **201/201** | 0 orphan modules; semantic use remains separate. |
| A5 candidate terms | 52/52 inventoried; 50/52 dispositions accepted | U-078 and U-083 remain legal interpretation holds. |
| Prescribed-use sites | 72/72 inventoried and operationally joined | U-157 reverse-declaration/consumer-edge closure remains separate. |
| Batch 16A actor/protected-person continuity | 1/1 accepted | U-177 legal interpretation remains open. |
| Batch 16B order/court/proceeding continuity | 1/1 accepted | U-076 and U-055 remain open. |
| Batch 16C incident/communication/evidence chronology | 1/1 accepted | U-078/U-083 and U-157 remain open. |
| Batch 16D statutory alternatives/conditionality | 1/1 accepted | U-076/U-096 and other interpretation holds remain open. |
| Batch 16E semantic-vacuity/unused-fact audit | 0/1 package accepted | U-374–U-381 bounded sub-audits/dispositions accepted; global 201-module semantic-vacuity audit remains open. |
| Batch 16F correction/final acceptance | 0/1 accepted | Final source-to-predicate/test/reverse reconciliation remains. |

Batch 16 is **4/6 packages accepted (66.67%)**. U-374 and U-375 are accepted bounded corrections inside 16E; they do not close the 16E package. The package denominator is not a whole-project completion percentage. All workstream denominators overlap and must not be summed.

## Remaining work — ordered queue

1. **U-157 / Batch 16E:** establish a unique operative definition-use-site and consumer-edge denominator; for each use, connect source paragraph/version, active predicate, proof, positive/negative/boundary test and reverse declaration reference. Audit all 201 reachable modules for unused structure fields, fixture-only facts, tautological/vacuous predicates, missing statutory conjuncts, duplicate/local shadow declarations and disconnected metadata. U-374/U-375 removed identified implicit fixture assumptions; the global audit remains.
2. **Batch 16F:** correct every confirmed defect; update active-core projections, tests, source matrices and unresolved-issue dispositions; perform final forward/reverse traceability and exact-head CI.
3. **A5 interpretation holds:** obtain qualified determinations for U-078 (harassment belief-scope) and U-083 (close-relationship criteria). Preserve both readings until determined.
4. **Other interpretation holds:** U-056 transitional applicability; U-076 s 15(2)(c)–(d) cross-reference; U-096 s 18(1) authorisation proviso; U-177 s 6(5) common-actor question; U-299 s 6(3)(b) witness scope.
5. **Commencement/effective intervals:** retain U-055 / s 6A and other Act 14/2021 s 28(1) boundaries as unresolved where the permitted enacted text does not provide dates. Do not import proclamations or infer commencement.
6. **Independent legal review:** obtain qualified independent South African legal review. This cannot be self-certified by engineering or CI.
7. **Final documentation reconciliation:** reconcile controlling records, preserve historical checkpoints, verify exact-head CI and ensure no contradictory current-status claims.

## Scope and execution controls

The legal subject remains the current operative Domestic Violence Act 116 of 1998 and only those provisions of amending Acts that amend it. Regulations, forms, directives, other statutes, case law and operational instruments remain excluded; external references stay opaque where necessary. Continue directly on `main`; no branch or pull request is authorised or required.

**Project status: IN PROGRESS — NOT COMPLETE.** CI establishes the configured technical gates; it does not establish independent legal fidelity or close unresolved statutory interpretation and commencement questions.

**Controlling records:** [current Act checklist](CURRENT_ACT_COMPLETION_CHECKLIST.md) · [quantified ledger](QUANTIFIED_REMAINING_WORK_LEDGER_2027-01-02.md) · [whole-Act aggregate plan](WHOLE_ACT_AGGREGATE_STATUS_AND_COMPLETION_PLAN.md) · [active handoff](ACTIVE_EXECUTION_HANDOFF.md) · [Batch 16 plan](PROGRAM_INCREMENT_BATCH_16_CROSS_SECTION_INTEGRITY.md).

---

> **Historical ledger note:** Entries following this checkpoint preserve dated historical execution records. Earlier denominators and package statuses are not current when they conflict with this controlling checkpoint. Do not delete historical evidence; use the current table above for present status.

---

---

## U-371 — section 6(3)(b) witness-scope alternatives formalised — 2 January 2027

U-299 now has two explicit candidate interpretations: the section 1 defined-term reading and an ordinary-relational reading. The latter uses typed witness evidence with separate witness and respondent identities, binds the request to the same witness, and binds the evidence to the respondent in the proceeding. It does not require the witness to be the proceeding complainant. The relationship conclusion remains opaque; no external relational test is imported.

Positive/negative regressions cover a distinct witness, requester-identity mismatch, respondent-identity mismatch, absent relationship evidence, and rejection of the ordinary constructor under the defined-term interpretation. The section 1 reading remains the provisional compatibility default. Active-core theorems and Main inventory output expose both alternatives.

Exact-head full CI [53342301075](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/53342301075) passed all stages, including the 408-target Lean build and executable model inventory, at code head `4d76ebea67c5bc45f10c687f9040456a27f1bfb1`.

**U-299 remains OPEN** for qualified South African legal interpretation. A5 remains 50/52; U-083 and U-078 remain open. Batch 16A–16F global acceptance remains 0/6.

## U-369 — U-083 alternative readings formalised — 2 January 2027

The active DVA-only model now represents both candidate readings of the s 1 “close relationship” criteria clause: all five criteria considered, or one or more considered. The existing one-or-more predicate remains the provisional default; no legal construction is declared settled. Tests cover both positive paths, rejection of a one-factor list under the all-five reading, empty-list rejection and the court-conclusion condition. Active-core projections and executable inventory output expose the alternatives. Exact-head full CI [53338575465](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/53338575465) passed all gates.

**U-083 remains open** for qualified legal determination. U-078's harassment belief-clause scope remains separately open; both alternatives remain represented. The Act 14/2021 s 2 commencement interval for harassment is unresolved under the permitted Act-only corpus; the earlier proclamation-derived 14 April 2023 statement is superseded and must not be treated as a project finding.

A5 remains **50/52 accepted (96.15%); 2/52 open** (close relationship/U-083; harassment/U-078). Batch 16A–16F global acceptance remains 0/6; U-157, other commencement/interpretation holds and independent qualified South African legal review remain open.

## U-368 — clerk-of-the-court source/consumer reverse traceability accepted — 2 January 2027

U-342/U-365/U-368 reconcile all 31 clerk locators to exact DVA paragraph families, 11 semantic source groups and active Act-only consumers. The reverse matrix distinguishes office, individual actor, recipient, service-agent alternative and directive-subject roles, and records identity, proof and positive/negative regression anchors. The Magistrates' Courts Act appointment qualification remains opaque; Act 14/2021 s 2 commencement remains unresolved under the permitted source corpus. Neither is an unrecorded consumer gap.

**A5:** 50/52 accepted (96.15%); 2/52 open (close relationship/U-083 and harassment/U-078). Exact-head full CI [53336870823](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/53336870823) passed at `3a748e3dc2da71543bf1641f5bb6ef1505adad66`. The remaining 16 raw secondary-index hits are locator data only, not an acceptance denominator.

## U-367 — child occurrence and reverse-consumer traceability accepted — 2 January 2027

U-341/U-364/U-367 reconcile the child definition and all identified DVA uses to exact statutory paragraphs and **19 semantic source-use-site classes**, with each class mapped to its active Act-only consumer, key theorem and positive/negative regression evidence. The four plural-form search matches overlap the 25 singular-substring locators and are not double-counted. The DVA's s 1 under-18 definition remains strict; no external child-law test is imported.

The Act 14/2021 s 2 commencement interval remains unresolved under the permitted source corpus. That is a separate statutory status qualification, not an outstanding source/consumer mapping task. **A5 remains 50/52 accepted (96.15%); 2/52 remain open** (close relationship/U-083; harassment/U-078). Child source/consumer traceability is accepted; its commencement interval remains separately unresolved.

## U-366 current update — 2 January 2027

Capture/U-082 is accepted within the Act-only corpus. The 17 statutory source-use-site classes map exactly to the 17 consumer kinds; Lean proves constructor completeness, uniqueness, identifier uniqueness, exact mapping and reverse consumer coverage. Exact-head full CI [53332051006](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/53332051006) passed at implementation head `54906bf8cf5292f73aed5de107c8612fed430f37`.

A5 term dispositions at that historical checkpoint: **48/52 accepted; 4/52 open** (close relationship, harassment). The DVA's s 6A commencement boundary remains unresolved; external repository/directive operation is not an acceptance criterion under the binding scope mandate.

## Current quantified status — 2 January 2027

Controlling ledger: `docs/QUANTIFIED_REMAINING_WORK_LEDGER_2027-01-02.md`.

- Section 1 detailed semantic evidence: **184/184 accepted; 0 outstanding**.
- Whole-Act unit-level evidence: **720/720 accepted; 0 in the mapped evidence denominator**. Whole-Act global semantic assurance remains a separate Batch 16 gate.
- Section 1 structural mapping: **185/185**; whole-Act source-path mapping: **720/720**.
- ActRule inventory: **93/93**.
- A5 candidate inventory: **52/52**; accepted bounded per-occurrence term dispositions: **27/52**; **25/52 remain open** under U-335.
- Prescribed-use inventory: **72/72**; per-use consumer/proof/reverse-traceability closure remains open.
- Batch 16A–16F: **6 packages defined; 0/6 global sweeps accepted**.
- Seven named legal/source holds U-056/U-076/U-078/U-083/U-096/U-177/U-299 remain open, together with s 6A/commencement/effective-interval questions. Independent qualified South African legal review has not been obtained.

Latest verified implementation head: `3f34edd7fdd4b38db2d77ee6288853be219ad515`; exact-head full CI [53309476159](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/53309476159) passed. Latest documentation changes are awaiting their own exact-head CI; do not infer those runs have passed until confirmed.

## Current quantified checkpoint — 2 January 2027

- Unit-level evidence accounting: **654/720 accepted; 66/720 remain** under the documented unit partition and evidence gates.
- ActRule semantic review: **93/93 accepted**.
- Section 1 detailed semantic tranches: **118/184 accepted; 66/184 remain**. U-307–U-312 are accepted by documentation-synchronised full CI [53305333571](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/53305333571), including the complete Lean build and executable model inventory.
- Section 1 detailed mapping 184/184; structural mapping 185/185; A5 candidate inventory 52/52; prescribed-use inventory 72/72; whole-Act source-path mapping 720/720.
- A5 global per-occurrence consumer/proof/test/reverse-declaration acceptance still has no consolidated numerator. Batch 16 global assurance, seven named interpretation holds, s 6A/commencement and independent legal review remain open.

Controlling ledger: `docs/QUANTIFIED_REMAINING_WORK_LEDGER_2027-01-02.md`.

## U-306 — harassment 21-unit semantic tranche — ACCEPTED

The section 1 harassment parent, nine paragraphs and eleven nested units are accepted as a 21-unit semantic tranche. Source/model mapping, typed communication classes and same-item identity, paragraph-specific conditions, disclosure-effect alternatives, positive/negative regressions and active-core inventory are reconciled in `source/stage1-section1-harassment-21-unit-semantic-tranche-2027-01-02.md`. U-078 remains open with both paragraph (a) belief-scope readings represented. Documentation-synchronised exact-head full CI [53304206928](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/53304206928) passed all gates, including executable model inventory.

**Section 1 detailed semantic tranche:** 83/184 accepted; 101/184 remain. **Whole-Act unit-level evidence accounting:** 619/720 accepted; 101/720 remain. See the quantified ledger for partition arithmetic.

## Current quantified acceptance — 2 January 2027

Controlling ledger: `docs/QUANTIFIED_REMAINING_WORK_LEDGER_2027-01-02.md`.

| Workstream | Accepted | Outstanding |
|---|---:|---:|
| Unit-level evidence accounting | 619/720 | 101/720 |
| ActRule semantic review | 93/93 | 0 |
| Section 1 detailed semantic tranches | 83/184 | 101/184 |
| Section 1 detailed source mapping | 184/184 | 0 |
| Section 1 structural source mapping | 185/185 | 0 |
| A5 candidate inventory | 52/52 | 0 inventory gaps; global per-use acceptance not yet quantifiable |
| Prescribed-use inventory | 72/72 | 0 inventory/join gaps |
| Whole-Act source-path mapping | 720/720 | 0 mapping gaps |

The 619/720 accounting is not a legal-completeness percentage. U-306's 21-unit harassment tranche has passed code-head CI [53301984454](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/53301984454); documentation-synchronised acceptance remains pending. Batch 16 global assurance, exhaustive A5 per-occurrence closure, seven named interpretation holds, s 6A/commencement and independent legal review remain open.

## Batch 10 acceptance update — 2 January 2027

AR-091–AR-093 and the nine supplemental Schedule units are now accepted after full code-head CI [53301984454](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/53301984454). ActRule semantic review is **93/93 accepted**; AR nested source-unit evidence is **507/507 accepted** after deduplicating eight shared edges; supplemental Schedule units are **9/9 accepted**. The detailed section 1 semantic tranche remains **62/184**, leaving **122/184**; 184/184 mapping and 185/185 structural mapping are already complete. See `docs/QUANTIFIED_REMAINING_WORK_LEDGER_2027-01-02.md`. The overall project remains incomplete because A5 global per-use closure, Batch 16 global assurance, the 122 section 1 semantic units, legal/commencement holds and independent legal review remain open.

## Controlling quantified checkpoint — 2 January 2027

See `docs/QUANTIFIED_REMAINING_WORK_LEDGER_2027-01-02.md` for denominator reconciliation and acceptance rules.

| Workstream | Accepted / total | Outstanding |
|---|---:|---:|
| Whole-Act source-path mapping | 720/720 | 0 mapping gaps |
| Unit-level evidence accounting | 576/720 | 144 units pending under the stated batch/unit gates |
| ActRule semantic review | 90/93 | 3 rows (AR-091–AR-093) |
| Detailed section 1 semantic tranches | 62/184 | 122 units |
| Section 1 detailed mapping | 184/184 | 0 mapping gaps |
| Section 1 structural mapping | 185/185 | 0 mapping gaps |
| A5 candidate inventory | 52/52 | 0 inventory gaps; global per-use acceptance numerator not yet defensible |
| Prescribed-use inventory | 72/72 | 0 inventory/join gaps |

The 576/720 accounting is not a legal-completeness percentage: it combines disjoint, documented unit partitions with their relevant evidence gates. A5 per-occurrence closure, Batch 16 global assurance, legal interpretation/commencement and independent legal review remain separate.

## 2 January 2027 — U-292 to U-298 technical closures; U-299 legal hold

U-292 Director-General: 13/13 literal occurrences classified; exact-head CI [53294934071](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/53294934071) passed.

U-293/U-297 functionary consumer: all seven section 1 functionary routes now have positive end-to-end s 18B(3) coverage; U-293 educator-specific and U-297 five remaining route regressions passed exact-head CI [53295161006](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/53295161006) and [53296897363](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/53296897363).

U-294/U-295 domestic relationship: s 9(2)(a)–(b) and s 8(5)(d) now bind same-party typed DVA relationship evidence; combined full CI [53296127462](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/53296127462) passed.

U-298 s 18(1)(b): offence-victim identity is bound to one of the DVA relationship parties; child-in-care cases use the primary complainant/respondent pair. Exact-head CI [53297161329](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/53297161329) passed.

U-299 remains OPEN: the statutory scope of “a witness who is in a domestic relationship with the respondent” in s 6(3)(b) requires qualified legal interpretation. Current formalisation is not treated as a final legal determination.

**Quantified boundary:** Director-General 13/13 and domestic relationship 10/10 literal hits classified; functionary consumer 7/7 routes exercised through s 18B(3). The global A5 per-use acceptance numerator is not asserted. 52/52 candidate inventory, 72/72 prescribed-use inventory, 184/184 detailed section 1 source-unit mapping, 185/185 structural section 1 hierarchy, 720/720 whole-Act source-path mappings and 93/93 ActRule batch acceptance remain the accepted bounded inventories.

**Still open:** exhaustive A5/U-157 per-occurrence consumer/proof/test/reverse-declaration closure; Stage 1 semantic/version/proof/test acceptance across 720 units; global Batch 16A–16F semantic-vacuity, identity, chronology and reverse traceability; U-056/U-076/U-078/U-083/U-096/U-177, U-299 and s 6A source/commencement holds; independent qualified South African legal review. Project remains **IN PROGRESS — NOT COMPLETE**.

## 2 January 2027 — U-292 to U-295 accepted; bounded A5 per-use corrections

U-292: all 13 literal Director-General occurrences classified; documentation-synchronised CI [53294934071](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/53294934071) passed.

U-293: educator route positive/negative functionary and s 18B(3) consumer regressions accepted; exact-head CI [53295161006](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/53295161006) passed.

U-294/U-295: the ten literal domestic-relationship occurrences are classified. Section 9(2)(a)–(b) now requires same-party typed DVA relationship evidence; s 8(5)(d) prior-harm context now binds the same complainant/respondent pair and respondent in the breach handover. Combined repair head `ad3a661665543c206e50ba93875432bdb2239330` passed exact-head full CI [53296127462](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/53296127462), including all 406 Lean targets and executable model inventory.

**Quantified boundary:** 13/13 Director-General hits and 10/10 domestic-relationship hits are classified; U-293's five added route/consumer regressions pass. This is not a global A5 acceptance numerator. The 52-term candidate inventory remains 52/52; prescribed-use inventory remains 72/72; detailed section 1 source-unit mapping remains 184/184 and the structural section 1 hierarchy 185/185. Whole-Act path mapping remains 720/720 and ActRule batch acceptance 93/93. Global semantic assurance remains open.

**Remaining work:** continue term-by-term A5 per-use consumer and reverse declaration traceability; complete Stage 1 semantic/version/proof/test acceptance across the 720 source units; complete global Batch 16A–16F semantic-vacuity, identity and chronology assurance; retain U-056/U-076/U-078/U-083/U-096/U-177 and s 6A commencement/source holds; obtain independent qualified South African legal review. Project remains **IN PROGRESS — NOT COMPLETE**.

## 2 January 2027 — U-290 remaining contextual and unnumbered definition source units — ACCEPTED

The remaining eleven nodes are mapped: the s 1(1) interpretive lead-in; prescribed; protection order and its s 6-specific interim exclusion; related person; residence, its inclusive examples and natural-person-use condition; sheriff; social worker; and “this Act”. External appointment/registration qualifications and regulation content remain opaque.

Source record: `source/stage1-section1-remaining-contextual-definition-source-units-2027-01-02.md`. Implementation head: `65a2425b3d1b5397468516cca487d5b54c877b5d`; implementation exact-head full CI [53283612137](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/53283612137) and documentation-synchronised exact-head full CI [53284042983](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/53284042983) passed, including executable model inventory. U-290 is accepted.

**Quantification:** U-290 maps eleven candidate source nodes. U-290 is accepted. Detailed section 1 source-unit coverage is now 184/184 (100%). This closes the 184-node detailed source-unit tranche, not the global A5 per-use consumer audit. This is not the global A5 per-use consumer acceptance numerator.

## 2 January 2027 — U-289 institutional and professional definition source-unit batch — ACCEPTED

Eight unnumbered definition parents and the two cumulative children of the public-health-establishment-official definition are mapped: educator, health care personnel, integrated electronic repository, medical practitioner, SAPS member, Minister, public-health-establishment official (parent plus employment and designation children), and peace officer. Existing external qualification predicates remain opaque.

Source record: `source/stage1-section1-institutional-professional-definition-source-units-2027-01-02.md`. Implementation commit: `a36777c5e2e22fb2c318b09fcd21e260424854d2`; exact-head full CI [53283156031](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/53283156031) and documentation-synchronised exact-head full CI [53283422903](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/53283422903) passed, including executable model inventory. U-289 is accepted.

**Quantification:** U-289 maps ten candidate source-unit nodes. Accepted detailed section 1 source-unit coverage is 163/184 (88.59%) after U-287 and U-288; if U-289 passes both acceptance gates, it will become 173/184 (94.02%). This is not the global A5 per-use consumer acceptance numerator.

## 2 January 2027 — U-288 capture parent and two conjunctive children — ACCEPTED

The canonical parent `DVA:s1-def:L103:capture` maps to the two cumulative enacted children: directive-provided manner (a) AND format (b). The shared integrated-repository/directive qualifier applies to both and is not a third sibling. Directive contents remain opaque; s 6A's commencement exception remains open.

Source record: `source/stage1-section1-capture-source-units-2027-01-02.md`. Implementation commit: `4eec8124129aa82b5f0d0e33b26e8b791efe8a68`; implementation exact-head full CI [53282611492](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/53282611492) and documentation-synchronised exact-head full CI [53282951136](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/53282951136) passed, including executable model inventory. U-288 is accepted.

**Quantification:** U-288 maps three source-unit nodes. U-287 is now accepted, bringing accepted detailed section 1 source-unit coverage to 160/184 (86.96%). U-288's three nodes remain pending; if U-288 passes, coverage will become 163/184 (88.59%). This is not the global A5 per-use consumer acceptance numerator.

## 2 January 2027 — U-287 emergency-monetary-relief parent and nested children — ACCEPTED

The canonical parent `DVA:s1-def:L301:emergency-monetary-relief` is mapped to two alternative top-level limbs (compensation and maintenance), with seven named compensation subparagraphs nested beneath paragraph (a). Ten source nodes are represented: one parent, two paragraph children and seven subparagraph children. The model's open `otherMonetaryLoss` route is not counted as an enacted eighth child.

Source record: `source/stage1-section1-emergency-monetary-relief-source-units-2027-01-02.md`. Implementation commit: `9d160414bcc415633276e3604bc445f9268d8a79`; documentation/source-record commit: `433d2e669f6fbfb7bdf65f8f00e4b2561043c816`. Implementation exact-head full CI [53282141034](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/53282141034) and documentation-synchronised exact-head full CI [53282428082](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/53282428082) passed, including executable model inventory. U-287 is accepted.

**Quantification:** U-287 maps ten candidate source-unit nodes. U-287's ten source nodes are accepted; detailed section 1 source-unit coverage is 160/184 (86.96%). This is not the global A5 per-use consumer acceptance numerator.

## 2 January 2027 — U-286 electronic-service-provider parent and four combinations — ACCEPTED

The single unnumbered parent `DVA:s1-def:L297:electronic-communications-service-provider` maps to entity OR person crossed with licensed OR exempted Chapter 3 authorisation, yielding four combinations. External Chapter 3 status remains opaque; the provided service must independently satisfy the DVA s 1 electronic-service predicate.

Source record: `source/stage1-section1-electronic-service-provider-source-unit-2027-01-02.md`. Implementation commit: `b18b71dd18325a21c5e93358b65e01922033abd6`. Exact-head full CI [53280559041](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/53280559041) is running.

**Quantification:** U-286 adds one accepted parent node. Accepted detailed section 1 source-unit coverage is 150/184 (81.52%) after U-271–U-286. This is not the global A5 per-use consumer acceptance numerator.

## 2 January 2027 — U-285 electronic-service parent and five cumulative conditions — ACCEPTED

The single unnumbered parent `DVA:s1-def:L293:electronic-communications-service` maps to five conditions: wholly OR mainly conveyance; conveyance by any means; conveys electronic communication; over an electronic communication network; and exclusion of a broadcasting service under the opaque referenced definition. The singular network wording is preserved; no unsupported equivalence is imposed.

Source record: `source/stage1-section1-electronic-service-source-unit-2027-01-02.md`. Implementation exact-head full CI [53280077239](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/53280077239) and documentation-synchronised exact-head CI [53280021455](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/53280021455) passed. U-285 is accepted.

## 2 January 2027 — U-285 electronic-service parent and five cumulative conditions — ACCEPTED; latest exact-head documentation CI [53297530698](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/53297530698) passed.

The single unnumbered parent `DVA:s1-def:L293:electronic-communications-service` maps to five conditions: wholly OR mainly conveyance; conveyance by any means; conveys electronic communication; over an electronic communication network; and exclusion of a broadcasting service under the opaque referenced definition. The singular network wording is preserved; no unsupported equivalence is imposed.

Source record: `source/stage1-section1-electronic-service-source-unit-2027-01-02.md`. Implementation exact-head full CI [53280077239](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/53280077239) passed all stages, including executable model inventory. Documentation-synchronised CI [53297530698](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/53297530698) passed at the full current documentation head.

**Quantification:** U-285 adds one parent node under verification. Accepted detailed section 1 coverage remains 148/184 (80.43%) after U-271–U-284; if U-285 passes documentation acceptance, it will become 149/184 (80.98%). This is not the global A5 per-use consumer acceptance numerator.

## 2 January 2027 — U-284 electronic-network parent and two alternative routes — ACCEPTED

The single unnumbered parent `DVA:s1-def:L289:electronic-communications-network` maps to the opaque referenced ECA s 1 network definition OR the DVA's express computer-system inclusion. The external ECA predicate remains opaque and the computer-system route is independently accepted by the DVA model.

Source record: `source/stage1-section1-electronic-network-source-unit-2027-01-02.md`. Implementation exact-head full CI [53279749467](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/53279749467) and documentation-synchronised exact-head CI [53279897061](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/53279897061) passed. U-284 is accepted.

## 2 January 2027 — U-283 electronic identity-number parent and two alternative roles — ACCEPTED

The single unnumbered parent `DVA:s1-def:L286:electronic-communications-identity-number` maps to the two existing technical label roles: origin OR destination. The label remains unrestricted and is not narrowed to a telephone number or natural-person identifier. No external identity or numbering scheme is imported.

Source record: `source/stage1-section1-electronic-identity-number-source-unit-2027-01-02.md`. Implementation exact-head full CI [53279550103](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/53279550103) and documentation-synchronised exact-head CI [53279616900](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/53279616900) passed. U-283 is accepted.

## 2 January 2027 — U-284 electronic-network parent and two alternative routes — ACCEPTED; documentation-synchronised CI [53279897061](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/53279897061) passed.

The single unnumbered parent `DVA:s1-def:L289:electronic-communications-network` maps to the opaque referenced ECA s 1 network definition OR the DVA's express computer-system inclusion. The external ECA predicate remains opaque and the computer-system route is independently accepted by the DVA model.

Source record: `source/stage1-section1-electronic-network-source-unit-2027-01-02.md`. Implementation exact-head full CI [53279749467](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/53279749467) passed all stages, including executable model inventory. Documentation-synchronised CI [53297530698](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/53297530698) passed at the full current documentation head.

**Quantification:** U-284 adds one parent node under verification. Accepted detailed section 1 coverage is 148/184 (80.43%) after U-271–U-283; U-284 will bring it to 149/184 (80.98%) after documentation acceptance. This is not the global A5 per-use consumer acceptance numerator.

## 2 January 2027 — U-283 electronic identity-number parent and two alternative roles — ACCEPTED

The single unnumbered parent `DVA:s1-def:L286:electronic-communications-identity-number` maps to the two existing technical label roles: origin OR destination. The label remains unrestricted and is not narrowed to a telephone number or natural-person identifier. No external identity or numbering scheme is imported.

Source record: `source/stage1-section1-electronic-identity-number-source-unit-2027-01-02.md`. Implementation exact-head full CI [53279550103](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/53279550103) and documentation-synchronised exact-head CI [53279616900](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/53279616900) passed. U-283 is accepted.

**Quantification:** U-283 adds one accepted parent node. Accepted detailed section 1 coverage is 148/184 (80.43%) after U-271–U-283. This is not the global A5 per-use consumer acceptance numerator.

## 2 January 2027 — U-284 electronic-network parent and two alternative routes — ACCEPTED; documentation-synchronised CI [53279897061](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/53279897061) passed.

The single unnumbered parent `DVA:s1-def:L289:electronic-communications-network` maps to the opaque referenced ECA s 1 network definition OR the DVA's express computer-system inclusion. The external ECA predicate remains opaque and the computer-system route is independently accepted by the DVA model.

Source record: `source/stage1-section1-electronic-network-source-unit-2027-01-02.md`. Implementation commit: `50802a9780fd4e6b972dcafe0bd4b797c053d532`. Exact-head full CI [53279749467](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/53279749467) is running.

**Quantification:** U-284 adds one parent node under verification. Accepted detailed section 1 coverage remains 147/184 (79.89%) after U-271–U-283; if U-284 passes both acceptance gates, it will become 148/184 (80.43%). This is not the global A5 per-use consumer acceptance numerator.

## 2 January 2027 — U-283 electronic identity-number parent and two alternative roles — ACCEPTED; latest exact-head documentation CI [53297530698](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/53297530698) passed.

The single unnumbered parent `DVA:s1-def:L286:electronic-communications-identity-number` maps to the two existing technical label roles: origin OR destination. The label remains unrestricted and is not narrowed to a telephone number or natural-person identifier. No external identity or numbering scheme is imported.

Source record: `source/stage1-section1-electronic-identity-number-source-unit-2027-01-02.md`. Implementation exact-head full CI [53279550103](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/53279550103) passed all stages, including executable model inventory. Documentation-synchronised CI [53297530698](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/53297530698) passed at the full current documentation head.

**Quantification:** U-283 adds one parent node under verification. Accepted detailed section 1 coverage remains 147/184 (79.89%) after U-271–U-282; if U-283 passes documentation acceptance, it will become 148/184 (80.43%).

## 2 January 2027 — U-283 electronic identity-number parent and two alternative roles — ACCEPTED; latest exact-head documentation CI [53297530698](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/53297530698) passed.

The single unnumbered parent `DVA:s1-def:L286:electronic-communications-identity-number` maps to the two existing technical label roles: origin OR destination. The label remains unrestricted and is not narrowed to a telephone number or natural-person identifier. No external identity or numbering scheme is imported.

Source record: `source/stage1-section1-electronic-identity-number-source-unit-2027-01-02.md`. Implementation commit: `0e4f192dfa2f56d598f72ff3aee46cb975946fbd`. Exact-head full CI [53279550103](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/53279550103) is running.

**Quantification:** U-283 adds one parent node under verification. Accepted detailed section 1 coverage remains 147/184 (79.89%) after U-271–U-282; if U-283 passes both acceptance gates, it will become 148/184 (80.43%). This is not the global A5 per-use consumer acceptance numerator.

## 2 January 2027 — U-282 electronic-communication parent and open representation inventory — ACCEPTED

The single unnumbered parent `DVA:s1-def:L281:electronic-communication` maps to the existing 13-entry explicit/open representation inventory. The “in any form” and “includes without limitation” wording remains open-textured; the list is not treated as exhaustive. The information-representation condition and same disclosed-communication identity are preserved.

Source record: `source/stage1-section1-electronic-communication-source-unit-2027-01-02.md`. Implementation exact-head full CI [53279355795](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/53279355795) and documentation-synchronised exact-head CI [53279400676](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/53279400676) passed. U-282 is accepted.

**Quantification:** U-282 adds one accepted parent node. Accepted detailed section 1 coverage is 147/184 (79.89%) after U-271–U-282. This is not the global A5 per-use consumer acceptance numerator.

## 2 January 2027 — U-282 electronic-communication parent and open representation inventory — ACCEPTED; latest exact-head documentation CI [53297530698](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/53297530698) passed.

The single unnumbered parent `DVA:s1-def:L281:electronic-communication` maps to the existing 13-entry explicit/open representation inventory. The “in any form” and “includes without limitation” wording remains open-textured; the list is not treated as exhaustive. The information-representation condition and same disclosed-communication identity are preserved.

Source record: `source/stage1-section1-electronic-communication-source-unit-2027-01-02.md`. Implementation commit: `97b21b4b6a3b3a4c5d3efec5a74bb22b9530a50d`. Exact-head full CI pending.

**Quantification:** U-282 adds one parent node under verification. Accepted detailed section 1 coverage remains 146/184 (79.35%) after U-271–U-281; if U-282 passes both acceptance gates, it will become 147/184 (79.89%). This is not the global A5 per-use consumer acceptance numerator.

## 2 January 2027 — U-281 elder-abuse parent and opaque cross-reference — ACCEPTED

The single unnumbered parent `DVA:s1-def:L278:elder-abuse` maps to the existing one-route opaque Older Persons Act cross-reference. The DVA's same respondent/actor, older-person-subject/complainant and domestic-relationship identity conditions are preserved. No external Older Persons Act definition is imported.

Source record: `source/stage1-section1-elder-abuse-source-unit-2027-01-02.md`. Implementation exact-head full CI [53278940742](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/53278940742) and documentation-synchronised exact-head CI [53279033268](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/53279033268) passed, including executable model inventory. U-281 is accepted.

**Quantification:** U-281 adds one accepted parent node. Accepted detailed section 1 coverage is 146/184 (79.35%) after U-271–U-281. This is not the global A5 per-use consumer acceptance numerator.

## 2 January 2027 — U-280 disability parent and six impairment domains — ACCEPTED

The single unnumbered parent `DVA:s1-def:L182:disability` maps to six impairment domains (physical, sensory, communication, intellectual, mental and psychological). These are internal alternatives, not enacted paragraph children. The existing qualification retains moderate OR severe limitation, actual functional/daily-activity limitation, and impairment causation as cumulative limbs. Added exact parent-to-six-domain image and extraction of all three qualification limbs.

Source record: `source/stage1-section1-disability-source-unit-2027-01-02.md`. Corrected implementation exact-head CI [53278748639](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/53278748639) and documentation-synchronised CI [53278796779](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/53278796779) passed. U-280 is accepted.

## 2 January 2027 — U-279 Director-General parent source-unit mapping — ACCEPTED

The single unnumbered parent `DVA:s1-def:L180:director-general` maps to the existing `.justiceAndConstitutionalDevelopment` office constructor. The mapping does not identify an incumbent or import appointment/public-service law, and it keeps the defined title distinct from the separately named health and communications Director-General offices.

Source record: `source/stage1-section1-director-general-source-unit-2027-01-02.md`. Implementation exact-head full CI [53278313593](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/53278313593) and documentation-synchronised exact-head CI [53278596089](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/53278596089) passed. U-279 is accepted.

## 2 January 2027 — U-279 Director-General parent source-unit mapping — ACCEPTED

The single unnumbered parent `DVA:s1-def:L180:director-general` maps to the existing `.justiceAndConstitutionalDevelopment` office constructor. The mapping does not identify an incumbent or import appointment/public-service law, and it keeps the defined title distinct from the separately named health and communications Director-General offices.

Source record: `source/stage1-section1-director-general-source-unit-2027-01-02.md`. Implementation exact-head full CI [53278313593](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/53278313593) and documentation-synchronised exact-head CI [53278596089](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/53278596089) passed. U-279 is accepted.

## 2 January 2027 — U-280 disability parent and six impairment domains — IMPLEMENTED; VERIFICATION PENDING

The single unnumbered parent `DVA:s1-def:L182:disability` maps to six impairment domains (physical, sensory, communication, intellectual, mental and psychological). These are internal alternatives, not enacted paragraph children. The existing qualification retains moderate OR severe limitation, actual functional/daily-activity limitation, and impairment causation as cumulative limbs. Added exact parent-to-six-domain image and extraction of all three qualification limbs.

Source record: `source/stage1-section1-disability-source-unit-2027-01-02.md`. Implementation commit `5d45cea7432139f94f2ed46e1fc7486dc83209dd`; Main inventory repair `10c2481ba3ad695c5e0c36130fa4539aca4e3564` adds the missing executable output. Exact-head full CI pending after repair.

**Quantification:** U-280 adds one parent node under verification. Accepted detailed section 1 coverage is 143/184 (77.72%) after U-271–U-278; U-279 and U-280 would bring it to 145/184 (78.80%) after both documentation-synchronised acceptance gates. This is not the global A5 per-use consumer acceptance numerator.

## 2 January 2027 — U-279 Director-General parent source-unit mapping — IMPLEMENTATION ACCEPTED; DOCUMENTATION CI PENDING

The single unnumbered parent `DVA:s1-def:L180:director-general` maps to the existing `.justiceAndConstitutionalDevelopment` office constructor. The mapping does not identify an incumbent or import appointment/public-service law, and it keeps the defined title distinct from the separately named health and communications Director-General offices.

Source record: `source/stage1-section1-director-general-source-unit-2027-01-02.md`. Implementation commit: `6879e60ab16b6b55018ef189926792fe6beba1c3`. Exact-head full CI [53278313593](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/53278313593) passed all stages, including executable model inventory. Documentation-synchronised CI [53297530698](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/53297530698) passed at the full current documentation head.

**Quantification:** U-279 adds one parent node under verification. Accepted detailed section 1 coverage is 143/184 (77.72%) after U-271–U-278; U-279 will bring it to 144/184 (78.26%) after its documentation-synchronised acceptance. This is not the global A5 per-use consumer acceptance numerator.

## 2 January 2027 — U-278 electronic-disclosure parent and three statutory routes — ACCEPTED

The single unnumbered parent `DVA:s1-def:L168:disclose-by-means-of-an-electronic-communications-service` maps to the three existing send, store and link route kinds. The shared qualifying-service condition is preserved; store/link routes retain their qualifying-network and view/copy/download capability requirements. The model does not invent a same-network identity condition between the service's singular “electronic communication network” wording and the separately defined storage network.

Source record: `source/stage1-section1-electronic-disclosure-source-unit-2027-01-02.md`. Implementation exact-head full CI [53278148369](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/53278148369) and documentation-synchronised exact-head CI [53278261359](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/53278261359) passed all stages, including executable model inventory. U-278 is accepted.

**Quantification:** U-278 adds one accepted parent node. Accepted detailed section 1 coverage is 143/184 (77.72%) after U-271–U-278. This is not the global A5 per-use consumer acceptance numerator.

## 2 January 2027 — U-277 current-court parent source-unit mapping — ACCEPTED

The current unnumbered parent `DVA:s1-def:L157:court` maps to the existing DVA-only district magistrates-court qualification predicate. The superseded family-court alternative is not reintroduced. Added a one-entry source-unit inventory, canonical ID, exact predicate theorem, active-core import and executable Main inventory output. The three-state source lineage is recorded separately; no commencement interval is assigned and no proclamation content is imported.

Source record: `source/stage1-section1-court-source-unit-2027-01-02.md`. Implementation exact-head full CI [53277592573](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/53277592573) and documentation-synchronised exact-head CI [53277800825](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/53277800825) passed all stages, including executable model inventory. U-277 is accepted.

## 2 January 2027 — U-276 close-relationship parent source-unit mapping — ACCEPTED

The single unnumbered parent `DVA:s1-def:L120:close-relationship` maps to the five criterion constructors already linked to the five nested statutory units in U-251. Added a one-entry parent inventory, exact parent-to-five-criteria image, equality with the nested-unit image, and extraction of the existing provisional assessment contract. No U-083 interpretation was resolved and no numeric, cumulative or weighting threshold was introduced.

Source record: `source/stage1-section1-close-relationship-parent-source-unit-2027-01-02.md`. Corrected exact-head full CI [53277430545](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/53277430545) and documentation-synchronised exact-head CI [53277483370](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/53277483370) passed. U-276 is accepted.

## 2 January 2027 — U-275 clerk-of-the-court parent and included-role mapping — ACCEPTED

The single unnumbered parent `DVA:s1-def:L117:clerk-of-the-court` maps to the existing clerk and assistant-clerk role constructors. Both retain the same opaque appointment condition under the referenced Magistrates' Courts Act s 13. Added one-entry source-unit inventory, exact role image, appointment-condition projection, active-core import and executable Main output.

Source record: `source/stage1-section1-clerk-of-the-court-source-unit-2027-01-02.md`. Initial exact-head CI exposed a Main rendering defect; corrected exact-head full CI [53277430545](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/53277430545) and documentation-synchronised CI [53277483370](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/53277483370) passed. U-275 is accepted.

## 2 January 2027 — U-274 care-giver parent and two alternative routes — ACCEPTED

The single unnumbered parent `DVA:s1-def:L111:care-giver` maps to daily-needs responsibility OR substantial contact. Both alternatives retain the shared age-over-18, DVA protected-recipient-class and same-recipient identity gateway. The recipient's nested child/disability/older-person status evidence is bound to the same person.

Source record: `source/stage1-section1-care-giver-source-unit-2027-01-02.md`. Repaired implementation CI [53275372955](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/53275372955) and documentation-synchronised exact-head CI [53277483370](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/53277483370) passed. U-274 is accepted.

## 2 January 2027 — U-273 complainant parent — ACCEPTED

The single unnumbered parent `DVA:s1-def:L142:complainant` maps to the direct complainant and child-in-care model routes without inventing enacted paragraph children. The child-in-care route retains the under-18, care and qualifying-primary-complainant conditions; no separate domestic-relationship or domestic-violence requirement is added for the child.

Source record: `source/stage1-section1-complainant-source-unit-2027-01-02.md`. Documentation-synchronised exact-head full CI [53274942005](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/53274942005) passed. U-273 is accepted.

## 2 January 2027 — U-272 child parent — ACCEPTED

The single unnumbered parent `DVA:s1-def:L115:child` maps to the strict DVA predicate age less than 18. Age 17 is accepted and age 18 rejected. No external child-law category is imported.

Source record: `source/stage1-section1-child-source-unit-2027-01-02.md`. Implementation CI [53274639105](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/53274639105) and documentation-synchronised exact-head CI [53274707667](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/53274707667) passed. U-272 is accepted.

## 2 January 2027 — U-271 weapon parent and two alternative paragraphs — ACCEPTED

The weapon parent maps paragraph (a) to six opaque Firearms Control Act classes and paragraph (b) to one residual-object route excluding paragraph (a), with the enacted grievous-bodily-harm OR dangerous-wound threshold retained.

Source record: `source/stage1-section1-weapon-source-units-2027-01-02.md`. Implementation CI [53274227702](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/53274227702) and documentation-synchronised exact-head CI [53274415271](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/53274415271) passed. U-271 is accepted.

---

## 2 January 2027 — U-271 weapon parent and two alternative paragraphs — ACCEPTED

The weapon parent maps paragraph (a) to six opaque Firearms Control Act classes and paragraph (b) to one residual-object route excluding paragraph (a), with the enacted grievous-bodily-harm OR dangerous-wound threshold retained.

Source record: `source/stage1-section1-weapon-source-units-2027-01-02.md`. Implementation CI [53274227702](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/53274227702) and documentation-synchronised exact-head CI [53274415271](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/53274415271) passed. U-271 is accepted.

---

## 2 January 2027 — U-271 weapon parent and two alternative paragraphs — ACCEPTED

The weapon parent maps paragraph (a) to six opaque Firearms Control Act classes and paragraph (b) to one residual-object route excluding paragraph (a), with the enacted grievous-bodily-harm OR dangerous-wound threshold retained.

Source record: `source/stage1-section1-weapon-source-units-2027-01-02.md`. Implementation CI [53274227702](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/53274227702) and documentation-synchronised exact-head CI [53274415271](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/53274415271) passed. U-271 is accepted.

---

## 2 January 2027 — U-271 weapon parent and two alternative paragraphs — ACCEPTED

The weapon parent maps paragraph (a) to six opaque Firearms Control Act classes and paragraph (b) to one residual-object route excluding paragraph (a), with the enacted grievous-bodily-harm OR dangerous-wound threshold retained.

Source record: `source/stage1-section1-weapon-source-units-2027-01-02.md`. Implementation CI [53274227702](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/53274227702) and documentation-synchronised exact-head CI [53274415271](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/53274415271) passed. U-271 is accepted.

---

## 2 January 2027 — U-271 weapon parent and two alternative paragraphs — ACCEPTED; documentation-synchronised CI [53274415271](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/53274415271) passed.

The parent `DVA:s1-def:L580:weapon` maps two alternatives to seven weapon classes. Paragraph (a) contains six opaque Firearms Control Act classes; paragraph (b) is the residual-object route, expressly excludes paragraph (a), and retains the grievous-bodily-harm OR dangerous-wound threshold.

Source record: `source/stage1-section1-weapon-source-units-2027-01-02.md`. Implementation CI [53274227702](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/53274227702) passed, including executable model inventory. Documentation-synchronised exact-head CI pending.

**Quantification:** U-271 maps three nodes. Accepted coverage remains 133/184 (72.28%); if documentation acceptance passes, it will rise to 136/184 (73.91%). This is not the global A5 consumer acceptance numerator.

## 2 January 2027 — U-270 third-party-actor parent, three cumulative limbs and two nested routes — ACCEPTED

The parent maps three cumulative limbs: outsider status, respondent nexus and participation/aiding. Paragraph (c) has two nested alternatives. The outsider test requires absence across all six DVA domestic-relationship routes; the three respondent-nexus verbs remain alternatives.

Source record: `source/stage1-section1-third-party-actor-source-units-2027-01-02.md`. Implementation CI [53274057827](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/53274057827) and documentation/source CI [53274147965](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/53274147965) passed. U-270 is accepted.

**Quantification:** 133/184 nodes (72.28%) in accepted detailed tranches; 51/184 remain outside them. This is not the global A5 consumer acceptance numerator.

## 2 January 2027 — U-269 respondent parent, two alternative routes and common-object continuation — ACCEPTED

The respondent parent maps to direct commission/alleged commission and use/alleged use of a third-party actor. The unnumbered common-object continuation applies to both routes and is not a third route; both share the domestic-relationship gateway.

Source record: `source/stage1-section1-respondent-source-units-2027-01-02.md`. Corrected implementation CI [53273883200](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/53273883200) and documentation/source CI [53273957156](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/53273957156) passed. U-269 is accepted.

**Quantification:** 127/184 nodes (69.02%) after U-269; this is not the global A5 acceptance numerator.

## 2 January 2027 — U-268 sexual-abuse parent and non-limitation clause — ACCEPTED

The parent maps to four disjunctive effect routes; the trailing non-limitation clause separately proves that DVA qualification does not depend on whether conduct constitutes an offence under the referenced external Act.

Source record: `source/stage1-section1-sexual-abuse-source-units-2027-01-02.md`. Implementation CI [53273726237](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/53273726237) and documentation/source CI [53273957156](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/53273957156) passed. U-268 is accepted.

**Quantification:** 123/184 nodes (66.85%) after U-268; this is not the global A5 acceptance numerator.

## 2 January 2027 — U-260 economic-abuse parent, four routes and two nested coercion targets — ACCEPTED

The section 1 parent `DVA:s1-def:L250:economic-abuse` maps to four numbered paragraph routes (a)–(d). Paragraph (d) remains the parent of two nested coercion targets. The open-ended `otherIncluded` constructor is preserved as non-exhaustive “includes” evidence, not a fifth numbered paragraph.

Added typed route tags, forward/reverse source mappings, round-trip proofs, exact-image proof, explicit evidence-route projection, nested coercion-target mapping and active-core/Main inventory projections. Existing entitlement, necessity, permission, complainant-interest and coercion predicates remain unchanged.

Source record: `source/stage1-section1-economic-abuse-source-units-2027-01-02.md`. Implementation commit: `255ce697047f6f41ce209af655edcb3ea55aab15`. Exact-head full CI [53271702259](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/53271702259) passed at implementation head, including executable model inventory. Documentation/source synchronised head [53271793139](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/53271793139) also passed. U-260 is accepted.

**Quantification:** accepted detailed section 1 source-unit coverage is 62/184 nodes (33.70%); 122/184 (66.30%) remain outside the accepted detailed tranches. This is not the global A5 consumer acceptance numerator.

## 2 January 2027 — U-259 functionary parent and two paragraph source units — ACCEPTED

The functionary parent maps to two paragraph units. Paragraph (a) maps to six direct occupational/care routes; paragraph (b) maps to the separate s 2A(1) designation route. Added source IDs, exact-image proof, route-count proofs, active-core projection and executable inventory. Existing external qualification and identity conditions remain unchanged.

Source record: `source/stage1-section1-functionary-source-units-2027-01-02.md`. Implementation CI [53271484060](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/53271484060) and documentation/source synchronisation CI [53271564378](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/53271564378) passed. U-259 is accepted.

**Quantification:** 55/184 nodes (29.89%) were covered before U-260; this is not the global A5 consumer acceptance numerator.

## 2 January 2027 — U-258 child-exposure parent and two paragraph source units — ACCEPTED

The parent maps two sibling paragraph units: (a) seeing OR hearing domestic violence; (b) experiencing its effects. The three existing exposure modes are grouped without flattening the two-paragraph hierarchy. Shared intentionality, under-18 qualification and same-child/event identity remain unchanged.

Source record: `source/stage1-section1-child-exposure-source-units-2027-01-02.md`. Implementation CI [53271279969](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/53271279969) and documentation-synchronised CI [53271372350](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/53271372350) passed. U-258 is accepted.

**Quantification:** 52/184 nodes (28.26%) after U-258; this is not the global A5 consumer acceptance numerator.

## 2 January 2027 — U-257 domestic-violence parent and sixteen top-level forms — ACCEPTED

The parent maps sixteen top-level paragraph units bijectively to the sixteen DVA-only form constructors. Paragraph (i) remains the parent of two nested residence and workplace/study entry units, mapped separately to their premises groups. The residual harm/reasonable-belief condition remains confined to paragraph (j).

Source record: `source/stage1-section1-domestic-violence-source-units-2027-01-02.md`. Implementation CI [53270858825](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/53270858825) and documentation-synchronised CI [53271179394](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/53271179394) passed. U-257 is accepted.

**Quantification:** 49/184 nodes (26.63%) after U-257; this is not the global A5 consumer acceptance numerator.

## 2 January 2027 — U-256 domestic-relationship parent and six route source units — ACCEPTED

The parent maps six numbered alternatives bijectively to the six domestic-relationship routes. Close-relationship assessment and shared/formerly shared residence remain confined to route (f).

Source record: `source/stage1-section1-domestic-relationship-source-units-2027-01-02.md`. Implementation CI [53254109991](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/53254109991) passed. U-256 is accepted.

**Quantification:** 30/184 nodes (16.30%) after U-256; this is not the global A5 consumer acceptance numerator.

## 2 January 2027 — U-255 damage-to-property parent and two mechanism source units — ACCEPTED

The section 1 parent `DVA:s1-def:L159:damage-to-property` and numbered children (a) and (b) are now mapped explicitly: (a) wilful damaging/destruction; (b) threats to damage/destroy. Both share the four unnumbered property-nexus alternatives, retained as a separate typed inventory. Added forward/reverse source-unit mappings, round-trip proofs, exact-image proof, active-core projection `act_only_core_s1_damage_to_property_source_units_map_bijectively_to_mechanisms`, and Main inventory output listing the parent and child IDs. Existing same-actor, same-property, same-complainant, nexus and event regressions remain unchanged.

Source record: `source/stage1-section1-damage-to-property-source-units-2027-01-02.md`. Implementation commits: `a3d74ecb`, `fba7395a`, `2adef914`. Exact-head full CI [53253620066](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/53253620066) passed at source/matrix head `190ccc87b426110467b3e1d0a92ef62a1a0ae2ae`; documentation-synchronised head `8665879d76864864617c1792b3e58b77cc881322` passed [53253918104](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/53253918104), including executable model inventory. U-255 is accepted.

**Quantification:** six accepted detailed semantic tranches cover 20/184 definition-unit nodes (10.87%). U-255 adds three parent/child nodes under verification; if accepted, the explicit tranche count will be 23/184 (12.5%). This is not the global A5 accepted numerator.

## 2 January 2027 — U-254 controlling-behaviour parent and four illustration source units — ACCEPTED

The section 1 controlling-behaviour parent `DVA:s1-def:L146:controlling-behaviour` and its four nested units (a)–(d) are now mapped explicitly. The parent retains the dependence OR subservience effect gateway; the four child source units map bijectively to the four enacted “includes” illustrations. Added forward/reverse mappings, round-trip proofs, exact-image proof, active-core projection `act_only_core_s1_controlling_behaviour_source_units_map_bijectively_to_illustrations`, and Main inventory output listing all four canonical IDs. The examples remain illustrative, not mandatory; the existing predicate and positive/negative semantic tests are unchanged.

Source record: `source/stage1-section1-controlling-behaviour-source-units-2027-01-02.md`. Implementation commits: `fff9f8ec`, `f9ef2b81`, `f2e23648`. Exact-head full CI [53253202644](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/53253202644) passed at implementation head `8c6237d8a479bdeda07939c680fc154981af535d`; documentation-synchronised head `36fbe9d98e918d6629d1f5b2be03143eb32ff50b` passed [53253425897](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/53253425897), including executable model inventory. U-254 is accepted.

**Quantification:** five accepted detailed semantic tranches cover 15/184 definition-unit nodes (8.15%). U-254 adds five parent/child nodes under verification; if accepted, the explicit tranche count will be 20/184 (10.87%). This is not the global A5 accepted numerator.

## 2 January 2027 — U-253 communication definition parent source-unit reconciliation — ACCEPTED

The section 1 source unit `DVA:s1-def:L138:communication` is now explicitly identified in `DVAActOnly/Harassment.lean` and `Main.lean`. The existing model distinguishes the DVA's non-electronic “communication” class from the separately defined electronic-communication class and preserves the typed harassment event alternatives in paragraphs (c), (d), (h) and (i). Cross-class substitution is rejected and event identity is preserved. The residual “other means” medium is explicitly typed as `otherNonElectronicMeansOfImpartingInformationOrIdeas`, with positive and negative regressions.

The definition expressly applies to harassment; it is not extended to s 7(1)(gA), whose “communication” order term remains opaque. Source record: `source/stage1-section1-communication-source-unit-2027-01-02.md`. Implementation commits: `7d779a3c`, `3eb55d64`. Existing model CI [52283035544](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/52283035544) passed the typed-class regressions; exact-head full CI [53252134519](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/53252134519) passed at source head `4da37cacc0866cb1ab883dfe6623c930cd36dc98`, including executable model inventory. Documentation-synchronised exact-head CI remains required before U-253 is accepted.

**Quantification:** the four accepted detailed semantic tranches cover 14/184 definition-unit nodes (7.61%). U-253 adds one definition parent and U-254 adds five parent/child nodes under verification; if both are accepted, the explicit tranche count will be 20/184 (10.87%). This is not the global A5 accepted numerator.

## 2 January 2027 — U-252 coercive-behaviour parent source-unit reconciliation — ACCEPTED

The section 1 source unit `DVA:s1-def:L135:coercive-behaviour` is now explicitly identified in the active module and executable inventory. The existing DVA-only model preserves the two direction-specific routes, common compulsion/force condition and route-matched lawful-right condition. The active core exposes the two-route inventory and the no-invented-actor boundary. The form is consumed through the domestic-violence umbrella and typed complainant/respondent links in the s 4 allegation, s 5 interim-order and s 6 capture/final-order routes; a textual search miss outside s 1 is not treated as absence of typed use.

The definition itself does not identify an actor; no actor field is added. Respondent/third-party attribution remains at the separate respondent-evidence-link layer. The lawful-right condition and Act 14/2021 commencement remain opaque/unresolved. Source record: `source/stage1-section1-coercive-behaviour-source-unit-2027-01-02.md`. Implementation commits: `a4411a7a`, `5b78068b`. Exact-head full CI [53251707125](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/53251707125) passed at implementation/source head `f4197725643684ea169bcf3c6432729e39e6bc81`; documentation-synchronised head `792a77af8a21df2226070f5fdadd8069d2bd841f` passed [53251998295](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/53251998295), including executable model inventory. U-252 is accepted.

## 2 January 2027 — U-251 five close-relationship child source-unit mappings — ACCEPTED

The five nested source units under the section 1 “close relationship” definition are now mapped separately and bijectively to the five criterion constructors in `DVAActOnly/Relationships.lean`: paragraph (a) trust, (b) dependence/commitment, (c) length, (d) frequency and (e) intimacy. Paragraph (b) remains one criterion/source unit; no cumulative or alternative legal threshold is inferred.

Added forward and reverse source-unit mappings, two round-trip theorems, an exact five-unit inventory proof, active-core projection `act_only_core_s1_close_relationship_source_units_map_bijectively_to_criteria`, and executable Main inventory output listing all five canonical IDs. The existing assessment semantics remain unchanged; U-083's interpretation of “with regard to” and the terminal “or” remains open.

Source record: `source/stage1-section1-close-relationship-child-units-2027-01-02.md`. Implementation commits: `d53903da`, `7cd40aaf`, `5fb8bf14`. Exact-head full CI [53251314523](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/53251314523) passed at implementation/source head `a059d3f25b5825f5c00a2f715dbce318ef288a26`; documentation-synchronised head `e1dc7118696c24d7da702d18f16be3c21a46806c` passed [53251585249](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/53251585249), including executable model inventory. U-251 is accepted.

**Quantification:** the two earlier semantic tranches cover 8/184 definition-unit nodes (4.35%). U-251 adds five child units; the three accepted detailed semantic tranches now cover 13/184 (7.07%), with 171/184 nodes outside these tranches. This is not the global A5 accepted numerator.

## 2 January 2027 — U-250 section 5(1A)(a) Family Advocate identity and territorial-context integrity — ACCEPTED

The s 5(1A)(a) model previously represented the Family Advocate's external qualification and the proposition that the application court lies within that advocate's area as uncorrelated propositions. It now carries identity-bearing qualification facts and area facts. The qualification identity must equal the Family Advocate identity; the area record must identify both that advocate and the exact application court; and the court-within-area proposition must hold.

Added extraction theorems for the actor identity, court identity and area condition. Positive fixture updated. Negative regressions reject a different qualification person, false external qualification, different area advocate, different court, and false area condition. The referenced Mediation in Certain Divorce Matters Act remains opaque.

Source record: `source/dva-section5-family-advocate-identity-and-area-2027-01-02.md`. Implementation commits: `bf92ee43`, `56fc08b8`, `6fa2d306`. Exact-head full CI [53249985648](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/53249985648) passed every gate, including executable model inventory, at implementation head `6fa2d30698efa452c3ca4d270657bd2a0d489dcf`. Documentation-synchronised exact-head CI remains required before U-250 is accepted.

**Boundary:** U-250 is a bounded section 5(1A)(a) correction; it does not close A5/U-157, whole-Act Stage 1, Batch 16A–16F, legal/source/commencement holds or independent South African legal review.

## 2 January 2027 — U-249 section 5(1A)(b) designated social-worker identity continuity — ACCEPTED

The s 5(1A)(b) designated-social-worker investigation route previously carried a worker identity and an uncorrelated qualification proposition under Children's Act s 47. The route now carries both the canonical DVA s 17 social-worker registration evidence and identity-bearing opaque s 47 designation evidence. Both evidence identities must equal the same designatedSocialWorkerIdentity. This preserves the existing cumulative s 17 + s 47 treatment recorded in the section 1 coverage matrix; neither external Act is formalised.

Added extraction theorems for both identity joins. Positive fixture updated; negative regressions reject a mismatched s 17 identity, a mismatched s 47 identity, and failed s 47 qualification. The source record is `source/dva-section5-designated-social-worker-identity-2027-01-02.md`.

Implementation commits: `d30d67ba`, `418b545b`, `885165d2`. The first implementation run exposed a proof projection mismatch; it is retained as repair history. Corrected exact-head full CI [53249692654](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/53249692654) is the verification gate for code head `885165d276c7d343f91ebce43dd588d74e1bd519`; final acceptance requires executable model inventory and a passing documentation-synchronised exact-head run.

**Boundary:** this closes neither the 52-term/184-node A5 audit nor whole-Act Stage 1, Batch 16A–16F, source/commencement holds or independent qualified South African legal review.

## 2 January 2027 — U-248 protected-person identity continuity — ACCEPTED

The DVA-only model now binds protected-person status evidence to the identity of the person who is the subject of the relevant reporting, care or maintenance facts. Added DVASection1ProtectedPersonFacts and the canonical disability-evidence constructor. The identity equality is enforced in the section 2A and section 2B reporting predicates, the section 2B procedure and recipient links, care-recipient qualification, and section 7(4)(b) emergency-maintenance qualification. Section 2A protection/recipient links inherit the identity check through DVASection2AReportingTrigger. Section 4 on-behalf and functionary care-giver consumers were migrated. Main.lean's executable inventory now reports the identity-bound protected-person and social-worker paths.

Regression coverage includes positive child, disability and older-person status cases plus four mismatched-identity negative cases (s 2A, s 2B, care recipient and emergency maintenance). Identity-extraction theorems expose the joins. The external Older Persons Act qualification remains opaque.

Source/proof/test record: source/dva-section1-protected-person-identity-bound-consumer-2027-01-02.md. Implementation head 9274c502 passed exact-head full CI [53247920356](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/53247920356); documentation-synchronised head 1d57b13c passed exact-head full CI [53248355700](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/53248355700), including all 336 Lean modules and executable model inventory. Earlier proof/fixture/projection failures were corrected before the accepted head. U-248 is accepted.

**Boundary:** U-248 is a bounded consumer correction, not global A5/U-157 acceptance. The 184-node section 1 audit, whole-Act Stage 1, Batch 16A–16F, legal/source/commencement holds and independent South African legal review remain open.

## 2 January 2027 — U-247 social-worker functionary identity continuity — ACCEPTED

The active DVA-only social-worker functionary route no longer relies on an uncorrelated Prop. The canonical DVASection1SocialWorkerFacts lives in DVAActOnly/Definitions.lean and carries person identity plus an opaque external-registration qualification. DVASection1FunctionaryDetailedQualifies requires the nested evidence identity to equal the functionary identity. The simple section 1 functionary evidence constructor also consumes the typed record. Updated ss 2A, 2B, 4(3) and 18B(3) fixtures/consumers. Positive, wrong-person negative and failed-qualification regressions plus an extraction theorem are present.

Source: source/dva-section1-social-worker-identity-bound-functionary-2027-01-02.md. Exact-head full CI [53244045092](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/53244045092) passed at implementation/source/docs head de984411b396a613777d1129b1257d84a247e251. Import-boundary, whitespace, proof-hole, pinned-toolchain, complete Lean build and executable model inventory all succeeded. Earlier runs 53243340133 and 53243704379 exposed missing simplification steps in positive regression fixtures; those proof-script defects were corrected in commits 564716b6, d2f3720c and de984411. The failures remain visible as repair history. The documentation-synchronised U-247 head 7d5c58ae1b5314b1df499b0e76556a8ab46489ed passed exact-head full CI [53244562174](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/53244562174).

**Boundary:** U-247 closes only the identified social-worker identity-continuity defect and the four-node tranche recorded below. A5/U-157 globally, the remaining section 1 definition-unit audit, whole-Act Stage 1, Batch 16A–16F, source/commencement holds and independent legal review remain open.

---

## 2 January 2027 — continuation verification checkpoint

Live `main` head at pre-update inspection: `69a6f9a926183a8087e79ff0055026c1feab9d21`. Exact-head GitHub Actions run [53242137080](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/53242137080) completed successfully; its `build` job passed. This verifies the repository tree at that head, including the import-boundary, whitespace, proof-hole, pinned-toolchain, full-build and executable-model-inventory workflow. The next documentation commit must receive its own exact-head run before it is described as verified.

**Bounded status:** U-242–U-246 are ACCEPTED. The 52-term A5 inventory and 72/72 prescribed-use inventory are accepted as bounded inventories, not exhaustive definition-consumer closure. The 184 section 1 definition-unit consumer/proof/test audit, all-unit Stage 1 semantic acceptance, global Batch 16A–16F assurance, statutory/source holds and independent qualified South African legal review remain OPEN. Whole project: **IN PROGRESS — NOT COMPLETE**.

---

## Current verification checkpoint — 2 January 2027

**Latest accepted code head:** `e442ec32c7f88d80d2c121bfab09726fc48be143`; exact-head full CI [53239381599](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/53239381599) passed all gates, including executable model inventory. U-242 separately passed exact-head CI [53238935125](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/53238935125).

**Latest accepted service-evidence increment:** U-242–U-246, five of five bounded s 5/s 6/s 13 ordinary-service prescribed-evidence joins. The s 5(4)(a) no-order notice/application packet paths remain conditional on the court-directed clerk-service trigger. The Section 1 service-actor consumer matrix has been reconciled through U-246.

**Documentation verification:** the corrected documentation head `e1f0752009339a6e75d0e45da5a672f530cddd6a` passed exact-head full CI [53241874023](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/53241874023), including executable model inventory. The A5 candidate inventory is not represented as exhaustive per-use acceptance; the 184-node definition-consumer/proof/test audit remains open.

**Source currency:** U-055's s 6A commencement status was rechecked against the official Justice consolidated Act, R.117/2023 Gazette, South African Government Act 14 page and Ministerial reply. No later commencement instrument was located; this remains bounded negative evidence and s 6A is not assigned an effective date. Record: `source/section-6a-commencement-status-recheck-2027-01-02.md`.

**Whole-project status: IN PROGRESS — NOT COMPLETE.** Open gates: global Batch 16A–16F semantic-vacuity/identity/chronology assurance; A5/U-157 exhaustive per-use definition-consumer and semantic reverse-traceability acceptance; U-056/U-076/U-078/U-083/U-096/U-177 legal interpretation and commencement holds; s 6A commencement proof; independent qualified South African legal review; final exact-head CI.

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

## U-238 — s 11 publication trigger-independence — ACCEPTED

Three named regression theorems now cover the s 11(2)(a)/(b) trigger distinction: no discretionary direction means no extra court/interests-of-justice gate; no publication means no identity-publication breach; and the identity-publication restriction remains operative without a direction. Existing predicates unchanged. Source: `source/b2-s11-publication-independent-trigger-regressions-2027-01-02.md`.

Code head `062db1bac9e3a677be8f24094820c10054ea4cb9`; exact-head full CI [53226953447](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/53226953447) passed all gates, including executable model inventory. U-238 is accepted for this bounded regression. The s 11(2) commencement interval remains separately unresolved; U-096 is a distinct s 18(1) interpretation hold.

## Historical checkpoint — 2 January 2027: U-237 s 1 form inventory exhaustiveness

**Accepted code head:** `d16df4827da428a7dbefd2bdd2fe81fa9c2492d5`; exact-head full CI [53223416421](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/53223416421) passed every gate, including executable model inventory. The declared 16-form s 1 domestic-violence inventory is now proved duplicate-free and exhaustive over the declared form type. The section 1 matrix and source record were updated; the proof's limits are explicit: it does not establish that the declared type is legally exhaustive or close every definition consumer.

At this historical checkpoint, bounded work was recorded through U-237. Subsequent accepted increments U-238–U-240 are documented in the current checkpoints above. U-237's exact code head and CI remain recorded here as historical acceptance evidence.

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

## Current authoritative implementation checkpoint — 2 January 2027

**Latest accepted code head:** `c8b5b5208c852fa2bf0925219923770a036ab1c4`; exact-head full CI passed [53203950384](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/53203950384). **Current documentation/main head:** `89f7b827cad0d42dad11513adb62e5ff090b98b9`; exact-head full CI passed [53204519055](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/53204519055).

**Focused Batch 16 closures:** U-209 (section 7 order/court/party lifecycle integration and conditionality); U-210 (section 2B reporting/protection/procedure continuity); U-211 (section 2A reporting/protection active-core projection); U-212 (section 4A(11) expiry-report prescribed-information/manner active-core projection). Each is a bounded technical acceptance, not global Batch 16 completion.

**Still open:** Batch 16A–16F global actor/protected-person, order/court/proceeding, incident/document chronology, statutory alternatives/conditionality, semantic-vacuity/unused-fact and reverse-traceability assurance; U-157 substantive assurance; U-177 legal interpretation; retained statutory interpretation and commencement holds; independent qualified South African legal review. Project status remains **IN PROGRESS — NOT COMPLETE**. A green Lean build is not a legal-completeness certificate.

---

# Current authoritative completion worklist — 1 January 2027

**This section supersedes every historical unchecked item below.** The older checklist entries are retained as audit history and must not be treated as current tasks where a later acceptance record closes or supersedes them.

## Accepted programme work

- [x] AR-001–AR-093: all ten source/semantic batches accepted with per-unit source/model/test and reverse-traceability matrices.
- [x] A5 bounded inventory: 52 section 1 definition candidates inventoried with source-first candidate dispositions; 185 section 1 source units mapped; 72/72 prescribed-use sites joined; 46-hit domestic-violence umbrella scan accepted.
- [ ] A5/U-157 exhaustive consumer closure: every operative use of each definition linked to its active DVA-only predicate, proof/test and source/version record, with reverse declaration-to-source coverage. Candidate inventory and prescribed-use closure are not full consumer closure.
- [x] B1 whole-Act source hierarchy: 693/693 nested IDs and 27/27 Preamble/Schedule units reconciled; 720/720 locator paths mapped.
- [x] A1 technical source-evidence tranche: 35 current components / 49 version-operation rows, targeted Gazette image review and discrepancy dispositions accepted. Only the independent legal-review and source-boundary holds remain.
- [x] Batch 16 focused closures U-158–U-240, including actor/order/event identity corrections, semantic-vacuity dispositions, service lifecycle joins and the duplicate-free/exhaustive s 1 form inventory, as individually recorded in the Batch 16 increment.
- [x] U-027 closed for current-Act s 4/s 4A model and traceability scope against accepted Batches 12 and 13.

## Active technical work

### 1. Batch 16 global cross-section assurance — OPEN; 4/6 packages accepted

- [x] **16A — Actor/protected-person continuity:** 10/10 actor-role groups and 3/3 protected-person classes reviewed and accepted. U-177 same-actor/separate-actor legal interpretation remains open.
- [x] **16B — Order/court/proceeding continuity:** 12/12 lifecycle families reviewed and accepted. U-076 s 15 cross-reference and U-055 commencement holds remain open.
- [x] **16C — Incident/communication/evidence chronology:** 12/12 event/evidence families reviewed and accepted. U-078/U-083 and U-157 remain open.
- [x] **16D — Statutory alternatives and conditionality:** 11/11 high-risk route families reviewed and accepted; exact-head full CI [53349767155](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/53349767155) passed.
- [ ] **16E — Semantic-vacuity and unused-fact audit:** inspect all active predicates and consumers for tautologies, unused fields, disconnected facts, vacuous implications, duplicate definitions, unsupported propositions and unconsumed declarations. The active import graph reaches 201/201 tracked DVA-only modules (199 direct imports plus two transitive dependencies); reachability is not semantic-use acceptance.
  - [x] U-374 bounded correction: explicit qualification fixture inputs and removal of the s 5(7)(b) prescribed-notification default; global audit remains open.
  - [x] U-375 bounded correction: capture-consumer fixture requires explicit clerk qualification and stored-repository identity; global audit remains open.
  - [x] U-376 bounded audit: 11/11 conditional event-identity sentinel families reviewed; s 4A(10) and s 5(2) zero-identity negative regressions added; exact-head full CI [53352266587](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/53352266587) passed.
  - [x] U-377 bounded consumer-edge audit: 2/2 s 2A/s 2B report-identity chains traced across procedure, prescribed evidence, recipient and protection consumers; zero/no-report branches remain conditional.
  - [x] U-378 s 7(4) active-core correction: civil-judgment-effect projection now requires full s 5/s 6 protection-order lifecycle and same-order/court/party join; exact-head full CI [53354177557](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/53354177557) passed.
  - [x] U-379 false-positive disposition: retained `DVASection1CaptureConsumerFacts.consumerKind` after confirming its cross-module consumers in `Section4CaptureLifecycle.lean` and `Section13Section5LifecycleJoin.lean`; the same-module scan was insufficient.
  - [x] U-380 bounded classification: harassment s 1(1)(b) conversation/information facts are intentionally non-gating; educator activity is type-level and extracurricular appointment is an inclusive non-gating fact.
  - [x] U-381 minister-consumer audit: removed unconsumed s 9(3)(b)(i) determination-reference metadata and bound s 18(2) National Director qualification to the identified person; exact-head full CI [53355087351](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/53355087351) passed.
- [ ] **16F — Final correction and acceptance:** for each confirmed defect, update source disposition, predicate, active-core projection, positive/negative/boundary regressions and reverse traceability; exact-head full CI must pass.

### 2. U-185 — s 5–6 event-correlation and application continuity — CLOSED; exact-head full CI passed

Triggered s 5(7)(b)–(c), s 5(8)(b), s 6(2A), s 6(2B) and s 6(6)(a) event/date/order identity gates, positive extraction and zero-sentinel rejection regressions are implemented. The s 5(4)(a)–(c) lifecycle binds the lifecycle identity to the underlying s 4 application, the prescribed service link and the s 5(4)(b) notification record/application identity. Wrong-application regressions reject mismatches. Exact-head full CI passed at `c9c49fc2addb0fc56962bd53fa5253492b771340` ([workflow 53188536560](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/53188536560)). See `source/b2-s5-s6-event-correlation-integrity-2027-01-01.md`.

### 3. U-157 whole-Act assurance — PARTIALLY CLOSED

The structural 720/720 locator mapping is accepted. Remaining work is substantive reverse assurance: verify every operative source unit against its active predicate/test or reasoned non-formalisation, and complete the cross-section semantic-vacuity/identity/source-version audit. Do not redo accepted row mapping absent a demonstrated defect.

## External legal and commencement gates

- [ ] **Independent South African legal review:** obtain a suitably qualified reviewer independent of the repository author; record scope, reviewer, date, findings and dispositions. This is not self-certifiable by CI.
- [ ] **U-083:** obtain legal interpretation of the s 1 “close relationship” five-factor criteria and retain/revise the provisional model only on reasoned authority.
- [ ] **U-078:** obtain legal interpretation of the s 1 harassment paragraph (a) trailing belief clause.
- [ ] **U-096:** obtain legal interpretation of the s 18(1) trailing authorisation proviso scope.
- [ ] **U-177:** obtain legal interpretation of whether the s 6(5) common actor phrase requires one natural person across both recipient-specific service acts or permits separately qualified actors.
- [ ] **U-076:** retain the literal s 15(2)(c)–(d) cross-references and obtain reasoned legal disposition; do not silently transpose them.
- [ ] **U-056 and other temporal holds:** resolve case-sensitive transitional applicability only with qualified legal analysis and permitted authoritative evidence.
- [ ] **U-055 / s 6A:** establish commencement only if an authoritative proclamation within the permitted source boundary is produced. Do not infer commencement from development or appointment milestones.
- [ ] **Other commencement/effective-interval holds:** preserve explicit unresolved intervals where Act 14/2021 s 28(1), transitional provisions or external instruments are outside the admitted corpus.
- [ ] **U-059 / U-082 evidence boundary:** retain real-world identity/authentication, external completeness and repository-operational evidence as limitations unless independently sourced and verified.

## Final release gate

- [ ] Exact-head full CI passes on the final code and documentation commit: DVA-only import boundary, whitespace, proof-hole scan, pinned Lean/Lake resolution, complete Lean build and executable model inventory.
- [ ] All Batch 16A–16F acceptance criteria and U-157 substantive assurance are closed or explicitly dispositioned.
- [ ] Independent legal review and every legal/commencement hold are recorded with a reasoned outcome.
- [ ] Publish a versioned release only after the preceding gates pass. Until then, project status remains **IN PROGRESS — NOT COMPLETE**.

---

**Historical checklist below:** retained for audit provenance only. Its unchecked items are superseded by this authoritative worklist and later acceptance records above.

## 1 January 2027 — current implementation checkpoint

**Latest accepted code head:** `4d54b805537615c68c29e99a451ff736c0dad21a` on `main`. Exact-head full CI [53174571034](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/53174571034) passed every gate: DVA-only import boundary, whitespace validation, proof-hole scan, Lake resolution, full Lean build and executable model inventory.

**Batch 16 focused closures:** U-180 structural inventories; U-181 conditional s 4A(9)(a) notification/forwarding event identities; U-182 conditional s 4(2) clerk-information event identity; U-183 positive s 8(3) affidavit/existing-warrant/further-warrant correlation identities on the triggered branch; and U-184 positive s 4A(8) service-event identities for both mandatory recipients. These identifiers are internal correlation metadata, not real-world identity/authentication proofs or additional statutory duties. The s 4A(8) model permits the two recipients' services to share an event token.

**Accepted foundation:** AR-001–AR-093; A5's 52-term candidate inventory/source-first dispositions and 72 prescribed-use joins (bounded slices; exhaustive consumer closure remains open); AR-011–AR-030; 18 Preamble/Arrangement units; 185 section 1 source units; and 720/720 source-path mappings.

**Still open:** Batch 16A–16F global actor/protected-person, order/court/proceeding, event/document chronology, statutory alternatives/conditionality, semantic-vacuity and reverse-traceability review; U-157 assurance; retained legal/commencement holds; and independent qualified South African legal review. The project remains **IN PROGRESS — NOT COMPLETE**.

# Current Act completion checklist

**Review date:** 2 January 2027  
**Sole target:** the current operative text of South Africa's Domestic Violence Act 116 of 1998, as amended and updated.  
**Binding scope:** [DVA Scope Mandate](DVA_SCOPE_MANDATE.md) and [Current Act baseline](CURRENT_ACT_BASELINE.md).  
**Status:** IN PROGRESS — NOT COMPLETE.

## 1. Current accepted implementation head

Latest accepted code head: `685c9ee2c69ec71cc08bb82625053f7669555ede`. Exact-head full CI [53171768001](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/53171768001) passed the DVA-only import boundary, whitespace validation, proof-hole scan, Lake resolution, full Lean build and executable model inventory. The active s 1 court definition, s 11, s 12, s 15, s 16 and s 17 models target the current operative Act only; superseded harassment/emotional-abuse models and historical selectors are excluded from the active DVA-only core. External Acts remain opaque.

## 2. Statutory coverage checkpoint

The completion denominator is the current Act's operative units: Preamble, long title, definitions and interpretation, sections 2–22, and the Schedule, subject to express repeal and commencement limitations established by permitted Act text. The 693 nested-register IDs, 27 Preamble/Schedule units, 720 source-path mappings and 93 ActRule rows are audit-navigation structures, not legal-completion percentages or substitutes for semantic acceptance.

| Current Act unit | Existing model/evidence | Remaining acceptance work |
|---|---|---|
| Preamble / long title | Structural/source inventory exists | Final source-unit and semantic traceability reconciliation |
| s 1 — definitions and interpretation | Extensive semantic declarations, types, predicates and cross-reference representations; 52 candidate terms inventoried; the master prescribed-use inventory covers 72 operationally joined sites across ss 2, 2A, 2B, 3, 4, 4A, 5, 5A, 5B, 6, 8, 9, 10 and 13. The s 19(1)(a) and (d) references are classified as regulation-authority scope references, not consumer sites; s 19(1)(e) uses the verb “prescribe”. U-107 is resolved. The wider section 1 definition-consumer audit remains open | A5 definition-consumer closure for all remaining terms; current-source/effective-status reconciliation. U-083 remains a reasoned provisional interpretation; U-084 typed harassment communication evidence is resolved; s 1(1) third-party actor outsider evidence now has six identity-bound route records and DVA-only consumer integration. Independent legal review remains Stage 10 |
| s 2 — duties of SAPS and clerks | s 2 notice-information and explanation-manner consumers are bound to distinct operational identities and conditional triggers; s 2A and 2B prescribed report form/manner are report-identity bound | Paragraph-level source-to-model disposition and independent review |
| s 3 — arrest | Current arrest framework modelled; s 3 prescribed list and prescribed-information notice are bound to separate list/notice identities and the disjunctive statutory gateway | Source-to-predicate and boundary review |
| s 3A — entry into private residence | Private-residence entry gateway modelled; CPA reference opaque | Current-source and commencement-status closure; no CPA test imported |
| s 4 — applications | Direct/representative routes, jurisdiction, identities, child routes, clerk information, capture and submission substantially modelled; s 4(1)(a) application form/manner, s 4(2) clerk-information manner and s 4(7)(a) prescribed-information capture are operationally joined to application, clerk-event and capture-document identities; the s 4(2) event token must be positive only when the unrepresented-recipient trigger applies, with zero rejected on that triggered path (U-182) | Close independent s 4(4) child-route boundary and all current subsection source dispositions |
| s 4A — electronic applications | All twelve subsections represented; ten prescribed-use sites are joined in `DVAActOnly/Section4APrescribedLink.lean`; s 4A(9)(a) triggered outcome-notification, service-notification and certified-copy-forward events require positive correlation tokens, while token reuse remains permitted (U-181); exact-head full CI [53033913564](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/53033913564) passed at `5c0fa0ed3e6eece01dbb3481331be1b52f13ab9b` | Final source-unit and operative-boundary reconciliation |
| s 5 — interim protection orders | Twelve prescribed-use sites now join the interim-order, directed-service, clerk-notification, show-cause, complainant-service and police-forwarding consumers in `DVAActOnly/Section5PrescribedLink.lean`; exact-head full CI [53028706335](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/53028706335) passed at `5c0fa0ed3e6eece01dbb3481331be1b52f13ab9b` | Complete s 5 subsection source/semantic review, reverse traceability and capture-lifecycle reconciliation |
| s 5A — witness subpoena, warning and offence | The subpoena's prescribed-manner condition is joined to the s 1 definition through `DVASection5ASubpoenaPrescribedLinked`; exact-head full CI [53026803279](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/53026803279) passed at `74a753c9516ed52c60f145fd9c8753e0cc7cd681` | Complete provision-by-provision source/semantic closure; warning/offence boundaries and reverse traceability |
| s 5B — electronic service providers | Provider duties, removal orders, register, costs, response and offence interfaces substantially modelled; s 5B(11) routes composed with s 17(3); all 19 prescribed-use constructors are joined to operational records with identity continuity. | Remaining subsection-level source proof, reverse traceability and extension/cancellation cross-scenario review |
| s 5C — reciprocal orders | Reciprocal protection-order model and court links exist | Final current-source and semantic reconciliation |
| s 6 — final protection orders | Nine prescribed-use sites join three final-order form routes, two return-date notification routes, final-order service and police forwarding in `DVAActOnly/Section6PrescribedLink.lean`; exact-head full CI [53028706335](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/53028706335) passed at `5c0fa0ed3e6eece01dbb3481331be1b52f13ab9b` | Complete subsection source/semantic reconciliation, reverse traceability and capture lifecycle review |
| s 6A — repository administrator | Appointment, qualifications, administrative duties, consultation and repository identity modelled | Commencement remains unestablished within the permitted source corpus; do not assign an effective date |
| s 7 — terms and conditions | Prohibitions, monetary relief, housing, children, address protection, substance-abuse enquiry and other remedies substantially modelled. Accepted current-Act refinements include s 7(1)(d)/(g) specified-part target identity; (f)/(h) order-target identity and kind-specific workplace/study qualification; (gA) communication/order context; s 7(2) base-order dependency, cumulative paragraph (a) terms, (a)(ii) destination identity and (b) relevant-station identity/approach requirement; s 7(3) payer/residence identity; s 7(4A) evidence/prosecutor/report chain; s 7(5) address protections; s 7(6) contact branches; and s 7(7) refusal/limited-period rules. U-108–U-123 are resolved as bounded current-text corrections by exact-head CI, subject to AR-050's full nested-unit review. | Complete nested-unit source, semantic and reverse-traceability review remains open under AR-050; verify every current subsection, proviso, branch, actor and identity join before closure. |
| s 8 — warrant and breach response | Four prescribed-form sites join warrant authorisation, further-warrant affidavit, breach affidavit and written notice in `DVAActOnly/Section8PrescribedLink.lean`; exact-head full CI [53028533593](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/53028533593) passed at `84638419042d7693bd114178b37f8e67da83cde6` | Complete subsection source/semantic reconciliation, reverse traceability and current-text boundary review |
| s 9 — seizure of weapons | Weapon seizure, custody, return, forfeiture and firearm follow-up formalised; s 9(4)(a) prescribed notification manner is bound to the actual notification event and final-order identity | Final source/legal-effect reconciliation; external FCA content remains opaque |
| s 10 — variation / setting aside | Notice, material change, good cause, service and outcome modelled; prescribed application manner and outcome notice are bound to the application/notice event and same s 6 order | Final source/traceability reconciliation |
| s 11 — proceedings and publication | Current attendance/publication restrictions and identity protection modelled | Final current-source and reverse-traceability reconciliation |
| s 12 — jurisdiction | All eleven current complainant/respondent/cause-of-action connections are enumerated; the five complainant and five respondent routes bind the DVA s 1 party identity and selected basis to the court-area evidence; the cause-of-action route remains independent. The s 12(2) no-minimum-period rule covers all ten party-side connections and excludes cause of action; s 12(3) Republic-wide enforceability has proof/regression anchors | Current-text commencement interval remains unresolved where the permitted Act corpus does not establish it; final reverse-traceability and independent legal review |
| s 13 — service | Ordinary s 13(1)(a) service is joined to the s 5(2) interim order, s 5(4)(a) show-cause notice and application/affidavit packet, s 6(5)(a) respondent original order and s 6(5)(b) complainant certified copy/original warrant (U-232–U-246). The s 5(4)(a) service branches remain conditional on the court-directed clerk-service trigger. Each ordinary-service path now binds typed s 1 prescribed-manner evidence to the exact service facts, document and event (U-242–U-246); s 13(1)(b) shared-residence personal service and prescribed evidence remain bound to the same affected-recipient/event/document record (U-231); s 13(1)(c) alternative-service branches remain separately joined to s 5 and s 6 documents (U-228–U-230); fee-assistance beneficiary/document links remain modelled | U-242 exact-head CI [53238935125](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/53238935125) and U-243–U-246 [53239381599](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/53239381599) passed all gates, including model inventory; earlier U-231–U-241 acceptance evidence remains in the dated source records. Substituted s 13(1) effective interval remains unresolved under the permitted source boundary; complete A1 current-source, nested-unit semantic and reverse-traceability reconciliation remains open |
| s 14 — representation | Permissive entitlement binds representative to the party and binds party and representation to the same proceeding | Same-proceeding identity increment accepted at exact-head CI 52553541455; final source/traceability reconciliation |
| s 15 — costs | Current four-category mandatory respondent costs and discretionary costs are modelled; s 15(1) discretionary order binds the assessed party to the costs-order target | Party-identity regression and permitted-source interval correction accepted at exact-head CI 52553664054; commencement status unresolved where not established by permitted Act text; final source/traceability reconciliation |
| s 16 — repeal and transitional references | Only the current amended appeal/review cross-references are represented; external Acts remain opaque | Final source/traceability reconciliation |
| s 17 — offences and penalties | Current offence/penalty paragraphs, internal offence links and s 17(3) actor classes/penalty limits substantially modelled; s 17(1) connector and penalty mapping are current-only and no historical text selector remains active | U-096; authorisation proviso; current-source and penalty reconciliation |
| s 18 — prosecution and reporting | Prosecution safeguards, authorisation, consultation, SAPS instructions, non-compliance and parliamentary reporting substantially modelled | U-096 and remaining interpretation/source questions; external prosecution/disciplinary law excluded |
| s 18A — clerk directives | Director-General, issue/amend/withdraw, prior parliamentary submission, Gazette publication and compliance/discipline modelled | Final traceability/source reconciliation; actual directive content excluded |
| s 18B — functionary directives | Minimum statutory categories, child categories and discipline modelled | Final reconciliation; actual directive content excluded |
| s 19 — regulations | Regulation-making power, six subject categories, consultation and parliamentary constraints modelled | Final reconciliation; regulations themselves excluded |
| s 19A — parliamentary reporting | Deadlines, reporting authority, failure reports, continuing reports and late-submission validity modelled | Source/effective-date reconciliation |
| s 20 — amendment of other laws | Four Schedule rows and five provision-level targets are literalised; each incorporated row is bound to its non-empty third-column instruction. Five DVA-side interfaces model only the Schedule's contribution, with positive/negative regressions; external enactments remain opaque. | Final source/reverse-traceability reconciliation and full cross-section semantic review |
| s 21 — repeal and savings | Active DVA-only model enumerates the five repeal targets and implements the three s 21(2) deeming classes with matching statutory verbs; no pending-at-commencement condition is imposed. U-081 resolved semantically. Exact-head full CI [52951989926](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/52951989926) passed at `7a7babd722838e775bad76ff06a1456d88f49c2e`. | Complete source/reverse-traceability reconciliation and whole-Act semantic closure |
| s 22 — short title and commencement | Exact short title, presidential-proclamation gateway, Gazette-publication gateway, date-presence condition and guarded optional date projection are formalised in `DVAActOnly.ClosingProvisions`; positive/negative regressions passed exact-head CI [52554837491](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/52554837491) | Exact source locator/reverse traceability, effective-date evidence (no date assigned), and independent legal review remain open |
| Schedule | Four literal amendment instructions represented; external Act content not imported | Final source-unit and s 20 reconciliation |

## 3. Mandatory completion gates

- [ ] **Current text/source reconciliation:** every operative current Act unit is grounded in Act 116 or the amending-Act provision that produces its present wording. Keep only minimum amendment provenance. No historical semantic model, historical chronology or pre-amendment deliverable.
- [ ] **Source hierarchy:** complete provision/subsection/paragraph/proviso/Schedule structure, including unnumbered operative text, with exact locators and a reasoned disposition for each unit.
- [ ] **Semantic acceptance:** for every current operative unit, model its actual actor, authority, modality, trigger, conditions, exceptions, discretion, timing and consequence; explicitly justify any non-formalised wording.
- [ ] **Positive/negative/boundary evidence:** cover every material branch and prevent unsupported conditions, missing conditions, identity substitutions and contradictory states.
- [ ] **Cross-section integrity:** bind shared parties, courts, applications, orders, records, service events, deadlines and remedies where the Act itself requires continuity.
- [ ] **Forward and reverse traceability:** every active declaration and test maps to exact permitted DVA text; every operative DVA unit maps to an active predicate/test or a reasoned non-formalisation. Remove orphaned and externally grounded declarations from the active path.
- [ ] **Semantic-vacuity review:** inspect active predicates and consumers for unused fields, tautologies, vacuous implications, unsupported propositions, over-broad quantification and inconsistent identities.
- [ ] **Current-law boundary:** retain only current operative text and unresolved commencement distinctions necessary under the permitted Act corpus. External references remain opaque; no excluded instrument supplies substantive meaning or commencement proof.
- [ ] **Exact-head verification:** full pinned Lean build, proof-hole scan, scope/import boundary, whitespace and executable model inventory must pass on the exact final code/documentation head.
- [ ] **Independent review and release:** obtain independent review of the DVA-only formalisation, record unresolved limitations, then publish a versioned release only when all preceding gates pass.

## 4. Current known unresolved matters

- **U-108:** RESOLVED on the current enacted text. When paragraph 7(2)(a) is selected, the single order requires both subparagraph (i) and (ii) components joined by “and”. Independent negative regressions reject omission of either component; paragraph (b) remains a separate route. Exact-head full CI [52953197705](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/52953197705) passed. See `source/dva-section7-2-conjunction-current-text-disposition-2026-12-31.md`.
- **Commencement-sensitive text:** where an amending Act requires a proclamation but the permitted Act text does not state the date, the interval remains unresolved. Do not import the proclamation.
- **Whole-Act review:** AR-050–AR-068 and other open ActRule units remain subject to nested-unit semantic/source/reverse-traceability acceptance as recorded in the aggregate plan and issue register. A green build is necessary but not sufficient.

## 5. Accepted section 7 increments (current Act only)

- s 7(1)(d)/(g): specified parts are bound to the same shared residence; DVA residence-definition links are enforced.
- s 7(1)(gA): electronic-communication term is bound to a qualifying s 7(1) protection-order context and same order/respondent identities.
- s 7(2): an additional condition requires a qualifying s 7(1) context and an actually made base order, with same-order/party/court identity.
- s 7(5)(a): each included address/contact-detail class must be individually necessitated by the order's terms.
- s 7(5)(c): child-address disclosure is bound to the same protection order, complainant and protected person; the s 7(4A)(e) nested record is joined to the same appearance order. Physical, home and work address and age-boundary regressions pass.
- s 7(6): refusal and contact-order outcomes are mutually consistent; contact conditions are permitted only on the contact-order branch and only when court-specified.
- s 7(7)(a): refusal protection covers protection orders, conditions and other section 7 orders.
- s 7(7)(b): the opportunity to seek relief is linked to the same opaque other-law identity without imposing an unsupported requirement that the order expressly cite that law.

Current-unit source-to-model matrix: `source/dva-section7-current-act-source-to-model-matrix-2026-12-31.md`. Source notes and exact-head CI evidence are recorded in `source/dva-section7-*.md`, `docs/TRACEABILITY.md`, `docs/COMPLETION_PROGRESS.md` and `docs/UNRESOLVED_ISSUES.md`. AR-050 remains open.

## 6. Explicit exclusions from the completion denominator

Do not add, extend or count work on DVA regulations, prescribed court forms, actual directives, National Instructions, Legal Aid rules/manuals, external statutes, case law, policies, administrative procedures, delegated instruments or historical Act versions. A DVA provision that refers to one of these remains in scope only as the DVA's own literal requirement or an opaque external symbol. Existing excluded code and records remain quarantined, not active completion evidence.

## 7. Execution order

1. Finish the remaining current-Act source-unit and semantic audit in the order in the aggregate plan.
2. Close each nested unit only after source grounding, active-model alignment, regression evidence and reverse traceability are complete.
3. Reconcile the full Act's cross-section identity and state invariants.
4. Complete the active-code semantic-vacuity audit and current-law scope check.
5. Reconcile all documentation to the accepted code head and pass exact-head CI.
6. Obtain independent review and make the release decision.

This checklist supersedes the former broad-scope checklist. It is the controlling current-Act status register; the old file is retained only as repository history and is not a completion denominator.


## 31 December 2026 — accepted s 7(6)/(7) refinements

- [x] **s 7(6):** refusal and contact-order outcomes are mutually consistent; conditions belong only to the contact-order branch and must be court-specified when present. U-114 resolved.
- [x] **s 7(7)(a):** separate negative regressions cover refusal of a protection order, condition and other section 7 order merely because other remedies exist. U-115 resolved.
- [x] **s 7(7)(b):** no unsupported requirement that the order expressly cite the other relevant law; the afforded opportunity is bound to the same opaque law identity. U-113 resolved.

Source notes: `source/dva-section7-6-contact-decision-branch-2026-12-31.md`, `source/dva-section7-7a-refusal-target-coverage-2026-12-31.md`, `source/dva-section7-7b-opportunity-law-identity-2026-12-31.md`. Exact-head full CI [52948996505](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/52948996505) passed for the s 7(6)/(7) branch refinements. U-108 was subsequently resolved on the current enacted conjunction by exact-head full CI [52953197705](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/52953197705). AR-050 remains open for the full section 7 audit.


## 31 December 2026 — s 21(2) current-Act semantic correction

- [x] **s 21(2):** active predicate requires predecessor-Act origin and exactly one of the three named statutory classes with its matching verb; it does not add a pending-at-commencement condition absent from the enacted wording. U-081 resolved semantically.
- [x] **Verification:** exact-head full CI [52951989926](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/52951989926) passed the full Lean build and executable model inventory on the corrected core projection.

The predecessor enactment is not formalised; it is treated only as the opaque Act identified by current DVA s 21.


## 31 December 2026 — s 7(2)(a) cumulative terms

- [x] **U-108:** the current text's paragraph (a) single order contains subparagraphs (i) and (ii) joined by “and”; both terms are required when that paragraph (a) order is imposed. The model no longer offers an either-term interpretation. Independent negative regressions reject omission of either component. Source: `source/dva-section7-2-conjunction-current-text-disposition-2026-12-31.md`.
- [x] **Verification:** exact-head full CI [52953197705](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/52953197705) passed at code head `0d35d4a31e7baf27d9cbbfc66f854b367d6d1a20`, including full Lean build and executable model inventory.


## 31 December 2026 — s 7(3) payer/residence identity regression acceptance

- [x] Section 7(3) negative regressions reject a payment obligation borne by someone other than the respondent and a payment residence different from the shared residence covered by the s 7(1)(c) prohibition. Positive rent-only, mortgage-only and combined cases remain.
- [x] Exact-head full CI [52953675251](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/52953675251) passed at code head `8b70a7a1186cc1c02fe31666d6c6c940d753c551`, including full Lean build and executable model inventory.

Source: `source/dva-section7-3-housing-payment-identity-2026-12-31.md`. AR-050 remains open for the wider section 7 audit.


## 31 December 2026 — s 7(4A)(c) actor-identity correction

- [x] The report-acquiring prosecutor is bound to the same prosecutor whose relevant-court attachment is established; a negative mismatch regression is present and the core projection exposes the equality.
- [x] Exact-head full CI [52955273333](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/52955273333) passed; U-116 resolved.


## 31 December 2026 — s 7(4A)(a) evidence identity

- [x] Evidence is bound to the same section 6 hearing, protection order and respondent as the appearance order. Three separate negative regressions reject each mismatch; the core projection exposes all three equalities.
- [x] Exact-head full CI [52955273333](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/52955273333) passed at code head `c9d06582f0ae6d0449ecff15b3cd24b5e3364c71`, including full Lean build and executable model inventory.


## 31 December 2026 — current section 16 appeal/review cross-reference

- [x] The active section 16 module now represents only the current amended statutory references to the Magistrates' Courts Act 1944 and Superior Courts Act 2013. It binds application of those DVA-named cross-references to proceedings under the DVA and the same proceeding identity.
- [x] The external Acts remain opaque; no external jurisdiction, appeal, review or procedural test is imported. Superseded wording is not an active model target.
- [x] Exact-head full CI [52955870508](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/52955870508) passed at code head `c655531afc079fcb2caa280b2e8e8e914d06163f`, including full Lean build and executable model inventory.

This closes the bounded section 16 model correction, not the whole section 16 source/reverse-traceability gate or whole-Act completion.


## 31 December 2026 — s 7(1)(f)/(h) target identity audit

- [x] Paragraph (f): target place identity is bound to the place identity named by the protection order.
- [x] Paragraph (h): other-act identity is bound to the act identity specified in the protection order.
- [x] Negative regressions reject each mismatch; core projections expose both equalities.
- [x] Exact-head full CI [52974413882](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/52974413882) passed at code head `0cfe4ff6e866bdce50665ce4fdaac14a487427cf`.

Source: `source/dva-section7-1-f-h-order-target-identity-2026-12-31.md`. This bounded correction does not close AR-050's remaining section 7 nested-unit review.


## 31 December 2026 — s 7(1)(d)/(g) specified-part target identity

- [x] Paragraph (d): the specified part is bound to the same part identity named by the protection order, as well as to the same shared residence.
- [x] Paragraph (g): the specified-part branch binds the part to the order target and shared residence; the whole-residence branch excludes a specified-part target.
- [x] Negative regressions reject mismatched order-target identities in both routes; existing residence-parent identity regressions remain.
- [x] Exact-head full CI [52976408661](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/52976408661) passed at code head `57c8943c4efcfcbff7c8d3da6f6d122086fcf9b9`.

Source: `source/dva-section7-1-d-g-order-target-identity-2026-12-31.md`. U-119 is resolved. AR-050 remains open for the wider section 7 nested-unit review.


## 31 December 2026 — s 7(2)(b) relevant police station recommendation

- [x] The recommendation identifies the relevant police station and binds it to the station the complainant is recommended to approach.
- [x] The recommendation expressly requires the complainant to approach that relevant police station.
- [x] The investigation purpose remains prosecution of the respondent; the recommendation is not treated as an order to prosecute.
- [x] Negative regressions reject a mismatched station and omission of the approach-to-station element.
- [x] Exact-head full CI [52977027017](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/52977027017) passed at code head `ef296e14e1fcfd072b3584437765e0301c7c85bf`.

Source: `source/dva-section7-2-b-police-station-recommendation-2026-12-31.md`. U-120 is resolved; AR-050 remains open for full section 7 closure.


## 31 December 2026 — s 7(2)(a)(ii) accompaniment destination identity

- [x] The accompaniment destination identity is bound to the specified place in the order term.
- [x] The existing DVA peace-officer, complainant, accompaniment and personal-property assistance requirements remain.
- [x] Negative regression rejects a different accompaniment destination.
- [x] Exact-head full CI [52977533378](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/52977533378) passed at code head `a4b48c88dc4e0cff021383d32664625bd3e2eb83`.

Source: `source/dva-section7-2-a-ii-accompaniment-destination-2026-12-31.md`. U-121 is resolved; AR-050 remains open for full section 7 closure.


## 31 December 2026 — s 7(7)(b) named Maintenance Act reference and s 7(7)(a) refusal facts cleanup

- [x] s 7(7)(b) explicitly represents the Maintenance Act, 1998, named in the current DVA text, while retaining an opaque constructor for other relevant laws. The opportunity is bound to the same law reference; a named-law positive and mismatched-law negative regression are present. U-122 resolved.
- [x] s 7(7)(a) refusal facts no longer carry a protection-order identity/source that the statutory refusal rule does not require and that could be fictional where the court refuses to issue an order. U-123 resolved.
- [x] Exact-head full CI [52980519095](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/52980519095) passed at code head `6d7a8105e67433486ab1647ca6b28b8bf94fb1ce`.


## 31 December 2026 — current Act transcription-wide commencement annotation cleanup

- [x] All 38 remaining Act 14/2021 editorial assertions of commencement on 14 April 2023 were removed from the current-text comparison transcription.
- [x] Proclamation R.117 was removed; the affected intervals remain unresolved under the permitted source boundary.
- [x] Direct commencement dates stated in permitted amending-Act text remain recorded; the operative wording was not altered.
- [x] Source record: `source/current-act-transcription-current-scope-cleanup-2026-12-31.md`.
- [x] Exact-head current code CI [52981098391](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/52981098391) passed at `9d7e0c6724bfa543efb0ddab6a02f98344cd0c8f`.


## 31 December 2026 — s 1(1) third-party actor six-route outsider evidence

- [x] Replaced the actor's single relationship evidence slot with six route-specific records: marriage, cohabitation, parental responsibility, family, intimate relationship, and close relationship with shared/formerly-shared residence.
- [x] Bound every route record to the same complainant and actor identities and required the corresponding domestic relationship not to be established.
- [x] Preserved the independent respondent-nexus alternatives (conspired, procured, used) and actor-conduct alternatives (committed, aided).
- [x] Migrated current DVA-only consumer fixtures in child exposure, unauthorised entry, residual conduct, harassment relief, third-party deeming and respondent evidence linkage.
- [x] Added/retained positive, negative, wrong-identity and six-route boundary regressions.
- [x] Exact-head full CI [52997096618](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/52997096618) passed at `417ad33e273aca4a220610984aa3198ea2624116`, including executable model inventory.

Source: `source/dva-section1-third-party-actor-six-route-outsider-evidence-2026-12-31.md`. This is a bounded s 1(1) increment; the full A5 definition-consumer audit and whole-Act closure remain open.


## 31 December 2026 — Stage 1 B2 routing correction: s 18(2) (AR-083)

The B2 crosswalk had incorrectly assigned the s 18(1) authorisation predicates to AR-083. The row now correctly maps s 18(2) to `DVAActOnly/MinisterConsumers.lean`: `DVASection18MinisterConsultationQualifies`, `DVASection18DPPConsultationCoverageComplete` and `DVASection18CompleteConsultationQualifies`. The corrected model captures the DVA-defined Minister, opaque NDPP qualification, same-Minister consultation, consultation with every member of the complete externally evidenced DPP set, policy determination and issue of policy directives, without inventing external office qualifications or a fixed DPP count. The s 18(1) authorisation predicates remain under AR-082. Correction record: `source/b2-ar-083-section18-2-crosswalk-correction-2026-12-31.md`.
**Disposition:** B2 routing correction accepted; full s 18(2) nested-unit semantic/source/proof/test and reverse-traceability acceptance remains open. U-096 continues to concern only the s 18(1) trailing authorisation proviso.


## 31 December 2026 — Stage 1 current-only s 17 routing reconciliation

The s 17(1) offence/conviction connector and penalty mapping in the B1/B2 records had retained superseded text-version terminology. The active DVA-only model is current-only: `DVASection17Subsection1LiabilityApplies` requires the current selected offence route and conviction; `DVASection17Subsection1ApplicablePenalty` selects the current penalty by the same paragraph and conviction history; `DVASection17CurrentPenaltyFor` supplies the current penalty schedule. The stale versioned selector was removed from the current B1/B2 mapping records. This documentation correction does not change the Lean predicate and does not close the full s 17 nested-unit semantic audit, s 17/18 source reconciliation, U-096, reverse traceability or independent legal review. Current model: `source/section-17-act-only-text-model-2026-12-27.md`.
**Disposition:** current-only mapping correction recorded; s 17 remains open for complete nested-unit source/semantic/reverse-traceability acceptance and penalty review.


## 31 December 2026 — Stage 1 closing-provisions active-module alignment

The AR-093 s 22 crosswalk no longer names the removed `DVAActOnly/AmendmentChronology.lean`; the active mapping is `DVAActOnly/ClosingProvisions.lean` and `DomesticViolenceActCore.lean`, which contain the exact short title and the presidential-proclamation/Gazette-publication commencement gateway with an optional date. The duplicate AR-092 status was corrected to cite the accepted s 21 exact-head verification. The historical chronology note and s 21–22 source records were corrected to direct readers to `source/dva-provision-version-interval-register.md`; they no longer claim that a deleted active chronology module holds current-law commencement evidence. These are routing/source-status corrections; no proclamation date is inferred, and full nested-unit semantic/reverse-traceability acceptance remains open.


## 31 December 2026 — current-source commencement boundary for ss 17–18B

The active s 17, s 18(1), s 18B and ss 18A–18B source/consumer records were corrected to stop presenting proclamation-derived 14 April 2023 dates as established commencement. Act 14/2021 s 28(1) makes the relevant intervals proclamation-dependent, but proclamations are excluded by the binding source mandate; those intervals are therefore left unresolved. The separate s 19A publication commencement remains because Act 14/2021 s 28(2) states it expressly. The corrections affect source-status documentation only; they do not alter current operative wording or predicates. See `source/section-17-exact-gazette-collation.md`, `source/sections-18a-18b-exact-gazette-collation.md`, `source/section-18b-joint-issuer-identity-2026-12-23.md`, `source/section-18-1-authorisation-identity-link-2026-12-23.md` and `source/section-17-publication-offence-elements.md`. U-096 remains an interpretation issue about the reach of the s 18(1) authorisation qualifier, separate from commencement.


## 31 December 2026 — s 17(1)(d) legacy identity model quarantined

The two source notes describing the former `DomesticViolence/Offences.lean` declaration/application/declarant identity interface are now explicitly out of scope. The active current-only predicate in `DVAActOnly/Offences.lean` requires either the s 8(4)(a) affidavit route or a declaration relating to an application contemplated in the Act, plus material falsity and wilfulness. It does not impose an extra identity-continuity condition or a proclamation-derived commencement gate. The legacy notes are excluded from completion evidence and listed in `docs/OUT_OF_SCOPE_QUARANTINE_REGISTER_2026-12-29.md`. Current model: `source/section-17-act-only-text-model-2026-12-27.md`.


## 31 December 2026 — Act 15/2023 s 19 commencement correction for s 17(1)(d)

The s 17 exact-Gazette collation and publication-offence source note now distinguish the Gazette publication date from the commencement date. Act 15/2023 s 19 supplies the current s 17(1)(d) wording, but Act 15 s 35(2) does not state a commencement date for s 19; the effective interval is therefore unresolved under the permitted source boundary. The former 3 April 2024 commencement assertion and historical date-gated paragraph selector are not part of the active current-only model. The active DVA-only predicate formalises the current document alternatives without a historical date selector. The exact amendment text remains in scope. See `source/section-17-1d-act15-exact-gazette-collation.md`, `source/section-17-exact-gazette-collation.md` and `source/section-17-act-only-text-model-2026-12-27.md`.


## 31 December 2026 — unresolved-register scope reclassification (U-027, U-029–U-051)

The unresolved register contained a substantial block of historical tasks for regulations, forms, National Instructions, actual directives, reports, parliamentary records, external statutory procedures and proclamation searches. These were inconsistent with the binding current-Act-only mandate. U-030–U-051 have now been reclassified: external instruments and operational records are quarantined; DVA statutory text remains in scope. U-030 retains only s 6A's DVA repository-governance text with unresolved commencement; U-033 and U-043 retain current-text/source reconciliation only; U-029 and U-027 are narrowed to DVA-only procedural semantics, proof/test and traceability. The quarantine register records the grouped disposition in section 14. No external instrument or proclamation is used to establish a DVA proposition or commencement date. The project remains open for whole-Act semantic acceptance, per-unit source-to-model/reverse traceability, semantic-vacuity audit and independent legal review.


## 31 December 2026 — current s 1 “prescribed” definition and s 5B consumer closure

- [x] The active current-only section 1 definition in `DVAActOnly/Definitions.lean` requires a matter to be provided for by a regulation made under DVA s 19. No regulation or form content is imported.
- [x] `DVAActOnly/Section5BPrescribedDefinitionLink.lean` enumerates 19 distinct s 5B form/manner use-sites; all 19 are operationally joined with event/use/matter identity continuity and the section 1 predicate.
- [x] The inventory has exact length 19, is duplicate-free, and covers every constructor in the finite use-site type. Positive and negative regressions cover qualification, wrong event, wrong matter and unprovided matter.
- [x] Exact-head full CI [53004233383](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/53004233383) passed at code head `9e49801e368d1bf6c5d2d56b54ee23ba42c30002`.

Source: `source/dva-section1-prescribed-s5b-current-consumer-2026-12-31.md`. This closes only the finite source-use inventory and abstract evidence interface. Operational composition to each s 5B predicate and the wider A5 audit of other “prescribed” occurrences and all other definition consumers remain open.


## 31 December 2026 — prescribed-use operational integration correction

The former abstract-only limitation has been closed. All 19 s 5B prescribed-use constructors are now composed with operational facts and identity anchors through the direction/information, service, application/decision, removal-order, challenge and provider-register wrappers. See `source/dva-section1-prescribed-s5b-full-operational-closure-2026-12-31.md`. The wider Act-wide A5 audit remains open.


## 31 December 2026 — s 5B(2) prescribed-service operational join

- [x] `DVASection5BDirectionServicePrescribedLinked` composes `DVASection5BDirectionServiceCompliant` with the s 1 prescribed evidence for `.directionServiceManner`.
- [x] Evidence event identity is bound to the actual `directionIdentity`; the prescribed-matter identity is checked against the same evidence record.
- [x] The ordinary prescribed-service branch requires section 1 evidence. The court-authorised alternative-service branch remains available without prescribed-service evidence when the prescribed method was not used.
- [x] A negative theorem rejects evidence carrying a different direction identity.
- [x] Exact-head full CI [53006786138](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/53006786138) passed at code head `54695fd3f42dc2ad5cd9051715f53682f73d6ab5`.

**s 5B prescribed-use status:** all 19 of 19 use-site constructors are operationally joined. The Act-wide prescribed-use audit outside s 5B remains open across ss 2, 2A, 2B, 3, 4, 4A, 5, 5A, 6, 8, 9, 10, 13 and 19. See `source/dva-section1-prescribed-s5b-full-operational-closure-2026-12-31.md` and the Act-wide occurrence inventory.


## 31 December 2026 — s 5B provider application/decision prescribed joins

- [x] The s 5B finite inventory contains 19 use-site constructors. The provider-application affidavit is a prescribed-form use-site; the s 5B(4)(b) provider's additional-evidence affidavit is not prescribed as to form. The s 5B(6)(c) prescribed-form affidavit is the court's request instrument.
- [x] The provider-application record has a distinct application identity separate from the direction identity.
- [x] s 5B(3)(b) prescribed application manner and affidavit form are linked to the actual application identity.
- [x] s 5B(4) additional-evidence manner and affidavit form are conditionally linked when the court requests additional evidence; the affidavit form is separately inventoried.
- [x] s 5B(4) provider outcome-notice form and manner are linked to the same application transaction.
- [x] Wrong application-event, wrong matter and wrong outcome-notice event/matter regressions are present.
- [x] Exact-head full CI [53014917685](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/53014917685) passed at `1af8dc76a2ae805ed3b08b7989dd559659f374aa`.

**Remaining:** 0 of 19 s 5B use-sites and all other current “prescribed” occurrences outside s 5B remain subject to operational joins or reasoned dispositions. This does not close A5/U-001/U-002. See `source/dva-section1-prescribed-s5b-application-decision-join-2026-12-31.md`.


## 31 December 2026 — s 5B(6)(a) removal-order prescribed join

- [x] Prescribed removal-order form and manner evidence are composed with `DVASection5BRemovalOrderTargetQualifies`.
- [x] Both use-site/event/matter identities are bound to the same `removalOrderIdentity`.
- [x] Positive implication proofs and wrong-event/wrong-matter negative theorems cover both form and manner.
- [x] `DVAActOnly/Section5BRemovalOrderPrescribedLink.lean` is imported by `DomesticViolenceActCore.lean`.
- [x] Exact-head full CI [53022087196](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/53022087196) passed at `03ff4a33dac5378552c4d80f66e44beea1ac2047`.

**Remaining:** 0 of 19 s 5B prescribed use-sites and the Act-wide prescribed-use audit remain open. See `source/dva-section1-prescribed-s5b-removal-order-join-2026-12-31.md`.


## 31 December 2026 — s 5B(6)(a) prescribed removal-order join — ACCEPTED

Added `DVAActOnly/Section5BRemovalOrderPrescribedLink.lean` and imported it into `DomesticViolenceActCore.lean`. The wrapper composes the existing `DVASection5BRemovalOrderTargetQualifies` operational record with section 1 prescribed evidence for both the removal-order form and manner. Both evidence event and matter identities are bound to the actual `removalOrderIdentity`. Four negative theorems reject a substituted form event, form matter, manner event or manner matter. Regulation and form contents remain opaque.

Exact-head full CI [53022087196](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/53022087196) passed at `03ff4a33dac5378552c4d80f66e44beea1ac2047`, including DVA-only import boundary, whitespace validation, proof-hole scan, Lake resolution, full Lean build and executable model inventory.

**Updated s 5B position:** all 19 of 19 prescribed-use constructors are operationally joined. The wider Act-wide prescribed-use audit, 93-rule semantic review and per-unit 720-source-unit Lean proof/test and reverse-traceability work remain open.


## 31 December 2026 — s 5B prescribed-use closure

<badge color="success">72/72 currently inventoried use-sites operationally joined</badge>

All 19 distinct s 5B prescribed-use constructors are composed with active operational facts and identity anchors; s 4, s 4A, s 5A, s 5, s 6, s 8, s 9, s 10 and s 13 complete the master inventory at 72/72 across ss 2, 2A, 2B, 3, 4, 4A, 5, 5A, 5B, 6, 8, 9, 10 and 13. Exact-head full CI [53029936199](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/53029936199) passed at `6481d69111daa08489f6c879740169e65b72f68b`, including the executable model inventory. U-107's prescribed-use slice is closed; the broader section 1 definition-consumer audit remains open. See the dated section-specific closure notes.

**Source correction:** s 5B(4)(b) does not prescribe the form of the provider's additional-evidence affidavit; s 5B(6)(c) prescribes the form of the court's request affidavit, while the provider's evidence is by affidavit. The model preserves that distinction.


## 31 December 2026 — cross-section prescribed-use expansion

**72/72 currently inventoried use-sites are now operationally joined** across ss 2, 2A, 2B, 3, 4, 4A, 5, 5A, 5B, 6, 8, 9, 10 and 13. The master finite inventory in `DVAActOnly/Definitions.lean` has exact-length, duplicate-free and completeness proofs. Each generic prescribed-use evidence record is tagged with a canonical use-site and bound to the operational event/matter identity and the s 1/s 19 definition. The s 5B-specific 19-site inventory maps into this master list.

Exact-head full CI [53028706335](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/53028706335) passed at code head `84638419042d7693bd114178b37f8e67da83cde6`. Details: the dated source closure notes for ss 2–8.

**Still open at this checkpoint:** the broader 52-term section 1 definition-consumer audit beyond “prescribed”; the 93-rule semantic review; per-unit 720-source-unit / 693 nested-unit semantic, proof/test and reverse-traceability closure; semantic-vacuity and cross-section integrity; bounded interpretation/commencement; independent South African legal review.


## 31 December 2026 — current implementation checkpoint

The s 5C(2) whole-core integration correction passed exact-head full CI [53045018152](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/53045018152): the second-application identity-link theorem now carries the required pending-application premise.

U-139's category-specific cost model is under active implementation. Separate cost event identities and incurred flags now exist for s 5B(1)(b), s 5B(7) and s 5B(6)(a), with typed notification/removal evidence and category-list exactness. Current exact-head CI is pending at [53045931519](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/53045931519). U-139 is not closed. AR-031–040 remain in progress; Batch 5 AR-041–050 is not yet started.


## 31 December 2026 — U-139 regression expansion

The model now distinguishes all three s 5B(9) cost categories, with separate incurred flags/event identities and category-exact tariff membership. The direction gateway is conditional on furnishing/notification; removal-only costs instead bind to the protection-order complainant identity and s 5B(6)(a) removal target. Positive and negative regressions now cover category-specific provider/event/order/communication links and distinct furnishing/notification event identities.

Exact-head full CI is queued at [53047132390](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/53047132390) for head `bf5a7136f95cc6ed08b51aacedbd93262c0122dd`. U-139 is implementation-complete but not verification-accepted. This was a historical checkpoint before later Batch 4/5 acceptance; see the accepted Batch 5 record below.


## 31 December 2026 — latest U-139 proof-integration checkpoint

The current implementation factors the s 5B(1)(b)/s 5B(7) direction context into a separate predicate so it is required only when those cost categories are incurred. The s 5B(6)(a) removal-only branch instead binds the complainant identity carried by the protection-order target, the removal order, provider and communication. Positive/negative regressions cover furnishing-only, notification-only, removal-only with a distinct hosting provider, combined furnishing/notification with separate event identities, duplicate event identity, category exactness, and mismatched provider/direction/complainant/order/communication.

Latest code head: `64cf91cf60b0aee615b0849e524b8179b1965d6b`. Exact-head workflow [53047435029](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/53047435029) is still in progress at the time of this update; do not treat the model as verified until the full inventory completes successfully. The next acceptance gate is full CI, followed by the outstanding source/semantic review, nested-unit reconciliation and reverse traceability. Batch 4 AR-031–040 remains open; Batch 5 AR-041–050 remains unstarted.


## 31 December 2026 — latest U-139 verification state

The category-specific cost implementation now uses a factored direction-context predicate. The s 5B(1)(b) direction gateway applies conditionally to furnishing and respondent-notification costs; removal-only costs are tied instead to the s 5B(6)(a) target and its protection-order complainant, removal-order, provider and communication identities. Separate incurred flags and event identities remain in force, and the tariff-category list must match the events actually incurred. Regressions cover the three individual categories, combined furnishing/notification, duplicate event identity, category exactness and provider/direction/complainant/order/communication mismatches.

Latest code head: `6f8e389c203053b78d67155487f6f8e270f46725`. Exact-head full CI [53047953665](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/53047953665) has completed the Lean build and is still executing the model inventory at the time of this note. U-139 is not verification-accepted until the inventory and full workflow pass. Batch 4 AR-031–040 remains open; Batch 5 AR-041–050 remains unstarted. Source/nested-unit/reverse-traceability review remains an acceptance gate.


## 1 January 2027 — U-139 closed; Batch 4 acceptance remains open

**U-139 — CLOSED (implementation + executable verification).** The s 5B(10)(a) cost predicate now separates furnishing, respondent notification and removal/disablement costs, with distinct event identities, conditional incurrence and exact tariff-category membership. Furnishing/notification bind to the directed provider and direction; removal binds independently to the s 5B(6)(a) removal-order target, its provider/order/communication and the protection-order complainant. Regressions cover all three categories, a distinct hosting provider, combined events, collisions and mismatched identities. Exact-head full CI [53053096003] passed all six substantive gates at `b252b8082901753f5733cf41b9065a567cf21f23`.

**Batch 4 AR-031–040 — IN PROGRESS.** Remaining acceptance work: complete the nested-unit source/version audit across ss 5B–5C(2), validate every rule's actor/trigger/condition/identity/timing/exception, and finish reverse traceability for every source row and model/test. U-136–U-140 have exact-head executable verification, but this does not close the semantic batch.

**Historical checkpoint — Batch 5 AR-041–050 was then NOT STARTED / GATED.** This status was superseded by the accepted Batch 5 record below.

**Whole-Act gates still open:** Stage 1 semantic/version/proof/test acceptance across 693 nested units plus 27 Preamble/Schedule units (structural source-path/reverse-ID mapping accepted); 52-term section 1 definition-consumer audit; semantic-vacuity/cross-section integrity; commencement and interpretation holds; independent South African legal review; then remaining AR-051–093 in ten-rule batches.


## 1 January 2027 — Batch 4 acceptance

- [x] **AR-031–AR-040 accepted:** 69 nested units mapped to active modules and theorem/regression evidence; reverse module-to-source mapping recorded in `source/b2-ar031-ar040-nested-unit-review-2027-01-01.md`.
- [x] **U-139 closed:** category-specific s 5B(9)–(10)(a) event model and positive/negative regression suite pass exact-head full CI.
- [x] **Active-core composition verified:** all Batch 4 modules are reachable in the core import graph.
- [x] **Historical Batch 5 AR-041–AR-050 checkpoint:** the batch was subsequently accepted; see the acceptance record below.
- [ ] Whole-Act semantic/reverse-traceability acceptance for all 720 source rows and remaining nested units.
- [ ] 52-term section 1 definition-consumer audit; semantic-vacuity/cross-section integrity checks.
- [ ] Commencement/interpretation holds and independent South African legal review.
- [ ] Continue AR-051–AR-093 in ten-rule batches, with exact-head CI and reverse traceability for each batch.


## Batch 5 scope correction — 1 January 2027

AR-041–AR-050 includes s 5C(3), s 6, s 6A **and s 7(1)–(2)**. The 82-unit nested-source slice and acceptance checklist are recorded in `docs/PROGRAM_INCREMENT_BATCH_5_AR041_AR050.md` and `source/b2-ar041-ar050-nested-unit-review-2027-01-01.md`. This was a historical pre-acceptance status; Batch 5 was subsequently accepted as recorded below.


## Batch 5 — s 6A(3) directive coverage gap

- [x] Identified opaque directive-content proposition as insufficient to evidence coverage of ten statutory subjects.
- [x] Added explicit ten-subject type, required list and complete/no-duplicate coverage predicate; kept capture (i) distinct from secure retention/subsequent production (h).
- [x] Added positive complete-coverage and negative missing-capture, missing-retention and duplicate regressions.
- [ ] Exact-head full CI, including executable model inventory, must pass before AR-048–049 acceptance.


## Batch 5 — U-141 closed

- [x] U-141: explicit ten-subject s 6A(3) directive inventory, complete/no-duplicate coverage predicate and positive/negative regressions.
- [x] Exact-head full CI passed at `544cd69e126b3f653aa3c720dcae4b5a746c1982` ([workflow](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/53055025068)).
- [ ] Complete Batch 5 source/semantic/reverse-traceability acceptance for all 82 units; preserve s 6A commencement hold.


## Batch 5 — accepted; Batch 6 active

- [x] AR-041–AR-050: 82/82 nested source units mapped to active model modules and theorem/regression evidence.
- [x] Source/version boundaries and commencement holds recorded; reverse module-to-source map complete.
- [x] U-141: typed, complete and duplicate-free ten-subject s 6A(3) directive coverage; separate (h) retention and (i) capture regressions.
- [x] Exact-head full CI passed at `ffe3859e213b823b08725728320383af0891ca01` ([workflow [53055456150](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/53055456150)]).
- [ ] AR-051–AR-060 Batch 6: 49 nested source-register rows; s 7(3)–(7), s 8(1)–(6), s 9(1)–(3).
- [ ] AR-061–AR-093 and all remaining nested-unit semantic/reverse-traceability acceptance.
- [ ] 52-term section 1 definition-consumer audit and semantic-vacuity/cross-section integrity checks.
- [ ] Resolve commencement/interpretation holds only with permitted authoritative evidence; obtain independent South African legal review.


## 1 January 2027 — Batch 5 accepted; Batch 6 started

- [x] **Batch 5 AR-041–AR-050 accepted:** 82 nested units, source/model/test matrix, reverse traceability and exact-head full CI.
- [x] **U-141 closed:** typed ten-subject s 6A(3) directive inventory, complete/no-duplicate requirement, separate capture/retention, positive/negative regressions.
- [ ] **Batch 6 AR-051–AR-060:** s 7(1)(c), s 7(3)–(7), s 8(1)–(6), s 9(1)–(3); 55 nested units.
- [ ] Whole-Act 720-row semantic/reverse-traceability acceptance; 52-term definition-consumer audit; semantic-vacuity/cross-section integrity; commencement/interpretation holds; independent South African legal review; AR-061–AR-093.


## Batch 6 mapping checkpoint

- [x] 55/55 source-unit IDs assigned to active modules and semantic evidence in `source/b2-ar051-ar060-nested-unit-review-2027-01-01.md`.
- [ ] Complete source/version/semantic review and reverse traceability for all 55 units.
- [ ] Resolve or explicitly hold any gaps found; run positive/negative/boundary regressions.
- [ ] Exact-head full CI and executable model inventory.


## U-142 — s 7(6) identity link pending

- [x] Identified missing protection-order and respondent identity continuity in s 7(6).
- [x] Added typed protection-order definition, same-order and same-respondent predicates, theorem and negative regressions.
- [ ] Exact-head full CI for code commit `2c059317e620668a8b2de32b67f673c117852b89`.
- [ ] Re-accept AR-050 after all executable gates pass.


## Batch 6 inventory correction

- [x] Corrected nested-source denominator to 50 rows: s 7(3)–(7) 14; s 8 component plus (1)–(6) 22; s 9 component plus (1)–(3) 14.
- [ ] Batch 6 source/semantic/proof-test acceptance and exact-head full CI.


## U-143 — s 9(1) domestic-relationship target identity

- [x] Replaced opaque relationship-category booleans with explicit complainant identity equality for both threat target and best-interests subject.
- [x] Added positive same-person and negative mismatched-person regressions for both branches.
- [ ] Exact-head full CI for code commit `b69ddcca64507598df7409255f1b02159cb3a0e4`.
- [ ] Close U-143 and AR-059 only after executable model inventory passes.


- [x] Updated the active-core s 7(6) theorem to compose the new same-order/respondent link rather than discard it.
- [ ] Exact-head full CI for `0c8fab25f2a73052eeecb82feaf00c6e41fbf165`.


## U-142 / U-143 closure

- [x] U-142: s 7(6) contact power bound to typed same protection order and respondent; mismatch/context regressions pass.
- [x] U-143: s 9(1)(a)/(b) domestic-relationship person bound to complainant identity; positive/negative regressions pass.
- [x] Exact-head full CI passed at `0c8fab25f2a73052eeecb82feaf00c6e41fbf165` ([53056942230](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/53056942230)).
- [x] AR-050 re-accepted; Batch 6 continues with remaining 50-row review and acceptance gates.


## U-144 — s 9(3) forfeiture lifecycle

- [x] Added `¬ weaponReturned` to the forfeiture-order compliance branch.
- [x] Updated three positive forfeiture fixtures to model a not-yet-returned weapon.
- [x] Added negative regression rejecting simultaneous returned-weapon and forfeiture-order state.
- [ ] Exact-head full CI for `e6029f08987ee5509ae728d74ef838c542167b9f`.


## U-144 closure

- [x] s 9(3) forfeiture requires weapon not already returned.
- [x] Three positive forfeiture fixtures model not-yet-returned state.
- [x] Negative returned/forfeited conflict regression passes.
- [x] Exact-head full CI passed at `e6029f08987ee5509ae728d74ef838c542167b9f` ([53057417927](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/53057417927)).


## Batch 6 denominator correction

- [x] Corrected denominator to 56 source rows after including s 7(4A) and its five nested units.
- [x] Row distribution: s 7(3)–(7) including s 7(4A): 20; s 8 component plus (1)–(6): 22; s 9 component plus (1)–(3): 14.
- [x] Rebuilt unit matrix with all 56 source IDs and s 7(4A) evidence.


## Batch 7 — active

- [ ] AR-061–AR-070: s 9(4), ss 10–13; 47 candidate statutory paths.
- [ ] U-145: reconcile detailed locator paths with the nested-source register and B1–B2 join; resolve 42/43 crosswalk table count.
- [ ] Per-unit source/version, semantic, active-core proof/test and reverse-traceability matrix.
- [ ] Exact-head full CI after corrections.


## Batch 6 accepted; Batch 7 active

- [x] AR-051–AR-060: 56/56 nested source rows mapped and reviewed.
- [x] U-142: s 7(6) same protection-order/respondent link.
- [x] U-143: s 9(1) domestic-relationship target/subject identity.
- [x] U-144: s 9(3) returned/forfeited lifecycle conflict.
- [x] Exact-head full CI passed at `65ea40cbb9c324a7a7bb36af7b6fe43a0b62a1f5` ([53058619786](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/53058619786)).
- [ ] AR-061–AR-070 Batch 7: s 9(4), ss 10–13; 47 candidate statutory paths.
- [ ] U-145: reconcile nested register, locator crosswalk and B1–B2 ActRule join; resolve 42/43 count discrepancy.
- [ ] AR-071–AR-093 and whole-Act semantic/reverse-traceability gates.


## U-145 closed

- [x] Schema-aware comparison of both nested-register table schemas.
- [x] 47/47 Batch 7 destination IDs unique and present in the 693-row nested register.
- [x] 47/47 locator source IDs present in the 720-row ledger.
- [x] 42/43 count reconciled: 42 statutory units plus the s 14 component heading.
- [ ] Separate 676-row B1–B2 processing-subset generator/input provenance.


## U-146 — s 13(2) appropriate-case/court correction

- [x] Removed the unsupported exclusive means-test trigger.
- [x] Added explicit court-determined appropriate-case fact.
- [x] Added typed DVA court facts, same-court identity and section 1 court qualification.
- [x] Added negative mismatched/unqualified court regressions and non-appropriate-case boundary.
- [ ] Exact-head full CI for the latest s 13(2) correction.


## U-146 corrected statutory model

- [x] Reconcile retained s 13(2) against the source: explicit "does not have the means" condition.
- [x] Remove invented court-appropriateness and DVA court-qualification gates.
- [x] Require scheme coverage for complainant and respondent classes lacking means.
- [x] Require Act service, payable fee, lack of means and correct DVA party identity.
- [x] Add positive/negative party-class, wrong-identity and no-means boundary regressions.
- [ ] Exact-head full CI for corrected model.


## Batch 7 accepted; Batch 8 active — 1 January 2027

- [x] AR-061–AR-070: 47/47 source paths mapped and semantically reviewed.
- [x] U-145: locator/nested-register join and 42/43 crosswalk count reconciled.
- [x] U-146: s 13(2) means-test model corrected; invented court trigger removed.
- [x] Active-core and reverse module-to-source traceability verified.
- [x] Exact-head full CI passed at `e490629da79882bdfac6d668d0650d6b7c83ae5c` ([53102778196](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/53102778196)).
- [ ] Batch 8 AR-071–AR-080: s 14, s 15, s 16 and s 17(1)–(3); 29 nested units.
- [ ] Separate 676-row B1–B2 historical processing-subset provenance.
- [ ] AR-081–AR-093 and whole-Act semantic/reverse-traceability and assurance gates.


## Batch 8 initial semantic correction checklist

- [x] U-147: bind s 15(2) cost order to triggering final s 6 order, issuing court and same respondent; preserve four cost heads and U-076 literal references.
- [x] U-148: bind s 17(1)(a) to issued s 7 order, imposed/operative term, breach event, same order, term and respondent.
- [x] U-149: bind s 17(1)(d) affidavit/declaration to statement document and declarant; declaration to same Act application; retain cumulative materiality/wilfulness.
- [ ] Exact-head full CI for U-147/U-148/U-149.


## Batch 8 accepted; Batch 9 active — 1 January 2027

- [x] 29/29 Batch 8 nested source units mapped and reviewed.
- [x] U-147: same final s 6 order/court identity in mandatory s 15(2) costs.
- [x] U-148: typed same s 7 order/term/respondent/current-validity breach for s 17(1)(a).
- [x] U-149: typed s 8(4)(a) affidavit or Act declaration, same document/declarant/application identity and cumulative materiality/wilfulness.
- [x] Active-core and reverse source/module traceability complete.
- [x] Exact-head full CI passed at `18f37e9f8b9835324a815ba667d73be8e3d69380` ([53104451043](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/53104451043)).
- [ ] Batch 9 AR-081–AR-090: 62 nested source units.
- [ ] Separate 676-row B1–B2 historical processing-subset provenance; AR-091–AR-093; whole-Act assurance gates.


## Batch 9 — U-150 closed (1 January 2027)

- [x] s 19(1)(b)(i): separate means-based financial-assistance coverage for complainant and respondent; both required when selected.
- [x] s 19(1)(c): all five legal-aid recipient classes required; individual definition/identity links and opaque older-person qualification retained.
- [x] Legal Aid South Africa consultation, appropriate-case limitation and application assistance retained.
- [x] Positive/negative regressions and exact-head full CI passed at `582ddd4c2592e860bfd93714a8d23f3f6e0dbf90` ([53105810499](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/53105810499)).
- [ ] Complete remaining Batch 9 source/semantic/reverse-traceability acceptance for 62 nested units.


## Batch 9 — U-151/U-152 closed (1 January 2027)

- [x] U-151: both broad and narrow s 18(1) readings require same-identity DPP or designated senior-member authorisation; positive/negative tests for both routes.
- [x] U-152: assent-based s 19A deadline (25 January 2023) and before-end-of-February failure-report boundary; 28 February is a calendar marker plus separate month-end proposition.
- [x] s 19A source version/commencement corrected: Act 14/2021 s 26; publication commencement 28 January 2022 under s 28(2).
- [x] Exact-head full CI passed at `08a704e2b9db985e949d18f26385493cdf276be4` ([53107011196](https://github.com/zharia/legal-za-domestic-violence-act)).
- [ ] Complete Batch 9 source/semantic/reverse-traceability acceptance for 62 nested units.


## Batch 9 accepted; Batch 10 active — 1 January 2027

- [x] Batch 9 AR-081–AR-090: 62/62 nested source units; 62 unique IDs in the matrix; active module/predicate/test mapping and reverse module-to-source map.
- [x] U-150: s 19 both party classes and all five legal-aid recipient classes.
- [x] U-151: both s 18(1) readings require identity-linked DPP/designated-senior authorisation.
- [x] U-152: s 19A assent-based deadline and before-end-of-February report condition.
- [x] Exact-head full CI passed at `08a704e2b9db985e949d18f26385493cdf276be4` ([workflow](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/53107011196)).
- [x] 676-row B1–B2 historical input membership/provenance reconstructed in `source/b1-b2-676-row-generator-input-manifest-2026-12-29.md`; kept distinct from the 693-row output and 720-row locator ledger.
- [ ] Batch 10 AR-091–AR-093: 22 combined source units (13 nested-register units plus nine supplemental Schedule group/operation IDs).
- [ ] Whole-Act Stage 1 semantic/version/proof/test acceptance across 720 source units (structural source-path/reverse-ID mapping accepted); 52-term s 1 definition-consumer audit; semantic-vacuity/cross-section integrity; U-096/U-076/s 5C timing; A1 source currency/visual review; commencement holds; independent South African legal review.


## Batch 9 accepted — final semantic corrections

- [x] U-153: s 18(5)(c)/(d) reporting interval is positive and no greater than six months; 3/6-month positive and 0/7-month negative regressions.
- [x] Batch 9 62/62 unique source units mapped to actual active modules/predicates/tests with reverse module-to-source mapping.
- [x] U-150/U-151/U-152/U-153 exact-head full CI passed at `141114191423a48bf79f04cd795aa38609fac90c` ([workflow](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/53108655703)).

## Batch 10 accepted — AR-091–AR-093

- [x] 22/22 combined source units (13 nested-register and nine supplemental Schedule IDs) source/model/test mapped.
- [x] s 20/Schedule, s 21 and s 22 reverse traceability recorded.
- [x] U-154: presidential fixing and Gazette publication bound to the same proclamation identity; mismatch regression rejects a split-proclamation state.
- [x] Active DVA-only modules `Schedule` and `ClosingProvisions` are reachable from the core.
- [x] Exact-head full CI passed at `141114191423a48bf79f04cd795aa38609fac90c` ([workflow](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/53108655703)).
- [ ] Whole-Act 720-row semantic review and 693-row reverse traceability.
- [ ] 52-term s 1 definition-consumer audit.
- [ ] Semantic-vacuity and cross-section identity/source-version assurance.
- [ ] Resolve or retain source-backed dispositions for U-096, U-076, s 5C timing and other interpretation holds.
- [ ] A1 source-currency and Gazette visual review.
- [ ] Commencement intervals held under the binding source mandate.
- [ ] Independent South African legal review.


## Batch 9 — U-153 closed and acceptance reconfirmed (1 January 2027)

- [x] s 18(5)(c)/(d): at least once every six months; positive intervals up to six months accepted, zero/seven months rejected.
- [x] s 18B(1): negative regressions for every issuance conjunct; all four s 18B subsection predicates exposed through active-core projections.
- [x] s 18A: operative-status and publication negative regressions.
- [x] Exact-head full CI passed at `141114191423a48bf79f04cd795aa38609fac90c` ([53108655703](https://github.com/zharia/legal-za-domestic-violence-act)).
- [x] Batch 9 AR-081–AR-090 accepted for 62/62 nested source units and reverse traceability.
- [ ] Batch 10 AR-091–AR-093: 22 combined source units.


## Batch 11 — A5 definition-consumer audit active

- [x] Current A5 definition inventory contains 52 candidate terms.
- [x] Prescribed-use consumer inventory: 72/72 unique, exact, complete and operationally joined.
- [x] s 12 complainant/respondent definition bridges and s 2A/s 2B social-worker/SAPS recipient bridges compile in exact-head full CI.
- [x] Functionary occurrence scan records s 2A, s 4(3), s 18B(1), s 18B(2)(b), s 18B(2)(e) and s 18B(3), distinguishing class-level directive content from individual functionary-failure identity.
- [ ] Complete 52/52 source-first occurrence scans and explicit dispositions.
- [ ] Complete active DVA-only predicate/test and reverse term-to-consumer mapping.
- [ ] Complete detailed s 1 domestic-violence umbrella consumer inventory.
- [ ] Exact-head full CI after remaining A5 corrections.
- [ ] A1 source-currency/effective-interval reconciliation and independent legal review remain separate.

- [x] U-155: s 3A typed domestic-violence evidence bound to same reported incident; mismatch regression and active-core theorem; exact-head CI passed at `29ee5bc159d687514992fcd088ba8eae8f27a028`.
- [ ] U-156: determine the source-grounded relationship between s 1 domestic-violence definition and incident/report/suspicion thresholds in ss 2, 2A, 2B and 3.

## Batch 12/13 — AR-011–AR-030 accepted

- [x] Batch 12 AR-011–AR-020: 49/49 nested units source/model/test mapped and reverse-traced.
- [x] Batch 13 AR-021–AR-030: 66/66 source-unit occurrences mapped and reverse-traced; seven s 4A units overlap Batch 12 and s 17(2) overlaps Batch 8.
- [x] U-155: s 3A typed DVA evidence bound to the same reported incident; negative mismatch regression and active-core projection.
- [x] Exact-head full CI passed at `29ee5bc159d687514992fcd088ba8eae8f27a028`.
- [x] AR-001–AR-093 batch-level source/model/test acceptance complete.
- [ ] Batch 11 A5 52-term definition-consumer audit.
- [ ] Global 720-source-unit Stage 1 semantic/version/proof/test assurance (693 nested plus 27 Preamble/Schedule; structural mapping accepted).
- [ ] Semantic-vacuity/cross-section identity and source-version consistency.
- [ ] A1 source-currency/visual review; U-156/U-083/U-096; commencement holds; independent South African legal review.


## Batch 11 — A5 candidate inventory accepted; exhaustive consumer closure OPEN

- [x] 52/52 section 1 definition candidates are inventoried and have candidate-level source-first dispositions.
- [ ] Exhaustive per-occurrence consumer mapping for all 52 terms and 184 definition-unit nodes, including source/version, active predicate/test, proof and reverse mapping.
- [x] 72/72 prescribed-use sites are exact, duplicate-free, inventoried and operationally joined; this does not close the full A5 consumer audit.
- [x] Functionary source scan complete; 46-hit domestic-violence consumer scan complete.
- [x] U-155 s 3A same-incident typed-evidence link; U-156 incident/report/suspicion procedural-stage disposition.
- [x] Exact-head full CI passed at `29ee5bc159d687514992fcd088ba8eae8f27a028`.
- [ ] A1/B1 source-currency/effective-interval and Gazette visual review.
- [ ] 720-source-unit Stage 1 semantic/version/proof/test assurance (693 nested plus 27 Preamble/Schedule; structural mapping accepted), including Preamble/Arrangement residuals.
- [ ] Semantic-vacuity/cross-section identity integrity.
- [ ] U-083/U-096 interpretation; commencement holds; external/delegated content; independent South African legal review.

## Batch 14 — Preamble and Arrangement accepted

- [x] 18/18 front-matter/Arrangement source units mapped.
- [x] Exact long title and enacting formula recorded.
- [x] 15 Preamble items typed with group and total cardinality proofs.
- [x] 34 Arrangement entries (33 numbered sections plus Schedule) typed, unique and ordered; non-operative status explicit.
- [x] Both modules imported by active DVA-only core.
- [x] Exact-head full CI passed at `085000b6a33b2141c6a8e10bb1ba8db727d0f794` ([53111730949](https://github.com/zharia/legal-za-domestic-violence-act)).
- [x] Full 27-row Preamble/Schedule register reconciled with Batch 10's nine Schedule units.
- [ ] A1 source currency/effective intervals and Gazette visual review.
- [ ] Global 720-source-unit Stage 1 semantic/version/proof/test acceptance (693 nested plus 27 Preamble/Schedule; structural mapping accepted) and semantic-vacuity/cross-section integrity.

## Batch 15B accepted — section 1 source hierarchy (1 January 2027)

The 185-node section 1 slice is fully mapped: 185/185 unique canonical source IDs, all 52 definition parents cross-referenced to A5, all child paths retained, and s 1(2)(a)–(c) treated as distinct operative routes. The reverse map covers 88 distinct modules; every referenced module file exists and is imported by the active DVA-only core. The base `DVAActOnly.Definitions` module is now an explicit core import. Exact-head full CI passed at `2930621000a5ae708a8dfe12ed1b10a6c4043e5e` ([53112271359](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/53112271359)). U-083 remains a legal interpretation hold; A1 source-version/effective-interval review and independent legal review remain open.


## Global source-unit reconciliation — 1 January 2027

- [x] 720/720 locator paths have unique canonical path IDs; 693 map to the nested register and 27 to the Preamble/Schedule register; no unmatched paths or collisions are reported in the reproducible crosswalk.
- [x] 693-to-AR output relation: 483 attached nested IDs, 22 multiply attached IDs, 210 without AR attachment (26 structural roots plus 184 s 1 definition nodes).
- [x] Section 1: 185/185 source nodes mapped to base Definitions and term-specific modules; all 88 modules exist and are active-core imported; 52 A5 definition parents are cross-referenced.
- [x] Front matter/Schedule: 27/27 units mapped (18 Batch 14 plus nine Batch 10).
- [x] Exact-head full CI passed at `2930621000a5ae708a8dfe12ed1b10a6c4043e5e` ([53112271359](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/53112271359)).
- [ ] Cross-section semantic-vacuity/identity/source-version audit.
- [ ] A1 current-Act source/effective-interval reconciliation and independent South African legal review.


## Whole-Act source-unit mapping — accepted

- [x] 693/693 unique nested-source IDs mapped to active DVA-only modules/predicates/tests or explicit structural dispositions, with reverse traceability.
- [x] 27/27 separate Preamble/Schedule source units mapped (18 front matter/Arrangement; nine Schedule units).
- [x] 720/720 locator paths reconciled; arithmetic and shared-edge deduplication recorded.
- [x] Exact-head full CI passed at `a79438f5390b178c304173cd2b6d64b9cc40b0cc`.
- [ ] Global semantic-vacuity/cross-section identity assurance.
- [ ] A1 current-source/effective-interval and Gazette visual review.
- [ ] U-083/U-096 interpretation, commencement/external-law holds and independent South African legal review.

## Batch 16 status — 1 January 2027

- [x] U-158 implementation: s 8(1)–(2) lifecycle same-order/same-warrant composition, positive and two negative regressions, theorem and active-core projection.
- [x] U-158 exact-head full CI passed at `048e2539364019e5c95a075045ef044a963b42e3` ([workflow 53115353201](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/53115353201)).
- [ ] Complete actor/protected-person continuity audit.
- [ ] Complete remaining order/court/proceeding continuity audit.
- [ ] Complete incident/communication/document/service/notification identity and chronology audit.
- [ ] Complete statutory alternatives, conditions, exceptions and discretion audit.
- [ ] Complete semantic-vacuity, unused-facts, duplicate-definition and active-core reachability audit.
- [ ] Independent resolution of U-083/U-096; retain commencement and A1 source-version holds.


## Batch 16 focused sub-gate — U-158 accepted

- [x] Same protection-order and warrant identity join across s 8(1)–(2), with positive and two negative regressions.
- [x] Active-core projection added.
- [x] Exact-head full CI passed at `048e2539364019e5c95a075045ef044a963b42e3` ([workflow 53115353201](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/53115353201)).
- [ ] Complete all remaining Batch 16 work packages; do not treat this focused sub-gate as global acceptance.


## Batch 16 — focused sub-gates verified 1 January 2027

- [x] U-158: s 8(1)–(2) same-order/same-warrant lifecycle join, positive/negative tests and active-core projection.
- [x] U-159: s 4 representative capture/submission chain, four negative identity regressions and active-core projections.
- [x] U-160: four unused-variable warnings resolved without suppressions; zero remain in exact-head build log.
- [x] Exact-head full CI passed at `b8a5feea22292429bfabb29484dd1eaa346e95a2` ([workflow 53116531915](https://github.com/zharia/legal-za-domestic-violence-act)).
- [ ] Remaining Batch 16 actor/order/chronology/alternatives/vacuity/duplicate-definition/reachability audits.
- [ ] U-083 and U-096 independent South African legal interpretation; commencement and A1 source-version evidence holds.


## Batch 16 focused sub-gate — U-161 accepted

- [x] U-161: s 4A(5) optional evidence is proved by preserving an otherwise compliant consideration after removing discretionary evidence.
- [x] s 4A(6) issued-notice lifecycle remains compliant with the same application/court/threshold and empty evidence list.
- [x] Active-core projections added; prior assumption-returning tautology removed.
- [x] Exact-head full CI passed at `7e83868c90521604f21b948ffc9c334c509e4daa` ([workflow 53118109794](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/53118109794)).
- [ ] Remaining Batch 16 actor, order/proceeding, incident/document chronology, alternative/conditionality, semantic-vacuity and reachability audits.


## Batch 16 focused sub-gate — U-162 accepted

- [x] U-162: recursive active-core reachability reviewed for all 154 DVA-only Lean modules; zero unreachable modules.
- [x] Removed duplicate direct `DVAActOnly.Schedule` import.
- [x] Exact-head full CI passed at `242bb06b3ff6d6fac186bf7916a258b0fbdbeea9` ([workflow 53118562160](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/53118562160)).
- [ ] Remaining Batch 16A–16F semantic identity, chronology, alternatives and vacuity audits.


## Batch 16 focused sub-gate — U-163 accepted

- [x] U-163: corrected active s 17(4) imprisonment maximum from 36 months to the enacted three months.
- [x] Added exact-value and 36-month-rejection proofs.
- [x] Exposed s 2B(4)/s 17(4) offence identity and required offence elements in the active core.
- [x] Exact-head full CI passed at `cec9c29f467747ef32c53db4e1a1afa2a4c3338c` ([workflow 53119026526](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/53119026526)); executable inventory output confirms `3` months.
- [ ] Remaining Batch 16A–16F actor, order, chronology, alternative and semantic-vacuity audits.


## Batch 16 — U-164 implementation checkpoint (1 January 2027)

- [x] U-158 s 8(1)–(2) warrant lifecycle composition and exact-head CI.
- [x] U-159 representative s 4 application/capture/submission continuity.
- [x] U-160 four unused proof arguments corrected without linter suppression.
- [x] U-161 s 4A optional-evidence theorem made non-vacuous.
- [x] U-162 all 154 DVA-only modules reachable; duplicate import removed.
- [x] U-163 s 17(4) imprisonment maximum corrected to three months.
- [x] U-164 s 5(7)(b) prescribed-notification evidence composed into service-return lifecycle; proof and expanded positive regression full CI passed [53130486823](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/53130486823) and [53131643015](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/53131643015); U-164–U-170 sweep passed [53134649128](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/53134649128).
- [ ] Remaining actor/protected-person, order/court/proceeding, incident/document chronology, statutory alternatives and semantic-vacuity audits.
- [ ] A1 source currency/effective intervals and Gazette image review; U-083/U-096 interpretation; commencement/external-law holds; independent South African legal review.


## Batch 16 — U-164/U-165 verified (1 January 2027)

- [x] U-164: s 5(7)(b)–(c) prescribed notification form/manner and complainant-service manner composed with the same service-return lifecycle; positive and negative regression; active-core projection.
- [x] U-165: s 6(5)–(6)(a) prescribed service and forwarding manner composed with the same final-order lifecycle; positive and wrong-event negative regression; active-core projection.
- [x] Exact-head full CI passed at `d35454c2cb997f5689ee0fb4c2483b29067f453c` ([workflow 53131794618](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/53131794618)).
- [ ] Remaining Batch 16A–16F actor/protected-person, order/court/proceeding, incident/document chronology, alternatives/conditionality and semantic-vacuity audits.
- [ ] A1 current-source/effective-interval and Gazette image review; U-083/U-096 interpretation; commencement/external-law holds; independent South African legal review.


## A1 / source-currency remaining tasks — reconciled 1 January 2027

- [x] U-053 operative-text selection: closed; Gazette wording controls and the secondary-publication variance is dispositioned.
- [x] B1 nested-source mapping: 693/693 unique nested IDs; 27/27 Preamble/Schedule units; 720/720 locator paths and reverse traceability.
- [ ] Component-specific source-version/effective-interval join, without guessed commencement dates.
- [ ] Resolve any remaining specifically identified retained-text/partial-amendment/legal-effect source ambiguity.
- [ ] U-083/U-096 independent legal interpretation; commencement/external-law evidence holds.
- [ ] Independent South African legal review.


## A1 source-currency/effective-interval increment — 1 January 2027

- [x] B1 nested-source mapping and reverse traceability closed (693/693 + 27/27 = 720/720).
- [x] U-053 operative-text selection closed.
- [ ] Complete A1-1 to A1-5 in `docs/PROGRAM_INCREMENT_A1_SOURCE_CURRENCY_EFFECTIVE_INTERVALS.md`: 35-component version/interval join; targeted retained-text/discrepancy reconciliation; commencement/external-law reservations; independent legal review; final evidence/CI reconciliation.


## Batch 16 — s 5/s 6 prescribed lifecycle sweep (1 January 2027)

- [x] U-164: s 5(7)(b)–(c) notification/service plus s 5(8)(b) forwarding prescribed links.
- [x] U-165: s 6(5) service and s 6(6)(a) forwarding prescribed links.
- [x] U-166: s 5(2)–(3)(c) interim-order form, notification and capture.
- [x] U-167: s 5(4)(a)–(c) no-order service, notification and return capture; no unsupported same-natural-person clerk constraint.
- [x] U-168/U-169: s 5 respondent service, order effect, same order/court/respondent identity.
- [x] U-170: s 6(1), (1A), (4) route-specific final-order form joined to service/forwarding/capture.
- [x] Exact-head full CI passed at `c5652acda7062eff3754aba1f41a9b953309297b` ([workflow 53134649128](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/53134649128)).
- [x] U-171: s 6(5) peace-officer identifying-court identity typed and bound to the final-order/service court; exact-head full CI [53135913147](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/53135913147).
- [ ] Remaining Batch 16 actor/protected-person, order/court/proceeding, chronology, statutory alternatives and semantic-vacuity audits.


## A1 — technical source-evidence closure (1 January 2027)

- [x] Five-Act permitted-source manifest and bounded 26 December 2026 currency refresh reconciled.
- [x] 35/35 current DVA components and 49 provision/operation rows in the version register.
- [x] 720/720 B1 nested-source locator paths and reverse traceability.
- [x] Effective intervals explicitly dated where permitted text supplies a date; otherwise held without inference.
- [x] Targeted Gazette page-image coverage complete for the bounded corpus.
- [x] Known transcription/OCR/publication discrepancies have current dispositions; U-053 and U-081 closed.
- [ ] Independent South African legal review and reasoned disposition of U-083/U-096.

**A1 technical evidence: accepted. A1 independent legal sign-off: pending.**


## U-171 — s 6(5) identifying-court identity

- [x] Add typed court identities to final-order, service and lifecycle facts.
- [x] Require a peace officer identified by the same court identity as the final-order/service court.
- [x] Add positive route fixture, negative wrong-court regression, theorem and active-core projection.
- [x] Exact-head full CI passed at `cc8122bd4ddd9a5cc25de0707f9d6733709bb094` ([workflow 53135913147](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/53135913147)).


## Historical B1–B2 676-row input provenance — CLOSED (1 January 2027)

- [x] Exact historical register commit/blob verified: `9702a29a13676f5b11770272186eaea76f0106c2` / `d3a7f82f9b4924e01e1d2082818430b380c84739`.
- [x] 686 historical rows partition into 676 unique input rows and exactly 10 listed exclusions.
- [x] 676 input category counts reconcile: 35 component headings + 589 labelled candidates + 52 definition parents.
- [x] All 676 IDs are present in the historical and current register; current 693-row register adds exactly seven later-added nodes.
- [x] No duplicate or missing input IDs.

**Boundary:** the original generator executable is absent; the exact input membership is reconstructed from the historical snapshot and deterministic category rule. No claim of executing the original generator binary is made.


## Batch 16 prescribed-lifecycle and court-identity verification reconciliation — 1 January 2027

- [x] U-164 s 5(7)(b) prescribed notification / s 5(7)(c) complainant service are composed with the same operational service facts, order and notification event.
- [x] U-164 proof correction at 26fbeb2f74f3513a490a93d3659dce7e720f6e7c; full CI [53130486823](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/53130486823).
- [x] Expanded positive end-to-end regression at ffb0708f23a01c744c5a1cd6124301a3a3888f51; full CI [53131643015](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/53131643015).
- [x] U-164–U-170 complete prescribed lifecycle sweep; exact-head full CI [53134649128](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/53134649128).
- [x] U-171 typed identifying-court identity, same-court composition and wrong-court regression; exact-head full CI [53135913147](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/53135913147).
- [ ] Batch 16A–16F global actor, order, chronology, conditionality, semantic-vacuity and final traceability acceptance.


## Batch 16A — s 8 member-of-SAPS active-core projection — CLOSED SUB-GATE

- [x] Expose typed DVA section 1 member qualification for s 8(4)(a) through the active core.
- [x] Expose same-member identity continuity through s 8(5), conditional s 8(4)(c) and s 8(6).
- [x] Preserve existing positive, wrong-identity, unqualified-member and no-handover regressions.
- [x] Exact-head full CI passed at `05800494dc59203712d3d77ab4cfcb0561e2d792` [53140933259](https://github.com/zharia/legal-za-domestic-violence-act).
- [ ] Complete the remaining actor/protected-person consumer and hand-off audit across the Act.


## Batch 16A — actor-definition projections (U-172/U-174/U-175)

- [x] U-172: s 8(4)(a) SAPS-member definition and same-member continuity through s 8(5), conditional notice and s 8(6) projected through active core; full CI [53140933259](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/53140933259).
- [x] U-174: s 4A(7) direction binds typed SAPS-member evidence to the same member and named station commander; wrong-member-identity regression and core projection; full CI [53141973495](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/53141973495).
- [x] U-175: s 18B(2)(d) separate SAPS-member and peace-officer actor routes exposed through active core; full CI [53141973495](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/53141973495).
- [ ] Remaining Batch 16A actor/protected-person consumer audit across all mapped sections.


## Batch 16E — U-173 focused unused-fact correction

- [x] Remove unused s 8 duplicateOriginalIdentity field; retain the actual duplicate-to-notice identity link.
- [x] Exact-head full CI passed [53141297876](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/53141297876).
- [ ] Whole-core unused-field, vacuity and disconnected-fact audit remains open.


## Batch 16A — U-176 s 6(5) actor qualification

- [x] Sheriff route consumes DVA section 1 appointed/acting sheriff evidence and binds it to the service actor identity.
- [x] Peace-officer route consumes DVA section 1 peace-officer evidence, binds the actor identity, and retains the same-court identification requirement.
- [x] Positive sheriff and peace-officer fixtures; wrong-identity and unqualified regressions.
- [x] Active-core route extraction and negative projections.
- [x] Exact-head full CI passed [53143737201](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/53143737201).
- [ ] Complete the remaining Act-wide actor/protected-person audit.


## Batch 16A/16C — U-177 recipient-specific actor model implemented; legal review open

- [x] Support the same actor for both s 6(5) service acts.
- [x] Support a separately qualified complainant-side actor through complainantServiceActorOverride.
- [x] Bind each actor to DVA section 1 clerk/sheriff/peace-officer evidence and exact identity.
- [x] Preserve the peace-officer identifying-court = issuing/service-court constraint for either service act.
- [x] Positive different-actor end-to-end regression and negative mismatched-identity/wrong-court regressions.
- [x] Exact-head full CI passed [53146809825](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/53146809825).
- [ ] Obtain independent South African legal interpretation on whether the s 6(5) common actor phrase requires one individual or permits different authorised actors. The model preserves both possibilities pending that review.


## Batch 16A — U-178 shared s 5/s 6 service actor alternatives

- [x] Expose DVA-defined sheriff route and same-actor identity through the active core.
- [x] Expose DVA-defined peace-officer route, same actor identity and directing-court identity through the active core.
- [x] Add positive/negative route and wrong-identity regressions.
- [x] Exact-head full CI passed [53144326307](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/53144326307).
- [ ] Complete the remaining whole-Act actor/protected-person consumer audit.

## Batch 16A — U-179 s 4A(7) station identity link — CLOSED

- [x] Bind station commander assignment to the exact police-station identity that services the complainant's residential area.
- [x] Add positive extraction and negative different-station rejection theorems.
- [x] Expose both through the active core.
- [x] Exact-head full CI passed [53149874740](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/53149874740).
- [ ] Complete the remaining Act-wide actor/protected-person consumer audit.

## Batch 16E — U-180 exact structural inventories — CLOSED

- [x] Prove the exact ordered 34-entry Arrangement section-number and heading projection.
- [x] Prove the exact ordered 35-entry Act-component and subsection-label projection.
- [x] Prove the four Schedule rows' exact Act number, year, short title and target-provision metadata.
- [x] Prove the five Schedule provision-level amendment targets and their order.
- [x] Exact-head full CI passed at `0da6004653f228ac86aeaac6b679613b67c6095e` ([53151424340](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/53151424340)).
- [ ] Complete the remaining whole-core semantic-vacuity, disconnected-fact and unused-declaration audit.


## Batch 16 focused event-identity closures — 1 January 2027

### U-181 — s 4A(9)(a) triggered notification/forwarding event identities — CLOSED

- [x] Positive outcome-notification identity when the application outcome is known.
- [x] Positive service-notification identity when service or the return event is received.
- [x] Positive certified-copy-forward identity when a monitoring notice is issued.
- [x] Preserve conditionality and permit token reuse; no distinct-event requirement is added.
- [x] Add zero-token rejection regressions and active-core projections.
- [x] Exact-head full CI passed at `fb964fcdf237a7370693ded4a009a832b4747f34` ([53154532013](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/53154532013)).

### U-182 — s 4(2) triggered clerk-information event identity — CLOSED

- [x] Require a positive event-correlation token only when the recipient is not represented by a legal representative.
- [x] Preserve the represented-recipient branch without prescribed-manner evidence or a positive token.
- [x] Add positive extraction, zero-token rejection and active-core projections; update the positive fixture with token `101`.
- [x] Exact-head full CI passed at `685c9ee2c69ec71cc08bb82625053f7669555ede` ([53171768001](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/53171768001)).

These are focused correlation-token integrity closures only. Batch 16A–16F remains active globally; U-157, commencement/interpretation holds and independent legal review remain open.


## U-183 — s 8(3) triggered affidavit and further-warrant correlation identities — CLOSED; FULL CI VERIFIED (1 January 2027)

**Finding:** The s 8(3) identity composition bound the affidavit, existing warrant and further warrant to the same parties/order and required the new warrant to differ from the existing warrant, but zero remained admissible as an unset sentinel for each correlation identity on a triggered further-warrant branch.

**Correction:** `DVASection8FurtherWarrantIdentityCompliant` now requires positive internal correlation identifiers for the affidavit, existing warrant and further warrant only when `DVASection8FurtherWarrantTrigger` holds. The existing distinct-warrant condition and all party/order joins remain unchanged. The untriggered branch may retain the zero sentinel; the positive fixture explicitly uses affidavit identity `19`.

**Evidence:** Three negative regressions reject zero affidavit, existing-warrant and further-warrant identities; a positive extraction theorem and active-core projection `act_only_core_s8_3_triggered_warrants_and_affidavit_have_positive_identities` expose the invariant.

**Verification:** Exact-head full CI passed at `4d54b805537615c68c29e99a451ff736c0dad21a` ([53174571034](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/53174571034)). U-183 is closed for this internal correlation-integrity gate. This is not a statutory numeric-identity requirement or proof of real-world identity/authentication.

## U-184 — s 4A(8) dual-recipient service-event identities — CLOSED; FULL CI VERIFIED (1 January 2027)

**Finding:** The s 4A(8) service composition required service on both the station commander and respondent, but the event-correlation fields admitted the zero/unset sentinel.

**Correction:** `DVASection4A8ServiceEventIdentitiesPositive` requires positive event tokens for both service acts. It does not require different tokens: the Act's two-recipient service rule is not converted into an unsupported distinct-event condition. Added positive extraction, zero-token rejection regressions for both recipient paths, active-core projection `act_only_core_s4a_8_service_events_require_positive_identities`, and the same-event preservation proof.

**Verification/correction trail:** Intermediate exact-head runs [53174078585](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/53174078585), [53174122288](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/53174122288), [53174354637](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/53174354637) and [53174461470](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/53174461470) exposed proof-projection/fixture issues; these were corrected. Exact-head full CI then passed at `4d54b805537615c68c29e99a451ff736c0dad21a` ([53174571034](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/53174571034)). U-184 is closed for this internal event-correlation gate.

**Batch 16 remains active:** global actor/protected-person, order/court/proceeding, chronology/evidence, statutory alternatives/conditionality, semantic-vacuity/unused-fact, active-core reachability and reverse-traceability audits remain open. U-177 interpretation, U-157 assurance, commencement holds and independent South African legal review remain explicit.

## 1 January 2027 — s 5–6 event-correlation batch U-185 (implemented; exact-head acceptance pending)

- [x] Require positive s 5(7)(b)–(c) notification/service correlation identities on the triggered branch.
- [x] Require positive s 5(8)(b) forwarding-event and interim-order identities on the triggered branch.
- [x] Require positive s 6(2A) notification-event and extended-return-date identities for both applicable trigger branches.
- [x] Require positive s 6(2B) notification-event and new-return-date identities when a new oral-evidence return date is set.
- [x] Require positive s 6(6)(a) forwarding-event and final-order identities when a final protection order is issued.
- [x] Add extraction theorems, zero-sentinel rejection regressions and active-core projections.
- [x] Correct the section 2A fixture proof and s 5 lifecycle fixture/projection defects found by CI.
- [ ] Obtain exact-head full CI success, including executable model inventory, for the final code and documentation heads.
- [ ] Only then close U-185; keep global Batch 16 acceptance separate.

These are internal correlation-integrity constraints. They must not be described as statutory numeric identifiers, authentication, or event distinctness requirements.

**Still open at whole-project level:** Batch 16A–16F global review; U-157 assurance; U-083 and U-096 interpretation; commencement/effective-interval holds not resolved by permitted sources; independent qualified South African legal review; final reverse traceability and whole-core semantic-vacuity audit. The project is not complete while these gates remain open.


## Batch 16 — s 13/s 6 follow-on integrity corrections — 1 January 2027

- [x] Require positive service-event correlation identity on effected s 13 ordinary and shared-residence service branches.
- [x] Bind ordinary s 13 service and shared-residence personal service to the same service event in the end-to-end composition.
- [x] Preserve conditionality when the parties do not share a residence; add zero-token and positive-path regressions.
- [x] Bind s 6 final-order lifecycle issuing-court identity to the service-court identity.
- [x] Compose peace-officer identifying-court continuity with the issuing/service-court lifecycle equality.
- [x] Expose the corrected invariants through the active core.
- [x] Exact-head full CI passed at `fba2a28168e7799c39cd14cc6cc65b72e7dbe4a5` ([53190575372](https://github.com/zharia/legal-za-domestic-violence-act)).

**Still open:** Batch 16A–16F global cross-section acceptance, U-157 substantive assurance, U-055/U-056 commencement/transitional holds, U-076/U-078/U-083/U-096/U-177 legal interpretation, independent qualified South African legal review and final whole-core reverse traceability/semantic-vacuity audit. Project status remains **IN PROGRESS — NOT COMPLETE**.


## Batch 16E follow-on — U-188 s 9 disconnected metadata — CLOSED; EXACT-HEAD FULL CI PASSED

- [x] Repository-wide exact-name search confirmed `distinctiveMarkIdentity` and `retentionPeriodIdentity` were only declared and fixture-populated in `DVAActOnly/Section9WeaponSeizure.lean`.
- [x] Remove the two unconsumed fields and fixture assignments without adding unsupported numeric identity requirements.
- [x] Preserve the statutory weapon-mark, police-custody, court-determined retention-period and same-court conditions.
- [x] Add source/model disposition at `source/b2-s9-unused-correlation-metadata-removal-2027-01-01.md`.
- [x] Exact-head full CI, including executable model inventory, passed at `471fddef853d64e048424b06c9ce5026da1ff7ba` ([53192880015](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/53192880015)); U-188 closed.



## Batch 16B follow-on — U-189 s 6-to-s 9 final-order notification join — CLOSED

- [x] Join s 9(4)(a) notification order identity to the s 6 final-order lifecycle identity.
- [x] Join respondent and issuing-court identities across the s 6/s 9 boundary.
- [x] Bind the s 9 notification trigger and “issued under s 6” proposition to the s 6 final-order-issued trigger.
- [x] Add positive extraction and wrong-order/respondent/court rejection theorems.
- [x] Expose the end-to-end join through the active core.
- [x] Exact-head full CI passed at `2600fa91623faec9b3e3181c4ebe4337c2a912f5` ([workflow 53193173174](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/53193173174)).



## Batch 16B follow-on — U-190 s 6(6)(a) forwarding-to-final-order identity — CLOSED

- [x] Bind `forwardingFacts.finalOrderIdentity` to the s 6 lifecycle `finalOrderIdentity`.
- [x] Add positive extraction and wrong-final-order rejection theorems.
- [x] Add a negative fixture regression that changes the forwarding record's order identity.
- [x] Expose the identity join through the active core.
- [x] Exact-head full CI passed at `bd50951cea807ad935a4e25e14b424abb97b80d1` ([workflow 53193943686](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/53193943686)), including executable model inventory.



### U-191 — s 8(1) section 5(2)/section 6 final-order coverage — CLOSED

- [x] Remove the unsupported exclusion of section 6 use-context from s 8(1).
- [x] Positively test section 6 final-order context and section 5(2) interim-order context.
- [x] Reject a section 5 interim order incorrectly marked as section 6 use-context.
- [x] Update the active-core projection, s 8 breach-response fixture, source disposition, crosswalk and DEC-044.
- [x] Exact-head full CI passed at 341666ad568b3103953b86c10ae26501db194156 ([workflow 53195627093](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/53195627093)).


### U-193 — s 6 final-order to s 8 warrant/handover identity join — CLOSED

- [x] Join s 8 warrant authorisation order identity to the s 6 final-order identity.
- [x] Join issuing-court identity and require the s 6 final-order source/use-context.
- [x] When handover occurs, bind handover order and respondent to the s 6 lifecycle and require full s 8 breach-response compliance.
- [x] Add order/court mismatch rejection and conditional respondent mismatch regression.
- [x] Expose the composition through the active core.
- [x] Exact-head full CI passed at d30edd4d1baa33e38a8418d04df74ca559f6a086 ([workflow 53196258747](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/53196258747)).


### U-194 — s 5(2) interim-order to s 8 warrant/handover identity join — CLOSED

- [x] Join s 8 warrant authorisation order identity to the s 5(2) interim-order identity.
- [x] Join issuing-court identity and require the s 5 interim source/use-context.
- [x] When handover occurs, bind handover order and respondent to the s 5 lifecycle and require full s 8 breach-response compliance.
- [x] Add order/court mismatch rejection and conditional respondent mismatch regression.
- [x] Expose the composition through the active core.
- [x] Exact-head full CI passed at 8d8b43cc0e1246f89c020232815f1b99cf5f445f ([workflow 53196441514](https://github.com/zharia/legal-za-domestic-violence-act)).



## 1 January 2027 — U-195 s 9(4)(b) station-commander decision joined to s 6 final-order lifecycle — ACCEPTED

**Finding:** U-189 joined the s 9(4)(a) clerk notification to the s 6 final-order lifecycle, but the downstream s 9(4)(b) station-commander decision did not have an explicit end-to-end composition proving that its consumed notification remained tied to the same s 6 order, respondent, issuing court and final-order trigger.

**Correction:** Added `DVASection9Section6StationCommanderDecisionLifecycleFacts` and `DVASection9Section6StationCommanderDecisionLifecycleCompliant` in `DVAActOnly/Section9Section6StationCommanderJoin.lean`. The composition requires both the s 6 final-order capture lifecycle and s 9(4)(b) station-commander decision to be compliant, then binds notification order, respondent, court and trigger to the s 6 lifecycle. Added extraction and wrong-order/respondent/court rejection theorems. The active core imports the module and exposes the joined invariant. Existing station-commander duties and decision criteria are unchanged.

**Source/model record:** `source/b2-s9-s6-station-commander-join-2027-01-01.md`.

**Verification:** code commits `82bb70c389c0748c6b7a87ae02b7c59e03ec8666` and `578217bc5ced37f3d5f9086c413cbcc0b44bc2a7`; exact-head full CI passed at `772a93a4167467bd57bf579c71366f63b2a27bf4`, [workflow 53196816939](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/53196816939). The DVA-only import boundary, whitespace, proof-hole scan, pinned Lean/Lake resolution, complete Lean build and executable model inventory passed. **U-195 is closed for this bounded technical continuity gap.**

This does not close Batch 16B globally, the global Batch 16A–16F audit, U-157 substantive assurance, outstanding source/commencement/interpretation holds or independent qualified South African legal review. Project status remains **IN PROGRESS — NOT COMPLETE**.


### U-195 — s 9(4)(b) station-commander decision to s 6 final-order join — CLOSED

- [x] Bind the station-commander decision's notification order identity to the s 6 final-order identity.
- [x] Bind notification respondent and issuing court to the s 6 lifecycle.
- [x] Bind final-order issuance trigger and preserve the existing s 9(4)(b) decision duties.
- [x] Add positive extraction and order/respondent/court mismatch rejection.
- [x] Expose the composition through the active core.
- [x] Exact-head full CI passed at 772a93a4167467bd57bf579c71366f63b2a27bf4 ([workflow 53196816939](https://github.com/zharia/legal-za-domestic-violence-act)).


### U-196 — s 10 variation application to s 6 final-order identity join — CLOSED

- [x] Join s 10 application order identity to the s 6 final-order identity.
- [x] Join application court, complainant and respondent identities to the s 6 lifecycle.
- [x] Require an actually made application and preserve s 10 applicant-role, notice and prescribed-manner conditions.
- [x] Add order/court/complainant/respondent mismatch rejection and active-core projection.
- [x] Exact-head full CI passed at 9f4c82c54b2e25da781438c3daf1193bdd24130a ([workflow 53197085103](https://github.com/zharia/legal-za-domestic-violence-act)).


### U-197 — s 10 court decision to s 6 final-order lifecycle join — CLOSED

- [x] Bind s 10 court decision/application order identity to the s 6 final-order identity.
- [x] Bind application court, complainant and respondent identities to the s 6 lifecycle.
- [x] Require an actually issued court order and preserve s 10(2) discretion and satisfaction findings.
- [x] Reject a mismatched resulting court-order identity and application order identity.
- [x] Expose the complete composition through the active core.
- [x] Exact-head full CI passed at d925f5b30aba41ef132deca70eea167bd4c2c6ba ([workflow 53197364444](https://github.com/zharia/legal-za-domestic-violence-act)).


## 1 January 2027 — U-198 s 2B(2) positive identity for an actually made report — CLOSED; EXACT-HEAD FULL CI PASSED

**Finding:** The s 2B report-procedure record carried a report correlation identity and was joined to the failure, recipient and protection records, but `DVASection2BReportProcedureCompliant` did not reject the zero/unset identity when `reportMade` was true.

**Correction:** The predicate now requires a positive internal report-correlation identity only on the actually-made-report branch. The no-report branch remains conditional and does not acquire an identity obligation. Added positive extraction and zero-identity rejection theorems, preserved the existing form/manner/reasons theorem's result shape, and exposed the invariant through `DomesticViolenceActCore.lean`.

**Source/model record:** `source/b2-s2b-report-positive-identity-2027-01-01.md`.

**Verification:** code commits `626a69bc615b0fb17acf433c7f08159a2e691327` and `d6235dad1373cccc9321e4b3f3c0382f3289b519`; exact-head full CI passed at `d6235dad1373cccc9321e4b3f3c0382f3289b519`, [workflow 53197343529](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/53197343529). The DVA-only import boundary, whitespace, proof-hole scan, pinned Lean/Lake resolution, complete Lean build and executable model inventory passed. **U-198 is closed** for this bounded technical report-identity gap.

The positive value is an internal correlation token, not a statutory numeric identifier, uniqueness rule, authentication claim or additional reporting duty. The s 2B(4) offence remains tied to failure to comply with subsection (1), not a separate offence for subsection (2).

This does not close Batch 16A–16F globally, U-157 substantive assurance, unresolved statutory interpretation/commencement holds or independent qualified South African legal review. Project status remains **IN PROGRESS — NOT COMPLETE**.


### U-198–U-201 — section 10/13 lifecycle and CI corrections — CLOSED

- [x] Join s 10(3) clerk notice and both recipients to the same s 6 final-order lifecycle.
- [x] Join s 13 shared-residence service documents to the correct s 6(5)(a) respondent-side order or s 6(5)(b) complainant-side order/warrant.
- [x] Complete the s 10 court-decision fixture with its court identity and add wrong-court rejection.
- [x] Correct s 13 active-core projections to use the actual recipientIdentity field.
- [x] Add negative recipient/document mismatch regressions.
- [x] Exact-head full CI passed at fbadbbc2e1d2caa314cd404f8d1ce908e1259260 ([workflow 53198545882](https://github.com/zharia/legal-za-domestic-violence-act)).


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

## 1 January 2027 — U-210 reporting/protection lifecycle integration — CLOSED; EXACT-HEAD FULL CI PASSED

Section 2B(1) report/ reporter identities, section 2B(2) procedure facts and section 2B(3) protection facts are now composed by `DVASection2BReportingProtectionProcedureLink`; the active core exposes the composition. See `docs/REPORTING_INTEGRITY_BATCH_2027-01-01.md` and `source/b2-s2b-reporting-protection-procedure-lifecycle-join-2027-01-01.md`. Exact-head full CI passed at `43ae059778b42e70350738dad44c67399d6bea02`, [workflow 53202981139](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/53202981139), including executable model inventory. U-210 is closed for this bounded technical gap. Global Batch 16 and the independent legal/commencement gates remain open.

## U-211 — section 2A reporting/protection/procedure active-core projection — CLOSED; EXACT-HEAD FULL CI PASSED

The section 2A(2)–(3) reporting/procedure/protection composition already existed in `ReportingProtection.lean`, but the active core lacked a corresponding projection. Added `act_only_core_s2a_reporting_protection_uses_same_report_and_procedure`, projecting the existing report/reporter identity equalities, reporting trigger and both existing status/chronology equivalences without strengthening the predicate. Source: `source/b2-s2a-reporting-protection-active-core-projection-2027-01-01.md`. The initial projection was corrected to expose the exact linked conditions. Exact-head full CI passed at `43ae059778b42e70350738dad44c67399d6bea02`, [workflow 53202981139](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/53202981139), including executable model inventory. U-211 is closed for this bounded active-core projection.

## U-212 — section 4A(11) expiry-report prescribed information/manner active-core projection — IMPLEMENTED; CI PENDING

The expiry-report prescribed-information and prescribed-manner composition already existed in `Section4APrescribedLink.lean`, with each evidence record bound to the same report identity and negative mismatch theorems. The active core exposed the base expiry-report notice/clerk lifecycle but not this composed prescribed-use link. Added `act_only_core_s4a_11_expiry_report_uses_prescribed_information_and_manner` to expose the existing predicate unchanged. Source: `source/b2-s4a11-expiry-report-prescribed-active-core-2027-01-01.md`. Code commit: `976908f0088c905f23b43082224beac252dcfccf`; exact-head full CI is pending. Do not close U-212 until all gates, including executable model inventory, pass.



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
