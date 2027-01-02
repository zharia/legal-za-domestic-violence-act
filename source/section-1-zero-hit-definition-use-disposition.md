# Section 1 definitions with no exact literal hit — first-pass use disposition

**Review date:** 20 December 2026  
**Checklist:** A5  
**DVA anchor:** s 1(1), especially the umbrella definition of “domestic violence”, “domestic relationship”, “related person”, “functionary”, and s 1(2).  
**Source inputs:** `source/section-1-defined-term-textual-use-inventory.md`; `DomesticViolence/Model.lean`; `DomesticViolence/Definitions.lean`

## Method

The existing textual-use inventory searches each current defined-term label as an exact literal phrase outside s 1. This note classifies the subset reported as having no exact hit. A zero exact hit is not treated as proof that a defined term has no operative use: some terms are used inside other s 1 definitions, some are constituent forms of the umbrella definition of domestic violence, and some appear in operative text in inflected or shortened form.

The comparison text is a discovery aid. This is a first-pass source-to-model disposition, not a complete enacted-text cross-reference reconciliation. A named Lean declaration is evidence of a representation, not proof that every statutory condition is implemented.

## 1. Constituent forms of “domestic violence”

The following defined terms are constituent categories within s 1(1)'s umbrella definition of “domestic violence”. Their operative relevance is therefore transitive: the Act uses “domestic violence” in operative provisions, and the constituent categories determine what conduct can satisfy that defined umbrella. The fact that the individual category label is not repeated elsewhere is expected and must not be read as semantic redundancy.

| Defined term | DVA source role | Current model representation | First-pass assessment |
|---|---|---|---|
| physical abuse | Constituent form of domestic violence | `ViolenceForm.physicalAbuse`; `PhysicalAbuseMechanism`; `PhysicalAbuseFacts`; `PhysicalAbuseQualifies` | The predicate now requires complainant-directed conduct; the three substance-administration alternatives additionally require a qualifying statutory substance class and absence of consent. Regressions cover non-substance violence, wrong target, missing class and consent boundaries. |
| sexual abuse | Constituent form of domestic violence | `ViolenceForm.sexualAbuse`; `SexualAbuseFacts`; `SexualAbuseQualifies` | A qualifying predicate exists; confirm every source limb and boundary in the definition-level audit. |
| emotional, verbal or psychological abuse | Constituent form of domestic violence | `ViolenceForm.emotionalVerbalPsychologicalAbuse`; `EmotionalAbuseFacts`; `EmotionalAbuseQualifies` | A qualifying predicate exists; verify the enacted list of conduct examples and harm element. |
| economic abuse | Constituent form of domestic violence | `ViolenceForm.economicAbuse`; `EconomicAbuseMechanism`; `EconomicAbuseFacts`; `EconomicAbuseQualifies` | The predicate now separates deprivation (legally due OR necessary resources), disposal (household effects OR other property interest, without permission), use of financial resources without permission, and the two coercion alternatives. Positive and negative regressions cover each condition. |
| intimidation | Constituent form of domestic violence | `ViolenceForm.intimidation`; `IntimidationFacts`; `IntimidationQualifies` | Predicate exists; retain the specified threat/violence/liberty-deprivation and compulsion-intent conditions. |
| harassment | Constituent form of domestic violence | `ViolenceForm.harassment`; `HarassmentMechanism`; `HarassmentFacts`; `HarassmentQualifies`; `HarassmentParagraphABeliefScope`; `HarassmentQualifiesUnder` | Predicate distinguishes all ten enacted mechanisms, complainant-only routes, unreasonable property interference and the distinct communication effects. The paragraph (a) belief-clause scope is now parameterised: common-scope (current default) versus loitering-only. U-078 remains open for independent legal interpretation; regressions prove the readings diverge for following without a belief finding while loitering requires the belief condition under both. See `section-1-harassment-belief-clause-scope-2026-12-24.md`. |
| sexual harassment | Constituent form of domestic violence | `ViolenceForm.sexualHarassment`; `SexualHarassmentFacts`; `SexualHarassmentQualifies` | Predicate exists; confirm all statutory alternatives and knowledge standard. |
| related person abuse | Constituent form of domestic violence | `ViolenceForm.relatedPersonAbuse`; `RelatedPersonAbuseFacts`; `RelatedPersonAbuseQualifies` | Predicate exists and preserves the complainant-harm capability link. |
| spiritual abuse | Constituent form of domestic violence | `ViolenceForm.spiritualAbuse`; `SpiritualAbuseMechanism`; `SpiritualAbuseFacts`; `SpiritualAbuseQualifies` | Predicate requires complainant-directed conduct across all alternatives; the hatred route additionally requires the religious/spiritual-belief nexus plus incitement, while prevention of constitutional freedom/external manifestation and manipulation to justify or rationalise abuse remain separate alternatives. |
| damage to property | Constituent form of domestic violence | `ViolenceForm.damageToProperty`; `PropertyDamageFacts`; `PropertyDamageQualifies` | Predicate exists; it requires wilful damage/destruction or threat and the statutory property nexus. |
| elder abuse | Constituent form of domestic violence | `ViolenceForm.elderAbuse`; `ElderAbuseFacts`; `ElderAbuseQualifies` | Predicate exists; incorporated Older Persons Act version remains a separate effective-date dependency. |
| coercive behaviour | Constituent form of domestic violence | `ViolenceForm.coerciveBehaviour`; `CoerciveBehaviourRoute`; `CoerciveBehaviourFacts`; `CoerciveBehaviourQualifies` | Verified against the enacted two-route definition: forced abstention is paired with a lawful right to do the conduct; forced action is paired with a lawful right to abstain. The route constructors prevent cross-matching. |
| controlling behaviour | Constituent form of domestic violence | `ViolenceForm.controllingBehaviour`; `ControllingBehaviourFacts`; `ControllingBehaviourQualifies` | Verified: dependence OR subservience is the effect gateway; four statutory examples are inclusive optional mechanism evidence, not an exhaustive mandatory list. |
| expose a child to domestic violence | Constituent form of domestic violence | `ViolenceForm.exposingChildToDomesticViolence`; `ChildExposureFacts`; `ChildExposureQualifies` | Predicate exists; preserve intentionality and the child seeing, hearing or experiencing effects. |

**Important boundary:** `ViolenceForm` is a category inventory. It does not itself prove that a particular incident satisfies the detailed definition. The four previously identified category-only gaps now have dedicated qualification predicates and positive/negative/boundary regressions. A further composition increment adds `DomesticViolenceFormEvidence` and `DomesticViolenceDefinitionQualifies`, tying each of the sixteen evidence constructors to its `ViolenceForm` value; only the residual paragraph (j) constructor carries the harm/reasonable-belief condition. Exact-head CI passed in run 50562262392. Full definition-to-use reconciliation remains open.

## 2. Indirect definition dependencies and lexical variants

| Defined term | Where its meaning enters the Act | Lean representation found | Reconciliation required |
|---|---|---|---|
| care giver | Included as a direct qualification route within “functionary”; functionary duties are operative under ss 2A, 4(3) and regulation 4. | `CareGiverQualification`; `IsDvaCareGiver`; `FunctionaryQualification.careGiverEvidence`; `IsFunctionary` | Verified: the canonical functionary predicate requires typed age and alternative care-responsibility/substantial-contact evidence; bare route flags are rejected. s 2A and s 4(3) wrappers require the same embedded evidence. Exact-head CI run 51374992843. |
| educator | Included as a direct qualification route within “functionary”. | `EducatorQualification`; `IsDvaEducator`; `FunctionaryQualification.educatorEvidence`; `IsFunctionary` | Verified: the canonical functionary predicate requires typed institutional/activity evidence; bare route flags are rejected. s 2A and s 4(3) wrappers require the same embedded evidence. Exact-head CI run 51374992843. |
| health care personnel | A designated National Health Act category is a functionary route; s 18B designation is a separate gate. | `IsDvaHealthCarePersonnel`; `FunctionaryQualification` | Preserve the conjunctive NHA qualification and DG Health designation; do not treat all health personnel as functionaries. |
| medical practitioner | Included as a direct qualification route within “functionary”. | `MedicalPractitionerQualification`; `IsDvaMedicalPractitioner`; `FunctionaryQualification.medicalPractitionerEvidence`; `IsFunctionary` | Verified: the canonical functionary predicate requires typed Health Professions Act registration evidence; bare route flags are rejected. s 2A, s 4(3) and regulation 4 consumers inherit the requirement. Exact-head CI run 51374992843. |
| official in the employ of a public health establishment | A separately designated public-health employee route within “functionary”. | `IsDvaPublicHealthOfficial`; `FunctionaryQualification`; `IsFunctionary` | Preserve employer qualification, employment and DG Health designation as separate conjunctive conditions. |
| close relationship | Used within the domestic-relationship route and the related-person definition. | `CloseRelationshipJudicialAssessment.ConcernsParties`; `DomesticRelationshipEvidence`; `RelatedPersonDefinitionEvidence`; `CloseRelationshipDomesticRoute.Qualifies` | Court assessment is now identity-bound to the exact complainant/respondent or complainant/related-person pair. Shared/formerly-shared residence remains specific to domestic-relationship s 1(1)(f), not the related-person route. Code head 1aaf9401f9552405f61864eeb10ac6abccd18017; exact-head CI pending. U-083 retains the separate statutory-criteria interpretation question. |
| clerk of the court | The defined identity is used in operative provisions in the shortened textual form “clerk” rather than the complete definition label. | `IsDvaClerkOfCourt`; `Section4ClerkDefinitionLink`; `Section5ClerkDefinitionLink`; `Section10ClerkDefinitionLink`; `Section13ClerkDefinitionLink` | Section 4(2), 4(7)(a)–(b), 4A(4), 5(7)–(8), 10(3) and 13(1)(a) now require the statutory clerk qualification in their linked models. Assistant-clerk inclusion is preserved; non-clerk s 13 actors remain separate. Remaining clerk occurrences across the whole Act and instruments still require audit. |
| electronic communications network | Incorporated into the DVA electronic-network definition and used as a condition of the service/disclosure definitions. | `IsDvaElectronicCommunicationsNetwork`; `IsDvaElectronicCommunicationsService`; `IsDvaElectronicDisclosure` | Confirm that the ECA network meaning plus computer-system inclusion is consumed by the operative electronic-service/disclosure rules. |
| disclose by means of an electronic communications service | The definition is consumed through the inflected/structural disclosure wording in the electronic-communications provisions, particularly s 5B and s 7. | `ElectronicDisclosureFacts`; `IsDvaElectronicDisclosure` | Exact infinitive-phrase search is a false negative. Reconcile each send/store/link route and its view/copy/download condition to the enacted wording. |
| third party actor | Used in the respondent definition and s 1(2)(a)–(c) attribution/remedy rules, all within s 1. | `ThirdPartyAttribution`; `RespondentDefinitionAssessment`; section 1(2) route predicates | The outside-s 1 search intentionally omits the operative s 1(2) uses. Ensure actor qualification and respondent attribution remain separate. |

## 3. A5 implementation gaps exposed by this pass

1. **Constituent-form predicates now exist for all four previously identified gaps.** Physical abuse and economic abuse preserve their statutory qualifiers; harassment and spiritual abuse preserve their separate alternatives and boundary conditions. Their composition into the domestic-violence umbrella is now represented and verified; complete paragraph-to-predicate and 52-term cross-section mapping still require review.
2. **Functionary route linkage:** the s 2A reporter-status consumer is now connected to the aggregate `IsFunctionary` qualification through `Section2AFunctionaryDefinitionLink` in `WholeAct.lean`. Individual occupational/designation routes remain subject to their own source and external-version checks; do not repeat the completed s 2A bridge.
3. **Shortened/inflected terms defeat literal phrase search:** “clerk” and the disclosure verb forms require a provision-by-provision actor/action reconciliation rather than an exact phrase count.
4. **The domestic-violence umbrella now has an explicit composition check:** `DomesticViolenceFormEvidence` maps each of the sixteen statutory forms to the correct `ViolenceForm` constructor and delegates to the relevant qualification predicate; `DomesticViolenceDefinitionQualifies` also requires form/classification agreement and the selected constituent predicate; the paragraph (j) harm/reasonable-belief condition is internal to the residual constructor only. Exact-head CI passed in run 50562262392. The remaining issue is paragraph-level source-to-predicate reconciliation for the other defined terms and operative consumers, not the existence of the composition function.

## 4. Scope and verification boundary

This increment classifies the no-exact-hit subset and records the current predicates. It does not claim that all 52 terms have been reconciled against every operative use, nor does it close A5, A1 or A2. No character-level redline, adjacent-statute formalisation, or B8 work was undertaken. The Lean implementation and regressions are recorded in the progress ledger; the four-predicate and composition implementation passed exact-head CI in run 50562262392.

Sources: DVA s 1(1)–(2), s 2A, ss 5B and 7; Act 14 of 2021 s 2 (GG 45824, printed pp. 4–18); `DomesticViolence/Model.lean` and `DomesticViolence/Definitions.lean` at the reviewed main head.


## Functionary route linkage to s 2A — 20 December 2026

The functionary indirect-use row is now connected to its operative reporting use. The s 2A reporting record's occupational-status proposition is reconciled with the section 1 `FunctionaryQualification` / `IsFunctionary` model by `Section2AFunctionaryDefinitionLink` in `WholeAct.lean`. This prevents the cross-section model from accepting a reporter-status assertion that is unsupported by any defined statutory route. The bridge preserves the independent NHA and section 18B designation inputs for health-care personnel and does not claim to model the contents/existence of the relevant designation instrument. This resolves the identified functionary-link gap only; it is not the complete 52-term cross-section reconciliation.


### Clerk definition use reconciliation — 20 December 2026

The section 1 clerk identity is now linked to the statutory clerk roles in DVA ss 4(2), 4(7)(a)–(b), 4A(4), 5(7)–(8), 10(3) and 13(1)(a). See `Section4ClerkDefinitionLink`, `Section5ClerkDefinitionLink`, `Section10ClerkDefinitionLink` and `Section13ClerkDefinitionLink` in `WholeAct.lean`, with positive/negative verification in `Verification.lean`. This closes the identified actor-qualification gap for these provisions only; remaining lexical occurrences of “clerk” and the complete 52-term cross-section reconciliation remain open.


**Verification:** the clerk qualification link code passed exact-head CI in run [50563683601](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/50563683601) for commit `7a1b76eecc2b69fb80f39c880a3a3f8d2b88d11f`. This does not expand the scope of the bounded reconciliation above.


### Electronic-disclosure definition linked to s 5B — 20 December 2026

The section 1 disclosure predicate is now consumed explicitly by the s 5B(1) provider-direction model through `Section5BElectronicDisclosureDefinitionLink` in `WholeAct.lean`. This is limited to the s 5B gateway and does not imply all electronic-communication uses have been reconciled.


**Verification:** the electronic-disclosure → s 5B cross-reference passed exact verification-head CI in run [50563883891](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/50563883891), commit `ff9be56aa3a68c422e22368ecca80f487f4e636a`.


## Section 13 service-actor qualification links — 22 December 2026

The earlier s 13 clerk link was not the complete actor reconciliation: s 13(1)(a) also permits a sheriff and a peace officer. Their s 1 qualification predicates already existed, but the service actor model did not require those qualifications when either role was selected. `Section13SheriffDefinitionLink` and `Section13PeaceOfficerDefinitionLink` now close that specific connection in `WholeAct.lean`. Regressions preserve the acting-sheriff route and reject an unappointed sheriff and a person without the incorporated peace-officer qualification. See `source/section-1-institutional-repository-definitions.md` and `docs/TRACEABILITY.md`. This is not a full audit of every occurrence of these defined terms elsewhere in the Act.

 
## Section 3 peace-officer consumer disposition — 22 December 2026

The section 1 “peace officer” definition is now linked to s 3(1) discretionary arrest, s 3(2) mandatory arrest and s 3(3) non-SAPS assistance through Section3ArrestDefinitionLink and Section3AssistanceDefinitionLink. The two arrest thresholds remain separate. Regressions reject an unqualified officer. See docs/TRACEABILITY.md and source/section-1-institutional-repository-definitions.md. This does not close the whole-Act use audit or external CPA currency.


## Clerk definition: section 6(6)(a) operative-use disposition — 22 December 2026

The clerk's immediate forwarding duty after final-order issuance is now linked to the section 1 appointed-clerk / appointed-assistant-clerk qualification through Section6ClerkForwardingDefinitionLink. The link requires same-qualified-clerk correspondence and preserves the distinct respondent-service and complainant-service events. It excludes the separate section 6(6)(b) integrated-repository capture obligation; no section 6A commencement inference is made. This closes the s 6(6)(a) actor-use connection only, not the complete Act-wide clerk or 52-term consumer audit.


### Canonical functionary direct-route evidence — 23 December 2026

The four direct routes above are no longer merely parallel typed predicates. The canonical `FunctionaryQualification` embeds typed evidence and `IsFunctionary` requires it whenever the matching route flag is asserted. This requirement is inherited by the original section 2A, section 4(3) and regulation 4 consumer links. Social-worker evidence uses the s 17 Social Service Professions Act registration predicate; educator evidence uses the statutory institutional/activity predicate. Four negative regressions reject bare flags without evidence. The canonical no-bypass implementation passed exact-head CI in run [51374992843](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/51374992843), code head `16c27471103dae5d06d6c647de7bb99a224b1ca3`. The external enactments and real-world evidence remain separate dependencies; the full 52-term A5 reconciliation is still open.


## Coercive and controlling behaviour definition audit — 24 December 2026

The two category predicates have been corrected to mirror their distinct statutory structures. Coercive behaviour has two direction-specific routes with the lawful-right condition paired to the correct route. Controlling behaviour requires the effect of dependence or subservience; the four examples following “includes” are not mandatory and are not treated as exhaustive. The paragraph (j) residual harm/reasonable-belief requirement remains inside `ResidualConductQualifies`; it is not a global conjunct in `DomesticViolenceDefinitionQualifies`. This closes the identified definition-level semantic gap only; no complete A5 operative-consumer reconciliation is claimed. See `source/b1-primary-source-reconciliation-section-1-coercive-and-controlling-behaviour-2026-12-24.md` and the source-unit/consumer reconciliation `source/stage1-section1-coercive-behaviour-source-unit-2027-01-02.md`.


## Section 1 “communication” → harassment paragraphs (c), (d), (h), (i) — 24 December 2026

Typed communication evidence has now been added to the four identified harassment uses. Paragraph (c) separates repeated sending/delivery from leaving a non-electronic communication for discovery, with package/other-object routes kept separate. Paragraph (d) accepts either non-electronic communication or electronic communication for unauthorised access. Paragraph (h) preserves electronic disclosure to the complainant versus causing receipt of a non-electronic communication; paragraph (i) preserves electronic disclosure to another person versus making a non-electronic communication available. Each event is joined to its typed item identity. Implementation and regressions: `DomesticViolence/Definitions.lean`, `DomesticViolence/Verification.lean`; source note `source/b1-primary-source-reconciliation-section-1-communication-2026-12-24.md`. Exact-head CI [51647544684](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/51647544684) was pending full model inventory at this update. U-084 remains open pending CI acceptance and final review.


**Disposition — RESOLVED (bounded communication-to-harassment tranche), 24 December 2026.** Exact-head CI [51647544684](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/51647544684) passed at code head `f0024a42b079b4cb1e3005c1ac5131c08371632c`, including whitespace validation, proof-hole scan, Lake resolution, full Lean build and executable model inventory. The typed event/content classes and identity join are now accepted for the identified paragraph (c), (d), (h) and (i) routes. This closes U-084 only; it does not close all harassment semantics or the wider A5 52-term consumer audit.


## Section 4 / section 5 consumer links — 24 December 2026

The umbrella domestic-violence composition is now consumed in two distinct evidentiary settings:
- Section 4(1): `Section4ComplainantAllegationLink` binds the complainant assessment to a typed allegation with matching principal parties and target, and a respondent/direct or statutory third-party actor route. It preserves allegation status; it does not require a final finding.
- Section 5(2): `Section5InterimDomesticViolenceEvidenceLink` binds the incident classification and typed form evidence to the prima facie limb. It ties the prima facie proposition to the complete selected constituent form (including paragraph (j)'s internal threshold where applicable); s 5(2)'s additional complainant-harm and immediate-necessity findings remain separate. It does not turn the prima facie threshold into a final merits test.

Exact-head CI for these new consumers is pending. The model does not authenticate source evidence or decide admissibility / prima facie sufficiency. See `source/section-1-domestic-violence-consumer-links-sections-4-and-5-2026-12-24.md`.


## Capture — definition-to-operative-use reconciliation update (27 December 2026)

The initial indirect-use scan omitted the capture term from its displayed rows and the matrix row only named IsDvaCapture. That presentation is stale. The source and code audit confirms document-specific capture links for the identified operative uses in ss 4, 4A, 5 and 6. The shared event evidence binds statutory section, responsible actor and document identity to CaptureQualification; an occurred capture event requires the defined integrated repository, prescribed manner, prescribed format and storage. The section-specific wrappers preserve the trigger and document class for each use.

Exact-head full CI acceptance exists for the integrated ss 4/4A/5/6 tranche (51655691226) and the later s 5(3)(c), s 5(5)(b) and s 5(4)(c) increments (51689552942, 51689929455 and 51690043788). The A5 model-level consumer-link work is implemented and CI-accepted for those heads. U-082 remains open only for document-universe completeness, omission/duplication resistance, provenance and evidence that the s 6A repository/directives are actually established/available; these are not to be converted into unsupported statutory facts or used to imply s 6A has commenced.


## Sheriff — s 5, s 6 and s 13 consumer disposition (27 December 2026)

The sheriff definition is not confined to s 13. The three operative uses are s 5(3)(a)(iii), s 6(5)(b) and s 13(1)(a). Section 5 interim service and section 6 final-order service consume DvaServiceActorDefinitionLink through their respective service-definition wrappers; section 13 uses Section13SheriffDefinitionLink. Each selected sheriff route requires IsDvaSheriff, including the statutory acting-sheriff alternative. The service actor alternatives remain conditional: this does not impose sheriff qualification on clerk or peace-officer routes.
