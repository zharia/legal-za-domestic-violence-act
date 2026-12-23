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
  attendsSceneOfDomesticViolence : Prop
  respondentAtScene : Prop
  reasonableSuspicionAssessment : ReasonableSuspicionAssessment
  reasonableGroundsBeliefAssessment : ReasonableBeliefAssessment
  offenceUnderAnyLaw : Prop
  offenceContainsElementOfViolenceAgainstComplainant : Prop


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

/-- Section 3(1): discretionary arrest. The statutory scene and reasonable
suspicion conditions apply; the offence need only be one under any law. -/
def Section3MayArrest (f : Section3ArrestFacts) : Prop :=
  f.peaceOfficer ∧ f.attendsSceneOfDomesticViolence ∧
  f.reasonableSuspicionAssessment.decisionMaker = .peaceOfficer ∧
  f.reasonableSuspicionAssessment.reasonableSuspicionFound ∧
  f.offenceUnderAnyLaw

/-- Section 3(2): mandatory arrest has a distinct reasonable-belief threshold
and requires an offence containing an element of violence against complainant. -/
def Section3MustArrest (f : Section3ArrestFacts) : Prop :=
  f.peaceOfficer ∧ f.attendsSceneOfDomesticViolence ∧
  f.respondentAtScene ∧
  f.reasonableGroundsBeliefAssessment.decisionMaker = .peaceOfficer ∧
  f.reasonableGroundsBeliefAssessment.reasonableBeliefFound ∧
  f.offenceContainsElementOfViolenceAgainstComplainant

theorem section3_discretionary_arrest_requires_scene_and_suspicion
    (f : Section3ArrestFacts) (h : Section3MayArrest f) :
    f.attendsSceneOfDomesticViolence ∧
    f.reasonableSuspicionAssessment.decisionMaker = .peaceOfficer ∧
    f.reasonableSuspicionAssessment.reasonableSuspicionFound ∧
    f.offenceUnderAnyLaw :=
  ⟨h.2.1,h.2.2.1,h.2.2.2.1,h.2.2.2.2⟩

theorem section3_mandatory_arrest_requires_violence_offence
    (f : Section3ArrestFacts) (h : Section3MustArrest f) :
    f.reasonableGroundsBeliefAssessment.decisionMaker = .peaceOfficer ∧
    f.reasonableGroundsBeliefAssessment.reasonableBeliefFound ∧
    f.offenceContainsElementOfViolenceAgainstComplainant :=
  ⟨h.2.2.2.1,h.2.2.2.2.1,h.2.2.2.2.2⟩

structure Section3AssistanceFacts where
  peaceOfficer : Prop
  /-- Correlation token for the responding peace officer represented by this assistance event. -/
  peaceOfficerIdentity : Nat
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

def Section3NoOrderOrPendingApplication (f : Section3AssistanceFacts) : Prop :=
  ¬ f.protectionOrderIssued ∧ ¬ f.protectionOrderApplicationPending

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


/-- Section 3(3): the non-SAPS peace officer who responds to a domestic
violence incident and owes the assistance duties must satisfy the section 1
definition, with the same identity recorded on the response facts. -/
structure Section3PeaceOfficerAssistanceDefinitionLink where
  qualification : PeaceOfficerQualification
  qualificationIdentity : Nat
  facts : Section3AssistanceFacts

def Section3PeaceOfficerAssistanceDefinitionLinked
    (link : Section3PeaceOfficerAssistanceDefinitionLink) : Prop :=
  Section3AssistanceCompliant link.facts ∧
    link.facts.peaceOfficerIdentity = link.qualificationIdentity ∧
    IsDvaPeaceOfficer link.qualification

theorem section3_assistance_requires_qualified_peace_officer
    (link : Section3PeaceOfficerAssistanceDefinitionLink)
    (h : Section3PeaceOfficerAssistanceDefinitionLinked link) :
    IsDvaPeaceOfficer link.qualification :=
  h.2.2

theorem section3_assistance_requires_same_peace_officer_identity
    (link : Section3PeaceOfficerAssistanceDefinitionLink)
    (h : Section3PeaceOfficerAssistanceDefinitionLinked link) :
    link.facts.peaceOfficerIdentity = link.qualificationIdentity :=
  h.2.1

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
      f.reasonableSuspicionAssessment.decisionMaker = .sapsMember) := by
  rcases h with ⟨_, _, _, _, _, suspicionDetermined, decisionMaker, _, _⟩
  exact ⟨suspicionDetermined, decisionMaker⟩

theorem section3a_entry_requires_audible_demand_and_notice
    (f : Section3AEntryFacts) (h : Section3AEntryProcedureCompliant f) :
    f.audibleDemandForAdmission ∧ f.purposeOfEntryNotified := ⟨h.1,h.2.1⟩

theorem section3a_force_requires_refusal_and_resistance
    (f : Section3AEntryFacts) (h : Section3AEntryProcedureCompliant f)
    (used : f.forceUsed) :
    f.occupierRefusedAdmission ∧ f.resistanceAgainstEntry ∧
      f.forceNecessityAssessment.Determined ∧
      f.forceNecessityAssessment.decisionMaker = .sapsMember :=
  h.2.2 used

theorem section3a_force_is_limited_by_necessity
    (f : Section3AEntryFacts) (h : Section3AEntryProcedureCompliant f)
    (used : f.forceUsed) :
    f.forceNecessityAssessment.Determined ∧
      f.forceNecessityAssessment.decisionMaker = .sapsMember :=
  (section3a_force_requires_refusal_and_resistance f h used).2.2

end DomesticViolenceAct
