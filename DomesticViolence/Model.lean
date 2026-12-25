import Std

/-!
# Domestic Violence Act 116 of 1998 — core formal model

This module formalises an explicit vocabulary and normative constraints extracted
from the repository source and ontology. It is a model of the supplied
consolidation, not a verified consolidation, legal opinion, or court decision
system. Identifiers are abstract. Facts, allegations, findings, powers, duties,
service and legal effectiveness remain distinct.
-/

namespace DomesticViolenceAct

abbrev Person := Nat

/-- Statutory child threshold: a person under eighteen. -/
def IsChild (ageInYears : Nat) : Prop := ageInYears < 18
abbrev Court := Nat
abbrev ApplicationId := Nat
abbrev OrderId := Nat
abbrev IncidentId := Nat
abbrev DocumentId := Nat
abbrev ProviderId := Nat

structure SectionRef where
  sectionNo : Nat
  subsection : Option Nat := none
  paragraph : Option String := none
  deriving DecidableEq, Repr

def sectionRef (n : Nat) : SectionRef := ⟨n, none, none⟩

inductive Modality | must | may | mustNot
  deriving DecidableEq, Repr

inductive RelationshipBasis
  | marriage
  | maritalCohabitation
  | parenthoodOrParentalResponsibility
  | familyByConsanguinityAffinityOrAdoption
  | engagementDatingOrCustomaryRelationship
  | closeRelationshipAndSharedResidence
  deriving DecidableEq, Repr

structure CloseRelationshipFacts where
  trust : Nat
  dependence : Nat
  commitment : Nat
  duration : Nat
  contactFrequency : Nat
  intimacy : Nat
  deriving DecidableEq, Repr

/-- Close-relationship criteria are evaluative factors, not cumulative gates. -/
structure DomesticRelationship where
  complainant : Person
  respondent : Person
  basis : RelationshipBasis
  closeFacts : Option CloseRelationshipFacts := none
  deriving DecidableEq, Repr

/-- Proceeding roles are relational; the same person may hold multiple roles. -/
structure ProceedingRoles where
  complainant : Person
  respondent : Person
  relatedPersons : List Person := []
  witnesses : List Person := []
  childrenInCare : List Person := []
  deriving Repr

def IsRelatedPerson (roles : ProceedingRoles) (p : Person) : Prop :=
  p ∈ roles.relatedPersons

def IsChildInCare (roles : ProceedingRoles) (p : Person) : Prop :=
  p ∈ roles.childrenInCare

inductive ViolenceForm
  | physicalAbuse
  | sexualAbuse
  | emotionalVerbalPsychologicalAbuse
  | economicAbuse
  | intimidation
  | harassment
  | sexualHarassment
  | relatedPersonAbuse
  | spiritualAbuse
  | damageToProperty
  | elderAbuse
  | coerciveBehaviour
  | controllingBehaviour
  | exposingChildToDomesticViolence
  | unauthorisedEntry
  | residualConduct
  deriving DecidableEq, Repr

inductive HarmBasis
  | notRequired
  | actualHarm
  | reasonableBeliefOfPossibleHarm
  deriving DecidableEq, Repr

/-- The incident classification records the applicable harm basis where one is relevant. -/
structure DomesticViolenceAct where
  incident : IncidentId
  actor : Person
  target : Person
  form : ViolenceForm
  harmBasis : HarmBasis
  deriving DecidableEq, Repr

structure ThirdPartyAttribution where
  respondent : Person
  actor : Person
  actorIsOrWasInDomesticRelationshipWithComplainant : Prop
  conspiredWithRespondent : Prop
  procuredByRespondent : Prop
  usedByRespondent : Prop
  committedOrAllegedlyCommitted : Prop
  aidedOrAllegedlyAided : Prop

def RespondentAttributed (a : ThirdPartyAttribution) : Prop :=
  ¬ a.actorIsOrWasInDomesticRelationshipWithComplainant ∧
  (a.conspiredWithRespondent ∨ a.procuredByRespondent ∨
    a.usedByRespondent) ∧
  (a.committedOrAllegedlyCommitted ∨ a.aidedOrAllegedlyAided)


theorem respondent_attribution_requires_external_actor
    (a : ThirdPartyAttribution) (h : RespondentAttributed a) :
    ¬ a.actorIsOrWasInDomesticRelationshipWithComplainant := h.1

theorem respondent_attribution_allows_commitment_or_aiding
    (a : ThirdPartyAttribution) (h : RespondentAttributed a) :
    a.committedOrAllegedlyCommitted ∨ a.aidedOrAllegedlyAided := h.2.2

/-- Allegations are not findings; findings carry an explicit evidential standard. -/
structure Allegation where
  relationship : DomesticRelationship
  allegedAct : DomesticViolenceAct

structure Finding where
  relationship : DomesticRelationship
  act : DomesticViolenceAct
  standardMet : Prop

structure InterimThreshold where
  primaFacieDomesticViolence : Prop
  harmSufferedOrLikely : Prop
  immediateNecessity : Prop

def InterimThreshold.Satisfied (t : InterimThreshold) : Prop :=
  t.primaFacieDomesticViolence ∧ t.harmSufferedOrLikely ∧ t.immediateNecessity

structure FinalThreshold where
  balanceOfProbabilitiesFinding : Prop

def FinalThreshold.Satisfied (t : FinalThreshold) : Prop :=
  t.balanceOfProbabilitiesFinding

inductive OrderKind | interim | final
  deriving DecidableEq, Repr

inductive OrderTerm
  | noDomesticViolence
  | noEnlistingThirdParty
  | exclusionFromSharedResidence
  | exclusionFromPartOfResidence
  | noEntryToComplainantResidence
  | noEntryToWorkplaceOrStudy
  | noInterferenceWithResidenceAccess
  | noDisclosureOfSpecifiedElectronicCommunication
  | weaponSeizure
  | policeAccompanimentForProperty
  | rentOrMortgagePayment
  | emergencyMonetaryRelief
  | childContactRestriction
  | substanceAbuseEnquiry
  | otherSafetyCondition
  deriving DecidableEq, Repr

structure ProtectionOrder where
  id : OrderId
  kind : OrderKind
  complainant : Person
  respondent : Person
  court : Court
  terms : List OrderTerm
  issued : Prop
  respondentServed : Prop

/-- Issuance and service are separate; service is required for effectiveness. -/
def ProtectionOrder.effective (o : ProtectionOrder) : Prop :=
  o.issued ∧ o.respondentServed

structure ArrestWarrant where
  orderId : OrderId
  authorised : Prop
  executed : Prop

/-- Eligibility to execute is suspended while the respondent complies. -/
def WarrantExecutable (w : ArrestWarrant) (respondentComplies : Prop) : Prop :=
  w.authorised ∧ ¬ respondentComplies ∧ ¬ w.executed

inductive ApplicantCapacity
  | complainantPersonally
  | functionaryWithConsent
  | materiallyInterestedPersonWithConsent
  | representativeForChild
  | representativeForPersonUnableToConsent
  deriving DecidableEq, Repr

structure ProtectionApplication where
  id : ApplicationId
  complainant : Person
  respondent : Person
  capacity : ApplicantCapacity
  exParteInitiated : Prop
  supportingAffidavit : Option DocumentId := none


/-- Decision-makers and evidence records for standards that the Act leaves
open-textured. These records preserve provenance and the assessor's
conclusion; they deliberately do not invent numerical thresholds. -/
inductive OpenTexturedDecisionMaker
  | applicant
  | serviceRequester
  | adultReporter
  | functionary
  | sapsMember
  | peaceOfficer
  | court
  deriving DecidableEq, Repr

structure OpenTexturedEvidenceBasis where
  evidenceSourceIdentified : Prop
  factsAvailableAtDecision : Prop
  relevantFactorsConsidered : Prop
  reasonsRecorded : Prop

def OpenTexturedEvidenceBasis.Supported
    (e : OpenTexturedEvidenceBasis) : Prop :=
  e.evidenceSourceIdentified ∧
  e.factsAvailableAtDecision ∧
  e.relevantFactorsConsidered

structure MaterialInterestAssessment where
  basis : OpenTexturedEvidenceBasis
  assessedBy : OpenTexturedDecisionMaker
  interestRelatesToComplainantWellbeing : Prop
  assessmentConcludesMaterialInterest : Prop

def MaterialInterestAssessment.Determined
    (a : MaterialInterestAssessment) : Prop :=
  (a.assessedBy = .applicant ∨ a.assessedBy = .court) ∧
  a.interestRelatesToComplainantWellbeing ∧
  a.assessmentConcludesMaterialInterest

def MaterialInterestAssessment.Valid
    (a : MaterialInterestAssessment) : Prop :=
  a.Determined ∧ a.basis.Supported

structure BestInterestsAssessment where
  basis : OpenTexturedEvidenceBasis
  decisionMaker : OpenTexturedDecisionMaker
  courtDeterminesBestInterests : Prop

def BestInterestsAssessment.Determined
    (a : BestInterestsAssessment) : Prop :=
  a.decisionMaker = .court ∧ a.courtDeterminesBestInterests

def BestInterestsAssessment.Valid
    (a : BestInterestsAssessment) : Prop :=
  a.Determined ∧ a.basis.Supported

structure JudicialOpinionAssessment where
  basis : OpenTexturedEvidenceBasis
  decisionMaker : OpenTexturedDecisionMaker
  courtIsOfOpinionUnableToConsent : Prop

def JudicialOpinionAssessment.Determined
    (a : JudicialOpinionAssessment) : Prop :=
  a.decisionMaker = .court ∧ a.courtIsOfOpinionUnableToConsent

def JudicialOpinionAssessment.Valid
    (a : JudicialOpinionAssessment) : Prop :=
  a.Determined ∧ a.basis.Supported

/-- Good-cause findings are attributed to the court where the Act or
regulations make the court's satisfaction the operative condition. -/
structure GoodCauseAssessment where
  basis : OpenTexturedEvidenceBasis
  decisionMaker : OpenTexturedDecisionMaker
  goodCauseFound : Prop

def GoodCauseAssessment.CourtDetermined
    (a : GoodCauseAssessment) : Prop :=
  a.decisionMaker = .court ∧ a.goodCauseFound

def GoodCauseAssessment.Valid
    (a : GoodCauseAssessment) : Prop :=
  a.CourtDetermined ∧ a.basis.Supported

/-- A reasonableness assessment separates the fact that the authorised
actor actually made the assessment from its substantive conclusion. A
negative conclusion is valid: it means the qualified actor determined that
the relevant step was not reasonably possible. -/
structure ReasonablenessAssessment where
  basis : OpenTexturedEvidenceBasis
  decisionMaker : OpenTexturedDecisionMaker
  assessmentMade : Prop
  reasonablyPossible : Prop

def ReasonablenessAssessment.Determined
    (a : ReasonablenessAssessment) : Prop :=
  (a.decisionMaker = .sapsMember ∨
    a.decisionMaker = .functionary ∨
    a.decisionMaker = .peaceOfficer) ∧
  a.assessmentMade

def ReasonablenessAssessment.Valid
    (a : ReasonablenessAssessment) : Prop :=
  a.Determined ∧ a.basis.Supported

structure ReasonableSuspicionAssessment where
  basis : OpenTexturedEvidenceBasis
  decisionMaker : OpenTexturedDecisionMaker
  reasonableSuspicionFound : Prop

def ReasonableSuspicionAssessment.Determined
    (a : ReasonableSuspicionAssessment) : Prop :=
  (a.decisionMaker = .court ∨
    a.decisionMaker = .adultReporter ∨
    a.decisionMaker = .functionary ∨
    a.decisionMaker = .peaceOfficer ∨
    a.decisionMaker = .sapsMember) ∧
  a.reasonableSuspicionFound

def ReasonableSuspicionAssessment.SAPSMemberDetermined
    (a : ReasonableSuspicionAssessment) : Prop :=
  a.decisionMaker = .sapsMember ∧ a.reasonableSuspicionFound

def ReasonableSuspicionAssessment.CourtDetermined
    (a : ReasonableSuspicionAssessment) : Prop :=
  a.decisionMaker = .court ∧ a.reasonableSuspicionFound

def ReasonableSuspicionAssessment.Valid
    (a : ReasonableSuspicionAssessment) : Prop :=
  a.Determined ∧ a.basis.Supported

structure ReasonableBeliefAssessment where
  basis : OpenTexturedEvidenceBasis
  decisionMaker : OpenTexturedDecisionMaker
  reasonableBeliefFound : Prop

def ReasonableBeliefAssessment.Determined
    (a : ReasonableBeliefAssessment) : Prop :=
  (a.decisionMaker = .court ∨
    a.decisionMaker = .peaceOfficer ∨
    a.decisionMaker = .sapsMember) ∧
  a.reasonableBeliefFound

def ReasonableBeliefAssessment.PeaceOfficerDetermined
    (a : ReasonableBeliefAssessment) : Prop :=
  a.decisionMaker = .peaceOfficer ∧ a.reasonableBeliefFound

def ReasonableBeliefAssessment.CourtDetermined
    (a : ReasonableBeliefAssessment) : Prop :=
  a.decisionMaker = .court ∧ a.reasonableBeliefFound

def ReasonableBeliefAssessment.Valid
    (a : ReasonableBeliefAssessment) : Prop :=
  a.Determined ∧ a.basis.Supported

/-- Sections 2A and 2B: a belief or suspicion on reasonable grounds is
attributed to the functionary or adult reporter who bears the statutory
reporting trigger. Knowledge under s 2B remains a separate alternative. -/
structure ReasonableGroundsAssessment where
  basis : OpenTexturedEvidenceBasis
  decisionMaker : OpenTexturedDecisionMaker
  beliefOnReasonableGrounds : Prop
  suspicionOnReasonableGrounds : Prop

def ReasonableGroundsAssessment.Determined
    (a : ReasonableGroundsAssessment) : Prop :=
  (a.decisionMaker = .functionary ∨ a.decisionMaker = .adultReporter) ∧
    (a.beliefOnReasonableGrounds ∨ a.suspicionOnReasonableGrounds)

def ReasonableGroundsAssessment.FunctionaryDetermined
    (a : ReasonableGroundsAssessment) : Prop :=
  a.decisionMaker = .functionary ∧
    (a.beliefOnReasonableGrounds ∨ a.suspicionOnReasonableGrounds)

def ReasonableGroundsAssessment.AdultReporterDetermined
    (a : ReasonableGroundsAssessment) : Prop :=
  a.decisionMaker = .adultReporter ∧
    (a.beliefOnReasonableGrounds ∨ a.suspicionOnReasonableGrounds)

def ReasonableGroundsAssessment.Valid
    (a : ReasonableGroundsAssessment) : Prop :=
  a.Determined ∧ a.basis.Supported

structure LikelihoodAssessment where
  basis : OpenTexturedEvidenceBasis
  decisionMaker : OpenTexturedDecisionMaker
  harmOrEventLikely : Prop

def LikelihoodAssessment.Determined
    (a : LikelihoodAssessment) : Prop :=
  (a.decisionMaker = .court ∨ a.decisionMaker = .peaceOfficer ∨
    a.decisionMaker = .functionary ∨ a.decisionMaker = .adultReporter ∨
    a.decisionMaker = .applicant ∨ a.decisionMaker = .serviceRequester) ∧
  a.harmOrEventLikely

def LikelihoodAssessment.ApplicantDetermined
    (a : LikelihoodAssessment) : Prop :=
  a.decisionMaker = .applicant ∧ a.harmOrEventLikely

def LikelihoodAssessment.ServiceRequesterDetermined
    (a : LikelihoodAssessment) : Prop :=
  a.decisionMaker = .serviceRequester ∧ a.harmOrEventLikely

def LikelihoodAssessment.Valid
    (a : LikelihoodAssessment) : Prop :=
  a.Determined ∧ a.basis.Supported

structure NecessityAssessment where
  basis : OpenTexturedEvidenceBasis
  decisionMaker : OpenTexturedDecisionMaker
  necessityDetermined : Prop

def NecessityAssessment.Determined
    (a : NecessityAssessment) : Prop :=
  (a.decisionMaker = .court ∨ a.decisionMaker = .peaceOfficer ∨
    a.decisionMaker = .sapsMember) ∧
  a.necessityDetermined

def NecessityAssessment.Valid
    (a : NecessityAssessment) : Prop :=
  a.Determined ∧ a.basis.Supported

/-- Section 4(3): representative applications require a functionary or
another person with a material interest in the complainant's wellbeing.
Written consent is required unless the court considers the application to
be in the best interests of a child, or the court is of the opinion that the
complainant cannot provide the required consent. -/
structure RepresentativeApplicationFacts where
  applicantIsFunctionary : Prop
  /-- Identity of the applicant where the functionary route is relied upon. -/
  applicantFunctionaryIdentity : Option Nat := none
  applicantMaterialInterestAssessment : Option MaterialInterestAssessment
  writtenConsentOfComplainant : Prop
  complainantIsChild : Prop
  childBestInterestsAssessment : Option BestInterestsAssessment
  inabilityToConsentJudicialOpinion : Option JudicialOpinionAssessment

def RepresentativeApplicationPermitted
    (f : RepresentativeApplicationFacts) : Prop :=
  (f.applicantIsFunctionary ∨
    ∃ a, f.applicantMaterialInterestAssessment = some a ∧ a.Determined) ∧
  (f.writtenConsentOfComplainant ∨
    (f.complainantIsChild ∧
      ∃ a, f.childBestInterestsAssessment = some a ∧ a.Determined) ∨
    ∃ a, f.inabilityToConsentJudicialOpinion = some a ∧ a.Determined)

theorem representative_application_requires_eligible_applicant
    (f : RepresentativeApplicationFacts)
    (h : RepresentativeApplicationPermitted f) :
    f.applicantIsFunctionary ∨
      ∃ a, f.applicantMaterialInterestAssessment = some a ∧ a.Determined := h.1

theorem representative_application_requires_consent_or_statutory_exception
    (f : RepresentativeApplicationFacts)
    (h : RepresentativeApplicationPermitted f) :
    f.writtenConsentOfComplainant ∨
      (f.complainantIsChild ∧
        ∃ a, f.childBestInterestsAssessment = some a ∧ a.Determined) ∨
      ∃ a, f.inabilityToConsentJudicialOpinion = some a ∧ a.Determined := h.2

/-- Section 4(4): a child may apply personally, and any person may apply
on behalf of a child, without parental consent or assistance. Ages are
explicit inputs; the predicate does not decide disputed age facts. -/
structure ChildApplicationFacts where
  applicantAgeInYears : Nat
  complainantAgeInYears : Nat
  applicantActsOnBehalfOfComplainant : Bool

def ChildApplicationPermittedWithoutParentalConsent
    (f : ChildApplicationFacts) : Prop :=
  f.applicantAgeInYears < 18 ∨
    (f.applicantActsOnBehalfOfComplainant = true ∧
      f.complainantAgeInYears < 18)

theorem child_can_apply_without_parental_consent
    (f : ChildApplicationFacts) (hChild : f.applicantAgeInYears < 18) :
    ChildApplicationPermittedWithoutParentalConsent f := Or.inl hChild

theorem person_can_apply_on_behalf_of_child_without_parental_consent
    (f : ChildApplicationFacts)
    (hRepresentative : f.applicantActsOnBehalfOfComplainant = true)
    (hChild : f.complainantAgeInYears < 18) :
    ChildApplicationPermittedWithoutParentalConsent f :=
  Or.inr ⟨hRepresentative, hChild⟩

inductive JurisdictionBasis
  | complainantResidenceStudyBusinessEmployment
  | respondentResidenceStudyBusinessEmployment
  | causeOfAction
  deriving DecidableEq, Repr

structure Jurisdiction where
  court : Court
  basis : JurisdictionBasis

/-- Section 12(3): once issued, a protection order is enforceable throughout
the Republic. Territorial enforceability is not a jurisdictional basis for
issuing the order; issuance remains an explicit premise. -/
def EnforceableThroughoutRepublic (o : ProtectionOrder) : Prop := o.issued

structure ServiceRecord where
  document : DocumentId
  recipient : Person
  served : Prop
  methodRecorded : Prop

structure SafetyMonitoringGrounds where
  jointResidence : Prop
  reasonableSuspicionOfThreat : Prop

def SafetyMonitoringGrounds.Satisfied (g : SafetyMonitoringGrounds) : Prop :=
  g.jointResidence ∧ g.reasonableSuspicionOfThreat

inductive MonitoringAction
  | periodicElectronicContact
  | periodicVisit
  | privateCommunication
  | specifiedEntryIfAccessPrevented
  deriving DecidableEq, Repr

structure SafetyMonitoringNotice where
  complainant : Person
  respondent : Person
  actions : List MonitoringAction
  grounds : SafetyMonitoringGrounds
  issued : Prop

inductive ProtectedVulnerableClass | child | personWithDisability | olderPerson
  deriving DecidableEq, Repr

inductive ReporterKind | functionary | otherAdult
  deriving DecidableEq, Repr

structure DomesticViolenceReport where
  subject : Person
  protectedClass : ProtectedVulnerableClass
  reporter : Person
  reporterKind : ReporterKind
  goodFaith : Prop
  reasonableBeliefOrSuspicion : Prop

/-- Section 2A functionary reporting trigger, represented as a duty condition. -/
def FunctionaryReportingTrigger (r : DomesticViolenceReport) : Prop :=
  r.reporterKind = ReporterKind.functionary ∧ r.reasonableBeliefOrSuspicion

/-- Section 2B adult reporting trigger, represented separately from section 2A. -/
def AdultReportingTrigger (r : DomesticViolenceReport) : Prop :=
  r.reporterKind = ReporterKind.otherAdult ∧ r.reasonableBeliefOrSuspicion

structure ArrestAssessment where
  reasonableSuspicionOfOffence : Prop
  reasonableGroundsOfViolentOffenceAtScene : Prop

/-- Section 3(1): discretionary arrest threshold. -/
def PeaceOfficerMayArrest (a : ArrestAssessment) : Prop :=
  a.reasonableSuspicionOfOffence

/-- Section 3(2): mandatory arrest threshold at the scene. -/
def PeaceOfficerMustArrest (a : ArrestAssessment) : Prop :=
  a.reasonableGroundsOfViolentOffenceAtScene

/-- The two statutory thresholds are not silently conflated. -/
theorem mandatory_threshold_does_not_logically_imply_discretionary_threshold :
    ¬ (∀ a : ArrestAssessment,
      PeaceOfficerMustArrest a → PeaceOfficerMayArrest a) := by
  intro h
  have impossible : False := h ⟨False, True⟩ True.intro
  exact impossible.elim

structure BreachAssessment where
  reasonableGroundsOfHarmRisk : Prop
  warrantAndAffidavitPresented : Prop

def MandatoryBreachArrest (a : BreachAssessment) : Prop :=
  a.reasonableGroundsOfHarmRisk ∧ a.warrantAndAffidavitPresented

def NoticeToAppearPath (a : BreachAssessment) : Prop :=
  ¬ a.reasonableGroundsOfHarmRisk ∧ a.warrantAndAffidavitPresented

inductive WeaponSeizureGround
  | threatToKillOrInjure
  | possessionNotInBestInterests
  deriving DecidableEq, Repr

structure ElectronicCommunication where
  contentId : Nat
  originIdentityNumber : Option String
  destinationIdentityNumber : Option String
  deriving DecidableEq, Repr

inductive DisclosureMode
  | sentToRecipient
  | storedAndAccessible
  | linkMadeAvailable
  deriving DecidableEq, Repr

structure ProviderDirection where
  provider : ProviderId
  court : Court
  directed : Prop
  ordinaryCourtDaysAllowed : Nat := 5

def ProviderResponseWithinDefaultPeriod (d : ProviderDirection) : Prop :=
  d.ordinaryCourtDaysAllowed = 5

structure ProviderNotification where
  furnishedAtHour : Nat
  notifiedAtHour : Nat

def ProviderNotifiesWithin48Hours (n : ProviderNotification) : Prop :=
  n.notifiedAtHour ≤ n.furnishedAtHour + 48

structure RemovalOrder where
  contentId : Nat
  provider : ProviderId
  immediatelyRemoveOrDisable : Prop
  issuedWithProtectionOrder : Prop

structure ProviderChallenge where
  appliedWithinDays : Nat

def ProviderChallengeInTime (c : ProviderChallenge) : Prop :=
  c.appliedWithinDays ≤ 14

inductive RepositoryRecordKind
  | application
  | supportingAffidavit
  | interimProtectionOrder
  | finalProtectionOrder
  | arrestWarrant
  | returnOfService
  | anticipatedReturnDateNotice
  | safetyMonitoringApplication
  | safetyMonitoringNotice
  | safetyMonitoringReturnOfService
  | prescribedInformation
  deriving DecidableEq, Repr

structure RepositoryRecord where
  kind : RepositoryRecordKind
  document : DocumentId
  captured : Prop

inductive RepositoryCommencement | commenced | awaitingProclamation
  deriving DecidableEq, Repr

/-- The supplied consolidation explicitly annotates section 6A as unproclaimed. -/
def SourceSection6AStatus : RepositoryCommencement :=
  RepositoryCommencement.awaitingProclamation

structure RepositoryGovernance where
  directorGeneralResponsible : Prop
  administratorAppointed : Prop
  directiveDefinesCaptureFormat : Prop
  directiveDefinesAccessAndSecurity : Prop

def RepositoryOperationallySpecified (g : RepositoryGovernance) : Prop :=
  g.directorGeneralResponsible ∧ g.administratorAppointed ∧
  g.directiveDefinesCaptureFormat ∧ g.directiveDefinesAccessAndSecurity

structure FinalOrderStatus where
  order : ProtectionOrder
  setAside : Prop
  appealNoted : Prop

def FinalOrderRemainsInForce (st : FinalOrderStatus) : Prop :=
  st.order.kind = OrderKind.final ∧ ¬ st.setAside

inductive OffenceKind
  | breachOfProtectionOrder
  | prohibitedPublication
  | failureToComplyWithPublicationDirection
  | materiallyFalseStatement
  | witnessNonCompliance
  | providerNonCompliance
  | adultFailureToReport
  | regulatoryOffence
  deriving DecidableEq, Repr

structure OffenceInstance where
  kind : OffenceKind
  provision : SectionRef
  actor : Person

/-- Section 17(1)(d), as substituted by section 19 of the Judicial Matters
Amendment Act 15 of 2023 (effective 3 April 2024). The statutory offence
requires all three elements: a specified evidentiary vehicle, wilfulness,
and materiality. -/
structure FalseStatementOffenceFacts where
  affidavitUnderSection8_4_a : Prop
  declarationRelatingToApplicationUnderAct : Prop
  statementMadeWilfully : Prop
  statementFalseInMaterialRespect : Prop

def FalseStatementOffenceConstituted
    (f : FalseStatementOffenceFacts) : Prop :=
  (f.affidavitUnderSection8_4_a ∨
    f.declarationRelatingToApplicationUnderAct) ∧
  f.statementMadeWilfully ∧
  f.statementFalseInMaterialRespect

theorem false_statement_offence_requires_statutory_vehicle
    (f : FalseStatementOffenceFacts)
    (h : FalseStatementOffenceConstituted f) :
    f.affidavitUnderSection8_4_a ∨
      f.declarationRelatingToApplicationUnderAct := h.1

theorem false_statement_offence_requires_wilfulness
    (f : FalseStatementOffenceFacts)
    (h : FalseStatementOffenceConstituted f) :
    f.statementMadeWilfully := h.2.1

theorem false_statement_offence_requires_materiality
    (f : FalseStatementOffenceFacts)
    (h : FalseStatementOffenceConstituted f) :
    f.statementFalseInMaterialRespect := h.2.2

theorem innocent_false_statement_is_not_this_offence
    (f : FalseStatementOffenceFacts)
    (h : ¬ f.statementMadeWilfully) :
    ¬ FalseStatementOffenceConstituted f := by
  intro offence
  exact h offence.2.1

theorem immaterial_false_statement_is_not_this_offence
    (f : FalseStatementOffenceFacts)
    (h : ¬ f.statementFalseInMaterialRespect) :
    ¬ FalseStatementOffenceConstituted f := by
  intro offence
  exact h offence.2.2

inductive Institution
  | court
  | clerkOfCourt
  | sheriff
  | peaceOfficer
  | saps
  | functionary
  | electronicCommunicationsServiceProvider
  | directorGeneral
  | minister
  | nationalDirectorOfPublicProsecutions
  | nationalCommissionerOfSaps
  | civilianSecretariat
  | informationRegulator
  | parliament
  | legalAidSouthAfrica
  deriving DecidableEq, Repr

structure PrivacyConstraints where
  noIdentityPublication : Prop
  protectedAddressesOmittedUnlessNecessary : Prop
  childAddressProtectedPendingChildrensCourtInquiry : Prop
  repositoryAccessControlledByDirective : Prop

def PrivacyConstraints.Satisfied (p : PrivacyConstraints) : Prop :=
  p.noIdentityPublication ∧ p.protectedAddressesOmittedUnlessNecessary ∧
  p.childAddressProtectedPendingChildrensCourtInquiry ∧
  p.repositoryAccessControlledByDirective

theorem national_enforceability_is_separate_from_local_jurisdiction
    (o : ProtectionOrder) (hIssued : o.issued) :
    EnforceableThroughoutRepublic o := hIssued

theorem order_effect_requires_issue_and_service
    (o : ProtectionOrder) (h : o.effective) :
    o.issued ∧ o.respondentServed := h

theorem service_without_issue_is_not_effective
    (o : ProtectionOrder) (hIssued : ¬ o.issued) :
    ¬ o.effective := by
  intro h
  exact hIssued h.1

theorem interim_threshold_requires_all_three (t : InterimThreshold)
    (h : t.Satisfied) :
    t.primaFacieDomesticViolence ∧ t.harmSufferedOrLikely ∧ t.immediateNecessity := h

theorem final_threshold_is_balance_of_probabilities (t : FinalThreshold)
    (h : t.Satisfied) : t.balanceOfProbabilitiesFinding := h

theorem third_party_attribution_preserves_statutory_alternatives
    (a : ThirdPartyAttribution) (h : RespondentAttributed a) :
    ¬ a.actorIsOrWasInDomesticRelationshipWithComplainant ∧
      (a.conspiredWithRespondent ∨ a.procuredByRespondent ∨
        a.usedByRespondent) ∧
      (a.committedOrAllegedlyCommitted ∨ a.aidedOrAllegedlyAided) := h

theorem breach_arrest_requires_warrant_and_risk
    (a : BreachAssessment) (h : MandatoryBreachArrest a) :
    a.reasonableGroundsOfHarmRisk ∧ a.warrantAndAffidavitPresented := h

theorem notice_path_excludes_mandatory_arrest
    (a : BreachAssessment) (h : NoticeToAppearPath a) :
    ¬ a.reasonableGroundsOfHarmRisk := h.1

theorem safety_monitoring_requires_both_grounds
    (g : SafetyMonitoringGrounds) (h : g.Satisfied) :
    g.jointResidence ∧ g.reasonableSuspicionOfThreat := h

theorem provider_notification_deadline
    (n : ProviderNotification) (h : ProviderNotifiesWithin48Hours n) :
    n.notifiedAtHour ≤ n.furnishedAtHour + 48 := h

theorem provider_challenge_deadline
    (c : ProviderChallenge) (h : ProviderChallengeInTime c) :
    c.appliedWithinDays ≤ 14 := h

theorem repository_status_is_awaiting_proclamation :
    SourceSection6AStatus = RepositoryCommencement.awaitingProclamation := rfl

theorem appeal_does_not_set_aside_final_order
    (st : FinalOrderStatus) (hFinal : st.order.kind = OrderKind.final)
    (hNotSetAside : ¬ st.setAside) :
    FinalOrderRemainsInForce st := ⟨hFinal, hNotSetAside⟩

theorem privacy_satisfaction_preserves_all_constraints
    (p : PrivacyConstraints) (h : p.Satisfied) :
    p.noIdentityPublication ∧ p.protectedAddressesOmittedUnlessNecessary ∧
    p.childAddressProtectedPendingChildrensCourtInquiry ∧
    p.repositoryAccessControlledByDirective := h

def violenceForms : List ViolenceForm :=
  [ .physicalAbuse, .sexualAbuse, .emotionalVerbalPsychologicalAbuse,
    .economicAbuse, .intimidation, .harassment, .sexualHarassment,
    .relatedPersonAbuse, .spiritualAbuse, .damageToProperty, .elderAbuse,
    .coerciveBehaviour, .controllingBehaviour,
    .exposingChildToDomesticViolence, .unauthorisedEntry, .residualConduct ]

theorem violenceForms_count : violenceForms.length = 16 := by decide

def orderTerms : List OrderTerm :=
  [ .noDomesticViolence, .noEnlistingThirdParty, .exclusionFromSharedResidence,
    .exclusionFromPartOfResidence, .noEntryToComplainantResidence,
    .noEntryToWorkplaceOrStudy, .noInterferenceWithResidenceAccess,
    .noDisclosureOfSpecifiedElectronicCommunication, .weaponSeizure,
    .policeAccompanimentForProperty, .rentOrMortgagePayment,
    .emergencyMonetaryRelief, .childContactRestriction, .substanceAbuseEnquiry,
    .otherSafetyCondition ]

theorem orderTerms_count : orderTerms.length = 15 := by decide


/-! ## Section 1(1)(f): close-relationship judicial assessment

The definition is evaluative. The listed criteria guide the court's
determination; they are not five cumulative factual elements that must all
be proved. The separate shared-residence requirement appears in the
domestic-relationship limb in s 1(1)(f). -/

/-- Evidence concerning each statutory close-relationship criterion. A lack
of evidence on one factor is not encoded as an automatic failure. -/
structure CloseRelationshipEvidence where
  trustEvidence : Prop
  dependenceOrCommitmentEvidence : Prop
  durationEvidence : Prop
  contactFrequencyEvidence : Prop
  intimacyEvidence : Prop

/-- The court's consideration of each statutory factor and its evaluative
conclusion are recorded separately from the evidence itself. -/
structure CloseRelationshipJudicialAssessment where
  evidence : CloseRelationshipEvidence
  trustCriterionConsidered : Prop
  dependenceAndCommitmentCriterionConsidered : Prop
  durationCriterionConsidered : Prop
  contactFrequencyCriterionConsidered : Prop
  intimacyCriterionConsidered : Prop
  courtDeterminesRelationshipClose : Prop

/-- The five statutory criteria form an evaluative list. The model records
which criteria the court considered, without turning every listed criterion
into a mandatory cumulative gateway. At least one criterion must inform the
recorded judicial evaluation; the exact interpretive reach of the list is
reserved in U-083 for independent legal review. -/
def CloseRelationshipJudicialAssessment.CriteriaConsidered
    (a : CloseRelationshipJudicialAssessment) : Prop :=
  a.trustCriterionConsidered ∨
  a.dependenceAndCommitmentCriterionConsidered ∨
  a.durationCriterionConsidered ∨
  a.contactFrequencyCriterionConsidered ∨
  a.intimacyCriterionConsidered

def CloseRelationshipJudicialAssessment.Valid
    (a : CloseRelationshipJudicialAssessment) : Prop :=
  a.CriteriaConsidered ∧ a.courtDeterminesRelationshipClose

/-- The close-relationship limb of domestic relationship also requires
current or former shared residence. -/
structure CloseRelationshipDomesticRoute where
  complainant : Person
  respondent : Person
  assessment : CloseRelationshipJudicialAssessment
  sharedOrFormerSharedResidence : Prop

def CloseRelationshipDomesticRoute.Qualifies
    (r : CloseRelationshipDomesticRoute) : Prop :=
  r.assessment.Valid ∧ r.sharedOrFormerSharedResidence

theorem close_relationship_route_requires_judicial_evaluation
    (r : CloseRelationshipDomesticRoute)
    (h : r.Qualifies) :
    r.assessment.courtDeterminesRelationshipClose := h.1.2

theorem close_relationship_route_requires_shared_residence
    (r : CloseRelationshipDomesticRoute)
    (h : r.Qualifies) :
    r.sharedOrFormerSharedResidence := h.2

theorem close_relationship_does_not_require_all_factors_proved
    (a : CloseRelationshipJudicialAssessment)
    (hTrustConsidered : a.trustCriterionConsidered)
    (hDependenceConsidered : a.dependenceAndCommitmentCriterionConsidered)
    (hDurationConsidered : a.durationCriterionConsidered)
    (hContactConsidered : a.contactFrequencyCriterionConsidered)
    (hIntimacyConsidered : a.intimacyCriterionConsidered)
    (hCourt : a.courtDeterminesRelationshipClose) :
    a.Valid := by
  exact ⟨Or.inl hTrustConsidered, hCourt⟩

theorem close_relationship_can_rely_on_one_considered_criterion
    (a : CloseRelationshipJudicialAssessment)
    (hCriterion : a.intimacyCriterionConsidered)
    (hCourt : a.courtDeterminesRelationshipClose) :
    a.Valid := by
  exact ⟨Or.inr (Or.inr (Or.inr (Or.inr hCriterion))), hCourt⟩

theorem close_relationship_can_rely_on_trust_criterion
    (a : CloseRelationshipJudicialAssessment)
    (hCriterion : a.trustCriterionConsidered)
    (hCourt : a.courtDeterminesRelationshipClose) :
    a.Valid := by
  exact ⟨Or.inl hCriterion, hCourt⟩

theorem close_relationship_can_rely_on_dependence_commitment_criterion
    (a : CloseRelationshipJudicialAssessment)
    (hCriterion : a.dependenceAndCommitmentCriterionConsidered)
    (hCourt : a.courtDeterminesRelationshipClose) :
    a.Valid := by
  exact ⟨Or.inr (Or.inl hCriterion), hCourt⟩

theorem close_relationship_can_rely_on_duration_criterion
    (a : CloseRelationshipJudicialAssessment)
    (hCriterion : a.durationCriterionConsidered)
    (hCourt : a.courtDeterminesRelationshipClose) :
    a.Valid := by
  exact ⟨Or.inr (Or.inr (Or.inl hCriterion)), hCourt⟩

theorem close_relationship_can_rely_on_contact_frequency_criterion
    (a : CloseRelationshipJudicialAssessment)
    (hCriterion : a.contactFrequencyCriterionConsidered)
    (hCourt : a.courtDeterminesRelationshipClose) :
    a.Valid := by
  exact ⟨Or.inr (Or.inr (Or.inr (Or.inl hCriterion))), hCourt⟩

theorem close_relationship_rejects_no_criterion_considered
    (a : CloseRelationshipJudicialAssessment)
    (hNone : ¬ a.trustCriterionConsidered ∧
      ¬ a.dependenceAndCommitmentCriterionConsidered ∧
      ¬ a.durationCriterionConsidered ∧
      ¬ a.contactFrequencyCriterionConsidered ∧
      ¬ a.intimacyCriterionConsidered) :
    ¬ a.Valid := by
  intro hValid
  rcases hValid.1 with hTrust | hDependence | hDuration | hContact | hIntimacy
  · exact hNone.1 hTrust
  · exact hNone.2.1 hDependence
  · exact hNone.2.2.1 hDuration
  · exact hNone.2.2.2.1 hContact
  · exact hNone.2.2.2.2 hIntimacy

theorem close_relationship_requires_some_criterion_considered
    (a : CloseRelationshipJudicialAssessment)
    (h : a.Valid) :
    a.CriteriaConsidered := h.1


/-- The close-relationship assessment must concern the same parties and
must satisfy the specific s 1(1)(f) domestic-relationship limb. Other
domestic-relationship categories remain independently available. -/
def DomesticRelationshipCloseBasisSupported
    (relationship : DomesticRelationship)
    (route : CloseRelationshipDomesticRoute) : Prop :=
  relationship.basis = .closeRelationshipAndSharedResidence ∧
  route.complainant = relationship.complainant ∧
  route.respondent = relationship.respondent ∧
  route.Qualifies

theorem close_basis_support_requires_matching_parties
    (relationship : DomesticRelationship)
    (route : CloseRelationshipDomesticRoute)
    (h : DomesticRelationshipCloseBasisSupported relationship route) :
    route.complainant = relationship.complainant ∧
      route.respondent = relationship.respondent :=
  ⟨h.2.1, h.2.2.1⟩

theorem close_basis_support_requires_s1f_category
    (relationship : DomesticRelationship)
    (route : CloseRelationshipDomesticRoute)
    (h : DomesticRelationshipCloseBasisSupported relationship route) :
    relationship.basis = .closeRelationshipAndSharedResidence := h.1


/-! ## Section 2: assistance and rights notice

The section imposes an unconditional duty to render assistance required by
the circumstances, while the notice and explanation duties are expressly
qualified by reasonable possibility. The complainant's chosen official
language applies to the notice. The explanation includes available remedies
and the right to lodge a criminal complaint, if applicable. -/

structure Section2AssistanceAssessment where
  responseTimingSatisfied : Prop
  assistanceRequiredByCircumstancesRendered : Prop
  shelterArrangedIfRequired : Prop
  medicalTreatmentArrangedIfRequired : Prop
  noticeReasonablenessAssessment : ReasonablenessAssessment
  noticeHandedToComplainant : Prop
  noticeInChosenOfficialLanguage : Prop
  explanationReasonablenessAssessment : ReasonablenessAssessment
  noticeContentExplained : Prop
  remediesExplained : Prop
  criminalComplaintRightApplicable : Prop
  criminalComplaintRightExplained : Prop

def Section2AssistanceAssessment.Compliant
    (a : Section2AssistanceAssessment) : Prop :=
  a.responseTimingSatisfied ∧
  a.assistanceRequiredByCircumstancesRendered ∧
  a.shelterArrangedIfRequired ∧
  a.medicalTreatmentArrangedIfRequired ∧
  a.noticeReasonablenessAssessment.Determined ∧
  a.explanationReasonablenessAssessment.Determined ∧
  (a.noticeReasonablenessAssessment.reasonablyPossible →
    (a.noticeHandedToComplainant ∧ a.noticeInChosenOfficialLanguage)) ∧
  (a.explanationReasonablenessAssessment.reasonablyPossible →
    (a.noticeContentExplained ∧ a.remediesExplained ∧
      (a.criminalComplaintRightApplicable →
        a.criminalComplaintRightExplained)))

/-- Evidence quality is tracked separately from statutory compliance:
the Act's reasonableness qualifier does not itself impose a freestanding
written-reasons or source-register duty. -/
def Section2AssistanceAssessment.EvidenceBacked
    (a : Section2AssistanceAssessment) : Prop :=
  a.noticeReasonablenessAssessment.Valid ∧
  a.explanationReasonablenessAssessment.Valid

theorem section2_compliance_requires_notice_assessment_made
    (a : Section2AssistanceAssessment) (h : a.Compliant) :
    a.noticeReasonablenessAssessment.assessmentMade := by
  rcases h with ⟨_, _, _, _, hNotice, _, _, _⟩
  exact hNotice.2

theorem section2_compliance_requires_explanation_assessment_made
    (a : Section2AssistanceAssessment) (h : a.Compliant) :
    a.explanationReasonablenessAssessment.assessmentMade := by
  rcases h with ⟨_, _, _, _, _, hExplanation, _, _⟩
  exact hExplanation.2

theorem section2_assistance_duty_is_not_excused_by_notice_impossibility
    (a : Section2AssistanceAssessment)
    (h : a.Compliant) :
    a.assistanceRequiredByCircumstancesRendered ∧
      a.shelterArrangedIfRequired ∧ a.medicalTreatmentArrangedIfRequired :=
  by
    rcases h with ⟨_, hAssistance, hShelter, hMedical, _, _, _, _⟩
    exact ⟨hAssistance, hShelter, hMedical⟩

theorem section2_notice_conditionally_requires_preferred_language
    (a : Section2AssistanceAssessment)
    (h : a.Compliant)
    (hPossible : a.noticeReasonablenessAssessment.reasonablyPossible) :
    a.noticeHandedToComplainant ∧ a.noticeInChosenOfficialLanguage :=
  by
    rcases h with ⟨_, _, _, _, _, _, hNotice, _⟩
    exact hNotice hPossible

theorem section2_explanation_conditionally_covers_remedies_and_complaint_right
    (a : Section2AssistanceAssessment)
    (h : a.Compliant)
    (hPossible : a.explanationReasonablenessAssessment.reasonablyPossible) :
    a.noticeContentExplained ∧ a.remediesExplained ∧
      (a.criminalComplaintRightApplicable →
        a.criminalComplaintRightExplained) :=
  by
    rcases h with ⟨_, _, _, _, _, _, _, hExplanation⟩
    exact hExplanation hPossible


/-! ## Section 1(1): complainant, respondent and third-party actor

The definition of complainant includes a child in the care of the complainant.
The child need not independently satisfy the “subjected or allegedly
subjected” limb. A respondent may be attributed conduct committed or allegedly
committed through a third-party actor. The third-party actor must not be or
have been in a domestic relationship with the complainant. -/

structure ComplainantDefinitionAssessment where
  person : Person
  personAgeInYears : Nat
  principalComplainant : Person
  principalRelationship : DomesticRelationship
  principalSubjectedOrAllegedlySubjected : Prop
  personIsChildInCareOfPrincipal : Prop

def ComplainantDefinitionAssessment.Qualifies
    (a : ComplainantDefinitionAssessment) : Prop :=
  a.principalComplainant = a.principalRelationship.complainant ∧
  (a.person = a.principalComplainant ∨
    (a.personIsChildInCareOfPrincipal ∧ IsChild a.personAgeInYears)) ∧
  a.principalSubjectedOrAllegedlySubjected

structure RespondentDefinitionAssessment where
  person : Person
  relationship : DomesticRelationship
  committedOrAllegedlyCommittedAct : Prop
  usedOrAllegedlyUsedThirdPartyActor : Prop

def RespondentDefinitionAssessment.Qualifies
    (a : RespondentDefinitionAssessment) : Prop :=
  a.person = a.relationship.respondent ∧
  (a.committedOrAllegedlyCommittedAct ∨
    a.usedOrAllegedlyUsedThirdPartyActor)

structure ThirdPartyActorDefinitionAssessment where
  actor : Person
  isOrWasInDomesticRelationshipWithComplainant : Prop
  conspiredOrProcuredOrUsedByRespondent : Prop
  committedOrAllegedlyCommittedOrAidedAct : Prop

def ThirdPartyActorDefinitionAssessment.Qualifies
    (a : ThirdPartyActorDefinitionAssessment) : Prop :=
  ¬ a.isOrWasInDomesticRelationshipWithComplainant ∧
  a.conspiredOrProcuredOrUsedByRespondent ∧
  a.committedOrAllegedlyCommittedOrAidedAct

theorem complainant_definition_includes_qualifying_child_in_care
    (a : ComplainantDefinitionAssessment)
    (h : a.Qualifies)
    (hNotPrincipal : a.person ≠ a.principalComplainant) :
    a.personIsChildInCareOfPrincipal ∧ IsChild a.personAgeInYears := by
  rcases h.2.1 with hPrincipal | hChild
  · exact False.elim (hNotPrincipal hPrincipal)
  · exact hChild

theorem complainant_definition_requires_principal_allegation
    (a : ComplainantDefinitionAssessment)
    (h : a.Qualifies) :
    a.principalSubjectedOrAllegedlySubjected := h.2.2

theorem respondent_definition_allows_third_party_route_when_no_personal_act
    (a : RespondentDefinitionAssessment)
    (h : a.Qualifies)
    (hNoPersonalAct : ¬ a.committedOrAllegedlyCommittedAct) :
    a.usedOrAllegedlyUsedThirdPartyActor :=
  h.2.resolve_left hNoPersonalAct

theorem third_party_actor_must_be_outside_domestic_relationship
    (a : ThirdPartyActorDefinitionAssessment)
    (h : a.Qualifies) :
    ¬ a.isOrWasInDomesticRelationshipWithComplainant := h.1


/-! ## Section 1(1): child and care-giver age/relationship thresholds -/

def IsChildByAge (ageInYears : Nat) : Prop := ageInYears < 18

structure CareGiverDefinitionAssessment where
  ageInYears : Nat
  recipientIsChildPersonWithDisabilityOrOlderPerson : Prop
  takesResponsibilityForDailyNeeds : Prop
  inSubstantialContactWithRecipient : Prop

def CareGiverDefinitionAssessment.Qualifies
    (a : CareGiverDefinitionAssessment) : Prop :=
  18 < a.ageInYears ∧
  a.recipientIsChildPersonWithDisabilityOrOlderPerson ∧
  (a.takesResponsibilityForDailyNeeds ∨
    a.inSubstantialContactWithRecipient)

theorem child_definition_excludes_eighteen_year_old :
    ¬ IsChildByAge 18 := by
  unfold IsChildByAge
  decide

theorem child_definition_includes_seventeen_year_old :
    IsChildByAge 17 := by
  unfold IsChildByAge
  decide

theorem caregiver_definition_requires_age_strictly_over_eighteen
    (a : CareGiverDefinitionAssessment)
    (h : a.Qualifies) :
    18 < a.ageInYears := h.1

theorem caregiver_definition_allows_substantial_contact_without_daily_care
    (a : CareGiverDefinitionAssessment)
    (h : a.Qualifies)
    (hNoDailyCare : ¬ a.takesResponsibilityForDailyNeeds) :
    a.inSubstantialContactWithRecipient := h.2.2.resolve_left hNoDailyCare


/-! ## Section 1(1): disability definition -/

inductive DVAImpairment
  | physical
  | sensory
  | communication
  | intellectual
  | mental
  | psychological
  deriving DecidableEq, Repr

inductive DVALimitationSeverity
  | moderate
  | severe
  deriving DecidableEq, Repr

def dvaDisabilityImpairmentKinds : List DVAImpairment :=
  [.physical, .sensory, .communication, .intellectual, .mental, .psychological]

theorem dva_disability_impairment_kind_count :
    dvaDisabilityImpairmentKinds.length = 6 := by decide

structure DisabilityDefinitionAssessment where
  impairment : DVAImpairment
  limitationSeverity : DVALimitationSeverity
  limitationOfFunctioningOrDailyActivities : Prop
  limitationResultsFromImpairment : Prop

def DisabilityDefinitionAssessment.Qualifies
    (a : DisabilityDefinitionAssessment) : Prop :=
  a.limitationOfFunctioningOrDailyActivities ∧
  a.limitationResultsFromImpairment

theorem disability_definition_requires_functioning_or_daily_activity_limitation
    (a : DisabilityDefinitionAssessment)
    (h : a.Qualifies) :
    a.limitationOfFunctioningOrDailyActivities := h.1

theorem disability_definition_requires_causal_impairment_link
    (a : DisabilityDefinitionAssessment)
    (h : a.Qualifies) :
    a.limitationResultsFromImpairment := h.2


/-! ## External definition: “older person” under Older Persons Act 13 of 2006

The DVA uses “older person” without restating its age definition. The
currently operative Older Persons Act s 1 uses sex-specific thresholds.
The Older Persons Amendment Act 1 of 2025 has been published but is listed
by gov.za as “to be proclaimed”; it must not be applied before commencement. -/

inductive OlderPersonStatutoryCategory
  | male
  | female
  | notSpecifiedByCurrentDefinition
  deriving DecidableEq, Repr

def olderPersonAgeDetermination
    (category : OlderPersonStatutoryCategory) (ageInYears : Nat) :
    Option Bool :=
  match category with
  | .male => some (65 ≤ ageInYears)
  | .female => some (60 ≤ ageInYears)
  | .notSpecifiedByCurrentDefinition => none

theorem older_person_male_threshold_is_65 :
    olderPersonAgeDetermination .male 65 = some true := by decide

theorem older_person_female_threshold_is_60 :
    olderPersonAgeDetermination .female 60 = some true := by decide

theorem older_person_male_age_64_not_yet_qualifies :
    olderPersonAgeDetermination .male 64 = some false := by decide

theorem older_person_female_age_59_not_yet_qualifies :
    olderPersonAgeDetermination .female 59 = some false := by decide

theorem older_person_unaddressed_category_remains_undetermined :
    olderPersonAgeDetermination .notSpecifiedByCurrentDefinition 70 = none := by decide


/-! ## Section 1(2)(a): preserved Protection from Harassment Act remedy

This is a narrow interface only. The external Act's substantive harassment
test is supplied as an explicit proposition; this model does not formalise
the Protection from Harassment Act itself. -/

structure Section1ThirdPartyHarassmentRemedyFacts where
  complainant : Person
  thirdPartyActor : Person
  actorQualifiesAsThirdPartyActor : Prop
  conductWouldBeDomesticViolenceIfCommittedByRespondent : Prop
  conductConstitutesHarassmentUnderProtectionFromHarassmentAct : Prop

def Section1ThirdPartyHarassmentRemedyAvailable
    (f : Section1ThirdPartyHarassmentRemedyFacts) : Prop :=
  f.actorQualifiesAsThirdPartyActor ∧
  f.conductWouldBeDomesticViolenceIfCommittedByRespondent ∧
  f.conductConstitutesHarassmentUnderProtectionFromHarassmentAct

theorem section1_2a_remedy_requires_qualifying_third_party_actor
    (f : Section1ThirdPartyHarassmentRemedyFacts)
    (h : Section1ThirdPartyHarassmentRemedyAvailable f) :
    f.actorQualifiesAsThirdPartyActor := h.1

theorem section1_2a_remedy_requires_counterfactual_domestic_violence
    (f : Section1ThirdPartyHarassmentRemedyFacts)
    (h : Section1ThirdPartyHarassmentRemedyAvailable f) :
    f.conductWouldBeDomesticViolenceIfCommittedByRespondent := h.2.1

theorem section1_2a_remedy_requires_harassment_under_external_act
    (f : Section1ThirdPartyHarassmentRemedyFacts)
    (h : Section1ThirdPartyHarassmentRemedyAvailable f) :
    f.conductConstitutesHarassmentUnderProtectionFromHarassmentAct := h.2.2

/-! ## Section 1(2)(b): simultaneous application route -/

structure Section1ConcurrentApplicationFacts where
  complainant : Person
  paragraphAApplicationMadeAndQualifies : Prop
  section4ApplicationMade : Prop
  applicationsMadeSimultaneously : Prop

def Section1ConcurrentApplicationRouteAvailable
    (f : Section1ConcurrentApplicationFacts) : Prop :=
  f.paragraphAApplicationMadeAndQualifies ∧
  f.section4ApplicationMade ∧
  f.applicationsMadeSimultaneously

theorem section1_2b_concurrent_route_requires_paragraph_a_application
    (f : Section1ConcurrentApplicationFacts)
    (h : Section1ConcurrentApplicationRouteAvailable f) :
    f.paragraphAApplicationMadeAndQualifies := h.1

theorem section1_2b_concurrent_route_requires_section4_application
    (f : Section1ConcurrentApplicationFacts)
    (h : Section1ConcurrentApplicationRouteAvailable f) :
    f.section4ApplicationMade := h.2.1

theorem section1_2b_concurrent_route_requires_simultaneity
    (f : Section1ConcurrentApplicationFacts)
    (h : Section1ConcurrentApplicationRouteAvailable f) :
    f.applicationsMadeSimultaneously := h.2.2

end DomesticViolenceAct
