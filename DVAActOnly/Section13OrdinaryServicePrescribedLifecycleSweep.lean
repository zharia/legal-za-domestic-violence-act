import DVAActOnly.Section13Section5LifecycleJoin
import DVAActOnly.Section13Section6LifecycleJoin

namespace DomesticViolenceAct

/-!
# Batch 16B/16E — prescribed-use evidence closure for ordinary-service joins

The underlying s 5/s 6 lifecycle joins already bind document, party, event
and actor. These wrappers add the typed s 1 prescribed-manner evidence to
the exact same ordinary-service facts. Conditional s 5(4)(a) clerk-directed
service remains conditional: no prescribed-service evidence is demanded
when the statutory service trigger is absent.
-/

/-! ## U-243 — s 6(5)(a) respondent-side original order -/

structure DVASection13Section6RespondentOrdinaryPrescribedLifecycleFacts where
  lifecycleFacts : DVASection13Section6OrdinaryServiceLifecycleFacts
  prescribedFacts : DVASection13OrdinaryServicePrescribedLinkFacts

def DVASection13Section6RespondentOrdinaryPrescribedLifecycleCompliant
    (f : DVASection13Section6RespondentOrdinaryPrescribedLifecycleFacts) : Prop :=
  DVASection13Section6OrdinaryServiceLifecycleCompliant f.lifecycleFacts ∧
  DVASection13OrdinaryServicePrescribedLinked f.prescribedFacts ∧
  f.prescribedFacts.serviceFacts = f.lifecycleFacts.ordinaryServiceFacts

theorem dva_s13_s6_respondent_ordinary_requires_same_prescribed_service_facts
    (f : DVASection13Section6RespondentOrdinaryPrescribedLifecycleFacts)
    (h : DVASection13Section6RespondentOrdinaryPrescribedLifecycleCompliant f) :
    f.prescribedFacts.serviceFacts = f.lifecycleFacts.ordinaryServiceFacts :=
  h.2.2

theorem dva_s13_s6_respondent_ordinary_requires_prescribed_manner_evidence
    (f : DVASection13Section6RespondentOrdinaryPrescribedLifecycleFacts)
    (h : DVASection13Section6RespondentOrdinaryPrescribedLifecycleCompliant f)
    (hImmediate : f.lifecycleFacts.ordinaryServiceFacts.serviceFacts.serviceEffectedImmediately) :
    f.prescribedFacts.prescribedMannerEvidence.useSite =
        .section13OrdinaryServiceManner ∧
      f.prescribedFacts.prescribedMannerEvidence.eventIdentity =
        f.lifecycleFacts.ordinaryServiceFacts.serviceFacts.serviceEventIdentity ∧
      f.prescribedFacts.prescribedMannerEvidence.matterIdentity =
        f.lifecycleFacts.ordinaryServiceFacts.serviceFacts.documentIdentity := by
  have hLinkedImmediate :
      f.prescribedFacts.serviceFacts.serviceFacts.serviceEffectedImmediately := by
    simpa only [h.2.2] using hImmediate
  have hEvidence :=
    dva_s13_1_a_service_requires_prescribed_manner_evidence
      f.prescribedFacts h.2.1 hLinkedImmediate
  simpa only [h.2.2] using hEvidence

theorem dva_s13_s6_respondent_ordinary_rejects_detached_prescribed_facts
    (f : DVASection13Section6RespondentOrdinaryPrescribedLifecycleFacts)
    (hDetached :
      f.prescribedFacts.serviceFacts ≠ f.lifecycleFacts.ordinaryServiceFacts) :
    ¬ DVASection13Section6RespondentOrdinaryPrescribedLifecycleCompliant f := by
  intro h
  exact hDetached h.2.2

/-! ## U-244 — s 5(2)/(3)(a) respondent-side interim order -/

structure DVASection13Section5RespondentOrdinaryPrescribedLifecycleFacts where
  lifecycleFacts : DVASection13Section5OrdinaryServiceLifecycleFacts
  prescribedFacts : DVASection13OrdinaryServicePrescribedLinkFacts

def DVASection13Section5RespondentOrdinaryPrescribedLifecycleCompliant
    (f : DVASection13Section5RespondentOrdinaryPrescribedLifecycleFacts) : Prop :=
  DVASection13Section5OrdinaryServiceLifecycleCompliant f.lifecycleFacts ∧
  DVASection13OrdinaryServicePrescribedLinked f.prescribedFacts ∧
  f.prescribedFacts.serviceFacts = f.lifecycleFacts.ordinaryServiceFacts

theorem dva_s13_s5_respondent_ordinary_requires_prescribed_manner_evidence
    (f : DVASection13Section5RespondentOrdinaryPrescribedLifecycleFacts)
    (h : DVASection13Section5RespondentOrdinaryPrescribedLifecycleCompliant f)
    (hImmediate : f.lifecycleFacts.ordinaryServiceFacts.serviceFacts.serviceEffectedImmediately) :
    f.prescribedFacts.prescribedMannerEvidence.useSite =
        .section13OrdinaryServiceManner ∧
      f.prescribedFacts.prescribedMannerEvidence.eventIdentity =
        f.lifecycleFacts.ordinaryServiceFacts.serviceFacts.serviceEventIdentity ∧
      f.prescribedFacts.prescribedMannerEvidence.matterIdentity =
        f.lifecycleFacts.ordinaryServiceFacts.serviceFacts.documentIdentity := by
  have hLinkedImmediate :
      f.prescribedFacts.serviceFacts.serviceFacts.serviceEffectedImmediately := by
    simpa only [h.2.2] using hImmediate
  have hEvidence :=
    dva_s13_1_a_service_requires_prescribed_manner_evidence
      f.prescribedFacts h.2.1 hLinkedImmediate
  simpa only [h.2.2] using hEvidence

theorem dva_s13_s5_respondent_ordinary_rejects_detached_prescribed_facts
    (f : DVASection13Section5RespondentOrdinaryPrescribedLifecycleFacts)
    (hDetached :
      f.prescribedFacts.serviceFacts ≠ f.lifecycleFacts.ordinaryServiceFacts) :
    ¬ DVASection13Section5RespondentOrdinaryPrescribedLifecycleCompliant f := by
  intro h
  exact hDetached h.2.2

/-! ## U-245 — s 5(4)(a) clerk-directed show-cause notice -/

structure DVASection13Section5NoOrderNoticePrescribedLifecycleFacts where
  lifecycleFacts : DVASection13Section5NoOrderOrdinaryServiceLifecycleFacts
  prescribedFacts : DVASection13OrdinaryServicePrescribedLinkFacts

def DVASection13Section5NoOrderNoticePrescribedLifecycleCompliant
    (f : DVASection13Section5NoOrderNoticePrescribedLifecycleFacts) : Prop :=
  DVASection13Section5NoOrderOrdinaryServiceLifecycleCompliant f.lifecycleFacts ∧
  (f.lifecycleFacts.servicePrescribedLinkFacts.serviceFacts.courtDirectedClerkToCauseRespondentService →
    (DVASection13OrdinaryServicePrescribedLinked f.prescribedFacts ∧
      f.prescribedFacts.serviceFacts = f.lifecycleFacts.ordinaryServiceFacts))

theorem dva_s13_s5_no_order_notice_requires_prescribed_manner_evidence
    (f : DVASection13Section5NoOrderNoticePrescribedLifecycleFacts)
    (h : DVASection13Section5NoOrderNoticePrescribedLifecycleCompliant f)
    (hDirected : f.lifecycleFacts.servicePrescribedLinkFacts.serviceFacts.courtDirectedClerkToCauseRespondentService)
    (hImmediate : f.lifecycleFacts.ordinaryServiceFacts.serviceFacts.serviceEffectedImmediately) :
    f.prescribedFacts.prescribedMannerEvidence.useSite =
        .section13OrdinaryServiceManner ∧
      f.prescribedFacts.prescribedMannerEvidence.eventIdentity =
        f.lifecycleFacts.ordinaryServiceFacts.serviceFacts.serviceEventIdentity ∧
      f.prescribedFacts.prescribedMannerEvidence.matterIdentity =
        f.lifecycleFacts.ordinaryServiceFacts.serviceFacts.documentIdentity := by
  have hLinked := (h.2 hDirected).1
  have hSame := (h.2 hDirected).2
  have hLinkedImmediate :
      f.prescribedFacts.serviceFacts.serviceFacts.serviceEffectedImmediately := by
    simpa only [hSame] using hImmediate
  have hEvidence :=
    dva_s13_1_a_service_requires_prescribed_manner_evidence
      f.prescribedFacts hLinked hLinkedImmediate
  simpa only [hSame] using hEvidence

theorem dva_s13_s5_no_order_notice_rejects_detached_prescribed_facts
    (f : DVASection13Section5NoOrderNoticePrescribedLifecycleFacts)
    (hDirected : f.lifecycleFacts.servicePrescribedLinkFacts.serviceFacts.courtDirectedClerkToCauseRespondentService)
    (hDetached :
      f.prescribedFacts.serviceFacts ≠ f.lifecycleFacts.ordinaryServiceFacts) :
    ¬ DVASection13Section5NoOrderNoticePrescribedLifecycleCompliant f := by
  intro h
  exact hDetached (h.2 hDirected).2

/-! ## U-246 — s 5(4)(a) application and affidavit packet -/

structure DVASection13Section5NoOrderApplicationPacketPrescribedLifecycleFacts where
  lifecycleFacts : DVASection13Section5NoOrderApplicationPacketServiceLifecycleFacts
  prescribedFacts : DVASection13OrdinaryServicePrescribedLinkFacts

def DVASection13Section5NoOrderApplicationPacketPrescribedLifecycleCompliant
    (f : DVASection13Section5NoOrderApplicationPacketPrescribedLifecycleFacts) : Prop :=
  DVASection13Section5NoOrderApplicationPacketServiceLifecycleCompliant f.lifecycleFacts ∧
  (f.lifecycleFacts.noOrderLifecycleFacts.servicePrescribedLinkFacts.serviceFacts.courtDirectedClerkToCauseRespondentService →
    (DVASection13OrdinaryServicePrescribedLinked f.prescribedFacts ∧
      f.prescribedFacts.serviceFacts = f.lifecycleFacts.applicationPacketServiceFacts))

theorem dva_s13_s5_no_order_application_packet_requires_prescribed_manner_evidence
    (f : DVASection13Section5NoOrderApplicationPacketPrescribedLifecycleFacts)
    (h : DVASection13Section5NoOrderApplicationPacketPrescribedLifecycleCompliant f)
    (hDirected : f.lifecycleFacts.noOrderLifecycleFacts.servicePrescribedLinkFacts.serviceFacts.courtDirectedClerkToCauseRespondentService)
    (hImmediate : f.lifecycleFacts.applicationPacketServiceFacts.serviceFacts.serviceEffectedImmediately) :
    f.prescribedFacts.prescribedMannerEvidence.useSite =
        .section13OrdinaryServiceManner ∧
      f.prescribedFacts.prescribedMannerEvidence.eventIdentity =
        f.lifecycleFacts.applicationPacketServiceFacts.serviceFacts.serviceEventIdentity ∧
      f.prescribedFacts.prescribedMannerEvidence.matterIdentity =
        f.lifecycleFacts.applicationPacketServiceFacts.serviceFacts.documentIdentity := by
  have hLinked := (h.2 hDirected).1
  have hSame := (h.2 hDirected).2
  have hLinkedImmediate :
      f.prescribedFacts.serviceFacts.serviceFacts.serviceEffectedImmediately := by
    simpa only [hSame] using hImmediate
  have hEvidence :=
    dva_s13_1_a_service_requires_prescribed_manner_evidence
      f.prescribedFacts hLinked hLinkedImmediate
  simpa only [hSame] using hEvidence

theorem dva_s13_s5_no_order_application_packet_rejects_detached_prescribed_facts
    (f : DVASection13Section5NoOrderApplicationPacketPrescribedLifecycleFacts)
    (hDirected : f.lifecycleFacts.noOrderLifecycleFacts.servicePrescribedLinkFacts.serviceFacts.courtDirectedClerkToCauseRespondentService)
    (hDetached :
      f.prescribedFacts.serviceFacts ≠ f.lifecycleFacts.applicationPacketServiceFacts) :
    ¬ DVASection13Section5NoOrderApplicationPacketPrescribedLifecycleCompliant f := by
  intro h
  exact hDetached (h.2 hDirected).2

end DomesticViolenceAct
