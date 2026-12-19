# Open-textured statutory standards — evidence and determination model

**Audit date:** 19 December 2026.  
**Scope:** B10 increment; this is a framework and selected integration, not a completed migration of every standard occurrence.

## Model design

DomesticViolence/Model.lean now defines:

- OpenTexturedEvidenceBasis: identifies the evidence source, whether the facts were available at the time, whether relevant factors were considered, and whether reasons were recorded.
- MaterialInterestAssessment: records the connection to the complainant's wellbeing, the assessor and the conclusion that the interest is material.
- BestInterestsAssessment: records the court as decision-maker and its best-interests determination.
- JudicialOpinionAssessment: records the court's opinion on inability to consent.
- ReasonablenessAssessment: records the competent functionary, peace officer or SAPS member's assessment of reasonable possibility.
- LikelihoodAssessment, NecessityAssessment and GoodCauseAssessment: explicit evidence-backed determination types, integrated into regulation 32(15)/Form 41, s 3A/related entry paths, s 10(2) and R.3289 reg 20(6) respectively.
- ReasonableGroundsAssessment: a belief or suspicion on reasonable grounds attributed specifically to a functionary or adult reporter; role-specific `FunctionaryDetermined` and `AdultReporterDetermined` predicates prevent one actor's assessment from satisfying the other's duty. Belief and suspicion remain alternatives and evidence provenance remains separate. Likelihood assessments recognise adult reporters, functionaries, peace officers and courts as possible decision-makers where the relevant statutory provision assigns the assessment.

Each assessment separates two propositions:

1. **Determined:** the statutorily competent decision-maker has reached the relevant conclusion. This is the substantive legal input used by the operative rule.
2. **Valid/evidence-backed:** the decision is accompanied by an identified source, facts available at the time and consideration of relevant factors. This is an audit/provenance property, not an extra statutory element unless the Act or instrument expressly requires it.

This distinction prevents the formalisation from silently turning a desirable record-keeping practice into an additional legal condition.

## Integrated provisions

- DVA s 4(3): representative eligibility now uses a MaterialInterestAssessment rather than a bare Boolean; the child best-interests exception and inability-to-consent exception use separate court assessment records.
- DVA s 2: notice and explanation “reasonably possible” qualifiers now use ReasonablenessAssessment objects. Section2AssistanceAssessment.Compliant uses the competent actor's determination; EvidenceBacked separately checks source/factor provenance.
- DVA ss 3 and 3A: discretionary s 3(1) suspicion and mandatory s 3(2) reasonable belief are now attributed to the attending peace officer; s 3A information-holder suspicion and force necessity are attributed to the SAPS member.
- DVA s 4(5): urgent out-of-hours consideration uses a court-attributed ReasonableBeliefAssessment.
- DVA ss 2A and 2B, and R.3289 regs 4 and 5: reasonable-grounds belief/suspicion is represented by ReasonableGroundsAssessment, attributed respectively to the functionary and adult reporter. Section 2B/regulation 5 knowledge alternatives remain independent.
- R.3289 reg 32(15) / Form 41: proposed alternative-service success is represented by LikelihoodAssessment and attributed to the service requester; the court's separate authorisation is not conflated with the requester's belief.
- DVA ss 4A(6), 10(2), 5B(6), 15(1) and R.3289 reg 20(6): section 4A residence belief and personal-safety suspicion are court-attributed assessments; good cause is a court-attributed GoodCauseAssessment; frivolous, vexatious and unreasonable conduct are separate alternatives in a court-attributed Section15ConductAssessment. Both separate the statutory conclusion from evidence-record sufficiency.
- DVA s 8 breach response: reasonable suspicion is a member-attributed assessment.
- Schedule CPA s 40, the whole-Act s 3A rule and National Instruction private-premises entry use actor-attributed suspicion/necessity assessments.
- Regressions cover positive material-interest, best-interests and judicial-opinion routes; rejection of assessments by the wrong decision-maker; and rejection of unsupported evidence records without converting evidence-record quality into an extra statutory compliance element.

## Remaining B10 work

LikelihoodAssessment is integrated for regulation 32(15)/Form 41; NecessityAssessment is integrated for s 3A and related SAPS entry models. No provision in the current consolidated Act text has been identified that uses the phrase “just and equitable”; the unused generic JustAndEquitableAssessment placeholder was removed rather than misrepresented as statutory coverage. NationalInstructionAudit.lean now preserves the Instruction's SAPS-member suspicion and the Act's peace-officer belief as separate typed assessments; the Instruction's threshold conflicts remain unresolved as legal questions. The Schedule's s 40 actor assessment is typed. Remaining actor/evidence occurrences require the final cross-module scan. ProceedingsAndCosts s 15(1), RegulationSemantics regs 4, 5 and 32(15), and WholeAct's duplicate functionary report route have been reconciled with the dedicated typed models. Section 3 arrest thresholds are now actor-attributed in the dedicated ArrestAndEntry module, but the National Instruction's conflicting threshold remains separately unresolved. Each use must identify the statutory decision-maker and distinguish the substantive conclusion from evidence sufficiency. No numeric probability threshold or invented checklist is introduced.
