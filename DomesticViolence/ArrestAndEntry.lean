import DomesticViolence.Model
import DomesticViolence.Definitions

/-!
# Sections 3 and 3A — warrantless arrest, complainant assistance and evidence entry

The model keeps the permissive and mandatory arrest thresholds separate. It
also distinguishes the general Criminal Procedure Act arrest context from
the specific statutory powers in section 3 and preserves each condition on
private-residence entry under section 3A.
-/

namespace DomesticViolenceAct

inductive ArrestOffenceScope
  | offenceUnderAnyLaw
  | offenceWithElementOfViolenceAgainstComplainant
  deriving DecidableEq, Repr

structure Section3ArrestFacts where
  peaceOfficer : Prop
  /-- Correlation token for the peace officer represented by the arrest event. -/
  peaceOfficerIdentity : Nat
  /-- Correlation token for the domestic-violence incident grounding the arrest. -/
  incidentIdentity : Option Nat := none
  /-- Optional correlation token for the respondent arrested under section 3. -/
  respondentIdentity : Option Nat := none
  attendsSceneOfDomesticViolence : Prop
  respondentAtScene : Prop
  reasonableSuspicionAssessment : ReasonableSuspicionAssessment
  reasonableGroundsBeliefAssessment : ReasonableBeliefAssessment
  offenceUnderAnyLaw : Prop
  offenceContainsElementOfViolenceAgainstComplainant : Prop


/-- Section 3(1): discretionary arrest. The statutory scene and reasonable
suspicion conditions apply; the offence need only be one under any law. -/
def Section3MayArrest (f : Section3ArrestFacts) : Prop :=
  f.peaceOfficer ∧ f.attendsSceneOfDomesticViolence ∧
  f.reasonableSuspicionAssessment.decisionMaker = .peaceOfficer ∧
  f.reasonableSuspicionAssessment.reasonableSuspicionFound ∧
  f.reasonableSuspicionAssessment.basis.Supported ∧
  f.offenceUnderAnyLaw

/-- Section 3(2): mandatory arrest has a distinct reasonable-belief threshold
and requires an offence containing an element of violence against complainant. -/
def Section3MustArrest (f : Section3ArrestFacts) : Prop :=
  f.peaceOfficer ∧ f.attendsSceneOfDomesticViolence ∧
  f.respondentAtScene ∧
  f.reasonableGroundsBeliefAssessment.decisionMaker = .peaceOfficer ∧
  f.reasonableGroundsBeliefAssessment.reasonableBeliefFound ∧
  f.reasonableGroundsBeliefAssessment.basis.Supported ∧
  f.offenceContainsElementOfViolenceAgainstComplainant

/-- Section 3(1)-(2): when either arrest route is exercised, the peace
officer must satisfy the section 1 definition and the qualification must
match the identity recorded on the arrest facts. -/
structure Section3PeaceOfficerArrestDefinitionLink where
  qualification : PeaceOfficerQualification
  qualificationIdentity : Nat
  facts : Section3ArrestFacts

def Section3PeaceOfficerArrestDefinitionLinked
    (link : Section3PeaceOfficerArrestDefinitionLink) : Prop :=
  (Section3MayArrest link.facts ∨ Section3MustArrest link.facts) →
    (link.facts.peaceOfficerIdentity = link.qualificationIdentity ∧
      IsDvaPeaceOfficer link.qualification)

theorem section3_arrest_requires_qualified_peace_officer
    (link : Section3PeaceOfficerArrestDefinitionLink)
    (h : Section3PeaceOfficerArrestDefinitionLinked link)
    (hArrest : Section3MayArrest link.facts ∨ Section3MustArrest link.facts) :
    IsDvaPeaceOfficer link.qualification :=
  (h hArrest).2

theorem section3_arrest_requires_same_peace_officer_identity
    (link : Section3PeaceOfficerArrestDefinitionLink)
    (h : Section3PeaceOfficerArrestDefinitionLinked link)
    (hArrest : Section3MayArrest link.facts ∨ Section3MustArrest link.facts) :
    link.facts.peaceOfficerIdentity = link.qualificationIdentity :=
  (h hArrest).1

theorem section3_discretionary_arrest_requires_scene_and_suspicion
    (f : Section3ArrestFacts) (h : Section3MayArrest f) :
    f.attendsSceneOfDomesticViolence ∧
    f.reasonableSuspicionAssessment.decisionMaker = .peaceOfficer ∧
    f.reasonableSuspicionAssessment.reasonableSuspicionFound ∧
    f.reasonableSuspicionAssessment.basis.Supported ∧
    f.offenceUnderAnyLaw := by
  rcases h with ⟨_, hScene, hDecision, hFound, hBasis, hOffence⟩
  exact ⟨hScene, hDecision, hFound, hBasis, hOffence⟩

theorem section3_mandatory_arrest_requires_violence_offence
    (f : Section3ArrestFacts) (h : Section3MustArrest f) :
    f.reasonableGroundsBeliefAssessment.decisionMaker = .peaceOfficer ∧
    f.reasonableGroundsBeliefAssessment.reasonableBeliefFound ∧
    f.reasonableGroundsBeliefAssessment.basis.Supported ∧
    f.offenceContainsElementOfViolenceAgainstComplainant := by
  rcases h with ⟨_, _, _, hDecision, hBelief, hBasis, hOffence⟩
  exact ⟨hDecision, hBelief, hBasis, hOffence⟩

structure Section3AssistanceFacts where
  peaceOfficer : Prop
  /-- Correlation token for the responding peace officer represented by this assistance event. -/
  peaceOfficerIdentity : Nat
  /-- Correlation token for the domestic-violence incident to which assistance responds. -/
  incidentIdentity : Option Nat := none
  respondsToDomesticViolenceIncident : Prop
  isNotSapsMember : Prop
  medicalAttentionNecessary : Prop
  medicalArrangementsMade : Prop
  protectionOrderIssued : Prop
  protectionOrderApplicationPending : Prop
  prescribedShelterAndHealthListProvided : Prop
  reasonablyPossibleToHandNotice : Prop
  noticeInChosenOfficialLanguageHanded : Prop
  reasonablyPossibleToExplainNotice : Prop
  noticeExplainedIncludingRemediesAndCriminalComplaintRight : Prop
  furtherSection18BAssistanceProvided : Prop

/-- Section 3(3)(b) uses an express disjunction: the information duties
apply where no protection order has been issued OR where no application is
pending. Requiring both absences would narrow the enacted trigger. -/
def Section3NoOrderOrPendingApplication (f : Section3AssistanceFacts) : Prop :=
  ¬ f.protectionOrderIssued ∨ ¬ f.protectionOrderApplicationPending

/-- The section 3(3) assistance duty applies to a responding non-SAPS peace
officer, not to every peace officer indiscriminately. -/
def Section3AssistanceCompliant (f : Section3AssistanceFacts) : Prop :=
  f.peaceOfficer ∧ f.respondsToDomesticViolenceIncident ∧ f.isNotSapsMember ∧
  (f.medicalAttentionNecessary → f.medicalArrangementsMade) ∧
  (Section3NoOrderOrPendingApplication f →
    f.prescribedShelterAndHealthListProvided ∧
    (f.reasonablyPossibleToHandNotice →
      f.noticeInChosenOfficialLanguageHanded) ∧
    (f.reasonablyPossibleToExplainNotice →
      f.noticeExplainedIncludingRemediesAndCriminalComplaintRight)) ∧
  f.furtherSection18BAssistanceProvided


theorem section3_non_saps_medical_duty_is_conditional
    (f : Section3AssistanceFacts) (h : Section3AssistanceCompliant f)
    (necessary : f.medicalAttentionNecessary) :
    f.medicalArrangementsMade := h.2.2.2.1 necessary

theorem section3_notice_language_condition_is_preserved
    (f : Section3AssistanceFacts) (h : Section3AssistanceCompliant f)
    (noOrder : Section3NoOrderOrPendingApplication f)
    (possible : f.reasonablyPossibleToHandNotice) :
    f.noticeInChosenOfficialLanguageHanded :=
  (h.2.2.2.2.1 noOrder).2.1 possible

theorem section3_explanation_condition_is_preserved
    (f : Section3AssistanceFacts) (h : Section3AssistanceCompliant f)
    (noOrder : Section3NoOrderOrPendingApplication f)
    (possible : f.reasonablyPossibleToExplainNotice) :
    f.noticeExplainedIncludingRemediesAndCriminalComplaintRight :=
  (h.2.2.2.2.1 noOrder).2.2 possible

theorem section3_further_section18b_assistance_is_required
    (f : Section3AssistanceFacts) (h : Section3AssistanceCompliant f) :
    f.furtherSection18BAssistanceProvided := h.2.2.2.2.2

structure Section3AEntryFacts where
  sapsMember : Prop
  reportReceived : Prop
  allegedOffenceContainsPhysicalViolenceElement : Prop
  domesticViolenceIncident : Prop
  personWhoMayFurnishInformationInPrivateResidence : Prop
  reasonableSuspicionAssessment : ReasonableSuspicionAssessment
  warrantlessEntry : Prop
  purposeIsInterrogationAndStatement : Prop
  audibleDemandForAdmission : Prop
  purposeOfEntryNotified : Prop
  occupierRefusedAdmission : Prop
  resistanceAgainstEntry : Prop
  forceUsed : Prop
  forceNecessityAssessment : NecessityAssessment
  /-- Identity of the SAPS member exercising the section 3A entry power. -/
  sapsMemberIdentity : Option Nat := none

/-- Section 3A(1): the warrantless entry power is limited to an SAPS member,
a report of the specified alleged offence, reasonable suspicion that a
potential information-holder is in a private residence, and the stated
investigative purpose. -/
def Section3AMayEnter (f : Section3AEntryFacts) : Prop :=
  f.sapsMember ∧ f.reportReceived ∧
  f.allegedOffenceContainsPhysicalViolenceElement ∧
  f.domesticViolenceIncident ∧
  f.personWhoMayFurnishInformationInPrivateResidence ∧
  f.reasonableSuspicionAssessment.Determined ∧
  f.reasonableSuspicionAssessment.basis.Supported ∧
  f.reasonableSuspicionAssessment.decisionMaker = .sapsMember ∧
  f.warrantlessEntry ∧ f.purposeIsInterrogationAndStatement

/-- Entry procedure: audible demand and notification of purpose are mandatory
for every member exercising the section 3A power. -/
def Section3AEntryProcedureCompliant (f : Section3AEntryFacts) : Prop :=
  f.audibleDemandForAdmission ∧ f.purposeOfEntryNotified ∧
  (f.forceUsed →
    (f.occupierRefusedAdmission ∧
      f.resistanceAgainstEntry ∧
      f.forceNecessityAssessment.Determined ∧
      f.forceNecessityAssessment.basis.Supported ∧
      f.forceNecessityAssessment.decisionMaker = .sapsMember))


/-- Section 3A(1): an officer exercising the warrantless entry power must
satisfy the section 1 definition of a SAPS member. The identity token links
the qualification to the member recorded on the entry facts. -/
structure Section3ASAPSMemberDefinitionLink where
  qualification : SAPSMemberQualification
  qualificationIdentity : Nat
  facts : Section3AEntryFacts

def Section3ASAPSMemberDefinitionLinkedCompliant
    (link : Section3ASAPSMemberDefinitionLink) : Prop :=
  Section3AMayEnter link.facts ∧
    Section3AEntryProcedureCompliant link.facts ∧
    link.facts.sapsMemberIdentity = some link.qualificationIdentity ∧
    IsDvaSAPSMember link.qualification

theorem section3a_entry_requires_qualified_saps_member
    (link : Section3ASAPSMemberDefinitionLink)
    (h : Section3ASAPSMemberDefinitionLinkedCompliant link) :
    IsDvaSAPSMember link.qualification :=
  h.2.2.2

theorem section3a_entry_requires_same_saps_member_identity
    (link : Section3ASAPSMemberDefinitionLink)
    (h : Section3ASAPSMemberDefinitionLinkedCompliant link) :
    link.facts.sapsMemberIdentity = some link.qualificationIdentity :=
  h.2.2.1

theorem section3a_entry_requires_report_and_physical_violence_offence
    (f : Section3AEntryFacts) (h : Section3AMayEnter f) :
    f.reportReceived ∧ f.allegedOffenceContainsPhysicalViolenceElement :=
  ⟨h.2.1,h.2.2.1⟩

theorem section3a_entry_requires_information_holder_in_private_residence
    (f : Section3AEntryFacts) (h : Section3AMayEnter f) :
    f.personWhoMayFurnishInformationInPrivateResidence := h.2.2.2.2.1

theorem section3a_entry_requires_information_holder_suspicion
    (f : Section3AEntryFacts) (h : Section3AMayEnter f) :
    (f.reasonableSuspicionAssessment.Determined ∧
      f.reasonableSuspicionAssessment.basis.Supported) ∧
      f.reasonableSuspicionAssessment.decisionMaker = .sapsMember := by
  rcases h with ⟨_, _, _, _, _, suspicionDetermined, basisSupported,
    decisionMaker, _, _⟩
  exact ⟨⟨suspicionDetermined, basisSupported⟩, decisionMaker⟩

theorem section3a_entry_requires_audible_demand_and_notice
    (f : Section3AEntryFacts) (h : Section3AEntryProcedureCompliant f) :
    f.audibleDemandForAdmission ∧ f.purposeOfEntryNotified := ⟨h.1,h.2.1⟩

theorem section3a_force_requires_refusal_and_resistance
    (f : Section3AEntryFacts) (h : Section3AEntryProcedureCompliant f)
    (used : f.forceUsed) :
    f.occupierRefusedAdmission ∧ f.resistanceAgainstEntry ∧
      f.forceNecessityAssessment.Determined ∧
      f.forceNecessityAssessment.basis.Supported ∧
      f.forceNecessityAssessment.decisionMaker = .sapsMember :=
  h.2.2 used

theorem section3a_force_is_limited_by_necessity
    (f : Section3AEntryFacts) (h : Section3AEntryProcedureCompliant f)
    (used : f.forceUsed) :
    f.forceNecessityAssessment.Determined ∧
      f.forceNecessityAssessment.basis.Supported ∧
      f.forceNecessityAssessment.decisionMaker = .sapsMember :=
  (section3a_force_requires_refusal_and_resistance f h used).2.2


/-! ## Section 3 arrest execution — Criminal Procedure Act s 39 -/

/-- CPA s 39(1): the arrested person submits to custody, is actually touched,
or is forcibly confined where the circumstances require it. -/
structure CPAArrestMannerFacts where
  submitsToCustody : Prop
  bodyActuallyTouched : Prop
  circumstancesRequireForcibleConfinement : Prop
  bodyForciblyConfined : Prop

def CPAArrestMannerCompliant (f : CPAArrestMannerFacts) : Prop :=
  f.submitsToCustody ∨ f.bodyActuallyTouched ∨
    (f.circumstancesRequireForcibleConfinement ∧ f.bodyForciblyConfined)

/-- CPA s 39(2): the cause is communicated at the time of arrest or
immediately thereafter. For a warrant arrest, a demanded copy must also be
handed over at that time. -/
structure CPAArrestCauseNoticeFacts where
  causeCommunicatedAtTimeOrImmediatelyAfter : Prop
  arrestUnderWarrant : Prop
  warrantCopyDemanded : Prop
  warrantCopyHandedAtTimeOrImmediatelyAfter : Prop

def CPAArrestCauseNoticeCompliant
    (f : CPAArrestCauseNoticeFacts) : Prop :=
  f.causeCommunicatedAtTimeOrImmediatelyAfter ∧
    (f.arrestUnderWarrant ∧ f.warrantCopyDemanded →
      f.warrantCopyHandedAtTimeOrImmediatelyAfter)

/-- A section 3 arrest is linked to its execution record by the same
qualified peace officer, respondent and incident. The CPA manner and
cause-notice requirements apply to the execution, not to the statutory
threshold that authorised the arrest. -/
structure Section3ArrestExecutionLink where
  arrest : Section3PeaceOfficerArrestDefinitionLink
  manner : CPAArrestMannerFacts
  causeNotice : CPAArrestCauseNoticeFacts
  arrestingPeaceOfficerIdentity : Nat
  arrestedRespondentIdentity : Nat
  incidentIdentity : Nat

def Section3ArrestExecutionLinkedCompliant
    (link : Section3ArrestExecutionLink) : Prop :=
  (Section3MayArrest link.arrest.facts ∨
    Section3MustArrest link.arrest.facts) ∧
  Section3PeaceOfficerArrestDefinitionLinked link.arrest ∧
  link.arrestingPeaceOfficerIdentity =
    link.arrest.facts.peaceOfficerIdentity ∧
  link.arrest.facts.respondentIdentity =
    some link.arrestedRespondentIdentity ∧
  link.arrest.facts.incidentIdentity = some link.incidentIdentity ∧
  CPAArrestMannerCompliant link.manner ∧
  CPAArrestCauseNoticeCompliant link.causeNotice

theorem section3_arrest_execution_requires_qualified_arrest_authority
    (link : Section3ArrestExecutionLink)
    (h : Section3ArrestExecutionLinkedCompliant link) :
    IsDvaPeaceOfficer link.arrest.qualification :=
  section3_arrest_requires_qualified_peace_officer
    link.arrest h.2.1 h.1

theorem section3_arrest_execution_requires_same_officer
    (link : Section3ArrestExecutionLink)
    (h : Section3ArrestExecutionLinkedCompliant link) :
    link.arrestingPeaceOfficerIdentity =
      link.arrest.facts.peaceOfficerIdentity :=
  h.2.2.1

theorem section3_arrest_execution_requires_same_respondent_and_incident
    (link : Section3ArrestExecutionLink)
    (h : Section3ArrestExecutionLinkedCompliant link) :
    link.arrest.facts.respondentIdentity =
        some link.arrestedRespondentIdentity ∧
      link.arrest.facts.incidentIdentity = some link.incidentIdentity :=
  ⟨h.2.2.2.1, h.2.2.2.2.1⟩

theorem section3_arrest_execution_requires_cpa_manner
    (link : Section3ArrestExecutionLink)
    (h : Section3ArrestExecutionLinkedCompliant link) :
    CPAArrestMannerCompliant link.manner :=
  h.2.2.2.2.2.1

theorem section3_arrest_execution_requires_cause_notice
    (link : Section3ArrestExecutionLink)
    (h : Section3ArrestExecutionLinkedCompliant link) :
    CPAArrestCauseNoticeCompliant link.causeNotice :=
  h.2.2.2.2.2.2

/-! ## Constitutional s 35(1)(a)–(c) arrest safeguards -/

structure ConstitutionSection35ArrestRightsFacts where
  arrestedPersonIdentity : Nat
  rightToRemainSilentRespected : Prop
  rightToRemainSilentPromptlyExplained : Prop
  consequencesOfNotRemainingSilentPromptlyExplained : Prop
  notCompelledToMakeConfessionOrAdmission : Prop

def ConstitutionSection35ArrestRightsCompliant
    (f : ConstitutionSection35ArrestRightsFacts) : Prop :=
  f.rightToRemainSilentRespected ∧
    f.rightToRemainSilentPromptlyExplained ∧
    f.consequencesOfNotRemainingSilentPromptlyExplained ∧
    f.notCompelledToMakeConfessionOrAdmission

/-- The constitutional rights record is attached to the respondent in the
same section 3 arrest execution. This is deliberately limited to s 35(1)(a)
to (c); appearance, bail, detention and release are modelled separately. -/
structure Section3ConstitutionalArrestRightsLink where
  execution : Section3ArrestExecutionLink
  rights : ConstitutionSection35ArrestRightsFacts

def Section3ConstitutionalArrestRightsLinkedCompliant
    (link : Section3ConstitutionalArrestRightsLink) : Prop :=
  Section3ArrestExecutionLinkedCompliant link.execution ∧
  link.execution.arrestedRespondentIdentity =
    link.rights.arrestedPersonIdentity ∧
  ConstitutionSection35ArrestRightsCompliant link.rights

theorem section3_constitutional_arrest_requires_same_person
    (link : Section3ConstitutionalArrestRightsLink)
    (h : Section3ConstitutionalArrestRightsLinkedCompliant link) :
    link.execution.arrestedRespondentIdentity =
      link.rights.arrestedPersonIdentity :=
  h.2.1

theorem section3_constitutional_arrest_requires_s35_rights
    (link : Section3ConstitutionalArrestRightsLink)
    (h : Section3ConstitutionalArrestRightsLinkedCompliant link) :
    ConstitutionSection35ArrestRightsCompliant link.rights :=
  h.2.2

theorem cpa_arrest_cause_notice_requires_immediate_communication
    (f : CPAArrestCauseNoticeFacts)
    (h : CPAArrestCauseNoticeCompliant f) :
    f.causeCommunicatedAtTimeOrImmediatelyAfter :=
  h.1

theorem cpa_warrant_copy_required_when_demanded
    (f : CPAArrestCauseNoticeFacts)
    (h : CPAArrestCauseNoticeCompliant f)
    (hWarrant : f.arrestUnderWarrant)
    (hDemand : f.warrantCopyDemanded) :
    f.warrantCopyHandedAtTimeOrImmediatelyAfter :=
  h.2 ⟨hWarrant, hDemand⟩

end DomesticViolenceAct
