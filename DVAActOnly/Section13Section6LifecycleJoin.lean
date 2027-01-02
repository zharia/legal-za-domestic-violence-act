import DVAActOnly.Section6CaptureLifecycle
import DVAActOnly.Section13SharedResidenceEndToEnd
import DVAActOnly.Section13AlternativeServiceExecution
import DVAActOnly.Section9To13PrescribedLink

namespace DomesticViolenceAct

/-!
# DVA sections 6 and 13: final-order service document join

The s 13 shared-residence document groups expressly include the s 6(5)(a)
respondent-side original order and the s 6(5)(b) complainant-side certified
order copy/original warrant. This composition binds the s 13 service document
to the corresponding document identity in the s 6 final-order lifecycle.
-/

structure DVASection13Section6FinalOrderServiceLifecycleFacts where
  section6LifecycleFacts : DVASection6FinalOrderCaptureLifecycleFacts
  section6ServicePrescribedLinkFacts : DVASection6FinalOrderServicePrescribedLinkFacts
  section6ForwardingPrescribedLinkFacts : DVASection6PoliceForwardingPrescribedLinkFacts
  section6FinalOrderPrescribedLinkFacts : DVASection6FinalOrderPrescribedLinkFacts
  section13ServiceFacts : DVASection13SharedResidenceEndToEndFacts

def DVASection13Section6FinalOrderServiceLifecycleCompliant
    (f : DVASection13Section6FinalOrderServiceLifecycleFacts) : Prop :=
  DVASection6FinalOrderFormPrescribedCaptureLifecycleCompliant
    f.section6LifecycleFacts f.section6ServicePrescribedLinkFacts
    f.section6ForwardingPrescribedLinkFacts f.section6FinalOrderPrescribedLinkFacts ∧
    DVASection13SharedResidenceEndToEndCompliant f.section13ServiceFacts ∧
    f.section13ServiceFacts.sharedResidenceFacts.serviceFacts.documentSourceSection = .section6FinalOrder ∧
    (match f.section13ServiceFacts.sharedResidenceFacts.serviceFacts.documentGroup with
     | .documentsUnderSection5_3aOr5_4Or6_5a =>
         (f.section13ServiceFacts.sharedResidenceFacts.serviceFacts.documentIdentity =
            f.section6LifecycleFacts.respondentServiceOrderIdentity ∧
          f.section13ServiceFacts.sharedResidenceFacts.serviceFacts.recipientIdentity =
            f.section6LifecycleFacts.serviceFacts.respondentIdentity)
     | .documentsUnderSection5_7cOr6_5b =>
         ((f.section13ServiceFacts.sharedResidenceFacts.serviceFacts.documentIdentity =
              f.section6LifecycleFacts.complainantServiceOrderIdentity ∨
            f.section13ServiceFacts.sharedResidenceFacts.serviceFacts.documentIdentity =
              f.section6LifecycleFacts.complainantServiceWarrantIdentity) ∧
          f.section13ServiceFacts.sharedResidenceFacts.serviceFacts.recipientIdentity =
            f.section6LifecycleFacts.serviceFacts.complainantIdentity))

theorem dva_s13_s6_join_requires_section6_document_source
    (f : DVASection13Section6FinalOrderServiceLifecycleFacts)
    (h : DVASection13Section6FinalOrderServiceLifecycleCompliant f) :
    f.section13ServiceFacts.sharedResidenceFacts.serviceFacts.documentSourceSection = .section6FinalOrder :=
  h.2.2.1

theorem dva_s13_s6_join_rejects_section5_document_source
    (f : DVASection13Section6FinalOrderServiceLifecycleFacts)
    (hWrong :
      f.section13ServiceFacts.sharedResidenceFacts.serviceFacts.documentSourceSection ≠ .section6FinalOrder) :
    ¬ DVASection13Section6FinalOrderServiceLifecycleCompliant f := by
  intro h
  exact hWrong (dva_s13_s6_join_requires_section6_document_source f h)

theorem dva_s13_s6_shared_residence_document_group_binds_same_s6_document_and_party
    (f : DVASection13Section6FinalOrderServiceLifecycleFacts)
    (h : DVASection13Section6FinalOrderServiceLifecycleCompliant f) :
    match f.section13ServiceFacts.sharedResidenceFacts.serviceFacts.documentGroup with
    | .documentsUnderSection5_3aOr5_4Or6_5a =>
        (f.section13ServiceFacts.sharedResidenceFacts.serviceFacts.documentIdentity =
            f.section6LifecycleFacts.respondentServiceOrderIdentity ∧
          f.section13ServiceFacts.sharedResidenceFacts.serviceFacts.recipientIdentity =
            f.section6LifecycleFacts.serviceFacts.respondentIdentity)
    | .documentsUnderSection5_7cOr6_5b =>
        ((f.section13ServiceFacts.sharedResidenceFacts.serviceFacts.documentIdentity =
              f.section6LifecycleFacts.complainantServiceOrderIdentity ∨
            f.section13ServiceFacts.sharedResidenceFacts.serviceFacts.documentIdentity =
              f.section6LifecycleFacts.complainantServiceWarrantIdentity) ∧
          f.section13ServiceFacts.sharedResidenceFacts.serviceFacts.recipientIdentity =
            f.section6LifecycleFacts.serviceFacts.complainantIdentity) :=
  h.2.2.2

theorem dva_s13_s6_respondent_document_route_uses_same_final_order
    (f : DVASection13Section6FinalOrderServiceLifecycleFacts)
    (h : DVASection13Section6FinalOrderServiceLifecycleCompliant f)
    (hGroup :
      f.section13ServiceFacts.sharedResidenceFacts.serviceFacts.documentGroup =
        .documentsUnderSection5_3aOr5_4Or6_5a) :
    f.section13ServiceFacts.sharedResidenceFacts.serviceFacts.documentIdentity =
        f.section6LifecycleFacts.respondentServiceOrderIdentity ∧
      f.section13ServiceFacts.sharedResidenceFacts.serviceFacts.recipientIdentity =
        f.section6LifecycleFacts.serviceFacts.respondentIdentity := by
  have hRoute := h.2.2.2
  simp [hGroup] at hRoute
  exact hRoute

theorem dva_s13_s6_complainant_document_route_uses_same_order_or_warrant
    (f : DVASection13Section6FinalOrderServiceLifecycleFacts)
    (h : DVASection13Section6FinalOrderServiceLifecycleCompliant f)
    (hGroup :
      f.section13ServiceFacts.sharedResidenceFacts.serviceFacts.documentGroup =
        .documentsUnderSection5_7cOr6_5b) :
    (f.section13ServiceFacts.sharedResidenceFacts.serviceFacts.documentIdentity =
        f.section6LifecycleFacts.complainantServiceOrderIdentity ∨
      f.section13ServiceFacts.sharedResidenceFacts.serviceFacts.documentIdentity =
        f.section6LifecycleFacts.complainantServiceWarrantIdentity) ∧
      f.section13ServiceFacts.sharedResidenceFacts.serviceFacts.recipientIdentity =
        f.section6LifecycleFacts.serviceFacts.complainantIdentity := by
  have hRoute := h.2.2.2
  simp [hGroup] at hRoute
  exact hRoute

theorem dva_s13_s6_join_rejects_wrong_respondent_order_document
    (f : DVASection13Section6FinalOrderServiceLifecycleFacts)
    (hGroup :
      f.section13ServiceFacts.sharedResidenceFacts.serviceFacts.documentGroup =
        .documentsUnderSection5_3aOr5_4Or6_5a)
    (hWrong :
      f.section13ServiceFacts.sharedResidenceFacts.serviceFacts.documentIdentity ≠
        f.section6LifecycleFacts.respondentServiceOrderIdentity) :
    ¬ DVASection13Section6FinalOrderServiceLifecycleCompliant f := by
  intro h
  have hSame := dva_s13_s6_respondent_document_route_uses_same_final_order f h hGroup
  exact hWrong hSame.1

theorem dva_s13_s6_join_rejects_wrong_respondent_recipient_identity
    (f : DVASection13Section6FinalOrderServiceLifecycleFacts)
    (hGroup :
      f.section13ServiceFacts.sharedResidenceFacts.serviceFacts.documentGroup =
        .documentsUnderSection5_3aOr5_4Or6_5a)
    (hWrong :
      f.section13ServiceFacts.sharedResidenceFacts.serviceFacts.recipientIdentity ≠
        f.section6LifecycleFacts.serviceFacts.respondentIdentity) :
    ¬ DVASection13Section6FinalOrderServiceLifecycleCompliant f := by
  intro h
  have hSame :=
    dva_s13_s6_respondent_document_route_uses_same_final_order f h hGroup
  exact hWrong hSame.2

theorem dva_s13_s6_join_rejects_wrong_complainant_recipient_identity
    (f : DVASection13Section6FinalOrderServiceLifecycleFacts)
    (hGroup :
      f.section13ServiceFacts.sharedResidenceFacts.serviceFacts.documentGroup =
        .documentsUnderSection5_7cOr6_5b)
    (hWrong :
      f.section13ServiceFacts.sharedResidenceFacts.serviceFacts.recipientIdentity ≠
        f.section6LifecycleFacts.serviceFacts.complainantIdentity) :
    ¬ DVASection13Section6FinalOrderServiceLifecycleCompliant f := by
  intro h
  have hSame :=
    dva_s13_s6_complainant_document_route_uses_same_order_or_warrant f h hGroup
  exact hWrong hSame.2

theorem dva_s13_s6_join_rejects_wrong_complainant_order_or_warrant_document
    (f : DVASection13Section6FinalOrderServiceLifecycleFacts)
    (hGroup :
      f.section13ServiceFacts.sharedResidenceFacts.serviceFacts.documentGroup =
        .documentsUnderSection5_7cOr6_5b)
    (hWrongOrder :
      f.section13ServiceFacts.sharedResidenceFacts.serviceFacts.documentIdentity ≠
        f.section6LifecycleFacts.complainantServiceOrderIdentity)
    (hWrongWarrant :
      f.section13ServiceFacts.sharedResidenceFacts.serviceFacts.documentIdentity ≠
        f.section6LifecycleFacts.complainantServiceWarrantIdentity) :
    ¬ DVASection13Section6FinalOrderServiceLifecycleCompliant f := by
  intro h
  have hSame :=
    dva_s13_s6_complainant_document_route_uses_same_order_or_warrant f h hGroup
  rcases hSame.1 with hOrder | hWarrant
  · exact hWrongOrder hOrder
  · exact hWrongWarrant hWarrant



/-! ## U-228 — s 13(1)(c) alternative service of a section 6 final-order document

The alternative-service order/execution and prescribed-use records were
individually compliant, while the s 6 final-order service lifecycle separately
identified the respondent order, complainant copy/warrant, parties and service
event. This composition binds all three records to the same document, person
and effected-service event.
-/

structure DVASection13Section6AlternativeServiceLifecycleFacts where
  section6LifecycleFacts : DVASection6FinalOrderCaptureLifecycleFacts
  section6ServicePrescribedLinkFacts : DVASection6FinalOrderServicePrescribedLinkFacts
  section6ForwardingPrescribedLinkFacts : DVASection6PoliceForwardingPrescribedLinkFacts
  section6FinalOrderPrescribedLinkFacts : DVASection6FinalOrderPrescribedLinkFacts
  alternativeServiceExecutionFacts : DVASection13AlternativeServiceExecutionFacts
  prescribedAlternativeServiceFacts : DVASection13AlternativeServicePrescribedLinkFacts

def DVASection13Section6AlternativeServiceLifecycleCompliant
    (f : DVASection13Section6AlternativeServiceLifecycleFacts) : Prop :=
  DVASection6FinalOrderFormPrescribedCaptureLifecycleCompliant
    f.section6LifecycleFacts f.section6ServicePrescribedLinkFacts
    f.section6ForwardingPrescribedLinkFacts f.section6FinalOrderPrescribedLinkFacts ∧
  DVASection13AlternativeServiceExecutionCompliant f.alternativeServiceExecutionFacts ∧
  DVASection13AlternativeServicePrescribedLinked f.prescribedAlternativeServiceFacts ∧
  f.prescribedAlternativeServiceFacts.executionFacts =
    f.alternativeServiceExecutionFacts ∧
  f.alternativeServiceExecutionFacts.alternativeServiceWasEffected ∧
  f.alternativeServiceExecutionFacts.serviceAttemptEventIdentity =
    f.section6LifecycleFacts.serviceFacts.serviceEventIdentity ∧
  ((f.alternativeServiceExecutionFacts.documentIdentity =
      f.section6LifecycleFacts.respondentServiceOrderIdentity ∧
    f.alternativeServiceExecutionFacts.personAffectedIdentity =
      f.section6LifecycleFacts.serviceFacts.respondentIdentity) ∨
   ((f.alternativeServiceExecutionFacts.documentIdentity =
        f.section6LifecycleFacts.complainantServiceOrderIdentity ∨
      f.alternativeServiceExecutionFacts.documentIdentity =
        f.section6LifecycleFacts.complainantServiceWarrantIdentity) ∧
    f.alternativeServiceExecutionFacts.personAffectedIdentity =
      f.section6LifecycleFacts.serviceFacts.complainantIdentity))

theorem dva_s13_s6_alternative_service_uses_same_document_party_and_event
    (f : DVASection13Section6AlternativeServiceLifecycleFacts)
    (h : DVASection13Section6AlternativeServiceLifecycleCompliant f) :
    f.alternativeServiceExecutionFacts.serviceAttemptEventIdentity =
        f.section6LifecycleFacts.serviceFacts.serviceEventIdentity ∧
      ((f.alternativeServiceExecutionFacts.documentIdentity =
          f.section6LifecycleFacts.respondentServiceOrderIdentity ∧
        f.alternativeServiceExecutionFacts.personAffectedIdentity =
          f.section6LifecycleFacts.serviceFacts.respondentIdentity) ∨
       ((f.alternativeServiceExecutionFacts.documentIdentity =
            f.section6LifecycleFacts.complainantServiceOrderIdentity ∨
          f.alternativeServiceExecutionFacts.documentIdentity =
            f.section6LifecycleFacts.complainantServiceWarrantIdentity) ∧
        f.alternativeServiceExecutionFacts.personAffectedIdentity =
          f.section6LifecycleFacts.serviceFacts.complainantIdentity)) := by
  exact ⟨h.2.2.2.2.2.1, h.2.2.2.2.2.2⟩

theorem dva_s13_s6_alternative_service_prescribed_evidence_uses_same_order_and_document
    (f : DVASection13Section6AlternativeServiceLifecycleFacts)
    (h : DVASection13Section6AlternativeServiceLifecycleCompliant f) :
    f.prescribedAlternativeServiceFacts.prescribedMannerEvidence.useSite =
        .section13AlternativeServiceManner ∧
      f.prescribedAlternativeServiceFacts.prescribedMannerEvidence.eventIdentity =
        f.alternativeServiceExecutionFacts.orderFacts.alternativeServiceOrderIdentity ∧
      f.prescribedAlternativeServiceFacts.prescribedMannerEvidence.matterIdentity =
        f.alternativeServiceExecutionFacts.documentIdentity := by
  have hSame := h.2.2.2.1
  have hOrderMadeExecution :
      f.alternativeServiceExecutionFacts.orderFacts.courtMadeAlternativeServiceOrder :=
    h.2.1.2.1 h.2.2.2.2.1
  have hOrderMadePrescribed :
      f.prescribedAlternativeServiceFacts.executionFacts.orderFacts.courtMadeAlternativeServiceOrder := by
    rw [hSame]
    exact hOrderMadeExecution
  have hEvidence :=
    dva_s13_1_c_alternative_service_requires_prescribed_manner_evidence
      f.prescribedAlternativeServiceFacts h.2.2.1 hOrderMadePrescribed
  have hOrderIdentity := congrArg
    (fun x : DVASection13AlternativeServiceExecutionFacts =>
      x.orderFacts.alternativeServiceOrderIdentity) hSame
  have hDocumentIdentity := congrArg
    (fun x : DVASection13AlternativeServiceExecutionFacts => x.documentIdentity)
    hSame
  exact ⟨hEvidence.1, hEvidence.2.1.trans hOrderIdentity,
    hEvidence.2.2.trans hDocumentIdentity⟩

theorem dva_s13_s6_alternative_service_rejects_detached_prescribed_facts
    (f : DVASection13Section6AlternativeServiceLifecycleFacts)
    (hDetached :
      f.prescribedAlternativeServiceFacts.executionFacts ≠
        f.alternativeServiceExecutionFacts) :
    ¬ DVASection13Section6AlternativeServiceLifecycleCompliant f := by
  intro h
  exact hDetached h.2.2.2.1

theorem dva_s13_s6_alternative_service_rejects_wrong_s6_service_event
    (f : DVASection13Section6AlternativeServiceLifecycleFacts)
    (hWrong :
      f.alternativeServiceExecutionFacts.serviceAttemptEventIdentity ≠
        f.section6LifecycleFacts.serviceFacts.serviceEventIdentity) :
    ¬ DVASection13Section6AlternativeServiceLifecycleCompliant f := by
  intro h
  exact hWrong h.2.2.2.2.2.1

theorem dva_s13_s6_alternative_service_rejects_wrong_s6_document_or_party
    (f : DVASection13Section6AlternativeServiceLifecycleFacts)
    (hWrong :
      ¬ ((f.alternativeServiceExecutionFacts.documentIdentity =
            f.section6LifecycleFacts.respondentServiceOrderIdentity ∧
          f.alternativeServiceExecutionFacts.personAffectedIdentity =
            f.section6LifecycleFacts.serviceFacts.respondentIdentity) ∨
         ((f.alternativeServiceExecutionFacts.documentIdentity =
              f.section6LifecycleFacts.complainantServiceOrderIdentity ∨
            f.alternativeServiceExecutionFacts.documentIdentity =
              f.section6LifecycleFacts.complainantServiceWarrantIdentity) ∧
          f.alternativeServiceExecutionFacts.personAffectedIdentity =
            f.section6LifecycleFacts.serviceFacts.complainantIdentity))) :
    ¬ DVASection13Section6AlternativeServiceLifecycleCompliant f := by
  intro h
  exact hWrong h.2.2.2.2.2.2


/-! ## U-232 — ordinary immediate service of the s 6(5)(a) original order

The shared-residence and alternative-service routes are distinct from ordinary
service under s 13(1)(a). This composition binds the ordinary service record
for the respondent-side original s 6 order to the same s 6 final-order
service/capture lifecycle, including its recipient, event and service actor.
-/

def DVASection13ActorRouteMatchesSection6
    (section6Actor : DVASection6FinalOrderServiceActor)
    (section13Route : DVASection13ServiceActorRoute) : Prop :=
  match section6Actor, section13Route with
  | .clerkOfCourt, .clerk => True
  | .sheriff, .sheriff => True
  | .peaceOfficerIdentifiedByCourt, .peaceOfficer => True
  | _, _ => False

structure DVASection13Section6OrdinaryServiceLifecycleFacts where
  section6LifecycleFacts : DVASection6FinalOrderCaptureLifecycleFacts
  section6ServicePrescribedLinkFacts : DVASection6FinalOrderServicePrescribedLinkFacts
  section6ForwardingPrescribedLinkFacts : DVASection6PoliceForwardingPrescribedLinkFacts
  section6FinalOrderPrescribedLinkFacts : DVASection6FinalOrderPrescribedLinkFacts
  ordinaryServiceFacts : DVASection13AffectedRecipientFacts

def DVASection13Section6OrdinaryServiceLifecycleCompliant
    (f : DVASection13Section6OrdinaryServiceLifecycleFacts) : Prop :=
  DVASection6FinalOrderFormPrescribedCaptureLifecycleCompliant
    f.section6LifecycleFacts f.section6ServicePrescribedLinkFacts
    f.section6ForwardingPrescribedLinkFacts f.section6FinalOrderPrescribedLinkFacts ∧
  DVASection13AffectedRecipientCompliant f.ordinaryServiceFacts ∧
  f.ordinaryServiceFacts.serviceFacts.documentIdentity =
    f.section6LifecycleFacts.respondentServiceOrderIdentity ∧
  f.ordinaryServiceFacts.serviceFacts.personAffectedIdentity =
    f.section6LifecycleFacts.serviceFacts.respondentIdentity ∧
  f.ordinaryServiceFacts.servedPersonIdentity =
    some f.section6LifecycleFacts.serviceFacts.respondentIdentity ∧
  f.ordinaryServiceFacts.serviceFacts.serviceEventIdentity =
    f.section6LifecycleFacts.serviceFacts.serviceEventIdentity ∧
  f.ordinaryServiceFacts.serviceFacts.serviceActorFacts.actorIdentity =
    f.section6LifecycleFacts.serviceFacts.serviceActorIdentity ∧
  DVASection13ActorRouteMatchesSection6
    f.section6LifecycleFacts.serviceFacts.serviceActor
    f.ordinaryServiceFacts.serviceFacts.serviceActorFacts.route

theorem dva_s13_s6_ordinary_service_uses_same_original_order_recipient_event_and_actor
    (f : DVASection13Section6OrdinaryServiceLifecycleFacts)
    (h : DVASection13Section6OrdinaryServiceLifecycleCompliant f) :
    f.ordinaryServiceFacts.serviceFacts.documentIdentity =
        f.section6LifecycleFacts.respondentServiceOrderIdentity ∧
      f.ordinaryServiceFacts.serviceFacts.personAffectedIdentity =
        f.section6LifecycleFacts.serviceFacts.respondentIdentity ∧
      f.ordinaryServiceFacts.servedPersonIdentity =
        some f.section6LifecycleFacts.serviceFacts.respondentIdentity ∧
      f.ordinaryServiceFacts.serviceFacts.serviceEventIdentity =
        f.section6LifecycleFacts.serviceFacts.serviceEventIdentity ∧
      f.ordinaryServiceFacts.serviceFacts.serviceActorFacts.actorIdentity =
        f.section6LifecycleFacts.serviceFacts.serviceActorIdentity ∧
      DVASection13ActorRouteMatchesSection6
        f.section6LifecycleFacts.serviceFacts.serviceActor
        f.ordinaryServiceFacts.serviceFacts.serviceActorFacts.route := by
  exact ⟨h.2.2.1, h.2.2.2.1, h.2.2.2.2.1, h.2.2.2.2.2.1,
    h.2.2.2.2.2.2.1, h.2.2.2.2.2.2.2⟩

theorem dva_s13_s6_ordinary_service_rejects_wrong_s6_event
    (f : DVASection13Section6OrdinaryServiceLifecycleFacts)
    (hWrong :
      f.ordinaryServiceFacts.serviceFacts.serviceEventIdentity ≠
        f.section6LifecycleFacts.serviceFacts.serviceEventIdentity) :
    ¬ DVASection13Section6OrdinaryServiceLifecycleCompliant f := by
  intro h
  exact hWrong h.2.2.2.2.2.1

theorem dva_s13_s6_ordinary_service_rejects_wrong_s6_document
    (f : DVASection13Section6OrdinaryServiceLifecycleFacts)
    (hWrong :
      f.ordinaryServiceFacts.serviceFacts.documentIdentity ≠
        f.section6LifecycleFacts.respondentServiceOrderIdentity) :
    ¬ DVASection13Section6OrdinaryServiceLifecycleCompliant f := by
  intro h
  exact hWrong h.2.2.1

theorem dva_s13_s6_ordinary_service_rejects_wrong_s6_recipient
    (f : DVASection13Section6OrdinaryServiceLifecycleFacts)
    (hWrong :
      f.ordinaryServiceFacts.servedPersonIdentity ≠
        some f.section6LifecycleFacts.serviceFacts.respondentIdentity) :
    ¬ DVASection13Section6OrdinaryServiceLifecycleCompliant f := by
  intro h
  exact hWrong h.2.2.2.2.1

theorem dva_s13_s6_ordinary_service_rejects_wrong_s6_actor
    (f : DVASection13Section6OrdinaryServiceLifecycleFacts)
    (hWrong :
      f.ordinaryServiceFacts.serviceFacts.serviceActorFacts.actorIdentity ≠
        f.section6LifecycleFacts.serviceFacts.serviceActorIdentity) :
    ¬ DVASection13Section6OrdinaryServiceLifecycleCompliant f := by
  intro h
  exact hWrong h.2.2.2.2.2.2.1



/-! ## U-235 — ordinary s 13 service of the s 6(5)(b) complainant documents

The s 6(5)(b) certified order copy and original warrant are served on the
complainant. This composition gives each document its own s 13(1)(a)
affected-recipient record, while preserving U-177's same-actor or
recipient-specific override alternatives.
-/

def DVASection6ComplainantServiceActorIdentity
    (f : DVASection6FinalOrderServiceFacts) : Nat :=
  match f.complainantServiceActorOverride with
  | none => f.serviceActorIdentity
  | some actorEvidence => actorEvidence.actorIdentity

def DVASection13ActorRouteMatchesSection6ComplainantService
    (f : DVASection6FinalOrderServiceFacts)
    (section13Route : DVASection13ServiceActorRoute) : Prop :=
  match f.complainantServiceActorOverride with
  | none => DVASection13ActorRouteMatchesSection6 f.serviceActor section13Route
  | some actorEvidence =>
      match actorEvidence.route, section13Route with
      | .clerkOfCourt, .clerk => True
      | .sheriff, .sheriff => True
      | .peaceOfficerIdentifiedByCourt, .peaceOfficer => True
      | _, _ => False

structure DVASection13Section6ComplainantOrdinaryServiceLifecycleFacts where
  section6LifecycleFacts : DVASection6FinalOrderCaptureLifecycleFacts
  section6ServicePrescribedLinkFacts : DVASection6FinalOrderServicePrescribedLinkFacts
  section6ForwardingPrescribedLinkFacts : DVASection6PoliceForwardingPrescribedLinkFacts
  section6FinalOrderPrescribedLinkFacts : DVASection6FinalOrderPrescribedLinkFacts
  complainantCopyServiceFacts : DVASection13AffectedRecipientFacts
  complainantWarrantServiceFacts : DVASection13AffectedRecipientFacts
  complainantCopyPrescribedLinkFacts : DVASection13OrdinaryServicePrescribedLinkFacts
  complainantWarrantPrescribedLinkFacts : DVASection13OrdinaryServicePrescribedLinkFacts

def DVASection13Section6ComplainantOrdinaryServiceLifecycleCompliant
    (f : DVASection13Section6ComplainantOrdinaryServiceLifecycleFacts) : Prop :=
  DVASection6FinalOrderFormPrescribedCaptureLifecycleCompliant
    f.section6LifecycleFacts f.section6ServicePrescribedLinkFacts
    f.section6ForwardingPrescribedLinkFacts f.section6FinalOrderPrescribedLinkFacts ∧
  DVASection13AffectedRecipientCompliant f.complainantCopyServiceFacts ∧
  DVASection13AffectedRecipientCompliant f.complainantWarrantServiceFacts ∧
  f.complainantCopyServiceFacts.serviceFacts.documentIdentity =
    f.section6LifecycleFacts.complainantServiceOrderIdentity ∧
  f.complainantWarrantServiceFacts.serviceFacts.documentIdentity =
    f.section6LifecycleFacts.complainantServiceWarrantIdentity ∧
  f.complainantCopyServiceFacts.serviceFacts.personAffectedIdentity =
    f.section6LifecycleFacts.serviceFacts.complainantIdentity ∧
  f.complainantWarrantServiceFacts.serviceFacts.personAffectedIdentity =
    f.section6LifecycleFacts.serviceFacts.complainantIdentity ∧
  f.complainantCopyServiceFacts.servedPersonIdentity =
    some f.section6LifecycleFacts.serviceFacts.complainantIdentity ∧
  f.complainantWarrantServiceFacts.servedPersonIdentity =
    some f.section6LifecycleFacts.serviceFacts.complainantIdentity ∧
  f.complainantCopyServiceFacts.serviceFacts.serviceEventIdentity =
    f.section6LifecycleFacts.serviceFacts.serviceEventIdentity ∧
  f.complainantWarrantServiceFacts.serviceFacts.serviceEventIdentity =
    f.section6LifecycleFacts.serviceFacts.serviceEventIdentity ∧
  f.complainantCopyServiceFacts.serviceFacts.serviceActorFacts.actorIdentity =
    DVASection6ComplainantServiceActorIdentity f.section6LifecycleFacts.serviceFacts ∧
  f.complainantWarrantServiceFacts.serviceFacts.serviceActorFacts.actorIdentity =
    DVASection6ComplainantServiceActorIdentity f.section6LifecycleFacts.serviceFacts ∧
  DVASection13ActorRouteMatchesSection6ComplainantService
    f.section6LifecycleFacts.serviceFacts
    f.complainantCopyServiceFacts.serviceFacts.serviceActorFacts.route ∧
  DVASection13ActorRouteMatchesSection6ComplainantService
    f.section6LifecycleFacts.serviceFacts
    f.complainantWarrantServiceFacts.serviceFacts.serviceActorFacts.route ∧
  DVASection13OrdinaryServicePrescribedLinked f.complainantCopyPrescribedLinkFacts ∧
  DVASection13OrdinaryServicePrescribedLinked f.complainantWarrantPrescribedLinkFacts ∧
  f.complainantCopyPrescribedLinkFacts.serviceFacts = f.complainantCopyServiceFacts ∧
  f.complainantWarrantPrescribedLinkFacts.serviceFacts = f.complainantWarrantServiceFacts

theorem dva_s13_s6_complainant_ordinary_service_uses_same_copy_warrant_recipient_and_effective_actor
    (f : DVASection13Section6ComplainantOrdinaryServiceLifecycleFacts)
    (h : DVASection13Section6ComplainantOrdinaryServiceLifecycleCompliant f) :
    f.complainantCopyServiceFacts.serviceFacts.documentIdentity =
        f.section6LifecycleFacts.complainantServiceOrderIdentity ∧
      f.complainantWarrantServiceFacts.serviceFacts.documentIdentity =
        f.section6LifecycleFacts.complainantServiceWarrantIdentity ∧
      f.complainantCopyServiceFacts.servedPersonIdentity =
        some f.section6LifecycleFacts.serviceFacts.complainantIdentity ∧
      f.complainantWarrantServiceFacts.servedPersonIdentity =
        some f.section6LifecycleFacts.serviceFacts.complainantIdentity ∧
      f.complainantCopyServiceFacts.serviceFacts.serviceActorFacts.actorIdentity =
        DVASection6ComplainantServiceActorIdentity f.section6LifecycleFacts.serviceFacts ∧
      f.complainantWarrantServiceFacts.serviceFacts.serviceActorFacts.actorIdentity =
        DVASection6ComplainantServiceActorIdentity f.section6LifecycleFacts.serviceFacts ∧
      DVASection13ActorRouteMatchesSection6ComplainantService
        f.section6LifecycleFacts.serviceFacts
        f.complainantCopyServiceFacts.serviceFacts.serviceActorFacts.route ∧
      DVASection13ActorRouteMatchesSection6ComplainantService
        f.section6LifecycleFacts.serviceFacts
        f.complainantWarrantServiceFacts.serviceFacts.serviceActorFacts.route := by
  rcases h with
    ⟨_, _, _, hCopyDocument, hWarrantDocument, _, _, hCopyRecipient,
      hWarrantRecipient, _, _, hCopyActor, hWarrantActor, hCopyRoute,
      hWarrantRoute, _, _, _, _⟩
  exact ⟨hCopyDocument, hWarrantDocument, hCopyRecipient,
    hWarrantRecipient, hCopyActor, hWarrantActor, hCopyRoute, hWarrantRoute⟩

theorem dva_s13_s6_complainant_ordinary_service_rejects_detached_copy_prescribed_facts
    (f : DVASection13Section6ComplainantOrdinaryServiceLifecycleFacts)
    (hDetached :
      f.complainantCopyPrescribedLinkFacts.serviceFacts ≠
        f.complainantCopyServiceFacts) :
    ¬ DVASection13Section6ComplainantOrdinaryServiceLifecycleCompliant f := by
  intro h
  rcases h with ⟨_, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, hCopySame, _⟩
  exact hDetached hCopySame

theorem dva_s13_s6_complainant_ordinary_service_rejects_detached_warrant_prescribed_facts
    (f : DVASection13Section6ComplainantOrdinaryServiceLifecycleFacts)
    (hDetached :
      f.complainantWarrantPrescribedLinkFacts.serviceFacts ≠
        f.complainantWarrantServiceFacts) :
    ¬ DVASection13Section6ComplainantOrdinaryServiceLifecycleCompliant f := by
  intro h
  rcases h with ⟨_, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, hWarrantSame⟩
  exact hDetached hWarrantSame

theorem dva_s13_s6_complainant_ordinary_service_requires_copy_prescribed_evidence
    (f : DVASection13Section6ComplainantOrdinaryServiceLifecycleFacts)
    (h : DVASection13Section6ComplainantOrdinaryServiceLifecycleCompliant f)
    (hImmediate : f.complainantCopyServiceFacts.serviceFacts.serviceEffectedImmediately) :
    f.complainantCopyPrescribedLinkFacts.prescribedMannerEvidence.useSite =
        .section13OrdinaryServiceManner ∧
      f.complainantCopyPrescribedLinkFacts.prescribedMannerEvidence.eventIdentity =
        f.complainantCopyServiceFacts.serviceFacts.serviceEventIdentity ∧
      f.complainantCopyPrescribedLinkFacts.prescribedMannerEvidence.matterIdentity =
        f.complainantCopyServiceFacts.serviceFacts.documentIdentity := by
  rcases h with ⟨_, _, _, _, _, _, _, _, _, _, _, _, _, _, _, hCopyLinked, _, hCopySame, _⟩
  have hLinkedImmediate :
      f.complainantCopyPrescribedLinkFacts.serviceFacts.serviceFacts.serviceEffectedImmediately := by
    simpa only [← hCopySame] using hImmediate
  simpa only [← hCopySame] using
    (dva_s13_1_a_service_requires_prescribed_manner_evidence
      f.complainantCopyPrescribedLinkFacts hCopyLinked hLinkedImmediate)

theorem dva_s13_s6_complainant_ordinary_service_requires_warrant_prescribed_evidence
    (f : DVASection13Section6ComplainantOrdinaryServiceLifecycleFacts)
    (h : DVASection13Section6ComplainantOrdinaryServiceLifecycleCompliant f)
    (hImmediate : f.complainantWarrantServiceFacts.serviceFacts.serviceEffectedImmediately) :
    f.complainantWarrantPrescribedLinkFacts.prescribedMannerEvidence.useSite =
        .section13OrdinaryServiceManner ∧
      f.complainantWarrantPrescribedLinkFacts.prescribedMannerEvidence.eventIdentity =
        f.complainantWarrantServiceFacts.serviceFacts.serviceEventIdentity ∧
      f.complainantWarrantPrescribedLinkFacts.prescribedMannerEvidence.matterIdentity =
        f.complainantWarrantServiceFacts.serviceFacts.documentIdentity := by
  rcases h with ⟨_, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, hWarrantLinked, _, hWarrantSame⟩
  have hLinkedImmediate :
      f.complainantWarrantPrescribedLinkFacts.serviceFacts.serviceFacts.serviceEffectedImmediately := by
    simpa only [← hWarrantSame] using hImmediate
  simpa only [← hWarrantSame] using
    (dva_s13_1_a_service_requires_prescribed_manner_evidence
      f.complainantWarrantPrescribedLinkFacts hWarrantLinked hLinkedImmediate)

theorem dva_s13_s6_complainant_ordinary_service_rejects_wrong_copy_document
    (f : DVASection13Section6ComplainantOrdinaryServiceLifecycleFacts)
    (hWrong :
      f.complainantCopyServiceFacts.serviceFacts.documentIdentity ≠
        f.section6LifecycleFacts.complainantServiceOrderIdentity) :
    ¬ DVASection13Section6ComplainantOrdinaryServiceLifecycleCompliant f := by
  intro h
  exact hWrong h.2.2.2.1

theorem dva_s13_s6_complainant_ordinary_service_rejects_wrong_warrant_document
    (f : DVASection13Section6ComplainantOrdinaryServiceLifecycleFacts)
    (hWrong :
      f.complainantWarrantServiceFacts.serviceFacts.documentIdentity ≠
        f.section6LifecycleFacts.complainantServiceWarrantIdentity) :
    ¬ DVASection13Section6ComplainantOrdinaryServiceLifecycleCompliant f := by
  intro h
  exact hWrong h.2.2.2.2.1

theorem dva_s13_s6_complainant_ordinary_service_rejects_wrong_recipient
    (f : DVASection13Section6ComplainantOrdinaryServiceLifecycleFacts)
    (hWrong :
      f.complainantCopyServiceFacts.servedPersonIdentity ≠
        some f.section6LifecycleFacts.serviceFacts.complainantIdentity) :
    ¬ DVASection13Section6ComplainantOrdinaryServiceLifecycleCompliant f := by
  intro h
  exact hWrong h.2.2.2.2.2.2.2.1

theorem dva_s13_s6_complainant_ordinary_service_rejects_wrong_effective_actor
    (f : DVASection13Section6ComplainantOrdinaryServiceLifecycleFacts)
    (hWrong :
      f.complainantCopyServiceFacts.serviceFacts.serviceActorFacts.actorIdentity ≠
        DVASection6ComplainantServiceActorIdentity f.section6LifecycleFacts.serviceFacts) :
    ¬ DVASection13Section6ComplainantOrdinaryServiceLifecycleCompliant f := by
  intro h
  exact hWrong h.2.2.2.2.2.2.2.2.2.2.2.1


end DomesticViolenceAct
