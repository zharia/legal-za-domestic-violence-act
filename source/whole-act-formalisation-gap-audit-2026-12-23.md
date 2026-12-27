# Whole-Act formalisation gap audit — 23 December 2026

**Repository:** `zharia/legal-za-domestic-violence-act`  
**Branch:** `main`  
**Audited head:** `a802344e47663f9f5e4f8bc9f045796de1d3ec71`  
**Audit type:** repository-structure and completion-claim audit; documentation only  
**Result:** WHOLE-ACT FORMALISATION NOT COMPLETE

## 1. Controlling conclusion

The repository contains substantial Lean models and a whole-Act inventory, but the existence of an inventory, a corresponding declaration, or a successful aggregate Lean build does not establish that every operative provision of the Domestic Violence Act 116 of 1998 has been semantically formalised.

The controlling checklist correctly leaves A1 open, B1 open, B2 open and B3–B10 partial. Those statuses remain controlling. No Act-wide completion claim is made by this audit.

## 2. Verified repository facts at the audited head

The following facts were checked against the live `main` tree and current documentation:

- `DomesticViolence/WholeAct.lean` contains a 35-component Preamble/Act/Schedule inventory, a subsection-coverage register, a statutory-rule catalogue exceeding 80 entries (the documentation identifies 93 ActRule records), Schedule amendment entries, and typed external-dependency interfaces.
- `source/section-1-definitions-coverage-matrix.md` maps all 52 defined-term labels in the current consolidated section 1 text to Lean declarations, types, predicates or cross-reference anchors.
- The same definition matrix explicitly states that term-level anchors do not establish complete operative-use reconciliation, current incorporated-definition versions, or complete Gazette redline.
- `docs/OUTSTANDING_WORK_CHECKLIST.md` keeps B1 (paragraph-level disposition) and B2 (substantive treatment of every ActRule) open.
- The same checklist records B3–B10 as partial, and A1 as open pending exhaustive source reconciliation and independent South African legal review.
- The live branch head is `a802344e47663f9f5e4f8bc9f045796de1d3ec71`. The exact-head documentation CI run `51386712122` completed successfully. That run verifies the configured Lean build and repository checks; it does not certify legal or semantic completeness.

## 3. Coverage distinctions that must not be collapsed

| Layer | What counts as evidence | What does not suffice |
|---|---|---|
| Structural inventory | Every Preamble, section, inserted section, subsection, paragraph and Schedule unit has a stable source identity and locator | A list of section headings or a count of components |
| Source authority | The exact operative wording is reconciled to the authoritative promulgated and amending instruments, with commencement/version boundaries | A secondary consolidation or OCR text alone |
| Legal disposition | Each unit is classified by legal effect, including duties, powers, prohibitions, rights, conditions, discretions, deeming rules, offences, amendments, savings and commencement | A descriptive string or generic catalogue constructor |
| Semantic model | Each mechanisable unit has a typed predicate, relation, state transition, rule or consequence that preserves its statutory conditions and exceptions; non-mechanisable units have a reasoned disposition | A declaration bearing the section number, a Boolean standing in for a compound rule, or a catalogue entry |
| Verification | Positive, negative and boundary regressions exercise the statutory branches; invariants/proofs establish the claimed implications | Successful compilation alone |
| Traceability | Bidirectional links connect source unit, effective version, model anchor, tests/proofs, and unresolved issue | A broad section-level link that leaves paragraphs unaccounted for |

## 4. Mandatory completion ledger

The next audit pass must turn the existing structural inventory into a paragraph-level ledger. It must not infer completion from the present `subsectionCoverage` count or `wholeActRules` count.

For every unit in the Preamble, sections 1–22 (including inserted sections and subsections), and the Schedule, record:

1. stable provision identifier and exact paragraph/subparagraph locator;
2. authoritative source instrument, Gazette locator, and effective interval;
3. legal-effect classification, allowing multiple classifications where the text does multiple things;
4. all actors, addressees, protected persons, triggers, thresholds, exceptions, provisos, discretions, deadlines and consequences;
5. the Lean declaration(s) implementing the rule, or a reasoned non-mechanisable disposition;
6. positive, negative and boundary tests, including actor/identity/time/route mismatches where relevant;
7. theorem/invariant evidence where the rule supports a general property;
8. unresolved interpretation or source issue, explicitly parameterised rather than guessed;
9. reviewer and review date; and
10. exact-head CI evidence for the relevant code and documentation state.

The ledger must distinguish a provision that is structurally indexed, source-reconciled, semantically implemented, tested, independently reviewed and complete. These are separate statuses.

## 5. Dependency-ordered execution

### Gate A — authoritative Act text and temporal operation

A1 remains open until every operative unit in the original Act and each identified amending Act has an authoritative source locator, amendment operation, current-text reconciliation and discrepancy disposition. Existing Gazette page-image checks and section audits are reusable evidence, but do not waive uncovered retained-text verification or independent legal review.

A2's bounded chronology and provision-version register are retained. A3 must continue to distinguish commencement evidence from assent/publication and must not invent an operative date for s 6A. A5 definition-use closure depends on fixed wording and version boundaries.

### Gate B — complete operative semantics

B1 is the first substantive coverage gate: classify every paragraph-level unit in the Act and Schedule.

B2 follows: audit every registered ActRule against its actual statutory unit. Replace descriptive-only catalogue records with substantive typed semantics or a reasoned non-mechanisable disposition. A rule can be marked complete only when all material statutory elements, alternatives, exceptions and consequences are accounted for and verified.

B3–B10 remain open until their section-level models have been reconciled against the B1 ledger. Existing work is retained; this audit does not reopen completed narrow increments or authorise unrelated scope expansion.

### Gates C–F

Only after the relevant Act dependency is identified should delegated instruments, prescribed forms and external-law interfaces be used to complete it. Verification and documentation must then be run against the complete dependency graph. Independent legal review remains a distinct acceptance requirement.

## 6. Immediate next tranche

1. Reconcile the current 35-component inventory with the complete section/subsection/paragraph structure in the authoritative current Act text.
2. Generate the paragraph-level B1 ledger without treating heading counts or catalogue counts as proof of coverage.
3. Map each of the 93 registered ActRule records to exactly one or more source units; identify source units with no rule and rules with no adequate source locator.
4. For each B2 row, classify the current implementation as substantive, partial, descriptive-only, missing, or non-mechanisable.
5. Select the first dependency-ready statutory tranche and implement its missing semantics with positive, negative and boundary regressions.
6. Update the controlling checklist, traceability and completion progress with exact commit and CI evidence.

No new statutory interpretation is introduced by this audit. No source discrepancy is silently resolved. No B1/B2 item is marked complete.

## 7. Completion rule

The Domestic Violence Act may be described as fully formalised only when every operative unit has passed the source, legal-disposition, semantic-model, verification and traceability requirements above, every necessary temporal and incorporated-definition dependency is accounted for, and the remaining legal-review gate is transparently reported. A passing Lean build is necessary but not sufficient.


## Follow-up execution record — duplicate s 21 model collision (23 December 2026)

**Starting head:** `90cc6b41fe18d64e116a0d172fc505156debc8f2`. The exact-head run `51391117705` completed with failure. The pinned Lean build itself succeeded, but `lake exe dvaFormalisation` failed when importing `DomesticViolence.Offences`: both `Offences.lean` and `TransitionAndCommencement.lean` declared `DomesticViolenceAct.Section21SavingsFacts`. This is a concrete example of why aggregate compilation and the executable inventory are separate acceptance checks.

**Correction committed directly to main:** `521eb62d4c62d89e65f4cc994d728509782f9376` renames the new transition module's structure/rule to `Section21TransitionSavingsFacts` and `Section21TransitionSavingsRule`; `c4ff076a6927f970efdd420ca8fbc0203b610041` updates the new section 21 regression examples to use those names while retaining the existing section 21 offence-module model and its regression. No branch or PR was created.

**Verification:** exact-head workflow `51391861428` was queued when this record was written. It is not represented as passing. The prior failure remains recorded until this new run completes.

**Semantic audit finding:** `WholeAct.lean` has 35 component labels and a subsection-label inventory, but its own module comment correctly says the 93 `ActRule` rows are descriptive and not proofs of operative semantics. The current subsection inventory is not yet a paragraph-level disposition ledger: it omits individual paragraph/subparagraph locators and does not link each source unit to a model, tests, version interval, and reviewer. B1 and B2 therefore remain open. The existing section 21 model in `Offences.lean` and the new transition model are now intentionally separate abstractions pending a later consolidation of duplicate semantic responsibilities; the current change fixes namespace collision, not legal duplication or completeness.

**Source boundary rechecked:** the DOJ consolidation states that it is updated to GG 48419 (14 April 2023), while the South African Government Act record points to a later consolidated version updated to 3 April 2024. The 2021 Amendment Act's general commencement is 14 April 2023 except s 6A; s 19A commenced 28 January 2022. These version and commencement distinctions remain mandatory A1/A3 controls. No claim is made that the 2023 DOJ consolidation alone establishes the Act's complete 2026 state. See the official [Justice consolidation](https://www.justice.gov.za/legislation/acts/1998-116.pdf), [government Act record](https://www.gov.za/documents/domestic-violence-act), and [Act 14 of 2021 record](https://www.gov.za/documents/acts/domestic-violence-amendment-act-14-2021-english-afrikaans-28-jan-2022).

**Next acceptance tranche:** (1) obtain a passing exact-head CI including `dvaFormalisation`; (2) construct the B1 provision ledger from authoritative provision locators rather than section counts; (3) map all 93 ActRule records to one or more exact provision IDs and identify unmapped provisions/rules; (4) classify each row substantive/partial/descriptive-only/missing/non-mechanisable; (5) implement and test the highest-priority uncovered DVA provision groups without marking any row complete by catalogue presence alone.


### Consolidation follow-through (23 December 2026)

The first collision fix exposed a second design issue: the older, broad section 21 savings abstraction in `Offences.lean` duplicated the newer typed transition model. The older structure and predicate were removed; the regression now exercises the typed transition model. The resulting code commits are `c033adae3511ee08959b0ab7e5e4d058ef2d1524` and `d0f8884816f36e0e05b8e25ab0433ed01108f03d`. This is a semantic consolidation, not merely a renamed duplicate. The exact-head Lean workflow `51392034655` was queued for `d0f8884816f36e0e05b8e25ab0433ed01108f03d`; its result remains pending. Earlier run `51391861428` was still executing the intermediate rename-only revision when this update was made and is not the acceptance run for the consolidated code.


## Subsequent execution — B1/B2 worklists and Schedule inventory (23 December 2026)

The exact-head CI for the section 21 semantic consolidation subsequently completed successfully: run [51392034655](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/51392034655), including the executable model inventory. This supersedes the earlier “queued/pending” status recorded above for that code head.

Two new worklists were created: `source/b1-source-unit-locator-ledger-2026-12-23.md` contains 624 extracted structural rows (35 provision headings plus 589 parenthesised-label candidates) from the 3 April 2024 comparison transcription; `source/b2-actrule-93-row-crosswalk-2026-12-23.md` contains stable IDs and anchors for all 93 descriptive `ActRule` rows. Every B1 row remains Unassessed and every B2 row remains catalogue-only pending semantic mapping. The B1 extraction is not a primary-source paragraph audit and does not yet reconstruct nested hierarchy.

The Schedule inventory was clarified to five provision-level amendment targets across four amended enactments. Added a Lean distinctness theorem and Verification examples. Commits: `cd5e5e56d9acee800526e91675089c36ddd6b39d` and `14b31d939c45419f21c35f1c35ce2996857ad6f3`. A new exact-head CI run is required before this increment is considered verified.


### B1/B2 provisional join and exact-head verification — 23 December 2026

The B2 crosswalk now joins all 93 ActRule anchors to at least one candidate section/label row in the B1 extraction (93/93 coarse matches). This is a syntactic locator join only; nested paragraph structure, source authority and substantive semantics remain unverified. The B1 ledger's 624 rows remain Unassessed. Schedule negative/boundary regressions were added for CPA actor and subject gates and the Superior Courts Act exception. Exact-head CI run [51393151162](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/51393151162) passed for code head `ff2954cd57b791a18e808423f328cefe6d664e51`, including Lean build and executable inventory. This closes the narrow CI acceptance for this increment only; it does not close A1, A3, B1 or B2.


### Section 21(2) material condition found and corrected — 23 December 2026

The first B1/B2 source-to-rule pass exposed a substantive omission in the transition model: it captured predecessor-Act origin but not the additional statutory condition that the matter be pending when the DVA commenced. The typed facts now represent `pendingAtCommencementOfDomesticViolenceAct`, and the rule requires both conditions. Negative regressions reject non-pending matters; positive regressions exercise each of the three statutory matter classes. The whole-Act descriptive rule row was aligned. This is a legal-semantics correction and demonstrates why the catalogue crosswalk must not be treated as completion. Final integrated exact-head CI is pending; A1/A3/B1/B2 remain open.


### Section 21 regression integration status

The new pending-at-commencement condition required updating every legacy regression. CI found one remaining stale example in the executable Verification module; it was corrected in `453ef51d753d3fab57f4875a773ac75e8c5f2542`. Intermediate runs 51394497858 and 51394550838 failed on that stale example after the Lean build had passed. Corrected exact-head run 51394740990 is in progress. No pass is claimed yet.


### Section 21/22 verification closure for this increment

The corrected code head `453ef51d753d3fab57f4875a773ac75e8c5f2542` passed exact-head workflow [51394740990](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/51394740990), including Lean build and executable inventory. Section 21(2) now has both predecessor-Act origin and pending-at-commencement conditions; tests cover each saved class and both negative boundaries. Section 22's short title and commencement gateway branches are tested. The s 21/22 narrow code increment is verified; full source and legal review remain open.


## B1 nested-source-unit extraction — 23 December 2026

The first B1 snapshot (589 labelled candidates, no hierarchy) is now supplemented by `source/b1-nested-source-unit-register-2026-12-23.md`. A fresh pass over the current 3 April 2024 comparison transcription identifies 35 Act components, 52 section 1 definition parents and 590 labelled source-unit candidates; three compound cross-reference continuations are excluded. Provisional parent locators are generated and ten repeated candidate-path groups are explicitly flagged for manual hierarchy review. The 589-to-590 difference against the earlier snapshot is unresolved and must be reconciled. Preamble unnumbered clauses and Schedule table rows still need explicit source units. **B1 remains OPEN:** no legal-effect disposition, authoritative paragraph locator, semantic model, test or review status is inferred from this structural extraction.


## B1 nested-source-unit hierarchy correction — 23 December 2026

The first hierarchy extraction exposed false repeated paths because Roman numeral labels were ordered after alphabetic labels and two provisions contain nested lists that repeat paragraph letters. The parser was corrected: Roman numerals are recognised before single letters, the s 1 “domestic violence” and “harassment” lists receive context-specific treatment, s 6(3)(b)'s nested (a)/(b) list is placed beneath that paragraph, and s 11(1)(a)'s attendance list is nested beneath its opening paragraph. Four compound/reference continuations are excluded as cross-reference fragments. The corrected register now reconciles exactly to **589 labelled candidates**, plus 52 s 1 defined-term parent nodes and 35 Act components, with **zero repeated candidate paths**. This is still provisional structural hierarchy from a comparison transcription, not Gazette-verified legal disposition; B1 remains open.


### Original Preamble marginal line-number artefact — corrected 23 December 2026

The B1 unnumbered-unit pass exposed a stray standalone “S” between the Preamble regard clause and purpose clause. Direct inspection of original Act 116/1998, GG 19537, printed folio 5 (PDF page index 1), confirms that this is the page number printed in the side column, not statutory text. It has been removed from the working transcription. Source-line IDs in the B1 nested ledger and Preamble/Schedule supplement have been regenerated. The Preamble wording itself is unchanged.


### B1 unnumbered Preamble and Schedule units identified — 23 December 2026

Added `source/b1-preamble-and-schedule-source-units-2026-12-23.md`: 17 long-title/Preamble/enacting units (6 recognitions, 2 constitutional regards, 4 international regards, 3 purposes, long title and enacting formula), the Arrangement of Sections index as non-operative structure, four Schedule parent enactment rows and five operative Schedule amendment units. Candidate Lean anchors map to `Preamble.lean` and the five Schedule interfaces. The stray standalone “S” between Preamble and purpose in the comparison text was identified from the original Gazette image as marginal line number 5 and removed; all B1 line locators were regenerated. This closes structural identification only; primary-source/legal-effect review remains open.


## B2 declaration-level mapping increment — 23 December 2026

The B2 crosswalk has been rebuilt from the exact 93 entries in `DomesticViolence/WholeAct.lean`, correcting an ordinal shift that had omitted s 6A(1) and s 6A(2)–(3) at the AR-048/049 positions. The current register maps AR-001–AR-074 to candidate declarations/proofs, with AR-004 and AR-006 explicitly partial because report-specific actor/identity links remain absent; AR-075–AR-093 remain unassessed. The B1 source-unit ID join is still open. The s 17(4) offence identity correction (AR-007) passed exact-head CI run 51400283767 for code head `d340bcafb434ad9edf373dc670d746c1d23685ae`. See `source/b2-actrule-93-row-crosswalk-2026-12-23.md`.


## Sections 18(3)–(5) and 18A modelled — 23 December 2026

The earlier declaration-level gap audit identified no substantive models for s 18(3)–(5) and only the concrete R.3282 instrument layer for s 18A. New Act-level Lean predicates and regressions now cover national instructions and Gazette publication, member compliance, misconduct classification, immediate Secretariat notice, disciplinary proceedings unless the Secretariat directs otherwise, correct Parliamentary submitting office, first-instrument six-month deadlines, Secretariat and National Commissioner six-monthly reports, the s 18(5)(d)(iii) reporting content after the whole-paragraph 2011 substitution, and the s 18A(1)–(4) directive lifecycle. Exact-head CI passed: s 18(3)–(5) [51402859086](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/51402859086); s 18A [51403008586](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/51403008586). Detailed records: `source/sections-18-3-to-5-formalisation-2026-12-23.md`, `source/section-18a-act-level-formalisation-2026-12-23.md`. These models still require source-unit joins and independent legal review.


## B2 declaration-level map reaches all 93 ActRules — 23 December 2026

The B2 crosswalk has now been rebuilt from the exact 93 `wholeActRules` entries and maps every entry to candidate Lean declarations and proof/test locations. AR-004 and AR-006 remain partial because the generic good-faith/confidentiality predicates are not tied to the same report/actor record; the other 91 entries have substantive or commencement-conditional model mappings. This is **not** B2 closure: the 93 ActRules still need exact B1 source-unit IDs, and every provision needs element/exception/effective-version reconciliation. The new s 18(3)–(5) models passed CI 51402859086; the s 18A models passed CI 51403008586. Full register: `source/b2-actrule-93-row-crosswalk-2026-12-23.md`.


## Section 12 and report-protection linkage increment — 23 December 2026

Section 12's earlier catalogue sketch was removed and replaced by substantive predicates in `ProceedingsAndCosts.lean`. The model binds territorial connections to the court's area, preserves alternative complainant/respondent and cause-of-action gateways, imposes no minimum-period threshold, and separates nationwide enforceability. The AR-068 B2 mapping now points to the operative module and a dedicated source/design note.

Sections 2A(3) and 2B(3) now require protection records to match the nonempty report and reporter keys in the originating report. AR-004 and AR-006 crosswalk descriptions now reflect these identity links and their negative regressions.

**Verification status:** section 12 passed exact-head CI at `070d2243d39b24f9ab3c1dfdc4369097337e6328` (run 51407180087). The base report/protection identity-link implementation also passed that build. Additional reporter-mismatch regressions were added afterwards and passed exact-head CI in run 51407503998. Earlier failed runs exposed stale tests and proof-orientation errors; those were corrected rather than suppressed. The entire Act remains incomplete; B1 nested-source-unit reconciliation and per-unit legal-effect review remain open.


## Superseding B1/B2 reconciliation — 23 December 2026

The corrected B1 register now reports 589 labelled candidates across 35 components, 52 s 1 definition parents, four excluded cross-reference continuations and zero repeated candidate paths after contextual hierarchy corrections for ss 6, 11 and 17. Preamble and Schedule units are separately inventoried. Section 17 penalty branches are corrected to the sibling hierarchy beneath s 17(1). These remain provisional comparison-transcription locators, not Gazette-verified canonical IDs.

B2 now maps all 93 ActRule entries. AR-004 and AR-006 are no longer partial at the declaration/identity-link level: both require matching nonempty report and reporter/functionary IDs, with positive, mismatch and missing-key tests. Exact-head CI passed in run 51407503998. s 6A remains commencement-conditional. The B1 source-unit join, per-unit legal-effect/exception/version audit, remaining uncovered semantics and independent legal review remain open. Earlier AR-004/006 partial statements are historical checkpoints superseded by the current B2 crosswalk.


### Regulation 34(2) — civil-witness allowance branch under Magistrates' Courts Act s 51bis — 27 December 2026

Added a bounded cross-statute model for the civil-witness allowance branch incorporated by Regulation 34(2). A witness who attends the identified DVA proceeding is distinguished from a person necessarily required to accompany that witness because of youth or infirmity (including infirmity due to old age). The prescribed allowance is linked to a separately identified and source-verified section 51bis tariff instrument and provision, including an effective-at-attendance-date condition; tariff amounts are parameters, not hard-coded statutory constants. The court's section 51bis power to order no allowance or only a portion is represented explicitly: a zero order yields zero, a partial order must be below the prescribed tariff, and absent such a reduction the prescribed amount is used.

Positive fixtures cover the witness and necessary-companion paths. Negative regressions reject a companion without the statutory necessity/ground, a non-civil proceeding incorrectly routed through the section 51bis civil-witness tariff, a positive amount despite a no-allowance order, a purported partial award equal to the full tariff, stale tariff effectiveness, mismatched tariff-record identity and a non-section-51bis source instrument.

Scope limitation: this formalises the section 51bis civil-witness tariff branch, not every possible provision of the Magistrates' Courts Act that may apply to witnesses in other categories of DVA proceedings. The Gazette tariff remains external and versioned; no historic amount is treated as permanently current. Exact-head CI pending.


### Regulation 34(2) witness financial assistance — exact-head acceptance — 27 December 2026

The section 51bis civil-witness allowance branch passed the pinned Lean build, proof-hole scan and executable model inventory at code head `5f18b4756d611c7a5fd654b6d87d2dd6c0d21fe7`, CI run 52048474339. The model distinguishes the attending witness from a necessary companion on the statutory youth/infirmity ground, joins the current applicable tariff source to the attendance date, and preserves the court's power to disallow or reduce the prescribed allowance. The formalisation is explicitly bounded to civil-witness tariffs under section 51bis; broader possible Magistrates' Courts Act witness provisions remain a separate applicability review. The detailed source audit is `source/regulation-34-witness-allowance-cross-statute-audit-2026-12-27.md`.


### Regulation 35 — Legal Aid Regulation 9 civil merits and child-protection exception — 27 December 2026

Added the general civil-matter gate incorporated through Regulation 35: good prospects of success, good prospects of enforcement, and necessary resources, with a written merit report where applicable. The Legal Aid Regulation 9(3)(c) exception is represented narrowly: a domestic-violence matter to protect a child's best interests does not require a merit report, but the substantive merits, enforcement and resource conditions remain. The exception is bound to a positive protected-child identity and to a child classified in the same Regulation 35 case scope; it is not a free-standing boolean. Positive fixtures cover ordinary civil DVA and child-protection cases. Negative regressions reject missing enforcement prospects/resources, omitted required report, missing report preparation, imposing the report requirement on the child exception, and substituting a non-child identity. Source reconciliation is documented in `source/regulation-35-legal-aid-crosswalk-2026-12-27.md`. Pinned Lean build and proof-hole scan passed at the current code increment; executable model inventory is pending.


### Regulation 35 — child identity and civil-waiting-period priority — 27 December 2026

The child-best-interests merit-report exception is now linked to a positive protected-child identity that must resolve to a person classified as a child in the same case scope. A second cross-reference from Legal Aid Regulation 9(6), inserted by the 2021 amendment, is modelled: where a waiting period is applied to a civil matter involving a child, the matter must receive priority treatment. The child-involved classification is itself joined to a child identity in the same case scope. Negative regressions reject missing priority where the waiting-period trigger applies and a child-involved claim unsupported by a child in the case scope.

The core Regulation 9 civil-merits model, including the child-identity link, passed the pinned Lean build, proof-hole scan and executable model inventory at code head `ef495a85cfa4b901c8cc5e0dd289d0afcea0b5e9`, run 52048966707. The subsequent Regulation 9(6) priority extension is now in CI at latest code head `5410d105d31328bfc1fdc64fcc384477bc026954`, run 52049212874; exact-head acceptance for that extension is pending.


### Legal Aid Regulation 11(12) — concurrent civil legal-aid matters — 27 December 2026

Added `Regulation35ConcurrentCivilMatterDecision` and its linked predicate. The applicant's active civil-matter identities must be positive, unique and include the primary DVA matter. Where more than one civil matter is active, the model requires a positive approval identity matched to its record, an approval assertion, good prospects across the matters, and aggregate costs justified by the benefit to the applicant. A single active matter does not require an approval. The model deliberately does not invent a prohibition on recording an approval where only one matter is active.

Positive regressions cover a single matter without approval and multiple matters with approval. Negative regressions reject missing approval, substituted approval-record identity, absent good prospects, unjustified aggregate costs and omission of the primary DVA matter from the active list. The crosswalk now identifies Regulation 11(12) as part of the Regulation 35 incorporation review. Exact-head CI pending.


### Legal Aid Regulations 11(1), 11(9) and 11(12) — civil exclusions and concurrent matters — 27 December 2026

Added an applicant- and case-bound Regulation 11 grant gate. A grant requires substantial and identifiable material benefit, unless the matter is impact legal services or equality-court litigation; a grant is barred where the applicant is entitled to representation at State Attorney or government-department expense. A denied grant is not forced to satisfy grant criteria. The separate Regulation 11(12) concurrency model limits the applicant to one active civil legal-aid matter unless a positive approval is recorded and matched to its record, all matters have good prospects, and aggregate costs are justified by the benefit. Single-matter applicants need no approval. Positive and negative regressions cover both express material-benefit exceptions, duplicate State-funded representation, applicant identity mismatch, multiple-matter approval, approval provenance, prospects, cost-benefit and primary DVA matter membership.

The 2021 amendment to Legal Aid Regulation 11(3) changes the small-claims exception; its exact amended wording remains in the crosswalk's outstanding source reconciliation rather than being inferred from the original 2017 text. Exact-head CI pending.


### Legal Aid Regulation 31 — partial-subsidy decision — 27 December 2026

Added `Regulation35PartialLegalAidAssessment` and its linked predicate. Under the 2021 amendment, partial subsidy is available for an applicant who fails the means test. The model records the three mandatory decision factors—substantial injustice if aid is not provided, ability to afford own representation, and ability to adjust standard of living—and requires all to be considered when a partial-aid decision is made. For civil matters, it also requires consideration of whether Legal Aid Regulation 9(1) is met. The factors are deliberately treated as matters to consider, not as automatic conjunctive eligibility conditions. A granted partial subsidy must carry a contribution-schedule identity for the Regulation 32 mechanism.

Positive coverage includes a civil DVA applicant who fails the means test, with each factor considered and a contribution schedule identified. Negative regressions reject a grant without means-test failure, omission of each mandatory factor, omission of Regulation 9 consideration for a civil matter, and absence of contribution-schedule identity. Exact-head CI pending.


### Legal Aid Regulations 31–32 — partial subsidy and contribution lifecycle — 27 December 2026

Added `Regulation35LegalAidContributionEvent`, its join to the exact Regulation 31 partial-aid assessment, and `Regulation35LegalAidContributionSourceEvidence`. A partial-aid grant requires a positive contribution-schedule identity, a positive Manual contribution amount and monthly-in-advance payment status. The lifecycle models the four statutory stopping events: full cost recovery, cessation of a criminal trial, conviction plus direct imprisonment, and finalisation of a civil matter. A contribution stream must stop when a stopping event occurs and cannot be marked stopped without one. The model also records discretionary amendment of the contribution amount following changed circumstances and requires a court order granting aid to an applicant who exceeds the means test to provide for a contribution.

The source evidence joins the schedule identity and amount to the Manual and its record, with locator, origin, authenticity and effective-period assertions. Positive regressions cover ongoing civil contributions, civil finalisation and full cost recovery. Negative regressions reject failure to pay monthly in advance, continued contributions after civil finalisation, premature stopping, missing contribution terms in an above-means court order, substituted Manual schedule identity and substituted Manual amount. Exact-head CI pending.


### Legal Aid Regulation 32 contribution lifecycle — exact-head acceptance — 27 December 2026

The Regulation 31/32 partial-aid contribution model, its join to the exact partial-aid assessment and its Manual schedule source-evidence link passed the pinned Lean build, proof-hole scan and executable model inventory at code head `3788b71dc8f2adf3f15f96e1800cd73d54f799aa`, CI run 52050467584. The accepted model covers monthly-in-advance contributions, four statutory stopping events, Manual schedule/amount provenance and the court-order contribution condition.

### Legal Aid Regulation 33 termination and mandatory civil withdrawal — 27 December 2026

Added `Regulation35LegalAidTerminationAssessment`. The model distinguishes discretionary termination grounds (means-test failure, unexplained non-attendance with warrant, unreasonable refusal of settlement) from the mandatory civil withdrawal grounds in Regulation 33(7): trivial/groundless proceedings instituted to annoy, no real or substantial benefit, disproportionate costs relative to relief, or other financial/other reasons that mean legal aid should not have been granted. It also requires a recorded reason for termination, preserves the no-prejudice safeguard for policy/resource termination, and requires continued recipient compliance before a replacement practitioner is appointed after practitioner mandate withdrawal/termination. A positive regression confirms discretionary conduct grounds do not compel termination. Negative tests reject failure to withdraw on mandatory civil grounds, policy/resource termination that prejudices the recipient, and replacement appointment despite recipient non-compliance. Pinned Lean build and proof-hole scan passed at code head `ed918add9ba0b06cb6dcc2aabde996d6b41e3db2`; executable model inventory is pending at run 52050755074.
