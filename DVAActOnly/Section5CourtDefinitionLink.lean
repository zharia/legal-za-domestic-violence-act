import DVAActOnly.Court
import DVAActOnly.Section5And6ProtectionOrders
import DVAActOnly.Section5ChildInvestigation

namespace DomesticViolenceAct

/-!
# Current DVA section 1 court qualification consumed by section 5

The active section 5 predicates now carry the DVA-defined court facts
directly. This module exposes the qualification and identity projections
for the s 5(1) consideration duty, both s 5(1A) child-investigation routes,
and the s 5(2) interim-order threshold. It does not duplicate or weaken
those predicates.
-/

structure DVASection5ConsiderationCourtLinkFacts where
  considerationFacts : DVASection5ApplicationConsiderationFacts

def DVASection5ConsiderationCourtLinked
    (f : DVASection5ConsiderationCourtLinkFacts) : Prop :=
  DVASection5ApplicationConsiderationDutySatisfied f.considerationFacts

theorem dva_s5_1_consideration_requires_current_DVA_court
    (f : DVASection5ConsiderationCourtLinkFacts)
    (h : DVASection5ConsiderationCourtLinked f) :
    DVASection1CourtQualifies f.considerationFacts.courtFacts :=
  (dva_s5_1_consideration_requires_same_qualified_DVA_court
    f.considerationFacts h).1

theorem dva_s5_1_consideration_uses_same_application_court
    (f : DVASection5ConsiderationCourtLinkFacts)
    (h : DVASection5ConsiderationCourtLinked f) :
    f.considerationFacts.consideringCourtIdentity =
      f.considerationFacts.courtFacts.courtIdentity :=
  (dva_s5_1_consideration_requires_same_qualified_DVA_court
    f.considerationFacts h).2

structure DVASection5InterimOrderCourtLinkFacts where
  orderFacts : DVASection5InterimProtectionOrderFacts

def DVASection5InterimOrderCourtLinked
    (f : DVASection5InterimOrderCourtLinkFacts) : Prop :=
  DVASection5InterimProtectionOrderDutyApplies f.orderFacts ∧
  DVASection5InterimProtectionOrderCompliant f.orderFacts

theorem dva_s5_2_interim_order_requires_current_DVA_court
    (f : DVASection5InterimOrderCourtLinkFacts)
    (h : DVASection5InterimOrderCourtLinked f) :
    DVASection1CourtQualifies f.orderFacts.applicationCourtFacts :=
  (dva_s5_2_interim_order_requires_same_qualified_DVA_court
    f.orderFacts h.1).1

theorem dva_s5_2_interim_order_uses_same_application_and_decision_court
    (f : DVASection5InterimOrderCourtLinkFacts)
    (h : DVASection5InterimOrderCourtLinked f) :
    f.orderFacts.applicationCourtIdentity =
      f.orderFacts.applicationCourtFacts.courtIdentity :=
  (dva_s5_2_interim_order_requires_same_qualified_DVA_court
    f.orderFacts h.1).2

theorem dva_s5_2_linked_compliance_issues_interim_order
    (f : DVASection5InterimOrderCourtLinkFacts)
    (h : DVASection5InterimOrderCourtLinked f) :
    f.orderFacts.interimProtectionOrderIssued :=
  (h.2 h.1).1

structure DVASection5FamilyAdvocateCourtLinkFacts where
  investigationFacts : DVASection5FamilyAdvocateInvestigationFacts

def DVASection5FamilyAdvocateCourtLinked
    (f : DVASection5FamilyAdvocateCourtLinkFacts) : Prop :=
  DVASection5FamilyAdvocateInvestigationQualifies f.investigationFacts

theorem dva_s5_1a_a_family_advocate_requires_current_DVA_court
    (f : DVASection5FamilyAdvocateCourtLinkFacts)
    (h : DVASection5FamilyAdvocateCourtLinked f) :
    DVASection1CourtQualifies f.investigationFacts.applicationCourtFacts ∧
      f.investigationFacts.applicationCourtIdentity =
        f.investigationFacts.applicationCourtFacts.courtIdentity :=
  dva_s5_1a_a_requires_qualified_DVA_court f.investigationFacts h

theorem dva_s5_1a_a_family_advocate_uses_same_application_investigation_court
    (f : DVASection5FamilyAdvocateCourtLinkFacts)
    (h : DVASection5FamilyAdvocateCourtLinked f) :
    f.investigationFacts.applicationCourtIdentity =
      f.investigationFacts.investigationCourtIdentity :=
  (dva_s5_1a_a_binds_same_child_and_court f.investigationFacts h).1

structure DVASection5DesignatedSocialWorkerCourtLinkFacts where
  investigationFacts : DVASection5DesignatedSocialWorkerInvestigationFacts

def DVASection5DesignatedSocialWorkerCourtLinked
    (f : DVASection5DesignatedSocialWorkerCourtLinkFacts) : Prop :=
  DVASection5DesignatedSocialWorkerInvestigationQualifies f.investigationFacts

theorem dva_s5_1a_b_social_worker_requires_current_DVA_court
    (f : DVASection5DesignatedSocialWorkerCourtLinkFacts)
    (h : DVASection5DesignatedSocialWorkerCourtLinked f) :
    DVASection1CourtQualifies f.investigationFacts.applicationCourtFacts ∧
      f.investigationFacts.applicationCourtIdentity =
        f.investigationFacts.applicationCourtFacts.courtIdentity :=
  dva_s5_1a_b_requires_qualified_DVA_court f.investigationFacts h

theorem dva_s5_1a_b_social_worker_uses_same_application_investigation_court
    (f : DVASection5DesignatedSocialWorkerCourtLinkFacts)
    (h : DVASection5DesignatedSocialWorkerCourtLinked f) :
    f.investigationFacts.applicationCourtIdentity =
      f.investigationFacts.investigationCourtIdentity :=
  (dva_s5_1a_b_binds_same_child_and_court f.investigationFacts h).1

end DomesticViolenceAct
