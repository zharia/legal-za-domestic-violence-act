# Section 1 Lean impact audit — statutory lineage and model disposition

**Review date:** 20 December 2026  
**Gold-path anchors:** A1, A2, A5; DVA s 1(1)–(2)  
**Status:** targeted model-impact audit; not a complete definition-by-definition redline or legal review.

## Purpose and controlling source

This audit asks what the established Lean model must retain, version, correct or defer in light of the statutory lineage of DVA s 1. It does not treat a successful Lean proof as proof of statutory fidelity.

The controlling amendment evidence is Act 14 of 2021 s 2, which substitutes the whole of DVA s 1 as amended by Act 31 of 2008. The official Gazette explains that bold text in square brackets denotes omissions and underlining denotes insertions. The replacement became operative on 14 April 2023 under Proclamation R.117/2023 (s 6A excepted). The earlier court-definition substitution under Act 31 of 2008, Schedule 1 item 1, operated from 9 August 2010.

Primary source: Act 14 of 2021, GG 45824, 28 January 2022, s 2, printed pp. 4–18; official PDF: https://www.justice.gov.za/legislation/acts/2021-014.pdf. The PDF text extraction is searchable, but the Gazette typography remains controlling where OCR or transcription is ambiguous.

## Material correction to the preceding lineage note

The prior version of `source/section-1-lineage-audit.md` described “recently” as inserted into the shared-residence limb of the domestic-relationship definition. That is incorrect.

The official amendment text reads: “share or [recently] shared the same residence”. The square-bracket convention expressly marks omitted text. Act 14 of 2021 therefore **deleted** “recently”; it did not insert it. The working consolidated transcription's “share or shared the same residence” is consistent with the enacted 2021 replacement on this point.

Consequences:
- `DomesticRelationshipEvidence.sharedOrFormerlySharedResidence` does not need an extra “recently” condition on the basis of the 2021 text.
- The existing predicate's shared/current-or-former-residence distinction is directionally consistent with the operative wording, subject to a full semantic review of the exact verb and fact boundary.
- The former audit's claim must not be used as a basis for a Lean code change or historical test.
- This correction is recorded as an audit correction, not as a change to the Act or a new legal interpretation.

## Targeted statutory delta and Lean impact register

| Act 14 of 2021 s 2 text / locator | Legislative operation visible in Gazette | Existing Lean anchor | Current disposition |
|---|---|---|---|
| s 1(1), “domestic relationship”, paragraph (f), printed p. 6 | “recently” is bracketed and therefore deleted from “share or [recently] shared the same residence”. | `DomesticRelationshipEvidence.sharedOrFormerlySharedResidence`; `DomesticRelationshipEstablished` | Current predicate does not impose a “recently” requirement. No amendment required on this point. Historical wording must be checked against the original and 2008-era text before a historical selector is specified. |
| s 1(1), “court”, printed p. 6 | The 2021 text retains the magistrate’s-court/district definition and brackets the parenthetical Act number; the 2008 deletion of the family-court alternative remains in force. | `CourtQualification`; `IsDvaCourt` | Current predicate matches the operative class at a high level. No historical family-court route may be reintroduced into the current predicate. Historical versioning is absent. |
| s 1(1), “harassment”, printed pp. 10–12 | The pattern-of-conduct preface and repeated-conduct wording are revised; stalking remains expressly in paragraph (a)(i). | `HarassmentMechanism.followingWatchingStalkingPursuingAccosting` and other `HarassmentMechanism` constructors | Retaining stalking within harassment is correct. The complete mechanism predicates and thresholds still require exact paragraph-level comparison; constructor presence alone is not semantic closure. |
| s 1(1), “domestic violence”, printed pp. 6–8 | Standalone “stalking” is deleted from the list and replaced at that list position by spiritual abuse; other categories are inserted/revised. | `ViolenceForm`; `violenceForms` | The current taxonomy includes spiritual abuse and does not enumerate stalking as a separate violence form. Confirm all 16 forms and the residual/harm condition against the complete enacted list. |
| s 1(1), “weapon”, printed pp. 16–18 | “arm” and “dangerous weapon” are bracketed omissions; a new “weapon” definition is enacted, including specified Firearms Control Act classes and the residual grievous-harm/dangerous-wound limb. | `WeaponClass`; `ConductClassification`; weapon rules in `ProtectionOrders.lean` and `Sanctions.lean` | The current model has the new weapon vocabulary. Verify each imported Firearms Control Act class and the residual limb against the operative external definition; do not carry the former “dangerous weapon” definition into current s 1. |
| s 1(1), “emotional, verbal or psychological abuse”, printed p. 10 | “and” is bracketed; “or” is retained. The former “pattern of” and “repeated” qualifications are also bracketed omissions in the definition. | `EmotionalAbuseQualifies` and `EmotionalAbuseMechanism` | Requires exact semantic review to ensure no pattern/repetition gate has been retained in the current predicate. |
| s 1(1), “economic abuse”, printed p. 8 | “Unreasonable” is bracketed out of the deprivation and disposal limbs; the relief heads and coercion limbs are revised/expanded. | `EconomicAbuseQualifies`; `EconomicAbuseMechanism` | Requires exact review that no general unreasonableness element is imposed where the enacted text deleted it. |
| s 1(1), “physical abuse”, printed p. 14 | The former “means any act or threatened act of” formulation is replaced by “includes”; specific conduct is enumerated, including non-consensual administration of substances and withholding medication. | `PhysicalAbuseQualifies`; `PhysicalAbuseMechanism` | Requires exact semantic comparison of the open-ended “includes” formulation and each enumerated mechanism. |
| s 1(1), “intimidation”, printed p. 12 | The definition is recast into four conduct limbs with an express intent-to-compel condition. | `IntimidationFacts`; `IntimidationQualifies` | Current model expresses a specified conduct limb and intent condition; verify the four routes and electronic-communication qualification individually. |
| s 1(1), “related person” and “related person abuse”, printed pp. 16–18 | New definitions are enacted, including family/household/close-relationship routes and enumerated conduct against related persons. | `RelatedPersonDefinitionEvidence`; `RelatedPersonAbuseQualifies` | Existing semantic anchors are present. Verify exact route boundaries and that no shared-residence condition is imported from the separate domestic-relationship limb. |
| s 1(1), “functionary”, “health care personnel”, and public-health official, printed pp. 12–14 | The definition incorporates s 18B designation requirements and the additional s 2A(1) designation route. | `FunctionaryQualification`; `IsFunctionary`; `IsDvaHealthCarePersonnel`; `IsDvaPublicHealthOfficial` | Existing typed gates reflect the separate designation routes. Exact source-to-predicate and effective directive evidence remain open. |
| s 1(1), “third party actor” and “respondent”, printed p. 16 | New third-party actor definition and respondent's third-party-use route are enacted. | `ThirdPartyActorDefinitionAssessment`; `ThirdPartyAttribution`; respondent qualification | Existing predicates distinguish outsider status, respondent link, and commission/aiding alternatives. Full cross-section reconciliation with s 1(2)(c) remains open. |

This is a targeted impact register, not an exhaustive delta table. It deliberately does not claim that every section 1 term has been compared word-for-word.

## Revalidation rules for existing proofs

1. **Preserve internal proofs** unless the statutory comparison demonstrates a faulty premise or definition. A theorem about the current Lean predicate remains logically valid even if the predicate later requires correction.
2. **Do not promote logical validity into legal fidelity.** A proof is source-qualified only when its declaration is linked to the exact statutory version, locator and effective interval.
3. **Do not add a “recently shared” condition.** The official amendment marks “recently” as omitted.
4. **Do not create a current standalone stalking form.** Stalking remains one of the harassment mechanisms.
5. **Do not use the deleted “dangerous weapon” definition as the current s 1 definition.** Historical references elsewhere must be checked separately.
6. **Do not create historical Lean versions by ordinal matching.** Original definitions use roman numerals; the 2021 replacement uses alphabetically ordered text and a whole-section substitution. Match by defined-term identity and exact wording.
7. **Do not expand B–E implementation while A1/A2 remain open.** This audit identifies dependencies; it does not authorise new delegated-instrument or external-statute work.

## Required next work

- Complete the Gazette-verified, term-by-term s 1 delta table, including every unchanged term and all insertions, omissions and substitutions.
- Reconcile the current consolidated transcription against the full Act 14 of 2021 s 2 text and the original/2008 historical versions; record every transcription discrepancy.
- For each Lean declaration in `Definitions.lean`, record exact statutory locator, source version, effective interval, semantic disposition, regression anchors and unresolved external-law dependencies.
- Add historical-version Lean types or selector logic only after the exact historical wording and savings consequences are settled.
- Reconcile each affected definition to every operative DVA use before treating A5 as complete.

## CI and code status

No Lean source was changed in this audit increment. The previously checked workflow run 50544680411 completed successfully for commit `670bfec325542b272c70785d8d2e34265ae3e046`; it is not a new run for this documentation increment and must not be represented as verification of a later code tree.

## Identity crosswalk result — 20 December 2026

The original-to-replacement identity pass is now recorded in `source/section-1-definition-identity-crosswalk.md`. It reconciles all 24 original defined-term identities: arm, dangerous weapon and standalone stalking are deleted; 21 identities continue, although several are materially revised; 31 defined-term identities are new in the 2021 replacement. The correct count is 21 + 31 = 52. Cross-checking exposed that the existing 51-row coverage matrix omitted “capture”, although `IsDvaCapture` already exists in `Definitions.lean`; the matrix is being corrected.

This count check is not a token-level redline and does not qualify every Lean declaration. The next A1/A2/A5 increment is exact phrase/paragraph collation for each identity, followed by the source-version/interval and operative-use mapping. No historical selector or Lean change is authorised by the identity pass.
