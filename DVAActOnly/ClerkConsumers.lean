import DVAActOnly.ClerkOfCourt
import DVAActOnly.RespondentAttribution

namespace DomesticViolenceAct

/-!
# DVA section 1 “clerk of the court” — sections 4 and 4A consumers

Only the DVA's own clerk definition and the operative actor, lodgement,
information, submission and notification rules in ss 4 and 4A are represented.
The appointment qualification under the Magistrates' Courts Act remains an
opaque external reference. Prescribed form/manner is an opaque DVA cross-
reference; no form, regulation or delegated procedure is imported.
-/

inductive DVASection4ApplicationLodgementRoute
  | withClerk
  | electronically
  | urgentDirectToCourt
  deriving DecidableEq, Repr

def dvaSection4ApplicationLodgementRoutes : List DVASection4ApplicationLodgementRoute :=
  [.withClerk,.electronically,.urgentDirectToCourt]

theorem dva_s4_application_has_three_lodgement_routes :
    dvaSection4ApplicationLodgementRoutes.length = 3 := by decide

structure DVASection4ApplicationLodgementFacts where
  route : DVASection4ApplicationLodgementRoute
  clerkIdentity : Nat
  clerkFacts : Option DVASection1ClerkOfCourtFacts
  applicationUrgent : Prop
  outsideOrdinaryCourtHours : Prop
  notAnOrdinaryCourtDay : Prop
  submissionConsistentWithAnyCourtDirection : Prop

def DVASection4ApplicationLodgementQualifies
    (f : DVASection4ApplicationLodgementFacts) : Prop :=
  match f.route with
  | .withClerk =>
      ∃ clerkFacts,
        f.clerkFacts = some clerkFacts ∧
        clerkFacts.personIdentity = f.clerkIdentity ∧
        DVASection1ClerkOfCourtQualifies clerkFacts
  | .electronically => True
  | .urgentDirectToCourt =>
      f.applicationUrgent ∧
      (f.outsideOrdinaryCourtHours ∨ f.notAnOrdinaryCourtDay) ∧
      f.submissionConsistentWithAnyCourtDirection

inductive DVASection4ClerkInformationRecipient
  | complainant
  | subsection3Applicant
  deriving DecidableEq, Repr

structure DVASection4ClerkInformationFacts where
  clerkIdentity : Nat
  clerkFacts : DVASection1ClerkOfCourtFacts
  recipientRole : DVASection4ClerkInformationRecipient
  recipientIdentity : Nat
  complainantIdentity : Nat
  respondentIdentity : Nat
  respondentRelationshipComplainantIdentity : Nat
  respondentFacts : DVASection1RespondentFacts
  subsection3ApplicantIdentity : Nat
  recipientNotRepresentedByLegalRepresentative : Prop
  respondentCommittedCriminalOffence : Prop
  informedOfReliefAvailableUnderThisAct : Prop
  informedOfRightToLayCriminalComplaint : Prop
  informationProvidedInPrescribedManner : Prop
  /-- Identity of the s 4(2) clerk-information event. -/
  informationEventIdentity : Nat := 0

/-- Section 4(2): if the complainant or s 4(3) applicant is unrepresented,
the qualified clerk must inform that person of the relief available and,
if the respondent committed a criminal offence, the right to lay a
criminal complaint. The prescribed manner remains opaque. -/
def DVASection4ClerkInformationDutySatisfied
    (f : DVASection4ClerkInformationFacts) : Prop :=
  DVASection1RespondentQualifies f.respondentFacts ∧
  f.respondentFacts.respondentIdentity = f.respondentIdentity ∧
  f.respondentFacts.complainantIdentity =
    f.respondentRelationshipComplainantIdentity ∧
  DVASection1ClerkOfCourtQualifies f.clerkFacts ∧
  f.clerkFacts.personIdentity = f.clerkIdentity ∧
  (match f.recipientRole with
   | .complainant => f.recipientIdentity = f.complainantIdentity
   | .subsection3Applicant =>
       f.recipientIdentity = f.subsection3ApplicantIdentity) ∧
  (f.recipientNotRepresentedByLegalRepresentative →
    (f.informedOfReliefAvailableUnderThisAct ∧
      (f.respondentCommittedCriminalOffence →
        f.informedOfRightToLayCriminalComplaint) ∧
      f.informationProvidedInPrescribedManner))

theorem dva_s4_2_clerk_information_requires_DVA_defined_clerk
    (f : DVASection4ClerkInformationFacts)
    (h : DVASection4ClerkInformationDutySatisfied f) :
    DVASection1ClerkOfCourtQualifies f.clerkFacts :=
  h.2.2.2.1

theorem dva_s4_2_clerk_information_binds_DVA_respondent_to_same_parties
    (f : DVASection4ClerkInformationFacts)
    (h : DVASection4ClerkInformationDutySatisfied f) :
    DVASection1RespondentQualifies f.respondentFacts ∧
      f.respondentFacts.respondentIdentity = f.respondentIdentity ∧
      f.respondentFacts.complainantIdentity =
        f.respondentRelationshipComplainantIdentity := by
  rcases h with ⟨hRespondent,hRespondentId,hComplainantId,_,_,_,_⟩
  exact ⟨hRespondent,hRespondentId,hComplainantId⟩

theorem dva_s4_2_clerk_information_binds_same_clerk
    (f : DVASection4ClerkInformationFacts)
    (h : DVASection4ClerkInformationDutySatisfied f) :
    f.clerkFacts.personIdentity = f.clerkIdentity :=
  h.2.2.2.2.1

structure DVASection4ClerkSubmissionFacts where
  clerkIdentity : Nat
  clerkFacts : DVASection1ClerkOfCourtFacts
  applicationReferredUnderSection4_1_b_i : Prop
  applicationSubmittedToCourt : Prop
  applicationSubmittedImmediately : Prop
  supportingAffidavitIdentities : List Nat
  submittedSupportingAffidavitIdentities : List Nat

/-- Section 4(7)(b): on the statutory trigger, the clerk must immediately
submit the application and its supporting affidavits to the court. -/
def DVASection4ClerkSubmissionDutySatisfied
    (f : DVASection4ClerkSubmissionFacts) : Prop :=
  DVASection1ClerkOfCourtQualifies f.clerkFacts ∧
  f.clerkFacts.personIdentity = f.clerkIdentity ∧
  (f.applicationReferredUnderSection4_1_b_i →
    (f.applicationSubmittedToCourt ∧
      f.applicationSubmittedImmediately ∧
      ∀ affidavit, affidavit ∈ f.supportingAffidavitIdentities →
        affidavit ∈ f.submittedSupportingAffidavitIdentities))

theorem dva_s4_7_b_clerk_submission_requires_same_qualified_clerk
    (f : DVASection4ClerkSubmissionFacts)
    (h : DVASection4ClerkSubmissionDutySatisfied f) :
    DVASection1ClerkOfCourtQualifies f.clerkFacts ∧
      f.clerkFacts.personIdentity = f.clerkIdentity :=
  ⟨h.1,h.2.1⟩

theorem dva_s4_7_b_requires_immediate_application_and_affidavit_submission
    (f : DVASection4ClerkSubmissionFacts)
    (h : DVASection4ClerkSubmissionDutySatisfied f)
    (hReferred : f.applicationReferredUnderSection4_1_b_i) :
    f.applicationSubmittedToCourt ∧
      f.applicationSubmittedImmediately ∧
      (∀ affidavit, affidavit ∈ f.supportingAffidavitIdentities →
        affidavit ∈ f.submittedSupportingAffidavitIdentities) :=
  h.2.2 hReferred

inductive DVASection4AMonitoringApplicationLodgementRoute
  | withClerk
  | electronically
  deriving DecidableEq, Repr

def dvaSection4AMonitoringApplicationLodgementRoutes :
    List DVASection4AMonitoringApplicationLodgementRoute :=
  [.withClerk,.electronically]

theorem dva_s4a_has_two_application_lodgement_routes :
    dvaSection4AMonitoringApplicationLodgementRoutes.length = 2 := by decide

structure DVASection4AMonitoringApplicationLodgementFacts where
  route : DVASection4AMonitoringApplicationLodgementRoute
  clerkIdentity : Nat
  clerkFacts : Option DVASection1ClerkOfCourtFacts

def DVASection4AMonitoringApplicationLodgementQualifies
    (f : DVASection4AMonitoringApplicationLodgementFacts) : Prop :=
  match f.route with
  | .withClerk =>
      ∃ clerkFacts,
        f.clerkFacts = some clerkFacts ∧
        clerkFacts.personIdentity = f.clerkIdentity ∧
        DVASection1ClerkOfCourtQualifies clerkFacts
  | .electronically => True

structure DVASection4AClerkSubmissionFacts where
  clerkIdentity : Nat
  clerkFacts : DVASection1ClerkOfCourtFacts
  applicationReferredUnderSection4A2 : Prop
  applicationSubmittedToCourt : Prop
  submittedAsSoonAsReasonablyPossible : Prop

/-- Section 4A(4): the clerk must submit the s 4A(2) application to the
court as soon as is reasonably possible. -/
def DVASection4AClerkSubmissionDutySatisfied
    (f : DVASection4AClerkSubmissionFacts) : Prop :=
  DVASection1ClerkOfCourtQualifies f.clerkFacts ∧
  f.clerkFacts.personIdentity = f.clerkIdentity ∧
  (f.applicationReferredUnderSection4A2 →
    (f.applicationSubmittedToCourt ∧
      f.submittedAsSoonAsReasonablyPossible))

theorem dva_s4a_4_clerk_submission_requires_same_qualified_clerk
    (f : DVASection4AClerkSubmissionFacts)
    (h : DVASection4AClerkSubmissionDutySatisfied f) :
    DVASection1ClerkOfCourtQualifies f.clerkFacts ∧
      f.clerkFacts.personIdentity = f.clerkIdentity :=
  ⟨h.1,h.2.1⟩

theorem dva_s4a_4_requires_submission_as_soon_as_reasonably_possible
    (f : DVASection4AClerkSubmissionFacts)
    (h : DVASection4AClerkSubmissionDutySatisfied f)
    (hReferred : f.applicationReferredUnderSection4A2) :
    f.applicationSubmittedToCourt ∧
      f.submittedAsSoonAsReasonablyPossible :=
  h.2.2 hReferred

structure DVASection4AClerkNotificationFacts where
  clerkIdentity : Nat
  clerkFacts : DVASection1ClerkOfCourtFacts
  complainantIdentity : Nat
  applicationOutcomeKnown : Prop
  complainantNotifiedOfApplicationOutcome : Prop
  monitoringNoticeIssued : Prop
  noticeServedOnRespondentOrReturnReceived : Prop
  complainantNotifiedOfNoticeService : Prop
  certifiedCopyOfNoticeForwardedToComplainant : Prop
  notificationsAndForwardingInPrescribedFormAndManner : Prop
  /-- Identity of the s 4A(9)(a)(i) application-outcome notification event. -/
  applicationOutcomeNotificationIdentity : Nat := 0
  /-- Identity of the s 4A(9)(a)(ii) service/return notification event. -/
  serviceNotificationIdentity : Nat := 0
  /-- Identity of the s 4A(9)(a)(iii) certified-copy forwarding event. -/
  certifiedCopyForwardIdentity : Nat := 0

/-- Section 4A(9)(a): outcome notification; if a monitoring notice is
issued, service/return notification and forwarding of its certified copy.
The prescribed form and manner remain opaque. -/
def DVASection4AClerkNotificationDutiesSatisfied
    (f : DVASection4AClerkNotificationFacts) : Prop :=
  DVASection1ClerkOfCourtQualifies f.clerkFacts ∧
  f.clerkFacts.personIdentity = f.clerkIdentity ∧
  (f.applicationOutcomeKnown →
    f.complainantNotifiedOfApplicationOutcome) ∧
  (f.monitoringNoticeIssued →
    (f.certifiedCopyOfNoticeForwardedToComplainant ∧
      (f.noticeServedOnRespondentOrReturnReceived →
        f.complainantNotifiedOfNoticeService))) ∧
  ((f.applicationOutcomeKnown ∨ f.monitoringNoticeIssued) →
    f.notificationsAndForwardingInPrescribedFormAndManner)

theorem dva_s4a_9_a_notifications_require_same_qualified_clerk
    (f : DVASection4AClerkNotificationFacts)
    (h : DVASection4AClerkNotificationDutiesSatisfied f) :
    DVASection1ClerkOfCourtQualifies f.clerkFacts ∧
      f.clerkFacts.personIdentity = f.clerkIdentity :=
  ⟨h.1,h.2.1⟩

theorem dva_s4a_9_a_requires_outcome_and_notice_notifications
    (f : DVASection4AClerkNotificationFacts)
    (h : DVASection4AClerkNotificationDutiesSatisfied f)
    (hOutcome : f.applicationOutcomeKnown)
    (hNotice : f.monitoringNoticeIssued)
    (hServed : f.noticeServedOnRespondentOrReturnReceived) :
    f.complainantNotifiedOfApplicationOutcome ∧
      f.complainantNotifiedOfNoticeService ∧
      f.certifiedCopyOfNoticeForwardedToComplainant :=
  have hNoticeDuties := h.2.2.2.1 hNotice
  ⟨h.2.2.1 hOutcome,
   hNoticeDuties.2 hServed,
   hNoticeDuties.1⟩

private def clerkConsumerFixture (identity : Nat) : DVASection1ClerkOfCourtFacts :=
  { personIdentity := identity
    role := .clerk
    appointedUnderReferencedMagistratesCourtsActSection13 := True }

private def clerkConsumerRespondentRelationship
    (complainant respondent : Nat) :
    DVASection1DomesticRelationshipEvidence :=
  { complainantIdentity := complainant
    respondentIdentity := respondent
    route := .familyConsanguinityAffinityOrAdoption
    marriedUnderLawCustomOrReligion := False
    cohabitedInNatureOfMarriage := False
    parentOrHadParentalResponsibility := False
    familyRelatedByConsanguinityAffinityOrAdoption := True
    engagedDatingCustomaryOrActualOrPerceivedIntimateRelationship := False
    closeRelationshipAssessment := none
    sharedOrFormerlySharedResidence := False }

private def clerkConsumerRespondentFacts
    (complainant respondent : Nat) : DVASection1RespondentFacts :=
  { respondentIdentity := respondent
    complainantIdentity := complainant
    domesticRelationshipEvidence :=
      clerkConsumerRespondentRelationship complainant respondent
    respondentCommittedOrAllegedlyCommittedActOfDomesticViolenceAgainstComplainant := True
    respondentUsedOrAllegedlyUsedThirdPartyActor := False
    thirdPartyActorEvidence := none }

example : DVASection4ApplicationLodgementQualifies
    { route := .withClerk
      clerkIdentity := 1
      clerkFacts := some (clerkConsumerFixture 1)
      applicationUrgent := False
      outsideOrdinaryCourtHours := False
      notAnOrdinaryCourtDay := False
      submissionConsistentWithAnyCourtDirection := False } := by
  simp [DVASection4ApplicationLodgementQualifies,clerkConsumerFixture,
    DVASection1ClerkOfCourtQualifies]

example : DVASection4ApplicationLodgementQualifies
    { route := .electronically
      clerkIdentity := 0
      clerkFacts := none
      applicationUrgent := False
      outsideOrdinaryCourtHours := False
      notAnOrdinaryCourtDay := False
      submissionConsistentWithAnyCourtDirection := False } := by
  simp [DVASection4ApplicationLodgementQualifies]

example : ¬ DVASection4ApplicationLodgementQualifies
    { route := .urgentDirectToCourt
      clerkIdentity := 0
      clerkFacts := none
      applicationUrgent := True
      outsideOrdinaryCourtHours := False
      notAnOrdinaryCourtDay := False
      submissionConsistentWithAnyCourtDirection := True } := by
  simp [DVASection4ApplicationLodgementQualifies]

example : DVASection4ClerkInformationDutySatisfied
    { clerkIdentity := 2
      clerkFacts := clerkConsumerFixture 2
      recipientRole := .complainant
      recipientIdentity := 10
      complainantIdentity := 10
      respondentIdentity := 12
      respondentRelationshipComplainantIdentity := 10
      respondentFacts := clerkConsumerRespondentFacts 10 12
      subsection3ApplicantIdentity := 11
      recipientNotRepresentedByLegalRepresentative := True
      respondentCommittedCriminalOffence := True
      informedOfReliefAvailableUnderThisAct := True
      informedOfRightToLayCriminalComplaint := True
      informationProvidedInPrescribedManner := True } := by
  simp [DVASection4ClerkInformationDutySatisfied,clerkConsumerFixture,
    clerkConsumerRespondentFacts,clerkConsumerRespondentRelationship,
    DVASection1RespondentQualifies,DVASection1RespondentDomesticRelationshipLinked,
    DVASection1DomesticRelationshipEstablished,DVASection1ClerkOfCourtQualifies]

example : DVASection4ClerkInformationDutySatisfied
    { clerkIdentity := 6
      clerkFacts := clerkConsumerFixture 6
      recipientRole := .complainant
      recipientIdentity := 10
      complainantIdentity := 10
      respondentIdentity := 12
      respondentRelationshipComplainantIdentity := 10
      respondentFacts := clerkConsumerRespondentFacts 10 12
      subsection3ApplicantIdentity := 11
      recipientNotRepresentedByLegalRepresentative := True
      respondentCommittedCriminalOffence := False
      informedOfReliefAvailableUnderThisAct := True
      informedOfRightToLayCriminalComplaint := False
      informationProvidedInPrescribedManner := True } := by
  simp [DVASection4ClerkInformationDutySatisfied,clerkConsumerFixture,
    clerkConsumerRespondentFacts,clerkConsumerRespondentRelationship,
    DVASection1RespondentQualifies,DVASection1RespondentDomesticRelationshipLinked,
    DVASection1DomesticRelationshipEstablished,DVASection1ClerkOfCourtQualifies]

example : ¬ DVASection4ClerkInformationDutySatisfied
    { clerkIdentity := 3
      clerkFacts := clerkConsumerFixture 3
      recipientRole := .subsection3Applicant
      recipientIdentity := 11
      complainantIdentity := 10
      respondentIdentity := 12
      respondentRelationshipComplainantIdentity := 10
      respondentFacts := clerkConsumerRespondentFacts 10 12
      subsection3ApplicantIdentity := 11
      recipientNotRepresentedByLegalRepresentative := True
      respondentCommittedCriminalOffence := True
      informedOfReliefAvailableUnderThisAct := True
      informedOfRightToLayCriminalComplaint := False
      informationProvidedInPrescribedManner := True } := by
  simp [DVASection4ClerkInformationDutySatisfied,clerkConsumerFixture,
    clerkConsumerRespondentFacts,clerkConsumerRespondentRelationship,
    DVASection1RespondentQualifies,DVASection1RespondentDomesticRelationshipLinked,
    DVASection1DomesticRelationshipEstablished,DVASection1ClerkOfCourtQualifies]

example : ¬ DVASection4ClerkInformationDutySatisfied
    { clerkIdentity := 5
      clerkFacts := clerkConsumerFixture 5
      recipientRole := .complainant
      recipientIdentity := 10
      complainantIdentity := 10
      respondentIdentity := 99
      respondentRelationshipComplainantIdentity := 10
      respondentFacts := clerkConsumerRespondentFacts 10 12
      subsection3ApplicantIdentity := 11
      recipientNotRepresentedByLegalRepresentative := True
      respondentCommittedCriminalOffence := True
      informedOfReliefAvailableUnderThisAct := True
      informedOfRightToLayCriminalComplaint := True
      informationProvidedInPrescribedManner := True } := by
  simp [DVASection4ClerkInformationDutySatisfied,clerkConsumerFixture,
    clerkConsumerRespondentFacts,clerkConsumerRespondentRelationship,
    DVASection1RespondentQualifies,DVASection1RespondentDomesticRelationshipLinked,
    DVASection1DomesticRelationshipEstablished,DVASection1ClerkOfCourtQualifies]

example : DVASection4ClerkSubmissionDutySatisfied
    { clerkIdentity := 4
      clerkFacts := clerkConsumerFixture 4
      applicationReferredUnderSection4_1_b_i := True
      applicationSubmittedToCourt := True
      applicationSubmittedImmediately := True
      supportingAffidavitIdentities := [20,21]
      submittedSupportingAffidavitIdentities := [20,21] } := by
  simp [DVASection4ClerkSubmissionDutySatisfied,clerkConsumerFixture,
    DVASection1ClerkOfCourtQualifies]

example : ¬ DVASection4ClerkSubmissionDutySatisfied
    { clerkIdentity := 5
      clerkFacts := clerkConsumerFixture 5
      applicationReferredUnderSection4_1_b_i := True
      applicationSubmittedToCourt := True
      applicationSubmittedImmediately := False
      supportingAffidavitIdentities := [22]
      submittedSupportingAffidavitIdentities := [] } := by
  simp [DVASection4ClerkSubmissionDutySatisfied,clerkConsumerFixture,
    DVASection1ClerkOfCourtQualifies]

example : DVASection4AMonitoringApplicationLodgementQualifies
    { route := .withClerk
      clerkIdentity := 6
      clerkFacts := some (clerkConsumerFixture 6) } := by
  simp [DVASection4AMonitoringApplicationLodgementQualifies,
    clerkConsumerFixture,DVASection1ClerkOfCourtQualifies]

example : DVASection4AMonitoringApplicationLodgementQualifies
    { route := .electronically
      clerkIdentity := 0
      clerkFacts := none } := by
  simp [DVASection4AMonitoringApplicationLodgementQualifies]

example : DVASection4AClerkSubmissionDutySatisfied
    { clerkIdentity := 7
      clerkFacts := clerkConsumerFixture 7
      applicationReferredUnderSection4A2 := True
      applicationSubmittedToCourt := True
      submittedAsSoonAsReasonablyPossible := True } := by
  simp [DVASection4AClerkSubmissionDutySatisfied,clerkConsumerFixture,
    DVASection1ClerkOfCourtQualifies]

example : ¬ DVASection4AClerkSubmissionDutySatisfied
    { clerkIdentity := 8
      clerkFacts := clerkConsumerFixture 8
      applicationReferredUnderSection4A2 := True
      applicationSubmittedToCourt := True
      submittedAsSoonAsReasonablyPossible := False } := by
  simp [DVASection4AClerkSubmissionDutySatisfied,clerkConsumerFixture,
    DVASection1ClerkOfCourtQualifies]

example : DVASection4AClerkNotificationDutiesSatisfied
    { clerkIdentity := 9
      clerkFacts := clerkConsumerFixture 9
      complainantIdentity := 30
      applicationOutcomeKnown := True
      complainantNotifiedOfApplicationOutcome := True
      monitoringNoticeIssued := True
      noticeServedOnRespondentOrReturnReceived := True
      complainantNotifiedOfNoticeService := True
      certifiedCopyOfNoticeForwardedToComplainant := True
      notificationsAndForwardingInPrescribedFormAndManner := True } := by
  simp [DVASection4AClerkNotificationDutiesSatisfied,clerkConsumerFixture,
    DVASection1ClerkOfCourtQualifies]

example : ¬ DVASection4AClerkNotificationDutiesSatisfied
    { clerkIdentity := 10
      clerkFacts := clerkConsumerFixture 10
      complainantIdentity := 31
      applicationOutcomeKnown := True
      complainantNotifiedOfApplicationOutcome := False
      monitoringNoticeIssued := False
      noticeServedOnRespondentOrReturnReceived := False
      complainantNotifiedOfNoticeService := False
      certifiedCopyOfNoticeForwardedToComplainant := False
      notificationsAndForwardingInPrescribedFormAndManner := False } := by
  simp [DVASection4AClerkNotificationDutiesSatisfied,clerkConsumerFixture,
    DVASection1ClerkOfCourtQualifies]

end DomesticViolenceAct