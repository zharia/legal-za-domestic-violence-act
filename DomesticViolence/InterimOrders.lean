import DomesticViolence.Definitions
import DomesticViolence.Procedure

namespace DomesticViolenceAct

/-- Section 5(1): the court must consider a section 4(1)(b) application
as soon as reasonably possible. Additional evidence is discretionary, but
evidence received for that purpose forms part of the record. -/
structure Section5ConsiderationFacts where
  section4ApplicationSubmitted : Prop
  consideredAsSoonAsReasonablyPossible : Prop
  additionalEvidenceReceived : Prop
  additionalEvidenceFormsPartOfRecord : Prop

def Section5ConsiderationCompliant (f : Section5ConsiderationFacts) : Prop :=
  f.section4ApplicationSubmitted →
    (f.consideredAsSoonAsReasonablyPossible ∧
      (f.additionalEvidenceReceived → f.additionalEvidenceFormsPartOfRecord))

/-- Per-item section 5(1) record link. When additional evidence is received,
the record inclusion must refer to that same evidence item. Identity tokens
correlate model objects only; they do not establish authenticity, admissibility,
truth or judicial weight. -/
structure Section5AdditionalEvidenceRecordLink where
  facts : Section5ConsiderationFacts
  receivedEvidenceIdentity : Nat
  recordEvidenceIdentity : Nat

def Section5AdditionalEvidenceRecordLinked
    (link : Section5AdditionalEvidenceRecordLink) : Prop :=
  Section5ConsiderationCompliant link.facts ∧
    (link.facts.additionalEvidenceReceived →
      link.receivedEvidenceIdentity = link.recordEvidenceIdentity)

theorem section5_additional_evidence_record_requires_same_item
    (link : Section5AdditionalEvidenceRecordLink)
    (h : Section5AdditionalEvidenceRecordLinked link)
    (hReceived : link.facts.additionalEvidenceReceived) :
    link.receivedEvidenceIdentity = link.recordEvidenceIdentity :=
  h.2 hReceived

theorem section5_additional_evidence_record_rejects_wrong_item
    (link : Section5AdditionalEvidenceRecordLink)
    (h : Section5AdditionalEvidenceRecordLinked link)
    (hReceived : link.facts.additionalEvidenceReceived)
    (hMismatch : link.receivedEvidenceIdentity ≠ link.recordEvidenceIdentity) :
    False :=
  hMismatch (section5_additional_evidence_record_requires_same_item link h hReceived)

theorem section5_no_additional_evidence_does_not_activate_record_link
    (link : Section5AdditionalEvidenceRecordLink)
    (hCompliant : Section5ConsiderationCompliant link.facts)
    (hNoEvidence : ¬ link.facts.additionalEvidenceReceived) :
    Section5AdditionalEvidenceRecordLinked link := by
  constructor
  · exact hCompliant
  · intro hReceived
    exact False.elim (hNoEvidence hReceived)

/-- Evidence forms expressly admitted by the audited s 5(1) and s 6
hearing-stage wording. This does not imply a universal prescribed affidavit form. -/
inductive DvaEvidenceForm
  | affidavit
  | oral
  deriving DecidableEq, Repr

/-- The lifecycle stage is explicit so that an item received at initial
consideration cannot silently stand in for evidence adduced at the hearing. -/
inductive DvaEvidenceLifecycleStage
  | applicationAccompaniment
  | section5InitialConsideration
  | section6Hearing
  deriving DecidableEq, Repr

/-- Section 5(1) evidence lifecycle. Additional evidence is discretionary;
if received, its permitted form, stage and record identity are linked. -/
structure Section5AdditionalEvidenceLifecycleLink where
  facts : Section5ConsiderationFacts
  evidenceForm : Option DvaEvidenceForm
  receivedEvidenceIdentity : Nat
  recordEvidenceIdentity : Nat
  receivedAtStage : DvaEvidenceLifecycleStage
  recordedAtStage : DvaEvidenceLifecycleStage

def Section5AdditionalEvidenceLifecycleCompliant
    (link : Section5AdditionalEvidenceLifecycleLink) : Prop :=
  Section5ConsiderationCompliant link.facts ∧
    (link.facts.additionalEvidenceReceived →
      (link.evidenceForm.isSome ∧
        link.receivedEvidenceIdentity = link.recordEvidenceIdentity ∧
        link.receivedAtStage = .section5InitialConsideration ∧
        link.recordedAtStage = .section5InitialConsideration))

theorem section5_lifecycle_requires_same_item_and_stage
    (link : Section5AdditionalEvidenceLifecycleLink)
    (h : Section5AdditionalEvidenceLifecycleCompliant link)
    (hReceived : link.facts.additionalEvidenceReceived) :
    link.receivedEvidenceIdentity = link.recordEvidenceIdentity ∧
      link.receivedAtStage = .section5InitialConsideration ∧
      link.recordedAtStage = .section5InitialConsideration := by
  exact (h.2 hReceived).2


/-- When a submitted s 4 application is considered and the court actually
receives additional evidence under s 5(1), the evidence must have one of the
two modelled statutory forms, enter the record, and remain linked to the
same item at the initial-consideration stage. -/
theorem section5_lifecycle_requires_form_record_and_same_item
    (link : Section5AdditionalEvidenceLifecycleLink)
    (h : Section5AdditionalEvidenceLifecycleCompliant link)
    (hSubmitted : link.facts.section4ApplicationSubmitted)
    (hReceived : link.facts.additionalEvidenceReceived) :
    link.evidenceForm.isSome ∧
      link.facts.additionalEvidenceFormsPartOfRecord ∧
      link.receivedEvidenceIdentity = link.recordEvidenceIdentity ∧
      link.receivedAtStage = .section5InitialConsideration ∧
      link.recordedAtStage = .section5InitialConsideration := by
  have hConsideration := h.1 hSubmitted
  have hRecord := hConsideration.2 hReceived
  have hLifecycle := h.2 hReceived
  exact ⟨hLifecycle.1, hRecord, hLifecycle.2.1,
    hLifecycle.2.2.1, hLifecycle.2.2.2⟩

theorem section5_lifecycle_does_not_require_receipt
    (link : Section5AdditionalEvidenceLifecycleLink)
    (hCompliant : Section5ConsiderationCompliant link.facts)
    (hNoReceipt : ¬ link.facts.additionalEvidenceReceived) :
    Section5AdditionalEvidenceLifecycleCompliant link := by
  constructor
  · exact hCompliant
  · intro hReceived
    exact False.elim (hNoReceipt hReceived)

/-- Section 5(1A)(a): where circumstances permit, the court may direct a
Family Advocate investigation into the welfare of a child affected by the
proceedings; the Mediation in Certain Divorce Matters Act applies with
necessary contextual changes. -/
structure Section5FamilyAdvocateInvestigationFacts where
  circumstancesPermit : Prop
  childAffectedByProceedings : Prop
  courtOrdersWelfareInvestigation : Prop
  MediationInCertainDivorceMattersActAppliedWithContextualChanges : Prop

def Section5FamilyAdvocateInvestigationPermitted
    (f : Section5FamilyAdvocateInvestigationFacts) : Prop :=
  f.courtOrdersWelfareInvestigation →
    (f.circumstancesPermit ∧ f.childAffectedByProceedings ∧
      f.MediationInCertainDivorceMattersActAppliedWithContextualChanges)

/-- Identity-bound section 5(1A)(a) route. The child whose welfare is
said to be affected must be the same child whose welfare is investigated.
The identity condition activates only when the court orders the investigation. -/
structure Section5FamilyAdvocateChildIdentityLink where
  facts : Section5FamilyAdvocateInvestigationFacts
  affectedChildIdentity : Nat
  investigationSubjectChildIdentity : Nat
  childAgeInYears : Nat

def Section5FamilyAdvocateChildIdentityLinked
    (link : Section5FamilyAdvocateChildIdentityLink) : Prop :=
  Section5FamilyAdvocateInvestigationPermitted link.facts ∧
    (link.facts.courtOrdersWelfareInvestigation →
      (link.affectedChildIdentity = link.investigationSubjectChildIdentity ∧
        IsChild link.childAgeInYears))

theorem section5_family_advocate_requires_child_under_eighteen
    (link : Section5FamilyAdvocateChildIdentityLink)
    (h : Section5FamilyAdvocateChildIdentityLinked link)
    (hOrder : link.facts.courtOrdersWelfareInvestigation) :
    IsChild link.childAgeInYears :=
  (h.2 hOrder).2

theorem section5_family_advocate_rejects_age_eighteen
    (link : Section5FamilyAdvocateChildIdentityLink)
    (h : Section5FamilyAdvocateChildIdentityLinked link)
    (hOrder : link.facts.courtOrdersWelfareInvestigation)
    (hAdult : link.childAgeInYears = 18) : False := by
  have hChild := section5_family_advocate_requires_child_under_eighteen link h hOrder
  simp [IsChild, hAdult] at hChild

theorem section5_family_advocate_requires_same_child
    (link : Section5FamilyAdvocateChildIdentityLink)
    (h : Section5FamilyAdvocateChildIdentityLinked link)
    (hOrder : link.facts.courtOrdersWelfareInvestigation) :
    link.affectedChildIdentity = link.investigationSubjectChildIdentity :=
  (h.2 hOrder).1

theorem section5_family_advocate_rejects_wrong_child
    (link : Section5FamilyAdvocateChildIdentityLink)
    (h : Section5FamilyAdvocateChildIdentityLinked link)
    (hOrder : link.facts.courtOrdersWelfareInvestigation)
    (hMismatch : link.affectedChildIdentity ≠ link.investigationSubjectChildIdentity) :
    False :=
  hMismatch (section5_family_advocate_requires_same_child link h hOrder)

theorem section5_family_advocate_no_order_does_not_activate_child_link
    (link : Section5FamilyAdvocateChildIdentityLink)
    (hNoOrder : ¬ link.facts.courtOrdersWelfareInvestigation) :
    Section5FamilyAdvocateChildIdentityLinked link := by
  constructor
  · intro hOrder
    exact False.elim (hNoOrder hOrder)
  · intro hOrder
    exact False.elim (hNoOrder hOrder)

/-- Section 5(1A)(b): where it appears that a child involved in or affected
by the proceedings is in need of care and protection, the court may direct
a designated social-worker investigation under the Children's Act. -/
structure Section5DesignatedSocialWorkerInvestigationFacts where
  circumstancesPermit : Prop
  childInvolvedOrAffectedByProceedings : Prop
  childAppearsInNeedOfCareAndProtection : Prop
  courtOrdersSocialWorkerInvestigation : Prop
  /-- The selected person is designated under Children's Act s 47. -/
  designatedUnderChildrensActSection47 : Prop
  /-- Identity token for the social worker selected to perform the investigation. -/
  socialWorkerIdentity : Nat
  ChildrensActAppliedWithContextualChanges : Prop


def Section5DesignatedSocialWorkerInvestigationPermitted
    (f : Section5DesignatedSocialWorkerInvestigationFacts) : Prop :=
  f.courtOrdersSocialWorkerInvestigation →
    (f.circumstancesPermit ∧ f.childInvolvedOrAffectedByProceedings ∧
      f.childAppearsInNeedOfCareAndProtection ∧
      f.designatedUnderChildrensActSection47 ∧
      f.ChildrensActAppliedWithContextualChanges)

/-- Identity-bound section 5(1A)(b) route. The child whose involvement or
effect on the proceedings grounds the route must be the same child to whom
the care-and-protection appearance relates. This does not convert the
statutory appearance threshold into a final Children’s Act finding. -/
structure Section5DesignatedSocialWorkerChildIdentityLink where
  facts : Section5DesignatedSocialWorkerInvestigationFacts
  proceedingsChildIdentity : Nat
  careProtectionAssessmentChildIdentity : Nat
  childAgeInYears : Nat

def Section5DesignatedSocialWorkerChildIdentityLinked
    (link : Section5DesignatedSocialWorkerChildIdentityLink) : Prop :=
  Section5DesignatedSocialWorkerInvestigationPermitted link.facts ∧
    (link.facts.courtOrdersSocialWorkerInvestigation →
      (link.proceedingsChildIdentity = link.careProtectionAssessmentChildIdentity ∧
        IsChild link.childAgeInYears))

theorem section5_designated_social_worker_requires_child_under_eighteen
    (link : Section5DesignatedSocialWorkerChildIdentityLink)
    (h : Section5DesignatedSocialWorkerChildIdentityLinked link)
    (hOrder : link.facts.courtOrdersSocialWorkerInvestigation) :
    IsChild link.childAgeInYears :=
  (h.2 hOrder).2

theorem section5_designated_social_worker_rejects_age_eighteen
    (link : Section5DesignatedSocialWorkerChildIdentityLink)
    (h : Section5DesignatedSocialWorkerChildIdentityLinked link)
    (hOrder : link.facts.courtOrdersSocialWorkerInvestigation)
    (hAdult : link.childAgeInYears = 18) : False := by
  have hChild := section5_designated_social_worker_requires_child_under_eighteen
    link h hOrder
  simp [IsChild, hAdult] at hChild

theorem section5_designated_social_worker_requires_same_child
    (link : Section5DesignatedSocialWorkerChildIdentityLink)
    (h : Section5DesignatedSocialWorkerChildIdentityLinked link)
    (hOrder : link.facts.courtOrdersSocialWorkerInvestigation) :
    link.proceedingsChildIdentity = link.careProtectionAssessmentChildIdentity :=
  (h.2 hOrder).1

theorem section5_designated_social_worker_rejects_wrong_child
    (link : Section5DesignatedSocialWorkerChildIdentityLink)
    (h : Section5DesignatedSocialWorkerChildIdentityLinked link)
    (hOrder : link.facts.courtOrdersSocialWorkerInvestigation)
    (hMismatch : link.proceedingsChildIdentity ≠ link.careProtectionAssessmentChildIdentity) :
    False :=
  hMismatch (section5_designated_social_worker_requires_same_child link h hOrder)

theorem section5_designated_social_worker_no_order_does_not_activate_child_link
    (link : Section5DesignatedSocialWorkerChildIdentityLink)
    (hNoOrder : ¬ link.facts.courtOrdersSocialWorkerInvestigation) :
    Section5DesignatedSocialWorkerChildIdentityLinked link := by
  constructor
  · intro hOrder
    exact False.elim (hNoOrder hOrder)
  · intro hOrder
    exact False.elim (hNoOrder hOrder)

/-- Section 5(1A)(b): the designated social worker must also satisfy the
section 1 DVA definition (registration under the Social Service Professions
Act), and the qualification must belong to the same person selected under
Children's Act section 47. The two statutory gates remain distinct. -/
structure Section5DesignatedSocialWorkerDefinitionLink where
  qualification : SocialWorkerQualification
  qualificationIdentity : Nat
  facts : Section5DesignatedSocialWorkerInvestigationFacts

def Section5DesignatedSocialWorkerDefinitionLinkedPermitted
    (link : Section5DesignatedSocialWorkerDefinitionLink) : Prop :=
  Section5DesignatedSocialWorkerInvestigationPermitted link.facts ∧
    (link.facts.courtOrdersSocialWorkerInvestigation →
      (link.qualificationIdentity = link.facts.socialWorkerIdentity ∧
        IsDvaSocialWorker link.qualification))

theorem section5_designated_social_worker_requires_dva_qualification
    (link : Section5DesignatedSocialWorkerDefinitionLink)
    (h : Section5DesignatedSocialWorkerDefinitionLinkedPermitted link)
    (hOrder : link.facts.courtOrdersSocialWorkerInvestigation) :
    IsDvaSocialWorker link.qualification :=
  (h.2 hOrder).2

theorem section5_designated_social_worker_requires_same_identity
    (link : Section5DesignatedSocialWorkerDefinitionLink)
    (h : Section5DesignatedSocialWorkerDefinitionLinkedPermitted link)
    (hOrder : link.facts.courtOrdersSocialWorkerInvestigation) :
    link.qualificationIdentity = link.facts.socialWorkerIdentity :=
  (h.2 hOrder).1

theorem section5_designated_social_worker_rejects_identity_mismatch
    (link : Section5DesignatedSocialWorkerDefinitionLink)
    (h : Section5DesignatedSocialWorkerDefinitionLinkedPermitted link)
    (hOrder : link.facts.courtOrdersSocialWorkerInvestigation)
    (hMismatch :
      link.qualificationIdentity ≠ link.facts.socialWorkerIdentity) : False :=
  hMismatch (section5_designated_social_worker_requires_same_identity
    link h hOrder)

/-- Section 5(2): the court must issue an interim order if all three
substantive findings are satisfied. Notice to the respondent is not a
precondition to that interim order. -/
structure Section5InterimThresholdFacts where
  primaFacieEvidenceRespondentCommittedOrIsCommittingDomesticViolence : Prop
  complainantSuffersOrMaySufferHarmAsResult : Prop
  orderImmediatelyNecessaryToProtectAgainstHarm : Prop

def Section5InterimOrderMustIssue (f : Section5InterimThresholdFacts) : Prop :=
  f.primaFacieEvidenceRespondentCommittedOrIsCommittingDomesticViolence ∧
    f.complainantSuffersOrMaySufferHarmAsResult ∧
    f.orderImmediatelyNecessaryToProtectAgainstHarm

theorem section5_interim_order_requires_all_three_findings
    (f : Section5InterimThresholdFacts)
    (h : Section5InterimOrderMustIssue f) :
    f.primaFacieEvidenceRespondentCommittedOrIsCommittingDomesticViolence ∧
      f.complainantSuffersOrMaySufferHarmAsResult ∧
      f.orderImmediatelyNecessaryToProtectAgainstHarm := h


/-- Section 1's defined “court” class applies to the court considering the
application and exercising the section 5 interim-order power. The identity
tokens correlate the application court, decision-maker and qualification
record; they do not authenticate a real-world court. -/
structure Section5CourtDefinitionLink where
  applicationCourtIdentity : Nat
  decisionCourtIdentity : Nat
  qualificationIdentity : Nat
  courtQualification : CourtQualification

def Section5CourtDefinitionLinked (link : Section5CourtDefinitionLink) : Prop :=
  link.applicationCourtIdentity = link.decisionCourtIdentity ∧
    link.decisionCourtIdentity = link.qualificationIdentity ∧
    IsDvaCourt link.courtQualification

def Section5CourtDefinitionLinkedConsiderationCompliant
    (link : Section5CourtDefinitionLink) (facts : Section5ConsiderationFacts) : Prop :=
  Section5CourtDefinitionLinked link ∧ Section5ConsiderationCompliant facts

def Section5CourtDefinitionLinkedInterimOrderMustIssue
    (link : Section5CourtDefinitionLink)
    (facts : Section5InterimThresholdFacts) : Prop :=
  Section5CourtDefinitionLinked link ∧ Section5InterimOrderMustIssue facts

theorem section5_court_definition_link_requires_qualified_same_court
    (link : Section5CourtDefinitionLink)
    (h : Section5CourtDefinitionLinked link) :
    link.applicationCourtIdentity = link.decisionCourtIdentity ∧
      link.decisionCourtIdentity = link.qualificationIdentity ∧
      IsDvaCourt link.courtQualification := h

theorem section5_linked_interim_order_preserves_all_three_findings
    (link : Section5CourtDefinitionLink)
    (facts : Section5InterimThresholdFacts)
    (h : Section5CourtDefinitionLinkedInterimOrderMustIssue link facts) :
    Section5InterimOrderMustIssue facts := h.2

/-- Section 5(3)(a): the interim-order service packet is cumulative. -/
structure Section5InterimServicePacket where
  certifiedApplicationAndSupportingAffidavits : Prop
  recordOfEvidenceTakenByCourt : Prop
  originalInterimProtectionOrder : Prop
  servedOnRespondent : Prop
  servedByClerkSheriffOrIdentifiedPeaceOfficer : Prop

def Section5InterimServiceCompliant (f : Section5InterimServicePacket) : Prop :=
  f.certifiedApplicationAndSupportingAffidavits ∧
    f.recordOfEvidenceTakenByCourt ∧ f.originalInterimProtectionOrder ∧
    f.servedOnRespondent ∧ f.servedByClerkSheriffOrIdentifiedPeaceOfficer

/-- Section 5(3)(b): an interim order calls on the respondent to show cause
on its specified return date why it should not be made final. -/
structure Section5ShowCauseFacts where
  returnDateSpecified : Prop
  respondentCalledToShowCause : Prop

def Section5ShowCauseCompliant (f : Section5ShowCauseFacts) : Prop :=
  f.returnDateSpecified ∧ f.respondentCalledToShowCause

/-- Section 5(3)(c): issue triggers immediate complainant notification and
repository capture of the interim order. -/
structure Section5IssueAdministration where
  interimOrderIssued : Prop
  complainantNotifiedImmediately : Prop
  orderCapturedInRepository : Prop

def Section5IssueAdministrationCompliant
    (f : Section5IssueAdministration) : Prop :=
  f.interimOrderIssued →
    (f.complainantNotifiedImmediately ∧ f.orderCapturedInRepository)

/-- A5 defined-term consumer: section 5(3)(c) requires the clerk's
repository capture of the interim order when the order is issued. The
capture event is tied to that order document, the section 5 trigger and the
responsible clerk. The capture definition's repository, prescribed-manner
and prescribed-format limbs remain cumulative. No capture evidence is
required on the no-interim-order route. -/
structure Section5InterimOrderCaptureDefinitionLink where
  administration : Section5IssueAdministration
  clerkIdentity : Person
  orderDocumentIdentity : DocumentId
  captureEvidence : Option DvaCaptureEventEvidence

def Section5InterimOrderCaptureDefinitionLinkedCompliant
    (link : Section5InterimOrderCaptureDefinitionLink) : Prop :=
  Section5IssueAdministrationCompliant link.administration ∧
    (link.administration.interimOrderIssued →
      ∃ evidence, link.captureEvidence = some evidence ∧
        evidence.statutorySection = sectionRef 5 ∧
        evidence.responsibleActor = link.clerkIdentity ∧
        evidence.documentIdentity = link.orderDocumentIdentity ∧
        DvaCaptureEventEvidenceCompliant evidence ∧
        evidence.eventOccurred ∧ evidence.captureDutySatisfied ∧
        evidence.captureQualification.document = link.orderDocumentIdentity ∧
        IsDvaCapture evidence.captureQualification ∧
        link.administration.orderCapturedInRepository)

theorem section5_interim_order_capture_uses_defined_capture
    (link : Section5InterimOrderCaptureDefinitionLink)
    (h : Section5InterimOrderCaptureDefinitionLinkedCompliant link)
    (hIssued : link.administration.interimOrderIssued) :
    ∃ evidence, link.captureEvidence = some evidence ∧
      evidence.statutorySection = sectionRef 5 ∧
      evidence.responsibleActor = link.clerkIdentity ∧
      evidence.documentIdentity = link.orderDocumentIdentity ∧
      IsDvaCapture evidence.captureQualification :=
  let ⟨evidence, hSome, hSection, hActor, hDocument, hEvent, hOccurred,
    hDuty, hCaptureDocument, hCapture, hRecorded⟩ := h.2 hIssued
  ⟨evidence, hSome, hSection, hActor, hDocument, hCapture⟩

theorem section5_no_interim_order_does_not_require_capture
    (link : Section5InterimOrderCaptureDefinitionLink)
    (hAdmin : Section5IssueAdministrationCompliant link.administration)
    (hNoOrder : ¬ link.administration.interimOrderIssued) :
    Section5InterimOrderCaptureDefinitionLinkedCompliant link := by
  constructor
  · exact hAdmin
  · intro hIssued
    exact False.elim (hNoOrder hIssued)

/-- Section 5(4): if no interim order issues, the application and supporting
affidavits plus prescribed show-cause notice must be served; complainant
notification and service-return capture are distinct duties. -/
structure Section5NoInterimRoute where
  noInterimOrderIssued : Prop
  certifiedApplicationAndAffidavitsServed : Prop
  prescribedShowCauseNoticeServed : Prop
  respondentServed : Prop
  complainantNotifiedNoInterimAndReturnDate : Prop
  returnOfServiceCaptured : Prop

def Section5NoInterimRouteCompliant (f : Section5NoInterimRoute) : Prop :=
  f.noInterimOrderIssued →
    (f.certifiedApplicationAndAffidavitsServed ∧
      f.prescribedShowCauseNoticeServed ∧ f.respondentServed ∧
      f.complainantNotifiedNoInterimAndReturnDate ∧
      f.returnOfServiceCaptured)

/-- A5 defined-term consumer: after a no-interim-order application route is
served on the respondent, the clerk captures the return of service under
s 5(4)(c). The same return document, clerk and section 5 event must satisfy
the statutory definition of capture. -/
structure Section5NoInterimServiceReturnCaptureDefinitionLink where
  route : Section5NoInterimRoute
  clerkIdentity : Person
  returnDocumentIdentity : DocumentId
  captureEvidence : Option DvaCaptureEventEvidence

def Section5NoInterimServiceReturnCaptureDefinitionLinkedCompliant
    (link : Section5NoInterimServiceReturnCaptureDefinitionLink) : Prop :=
  Section5NoInterimRouteCompliant link.route ∧
    (link.route.noInterimOrderIssued ∧ link.route.respondentServed →
      ∃ evidence, link.captureEvidence = some evidence ∧
        evidence.statutorySection = sectionRef 5 ∧
        evidence.responsibleActor = link.clerkIdentity ∧
        evidence.documentIdentity = link.returnDocumentIdentity ∧
        DvaCaptureEventEvidenceCompliant evidence ∧
        evidence.eventOccurred ∧ evidence.captureDutySatisfied ∧
        evidence.captureQualification.document = link.returnDocumentIdentity ∧
        IsDvaCapture evidence.captureQualification)

theorem section5_no_interim_service_return_uses_defined_capture
    (link : Section5NoInterimServiceReturnCaptureDefinitionLink)
    (h : Section5NoInterimServiceReturnCaptureDefinitionLinkedCompliant link)
    (hNoOrder : link.route.noInterimOrderIssued)
    (hServed : link.route.respondentServed) :
    ∃ evidence, link.captureEvidence = some evidence ∧
      evidence.statutorySection = sectionRef 5 ∧
      evidence.responsibleActor = link.clerkIdentity ∧
      evidence.documentIdentity = link.returnDocumentIdentity ∧
      IsDvaCapture evidence.captureQualification :=
  let ⟨evidence, hSome, hSection, hActor, hDocument, hEvent, hOccurred,
    hDuty, hCaptureDocument, hCapture⟩ := h.2 ⟨hNoOrder, hServed⟩
  ⟨evidence, hSome, hSection, hActor, hDocument, hCapture⟩

theorem section5_interim_order_route_does_not_require_no_interim_return_capture
    (link : Section5NoInterimServiceReturnCaptureDefinitionLink)
    (hRoute : Section5NoInterimRouteCompliant link.route)
    (hInterimOrder : ¬ link.route.noInterimOrderIssued) :
    Section5NoInterimServiceReturnCaptureDefinitionLinkedCompliant link := by
  constructor
  · exact hRoute
  · intro hTrigger
    exact False.elim (hInterimOrder hTrigger.1)


/-- Section 5(5): an ordinary return date is at least ten days after service.
An anticipated date requires the respondent's written notice of at least
24 hours to both complainant and court. -/
structure Section5ReturnDateFacts where
  daysAfterService : Nat
  respondentAnticipatesDate : Prop
  writtenNoticeHours : Nat
  noticeGivenToComplainant : Prop
  noticeGivenToCourt : Prop

def Section5ReturnDateCompliant (f : Section5ReturnDateFacts) : Prop :=
  (f.respondentAnticipatesDate →
    (24 ≤ f.writtenNoticeHours ∧ f.noticeGivenToComplainant ∧
      f.noticeGivenToCourt)) ∧
  (¬ f.respondentAnticipatesDate → 10 ≤ f.daysAfterService)

theorem section5_ordinary_return_date_minimum
    (f : Section5ReturnDateFacts)
    (hNotAnticipated : ¬ f.respondentAnticipatesDate)
    (h : Section5ReturnDateCompliant f) :
    10 ≤ f.daysAfterService :=
  h.2 hNotAnticipated

theorem section5_anticipated_return_date_requires_notice
    (f : Section5ReturnDateFacts)
    (hAnticipated : f.respondentAnticipatesDate)
    (h : Section5ReturnDateCompliant f) :
    24 ≤ f.writtenNoticeHours ∧ f.noticeGivenToComplainant ∧
      f.noticeGivenToCourt :=
  h.1 hAnticipated

/-- A5 defined-term consumer: on the anticipated-return-date route, the
clerk captures the respondent's written notice under s 5(5)(b). The notice
document, clerk, statutory section and defined capture qualification are
correlated. No capture event is imposed on the ordinary ten-day route. -/
structure Section5AnticipatedNoticeCaptureDefinitionLink where
  returnDateFacts : Section5ReturnDateFacts
  clerkIdentity : Person
  noticeDocumentIdentity : DocumentId
  captureEvidence : Option DvaCaptureEventEvidence

def Section5AnticipatedNoticeCaptureDefinitionLinkedCompliant
    (link : Section5AnticipatedNoticeCaptureDefinitionLink) : Prop :=
  Section5ReturnDateCompliant link.returnDateFacts ∧
    (link.returnDateFacts.respondentAnticipatesDate →
      ∃ evidence, link.captureEvidence = some evidence ∧
        evidence.statutorySection = sectionRef 5 ∧
        evidence.responsibleActor = link.clerkIdentity ∧
        evidence.documentIdentity = link.noticeDocumentIdentity ∧
        DvaCaptureEventEvidenceCompliant evidence ∧
        evidence.eventOccurred ∧ evidence.captureDutySatisfied ∧
        evidence.captureQualification.document = link.noticeDocumentIdentity ∧
        IsDvaCapture evidence.captureQualification)

theorem section5_anticipated_notice_uses_defined_capture
    (link : Section5AnticipatedNoticeCaptureDefinitionLink)
    (h : Section5AnticipatedNoticeCaptureDefinitionLinkedCompliant link)
    (hAnticipated : link.returnDateFacts.respondentAnticipatesDate) :
    ∃ evidence, link.captureEvidence = some evidence ∧
      evidence.statutorySection = sectionRef 5 ∧
      evidence.responsibleActor = link.clerkIdentity ∧
      evidence.documentIdentity = link.noticeDocumentIdentity ∧
      IsDvaCapture evidence.captureQualification :=
  let ⟨evidence, hSome, hSection, hActor, hDocument, hEvent, hOccurred,
    hDuty, hCaptureDocument, hCapture⟩ := h.2 hAnticipated
  ⟨evidence, hSome, hSection, hActor, hDocument, hCapture⟩

theorem section5_ordinary_return_date_does_not_require_notice_capture
    (link : Section5AnticipatedNoticeCaptureDefinitionLink)
    (hDate : Section5ReturnDateCompliant link.returnDateFacts)
    (hOrdinary : ¬ link.returnDateFacts.respondentAnticipatesDate) :
    Section5AnticipatedNoticeCaptureDefinitionLinkedCompliant link := by
  constructor
  · exact hDate
  · intro hAnticipated
    exact False.elim (hOrdinary hAnticipated)


/-- Section 5(6): the interim order takes effect only when its existence
and content have been served on the respondent. -/
structure Section5EffectivenessFacts where
  interimOrderIssued : Prop
  existenceAndContentServedOnRespondent : Prop

def Section5InterimOrderEffective (f : Section5EffectivenessFacts) : Prop :=
  f.interimOrderIssued ∧ f.existenceAndContentServedOnRespondent

/-- Section 5(7): after service/return, clerk captures the return, notifies
the complainant and serves the certified order and original warrant on them. -/
structure Section5PostRespondentService where
  respondentServiceCompletedOrReturnReceived : Prop
  returnOfServiceCaptured : Prop
  complainantNotified : Prop
  certifiedInterimOrderServedOnComplainant : Prop
  originalArrestWarrantServedOnComplainant : Prop

def Section5PostRespondentServiceCompliant
    (f : Section5PostRespondentService) : Prop :=
  f.respondentServiceCompletedOrReturnReceived →
    (f.returnOfServiceCaptured ∧ f.complainantNotified ∧
      f.certifiedInterimOrderServedOnComplainant ∧
      f.originalArrestWarrantServedOnComplainant)

/-- Section 5(8): after complainant service, the clerk captures its return
and forwards certified order/warrant copies to the police station chosen
by the complainant. -/
structure Section5PoliceForwarding where
  complainantServiceCompletedOrReturnReceived : Prop
  complainantServiceReturnCaptured : Prop
  certifiedOrderForwardedToChosenStation : Prop
  warrantForwardedToChosenStation : Prop

def Section5PoliceForwardingCompliant (f : Section5PoliceForwarding) : Prop :=
  f.complainantServiceCompletedOrReturnReceived →
    (f.complainantServiceReturnCaptured ∧
      f.certifiedOrderForwardedToChosenStation ∧
      f.warrantForwardedToChosenStation)

/-- Section 5(9): an interim order remains in force unless and until a
competent court sets it aside. -/
structure Section5ContinuingForce where
  interimOrderIssuedUnderSection5 : Prop
  setAsideByCompetentCourt : Prop

def Section5OrderRemainsInForce (f : Section5ContinuingForce) : Prop :=
  f.interimOrderIssuedUnderSection5 ∧ ¬ f.setAsideByCompetentCourt

/-- Section 5A(1): subpoena power is discretionary and depends on the court
considering the person or material essential to a just decision. -/
structure Section5ASubpoenaFacts where
  proceedingsUnderThisAct : Prop
  subpoenaIssuedInPrescribedManner : Prop
  personOrMaterialEvidence : Prop
  appearsEssentialToJustDecision : Prop
  courtIssuesSubpoena : Prop
  /-- Identity of the person named by the subpoena, where a person is subpoenaed. -/
  subpoenaedPersonIdentity : Option Nat := none
  /-- Correlation token for the particular s 5A(1) subpoena event. -/
  subpoenaEventIdentity : Option Nat := none
  /-- Identity of the book, document or object specified for production. -/
  subpoenaedMaterialIdentity : Option Nat := none

def Section5ASubpoenaPermitted (f : Section5ASubpoenaFacts) : Prop :=
  f.proceedingsUnderThisAct ∧ f.subpoenaIssuedInPrescribedManner ∧
    f.personOrMaterialEvidence ∧ f.appearsEssentialToJustDecision ∧
    f.courtIssuesSubpoena


/-- Section 1's defined “court” class governs both judicial acts in s 5A:
issuing a subpoena under subsection (1) and warning an attendee under
subsection (2)(b). The identity tokens correlate the proceedings, judicial
actor and qualification record; they do not authenticate a real-world court. -/
structure Section5ACourtDefinitionLink where
  proceedingsCourtIdentity : Nat
  powerExercisingCourtIdentity : Nat
  qualificationIdentity : Nat
  courtQualification : CourtQualification

def Section5ACourtDefinitionLinked (link : Section5ACourtDefinitionLink) : Prop :=
  link.proceedingsCourtIdentity = link.powerExercisingCourtIdentity ∧
    link.powerExercisingCourtIdentity = link.qualificationIdentity ∧
    IsDvaCourt link.courtQualification

def Section5ASubpoenaCourtLinkedPermitted
    (link : Section5ACourtDefinitionLink) (facts : Section5ASubpoenaFacts) : Prop :=
  Section5ASubpoenaPermitted facts ∧ Section5ACourtDefinitionLinked link

/-- The qualification is required when the court actually exercises the
subpoena power, not merely because proceedings exist. -/
def Section5ASubpoenaCourtDefinitionCompliant
    (link : Section5ACourtDefinitionLink) (facts : Section5ASubpoenaFacts) : Prop :=
  facts.courtIssuesSubpoena → Section5ACourtDefinitionLinked link

/-- Section 5A(2)(b): the warning route applies to a person attending DVA
proceedings who was not subpoenaed as a witness and whom the court warns
to remain. The warning event is kept distinct from the subpoena route. -/
structure Section5AWitnessWarningFacts where
  proceedingsUnderThisAct : Prop
  personPresentAtProceedings : Prop
  personSubpoenaedAsWitness : Prop
  courtWarnsPersonToRemain : Prop
  /-- Correlation token for the person actually warned by the court. -/
  warnedPersonIdentity : Option Nat := none
  /-- Correlation token for this specific warning event. -/
  warningEventIdentity : Option Nat := none

def Section5AWitnessWarningCourtDefinitionCompliant
    (link : Section5ACourtDefinitionLink)
    (facts : Section5AWitnessWarningFacts) : Prop :=
  facts.courtWarnsPersonToRemain →
    (facts.proceedingsUnderThisAct ∧ facts.personPresentAtProceedings ∧
      ¬ facts.personSubpoenaedAsWitness ∧ Section5ACourtDefinitionLinked link)

theorem section5a_subpoena_link_requires_qualified_same_court
    (link : Section5ACourtDefinitionLink)
    (facts : Section5ASubpoenaFacts)
    (h : Section5ASubpoenaCourtLinkedPermitted link facts) :
    Section5ACourtDefinitionLinked link := h.2

theorem section5a_subpoena_link_preserves_existing_conditions
    (link : Section5ACourtDefinitionLink)
    (facts : Section5ASubpoenaFacts)
    (h : Section5ASubpoenaCourtLinkedPermitted link facts) :
    Section5ASubpoenaPermitted facts := h.1

/-- Sections 5A(2)-(3): the offence requires a person subpoenaed under
subsection (1), or warned under subsection (2), and at least one of the
four separately enacted failures in subsection (3)(a)-(d). -/
structure Section5AWitnessDutyFacts where
  personSubpoenaedUnderSubsection1 : Prop
  personWarnedUnderSubsection2 : Prop
  failsToAttendOrRemainAtProceedings : Prop
  failsToAppearAtAdjournedProceedings : Prop
  failsToRemainAtAdjournedProceedings : Prop
  failsToProduceSpecifiedSubpoenaedMaterial : Prop
  /-- Subject identity carried by the alleged s 5A(3) failure record. -/
  offenceSubjectIdentity : Option Nat := none
  /-- Warning event to which the warned-person offence branch refers. -/
  warningEventIdentity : Option Nat := none
  /-- Subpoena event to which the subpoenaed-person offence branch refers. -/
  subpoenaEventIdentity : Option Nat := none
  /-- Identity of the material whose production failure is alleged. -/
  offenceMaterialIdentity : Option Nat := none

def Section5AWitnessOffence (f : Section5AWitnessDutyFacts) : Prop :=
  (f.personSubpoenaedUnderSubsection1 ∨ f.personWarnedUnderSubsection2) ∧
    (f.failsToAttendOrRemainAtProceedings ∨
      f.failsToAppearAtAdjournedProceedings ∨
      f.failsToRemainAtAdjournedProceedings ∨
      f.failsToProduceSpecifiedSubpoenaedMaterial)

/-- Identity-complete s 5A(2)(b) warning-to-s 5A(3) offence link.
The warning must be a court warning to the same person and the offence
record must refer to that same warning event. This does not alter the
separate subpoena branch. -/
def Section5AWarningOffenceIdentityLinked
    (courtLink : Section5ACourtDefinitionLink)
    (warning : Section5AWitnessWarningFacts)
    (offence : Section5AWitnessDutyFacts) : Prop :=
  Section5AWitnessWarningCourtDefinitionCompliant courtLink warning ∧
    Section5AWitnessOffence offence ∧
    warning.courtWarnsPersonToRemain ∧
    offence.personWarnedUnderSubsection2 ∧
    ¬ offence.personSubpoenaedUnderSubsection1 ∧
    warning.warnedPersonIdentity.isSome ∧
    offence.offenceSubjectIdentity = warning.warnedPersonIdentity ∧
    warning.warningEventIdentity.isSome ∧
    offence.warningEventIdentity = warning.warningEventIdentity

/-- Identity-complete s 5A(1) subpoena-to-s 5A(3) offence link.
The person named in the subpoena and the offence subject must match, and
the offence must refer to the same subpoena event. This is independent of
the warned-attendee route in subsection (2)(b). -/
def Section5ASubpoenaOffenceIdentityLinked
    (courtLink : Section5ACourtDefinitionLink)
    (subpoena : Section5ASubpoenaFacts)
    (offence : Section5AWitnessDutyFacts) : Prop :=
  Section5ASubpoenaCourtLinkedPermitted courtLink subpoena ∧
    Section5AWitnessOffence offence ∧
    subpoena.courtIssuesSubpoena ∧
    offence.personSubpoenaedUnderSubsection1 ∧
    ¬ offence.personWarnedUnderSubsection2 ∧
    subpoena.subpoenaedPersonIdentity.isSome ∧
    offence.offenceSubjectIdentity = subpoena.subpoenaedPersonIdentity ∧
    subpoena.subpoenaEventIdentity.isSome ∧
    offence.subpoenaEventIdentity = subpoena.subpoenaEventIdentity

/-- Section 5A(3)(d): where the alleged failure is non-production,
the material identified in the offence record must be the same book,
document or object specified by the subpoena. -/
def Section5ASubpoenaMaterialOffenceIdentityLinked
    (courtLink : Section5ACourtDefinitionLink)
    (subpoena : Section5ASubpoenaFacts)
    (offence : Section5AWitnessDutyFacts) : Prop :=
  Section5ASubpoenaOffenceIdentityLinked courtLink subpoena offence ∧
    offence.failsToProduceSpecifiedSubpoenaedMaterial ∧
    subpoena.subpoenaedMaterialIdentity.isSome ∧
    offence.offenceMaterialIdentity = subpoena.subpoenaedMaterialIdentity

theorem section5a_witness_offence_requires_subpoena_or_warning
    (f : Section5AWitnessDutyFacts)
    (h : Section5AWitnessOffence f) :
    f.personSubpoenaedUnderSubsection1 ∨ f.personWarnedUnderSubsection2 :=
  h.1

theorem section5a_witness_offence_requires_enumerated_failure
    (f : Section5AWitnessDutyFacts)
    (h : Section5AWitnessOffence f) :
    f.failsToAttendOrRemainAtProceedings ∨
      f.failsToAppearAtAdjournedProceedings ∨
      f.failsToRemainAtAdjournedProceedings ∨
      f.failsToProduceSpecifiedSubpoenaedMaterial :=
  h.2


/-- Section 1's defined “court” class also governs the distinct s 5B(1)
adjournment and provider-direction powers. The proceedings court, judicial
actor and qualification record must identify the same DVA court. -/
structure Section5BCourtDefinitionLink where
  proceedingsCourtIdentity : Nat
  powerExercisingCourtIdentity : Nat
  qualificationIdentity : Nat
  courtQualification : CourtQualification

def Section5BCourtDefinitionLinked (link : Section5BCourtDefinitionLink) : Prop :=
  link.proceedingsCourtIdentity = link.powerExercisingCourtIdentity ∧
    link.powerExercisingCourtIdentity = link.qualificationIdentity ∧
    IsDvaCourt link.courtQualification

/-- Section 5B(1)(a): adjournment is discretionary. When exercised, the
application must be under s 4 and the s 5B necessity condition must hold;
the judicial actor must be the defined DVA court. -/
structure Section5BAdjournmentFacts where
  section4ApplicationMade : Prop
  electronicCommunicationUsedToCommitDomesticViolence : Prop
  necessaryToDetermineWhetherRespondentDisclosedCommunication : Prop
  courtAdjournsProceedings : Prop

def Section5BAdjournmentCourtDefinitionCompliant
    (link : Section5BCourtDefinitionLink)
    (facts : Section5BAdjournmentFacts) : Prop :=
  facts.courtAdjournsProceedings →
    (facts.section4ApplicationMade ∧
      facts.electronicCommunicationUsedToCommitDomesticViolence ∧
      facts.necessaryToDetermineWhetherRespondentDisclosedCommunication ∧
      Section5BCourtDefinitionLinked link)

/-- No adjournment means the s 5B(1)(a) court-qualification condition is
not activated merely because an application is pending. -/
theorem section5b_no_adjournment_no_court_power_activation
    (link : Section5BCourtDefinitionLink)
    (facts : Section5BAdjournmentFacts)
    (h : ¬ facts.courtAdjournsProceedings) :
    Section5BAdjournmentCourtDefinitionCompliant link facts := by
  intro hAdjourn
  exact False.elim (h hAdjourn)



/-- Section 5(2): typed prima facie evidence for the domestic-violence
limb. It binds the alleged incident, target complainant, statutory form and
respondent attribution. It does not require the constituent facts to be
finally proved: prima facie evidence remains distinct from a finding on
the merits. The s 5(2) complainant-harm and immediate-necessity limbs remain separate
in Section5InterimThresholdFacts. The selected constituent-form evidence
includes its own statutory qualifiers; paragraph (j)'s harm threshold is
not imposed on paragraphs (a)-(i). -/
structure Section5InterimDomesticViolenceEvidenceLink where
  threshold : Section5InterimThresholdFacts
  classification : DomesticViolenceAct
  formEvidence : DomesticViolenceFormEvidence
  complainantIdentity : Person
  respondentIdentity : Person
  /-- Prima facie evidence of the complete selected form, including any
  qualifiers internal to that form (such as paragraph (j)'s harm condition). -/
  primaFacieEvidenceOfCompleteConstituentForm : Prop
  thirdPartyAttribution : Option ThirdPartyAttribution := none

def Section5InterimActAttributedToRespondent
    (classification : DomesticViolenceAct) (respondent : Person)
    (complainant : Person)
    (thirdPartyAttribution : Option ThirdPartyAttribution) : Prop :=
  classification.actor = respondent ∧ thirdPartyAttribution = none ∨
    ∃ attribution, thirdPartyAttribution = some attribution ∧
      attribution.respondent = respondent ∧
      attribution.actor = classification.actor ∧
      RespondentAttributed attribution ∧
      classification.target = complainant

def Section5InterimDomesticViolenceEvidenceLinkedCompliant
    (link : Section5InterimDomesticViolenceEvidenceLink) : Prop :=
  link.classification.target = link.complainantIdentity ∧
  link.classification.form = link.formEvidence.form ∧
  Section5InterimActAttributedToRespondent
    link.classification link.respondentIdentity link.complainantIdentity
    link.thirdPartyAttribution ∧
  (link.threshold.primaFacieEvidenceRespondentCommittedOrIsCommittingDomesticViolence ↔
    link.primaFacieEvidenceOfCompleteConstituentForm)

theorem section5_interim_domestic_violence_evidence_requires_same_target_and_form
    (link : Section5InterimDomesticViolenceEvidenceLink)
    (h : Section5InterimDomesticViolenceEvidenceLinkedCompliant link) :
    link.classification.target = link.complainantIdentity ∧
      link.classification.form = link.formEvidence.form :=
  ⟨h.1, h.2.1⟩

theorem section5_interim_domestic_violence_evidence_preserves_prima_facie_standard
    (link : Section5InterimDomesticViolenceEvidenceLink)
    (h : Section5InterimDomesticViolenceEvidenceLinkedCompliant link)
    (hPrimaFacie :
      link.threshold.primaFacieEvidenceRespondentCommittedOrIsCommittingDomesticViolence) :
    link.primaFacieEvidenceOfCompleteConstituentForm :=
  h.2.2.2.mp hPrimaFacie

theorem section5_interim_link_keeps_harm_and_necessity_separate
    (link : Section5InterimDomesticViolenceEvidenceLink)
    (hOrder : Section5InterimOrderMustIssue link.threshold) :
    link.threshold.complainantSuffersOrMaySufferHarmAsResult ∧
      link.threshold.orderImmediatelyNecessaryToProtectAgainstHarm :=
  ⟨hOrder.2.1, hOrder.2.2⟩

end DomesticViolenceAct
