import DVAActOnly.Court
import DVAActOnly.Section5And6ProtectionOrders
import DVAActOnly.Section5ChildInvestigation

namespace DomesticViolenceAct

/-!
# Current DVA section 1 court definition → section 5(1), 5(1A) and 5(2)

The current DVA-defined court is required for the court considering the
section 4 application, deciding whether to cause a child investigation, and
exercising the section 5(2) interim-order power. This module composes the
active predicates with the current section 1 court class. Identity values
are model correlation tokens; they do not authenticate a real court or
establish territorial jurisdiction.
-/

/-- Section 5(1): the court considering the received application is the
same qualifying DVA court that performs the consideration. -/
structure DVASection5ConsiderationCourtLinkFacts where
  considerationFacts : DVASection5ApplicationConsiderationFacts
  applicationCourtFacts : DVASection1CourtFacts
  decisionCourtIdentity : Nat

def DVASection5ConsiderationCourtLinked
    (f : DVASection5ConsiderationCourtLinkFacts) : Prop :=
  DVASection1CourtQualifies f.applicationCourtFacts ∧
  f.decisionCourtIdentity = f.applicationCourtFacts.courtIdentity ∧
  DVASection5ApplicationConsiderationDutySatisfied f.considerationFacts

theorem dva_s5_1_consideration_requires_current_DVA_court
    (f : DVASection5ConsiderationCourtLinkFacts)
    (h : DVASection5ConsiderationCourtLinked f) :
    DVASection1CourtQualifies f.applicationCourtFacts :=
  h.1

theorem dva_s5_1_consideration_uses_same_application_court
    (f : DVASection5ConsiderationCourtLinkFacts)
    (h : DVASection5ConsiderationCourtLinked f) :
    f.decisionCourtIdentity = f.applicationCourtFacts.courtIdentity :=
  h.2.1

/-- Section 5(2): the application and interim-order decision use one
current DVA-defined court. The existing three cumulative statutory
thresholds and mandatory order consequence remain unchanged. -/
structure DVASection5InterimOrderCourtLinkFacts where
  orderFacts : DVASection5InterimProtectionOrderFacts
  applicationCourtFacts : DVASection1CourtFacts
  applicationCourtIdentity : Nat
  decisionCourtIdentity : Nat

def DVASection5InterimOrderCourtLinked
    (f : DVASection5InterimOrderCourtLinkFacts) : Prop :=
  DVASection1CourtQualifies f.applicationCourtFacts ∧
  f.applicationCourtIdentity = f.applicationCourtFacts.courtIdentity ∧
  f.decisionCourtIdentity = f.applicationCourtIdentity ∧
  DVASection5InterimProtectionOrderDutyApplies f.orderFacts ∧
  DVASection5InterimProtectionOrderCompliant f.orderFacts

theorem dva_s5_2_interim_order_requires_current_DVA_court
    (f : DVASection5InterimOrderCourtLinkFacts)
    (h : DVASection5InterimOrderCourtLinked f) :
    DVASection1CourtQualifies f.applicationCourtFacts :=
  h.1

theorem dva_s5_2_interim_order_uses_same_application_and_decision_court
    (f : DVASection5InterimOrderCourtLinkFacts)
    (h : DVASection5InterimOrderCourtLinked f) :
    f.applicationCourtIdentity = f.applicationCourtFacts.courtIdentity ∧
    f.decisionCourtIdentity = f.applicationCourtIdentity :=
  ⟨h.2.1,h.2.2.1⟩

theorem dva_s5_2_linked_compliance_issues_interim_order
    (f : DVASection5InterimOrderCourtLinkFacts)
    (h : DVASection5InterimOrderCourtLinked f) :
    f.orderFacts.interimProtectionOrderIssued :=
  ((h.2.2.2.2) h.2.2.2.1).1

/-- Section 5(1A)(a): Family Advocate investigation, with the application
and investigation tied to the same current DVA-defined court. -/
structure DVASection5FamilyAdvocateCourtLinkFacts where
  investigationFacts : DVASection5FamilyAdvocateInvestigationFacts
  courtFacts : DVASection1CourtFacts

def DVASection5FamilyAdvocateCourtLinked
    (f : DVASection5FamilyAdvocateCourtLinkFacts) : Prop :=
  DVASection1CourtQualifies f.courtFacts ∧
  f.investigationFacts.applicationCourtIdentity = f.courtFacts.courtIdentity ∧
  f.investigationFacts.investigationCourtIdentity = f.courtFacts.courtIdentity ∧
  DVASection5FamilyAdvocateInvestigationQualifies f.investigationFacts

theorem dva_s5_1a_a_family_advocate_requires_current_DVA_court
    (f : DVASection5FamilyAdvocateCourtLinkFacts)
    (h : DVASection5FamilyAdvocateCourtLinked f) :
    DVASection1CourtQualifies f.courtFacts :=
  h.1

theorem dva_s5_1a_a_family_advocate_uses_same_application_investigation_court
    (f : DVASection5FamilyAdvocateCourtLinkFacts)
    (h : DVASection5FamilyAdvocateCourtLinked f) :
    f.investigationFacts.applicationCourtIdentity = f.courtFacts.courtIdentity ∧
    f.investigationFacts.investigationCourtIdentity = f.courtFacts.courtIdentity :=
  ⟨h.2.1,h.2.2.1⟩

/-- Section 5(1A)(b): designated social-worker investigation, with the
application and investigation tied to the same current DVA-defined court. -/
structure DVASection5DesignatedSocialWorkerCourtLinkFacts where
  investigationFacts : DVASection5DesignatedSocialWorkerInvestigationFacts
  courtFacts : DVASection1CourtFacts

def DVASection5DesignatedSocialWorkerCourtLinked
    (f : DVASection5DesignatedSocialWorkerCourtLinkFacts) : Prop :=
  DVASection1CourtQualifies f.courtFacts ∧
  f.investigationFacts.applicationCourtIdentity = f.courtFacts.courtIdentity ∧
  f.investigationFacts.investigationCourtIdentity = f.courtFacts.courtIdentity ∧
  DVASection5DesignatedSocialWorkerInvestigationQualifies f.investigationFacts

theorem dva_s5_1a_b_social_worker_requires_current_DVA_court
    (f : DVASection5DesignatedSocialWorkerCourtLinkFacts)
    (h : DVASection5DesignatedSocialWorkerCourtLinked f) :
    DVASection1CourtQualifies f.courtFacts :=
  h.1

theorem dva_s5_1a_b_social_worker_uses_same_application_investigation_court
    (f : DVASection5DesignatedSocialWorkerCourtLinkFacts)
    (h : DVASection5DesignatedSocialWorkerCourtLinked f) :
    f.investigationFacts.applicationCourtIdentity = f.courtFacts.courtIdentity ∧
    f.investigationFacts.investigationCourtIdentity = f.courtFacts.courtIdentity :=
  ⟨h.2.1,h.2.2.1⟩

private def s5CourtFixture : DVASection1CourtFacts :=
  { courtIdentity := 10
    magistratesCourtForDistrictContemplatedUnderReferencedAct := True }

private def s5NonQualifyingCourtFixture : DVASection1CourtFacts :=
  { courtIdentity := 10
    magistratesCourtForDistrictContemplatedUnderReferencedAct := False }

private def s5ConsiderationFixture : DVASection5ConsiderationCourtLinkFacts :=
  { considerationFacts := {
      applicationReceived := True
      courtConsideredAsSoonAsReasonablyPossible := True }
    applicationCourtFacts := s5CourtFixture
    decisionCourtIdentity := 10 }

example : DVASection5ConsiderationCourtLinked s5ConsiderationFixture := by
  simp [DVASection5ConsiderationCourtLinked,
    DVASection5ApplicationConsiderationDutySatisfied,
    s5ConsiderationFixture,s5CourtFixture,DVASection1CourtQualifies]

example : ¬ DVASection5ConsiderationCourtLinked
    { s5ConsiderationFixture with applicationCourtFacts := s5NonQualifyingCourtFixture } := by
  simp [DVASection5ConsiderationCourtLinked,
    DVASection5ApplicationConsiderationDutySatisfied,
    s5ConsiderationFixture,s5NonQualifyingCourtFixture,DVASection1CourtQualifies]

example : ¬ DVASection5ConsiderationCourtLinked
    { s5ConsiderationFixture with decisionCourtIdentity := 99 } := by
  simp [DVASection5ConsiderationCourtLinked,
    DVASection5ApplicationConsiderationDutySatisfied,
    s5ConsiderationFixture,s5CourtFixture,DVASection1CourtQualifies]

private def s5FamilyAdvocateInvestigationFixture :
    DVASection5FamilyAdvocateInvestigationFacts :=
  { applicationMadeUnderDVASection4_1b := True
    circumstancesPermit := True
    applicationCourtIdentity := 10
    investigationCourtIdentity := 10
    childIdentity := 20
    childIdentityInProceedings := 20
    childAgeInYears := 12
    childAffectedByProceedings := True
    familyAdvocateIdentity := 30
    familyAdvocateQualificationUnderReferencedAct := True
    familyAdvocateAreaContainsApplicationCourt := True
    courtCausedInvestigation := True }

private def s5SocialWorkerInvestigationFixture :
    DVASection5DesignatedSocialWorkerInvestigationFacts :=
  { applicationMadeUnderDVASection4_1b := True
    circumstancesPermit := True
    applicationCourtIdentity := 10
    investigationCourtIdentity := 10
    childIdentity := 21
    childIdentityInProceedings := 21
    childAgeInYears := 10
    childInvolvedOrAffectedByProceedings := True
    courtAppearsChildInNeedOfCareAndProtection := True
    designatedSocialWorkerIdentity := 31
    designatedSocialWorkerQualificationUnderReferencedActSection47 := True
    courtCausedInvestigation := True }

example : DVASection5FamilyAdvocateCourtLinked
    { investigationFacts := s5FamilyAdvocateInvestigationFixture
      courtFacts := s5CourtFixture } := by
  simp [DVASection5FamilyAdvocateCourtLinked,
    DVASection5FamilyAdvocateInvestigationQualifies,
    DVASection1CourtQualifies,s5FamilyAdvocateInvestigationFixture,
    s5CourtFixture,DVASection1Child]

example : ¬ DVASection5FamilyAdvocateCourtLinked
    { investigationFacts := s5FamilyAdvocateInvestigationFixture
      courtFacts := s5NonQualifyingCourtFixture } := by
  simp [DVASection5FamilyAdvocateCourtLinked,
    DVASection5FamilyAdvocateInvestigationQualifies,
    DVASection1CourtQualifies,s5FamilyAdvocateInvestigationFixture,
    s5NonQualifyingCourtFixture,DVASection1Child]

example : DVASection5DesignatedSocialWorkerCourtLinked
    { investigationFacts := s5SocialWorkerInvestigationFixture
      courtFacts := s5CourtFixture } := by
  simp [DVASection5DesignatedSocialWorkerCourtLinked,
    DVASection5DesignatedSocialWorkerInvestigationQualifies,
    DVASection1CourtQualifies,s5SocialWorkerInvestigationFixture,
    s5CourtFixture,DVASection1Child]

example : ¬ DVASection5DesignatedSocialWorkerCourtLinked
    { investigationFacts := s5SocialWorkerInvestigationFixture
      courtFacts := s5NonQualifyingCourtFixture } := by
  simp [DVASection5DesignatedSocialWorkerCourtLinked,
    DVASection5DesignatedSocialWorkerInvestigationQualifies,
    DVASection1CourtQualifies,s5SocialWorkerInvestigationFixture,
    s5NonQualifyingCourtFixture,DVASection1Child]

end DomesticViolenceAct
