# Stage 1 / A5 — section 1 functionary and social-worker semantic mapping tranche

**Date:** 2 January 2027  
**Status:** ACCEPTED — exact-head full CI passed  
**Denominator:** 184 section 1 definition-unit nodes (the separate s 1(1) lead-in is not a definition unit)  
**Newly reconciled in this tranche:** 4/184 nodes (2.17% of the defined denominator); this is an incremental tranche count, not the global accepted numerator.

## Source-unit to model/proof/test mapping

| Canonical source-unit ID | Enacted unit | Active DVA-only model | Proof/test evidence | Disposition |
|---|---|---|---|---|
| DVA:s1-def:L354:functionary | Unnumbered functionary definition parent | DVASection1FunctionaryDetailedEvidence; DVASection1FunctionaryDetailedQualifies; seven-route inventory | dva_s1_functionary_has_seven_routes; route-specific positive/negative examples in DVAActOnly/Functionary.lean | Semantic/model mapping present; external qualifications and directive/designation content remain opaque |
| DVA:s-1:L356:a | Paragraph (a): six occupational/care routes, including social worker | DVASection1FunctionaryRoute; DVASection1FunctionaryDetailedQualifies | Medical-practitioner, health-care-personnel, public-health-official, educator, care-giver and social-worker route fixtures; social-worker identity theorem and mismatch rejection | Same-person evidence required for typed nested routes; s 18B class designation remains separate where enacted |
| DVA:s-1:L359:b | Paragraph (b): any other person designated under s 2A(1) | DVASection2A1DesignationFacts; DVASection2A1DesignationValid; additionalPersonDesignatedUnderSection2A1 | dva_s1_functionary_designated_route_uses_DVA_s2A1; negative designation-route/publication tests in DVAActOnly/Definitions.lean; issuer/recipient link in Section2AMinisterDesignationLink.lean | Ministerial Gazette route kept distinct from the s 18B directive routes |
| DVA:s1-def:L548:social-worker | Unnumbered social-worker definition parent | DVASection1SocialWorkerFacts; DVASection1SocialWorkerQualifies | Positive and negative qualification examples in Definitions.lean; dva_s1_functionary_social_worker_requires_same_person plus positive/mismatch/false-qualification regressions in Functionary.lean | The s 17 Social Service Professions Act registration condition remains an opaque input, attached to an identified person |

## Primary-source/version disposition

- Functionary definition: Act 14 of 2021 s 2, GG 45824, printed p. 10; B1 record source/b1-primary-source-reconciliation-section-1-functionary-2026-12-28.md.
- Social-worker definition: Act 14 of 2021 s 2, GG 45824, printed p. 16; B1 record source/b1-primary-source-reconciliation-section-1-social-worker-2026-12-25.md.
- Exact enacted wording/collation: source/section-1-new-definitions-social-worker-through-weapon-exact-collation.md.
- Commencement of Act 14 provisions relevant here: 14 April 2023 under Proclamation R.117 of 2023. No separate external professional registration rule or directive text is imported.

## Identity-continuity defect and correction

The prior detailed functionary model used a bare socialWorkerQualifies proposition. It could not establish that the registration qualification belonged to the identified functionary. The corrected DVASection1SocialWorkerFacts carries personIdentity and an opaque qualifiesUnderReferencedDefinition condition. The detailed route requires equality between the nested evidence identity and DVASection1FunctionaryDetailedEvidence.personIdentity.

The canonical facts type is shared from DVAActOnly/Definitions.lean; the simple DVASection1FunctionaryEvidence.socialWorker constructor also uses that type. The detailed consumers in ss 2A, 2B, 4(3) and 18B(3) continue to use the same active DVA-only qualification predicate. The s 5(1A)(b) designated-worker consumer now binds both s 17 and s 47 evidence to the same identity and exposes both joins from the active core. U-249 additionally binds that DVA s 17 registration evidence and the s 5(1A)(b) Children's Act s 47 designation evidence to the same designated-worker identity; both external tests remain opaque. See source/dva-section5-designated-social-worker-identity-2027-01-02.md. Legacy DomesticViolence/WholeAct.lean and Verification.lean evidence is not counted.

## Reverse traceability

The model modules carry the canonical source-unit IDs in their module comments. This record maps each ID to the active declaration, proof/test anchor and permitted source record. The reverse map is limited to these four nodes; it does not certify the remaining 180 definition units.

## Remaining work and acceptance boundary

This tranche maps 4 additional nodes. It does not close the full 184-node audit, the 52-term per-occurrence consumer audit, or Stage 1. The remaining definition units still require the same source/version, semantic, active-predicate, positive/negative/boundary, proof/test and reverse-traceability disposition. Actual external registration, s 18B directive contents and s 2A designation notices remain opaque dependencies. Global Batch 16 assurance, other source/commencement holds and independent qualified South African legal review remain open.

**Implementation commits:** 2d53c312, 1a8fd892, 382831bd, 17beff97, 9ef50df0, bb0f7885, 9653ce15, c5e3a9bc, 0706dc78, 7197407f, 243143e0, 3ebca747, 564716b6.

**Verification:** exact-head full CI [53244045092](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/53244045092) passed at `de984411b396a613777d1129b1257d84a247e251`. U-249's implementation and documentation-synchronised exact-head full CI [53249692654](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/53249692654) and [53249826336](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/53249826336) also passed. The four-node tranche is accepted; this does not accept Stage 1 globally.

## Verification repair history

Exact-head workflow [53243340133](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/53243340133) passed the import-boundary, whitespace, proof-hole, pinned-toolchain and complete Lean build stages, but its executable model inventory failed on the positive social-worker fixture: the proof script had not unfolded the newly shared DVASection1SocialWorkerQualifies predicate. This was a proof-script omission, not a model counterexample. Commit 564716b6 adds the missing unfolding to that fixture. The corrected exact-head workflow [53244045092](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/53244045092) passed every stage, including executable model inventory, at `de984411b396a613777d1129b1257d84a247e251`. The tranche is accepted; the wider Stage 1 programme remains open.
