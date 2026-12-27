import DomesticViolence.Definitions

namespace DomesticViolenceAct

/-- The ordinary section 4(1)(b)(i) filing channels. -/
inductive Section4OrdinaryLodgement
  | withCourtClerk
  | electronicCourtAddress
  deriving DecidableEq, Repr

/-- Section 4(1)(b)(ii): direct-to-court filing is a narrow urgent,
out-of-hours/non-court-day route, subject to judicial direction. -/
structure Section4UrgentDirectLodgement where
  urgent : Prop
  outsideOrdinaryCourtHoursOrNonCourtDay : Prop
  compliesWithCourtDirection : Prop

def Section4UrgentDirectLodgement.Permitted
    (f : Section4UrgentDirectLodgement) : Prop :=
  f.urgent ∧ f.outsideOrdinaryCourtHoursOrNonCourtDay ∧
    f.compliesWithCourtDirection

/-- Section 4(1)(a): any complainant may apply ex parte, using the
prescribed form and manner, to a court with jurisdiction. -/
structure Section4ApplicationFacts where
  applicantIsComplainant : Prop
  exParte : Prop
  prescribedForm : Prop
  prescribedManner : Prop
  courtHasJurisdiction : Prop

def Section4ApplicationPermitted (f : Section4ApplicationFacts) : Prop :=
  f.applicantIsComplainant ∧ f.exParte ∧ f.prescribedForm ∧
    f.prescribedManner ∧ f.courtHasJurisdiction

/-- Section 4(1) uses the defined section 1 class "complainant". This
link keeps the ordinary filing conditions intact and requires the identified
applicant to be the person whose statutory complainant status is assessed.
The child-in-care extension is handled by ComplainantDefinitionAssessment,
not by treating every child as a complainant. -/
structure Section4ComplainantDefinitionLink where
  application : Section4ApplicationFacts
  applicantIdentity : Person
  complainantAssessment : ComplainantDefinitionAssessment
  principalRelationshipEvidence : DomesticRelationshipResidenceDefinitionLink

def Section4ComplainantDefinitionLinkedCompliant
    (link : Section4ComplainantDefinitionLink) : Prop :=
  Section4ApplicationPermitted link.application ∧
    link.applicantIdentity = link.complainantAssessment.person ∧
    link.complainantAssessment.Qualifies ∧
    let relationshipEvidence := link.principalRelationshipEvidence.evidence
    relationshipEvidence.complainantIdentity =
      link.complainantAssessment.principalRelationship.complainant ∧
    relationshipEvidence.respondentIdentity =
      link.complainantAssessment.principalRelationship.respondent ∧
    relationshipEvidence.route =
      link.complainantAssessment.principalRelationship.basis.toStatutoryRoute ∧
    DomesticRelationshipResidenceDefinitionLinked
      link.principalRelationshipEvidence

theorem section4_application_applicant_meets_complainant_definition
    (link : Section4ComplainantDefinitionLink)
    (h : Section4ComplainantDefinitionLinkedCompliant link) :
    link.applicantIdentity = link.complainantAssessment.person ∧
      link.complainantAssessment.Qualifies ∧
      link.principalRelationshipEvidence.evidence.complainantIdentity =
        link.complainantAssessment.principalRelationship.complainant ∧
      link.principalRelationshipEvidence.evidence.respondentIdentity =
        link.complainantAssessment.principalRelationship.respondent ∧
      link.principalRelationshipEvidence.evidence.route =
        link.complainantAssessment.principalRelationship.basis.toStatutoryRoute ∧
      DomesticRelationshipResidenceDefinitionLinked
        link.principalRelationshipEvidence := h.2

/-- Section 4(1)(a) and (b)(i): the court receiving the application
must be the section 1 defined class of magistrates' court for a district.
This identity link does not itself establish territorial jurisdiction:
the separate courtHasJurisdiction assessment remains an independent
application condition. -/
structure Section4CourtDefinitionLink where
  application : Section4ApplicationFacts
  applicationCourtIdentity : Nat
  qualifiedCourtIdentity : Nat
  applicationCourtDistrictIdentity : Nat
  courtQualification : CourtQualification

def Section4CourtDefinitionLinkedPermitted
    (link : Section4CourtDefinitionLink) : Prop :=
  Section4ApplicationPermitted link.application ∧
    link.applicationCourtIdentity = link.qualifiedCourtIdentity ∧
    link.applicationCourtDistrictIdentity = link.courtQualification.districtIdentity ∧
    IsDvaCourt link.courtQualification

theorem section4_application_requires_qualified_same_court
    (link : Section4CourtDefinitionLink)
    (h : Section4CourtDefinitionLinkedPermitted link) :
    link.applicationCourtIdentity = link.qualifiedCourtIdentity ∧
      link.applicationCourtDistrictIdentity = link.courtQualification.districtIdentity ∧
      IsDvaCourt link.courtQualification := h.2

/-- Section 4(4): a child may apply personally, or another person may
apply on the child's behalf. This is a capacity gateway only; the statute
does not make parental, guardian or other-person consent or assistance a
precondition, so no such fields are introduced here. -/
structure Section4ChildApplicationCapacityFacts where
  applicantIdentity : Person
  childIdentity : Person
  childAgeInYears : Nat
  applicantActsOnBehalfOfChild : Prop

def Section4ChildApplicationCapacityAvailable
    (f : Section4ChildApplicationCapacityFacts) : Prop :=
  IsChild f.childAgeInYears ∧
    (f.applicantIdentity = f.childIdentity ∨
      f.applicantActsOnBehalfOfChild)

theorem section4_child_application_capacity_requires_under_eighteen
    (f : Section4ChildApplicationCapacityFacts)
    (h : Section4ChildApplicationCapacityAvailable f) :
    IsChild f.childAgeInYears := h.1

/-- Section 4(4) subject continuity. The child whose capacity grounds the
application must be the child named as its protection subject and the child
recorded in the application. This does not equate the child with an adult
representative applicant, nor does it import the separate s 4(1) complainant
or s 4(3) representative-eligibility tests. -/
structure Section4ChildApplicationSubjectLink where
  facts : Section4ChildApplicationCapacityFacts
  applicationSubjectIdentity : Person
  childIdentityInApplicationRecord : Person

def Section4ChildApplicationSubjectLinked
    (link : Section4ChildApplicationSubjectLink) : Prop :=
  Section4ChildApplicationCapacityAvailable link.facts ∧
    link.facts.childIdentity = link.applicationSubjectIdentity ∧
    link.applicationSubjectIdentity = link.childIdentityInApplicationRecord

theorem section4_child_application_requires_same_subject
    (link : Section4ChildApplicationSubjectLink)
    (h : Section4ChildApplicationSubjectLinked link) :
    link.facts.childIdentity = link.applicationSubjectIdentity ∧
      link.applicationSubjectIdentity = link.childIdentityInApplicationRecord :=
  h.2

theorem section4_child_application_rejects_wrong_application_subject
    (link : Section4ChildApplicationSubjectLink)
    (h : Section4ChildApplicationSubjectLinked link)
    (hMismatch : link.facts.childIdentity ≠ link.applicationSubjectIdentity) :
    False :=
  hMismatch h.2.1

theorem section4_child_application_rejects_wrong_record_subject
    (link : Section4ChildApplicationSubjectLink)
    (h : Section4ChildApplicationSubjectLinked link)
    (hMismatch :
      link.applicationSubjectIdentity ≠ link.childIdentityInApplicationRecord) :
    False :=
  hMismatch h.2.2



theorem section4_application_requires_ex_parte_and_prescribed_process
    (f : Section4ApplicationFacts) (h : Section4ApplicationPermitted f) :
    f.exParte ∧ f.prescribedForm ∧ f.prescribedManner := by
  exact ⟨h.2.1, h.2.2.1, h.2.2.2.1⟩

/-- Section 4(2): the clerk's information duty is triggered for an
unrepresented complainant or representative. The two subjects are cumulative. -/
structure Section4ClerkInformationFacts where
  complainantOrRepresentativeUnrepresented : Prop
  reliefExplained : Prop
  criminalComplaintRightExplained : Prop

def Section4ClerkInformationDuty
    (f : Section4ClerkInformationFacts) : Prop :=
  f.complainantOrRepresentativeUnrepresented →
    (f.reliefExplained ∧ f.criminalComplaintRightExplained)

theorem section4_unrepresented_applicant_receives_both_explanations
    (f : Section4ClerkInformationFacts)
    (hUnrepresented : f.complainantOrRepresentativeUnrepresented)
    (h : Section4ClerkInformationDuty f) :
    f.reliefExplained ∧ f.criminalComplaintRightExplained :=
  h hUnrepresented

/-- Section 4(5): out-of-hours consideration is discretionary, but its
statutory gateway is a reasonable belief, on information in the application,
that delay may expose the complainant to harm. -/
structure Section4UrgentConsiderationFacts where
  courtOutsideOrdinaryHoursOrNonCourtDay : Prop
  informationContainedInApplication : Prop
  reasonableBeliefOfHarmIfNotImmediate : ReasonableBeliefAssessment

def Section4UrgentConsiderationGateway
    (f : Section4UrgentConsiderationFacts) : Prop :=
  f.courtOutsideOrdinaryHoursOrNonCourtDay ∧
    f.informationContainedInApplication ∧
    (f.reasonableBeliefOfHarmIfNotImmediate.Determined ∧
      f.reasonableBeliefOfHarmIfNotImmediate.decisionMaker = .court)

theorem section4_urgent_consideration_requires_application_information
    (f : Section4UrgentConsiderationFacts)
    (h : Section4UrgentConsiderationGateway f) :
    f.informationContainedInApplication ∧
      (f.reasonableBeliefOfHarmIfNotImmediate.Determined ∧
        f.reasonableBeliefOfHarmIfNotImmediate.decisionMaker = .court) := ⟨h.2.1, h.2.2⟩

/-- Section 4(6) is permissive: knowledgeable persons' supporting affidavits
may accompany the application; their absence is not made a filing bar here. -/
structure Section4SupportingAffidavitFacts where
  personHasKnowledgeOfMatter : Prop
  affidavitAccompaniesApplication : Prop

def Section4SupportingAffidavitPermitted
    (f : Section4SupportingAffidavitFacts) : Prop :=
  f.personHasKnowledgeOfMatter ∧ f.affidavitAccompaniesApplication

/-- Section 4(7)(a): the clerk captures the application, accompanying
supporting affidavits and other prescribed information in the repository. -/
structure Section4RepositoryCaptureFacts where
  applicationCaptured : Prop
  supportingAffidavitsCaptured : Prop
  otherPrescribedInformationCaptured : Prop

def Section4RepositoryCaptureComplete
    (f : Section4RepositoryCaptureFacts) : Prop :=
  f.applicationCaptured ∧ f.supportingAffidavitsCaptured ∧
    f.otherPrescribedInformationCaptured


/-- Section 4(7)(a): document-level repository evidence for the application
and each supplied supporting affidavit / prescribed-information record.
The lists enumerate document instances rather than asserting that one
capture token covers an entire class. -/
structure Section4RepositoryCaptureEvidence where
  clerkIdentity : Person
  application : DvaCaptureEventEvidence
  supportingAffidavitDocumentCount : Nat
  supportingAffidavits : List DvaCaptureEventEvidence
  prescribedInformationDocumentCount : Nat
  prescribedInformation : List DvaCaptureEventEvidence

def Section4RepositoryCaptureDocumentIdentities
    (e : Section4RepositoryCaptureEvidence) : List DocumentId :=
  e.application.documentIdentity ::
    (e.supportingAffidavits ++ e.prescribedInformation).map
      (fun item => item.documentIdentity)

def Section4RepositoryCaptureEvidenceComplete
    (e : Section4RepositoryCaptureEvidence) : Prop :=
  e.application.statutorySection = sectionRef 4 ∧
  e.application.responsibleActor = e.clerkIdentity ∧
  e.application.eventOccurred ∧
  DvaCaptureEventEvidenceCompliant e.application ∧
  e.supportingAffidavits.length = e.supportingAffidavitDocumentCount ∧
  (∀ item ∈ e.supportingAffidavits,
    item.statutorySection = sectionRef 4 ∧
    item.responsibleActor = e.clerkIdentity ∧
    item.eventOccurred ∧ DvaCaptureEventEvidenceCompliant item) ∧
  e.prescribedInformation.length = e.prescribedInformationDocumentCount ∧
  (∀ item ∈ e.prescribedInformation,
    item.statutorySection = sectionRef 4 ∧
    item.responsibleActor = e.clerkIdentity ∧
    item.eventOccurred ∧ DvaCaptureEventEvidenceCompliant item) ∧
  (Section4RepositoryCaptureDocumentIdentities e).Nodup

/-- Section 4(7)(b): the clerk immediately submits the ordinary-route
application and its supporting affidavits to the court. -/
structure Section4ImmediateSubmissionFacts where
  ordinarySection4Lodgement : Prop
  applicationSubmittedToCourt : Prop
  supportingAffidavitsSubmitted : Prop

def Section4ImmediateSubmissionCompliant
    (f : Section4ImmediateSubmissionFacts) : Prop :=
  f.ordinarySection4Lodgement →
    (f.applicationSubmittedToCourt ∧ f.supportingAffidavitsSubmitted)

theorem section4_clerk_must_immediately_submit_application_and_affidavits
    (f : Section4ImmediateSubmissionFacts)
    (hOrdinary : f.ordinarySection4Lodgement)
    (h : Section4ImmediateSubmissionCompliant f) :
    f.applicationSubmittedToCourt ∧ f.supportingAffidavitsSubmitted :=
  h hOrdinary


/-- Section 4(1)(b) has two distinct application routes. Section 4(7)(a)
capture covers both; the sibling immediate-submission duty in s 4(7)(b)
applies only to the ordinary s 4(1)(b)(i) route. -/
inductive Section4BApplicationRoute
  | ordinaryUnder4b1
  | urgentDirectUnder4b2
  deriving DecidableEq, Repr

/-- A route-bound s 4(7) lifecycle link. The captured application is the
same application submitted under s 4(7)(b). For the urgent direct route,
capture remains required but the ordinary-route immediate-submission duty
does not activate. -/
structure Section4CaptureSubmissionBoundaryLink where
  capture : Section4RepositoryCaptureEvidence
  applicationRoute : Section4BApplicationRoute
  urgentDirectPermission : Option Section4UrgentDirectLodgement
  immediateSubmission : Section4ImmediateSubmissionFacts
  submittedApplicationIdentity : DocumentId

def Section4CaptureSubmissionBoundaryCompliant
    (link : Section4CaptureSubmissionBoundaryLink) : Prop :=
  Section4RepositoryCaptureEvidenceComplete link.capture ∧
    (match link.applicationRoute with
     | .ordinaryUnder4b1 =>
         link.urgentDirectPermission = none ∧
           link.immediateSubmission.ordinarySection4Lodgement ∧
           Section4ImmediateSubmissionCompliant link.immediateSubmission ∧
           link.capture.application.documentIdentity =
             link.submittedApplicationIdentity
     | .urgentDirectUnder4b2 =>
         (∃ permission, link.urgentDirectPermission = some permission ∧
           permission.Permitted) ∧
           ¬ link.immediateSubmission.ordinarySection4Lodgement)

theorem section4_capture_covers_both_b_routes
    (link : Section4CaptureSubmissionBoundaryLink)
    (h : Section4CaptureSubmissionBoundaryCompliant link) :
    Section4RepositoryCaptureEvidenceComplete link.capture :=
  h.1

theorem section4_ordinary_b1_route_requires_immediate_submission
    (link : Section4CaptureSubmissionBoundaryLink)
    (h : Section4CaptureSubmissionBoundaryCompliant link)
    (hRoute : link.applicationRoute = .ordinaryUnder4b1) :
    link.immediateSubmission.applicationSubmittedToCourt ∧
      link.immediateSubmission.supportingAffidavitsSubmitted := by
  have hOrdinary := h
  simp only [Section4CaptureSubmissionBoundaryCompliant, hRoute] at hOrdinary
  exact hOrdinary.2.2.2.1 hOrdinary.2.2.1

theorem section4_urgent_b2_route_does_not_activate_b1_submission
    (link : Section4CaptureSubmissionBoundaryLink)
    (h : Section4CaptureSubmissionBoundaryCompliant link)
    (hRoute : link.applicationRoute = .urgentDirectUnder4b2) :
    ¬ link.immediateSubmission.ordinarySection4Lodgement := by
  have hUrgent := h
  simp only [Section4CaptureSubmissionBoundaryCompliant, hRoute] at hUrgent
  exact hUrgent.2.2

/-- Section 4A(1): the complainant and respondent must share a joint
residence, and the application must fall within one of the three statutory
procedural windows. -/
inductive Section4ASubmissionWindow
  | withSection4Application
  | beforeFinalOrderOrDischargeWithoutInterimOrder
  | whileInterimOrFinalOrderInForce
  deriving DecidableEq, Repr

/-- Section 4A(2): the filing channel is either delivery to the clerk of
the court or electronic submission to an electronic address of that court. -/
inductive Section4ALodgement
  | withCourtClerk
  | electronicCourtAddress
  deriving DecidableEq, Repr

structure Section4ALodgementFacts where
  route : Section4ALodgement
  lodgedWithCourtClerk : Prop
  submittedToCourtElectronicAddress : Prop

def Section4ALodgementCompliant (f : Section4ALodgementFacts) : Prop :=
  match f.route with
  | .withCourtClerk => f.lodgedWithCourtClerk
  | .electronicCourtAddress => f.submittedToCourtElectronicAddress

structure Section4AApplicationFacts where
  complainantIdentity : Person := 0
  respondentIdentity : Person := 0
  /-- Identity of the DVA court to which the application is made. -/
  applicationCourtIdentity : Option Nat := none
  applicantIsComplainant : Prop
  complainantAndRespondentShareJointResidence : Prop
  submissionWindow : Section4ASubmissionWindow
  simultaneousWithSection4Application : Prop
  noInterimOrderIssued : Prop
  beforeFinalOrderOrDischarge : Prop
  interimOrFinalOrderInForce : Prop
  prescribedFormAndManner : Prop
  courtHasJurisdiction : Prop
  lodgement : Section4ALodgementFacts

def Section4AWindowPermitted (f : Section4AApplicationFacts) : Prop :=
  match f.submissionWindow with
  | .withSection4Application => f.simultaneousWithSection4Application
  | .beforeFinalOrderOrDischargeWithoutInterimOrder =>
      f.noInterimOrderIssued ∧ f.beforeFinalOrderOrDischarge
  | .whileInterimOrFinalOrderInForce => f.interimOrFinalOrderInForce

/-- Section 4A(1)(b), unlike the two timing routes in
subsection (1)(a), expressly requires the prescribed form and manner. -/
def Section4AFormAndMannerSatisfied (f : Section4AApplicationFacts) : Prop :=
  match f.submissionWindow with
  | .withSection4Application => True
  | .beforeFinalOrderOrDischargeWithoutInterimOrder => True
  | .whileInterimOrFinalOrderInForce => f.prescribedFormAndManner

def Section4AApplicationPermitted (f : Section4AApplicationFacts) : Prop :=
  f.applicantIsComplainant ∧
    f.complainantAndRespondentShareJointResidence ∧
    Section4AWindowPermitted f ∧
    Section4AFormAndMannerSatisfied f ∧
    f.courtHasJurisdiction ∧
    Section4ALodgementCompliant f.lodgement


/-- Section 4A(1): the joint-residence application gateway is linked to a
qualifying section 1 residence and the same complainant/respondent pair. -/
structure Section4AResidenceDefinitionLink where
  application : Section4AApplicationFacts
  residenceEvidence : Option Residence
  relationEvidence : Option ResidenceRelation

def Section4AResidenceDefinitionLinkedCompliant
    (link : Section4AResidenceDefinitionLink) : Prop :=
  Section4AApplicationPermitted link.application ∧
    ∃ residence, link.residenceEvidence = some residence ∧
      IsDvaResidence residence ∧
      ∃ relation, link.relationEvidence = some relation ∧
        relation.residenceId = residence.id ∧
        relation.complainant = link.application.complainantIdentity ∧
        relation.respondent = link.application.respondentIdentity ∧
        relation.shared


/-- Section 4A(2): a compliant application must actually use the selected
statutory filing channel, not merely name one. -/
theorem section4a_application_must_use_selected_lodgement_route
    (f : Section4AApplicationFacts)
    (h : Section4AApplicationPermitted f) :
    Section4ALodgementCompliant f.lodgement := by
  rcases h with ⟨_, _, _, _, _, hLodgement⟩
  exact hLodgement

theorem section4a_application_requires_complainant_applicant
    (f : Section4AApplicationFacts) (h : Section4AApplicationPermitted f) :
    f.applicantIsComplainant := h.1

theorem section4a_application_requires_joint_residence
    (f : Section4AApplicationFacts) (h : Section4AApplicationPermitted f) :
    f.complainantAndRespondentShareJointResidence := h.2.1

/-- Section 4A(3): supporting affidavits from persons with knowledge may
accompany the application; they are not made a universal precondition. -/
structure Section4ASupportingEvidence where
  personHasKnowledgeOfMatter : Prop
  affidavitAccompaniesApplication : Prop

def Section4ASupportingEvidencePermitted (f : Section4ASupportingEvidence) : Prop :=
  f.personHasKnowledgeOfMatter ∧ f.affidavitAccompaniesApplication

/-- Sections 4A(4)-(5): clerk submission and court consideration are each
required as soon as reasonably possible. The court may receive further
evidence, including oral evidence or affidavits, which enters the record. -/
structure Section4AProcessingFacts where
  /-- Opaque in-model correlation token for the clerk who performs the
  subsection (4) submission; linked to the later notice-administration
  clerk where both stages are represented. -/
  clerkIdentity : Nat
  applicationLodged : Prop
  clerkSubmitsAsSoonAsReasonablyPossible : Prop
  courtConsidersAsSoonAsReasonablyPossible : Prop
  clerkSubmissionPrecedesCourtConsideration : Prop
  additionalEvidenceReceived : Prop
  additionalEvidenceFormsPartOfRecord : Prop

def Section4AProcessingCompliant (f : Section4AProcessingFacts) : Prop :=
  f.applicationLodged →
    (f.clerkSubmitsAsSoonAsReasonablyPossible ∧
      f.courtConsidersAsSoonAsReasonablyPossible ∧
      f.clerkSubmissionPrecedesCourtConsideration ∧
      (f.additionalEvidenceReceived → f.additionalEvidenceFormsPartOfRecord))

/-- Section 4A(6): both statutory grounds must be supported by information
on oath or affirmation in the application and any additional evidence.
Issuance remains discretionary ("may"). -/
structure Section4ANoticeIssuanceFacts where
  complainantIdentity : Person := 0
  respondentIdentity : Person := 0
  /-- Identity of the DVA court making the s 4A(6) notice decision. -/
  decisionCourtIdentity : Option Nat := none
  /-- Correlation token for this issued notice, used only to bind later execution records. -/
  noticeIdentity : Option Nat := none
  informationOnOathOrAffirmation : Prop
  swornInformationRecordId : Nat
  jointResidenceAssessmentRecordId : Nat
  personalSafetyAssessmentRecordId : Nat
  reasonableGroundsJointResidence : ReasonableBeliefAssessment
  reasonableGroundsToSuspectPersonalSafetyThreat : ReasonableSuspicionAssessment

def Section4ANoticeIssuanceGateway (f : Section4ANoticeIssuanceFacts) : Prop :=
  f.informationOnOathOrAffirmation ∧
    f.jointResidenceAssessmentRecordId = f.swornInformationRecordId ∧
    f.personalSafetyAssessmentRecordId = f.swornInformationRecordId ∧
    f.reasonableGroundsJointResidence.CourtDetermined ∧
    f.reasonableGroundsToSuspectPersonalSafetyThreat.CourtDetermined


/-- Section 4A(5)-(6): the court's sworn-information joint-residence
assessment is correlated with a typed, qualifying residence shared by the
same complainant/respondent pair. -/
structure Section4ANoticeResidenceDefinitionLink where
  notice : Section4ANoticeIssuanceFacts
  jointResidenceEvidenceRecordId : Nat
  residenceEvidence : Option Residence
  relationEvidence : Option ResidenceRelation

def Section4ANoticeResidenceDefinitionLinkedCompliant
    (link : Section4ANoticeResidenceDefinitionLink) : Prop :=
  Section4ANoticeIssuanceGateway link.notice ∧
    link.jointResidenceEvidenceRecordId =
      link.notice.jointResidenceAssessmentRecordId ∧
    link.jointResidenceEvidenceRecordId = link.notice.swornInformationRecordId ∧
    ∃ residence, link.residenceEvidence = some residence ∧
      IsDvaResidence residence ∧
      ∃ relation, link.relationEvidence = some relation ∧
        relation.residenceId = residence.id ∧
        relation.complainant = link.notice.complainantIdentity ∧
        relation.respondent = link.notice.respondentIdentity ∧
        relation.shared


theorem section4a_notice_requires_both_safety_and_residence_grounds
    (f : Section4ANoticeIssuanceFacts)
    (h : Section4ANoticeIssuanceGateway f) :
    f.reasonableGroundsJointResidence.CourtDetermined ∧
      f.reasonableGroundsToSuspectPersonalSafetyThreat.CourtDetermined :=
  ⟨h.2.2.2.1, h.2.2.2.2⟩

theorem section4a_notice_assessments_share_sworn_information_record
    (f : Section4ANoticeIssuanceFacts)
    (h : Section4ANoticeIssuanceGateway f) :
    f.jointResidenceAssessmentRecordId = f.swornInformationRecordId ∧
      f.personalSafetyAssessmentRecordId = f.swornInformationRecordId :=
  ⟨h.2.1, h.2.2.1⟩

/-- Section 4A(7): the court may direct the station commander to deploy a
subordinate member for a specified period and subject to specified conditions.
Each listed action is separately selectable. -/
structure Section4AMonitoringTerms where
  stationCommanderServesComplainantArea : Prop
  memberUnderStationCommand : Prop
  /-- Identity of the SAPS member assigned the monitoring terms. -/
  memberIdentity : Option Nat := none
  periodSpecified : Prop
  conditionsSpecified : Prop
  electronicWellbeingContactsOrdered : Prop
  regularResidenceVisitsAndPrivateCommunicationOrdered : Prop
  entryActionIncludedInNotice : Prop
  memberPreventedFromSeeingComplainant : Prop
  entryToSeeAndCommunicatePrivately : Prop
  resistanceAgainstEntry : Prop
  forceUsedToOvercomeResistance : Prop
  forceWithinReasonableNecessity : Prop

def Section4AMonitoringTermsCompliant (f : Section4AMonitoringTerms) : Prop :=
  f.stationCommanderServesComplainantArea ∧ f.memberUnderStationCommand ∧
    f.periodSpecified ∧ f.conditionsSpecified ∧
    (f.electronicWellbeingContactsOrdered ∨
      f.regularResidenceVisitsAndPrivateCommunicationOrdered ∨
      f.entryActionIncludedInNotice) ∧
    (f.entryActionIncludedInNotice ∧
      f.memberPreventedFromSeeingComplainant →
        f.entryToSeeAndCommunicatePrivately) ∧
    (f.forceUsedToOvercomeResistance →
      (f.entryActionIncludedInNotice ∧
        f.memberPreventedFromSeeingComplainant ∧
        f.resistanceAgainstEntry ∧
        f.forceWithinReasonableNecessity))


/-- Section 4A(6)-(7): the SAPS member assigned to the monitoring terms
must satisfy the section 1 definition. The link applies when the court's
notice includes these member-monitoring terms and correlates the qualification
to the identity recorded on the terms. -/
structure Section4ASAPSMemberDefinitionLink where
  qualification : SAPSMemberQualification
  qualificationIdentity : Nat
  terms : Section4AMonitoringTerms

def Section4ASAPSMemberDefinitionLinkedCompliant
    (link : Section4ASAPSMemberDefinitionLink) : Prop :=
  Section4AMonitoringTermsCompliant link.terms ∧
    link.terms.memberIdentity = some link.qualificationIdentity ∧
    IsDvaSAPSMember link.qualification

theorem section4a_monitoring_requires_qualified_saps_member
    (link : Section4ASAPSMemberDefinitionLink)
    (h : Section4ASAPSMemberDefinitionLinkedCompliant link) :
    IsDvaSAPSMember link.qualification :=
  h.2.2

theorem section4a_monitoring_requires_same_member_identity
    (link : Section4ASAPSMemberDefinitionLink)
    (h : Section4ASAPSMemberDefinitionLinkedCompliant link) :
    link.terms.memberIdentity = some link.qualificationIdentity :=
  h.2.1

theorem section4a_monitoring_member_must_be_under_station_command
    (f : Section4AMonitoringTerms)
    (h : Section4AMonitoringTermsCompliant f) :
    f.memberUnderStationCommand := h.2.1

theorem section4a_entry_and_force_are_conditioned_on_prevention
    (f : Section4AMonitoringTerms)
    (hEntryOrdered : f.entryActionIncludedInNotice)
    (hPrevented : f.memberPreventedFromSeeingComplainant)
    (h : Section4AMonitoringTermsCompliant f) :
    f.entryToSeeAndCommunicatePrivately := by
  exact h.2.2.2.2.2.1 ⟨hEntryOrdered, hPrevented⟩

theorem section4a_force_must_be_reasonably_necessary
    (f : Section4AMonitoringTerms)
    (hForceUsed : f.forceUsedToOvercomeResistance)
    (h : Section4AMonitoringTermsCompliant f) :
    f.entryActionIncludedInNotice ∧
      f.memberPreventedFromSeeingComplainant ∧
      f.resistanceAgainstEntry ∧
      f.forceWithinReasonableNecessity :=
  h.2.2.2.2.2.2 hForceUsed

/-- Section 4A(8): notice service is owed to both station commander and
respondent, but the electronic-contact annexure must not be disclosed to
the respondent. -/
structure Section4ANoticeServiceFacts where
  servedOnStationCommander : Prop
  servedOnRespondent : Prop
  servedInPrescribedManner : Prop
  annexureDisclosedToRespondent : Prop

def Section4ANoticeServiceCompliant (f : Section4ANoticeServiceFacts) : Prop :=
  f.servedOnStationCommander ∧ f.servedOnRespondent ∧
    f.servedInPrescribedManner ∧
    ¬ f.annexureDisclosedToRespondent

theorem section4a_service_requires_prescribed_manner
    (f : Section4ANoticeServiceFacts)
    (h : Section4ANoticeServiceCompliant f) :
    f.servedInPrescribedManner := h.2.2.1

theorem section4a_annexure_must_remain_withheld_from_respondent
    (f : Section4ANoticeServiceFacts)
    (h : Section4ANoticeServiceCompliant f) :
    ¬ f.annexureDisclosedToRespondent := h.2.2.2

/-- Section 4A(9): complainant notification of the outcome is mandatory;
after notice service/return, further notification and a certified copy are
required. The application, notice, returns and service on the station
commander are repository records. -/
structure Section4AClerkAdministrationFacts where
  /-- Stable identity for the individual clerk responsible for this
  administration record; shared with the Whole-Act actor link. -/
  clerkIdentity : Nat
  qualification : ClerkQualification
  applicationOutcomeNotified : Prop
  noticeIssued : Prop
  noticeServedOnRespondent : Prop
  respondentReturnOfServiceReceived : Prop
  stationCommanderReturnOfServiceReceived : Prop
  complainantNotifiedOfService : Prop
  certifiedNoticeCopyForwardedToComplainant : Prop
  applicationCaptured : Prop
  noticeCaptured : Prop
  respondentReturnOfServiceCaptured : Prop
  stationCommanderReturnOfServiceCaptured : Prop
  otherPrescribedInformationCaptured : Prop

def Section4AClerkAdministrationCompliant
    (f : Section4AClerkAdministrationFacts) : Prop :=
  IsDvaClerkOfCourt f.qualification ∧
    f.applicationOutcomeNotified ∧
    f.applicationCaptured ∧
    (f.noticeIssued →
      (f.certifiedNoticeCopyForwardedToComplainant ∧
        f.noticeCaptured)) ∧
    (f.noticeIssued ∧
      (f.noticeServedOnRespondent ∨ f.respondentReturnOfServiceReceived) →
        f.complainantNotifiedOfService) ∧
    (f.respondentReturnOfServiceReceived →
      f.respondentReturnOfServiceCaptured) ∧
    (f.stationCommanderReturnOfServiceReceived →
      f.stationCommanderReturnOfServiceCaptured) ∧
    f.otherPrescribedInformationCaptured

/-- Section 4A(9): document-specific capture evidence. Each record is
separately identified and attributed to the clerk; conditional records are
required only when their statutory event occurs. -/
structure Section4ACaptureEvidence where
  clerkIdentity : Person
  application : DvaCaptureEventEvidence
  notice : DvaCaptureEventEvidence
  respondentReturn : DvaCaptureEventEvidence
  stationCommanderReturn : DvaCaptureEventEvidence
  otherPrescribedInformation : DvaCaptureEventEvidence

def Section4ACaptureEvidenceComplete
    (facts : Section4AClerkAdministrationFacts)
    (e : Section4ACaptureEvidence) : Prop :=
  e.application.statutorySection = sectionRef 4 ∧
  e.application.responsibleActor = e.clerkIdentity ∧
  e.application.eventOccurred ∧
  DvaCaptureEventEvidenceCompliant e.application ∧
  (facts.applicationCaptured = e.application.captureDutySatisfied) ∧
  (facts.noticeIssued →
    (e.notice.statutorySection = sectionRef 4 ∧
      e.notice.responsibleActor = e.clerkIdentity ∧
      e.notice.eventOccurred ∧ DvaCaptureEventEvidenceCompliant e.notice ∧
      facts.noticeCaptured = e.notice.captureDutySatisfied)) ∧
  (facts.respondentReturnOfServiceReceived →
    (e.respondentReturn.statutorySection = sectionRef 4 ∧
      e.respondentReturn.responsibleActor = e.clerkIdentity ∧
      e.respondentReturn.eventOccurred ∧
      DvaCaptureEventEvidenceCompliant e.respondentReturn ∧
      facts.respondentReturnOfServiceCaptured =
        e.respondentReturn.captureDutySatisfied)) ∧
  (facts.stationCommanderReturnOfServiceReceived →
    (e.stationCommanderReturn.statutorySection = sectionRef 4 ∧
      e.stationCommanderReturn.responsibleActor = e.clerkIdentity ∧
      e.stationCommanderReturn.eventOccurred ∧
      DvaCaptureEventEvidenceCompliant e.stationCommanderReturn ∧
      facts.stationCommanderReturnOfServiceCaptured =
        e.stationCommanderReturn.captureDutySatisfied)) ∧
  e.otherPrescribedInformation.statutorySection = sectionRef 4 ∧
  e.otherPrescribedInformation.responsibleActor = e.clerkIdentity ∧
  e.otherPrescribedInformation.eventOccurred ∧
  DvaCaptureEventEvidenceCompliant e.otherPrescribedInformation ∧
  (facts.otherPrescribedInformationCaptured =
    e.otherPrescribedInformation.captureDutySatisfied)

/-- Section 4A(10): the member's execution of residence visits/entry is
subject to the prescribed manner; this is not a general entry power. -/
structure Section4AExecutionFacts where
  noticeDirectsVisitOrEntry : Prop
  noticeDirectsEntryUnderSection4A7c : Prop
  memberActuallyEntersJointResidence : Prop
  /-- Identity of the member who executes the visit/entry direction. -/
  memberIdentity : Option Nat := none
  /-- Identity of the notice being executed. -/
  noticeIdentity : Option Nat := none
  /-- Identity of the joint residence actually visited/entered. -/
  residenceIdentity : Option Nat := none
  memberPreventedFromSeeingComplainant : Prop
  memberExecutesInPrescribedManner : Prop

def Section4AExecutionCompliant (f : Section4AExecutionFacts) : Prop :=
  (f.noticeDirectsVisitOrEntry → f.memberExecutesInPrescribedManner) ∧
  (f.memberActuallyEntersJointResidence →
    (f.noticeDirectsVisitOrEntry ∧
      f.noticeDirectsEntryUnderSection4A7c ∧
      f.memberPreventedFromSeeingComplainant))


/-- Section 4A(10): the SAPS member executing a visit/entry direction must
be the same qualified member assigned in the notice's monitoring terms.
This is conditional on a visit/entry direction; other monitoring terms do
not invent an execution event. -/
structure Section4AExecutionMemberContinuityLink where
  memberDefinition : Section4ASAPSMemberDefinitionLink
  execution : Section4AExecutionFacts

def Section4AExecutionMemberContinuityCompliant
    (link : Section4AExecutionMemberContinuityLink) : Prop :=
  Section4AExecutionCompliant link.execution ∧
    (link.execution.noticeDirectsVisitOrEntry →
      (Section4ASAPSMemberDefinitionLinkedCompliant link.memberDefinition ∧
        link.execution.memberIdentity =
          link.memberDefinition.terms.memberIdentity))

theorem section4a_execution_requires_same_qualified_member
    (link : Section4AExecutionMemberContinuityLink)
    (h : Section4AExecutionMemberContinuityCompliant link)
    (hDirected : link.execution.noticeDirectsVisitOrEntry) :
    link.execution.memberIdentity =
      some link.memberDefinition.qualificationIdentity := by
  have hLink := h.2 hDirected
  rw [hLink.2]
  exact hLink.1.2.1

theorem section4a_execution_requires_prescribed_manner
    (link : Section4AExecutionMemberContinuityLink)
    (h : Section4AExecutionMemberContinuityCompliant link)
    (hDirected : link.execution.noticeDirectsVisitOrEntry) :
    link.execution.memberExecutesInPrescribedManner :=
  h.1.1 hDirected


/-- Section 4A(10): a directed residence visit/entry must execute the same
notice and concern the same qualifying joint residence established by the
court's sworn-information notice assessment. This supplements, rather than
replaces, the same-qualified-member continuity rule above. -/
structure Section4AExecutionResidenceDefinitionLink where
  execution : Section4AExecutionMemberContinuityLink
  noticeResidence : Section4ANoticeResidenceDefinitionLink

def Section4AExecutionResidenceDefinitionLinkedCompliant
    (link : Section4AExecutionResidenceDefinitionLink) : Prop :=
  Section4AExecutionMemberContinuityCompliant link.execution ∧
    (link.execution.execution.noticeDirectsVisitOrEntry →
      (Section4ANoticeResidenceDefinitionLinkedCompliant link.noticeResidence ∧
        ∃ noticeId,
          link.execution.execution.noticeIdentity = some noticeId ∧
          link.noticeResidence.notice.noticeIdentity = some noticeId ∧
        ∃ residence,
          link.noticeResidence.residenceEvidence = some residence ∧
          link.execution.execution.residenceIdentity = some residence.id))

theorem section4a_execution_requires_same_notice_and_defined_residence
    (link : Section4AExecutionResidenceDefinitionLink)
    (h : Section4AExecutionResidenceDefinitionLinkedCompliant link)
    (hDirected : link.execution.execution.noticeDirectsVisitOrEntry) :
    Section4ANoticeResidenceDefinitionLinkedCompliant link.noticeResidence ∧
      (∃ noticeId,
        link.execution.execution.noticeIdentity = some noticeId ∧
        link.noticeResidence.notice.noticeIdentity = some noticeId) ∧
      (∃ residence,
        link.noticeResidence.residenceEvidence = some residence ∧
        link.execution.execution.residenceIdentity = some residence.id) :=
by
  rcases h.2 hDirected with
    ⟨hNotice, noticeId, hExecutionNoticeId, hNoticeId,
      residence, hResidence, hExecutionResidenceId⟩
  exact ⟨hNotice, ⟨noticeId, hExecutionNoticeId, hNoticeId⟩,
    ⟨residence, hResidence, hExecutionResidenceId⟩⟩

/-- Section 4A(11): at expiry, the station commander or a delegate
must file the prescribed report with the clerk in the prescribed manner.
The submitter is represented by a closed role type rather than an
unqualified boolean. -/
inductive Section4AExpiryReportSubmitter
  | stationCommander
  | stationCommanderDelegate
  deriving DecidableEq, Repr

structure Section4AExpiryReportFacts where
  noticePeriodExpired : Prop
  submitter : Section4AExpiryReportSubmitter
  reportFiled : Prop
  prescribedInformationIncluded : Prop
  filedWithClerkInPrescribedManner : Prop

def Section4AExpiryReportDuty (f : Section4AExpiryReportFacts) : Prop :=
  f.noticePeriodExpired →
    (f.reportFiled ∧ f.prescribedInformationIncluded ∧
      f.filedWithClerkInPrescribedManner)
/-- Section 4A(6)-(11): one lifecycle binds the court's discretionary
issuance gateway to the notice, any monitoring directions and execution,
prescribed service, clerk administration and expiry report. The court may
decline to issue a notice even where the gateway is satisfied. -/
structure Section4ANoticeLifecycleFacts where
  issuance : Section4ANoticeIssuanceFacts
  noticeIssued : Prop
  monitoringTerms : Option Section4AMonitoringTerms
  service : Section4ANoticeServiceFacts
  execution : Option Section4AExecutionFacts
  clerkAdministration : Section4AClerkAdministrationFacts
  expiryReport : Section4AExpiryReportFacts

def Section4ANoticeLifecycleCompliant
    (f : Section4ANoticeLifecycleFacts) : Prop :=
  (f.noticeIssued → Section4ANoticeIssuanceGateway f.issuance) ∧
    (f.noticeIssued → Section4ANoticeServiceCompliant f.service) ∧
    (f.noticeIssued →
      f.monitoringTerms.elim True Section4AMonitoringTermsCompliant) ∧
    (f.noticeIssued →
      f.execution.elim True Section4AExecutionCompliant) ∧
    (f.clerkAdministration.noticeIssued ↔ f.noticeIssued) ∧
    (f.clerkAdministration.noticeServedOnRespondent ↔
      f.service.servedOnRespondent) ∧
    (f.service.servedOnRespondent → f.noticeIssued) ∧
    (f.service.servedOnStationCommander → f.noticeIssued) ∧
    (f.clerkAdministration.respondentReturnOfServiceReceived →
      f.service.servedOnRespondent) ∧
    (f.clerkAdministration.stationCommanderReturnOfServiceReceived →
      f.service.servedOnStationCommander) ∧
    (f.expiryReport.noticePeriodExpired → f.noticeIssued) ∧
    Section4AClerkAdministrationCompliant f.clerkAdministration ∧
    Section4AExpiryReportDuty f.expiryReport

/-- Identity and artifact continuity for the Section 4A(8)-(9) notice
service chain. The notice is separately evidenced as served on the
respondent and station commander; the certified copy forwarded to the
complainant is a third delivery artifact. The confidential annexure remains
withheld from the respondent. -/
structure Section4ANoticeServiceIdentityEvidence where
  noticeIdentity : Nat
  noticeDocumentIdentity : Nat
  noticeArtifactIdentity : Nat
  respondentServiceEventIdentity : Nat
  respondentServiceArtifactIdentity : Nat
  respondentIdentityInServiceRecord : Person
  respondentServedDocumentIdentity : Nat
  stationCommanderServiceEventIdentity : Nat
  stationCommanderServiceArtifactIdentity : Nat
  stationCommanderIdentity : Nat
  stationCommanderIdentityInServiceRecord : Nat
  stationCommanderServedDocumentIdentity : Nat
  complainantIdentity : Person
  respondentIdentity : Person
  complainantForwardingEventIdentity : Nat
  complainantCertifiedCopyArtifactIdentity : Nat
  complainantIdentityInForwardingRecord : Person
  complainantForwardedDocumentIdentity : Nat
  clerkIdentity : Nat
  annexureIdentity : Nat
  annexureArtifactIdentity : Nat
  annexureWithheldFromRespondent : Prop

def Section4ANoticeServiceIdentityEvidenceLinked
    (notice : Section4ANoticeIssuanceFacts)
    (service : Section4ANoticeServiceFacts)
    (clerk : Section4AClerkAdministrationFacts)
    (e : Section4ANoticeServiceIdentityEvidence) : Prop :=
  Section4ANoticeIssuanceGateway notice ∧
  Section4ANoticeServiceCompliant service ∧
  Section4AClerkAdministrationCompliant clerk ∧
  notice.noticeIdentity = some e.noticeIdentity ∧
  0 < e.noticeIdentity ∧
  0 < e.noticeDocumentIdentity ∧
  0 < e.noticeArtifactIdentity ∧
  notice.complainantIdentity = e.complainantIdentity ∧
  notice.respondentIdentity = e.respondentIdentity ∧
  0 < e.respondentServiceEventIdentity ∧
  0 < e.respondentServiceArtifactIdentity ∧
  e.respondentIdentityInServiceRecord = e.respondentIdentity ∧
  e.respondentServedDocumentIdentity = e.noticeDocumentIdentity ∧
  0 < e.stationCommanderServiceEventIdentity ∧
  0 < e.stationCommanderServiceArtifactIdentity ∧
  0 < e.stationCommanderIdentity ∧
  e.stationCommanderIdentityInServiceRecord = e.stationCommanderIdentity ∧
  e.stationCommanderServedDocumentIdentity = e.noticeDocumentIdentity ∧
  0 < e.complainantForwardingEventIdentity ∧
  0 < e.complainantCertifiedCopyArtifactIdentity ∧
  e.complainantIdentityInForwardingRecord = e.complainantIdentity ∧
  e.complainantForwardedDocumentIdentity = e.noticeDocumentIdentity ∧
  0 < e.clerkIdentity ∧
  clerk.clerkIdentity = e.clerkIdentity ∧
  clerk.noticeIssued ∧
  clerk.noticeServedOnRespondent = service.servedOnRespondent ∧
  clerk.certifiedNoticeCopyForwardedToComplainant ∧
  0 < e.annexureIdentity ∧
  0 < e.annexureArtifactIdentity ∧
  e.annexureWithheldFromRespondent ∧
  ¬ service.annexureDisclosedToRespondent

/-- Section 4A(11): expiry reporting is tied to the same issued notice, a
specific expiry event and report artifact, the filing clerk, and either the
station commander or a positively evidenced delegate. -/
structure Section4AExpiryReportIdentityEvidence where
  noticeIdentity : Nat
  noticeIdentityInExpiryRecord : Nat
  expiryEventIdentity : Nat
  expiryEventIdentityInExpiryRecord : Nat
  expiryEventIdentityInReport : Nat
  reportIdentity : Nat
  reportDocumentIdentity : Nat
  reportDocumentIdentityInClerkRecord : Nat
  reportArtifactIdentity : Nat
  reportArtifactIdentityInClerkRecord : Nat
  reportIdentityInClerkRecord : Nat
  filingEventIdentity : Nat
  filingEventIdentityInClerkRecord : Nat
  submitterIdentity : Nat
  stationCommanderIdentity : Nat
  stationCommanderIdentityInDelegationRecord : Nat
  delegateIdentityInDelegationRecord : Option Nat
  clerkIdentity : Nat
  clerkIdentityInFilingRecord : Nat
  delegationIdentity : Option Nat
  delegationIdentityInDelegationRecord : Option Nat
  delegationArtifactIdentity : Option Nat
  delegationArtifactIdentityInDelegationRecord : Option Nat
  delegateSapsQualification : Option SAPSMemberQualification
  delegateUnderStationCommand : Prop
  writtenDelegationRecorded : Prop
  delegationRecorded : Prop

def Section4AExpiryReportIdentityEvidenceLinked
    (notice : Section4ANoticeIssuanceFacts)
    (report : Section4AExpiryReportFacts)
    (clerk : Section4AClerkAdministrationFacts)
    (e : Section4AExpiryReportIdentityEvidence) : Prop :=
  Section4AExpiryReportDuty report ∧
  report.noticePeriodExpired ∧
  Section4AClerkAdministrationCompliant clerk ∧
  notice.noticeIdentity = some e.noticeIdentity ∧
  0 < e.noticeIdentity ∧
  e.noticeIdentityInExpiryRecord = e.noticeIdentity ∧
  0 < e.expiryEventIdentity ∧
  e.expiryEventIdentityInExpiryRecord = e.expiryEventIdentity ∧
  e.expiryEventIdentityInReport = e.expiryEventIdentity ∧
  0 < e.reportIdentity ∧
  0 < e.reportDocumentIdentity ∧
  e.reportDocumentIdentityInClerkRecord = e.reportDocumentIdentity ∧
  0 < e.reportArtifactIdentity ∧
  e.reportArtifactIdentityInClerkRecord = e.reportArtifactIdentity ∧
  e.reportIdentityInClerkRecord = e.reportIdentity ∧
  0 < e.filingEventIdentity ∧
  e.filingEventIdentityInClerkRecord = e.filingEventIdentity ∧
  0 < e.submitterIdentity ∧
  0 < e.stationCommanderIdentity ∧
  0 < e.clerkIdentity ∧
  e.clerkIdentity = clerk.clerkIdentity ∧
  e.clerkIdentityInFilingRecord = e.clerkIdentity ∧
  (match report.submitter with
   | .stationCommander =>
       e.submitterIdentity = e.stationCommanderIdentity ∧
       e.stationCommanderIdentityInDelegationRecord = e.stationCommanderIdentity ∧
       e.delegationIdentity = none ∧
       e.delegationIdentityInDelegationRecord = none ∧
       e.delegationArtifactIdentity = none ∧
       e.delegationArtifactIdentityInDelegationRecord = none ∧
       e.delegateIdentityInDelegationRecord = none ∧
       e.delegateSapsQualification = none ∧
       ¬ e.delegateUnderStationCommand ∧
       ¬ e.writtenDelegationRecorded ∧
       ¬ e.delegationRecorded
   | .stationCommanderDelegate =>
       e.submitterIdentity ≠ e.stationCommanderIdentity ∧
       e.stationCommanderIdentityInDelegationRecord = e.stationCommanderIdentity ∧
       (∃ delegation, e.delegationIdentity = some delegation ∧
         0 < delegation ∧
         e.delegationIdentityInDelegationRecord = some delegation) ∧
       (∃ artifact, e.delegationArtifactIdentity = some artifact ∧
         0 < artifact ∧
         e.delegationArtifactIdentityInDelegationRecord = some artifact) ∧
       (∃ delegate, e.delegateIdentityInDelegationRecord = some delegate ∧
         delegate = e.submitterIdentity ∧ 0 < delegate) ∧
       (∃ qualification, e.delegateSapsQualification = some qualification ∧
         IsDvaSAPSMember qualification) ∧
       e.delegateUnderStationCommand ∧
       e.writtenDelegationRecorded ∧
       e.delegationRecorded)




/-- Full Section 4A lifecycle composition. An issued notice must carry the
identity-linked respondent/station-commander service and complainant-copy
packet; a no-issue outcome must not carry a phantom service packet. -/
structure Section4ANoticeLifecycleServiceIdentityLink where
  lifecycle : Section4ANoticeLifecycleFacts
  serviceIdentityEvidence : Option Section4ANoticeServiceIdentityEvidence
  expiryReportIdentityEvidence : Option Section4AExpiryReportIdentityEvidence := none

def Section4ANoticeLifecycleServiceIdentityLinkedCompliant
    (link : Section4ANoticeLifecycleServiceIdentityLink) : Prop :=
  Section4ANoticeLifecycleCompliant link.lifecycle ∧
  (link.lifecycle.noticeIssued →
    ∃ evidence, link.serviceIdentityEvidence = some evidence ∧
      Section4ANoticeServiceIdentityEvidenceLinked
        link.lifecycle.issuance link.lifecycle.service
        link.lifecycle.clerkAdministration evidence) ∧
  (¬ link.lifecycle.noticeIssued →
    link.serviceIdentityEvidence = none) ∧
  (link.lifecycle.expiryReport.noticePeriodExpired →
    ∃ evidence, link.expiryReportIdentityEvidence = some evidence ∧
      Section4AExpiryReportIdentityEvidenceLinked
        link.lifecycle.issuance link.lifecycle.expiryReport
        link.lifecycle.clerkAdministration evidence) ∧
  (¬ link.lifecycle.expiryReport.noticePeriodExpired →
    link.expiryReportIdentityEvidence = none)

theorem section4a_lifecycle_issued_notice_requires_identity_packet
    (link : Section4ANoticeLifecycleServiceIdentityLink)
    (h : Section4ANoticeLifecycleServiceIdentityLinkedCompliant link)
    (hIssued : link.lifecycle.noticeIssued) :
    ∃ evidence, link.serviceIdentityEvidence = some evidence ∧
      Section4ANoticeServiceIdentityEvidenceLinked
        link.lifecycle.issuance link.lifecycle.service
        link.lifecycle.clerkAdministration evidence :=
  h.2.1 hIssued

theorem section4a_lifecycle_no_notice_has_no_identity_packet
    (link : Section4ANoticeLifecycleServiceIdentityLink)
    (h : Section4ANoticeLifecycleServiceIdentityLinkedCompliant link)
    (hNotIssued : ¬ link.lifecycle.noticeIssued) :
    link.serviceIdentityEvidence = none :=
  h.2.2.1 hNotIssued

theorem section4a_lifecycle_expiry_requires_identity_packet
    (link : Section4ANoticeLifecycleServiceIdentityLink)
    (h : Section4ANoticeLifecycleServiceIdentityLinkedCompliant link)
    (hExpired : link.lifecycle.expiryReport.noticePeriodExpired) :
    ∃ evidence, link.expiryReportIdentityEvidence = some evidence ∧
      Section4AExpiryReportIdentityEvidenceLinked
        link.lifecycle.issuance link.lifecycle.expiryReport
        link.lifecycle.clerkAdministration evidence :=
  h.2.2.2.1 hExpired

theorem section4a_lifecycle_unexpired_has_no_expiry_identity_packet
    (link : Section4ANoticeLifecycleServiceIdentityLink)
    (h : Section4ANoticeLifecycleServiceIdentityLinkedCompliant link)
    (hNotExpired : ¬ link.lifecycle.expiryReport.noticePeriodExpired) :
    link.expiryReportIdentityEvidence = none :=
  h.2.2.2.2 hNotExpired


/-- The defined section 1 court governs both the s 4A application and any
s 4A(6) notice decision. The issuing-court identity is required only when
the court actually issues a notice; a compliant no-issue outcome remains
valid without a fictitious decision event. -/
structure Section4ACourtDefinitionLink where
  application : Section4AApplicationFacts
  lifecycle : Section4ANoticeLifecycleFacts
  qualificationIdentity : Nat
  qualification : CourtQualification

def Section4ACourtDefinitionLinkedCompliant
    (link : Section4ACourtDefinitionLink) : Prop :=
  Section4AApplicationPermitted link.application ∧
    Section4ANoticeLifecycleCompliant link.lifecycle ∧
    link.application.applicationCourtIdentity = some link.qualificationIdentity ∧
    IsDvaCourt link.qualification ∧
    (link.lifecycle.noticeIssued →
      link.lifecycle.issuance.decisionCourtIdentity =
        link.application.applicationCourtIdentity)

/-- Fully composed Section 4A court and service record. The court issuing
the notice is qualified and is the same court handling the application;
where a notice issues, the service/certified-copy identity packet is
mandatory, while a no-issue outcome carries no phantom packet. -/
structure Section4ACourtDefinitionServiceIdentityLink where
  courtLink : Section4ACourtDefinitionLink
  serviceIdentityEvidence : Option Section4ANoticeServiceIdentityEvidence
  expiryReportIdentityEvidence : Option Section4AExpiryReportIdentityEvidence := none

def Section4ACourtDefinitionServiceIdentityLinkedCompliant
    (link : Section4ACourtDefinitionServiceIdentityLink) : Prop :=
  Section4ACourtDefinitionLinkedCompliant link.courtLink ∧
  Section4ANoticeLifecycleServiceIdentityLinkedCompliant {
    lifecycle := link.courtLink.lifecycle
    serviceIdentityEvidence := link.serviceIdentityEvidence
    expiryReportIdentityEvidence := link.expiryReportIdentityEvidence }


theorem section4a_application_requires_defined_court
    (link : Section4ACourtDefinitionLink)
    (h : Section4ACourtDefinitionLinkedCompliant link) :
    IsDvaCourt link.qualification := by
  rcases h with ⟨_, _, _, hCourt, _⟩
  exact hCourt

theorem section4a_application_and_notice_use_same_court
    (link : Section4ACourtDefinitionLink)
    (h : Section4ACourtDefinitionLinkedCompliant link)
    (hIssued : link.lifecycle.noticeIssued) :
    link.lifecycle.issuance.decisionCourtIdentity =
      link.application.applicationCourtIdentity :=
  by
    rcases h with ⟨_, _, _, _, hSameCourt⟩
    exact hSameCourt hIssued

theorem section4a_application_court_identity_is_qualified
    (link : Section4ACourtDefinitionLink)
    (h : Section4ACourtDefinitionLinkedCompliant link) :
    link.application.applicationCourtIdentity =
      some link.qualificationIdentity := by
  rcases h with ⟨_, _, hIdentity, _, _⟩
  exact hIdentity

theorem section4a_lifecycle_issued_notice_requires_gateway
    (f : Section4ANoticeLifecycleFacts)
    (h : Section4ANoticeLifecycleCompliant f)
    (hIssued : f.noticeIssued) :
    Section4ANoticeIssuanceGateway f.issuance :=
  h.1 hIssued

theorem section4a_lifecycle_issued_notice_requires_service
    (f : Section4ANoticeLifecycleFacts)
    (h : Section4ANoticeLifecycleCompliant f)
    (hIssued : f.noticeIssued) :
    Section4ANoticeServiceCompliant f.service :=
  h.2.1 hIssued

theorem section4a_lifecycle_clerk_issue_matches_notice
    (f : Section4ANoticeLifecycleFacts)
    (h : Section4ANoticeLifecycleCompliant f) :
    f.clerkAdministration.noticeIssued ↔ f.noticeIssued := by
  rcases h with ⟨_, _, _, _, hSameIssue, _, _, _, _, _, _, _, _⟩
  exact hSameIssue

theorem section4a_lifecycle_no_notice_no_clerk_issue
    (f : Section4ANoticeLifecycleFacts)
    (h : Section4ANoticeLifecycleCompliant f)
    (hNotIssued : ¬ f.noticeIssued) :
    ¬ f.clerkAdministration.noticeIssued := by
  have hSameIssue := section4a_lifecycle_clerk_issue_matches_notice f h
  exact fun hClerkIssued => hNotIssued (hSameIssue.mp hClerkIssued)


/-- Section 4A(12): the National Commissioner must consult the
Director-General and issue national instructions only to the extent that
such instructions are necessary under section 18(3). -/
structure Section4ANationalInstructionFacts where
  nationalCommissionerConsultedJusticeDirectorGeneral : Prop
  nationalInstructionsNecessary : Prop
  nationalCommissionerIssuedNecessaryInstructions : Prop
  consultationPrecedesIssuance : Prop

def Section4ANationalInstructionDuty (f : Section4ANationalInstructionFacts) : Prop :=
  f.nationalCommissionerConsultedJusticeDirectorGeneral ∧
    (f.nationalInstructionsNecessary →
      (f.nationalCommissionerIssuedNecessaryInstructions ∧
        f.consultationPrecedesIssuance))

theorem section4a_national_instruction_requires_consultation_and_issuance
    (f : Section4ANationalInstructionFacts)
    (h : Section4ANationalInstructionDuty f) :
    f.nationalCommissionerConsultedJusticeDirectorGeneral ∧
      (f.nationalInstructionsNecessary →
        (f.nationalCommissionerIssuedNecessaryInstructions ∧
          f.consultationPrecedesIssuance)) := h


/-- Section 4(1)'s complainant status is founded on being subjected or
allegedly subjected to domestic violence. This wrapper binds that allegation
to the same principal complainant/respondent pair and the identified act.
It deliberately does not require a final finding or proof on the merits. -/
structure Section4ComplainantAllegationLink where
  complainantLink : Section4ComplainantDefinitionLink
  allegation : Allegation
  allegationSupportsPrincipalComplainantStatus : Prop
  thirdPartyAttribution : Option ThirdPartyAttribution := none

def Section4AllegedActAttributedToRespondent
    (allegation : Allegation) (respondent : Person)
    (thirdPartyAttribution : Option ThirdPartyAttribution) : Prop :=
  allegation.allegedAct.actor = respondent ∧ thirdPartyAttribution = none ∨
    ∃ attribution, thirdPartyAttribution = some attribution ∧
      attribution.respondent = respondent ∧
      attribution.actor = allegation.allegedAct.actor ∧
      RespondentAttributed attribution

def Section4ComplainantAllegationLinkedCompliant
    (link : Section4ComplainantAllegationLink) : Prop :=
  Section4ComplainantDefinitionLinkedCompliant link.complainantLink ∧
  link.allegation.relationship.complainant =
    link.complainantLink.complainantAssessment.principalRelationship.complainant ∧
  link.allegation.relationship.respondent =
    link.complainantLink.complainantAssessment.principalRelationship.respondent ∧
  link.allegation.allegedAct.target =
    link.complainantLink.complainantAssessment.principalRelationship.complainant ∧
  link.allegation.allegedAct.form ∈ violenceForms ∧
  (link.complainantLink.complainantAssessment.principalSubjectedOrAllegedlySubjected ↔
    link.allegationSupportsPrincipalComplainantStatus) ∧
  Section4AllegedActAttributedToRespondent
    link.allegation
    link.complainantLink.complainantAssessment.principalRelationship.respondent
    link.thirdPartyAttribution

theorem section4_complainant_allegation_preserves_principal_party_and_act
    (link : Section4ComplainantAllegationLink)
    (h : Section4ComplainantAllegationLinkedCompliant link) :
    link.allegation.relationship.complainant =
      link.complainantLink.complainantAssessment.principalRelationship.complainant ∧
    link.allegation.relationship.respondent =
      link.complainantLink.complainantAssessment.principalRelationship.respondent ∧
    link.allegation.allegedAct.target =
      link.complainantLink.complainantAssessment.principalRelationship.complainant :=
  ⟨h.2.1, h.2.2.1, h.2.2.2.1⟩

theorem section4_complainant_allegation_keeps_allegation_not_finding
    (link : Section4ComplainantAllegationLink)
    (h : Section4ComplainantAllegationLinkedCompliant link) :
    link.complainantLink.complainantAssessment.principalSubjectedOrAllegedlySubjected ↔
      link.allegationSupportsPrincipalComplainantStatus :=
  h.2.2.2.2.2.1


/-- Section 4(7)(b) per-document submission continuity. The ordinary
s 4(1)(b)(i) route must submit the same complete set of supporting
affidavits that was captured under s 4(7)(a). The urgent direct route does
not activate the sibling immediate-submission duty. -/
structure Section4SupportingAffidavitSubmissionIdentityLink where
  captureSubmission : Section4CaptureSubmissionBoundaryLink
  submittedSupportingAffidavitIdentities : List DocumentId

def Section4SupportingAffidavitSubmissionIdentityLinked
    (link : Section4SupportingAffidavitSubmissionIdentityLink) : Prop :=
  Section4CaptureSubmissionBoundaryCompliant link.captureSubmission ∧
    (link.captureSubmission.applicationRoute = .ordinaryUnder4b1 →
      List.Perm
        (link.captureSubmission.capture.supportingAffidavits.map
          (fun item => item.documentIdentity))
        link.submittedSupportingAffidavitIdentities)

theorem section4_ordinary_route_submits_same_supporting_affidavits
    (link : Section4SupportingAffidavitSubmissionIdentityLink)
    (h : Section4SupportingAffidavitSubmissionIdentityLinked link)
    (hOrdinary :
      link.captureSubmission.applicationRoute = .ordinaryUnder4b1) :
    List.Perm
      (link.captureSubmission.capture.supportingAffidavits.map
        (fun item => item.documentIdentity))
      link.submittedSupportingAffidavitIdentities :=
  h.2 hOrdinary

theorem section4_ordinary_route_rejects_omitted_or_substituted_affidavit
    (link : Section4SupportingAffidavitSubmissionIdentityLink)
    (h : Section4SupportingAffidavitSubmissionIdentityLinked link)
    (hOrdinary :
      link.captureSubmission.applicationRoute = .ordinaryUnder4b1)
    (hMismatch :
      ¬ List.Perm
        (link.captureSubmission.capture.supportingAffidavits.map
          (fun item => item.documentIdentity))
        link.submittedSupportingAffidavitIdentities) :
    False :=
  hMismatch (section4_ordinary_route_submits_same_supporting_affidavits
    link h hOrdinary)

end DomesticViolenceAct
