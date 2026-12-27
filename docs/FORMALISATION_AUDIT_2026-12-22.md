# Formalisation audit — 22 December 2026

## Executive assessment

The repository contains a substantial, kernel-checked Lean model, a broad provision and instrument inventory, and an executable regression suite. The public aggregate imports the principal domain modules; `Main.lean` imports both the aggregate and `DomesticViolence.Verification`. The latest pre-audit exact-head run, [51160671609](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/51160671609), passed the pinned Lean build, proof-hole scan and executable model inventory.

**Audit conclusion: partial assurance, not legal verification.** The code is structurally coherent and the CI gate is meaningful, but a passing build cannot establish that the source transcription, every legal rule, or every proposition-valued input is correct. The project documentation already recognises these boundaries. This audit adds a concrete semantic correction and records the remaining assurance gaps.

## Scope and method

Reviewed the current `main` state at `8b64317ff7e6b1e7208be96ac62c43781d198792` and the core formalisation path:

- `DomesticViolence/Model.lean`: core actors, open-textured assessments, procedural thresholds and shared invariants.
- `DomesticViolence/Definitions.lean`: defined-term qualification and external-law interfaces.
- `DomesticViolence/WholeAct.lean`: component/subsection and normative-rule registers.
- `DomesticViolence/Procedure.lean`, `Regulations.lean`, `RegulationSemantics.lean`, `ProtectionOrders.lean`, `Sanctions.lean`, `ArrestAndEntry.lean`, `Reporting.lean`, `NationalInstruction.lean` and `DepartmentalDirectives.lean`: representative operative models.
- `DomesticViolence.lean`, `Main.lean`, `Verification.lean`, `docs/FORMALISATION.md`, traceability and outstanding-work records.

Checked the import/build path, executable regression coverage, proof-hole gate, selected positive and negative boundary cases, and the distinction between formal assumptions and derived conclusions. This was a semantic and architecture audit, not a new full primary-Gazette collation or an independent legal opinion.

## Finding F-01 — reasonableness could be treated as assessed without an assessment

**Severity: High — corrected in code and exact-head CI-verified.**

Before correction, `ReasonablenessAssessment.Determined` checked only that the decision-maker was one of the permitted actors. It did not require that the actor had actually made the assessment. The section 2 compliance predicate relies on this value before applying the conditional notice and explanation duties. Consequently, a record could name an authorised actor, set `reasonablyPossible := False`, and pass the compliance gate without representing a completed reasonableness assessment.

The existing negative `ReasonablenessAssessment.Valid` regression did not catch this: it failed because its evidence source was absent, not because the reasonableness conclusion or completion of the assessment was checked.

**Correction:** added a distinct `assessmentMade : Prop` field. `Determined` now requires both an authorised decision-maker and a completed assessment. The outcome remains separate: a completed negative conclusion (`reasonablyPossible := False`) remains a valid route and does not force the notice/explanation duties. Added positive and negative regressions for that distinction, and propagated the new field through the existing section 2 fixtures.

Code commits:
- `c80477d4e159dbf2c5828801a88d75ad6617adda` — model correction.
- `40443ea1742b8474acf844eeecf1ebeb5bcca09e` — verification regressions and updated fixtures.

At the time this initial finding was drafted, the exact-head workflows were queued/in progress: [51161471006](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/51161471006) and [51161488058](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/51161488058). The subsequent verification addendum below records the successful exact-head result.

## Finding F-02 — catalogue coverage is not semantic completeness

**Severity: High — open, accurately bounded in existing documentation.**

`WholeAct.ActRule` stores actor, modality, effect, trigger, consequence and anchor, but the trigger and consequence are descriptive strings. The catalogue is useful for navigation and traceability; it does not itself encode executable legal conditions. The theorem that the rule catalogue exceeds a row count proves only that the list is non-empty at that size. Similarly, component and subsection counts prove inventory shape, not that every operative paragraph has been semantically modelled.

**Disposition:** no false closure claimed. Continue to treat the descriptive catalogue, subsection register and instrument counts as coverage aids. A provision should be marked substantively formalised only where an operative predicate, a reasoned non-mechanisable disposition, or an explicit external-law boundary is recorded and linked to tests.

## Finding F-03 — proposition-valued inputs are assumptions, not evidence

**Severity: High — architectural limitation, open.**

Many model structures use `Prop` fields for facts, allegations, professional assessments, judicial findings, service events, statutory designations and parliamentary records. Lean proves consequences conditional on those propositions. It does not establish that the underlying event happened, that a source is authentic, or that a decision-maker reached the asserted conclusion.

Some assessment types add evidence-basis structures and separate evidence-backed predicates. This is a useful pattern, but it is not uniformly enforced across all legal domains. A theorem named “requires” often projects a conjunct from a compliance predicate; that is a valid logical consequence, not independent proof that the predicate faithfully captures the statute.

**Disposition:** retain explicit assumptions where mechanisation would invent facts or usurp judicial/professional judgment. Improve high-impact interfaces with typed provenance, source references, dates, actor identity and evidence status. Keep compliance, evidential support and legal conclusion as separate layers.

## Finding F-04 — identity links are not yet identity-safe data structures

**Severity: Medium — partially corrected for section 19A; broader assurance remains open.**

The section 19A reporting links and the section 3 peace-officer actor links have now been strengthened. The s 19A(1)(b) section 18A and section 18B Director-General routes, the s 19A(2) Minister route, and the section 3 arrest and non-SAPS assistance routes no longer rely on free-standing same-person propositions. Each operation record carries an opaque identity token and the relevant qualification link requires explicit equality with that token. Positive and deliberate-mismatch regressions cover these routes; all five departmental section 18B qualification routes remain exercised.

This is a machine-checkable identity join within the model, not proof that the token was correctly assigned to a real person or that the person held the relevant office on the operative date. The tokens are not credentials, evidence of appointment, or an authenticated personnel register. Other identity/provenance assumptions elsewhere in the model and the evidence needed to ground identifiers in real-world office-holders remain open.

**Disposition:** retain the scoped section 19A equality correction. Continue the wider actor-identity audit, and add dated appointment/source evidence where a reliable authoritative source exists. Keep identity correspondence, office qualification and evidential provenance as separate requirements.

## Finding F-05 — date constants are not calendar proofs

**Severity: Medium — open.**

The section 19A dates are represented as fixed `StatutoryCalendarDate` constants. The associated `decide` theorem confirms that the constants equal the same literals; it does not derive the twelve-month deadline from assent or prove calendar arithmetic. The generic `ParliamentaryInstrumentDeadline` abstraction also uses a month count and a separate report proposition rather than a date-calculation function.

The source documentation correctly warns that 28 February is a boundary marker and does not establish that a report delivered at any time on that date necessarily satisfies the statutory phrase “before the end” of the month.

**Disposition:** keep the source-anchored dates as declared facts for now; do not describe their current theorem as a proof of calendar computation. A future date layer should use a real calendar representation and encode the statutory interval wording explicitly.

## Positive findings

- The public aggregate imports the principal model modules, and the executable entry point imports `Verification`; this avoids the earlier failure mode in which newly added modules were not actually compiled by CI.
- The latest pre-audit CI passed the pinned toolchain, whitespace, proof-hole scan, aggregate build and executable inventory.
- The proof-hole search found no `sorry`, `admit` or `axiom` declarations in the checked source search; the CI proof-hole gate also passed on the pre-audit head.
- Core models generally preserve important legal distinctions: allegation versus finding, discretionary versus mandatory arrest, issue versus service/effectiveness, interim versus final thresholds, and separate reporting actors.
- The documentation does not claim that inventory counts or Lean proofs certify the legal correctness of the supplied consolidation. The known source-currency, commencement, external-law and independent-review limitations remain visible.

## Remaining audit work

1. F-01 exact-head CI has passed; retain the run as its verification evidence.
2. Extend the semantic-vacuity review beyond the shared core to every operative module and its consumers; prioritise predicates used in actual compliance gates, not orphaned declarations.
3. Strengthen typed provenance and identity joins where a proposition-valued assumption currently carries a high-consequence actor or evidence claim.
4. Replace inventory-only closure claims with provision-level semantic dispositions and bidirectional traceability.
5. Continue primary-source and legal review independently of Lean compilation. In particular, the Act consolidation, delegated instruments, commencement, external statutes and parliamentary records remain subject to their existing open audit items.

## Audit status

This is a first structured audit increment, not sign-off of the entire formalisation. F-01 is corrected in code and awaiting exact-head CI. F-02 through F-05 remain open design/assurance limitations and must not be treated as defects silently resolved by the build.


## Verification addendum — 22 December 2026

The exact regression/code head `40443ea1742b8474acf844eeecf1ebeb5bcca09e` passed [CI run 51161488058](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/51161488058). The pinned Lean setup, whitespace gate, proof-hole scan, Lake resolution, full formalisation build and executable model inventory all completed successfully. The earlier run [51161471006](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/51161471006) tested the intermediate model-only commit before the Verification fixture updates had landed; its inventory failure was expected from the missing new record fields. The subsequent exact-head run includes the complete model and regression changes and passed. F-01 is therefore **code-corrected and CI-verified**. F-02 through F-05 remain open as stated above.


A further verification refinement made the section 2 consumer guarantee explicit: two projection theorems now expose that a compliant section 2 assessment necessarily includes both the notice and explanation reasonableness assessments having actually been made. The regression suite checks those projections from the full compliance predicate. Code commits: `c6b4a75acdd3c5ec43d93c6c6d3f471886c5b94a`, `e8f63b382c061e9da5ad5598ebe7c0b48f3a324c`. The latest exact-head workflow [51161904709](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/51161904709) passed all steps: pinned Lean setup, whitespace, proof-hole scan, Lake resolution, aggregate build and executable inventory. F-01 is fully verified on this code head.


## Finding F-06 — section 3A force gateway was only one-way

**Severity: High — corrected in code and exact-head CI-verified.**

The former `Section3AEntryProcedureCompliant` predicate required a member-determined necessity assessment only under the implication “occupier refused admission → force used → necessity assessment”. That checked the conditions for force after refusal, but did not constrain the reverse direction: a record with `forceUsed` true and `occupierRefusedAdmission` false could still satisfy the procedure predicate. It also did not separately represent resistance against entry, despite the express statutory purpose of the force power being to overcome such resistance.

The enacted text of DVA s 3A(2)(b) permits force if an occupier does not provide admission and only to the extent reasonably necessary to overcome resistance against entry. The official Gazette text is Act 14 of 2021 s 6, GG 45824, printed p. 22; the current official Justice consolidation reproduces the same wording. See [official Gazette Act 14 of 2021](https://justice.gov.za/legislation/acts/2021-014.pdf) and the repository's `source/section-3a-exact-gazette-collation.md`.

**Correction:** added `resistanceAgainstEntry` to `Section3AEntryFacts`. The procedure predicate now requires any use of force to imply all of: refusal of admission, resistance against entry, a determined necessity assessment, and a necessity assessment attributed to the SAPS member. Force remains permissive; refusal does not compel its use. Added regressions projecting refusal/resistance/necessity from any force-compliant case and contradiction tests rejecting force without refusal or without resistance.

Code commits:
- `14f47c53183ebf5b0c54c39dd16e4a3b92ae510b` — predicate and facts.
- `491402d6fa5972277e92c3fae289536733141289` — positive/negative regression suite.

The exact-code CI result is pending. This is a scoped correction to the section 3A force-authorisation model, not a general conclusion about force under other legal powers. F-02 through F-05 remain open.


### F-06 verification result

The exact code/regression head `491402d6fa5972277e92c3fae289536733141289` passed full CI in [run 51166065220](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/51166065220). Pinned Lean setup, whitespace gate, proof-hole scan, Lake resolution, aggregate formalisation build and executable model inventory all completed successfully. F-06 is closed for the section 3A force predicate. This does not close the wider F2 semantic-vacuity audit.


## Finding F-07 — duplicate section 3A model omitted the location target

**Severity: High — corrected in code and exact-head CI-verified.**

The Whole-Act module maintained a second `EvidenceEntryAssessment`/`EvidenceEntryCompliant` structure instead of reusing the operative section 3A model. This duplicate required a necessity assessment even when no force was used, but did not encode the refusal/resistance conditions now represented by the operative model. Its verification example merely projected those duplicate fields, so it did not test the actual section 3A entry predicate.

Separately, `Section3AMayEnter` required a generic `reasonableSuspicionFound` proposition but did not explicitly represent the object and location of that suspicion: a person who may furnish information regarding the alleged offence being in a private residence. That is the specific statutory target in s 3A(1)(b), not an incidental description.

**Correction:** added `personWhoMayFurnishInformationInPrivateResidence` to `Section3AEntryFacts` and made it a necessary conjunct of `Section3AMayEnter`. Added a projection theorem and negative regression showing that the gateway cannot be satisfied when the person is not in a private residence. Replaced the duplicate Whole-Act structure with `EvidenceEntryAssessment := Section3AEntryFacts` and defined `EvidenceEntryCompliant` as the conjunction of the operative entry gateway and procedure. Replaced the old tautological projection with a full operative-gateway projection and a positive no-force case demonstrating that necessity is not required when force is not used.

Code commits:
- `29bed9fb997815970818fc2456814b8a28386ed9` — explicit information-holder location in the entry facts and gateway.
- `7fae62c16079de66f2968aaa07fe0ab743be8de7` — remove duplicate Whole-Act model.
- `8b99342c446b34dfe92c09639a6697a7c87b3398` — regression projection index correction.
- `6569862fa92165a492b77ba02f95d3fb458620a7` — regression suite (subsequently corrected by the index commit above).

The final corrected code/regression head `8b99342c446b34dfe92c09639a6697a7c87b3398` passed the aggregate build and executable inventory in [run 51166669733](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/51166669733). F-07 is closed for this model consolidation and gateway.


### F-07 verification result

The final corrected code/regression head `8b99342c446b34dfe92c09639a6697a7c87b3398` passed full CI in [run 51166669733](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/51166669733). The pinned Lean setup, whitespace gate, proof-hole scan, Lake resolution, full aggregate build and executable model inventory all passed. The preceding intermediate runs failed the executable inventory because the new section 3A conjunction had not yet been fully reflected in the projection fixture; the projection was corrected and the subsequent exact-head run passed. F-07 is closed for this model consolidation and gateway. F2 remains open for the wider repository.


## Finding F-08 — section 17(3) actor-specific penalty was not connected to the actor

**Severity: Medium — corrected in code, regression suite and exact-head CI.**

The section 17(3) model distinguished service-provider and employee actors in the offence facts, while the penalty was held in two disconnected constants. The offence predicate itself correctly applies the common section 5B(11)(a)–(d) offence routes to either actor class: section 17(3) differentiates the penalty, not the underlying offence elements. The defect was that no actor-indexed penalty function tied the selected actor to the correct statutory consequence.

**Correction:** introduced Section17ECSPPenalty and Section17_3PenaltyForActor. The provider route now carries a R10 000 fine maximum and no imprisonment under this subsection; the employee route carries a maximum six-month imprisonment term and permits a fine, imprisonment, or both. An absent numeric fine ceiling for the employee route is represented as none and expressly documented as “not specified here”, not as an assertion of an unlimited fine. The existing provider and employee penalty constants are retained as projections for compatibility. Added regressions for both actor routes and the employee compatibility projection.

**Primary source:** Act 14 of 2021, s 22 substituting DVA s 17(3), official Government Gazette 45824, p 56 ([Justice-hosted Gazette PDF](https://www.justice.gov.za/legislation/acts/2021-014.pdf#page=28)). The same actor split appears in the official Justice consolidation.

Code commits: `06cf67d619dc4d463211c85f3fb34ba8edd4d2a4` (actor-indexed penalty model), `d634e613378fc66e40939938be203f4413d3e0eb` (regressions), and `c35d8aee490f915c891d822b471ab3635ca12dc2` (proof-tactic correction). The first exact-head attempt [51168134200](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/51168134200) exposed two proof-script failures in the new compound assertions; the underlying Offences module and aggregate build succeeded. Replaced reflexivity with simplification for the compound propositions. The corrected exact-head run [51168353561](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/51168353561) passed pinned Lean setup, whitespace, proof-hole scan, Lake resolution, full formalisation build and executable model inventory. F-08 is closed for the actor-specific penalty mapping.


## Finding F-11 — section 8 breach response lacked a complete, actor-safe route model (22 December 2026)

**Severity: Medium — corrected in code, regression coverage and integrated exact-head CI.**

Section 8(4)(c) requires the SAPS member, where there are insufficient grounds for arrest, to **immediately** hand the prescribed written notice to the respondent. The initial model omitted this timing condition. Further review then found that the broader breach-response model also needed to bind the suspicion to the statutory subject (harm to the complainant as a result of the alleged breach), attribute both arrest and insufficient-grounds decisions to a SAPS member, make the notice content explicit, and prevent simultaneous execution of the arrest and notice alternatives.

**Correction:** added prescribedWrittenNoticeImmediatelyHandedToRespondent to Section8BreachAssessmentFacts and made it a necessary conjunct of the insufficient-grounds notice route. The subsequent expansion introduced Section8HarmSuspicionAssessment, whose subject is explicitly complainant harm caused by the alleged breach and whose decision-maker is the SAPS member; added a supported-evidence-basis validity predicate; attributed the insufficient-grounds opinion to a SAPS member; modelled prescribed form, respondent name/residential and work addresses/occupation or status, court and appearance date/time, the section 17(1)(a) charge, the member's signed certificate, and immediate duplicate-original forwarding; and enforced the exclusive arrest-versus-notice route, including rejection of a notice in the arrest route. Added positive and negative regressions for immediate handoff, wrong decision-maker, targeted suspicion, notice particulars and route exclusivity.

**Primary source:** official Justice consolidated Domestic Violence Act, s 8(4)(c), which expressly requires immediate handoff: https://www.justice.gov.za/legislation/acts/1998-116.pdf, lines 659–670 in the accessible text. This correction is limited to the notice timing condition; the other section 8 assessment and fallback conditions remain subject to the broader semantic audit.

Code commits:
- 1bf2489ddd5ce9c2d30ec59e1e3ab9c6b8c0c376 — immediate-handoff predicate and fact.
- 5afa30c9a7a60ab398eda7e132bcc25a7e660a78 — immediate-handoff regressions.
- 5dc05ae40a23630377fca7ff01287af4acb69971 — targeted harm assessment and SAPS decision attribution.
- d709e0a3dce67e598ca31c31d6e906695d24dc90 — complete notice particulars and exclusive route conditions.
- 248c8c9fc6572108112fe8cc06fee0045a28fc93 — targeted-harm, actor, notice-content and exclusive-path regressions.

The initial immediate-handoff correction passed exact-head CI in run 51169497702. The integrated F-12 code/regression head `5b43b658e334265d928fc818ffd52daa7d6ddc89` passed [run 51170033338](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/51170033338), so F-11 is closed for the notice-timing condition.


## Finding F-09 — section 4A(9) repository capture required records that may not exist

**Severity: Medium — corrected in code, regression-tested and exact-head CI-verified.**

The former `Section4AClerkAdministrationCompliant` predicate required a notice record, a return-of-service record and station-commander service capture unconditionally. Section 4A(9)(b), however, requires repository capture of the application, a notice where one has been issued, and returns of service where those returns exist. A compliant application that the court declines to grant must not be forced to invent a notice or service-return record. The previous model also conflated service on the respondent with receipt of a return of service, although s 4A(9)(a)(ii) makes either event a trigger for complainant notification.

**Correction:** the clerk-administration facts now distinguish respondent service, respondent return receipt and station-commander return receipt. Application capture remains unconditional; notice capture and the certified copy are conditional on notice issuance; complainant notification is triggered by respondent service or receipt of the respondent return; each return-capture duty is conditional on receipt of that return. The model no longer demands records for events that have not occurred.

**Regressions:** added a compliant no-notice-issued case with no fictitious notice/return records; a negative case rejecting an issued notice whose notice record is missing; and a positive case requiring capture of both received returns and complainant notification.

Code commits: `9f5a0ffbb3b4049cd645ecaf5a49f7eda4b5e7f7` (predicate) and `cc63b85e292027924e4bd1138fd8f661ed0ed03a` (regressions). The exact-head workflow [run 51169466354](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/51169466354) passed the pinned Lean setup, whitespace, proof-hole scan, Lake resolution, full build and executable model inventory. F-09 is closed for conditional repository capture.

**Source:** DVA s 4A(9), inserted by Act 14 of 2021 s 8, GG 45824, printed pp. 24 and 26; see `source/section-4a-exact-gazette-collation.md`. This is a scoped model correction, not an Act-wide source or legal review.


## Finding F-10 — section 4A execution omitted the conditional-entry trigger (22 December 2026)

**Severity: High — corrected in code, regression coverage and exact-head CI.**

The section 4A(7)(c) entry power is conditional: it applies where the SAPS member is prevented from seeing the complainant. The previous Section4AExecutionFacts/Section4AExecutionCompliant pair represented only whether the notice directed a visit or entry and whether execution followed the prescribed manner. It did not represent the member's actual entry as a separate event or require that actual entry to be preceded by the statutory prevention condition. Consequently, the execution predicate could accept entry without the trigger in s 4A(7)(c).

**Correction:** added explicit facts for a notice directing entry under s 4A(7)(c), actual entry into the joint residence, and prevention from seeing the complainant. The execution predicate now requires any actual entry to be covered by the notice's s 4A(7)(c) entry direction and to occur only where the member was prevented from seeing the complainant. The existing prescribed-manner requirement remains in force. Added positive and negative execution regressions.

**Primary source:** official Justice consolidated Domestic Violence Act, s 4A(7)(c) and (10), which makes entry conditional on the member being prevented from seeing the complainant and requires execution in the prescribed manner: https://www.justice.gov.za/legislation/acts/1998-116.pdf, lines 386–403 in the accessible text.

Code commits:
- bc6a7da31dd7bd17d95a6ad6c539aff99d7b1ff8 — execution facts and predicate.
- 8aea7510a97717cb1c4131188a12744cdf72c29c — positive and negative regression cases.

F-10 is closed for this conditional-entry execution gateway; the exact code/regression head passed full CI in run 51169660584. This is a correction to the section 4A execution gateway, not a claim that all section 4A processing, service, evidence or monitoring duties are fully audited.


### F-09 and F-10 exact-head verification

- **F-09:** conditional section 4A(9) repository-capture head `cc63b85e292027924e4bd1138fd8f661ed0ed03a` passed [CI run 51169466354](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/51169466354). Pinned Lean setup, whitespace, proof-hole scan, Lake resolution, full formalisation build and executable model inventory all passed.
- **F-10:** code/regression head `8aea7510a97717cb1c4131188a12744cdf72c29c` passed [CI run 51169660584](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/51169660584). Pinned Lean setup, whitespace, proof-hole scan, Lake resolution, full formalisation build and executable model inventory all passed.
- **F-11:** the immediate-handoff correction passed [CI run 51169497702](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/51169497702); its integrated code/regression state also passed [CI run 51170033338](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/51170033338).
- **F-12:** the expanded targeted-harm, actor-attribution, notice-content and exclusive-route model passed exact-head [CI run 51170033338](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/51170033338).

F-09, F-10, F-11 and F-12 are closed for their scoped defects. These closures do not close the remaining section 8/4A review or F-02 through F-05 assurance limitations.


## Finding F-12 — section 8 breach response did not bind suspicion to the statutory harm or fully specify the notice route

**Severity: High — corrected in code, regression-tested and exact-head CI-verified.**

The former section 8(4) model reused a generic `ReasonableSuspicionAssessment`. It did not encode what the suspicion was about: whether the complainant is suffering or may suffer harm as a result of the alleged protection-order breach. The insufficient-grounds branch also carried no decision-maker identity, and the predicate could accept the arrest and notice actions together. The notice content was represented by broad summary propositions, leaving the statutory particulars insufficiently explicit.

**Correction:** introduced `Section8HarmSuspicionAssessment`, whose operative proposition is specifically the reasonable suspicion of complainant harm resulting from the alleged breach and whose decision-maker is the SAPS member. The insufficient-grounds opinion is separately attributed to the SAPS member. The two response routes are exclusive at both the assessment and action levels: the arrest route requires immediate arrest and no written notice; the fallback requires no arrest and the prescribed notice. The notice model now separately represents prescribed form, respondent name/residential and work addresses/occupation or status, court and appearance date/time, the section 17(1)(a) charge, the member's signed certificate confirming handoff and explanation, immediate handoff, and immediate duplicate-original forwarding to the clerk.

**Regressions:** positive targeted-harm arrest route; negative wrong-actor suspicion; negative wrong-actor insufficient-grounds opinion; negative simultaneous arrest and notice; retained positive and negative immediate-notice timing tests; and the four-factor assessment projection.

**Primary source:** DVA s 8(4)(b)–(d) and s 8(5), as substituted by Act 14 of 2021 s 14(b), GG 45824, printed pp. 48–50. The official Justice consolidation states the harm-as-result-of-alleged-breach threshold, four mandatory factors, immediate arrest, and the detailed prescribed notice contents. See [official consolidated Act, s 8](https://www.justice.gov.za/legislation/acts/1998-116.pdf#page=9) and `source/section-8-exact-gazette-collation.md`.

Code commits:
- `5dc05ae40a23630377fca7ff01287af4acb69971` — dedicated harm assessment and SAPS attribution.
- `d709e0a3dce67e598ca31c31d6e906695d24dc90` — complete notice particulars and exclusive paths.
- `248c8c9fc6572108112fe8cc06fee0045a28fc93` — regression coverage.
- `5b43b658e334265d928fc818ffd52daa7d6ddc89` — Lean documentation-comment correction.

The final exact-head run [51170033338](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/51170033338) passed pinned Lean setup, whitespace, proof-hole scan, Lake resolution, full build and executable model inventory. Earlier exact-head attempts failed on an adjacent Lean documentation-comment parse error; the comment was consolidated and the final exact-head run passed. F-12 is closed for the identified section 8(4)–(5) semantic gaps. This does not close the whole of section 8 or the wider F-02 through F-05 assurance findings.


## Finding F-13 — section 4A(2) lodgement channel was declared but not consumed

**Severity: Medium — corrected in code, regression-tested and exact-head CI-verified.**

The application model declared the two statutory filing channels in `Section4ALodgement`, but the enum was not part of `Section4AApplicationFacts` and no operative application predicate required that either filing action had occurred. Consequently, the model could represent an otherwise eligible application without representing whether it was lodged with the clerk or electronically at the electronic address of the court having jurisdiction.

**Correction:** introduced `Section4ALodgementFacts`, pairing the selected route with the corresponding actual filing fact. The route-sensitive predicate accepts clerk filing only when lodged with the clerk, and electronic filing only when submitted to the court's electronic address. The selected route is now part of `Section4AApplicationFacts`, and the route-sensitive requirement is integrated directly into `Section4AApplicationPermitted`, rather than left as an orphan predicate.

**Regressions:** positive clerk-filing route; positive electronic-submission route; negative mismatch where electronic submission is asserted but the selected route is clerk filing.

**Primary source:** DVA s 4A(2), inserted by Act 14 of 2021 s 8, GG 45824, printed pp. 24 and 26; see `source/section-4a-exact-gazette-collation.md`.

Code commits:
- `17dee4facccb16bf53fbf7d0982d7b92e4c0fa48` — route facts and application linkage.
- `8a231fe411c9b6449232127fad661a64cd6ed4d2` — integrate route into the application predicate.
- `3878f4df6f2328449593741626e8a1c895fc08e4` — route regressions.

The final exact code/regression head `28dc5daf616731957aa1efa3659efe53e5ad6d31` passed [CI run 51170731410](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/51170731410), including pinned Lean setup, whitespace, proof-hole scan, Lake resolution, full build and executable model inventory. The preceding regression attempt exposed malformed Lean structure-literal layout; the fixtures were corrected, and the exact final head passed. F-13 is closed for the route-specific filing defect.


## Finding F-14 — section 4A(4)–(5) did not encode the submission/consideration sequence

**Severity: Medium — corrected in code, regression-tested and exact-head CI-verified.**

The section 4A processing predicate required the clerk to submit the lodged application and the court to consider it as soon as reasonably possible. It did not encode the statutory dependency that the court considers the application submitted to it by the clerk under subsection (4). A state in which judicial consideration preceded the clerk's submission could therefore satisfy the former predicate.

**Correction:** added `clerkSubmissionPrecedesCourtConsideration` to `Section4AProcessingFacts` and made it mandatory whenever an application is lodged. The existing prompt-submission and prompt-consideration requirements remain distinct. This is an explicit event-order premise, not a timestamp or elapsed-time calculation; the “as soon as reasonably possible” standards remain open-textured statutory assessments.

**Regressions:** positive case with clerk submission preceding court consideration and both promptness conditions satisfied; negative case where the asserted order is reversed.

**Primary source:** DVA s 4A(4)–(5), inserted by Act 14 of 2021 s 8, GG 45824, printed pp. 24 and 26; see `source/section-4a-exact-gazette-collation.md`.

Code commits: `1b5c942703d83927d72aae5370dcbb13984f6b97` (processing predicate) and `f4b081ecc8fbda5af6ae5126afcddcaafc852c59` (regressions). The final exact code/regression head `f4b081ecc8fbda5af6ae5126afcddcaafc852c59` passed [CI run 51171138856](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/51171138856), including pinned Lean setup, whitespace, proof-hole scan, Lake resolution, full build and executable model inventory. F-14 is closed for the event-order condition.


## Finding F-15 — section 4A(6) assessments were not linked to the sworn-information record

**Severity: High — source linkage added, regression-tested and exact-head CI-verified.**

The former `Section4ANoticeIssuanceGateway` required information on oath or affirmation and two court findings, but it did not require those findings to be based on the same sworn-information record. The predicate could therefore accept two court assessments while the oath/affirmation proposition referred to an unrelated information source.

**Correction:** added an explicit record identity for the sworn information and separate record identities for the joint-residence and personal-safety assessments. The gateway now requires both assessment record identities to equal the sworn-information record identity, in addition to the existing requirement that the court itself reaches both statutory findings. Added a projection theorem exposing the shared-record requirement.

**Regressions:** positive case where both court findings reference the same sworn-information record; negative case where one assessment references a different record. Existing actor-attribution negatives remain.

**Primary source:** DVA s 4A(6), inserted by Act 14 of 2021 s 8, GG 45824, printed pp. 24 and 26; see `source/section-4a-exact-gazette-collation.md`.

Code commits: `239cffaed81d62bbe82a25e5924334379c8e68bf` (record linkage) and `e4cb8de228b8e8b8a59e28ab0daacc06c9018222` (regressions). The final code/regression head `e4cb8de228b8e8b8a59e28ab0daacc06c9018222` passed [CI run 51171575936](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/51171575936), including pinned Lean setup, whitespace, proof-hole scan, Lake resolution, full build and executable model inventory. F-15 is closed for the shared-source identity link. This is not proof that the sworn information is factually sufficient or that the generic evidence-basis fields are true; those broader provenance and evidence-validity limits remain part of F-02.


## Finding F-16 — section 4A(12) treated conditional instruction issuance as unconditional

**Severity: Medium — corrected in code, regression-tested and exact-head CI-verified.**

The former `Section4ANationalInstructionDuty` required both consultation with the Director-General and issuance of national instructions in every case. Section 4A(12) requires the National Commissioner to consult the Director-General and issue such instructions **as may be necessary**. The former predicate therefore over-constrained the statutory duty by requiring instructions even where none were necessary. It also left the responsible offices implicit and did not encode consultation before issuance.

**Correction:** consultation is now attributed to the National Commissioner and the Justice Director-General. Consultation remains mandatory. Issuance is conditional on a separate `nationalInstructionsNecessary` fact and is attributed to the National Commissioner. Where instructions are necessary, the model also requires consultation to precede issuance.

**Regressions:** compliant consultation with no instructions necessary and no issuance; compliant issuance where necessary after consultation; negative case where necessary instructions are omitted.

**Primary source:** DVA s 4A(12), inserted by Act 14 of 2021 s 8, GG 45824, printed pp. 24 and 26; see `source/section-4a-exact-gazette-collation.md`.

Code commits: `85c65da4f289aac3b90283443f197b01422c929f` (conditional duty and actor identity) and `c99789d9359e6543dcc76e95f15a713d76b8b12f` (regressions). The final code/regression head `c99789d9359e6543dcc76e95f15a713d76b8b12f` passed [CI run 51171952417](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/51171952417), including pinned Lean setup, whitespace, proof-hole scan, Lake resolution, full build and executable model inventory. F-16 is closed for the conditional instruction-issuance defect.


## Finding F-17 — section 4A(11) expiry-report submitter was an untyped boolean

**Severity: Medium — corrected in code, regression-tested and exact-head CI-verified.**

The former expiry-report model used `filedByStationCommanderOrDelegate : Prop`. That boolean asserted a permitted actor but did not encode which office-holder submitted the report. It could not distinguish the station commander from a delegate, nor did the type system prevent an unrelated actor from being asserted as the submitter.

**Correction:** introduced the closed `Section4AExpiryReportSubmitter` type with only `stationCommander` and `stationCommanderDelegate` constructors. The report facts now carry the typed submitter and a separate `reportFiled` fact; the duty requires filing, prescribed information and prescribed manner when the monitoring period expires.

**Regressions:** positive station-commander submission; positive delegate submission; negative expired-period case with no report filed.

**Primary source:** DVA s 4A(11), inserted by Act 14 of 2021 s 8, GG 45824, printed pp. 24 and 26; see `source/section-4a-exact-gazette-collation.md`.

Code commits: `9c6fa18d1b0f1c2df5a130738e11e96e9f78d06d` (typed submitter) and `da8b8b0df95d8c8280aab0ae4ee7ee94cffdece3` (regressions). The final code/regression head `2261056bd59726d198f6f2c5c479d63b5ea3f8e4` passed [CI run 51172459776](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/51172459776), including pinned Lean setup, whitespace, proof-hole scan, Lake resolution, full build and executable model inventory. An initial adjacent documentation-comment parse error was inspected and corrected before the final run. F-17 is closed for the typed submitter defect.


## Finding F-18 — section 4A(7) did not bind the deployed member to station command

**Severity: Medium — corrected in code, regression-tested and exact-head CI-verified.**

Section 4A(7) empowers the court to order the station commander to direct a member of the South African Police Service **under their command**. The former `Section4AMonitoringTerms` model required the station commander to service the complainant's area, but did not represent the member's subordinate relationship to that commander. A direction could therefore pass without encoding the statutory command relationship.

**Correction:** added `memberUnderStationCommand` to the monitoring terms and made it a necessary condition. Added a projection theorem exposing the requirement and updated the entry/force theorem projections for the expanded predicate.

**Regressions:** positive complete monitoring terms with a member under station command; negative otherwise-identical terms with the member outside that command.

**Primary source:** DVA s 4A(7), inserted by Act 14 of 2021 s 8, GG 45824, printed pp. 24 and 26; the official Justice consolidation expressly assigns the member under the station command of the station commander serving the complainant's area. See [official consolidated Act, s 4A(7)](https://www.justice.gov.za/legislation/acts/1998-116.pdf#page=9).

Code commits: `77283faa2a591096021150dafb6f51fe959fe298` (fact and predicate) and `9e0ea0c454b03973dd47e914f7e15e517d725c9b` / `316c5602bb67defccfe12f9cbfc4146e162b9c4c` (theorem and regressions). The final code/regression head `316c5602bb67defccfe12f9cbfc4146e162b9c4c` passed [CI run 51172885258](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/51172885258), including pinned Lean setup, whitespace, proof-hole scan, Lake resolution, full build and executable model inventory. F-18 is closed for the station-command relationship condition.


## Finding F-19 — section 4A(8) omitted prescribed manner of service

**Severity: Medium — corrected in code, regression-tested and exact-head CI-verified.**

The former `Section4ANoticeServiceCompliant` predicate required service on both the station commander and respondent and prohibited disclosure of the electronic-contact annexure to the respondent. It did not represent the separate statutory requirement that the notice be served **in the prescribed manner**.

**Correction:** added `servedInPrescribedManner` as an independent necessary condition. Added a projection theorem for the prescribed-service requirement while retaining both recipient-service and annexure-confidentiality conditions.

**Regressions:** positive service to both recipients in the prescribed manner with annexure withheld; negative service to both recipients outside the prescribed manner; negative disclosure of the annexure despite otherwise compliant service.

**Primary source:** DVA s 4A(8), inserted by Act 14 of 2021 s 8, GG 45824, printed pp. 24 and 26; see `source/section-4a-exact-gazette-collation.md`.

Code commits: `9de4094c80418f69928245772be1b72d8c6d3b85` (service predicate) and `2aec1163ebec8c88b486731dbfb915968e5ed687` (regressions). The final code/regression head `77eac5bd89b0b5283c74787a181c756e1e578485` passed [CI run 51173410131](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/51173410131), including pinned Lean setup, whitespace, proof-hole scan, Lake resolution, full build and executable model inventory. The preceding run exposed an incorrect theorem projection after the predicate gained a conjunct; the projection was corrected and the exact final head passed. F-19 is closed for the prescribed-service condition.


## Finding F-20 — section 8(6) treated conditional charge information as unconditional

**Severity: Medium — corrected in code, regression-tested and exact-head CI-verified.**

The former `Section8ComplainantInformationDuty` required the member to explain the right to lay a simultaneous criminal charge and the method of laying it whenever the warrant was handed to a SAPS member. Section 8(6) qualifies the right by the words **“if applicable”**. The previous predicate could therefore require explanations where no simultaneous charge was applicable.

**Correction:** introduced `criminalChargeApplicable` as an explicit fact and made both the right explanation and method explanation conditional on applicability, while preserving the trigger that the warrant must have been handed to a SAPS member. Added a projection theorem for the applicable case.

**Regressions:** positive no-charge-applicable case without an inapplicable explanation; positive applicable case with both explanations; negative applicable case omitting the method explanation.

**Primary source:** DVA s 8(6), substituted by Act 14 of 2021 s 14(c), GG 45824, printed pp. 48 and 50; see [official consolidated Act, s 8(6)](https://www.justice.gov.za/legislation/acts/1998-116.pdf#page=9).

Code commits: `8d957d63835e24ee885fe1e854f8324e64b87d80` (conditional predicate), `2e62e2a593a0c584fa2d1dcf1cff7df3a7f82572` (projection theorem) and `ba8bed9285b780a70b2793c04a07f796d74a3ad8` (regressions). The final code/regression head `ba8bed9285b780a70b2793c04a07f796d74a3ad8` passed [CI run 51173836255](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/51173836255), including pinned Lean setup, whitespace, proof-hole scan, Lake resolution, full build and executable model inventory. F-20 is closed for the conditional charge-information defect.


## Finding F-21 — section 8(4)(b)–(c) used independent decision propositions

**Severity: High — corrected, regression-tested and exact-head CI-verified.**

The previous response predicate represented the reasonable-suspicion conclusion and the insufficient-grounds opinion as separate propositions. Mutual exclusion and an at-least-one condition constrained their combination but did not make them a single statutory assessment result.

**Correction:** introduced `Section8HarmAssessmentOutcome` with the two mutually exclusive outcomes. The response predicate branches directly on that outcome, while retaining SAPS-member attribution, all four section 8(5) factors and the complete notice handoff/content obligations.

**Regressions:** compliant arrest; compliant insufficient-grounds notice; wrong actor for each assessment route; non-immediate notice handoff; and simultaneous incompatible actions.

**Primary source:** DVA s 8(4)(b)–(d) and s 8(5), Act 14 of 2021 s 14(b); `source/section-8-exact-gazette-collation.md`.

Final code/regression head [12198e8cf1ed83f07cddd81698c6c669473f4573](https://github.com/zharia/legal-za-domestic-violence-act/commit/12198e8cf1ed83f07cddd81698c6c669473f4573) passed exact-head [CI run 51256136544](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/51256136544). F-21 is closed for the independent-outcome defect.

## Finding F-22 — section 4A(1) over-applied the prescribed-form requirement

**Severity: Medium — corrected, regression-tested and exact-head CI-verified.**

The previous application predicate required prescribed form and manner for all three timing windows. The enacted text places that condition only in subsection (1)(b), where an interim or final protection order is in force. It also identifies the applicant as the complainant, which was not explicit in the former facts record.

**Correction:** added `applicantIsComplainant` and `Section4AFormAndMannerSatisfied`. The two paragraph (a) routes do not acquire the paragraph (b) form condition.

**Regressions:** non-complainant rejection; both paragraph (a) windows without an added form condition; and rejection of a paragraph (b) application lacking prescribed form/manner.

**Primary source:** DVA s 4A(1), Act 14 of 2021 s 8, GG 45824, printed p. 24; `source/section-4a-exact-gazette-collation.md`.

Final code/regression head [12198e8cf1ed83f07cddd81698c6c669473f4573](https://github.com/zharia/legal-za-domestic-violence-act/commit/12198e8cf1ed83f07cddd81698c6c669473f4573) passed exact-head [CI run 51256136544](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/51256136544). F-22 is closed for this route/form defect.

## Finding F-23 — section 4A(7)(c)(ii) did not require actual resistance before force

**Severity: Medium — corrected, regression-tested and exact-head CI-verified.**

The former monitoring-terms predicate required force to be reasonably necessary but did not separately require resistance against the entry that the force was said to overcome.

**Correction:** added `resistanceAgainstEntry` and made it a necessary condition whenever force is used. The existing entry direction, prevention-of-access and reasonable-necessity conditions remain.

**Regressions:** positive force-with-resistance case and negative case where reasonable extent is asserted but no resistance exists.

**Primary source:** DVA s 4A(7)(c)(i)–(ii), Act 14 of 2021 s 8, GG 45824, printed p. 26; `source/section-4a-exact-gazette-collation.md`.

Final code/regression head [12198e8cf1ed83f07cddd81698c6c669473f4573](https://github.com/zharia/legal-za-domestic-violence-act/commit/12198e8cf1ed83f07cddd81698c6c669473f4573) passed exact-head [CI run 51256136544](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/51256136544). F-23 is closed for this force-condition defect.

## Finding F-24 — section 4A issuance and downstream administration were disconnected

**Severity: High — connected lifecycle predicate added, regression-tested and exact-head CI-verified.**

The court's section 4A(6) issuance gateway, the section 4A(8) service predicate and the section 4A(9) clerk-administration predicate existed separately. A compliant clerk record could therefore be assessed without a shared fact connecting actual notice issuance to the court's statutory gateway and subsequent service.

**Correction:** added `Section4ANoticeLifecycleFacts` and `Section4ANoticeLifecycleCompliant`. An actual issue event now requires the court gateway and prescribed service; the same issue/service facts are tied to clerk administration and returns. Optional monitoring terms and execution are checked when supplied, and expiry reporting is linked to an issued notice.

**Discretion boundary:** the court may decline to issue a notice even when the gateway is satisfied. Where no notice is issued, the lifecycle does not require a notice record, service or service returns and prohibits a fictitious clerk issue record.

**Primary source:** DVA s 4A(6)–(11), Act 14 of 2021 s 8, GG 45824, printed pp. 24 and 26; `source/section-4a-exact-gazette-collation.md`.

Final code/regression head [12198e8cf1ed83f07cddd81698c6c669473f4573](https://github.com/zharia/legal-za-domestic-violence-act/commit/12198e8cf1ed83f07cddd81698c6c669473f4573) passed exact-head [CI run 51256136544](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/51256136544). F-24 is closed for the issue-to-service/administration lifecycle connection.

**Subsequent integration — 27 December 2026:** the residual stated above has since been closed at the model level. `WholeAct.Section4ANoticeLifecycleClerkDefinitionLink` now requires the section 1 clerk qualification, the same qualification in the lifecycle clerk-administration record, and equality of the clerk identity token. `Section4ANoticeLifecycleCaptureLink` binds s 4A(9) repository capture to that same lifecycle clerk and identity. `Section4AClerkContinuityLink` composes the earlier s 4A(4) processing/section 4 qualification link with the notice lifecycle, requiring the same qualified clerk and correlation identity across subsections (4) and (6)–(11). The projection theorem and mismatch regression are in `WholeAct.lean` and `Verification.lean`. This closes the specific s 4A processing-to-notice clerk qualification/identity gap, not the wider F2 semantic-vacuity or real-world authentication audit. See `docs/FORMALISATION.md` for the integration record.


## F-04 scoped implementation and exact-head verification — 23 December 2026

The s 19A actor links now encode explicit equality rather than proposition-valued identity correspondence:

- `Section19AFailureReportFacts.reportingDirectorGeneralIdentity` identifies the report actor for the s 18A and s 18B routes.
- `Section19ARegulationScopeFacts.responsibleMinisterIdentity` identifies the Minister responsible for the s 19A(2) reporting route.
- The qualification links carry their own identity token and require equality with the operation-record token, in addition to the appropriate statutory office qualification.
- Positive same-token fixtures and three negative mismatched-token fixtures cover the Justice Director-General, a departmental Director-General, and the Minister. The existing five-office s 18B qualification matrix and route fixtures remain intact.

Implementation commits: `3344f409de1d17c26d364f8eaa966f066eaf7f50` (typed operation-side identity fields), `d8eba9e4fed3603b10d87d90cb76e0eaf13e0166` (verification fixtures), `a050a2739dff7e2e64624095dc3fcc14c9695b4f` (positive and mismatch regressions), and `7711ca09a51992ee298f16102bf30eb479d050dd` (corrected theorem projections). Exact-head Lean workflow [51274494185](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/51274494185) passed the pinned toolchain, whitespace check, proof-hole scan, Lake resolution, full aggregate build and executable model inventory. Earlier intermediate runs exposed incorrect conjunction projections; those were corrected before this exact-head pass.

**Disposition:** F-04 is partially mitigated for the s 19A actor links. It is not globally closed: identity-token provenance, dated office appointment evidence, and any remaining actor-identity assumptions elsewhere still require review. F-02 semantic-vacuity, F-03 assumption/evidence separation, F-05 calendar arithmetic, A1/A5 source reconciliation, delegated-instrument completeness and independent legal review remain open.

## F2 semantic-vacuity increment — Section 19A actor-link activation boundaries — 23 December 2026

The Section 19A identity/qualification joins were initially enforced unconditionally by the linked compliance predicates. That over-constrained routes in which the statute's reporting duty was not activated. The predicates now preserve the trigger boundaries:

- **Sections 19A(1)(b), 18A and 18B:** the Director-General office qualification and identity equality are required only when the twelve-month submission deadline was missed and the failure-report route is active. If the deadline was met, the model does not demand a failure-report actor, qualification or identity join.
- **Section 19A(2):** the Minister qualification and identity equality are required only where a regulation was necessary or required for proper implementation and administration. If that scope condition is false, the conditional reporting duty does not invent a Ministerial reporting event.
- The initial failure-report and continuing-report conditions remain separate and unchanged. When the trigger is active, the correct office qualification and same-actor token equality remain mandatory.

Added three explicit no-trigger regressions with deliberately unqualified/mismatched identity inputs, alongside the existing triggered positive and negative fixtures. This tests that inactive branches do not require fictional actor evidence while active branches remain constrained.

The intermediate Sanctions-only change failed because Verification still used the old unconditional theorem signatures. Updated Verification and the exact-head run [51275146377](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/51275146377) passed the pinned Lean toolchain, whitespace, proof-hole scan, Lake resolution, full aggregate build and executable inventory on code head `4877ee6df0cc30efff58c0c1d310169d6b2b2d77`. Inventory: 35 Act components, 37 regulations and 43 prescribed forms including 2025 Form 6A.

**Disposition:** this closes only the identified Section 19A trigger-overreach. F2 remains open across other operative predicates and consumers. The identity tokens remain model-level correlation identifiers; F3 evidence provenance and dated office-appointment proof remain separate open matters. A1/A3/A5, delegated instruments, parliamentary evidence and independent legal review are not closed by Lean CI.


### F-04 — Section 3 peace-officer operation identity — 23 December 2026

The section 3(1)–(2) arrest facts and section 3(3) assistance facts now carry the peace-officer identity token on the underlying operation record. `Section3ArrestDefinitionLink` and `Section3AssistanceDefinitionLink` carry the qualification-side token and require explicit equality with the corresponding facts token, together with the incorporated section 1 peace-officer qualification. The gate is conditional on the peace-officer actor being represented; the section 3 arrest thresholds and section 3(3) assistance predicate retain their own statutory peace-officer requirements.

Added projection theorems for the qualification/identity join and deliberate-mismatch regressions for both the arrest and assistance routes. The existing negative qualification regressions remain. Exact-head CI [51276120496](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/51276120496) passed the pinned Lean toolchain, whitespace, proof-hole scan, Lake resolution, full aggregate build and executable model inventory on code head `28bef4fd209a7c53bcd8f1e8c3e8085631071b1c`. Inventory: 35 Act components, 37 regulations and 43 prescribed forms including 2025 Form 6A.

**Disposition:** F-04 is partially corrected for the section 3 peace-officer and section 19A office-holder links. Token assignment, real-world identity/appointment evidence and any remaining actor-identity gaps remain open. F2 semantic-vacuity and F3 evidence-provenance work continue separately.


## Finding F-25 — section 6 notice routes were not bound to their originating s 5 return-date track (23 December 2026)

The s 6(2A) and s 6(2B) notice predicates distinguished their consequences but did not encode the procedural track that activates each subsection. The statutory structure is not interchangeable: s 6(2A) concerns the s 5(3) interim-order return date; s 6(2B) concerns the s 5(4) no-interim-order return date. Without an explicit track, the model admitted cross-track combinations.

**Correction:** `Section6ReturnDateTrack` now distinguishes those two routes. Each notice predicate requires its matching constructor. Two negative regressions reject otherwise-complete cross-track cases. Existing conditionality and clerk qualification/identity links are preserved.

**Verification:** exact-head workflow [51282263150](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/51282263150) passed on code head `457e6eb4e41f3109c3c6146b5af68fe3f0428e4f`, including pinned toolchain, whitespace, proof-hole scan, Lake resolution, full build and executable inventory. F-25 is closed for this identified route-association defect; the wider F2 audit remains open. The finding is bounded to this missing route association; the wider F2 audit remains open.


## Live-state audit refresh — 23 December 2026

**Repository head reviewed:** `main` at `0d8df45c58399ec94bef4cbeaa7f0ba242ca9f3a`. This refresh supersedes the 22 December baseline commit recorded in the opening section of this document. The review was confined to the statutory source corpus, Lean formalisation, formalisation CI and audit records.

### CI review

The newest completed Lean formalisation workflow at the time of review is [run 51284718619](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/51284718619), on exact repository commit `ba60e2c7a3b22fad239ec67e06359a38e199de77`. It completed successfully. The decoded job log confirms:

- pinned Lean 4.19.0 installation succeeded;
- `git diff --check` succeeded;
- the proof-hole scan found no prohibited `sorry`, `admit`, `axiom`, `by trivial` or `by assumption` tokens in the checked Lean source;
- `lake update` and the full `lake build` succeeded;
- `lake exe dvaFormalisation` completed, including the executable model inventory.

The executable inventory reports 35 Act components, 35 subsection registers and 93 Whole-Act statutory rules. These are inventory figures, not a measure of substantive semantic completeness. The run emitted two non-fatal unused-variable warnings: `DomesticViolence/ClerkDirectives.lean:312` (`hFailure`) and `DomesticViolence/Verification.lean:9792` (`h`). They did not affect the successful result. No current Lean-code defect was exposed by this run.

The run's head includes a site-test commit, but the formalisation workflow itself validates the complete Lean source at that exact checkout. The run must not be misdescribed as a new statutory-semantic implementation. The earlier exact-code identity-correlation run [51269416339](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/51269416339) and section 6 track-separation run [51282263150](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/51282263150) remain the relevant targeted implementation evidence. Pages workflows are excluded from this audit.

### Reconciliation of stale audit dispositions

A stale F2/traceability sentence said that the section 4A clerk-administration propositions were not linked to the section 1 clerk qualification. Current `WholeAct.lean` contains `Section4AClerkContinuityLink` and `Section4AClerkContinuityLinkedCompliant`. The composite predicate requires the exact processing record to be consumed by the section 4 clerk link, preserves the qualified-clerk requirement, binds the notice-lifecycle qualification to the same qualification record, and equates the processing and notice-administration identity tokens. A mismatch-rejection theorem is present. The old residual sentence is therefore superseded for this model-level continuity question.

This is a bounded correction, not a claim that the standalone `Section4ClerkDefinitionLink` alone proves identity continuity, nor that a `Nat` token authenticates a real person, proves appointment, or establishes evidence provenance. The real-world identity and appointment evidence boundary remains open. The broader F2 semantic-vacuity and F3 provenance audits remain open.

### Controlling remaining work

The source-first execution lock remains controlling. A1 is still open: the original Act and five identified amending Acts have a useful instrument manifest, amendment chronology, page-image coverage register and several exact provision/retained-text collation notes, but the integrated, exhaustive Gazette-to-working-text reconciliation is not complete. In particular, the Act-wide retained-text and amendment redline, complete discrepancy disposition and historical text verification remain closure requirements. A bounded section collation does not close A1.

A2 remains complete only within the documented five-amending-Act corpus and its current provision-version register. A3 retains the section 6A commencement boundary: no effective date is to be assigned without an express commencement instrument. A5 definition-use reconciliation remains partial. After A1/A3/A5 dependencies, continue F2 theorem-by-theorem semantic-vacuity review, F3 source/evidence provenance and the remaining actor-identity inventory. Delegated-instrument gaps and independent South African legal review remain open; no legal sign-off is inferred from CI.

### Execution decision

No new statutory predicate was added in this refresh. The immediate useful work completed here is audit reconciliation: the CI record is current, the obsolete section 4A residual is identified for correction, and the remaining source-first gate is restated without inflating inventory counts into completion claims. Next implementation work remains A1, using the existing master collation ledger to select uncovered statutory units and recording exact Gazette locators and discrepancy dispositions before any dependent semantic expansion.


### A1 source-collation increment — DVA s 5(1A) (23 December 2026)

Completed a bounded Gazette-to-working-text collation for s 5(1A), added as `source/section-5-1a-exact-gazette-collation.md` and linked from the A1 master ledger and pre-2021 amendment audit. The comparison covers the Act 55 of 2003 s 19 insertion (GG 26206, printed folio 16), the Act 14 of 2021 s 9 whole-section substitution (GG 45824, printed folio 28), their commencement intervals, amendment markup and the current working transcription. It records the removal of the 2003 separate Family Advocate availability/prescribed-circumstances conditions, the changed child-welfare wording and the new designated-social-worker route. No discrepancy was found in the current s 5(1A) transcription in this bounded comparison. No Lean predicate changed. A1 remains open for the Act-wide retained-text and amendment redline; substantive s 5(1A) semantics and external-law boundaries remain subject to later ordered review.


### A1 source-collation increment — DVA s 17(1)(d), Act 15/2023 (23 December 2026)

Completed a fresh image-level and exact-clause collation of Act 15/2023 s 19 against the current DVA transcription. The Gazette page image at GG 50430 printed p. 22 was inspected; the operation substitutes only s 17(1)(d), and the underlined insertion is the declaration route. The affidavit route and wilfulness/material-falsity requirements remain; the current paragraph and terminal comma match. The 3 April 2024 commencement boundary is recorded separately from the 2021 section 17 replacement. Evidence: `source/section-17-1d-act15-exact-gazette-collation.md`. No Lean code changed. A1 remains open for the remaining Act 15 and Act-wide retained-text/redline work.


### A1 source-locator correction — Act 1 of 2011 / DVA s 18 (23 December 2026)

Corrected a material Gazette locator error repeated across the source manifest, amendment chronology, traceability, checklist and page-image register. The DVA s 18 Schedule 1 entry in Act 1 of 2011 is on English printed pp. 34 and 36 of GG 34298. Printed p. 38 begins the next amendment row (RICA), not the DVA row. The official Government-hosted English PDF was opened and both relevant page images were inspected. The exact replacement text and current version comparison are now recorded in `source/section-18-act1-2011-exact-gazette-collation.md`. The former 36–38 locators have been superseded. This corrects source provenance; it does not change statutory text, commencement or Lean code. A1 remains open.


### A1 section 1 integration increment — current 52-definition sequence (23 December 2026)

Completed the integrated sequence check for DVA s 1(1). The current working text contains 52 unique definition headings, with no missing or duplicate heading, and the order matches Act 14/2021 s 2, including the Gazette's non-strictly-alphabetical ordering and page-break continuations. The introductory subsection lead-in was checked. This integrates the existing 24/24 original-identity and 31/31 new-definition exact-text collation records; it does not overstate the work as a fresh line-by-line redline of every definition. New evidence: `source/section-1-current-definition-sequence-reconciliation.md`. No Lean code changed. A1 remains open for the full Act-wide retained-text redline, discrepancy closure and independent legal review.


### A1 source-collation closure — sections 2 and 3 (23 December 2026)

Reconciled the historical s 2–3 audit against the dedicated exact-collation records. Section 2's original wording and paragraph (c)-only substitution are compared with the current text; s 3's original provision, full Act 14/2021 replacement and current transcription are compared, including the distinct discretionary/mandatory arrest routes and non-SAPS assistance duties. Original printed folio 6 and Act 14 printed pp. 18, 20 and 22 image checks are recorded. The two s 3 transcription defects were corrected. The bounded textual collation for ss 2–3 is closed; this is not A1 closure or independent legal review. The historical audit's earlier “full s 2–3 redline remains open” statement is superseded.

### CI hygiene increment — unused proof binders (23 December 2026)

The latest exact-head workflow [51291084219](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/51291084219) passed all configured checks and executable inventory, but emitted two unused-variable warnings. Removed the unused `hFailure` binder from the R.3282 clerk-qualification projection theorem and the unused provider-qualification binder from the section 5B negative regression. These are proof-interface/test hygiene changes only; no predicate or statutory condition was weakened. **Verification:** exact-head workflow [51291547483](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/51291547483) passed for code head `f2839c439c2b8ffa7e49ad185f3645f2497aa4be`, including pinned Lean installation, whitespace validation, proof-hole scan, Lake resolution, full build and executable model inventory. The full job log contains no Lean unused-variable warnings. The cleanup is verified; statutory predicates and compliance conditions were unchanged.


### A1 status refinement — sections 4–6 (23 December 2026)

Reconciled the grouped ss 4–6 source status against the provision-level records. Bounded exact collation is already complete for s 4, inserted s 4A, s 5(1A) and s 6. The remaining A1 work in this group is the rest of the s 5 replacement and inserted ss 5A–5C; the Act-wide retained-text redline remains open. This prevents completed units being counted as outstanding while preserving the actual gaps. No source text or Lean code changed in this status refinement.


## Live CI and A1 source-audit update — 23 December 2026

**CI:** The latest reviewed exact-head run before this documentation refresh is [51291813880](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/51291813880), successful on `bdeecb392bdd95c68256504be0455f1854b5ae93`. The single `build` job completed successfully. Its decoded log confirms Lean 4.19.0, whitespace check, proof-hole scan, Lake dependency resolution, full aggregate build and executable model inventory. No unused-variable warnings were emitted. The inventory reports 35 Act components, 35 subsection registers, 93 Whole-Act rules, 37 regulations and 43 prescribed forms. These counts do not establish legal or source completeness. Earlier exact-head code run [51291547483](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/51291547483) also passed after removing two unused binders without weakening any predicate.

**Source-audit reconciliation:** The A1 master ledger, ss 4–6 historical audit and outstanding-work checklist have been corrected to reflect evidence already present in `section-5a-5c-gazette-page-image-collation.md`. Direct image comparison for Act 14/2021 printed pp. 30, 32, 34, 36 and 38 covers the s 5 continuation on p. 30 and the current ss 5A–5C text blocks. This supersedes the overly broad statement that ss 5A–5C had no textual comparison. It does not claim full A1 closure: p. 28 s 5 replacement text outside s 5(1A) remains open, and the complete s 10 amendment-operation, commencement and version-register evidence for ss 5A–5C still needs consolidation. The Act-wide retained-text/version redline remains open. No Lean code changed in this source-audit increment.

**Commits made directly on `main`:** `a3aaa961de8cc0ee90e57eba4528c8db65b91fc4` (master ledger); `7061ef3cd4e839aebdd7d7016c25bdb03088fb84` (sections 4–6 historical audit); `389791f9311473111f759af8d4a9c97218fb0c2e` (outstanding-work checklist). No branch or pull request was created. The documentation changes trigger a fresh formalisation workflow; its result must be checked against the resulting head before claiming exact-head CI verification of these latest edits.


### A1 source-collation increment — DVA s 5 printed folio 28 (23 December 2026)

The remaining p. 28 portion of the Act 14/2021 s 9 whole-section substitution was compared with the current transcription: s 5(1), s 5(2) and s 5(3)–(9). The cross-reference change, paragraph restructuring, interim-order gateway, service and clerk duties, return-date rules, order-effectiveness trigger and duration were reconciled. No substantive wording discrepancy was identified. Two typographic normalisations are recorded for editorial disposition. Evidence: `source/section-5-2021-p28-exact-gazette-collation.md`; the Gazette is the official Justice-hosted Act 14/2021 PDF, GG 45824 printed p. 28. The earlier p. 30 and ss 5A–5C image comparison and separate s 5(1A) exact collation remain in force. This closes the bounded p. 28 comparison; integrated version evidence and Act-wide retained-text redline remain open. No Lean code changed.

**Documentation verification boundary:** the exact-head CI run 51291813880 passed at `bdeecb392bdd95c68256504be0455f1854b5ae93`. Subsequent audit-document commits have each triggered the same workflow; the latest resulting run must be checked against the final documentation head before describing these latest docs as CI-verified.


## A1 source-lineage consolidation — sections 7–9 (23 December 2026)

Reviewed the live source records for DVA ss 7–9 and reconciled their amendment operations with the retained-text record. The combined status file `source/sections-7-to-9-combined-source-status.md` now provides a provision-by-provision coverage matrix. Bounded subsection-level source collation is complete for all current subsection units in ss 7 and 8 (including the separately collated retained units) and for the complete s 9 whole-section substitution. The Gazette transcription corrections in ss 7–9 and the s 9 PDF text-layer duplication resolution are linked in the evidence record. The A1 master ledger and outstanding-work checklist have been corrected so this completed work is not left as an undifferentiated outstanding task.

This does not certify a single exhaustive historical token redline, completeness beyond the identified instrument corpus, universal source currency, legal interpretation, or independent legal review. The semantic reconciliation of the corresponding Lean models remains separate. No Lean source changed.

**CI boundary:** the prior final-head run [51307588678](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/51307588678) passed on `e8b0870f92f7e49ab543772fe7bcf625ea6c84a5`. The present documentation commits are later than that SHA; their triggered workflow must be checked before claiming exact-head CI verification of this increment.


## A1 source-lineage consolidation — sections 10–14 (23 December 2026)

The exact amendment records for DVA ss 10(1)–(2), 11(2), 12(1)–(2) and 13(1) were reconciled with the retained-text evidence for s 10(3), s 11(1), s 12(3), s 13(2) and s 14. The new `source/sections-10-to-14-combined-source-status.md` maps every current subsection unit in ss 10–13 to its amendment or retained-text evidence and records all of s 14 as retained. The master ledger and outstanding-work checklist now reflect bounded subsection-level source collation completion for ss 10–14 within the identified instrument corpus. The notes' qualifications about reliance on the existing Gazette page-image register, rather than a newly captured image in each collation pass, are preserved.

This is not a complete Act-wide historical token redline, universal currency certification, delegated-instrument audit, semantic model sign-off or independent South African legal review. No Lean source changed.


## A1 source-lineage consolidation — sections 15–17 (23 December 2026)

The dedicated collations for DVA ss 15 and 16 (complete 2021 whole-section substitutions) and s 17 (complete 2021 whole-section substitution plus the later Act 15/2023 s 19 paragraph substitution of s 17(1)(d)) have been consolidated in `source/sections-15-to-17-combined-source-status.md`. The master ledger and outstanding-work checklist now identify these bounded amendment-text units as complete within the identified instrument corpus. The evidence boundary distinguishes Act 14 Gazette page-image coverage recorded in the A1 register from the fresh image-level inspection of Act 15/2023 printed p. 22. The Act-wide retained-text/version redline and independent legal review remain open. No Lean code changed.


## Live CI and A1 source-lineage update — sections 18–22 (23 December 2026)

**CI review:** workflow [51308408717](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/51308408717) completed successfully on the exact then-current `main` head `595eb10307c0bc7ceec0890136560fe2897e81cc`. The decoded `build` job log confirms Lean 4.19.0 installation, `git diff --check`, the proof-hole scan, `lake update`, full `lake build` and successful execution of `lake exe dvaFormalisation`. The executable inventory reported 35 Act components, 35 subsection registers, 93 Whole-Act rules, 37 Regulations and 43 prescribed forms (including 2025 Form 6A). These are inventory counts, not measures of legal completeness. No Lean compiler warnings were emitted. A GitHub Actions Node.js 20 deprecation warning was emitted for `actions/checkout@v4`; it is runner/action-runtime maintenance noise, not a Lean build failure.

**Source-lineage consolidation:** reviewed the existing exact collation records for ss 18, 18A–18B, 19–19A, 20/Schedule and 21–22. Added `source/sections-18-to-22-combined-source-status.md` and updated the A1 master ledger and outstanding-work checklist. The consolidated record captures s 18's layered 2011/2021 paragraph history, retained text and Gazette page correction; the inserted directive provisions; the distinct commencement clocks for ss 19 and 19A; all four DVA Schedule amendment rows; and the bounded retained-text status of ss 21–22. No new discrepancy was inferred beyond those already documented in the underlying records. The original 1998 s 20 CPA amendment remains distinguished from the current s 20 Schedule mechanism.

**Limits:** this increment closes only bounded source-collation units within the identified five-amending-Act corpus. It does not close the Act-wide retained-text/version redline, prove universal source currency, review delegated-instrument compliance or external statutes in full, resolve every transitional application, or provide independent South African legal sign-off. No Lean source or predicate changed.

**Next:** continue A1 against the remaining uncovered primary-Act units and reconcile the whole-Act version/discrepancy register before resuming dependent semantic expansion. The three documentation commits made after the verified head trigger a new CI run; exact-head verification must be checked against that new head.


## Exact-head CI and A1 source reconciliation — 23 December 2026

**CI:** workflow [51310176219](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/51310176219) passed on exact checkout `b9617e3f8c3d7602caeab58da0aaa854fe740000`. The decoded `build` job log confirms Lean 4.19.0 installation; `git diff --check`; proof-hole scan; `lake update`; full `lake build`; and `lake exe dvaFormalisation`. The inventory completed with 35 Act components, 35 subsection registers, 93 Whole-Act rules, 37 Regulations, 43 prescribed forms (including Form 6A), 69 current Form 6 field groups and 53 Form 6A field entries. No Lean compiler warnings appeared. The runner emitted a Node.js 20 deprecation warning for `actions/checkout@v4`; this did not fail the workflow.

**A1 reconciliation:** corrected the master ledger to mark the integrated current s 1(1) introductory-text and 52-definition sequence check complete, with the 24 original-identity and 31 new-definition exact-text records and separate s 1(2)(a)–(c) collation. Added `source/sections-5-to-5c-combined-source-status.md`, linking the full s 5 historical/version sequence and current s 5(1)–(9), plus inserted ss 5A–5C, to their page-image comparisons and commencement intervals. Updated the provision-version register and superseded stale residual statements in the ss 4–6 historical audit. The A1 ledger now identifies these as completed bounded text/version tranches.

**Limits and next work:** A1 remains open for the Act-wide retained-text/amendment redline, global discrepancy disposition and source-currency review. Two disclosed p. 28 s 5 typographic normalisations remain editorial-policy matters. The s 5C pending-proceedings question remains a reserved legal-interpretation issue. No Lean declarations, predicates or tests changed. The documentation commits made after `b9617e3` trigger a new CI run; exact-head verification of these latest edits is still required.


## A5 semantic refinement — section 5A(3) witness offence (23 December 2026)

The existing generic failure flag was too coarse to show the four distinct offence routes enacted in s 5A(3)(a)–(d), and did not distinguish a s 5A(1) subpoena from a s 5A(2) warning. Replaced it with separate bound-person gateways and four explicit failure alternatives in `DomesticViolence/InterimOrders.lean`. Added projection theorems and negative regressions for an unbound attendee and for a bound person with no listed failure. The enacted text does not contain a “without sufficient cause” qualifier; the model does not add one. No finding of factual guilt is automated.

**Commits:** model `9bd1ffee24d7f56f7a836fd4157d195d181f78b5`; Verification `d3fff109fd6c4f169514fae2316cbb51958a31cb`; source note and checklist documentation follow. Exact-head pinned CI is pending and must be reviewed before this increment is described as verified.


## A5 semantic refinement — section 5B(7) notification chronology (23 December 2026)

The section 5B(7) model enforced the 48-hour upper bound and required the notification method and contents, but allowed the notification time to precede the information-furnishing event. Added the missing temporal lower bound: information furnished to the court at or before respondent notification. Added a negative Verification regression for a premature notification. The 48-hour upper bound and all content requirements remain unchanged.

**Commits:** model `e0d260155a3d4029226d0aa1182766228b407f4c`; Verification `7f81c9a7df1e08ef10574940bee6f22f16a9c067`. Documentation updates follow. Exact-head CI pending; relative-hour modelling does not prove factual timestamps or handle calendar/time-zone conversion.


## A5 semantic refinement — section 5A(1) subpoena power (23 December 2026)

The previous subpoena predicate enforced essentiality to a just decision but omitted two express constraints in s 5A(1): the power operates in proceedings under the Domestic Violence Act and the subpoena is issued in the prescribed manner. Added both to the facts and permitted-power predicate. Verification projects the two conditions and rejects a non-DVA proceeding and non-prescribed issuance. Prescribed procedural content remains an external rule dependency.

**Commits:** model `a3bb358679d319519130d9fa3ec6442980710cf9`; Verification `8d3b84fdfa37f2b1e609300347de8fed7e129a15`. Exact-head CI pending.


## Exact-head CI reconciliation — A1 and A5 increments (23 December 2026)

**A1/documentation head:** [run 51312790181](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/51312790181) passed on exact head `5efcbe791e1de65522dd87debbd6e53fc873c26c`. The decoded `build` job confirms Lean 4.19.0, whitespace and proof-hole checks, Lake resolution, full aggregate build, Verification compilation and executable inventory. Inventory: 35 Act components, 35 subsection registers, 93 Whole-Act rules, 37 Regulations and 43 prescribed forms. The runner emitted the known Node.js 20 deprecation warning for `actions/checkout@v4`; no Lean compiler warning or build failure occurred.

**A5 code heads:** s 5A offence refinement passed [run 51312263080](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/51312263080); s 5B notification chronology passed [run 51312453409](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/51312453409); s 5A subpoena scope/manner passed [run 51312729094](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/51312729094). Each successful run checked the combined model and Verification state, not merely the model-only commit.

**Intermediate failures retained:** runs 51312250377, 51312438921 and 51312715114 failed at Verification compilation because each workflow ran on an intermediate model-only commit before its corresponding Verification update had landed. The errors were stale field/projection references; the follow-on combined heads passed. These are recorded as genuine intermediate failures and recoveries, not omitted from the CI history.

The A1 status corrections and s 5A/s 5B source-note updates made after head `5efcbe7` trigger a new workflow; verify the new documentation head before claiming it green.


## A1 method refinement — proportionate source verification (23 December 2026)

Refined the A1 master-ledger acceptance standard to use provision-level amendment/version mapping, exact collation of amended/inserted units, targeted retained-text checks at partial-amendment boundaries, and image inspection where ambiguity or OCR risk warrants it. A blanket character-by-character redline of every statutory paragraph and fresh image inspection of every Gazette page are expressly not required. Existing section audits and exact-collation records are reused; only genuine coverage gaps or known ambiguities are expanded.

This preserves source accuracy while avoiding duplication of completed work. Remaining A1 tasks are a final current-Act-to-ledger coverage crosswalk, any actual uncovered retained fragment/source ambiguity, consolidated discrepancy and bounded currency disposition, and independent South African legal review.


### Section 4A(11) — statutory qualification for the delegate submitter — 27 December 2026

A further actor-qualification gap was found in the newly typed expiry-report identity packet. It identified a distinct delegate, a delegation record and a delegation artifact, but those identifiers alone did not encode the statutory qualifications that the delegate must be a member of SAPS under the station commander's command and be authorised in writing by that station commander. The evidence model now separately requires (i) SAPS-member status, (ii) the under-command relationship, and (iii) recorded written delegation. The station-commander branch expressly rejects phantom delegate/delegation assertions. Positive fixtures cover the station commander and a properly qualified delegate; negative regressions reject a non-SAPS submitter, a delegate outside the station command, and absent written authority. These are modelled evidence propositions; the model does not authenticate a real-world appointment or delegation document. Exact-head CI pending.


**Typed-definition refinement:** delegate membership is not left as an untyped Boolean. The delegate branch now carries an optional `SAPSMemberQualification` and requires `IsDvaSAPSMember`; the station-commander branch must carry no delegate qualification. Regressions reject both an absent qualification and a supplied qualification that fails the Act's section 1 SAPS-member definition. This consumes the repository's canonical statutory definition rather than duplicating it locally.


**Delegation-record continuity refinement:** the delegate's positive delegation and delegation-artifact identities must now each match their corresponding identity inside the delegation record. The station-commander branch carries neither identity. Regressions reject a substituted delegation record identity and a substituted written-authority artifact identity. This closes the model-level detached-token gap; authenticity and legal sufficiency of the actual written authorisation remain matters for source evidence and external validation.


**Proof correction / CI audit:** the first typed-qualification regressions left `IsDvaSAPSMember` opaque to `simp`, so two concrete proofs remained unsolved. The formalisation build caught this before acceptance. The regressions now explicitly unfold the canonical definition; the failed intermediate run 52029955584 remains in Actions history. Corrected exact-head verification is pending in run 52030550387, which has passed the pinned Lean build and is currently executing the model inventory; no green status is claimed for this correction until the executable inventory completes.
