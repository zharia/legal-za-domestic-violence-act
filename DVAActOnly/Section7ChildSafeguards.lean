import DVAActOnly.Definitions
import DVAActOnly.Relationships
import DVAActOnly.Court
import DVAActOnly.ProtectionOrder

namespace DomesticViolenceAct

/-!
# DVA section 7(5)(c) and 7(6): child address protection and contact

Section 7(5)(c) prohibits disclosure of the physical, home and work
addresses of a complainant or related person who is a child until a
children's court inquiry has been held. It does not name study addresses
or contact details in this paragraph; those are not added here.

Section 7(6) permits the court, if satisfied that it is in the best
interests of any child, to refuse respondent contact or order contact on
conditions it considers appropriate. The two outcomes remain discretionary.

The children's court inquiry is represented only as the DVA's stated
event. No Children's Act procedure or external child-law test is imported.
-/

inductive DVASection7ChildAddressProtectedPersonRole
  | complainant
  | relatedPerson
  deriving DecidableEq, Repr

structure DVASection7ChildAddressNonDisclosureFacts where
  protectionOrderIdentity : Nat
  disclosureProtectionOrderIdentity : Nat
  orderComplainantIdentity : Nat
  orderProtectedPersonIdentity : Nat
  protectedPersonRole : DVASection7ChildAddressProtectedPersonRole
  complainantIdentity : Nat
  protectedPersonIdentity : Nat
  relatedPersonEvidence : Option DVASection1RelatedPersonEvidence
  childAgeInYears : Nat
  childrenCourtInquiryHeld : Prop
  physicalAddressDisclosed : Prop
  homeAddressDisclosed : Prop
  workAddressDisclosed : Prop

def DVASection7ChildAddressProtectedPersonQualifies
    (f : DVASection7ChildAddressNonDisclosureFacts) : Prop :=
  match f.protectedPersonRole with
  | .complainant =>
      f.protectedPersonIdentity = f.complainantIdentity
  | .relatedPerson =>
      ∃ relatedFacts,
        f.relatedPersonEvidence = some relatedFacts ∧
        relatedFacts.complainantIdentity = f.complainantIdentity ∧
        relatedFacts.relatedPersonIdentity = f.protectedPersonIdentity ∧
        DVASection1RelatedPersonEstablished relatedFacts

def DVASection7ChildAddressNonDisclosureCompliant
    (f : DVASection7ChildAddressNonDisclosureFacts) : Prop :=
  f.disclosureProtectionOrderIdentity = f.protectionOrderIdentity ∧
  f.orderComplainantIdentity = f.complainantIdentity ∧
  f.orderProtectedPersonIdentity = f.protectedPersonIdentity ∧
  DVASection1Child f.childAgeInYears ∧
  DVASection7ChildAddressProtectedPersonQualifies f ∧
  (f.childrenCourtInquiryHeld ∨
    (¬ f.physicalAddressDisclosed ∧
      ¬ f.homeAddressDisclosed ∧
      ¬ f.workAddressDisclosed))

theorem dva_s7_5_c_address_rule_requires_DVA_child
    (f : DVASection7ChildAddressNonDisclosureFacts)
    (h : DVASection7ChildAddressNonDisclosureCompliant f) :
    DVASection1Child f.childAgeInYears :=
  h.2.2.2.1

theorem dva_s7_5_c_address_rule_binds_same_order_and_protected_person
    (f : DVASection7ChildAddressNonDisclosureFacts)
    (h : DVASection7ChildAddressNonDisclosureCompliant f) :
    f.disclosureProtectionOrderIdentity = f.protectionOrderIdentity ∧
      f.orderComplainantIdentity = f.complainantIdentity ∧
      f.orderProtectedPersonIdentity = f.protectedPersonIdentity :=
  ⟨h.1,h.2.1,h.2.2.1⟩

theorem dva_s7_5_c_address_rule_requires_protected_person
    (f : DVASection7ChildAddressNonDisclosureFacts)
    (h : DVASection7ChildAddressNonDisclosureCompliant f) :
    DVASection7ChildAddressProtectedPersonQualifies f :=
  h.2.2.2.2.1

theorem dva_s7_5_c_address_rule_protects_physical_home_and_work_addresses
    (f : DVASection7ChildAddressNonDisclosureFacts)
    (h : DVASection7ChildAddressNonDisclosureCompliant f)
    (hNoInquiry : ¬ f.childrenCourtInquiryHeld) :
    ¬ f.physicalAddressDisclosed ∧
    ¬ f.homeAddressDisclosed ∧
    ¬ f.workAddressDisclosed := by
  rcases h.2.2.2.2.2 with hInquiry | hProtected
  · exact False.elim (hNoInquiry hInquiry)
  · exact hProtected

inductive DVASection7ChildContactDecision
  | refuseRespondentContact
  | orderRespondentContact
  deriving DecidableEq, Repr

def dvaSection7ChildContactDecisions : List DVASection7ChildContactDecision :=
  [.refuseRespondentContact,.orderRespondentContact]

theorem dva_s7_6_has_two_child_contact_decisions :
    dvaSection7ChildContactDecisions.length = 2 := by decide

structure DVASection7ChildContactPowerFacts where
  courtIdentity : Nat
  courtFacts : DVASection1CourtFacts
  protectionOrderIdentity : Nat
  protectionOrderDefinitionFacts : DVASection1ProtectionOrderFacts
  protectionOrderRespondentIdentity : Nat
  childIdentity : Nat
  childIdentityInBestInterestsFinding : Nat
  childAgeInYears : Nat
  respondentIdentity : Nat
  respondentIdentityInContactDecision : Nat
  courtSatisfiedBestInterestsOfChild : Prop
  decision : DVASection7ChildContactDecision
  contactConditionsReference : Option Nat
  contactConditionsSpecifiedByCourt : Prop

def DVASection7ChildContactPowerQualifies
    (f : DVASection7ChildContactPowerFacts) : Prop :=
  f.courtFacts.courtIdentity = f.courtIdentity ∧
  DVASection1CourtQualifies f.courtFacts ∧
  DVASection1Child f.childAgeInYears ∧
  f.childIdentity = f.childIdentityInBestInterestsFinding ∧
  f.respondentIdentity = f.respondentIdentityInContactDecision ∧
  f.courtSatisfiedBestInterestsOfChild ∧
  (match f.decision with
   | .refuseRespondentContact => f.contactConditionsReference = none
   | .orderRespondentContact =>
       f.contactConditionsReference.isSome → f.contactConditionsSpecifiedByCourt) ∧
  f.protectionOrderDefinitionFacts.orderIdentity = f.protectionOrderIdentity ∧
  DVASection1ProtectionOrderQualifies f.protectionOrderDefinitionFacts ∧
  ¬ f.protectionOrderDefinitionFacts.termUsedInSection6 ∧
  f.respondentIdentity = f.protectionOrderRespondentIdentity

theorem dva_s7_6_contact_power_requires_DVA_child_and_same_child
    (f : DVASection7ChildContactPowerFacts)
    (h : DVASection7ChildContactPowerQualifies f) :
    DVASection1Child f.childAgeInYears ∧
    f.childIdentity = f.childIdentityInBestInterestsFinding := by
  rcases h with ⟨_,_,hChild,hSame,_,_,_,_,_,_,_⟩
  exact ⟨hChild,hSame⟩

theorem dva_s7_6_contact_power_requires_DVA_qualified_court
    (f : DVASection7ChildContactPowerFacts)
    (h : DVASection7ChildContactPowerQualifies f) :
    f.courtFacts.courtIdentity = f.courtIdentity ∧
      DVASection1CourtQualifies f.courtFacts :=
  ⟨h.1,h.2.1⟩

theorem dva_s7_6_contact_power_requires_contact_conditions_to_be_court_specified
    (f : DVASection7ChildContactPowerFacts)
    (h : DVASection7ChildContactPowerQualifies f)
    (hConditions : f.contactConditionsReference.isSome) :
    f.contactConditionsSpecifiedByCourt := by
  cases hDecision : f.decision with
  | refuseRespondentContact =>
      have hNone : f.contactConditionsReference = none := by
        simpa [hDecision] using h.2.2.2.2.2.2.1
      rw [hNone] at hConditions
      simp at hConditions
  | orderRespondentContact =>
      have hSpecified :
          f.contactConditionsReference.isSome →
            f.contactConditionsSpecifiedByCourt := by
        simpa [hDecision] using h.2.2.2.2.2.2.1
      exact hSpecified hConditions

theorem dva_s7_6_contact_power_requires_court_best_interests_finding
    (f : DVASection7ChildContactPowerFacts)
    (h : DVASection7ChildContactPowerQualifies f) :
    f.courtSatisfiedBestInterestsOfChild := by
  rcases h with ⟨_,_,_,_,_,hBest,_,_,_,_,_⟩
  exact hBest

private def section7RelatedPersonFixture :
    DVASection1RelatedPersonEvidence :=
  { complainantIdentity := 1
    relatedPersonIdentity := 2
    familyMemberOfComplainant := True
    memberOfComplainantHousehold := False
    closeRelationshipAssessment := none }

example : DVASection7ChildAddressNonDisclosureCompliant
    { protectionOrderIdentity := 10
      disclosureProtectionOrderIdentity := 10
      orderComplainantIdentity := 1
      orderProtectedPersonIdentity := 1
      protectedPersonRole := .complainant
      complainantIdentity := 1
      protectedPersonIdentity := 1
      relatedPersonEvidence := none
      childAgeInYears := 12
      childrenCourtInquiryHeld := False
      physicalAddressDisclosed := False
      homeAddressDisclosed := False
      workAddressDisclosed := False } := by
  simp [DVASection7ChildAddressNonDisclosureCompliant,
    DVASection7ChildAddressProtectedPersonQualifies,DVASection1Child]

example : DVASection7ChildAddressNonDisclosureCompliant
    { protectionOrderIdentity := 11
      disclosureProtectionOrderIdentity := 11
      orderComplainantIdentity := 1
      orderProtectedPersonIdentity := 2
      protectedPersonRole := .relatedPerson
      complainantIdentity := 1
      protectedPersonIdentity := 2
      relatedPersonEvidence := some section7RelatedPersonFixture
      childAgeInYears := 10
      childrenCourtInquiryHeld := False
      physicalAddressDisclosed := False
      homeAddressDisclosed := False
      workAddressDisclosed := False } := by
  simp [DVASection7ChildAddressNonDisclosureCompliant,
    DVASection7ChildAddressProtectedPersonQualifies,
    DVASection1Child,section7RelatedPersonFixture,
    DVASection1RelatedPersonEstablished]

example : DVASection7ChildAddressNonDisclosureCompliant
    { protectionOrderIdentity := 10
      disclosureProtectionOrderIdentity := 10
      orderComplainantIdentity := 1
      orderProtectedPersonIdentity := 1
      protectedPersonRole := .complainant
      complainantIdentity := 1
      protectedPersonIdentity := 1
      relatedPersonEvidence := none
      childAgeInYears := 12
      childrenCourtInquiryHeld := True
      physicalAddressDisclosed := True
      homeAddressDisclosed := True
      workAddressDisclosed := True } := by
  simp [DVASection7ChildAddressNonDisclosureCompliant,
    DVASection7ChildAddressProtectedPersonQualifies,DVASection1Child]

example : ¬ DVASection7ChildAddressNonDisclosureCompliant
    { protectionOrderIdentity := 10
      disclosureProtectionOrderIdentity := 10
      orderComplainantIdentity := 1
      orderProtectedPersonIdentity := 1
      protectedPersonRole := .complainant
      complainantIdentity := 1
      protectedPersonIdentity := 1
      relatedPersonEvidence := none
      childAgeInYears := 12
      childrenCourtInquiryHeld := False
      physicalAddressDisclosed := True
      homeAddressDisclosed := False
      workAddressDisclosed := False } := by
  simp [DVASection7ChildAddressNonDisclosureCompliant,
    DVASection7ChildAddressProtectedPersonQualifies,DVASection1Child]

example : ¬ DVASection7ChildAddressNonDisclosureCompliant
    { protectionOrderIdentity := 11
      disclosureProtectionOrderIdentity := 11
      orderComplainantIdentity := 1
      orderProtectedPersonIdentity := 3
      protectedPersonRole := .relatedPerson
      complainantIdentity := 1
      protectedPersonIdentity := 3
      relatedPersonEvidence := some section7RelatedPersonFixture
      childAgeInYears := 12
      childrenCourtInquiryHeld := False
      physicalAddressDisclosed := False
      homeAddressDisclosed := False
      workAddressDisclosed := False } := by
  simp [DVASection7ChildAddressNonDisclosureCompliant,
    DVASection7ChildAddressProtectedPersonQualifies,
    DVASection1Child,section7RelatedPersonFixture,
    DVASection1RelatedPersonEstablished]


private def s7ChildCourtFacts : DVASection1CourtFacts :=
  { courtIdentity := 1
    magistratesCourtForDistrictContemplatedUnderReferencedAct := True }


example : DVASection7ChildContactPowerQualifies
    { courtIdentity := 1
      courtFacts := s7ChildCourtFacts
      protectionOrderIdentity := 40
      protectionOrderDefinitionFacts := {
        orderIdentity := 40
        issueSource := .section6Final
        termUsedInSection6 := False }
      protectionOrderRespondentIdentity := 30
      childIdentity := 20
      childIdentityInBestInterestsFinding := 20
      childAgeInYears := 17
      respondentIdentity := 30
      respondentIdentityInContactDecision := 30
      courtSatisfiedBestInterestsOfChild := True
      decision := .refuseRespondentContact
      contactConditionsReference := none
      contactConditionsSpecifiedByCourt := False } := by
  simp [DVASection7ChildContactPowerQualifies,DVASection1Child,
    DVASection1CourtQualifies,DVASection1ProtectionOrderQualifies,s7ChildCourtFacts]

example : DVASection7ChildContactPowerQualifies
    { courtIdentity := 1
      courtFacts := s7ChildCourtFacts
      protectionOrderIdentity := 40
      protectionOrderDefinitionFacts := {
        orderIdentity := 40
        issueSource := .section6Final
        termUsedInSection6 := False }
      protectionOrderRespondentIdentity := 31
      childIdentity := 21
      childIdentityInBestInterestsFinding := 21
      childAgeInYears := 10
      respondentIdentity := 31
      respondentIdentityInContactDecision := 31
      courtSatisfiedBestInterestsOfChild := True
      decision := .orderRespondentContact
      contactConditionsReference := none
      contactConditionsSpecifiedByCourt := False } := by
  simp [DVASection7ChildContactPowerQualifies,DVASection1Child,
    DVASection1CourtQualifies,DVASection1ProtectionOrderQualifies,s7ChildCourtFacts]

example : DVASection7ChildContactPowerQualifies
    { courtIdentity := 1
      courtFacts := s7ChildCourtFacts
      protectionOrderIdentity := 40
      protectionOrderDefinitionFacts := {
        orderIdentity := 40
        issueSource := .section6Final
        termUsedInSection6 := False }
      protectionOrderRespondentIdentity := 31
      childIdentity := 21
      childIdentityInBestInterestsFinding := 21
      childAgeInYears := 10
      respondentIdentity := 31
      respondentIdentityInContactDecision := 31
      courtSatisfiedBestInterestsOfChild := True
      decision := .orderRespondentContact
      contactConditionsReference := some 700
      contactConditionsSpecifiedByCourt := True } := by
  simp [DVASection7ChildContactPowerQualifies,DVASection1Child,
    DVASection1CourtQualifies,DVASection1ProtectionOrderQualifies,s7ChildCourtFacts]

example : ¬ DVASection7ChildContactPowerQualifies
    { courtIdentity := 1
      courtFacts := s7ChildCourtFacts
      protectionOrderIdentity := 40
      protectionOrderDefinitionFacts := {
        orderIdentity := 40
        issueSource := .section6Final
        termUsedInSection6 := False }
      protectionOrderRespondentIdentity := 30
      childIdentity := 20
      childIdentityInBestInterestsFinding := 21
      childAgeInYears := 17
      respondentIdentity := 30
      respondentIdentityInContactDecision := 30
      courtSatisfiedBestInterestsOfChild := True
      decision := .refuseRespondentContact
      contactConditionsReference := none
      contactConditionsSpecifiedByCourt := False } := by
  simp [DVASection7ChildContactPowerQualifies,DVASection1Child,
    DVASection1CourtQualifies,DVASection1ProtectionOrderQualifies,s7ChildCourtFacts]

example : ¬ DVASection7ChildContactPowerQualifies
    { courtIdentity := 1
      courtFacts := s7ChildCourtFacts
      protectionOrderIdentity := 40
      protectionOrderDefinitionFacts := {
        orderIdentity := 40
        issueSource := .section6Final
        termUsedInSection6 := False }
      protectionOrderRespondentIdentity := 30
      childIdentity := 20
      childIdentityInBestInterestsFinding := 20
      childAgeInYears := 18
      respondentIdentity := 30
      respondentIdentityInContactDecision := 30
      courtSatisfiedBestInterestsOfChild := True
      decision := .orderRespondentContact
      contactConditionsReference := none
      contactConditionsSpecifiedByCourt := False } := by
  simp [DVASection7ChildContactPowerQualifies,DVASection1Child,
    DVASection1CourtQualifies,DVASection1ProtectionOrderQualifies,s7ChildCourtFacts]

example : ¬ DVASection7ChildContactPowerQualifies
    { courtIdentity := 1
      courtFacts := s7ChildCourtFacts
      protectionOrderIdentity := 40
      protectionOrderDefinitionFacts := {
        orderIdentity := 40
        issueSource := .section6Final
        termUsedInSection6 := False }
      protectionOrderRespondentIdentity := 30
      childIdentity := 20
      childIdentityInBestInterestsFinding := 20
      childAgeInYears := 17
      respondentIdentity := 30
      respondentIdentityInContactDecision := 30
      courtSatisfiedBestInterestsOfChild := False
      decision := .orderRespondentContact
      contactConditionsReference := none
      contactConditionsSpecifiedByCourt := False } := by
  simp [DVASection7ChildContactPowerQualifies,DVASection1Child,
    DVASection1CourtQualifies,DVASection1ProtectionOrderQualifies,s7ChildCourtFacts]



example : ¬ DVASection7ChildContactPowerQualifies
    { courtIdentity := 1
      courtFacts := s7ChildCourtFacts
      protectionOrderIdentity := 40
      protectionOrderDefinitionFacts := {
        orderIdentity := 40
        issueSource := .section6Final
        termUsedInSection6 := False }
      protectionOrderRespondentIdentity := 31
      childIdentity := 21
      childIdentityInBestInterestsFinding := 21
      childAgeInYears := 10
      respondentIdentity := 31
      respondentIdentityInContactDecision := 31
      courtSatisfiedBestInterestsOfChild := True
      decision := .orderRespondentContact
      contactConditionsReference := some 700
      contactConditionsSpecifiedByCourt := False } := by
  simp [DVASection7ChildContactPowerQualifies,DVASection1Child,
    DVASection1CourtQualifies,DVASection1ProtectionOrderQualifies,s7ChildCourtFacts]



example : ¬ DVASection7ChildContactPowerQualifies
    { courtIdentity := 1
      courtFacts := { s7ChildCourtFacts with
        magistratesCourtForDistrictContemplatedUnderReferencedAct := False }
      protectionOrderIdentity := 40
      protectionOrderDefinitionFacts := {
        orderIdentity := 40
        issueSource := .section6Final
        termUsedInSection6 := False }
      protectionOrderRespondentIdentity := 30
      childIdentity := 20
      childIdentityInBestInterestsFinding := 20
      childAgeInYears := 10
      respondentIdentity := 30
      respondentIdentityInContactDecision := 30
      courtSatisfiedBestInterestsOfChild := True
      decision := .refuseRespondentContact
      contactConditionsReference := none
      contactConditionsSpecifiedByCourt := False } := by
  simp [DVASection7ChildContactPowerQualifies,DVASection1Child,
    DVASection1CourtQualifies,DVASection1ProtectionOrderQualifies,s7ChildCourtFacts]



example : ¬ DVASection7ChildAddressNonDisclosureCompliant
    { protectionOrderIdentity := 10
      disclosureProtectionOrderIdentity := 10
      orderComplainantIdentity := 1
      orderProtectedPersonIdentity := 99
      protectedPersonRole := .complainant
      complainantIdentity := 1
      protectedPersonIdentity := 1
      relatedPersonEvidence := none
      childAgeInYears := 12
      childrenCourtInquiryHeld := False
      physicalAddressDisclosed := False
      homeAddressDisclosed := False
      workAddressDisclosed := False } := by
  simp [DVASection7ChildAddressNonDisclosureCompliant,
    DVASection7ChildAddressProtectedPersonQualifies,DVASection1Child]



example : ¬ DVASection7ChildAddressNonDisclosureCompliant
    { protectionOrderIdentity := 10
      disclosureProtectionOrderIdentity := 11
      orderComplainantIdentity := 1
      orderProtectedPersonIdentity := 1
      protectedPersonRole := .complainant
      complainantIdentity := 1
      protectedPersonIdentity := 1
      relatedPersonEvidence := none
      childAgeInYears := 12
      childrenCourtInquiryHeld := False
      physicalAddressDisclosed := False
      homeAddressDisclosed := False
      workAddressDisclosed := False } := by
  simp [DVASection7ChildAddressNonDisclosureCompliant,
    DVASection7ChildAddressProtectedPersonQualifies,DVASection1Child]


example : ¬ DVASection7ChildAddressNonDisclosureCompliant
    { protectionOrderIdentity := 10
      disclosureProtectionOrderIdentity := 10
      orderComplainantIdentity := 1
      orderProtectedPersonIdentity := 1
      protectedPersonRole := .complainant
      complainantIdentity := 1
      protectedPersonIdentity := 1
      relatedPersonEvidence := none
      childAgeInYears := 12
      childrenCourtInquiryHeld := False
      physicalAddressDisclosed := False
      homeAddressDisclosed := True
      workAddressDisclosed := False } := by
  simp [DVASection7ChildAddressNonDisclosureCompliant,
    DVASection7ChildAddressProtectedPersonQualifies,DVASection1Child]

example : ¬ DVASection7ChildAddressNonDisclosureCompliant
    { protectionOrderIdentity := 10
      disclosureProtectionOrderIdentity := 10
      orderComplainantIdentity := 1
      orderProtectedPersonIdentity := 1
      protectedPersonRole := .complainant
      complainantIdentity := 1
      protectedPersonIdentity := 1
      relatedPersonEvidence := none
      childAgeInYears := 12
      childrenCourtInquiryHeld := False
      physicalAddressDisclosed := False
      homeAddressDisclosed := False
      workAddressDisclosed := True } := by
  simp [DVASection7ChildAddressNonDisclosureCompliant,
    DVASection7ChildAddressProtectedPersonQualifies,DVASection1Child]

example : ¬ DVASection7ChildAddressNonDisclosureCompliant
    { protectionOrderIdentity := 10
      disclosureProtectionOrderIdentity := 10
      orderComplainantIdentity := 1
      orderProtectedPersonIdentity := 1
      protectedPersonRole := .complainant
      complainantIdentity := 1
      protectedPersonIdentity := 1
      relatedPersonEvidence := none
      childAgeInYears := 18
      childrenCourtInquiryHeld := False
      physicalAddressDisclosed := False
      homeAddressDisclosed := False
      workAddressDisclosed := False } := by
  simp [DVASection7ChildAddressNonDisclosureCompliant,
    DVASection7ChildAddressProtectedPersonQualifies,DVASection1Child]


example : ¬ DVASection7ChildContactPowerQualifies
    { courtIdentity := 1
      courtFacts := s7ChildCourtFacts
      protectionOrderIdentity := 40
      protectionOrderDefinitionFacts := {
        orderIdentity := 40
        issueSource := .section6Final
        termUsedInSection6 := False }
      protectionOrderRespondentIdentity := 31
      childIdentity := 21
      childIdentityInBestInterestsFinding := 21
      childAgeInYears := 10
      respondentIdentity := 31
      respondentIdentityInContactDecision := 31
      courtSatisfiedBestInterestsOfChild := True
      decision := .refuseRespondentContact
      contactConditionsReference := some 700
      contactConditionsSpecifiedByCourt := True } := by
  simp [DVASection7ChildContactPowerQualifies,DVASection1Child,
    DVASection1CourtQualifies,DVASection1ProtectionOrderQualifies,s7ChildCourtFacts]


-- Current-text negative coverage: the s 7(6) discretion is available only
-- where the DVA court is satisfied of the child's best interests, the
-- decision concerns the same respondent, and the subject is a DVA child.
example : ¬ DVASection7ChildContactPowerQualifies
    { courtIdentity := 1
      courtFacts := s7ChildCourtFacts
      protectionOrderIdentity := 40
      protectionOrderDefinitionFacts := {
        orderIdentity := 40
        issueSource := .section6Final
        termUsedInSection6 := False }
      protectionOrderRespondentIdentity := 32
      childIdentity := 22
      childIdentityInBestInterestsFinding := 22
      childAgeInYears := 12
      respondentIdentity := 32
      respondentIdentityInContactDecision := 32
      courtSatisfiedBestInterestsOfChild := False
      decision := .refuseRespondentContact
      contactConditionsReference := none
      contactConditionsSpecifiedByCourt := False } := by
  simp [DVASection7ChildContactPowerQualifies,DVASection1Child,
    DVASection1CourtQualifies,DVASection1ProtectionOrderQualifies,s7ChildCourtFacts]

example : ¬ DVASection7ChildContactPowerQualifies
    { courtIdentity := 1
      courtFacts := { s7ChildCourtFacts with
        magistratesCourtForDistrictContemplatedUnderReferencedAct := False }
      protectionOrderIdentity := 40
      protectionOrderDefinitionFacts := {
        orderIdentity := 40
        issueSource := .section6Final
        termUsedInSection6 := False }
      protectionOrderRespondentIdentity := 30
      childIdentity := 23
      childIdentityInBestInterestsFinding := 23
      childAgeInYears := 12
      respondentIdentity := 33
      respondentIdentityInContactDecision := 33
      courtSatisfiedBestInterestsOfChild := True
      decision := .refuseRespondentContact
      contactConditionsReference := none
      contactConditionsSpecifiedByCourt := False } := by
  simp [DVASection7ChildContactPowerQualifies,DVASection1Child,
    DVASection1CourtQualifies,DVASection1ProtectionOrderQualifies,s7ChildCourtFacts]

example : ¬ DVASection7ChildContactPowerQualifies
    { courtIdentity := 1
      courtFacts := s7ChildCourtFacts
      protectionOrderIdentity := 40
      protectionOrderDefinitionFacts := {
        orderIdentity := 40
        issueSource := .section6Final
        termUsedInSection6 := False }
      protectionOrderRespondentIdentity := 34
      childIdentity := 24
      childIdentityInBestInterestsFinding := 24
      childAgeInYears := 12
      respondentIdentity := 34
      respondentIdentityInContactDecision := 35
      courtSatisfiedBestInterestsOfChild := True
      decision := .orderRespondentContact
      contactConditionsReference := none
      contactConditionsSpecifiedByCourt := False } := by
  simp [DVASection7ChildContactPowerQualifies,DVASection1Child,
    DVASection1CourtQualifies,DVASection1ProtectionOrderQualifies,s7ChildCourtFacts]

example : ¬ DVASection7ChildContactPowerQualifies
    { courtIdentity := 1
      courtFacts := s7ChildCourtFacts
      protectionOrderIdentity := 40
      protectionOrderDefinitionFacts := {
        orderIdentity := 40
        issueSource := .section6Final
        termUsedInSection6 := False }
      protectionOrderRespondentIdentity := 36
      childIdentity := 25
      childIdentityInBestInterestsFinding := 25
      childAgeInYears := 18
      respondentIdentity := 36
      respondentIdentityInContactDecision := 36
      courtSatisfiedBestInterestsOfChild := True
      decision := .refuseRespondentContact
      contactConditionsReference := none
      contactConditionsSpecifiedByCourt := False } := by
  simp [DVASection7ChildContactPowerQualifies,DVASection1Child,
    DVASection1CourtQualifies,DVASection1ProtectionOrderQualifies,s7ChildCourtFacts]

example : ¬ DVASection7ChildContactPowerQualifies
    { courtIdentity := 1
      courtFacts := s7ChildCourtFacts
      protectionOrderIdentity := 40
      protectionOrderDefinitionFacts := {
        orderIdentity := 41
        issueSource := .section6Final
        termUsedInSection6 := False }
      protectionOrderRespondentIdentity := 30
      childIdentity := 20
      childIdentityInBestInterestsFinding := 20
      childAgeInYears := 17
      respondentIdentity := 30
      respondentIdentityInContactDecision := 30
      courtSatisfiedBestInterestsOfChild := True
      decision := .refuseRespondentContact
      contactConditionsReference := none
      contactConditionsSpecifiedByCourt := False } := by
  simp [DVASection7ChildContactPowerQualifies,DVASection1Child,
    DVASection1CourtQualifies,DVASection1ProtectionOrderQualifies,
    s7ChildCourtFacts]

example : ¬ DVASection7ChildContactPowerQualifies
    { courtIdentity := 1
      courtFacts := s7ChildCourtFacts
      protectionOrderIdentity := 40
      protectionOrderDefinitionFacts := {
        orderIdentity := 40
        issueSource := .section6Final
        termUsedInSection6 := False }
      protectionOrderRespondentIdentity := 31
      childIdentity := 20
      childIdentityInBestInterestsFinding := 20
      childAgeInYears := 17
      respondentIdentity := 30
      respondentIdentityInContactDecision := 30
      courtSatisfiedBestInterestsOfChild := True
      decision := .refuseRespondentContact
      contactConditionsReference := none
      contactConditionsSpecifiedByCourt := False } := by
  simp [DVASection7ChildContactPowerQualifies,DVASection1Child,
    DVASection1CourtQualifies,DVASection1ProtectionOrderQualifies,
    s7ChildCourtFacts]

example : ¬ DVASection7ChildContactPowerQualifies
    { courtIdentity := 1
      courtFacts := s7ChildCourtFacts
      protectionOrderIdentity := 40
      protectionOrderDefinitionFacts := {
        orderIdentity := 40
        issueSource := .section6Final
        termUsedInSection6 := True }
      protectionOrderRespondentIdentity := 30
      childIdentity := 20
      childIdentityInBestInterestsFinding := 20
      childAgeInYears := 17
      respondentIdentity := 30
      respondentIdentityInContactDecision := 30
      courtSatisfiedBestInterestsOfChild := True
      decision := .refuseRespondentContact
      contactConditionsReference := none
      contactConditionsSpecifiedByCourt := False } := by
  simp [DVASection7ChildContactPowerQualifies,DVASection1Child,
    DVASection1CourtQualifies,DVASection1ProtectionOrderQualifies,
    s7ChildCourtFacts]

theorem dva_s7_6_contact_power_binds_same_protection_order_and_respondent
    (f : DVASection7ChildContactPowerFacts)
    (h : DVASection7ChildContactPowerQualifies f) :
    f.protectionOrderDefinitionFacts.orderIdentity = f.protectionOrderIdentity ∧
      DVASection1ProtectionOrderQualifies f.protectionOrderDefinitionFacts ∧
      ¬ f.protectionOrderDefinitionFacts.termUsedInSection6 ∧
      f.respondentIdentity = f.protectionOrderRespondentIdentity := by
  rcases h with ⟨_,_,_,_,_,_,_,hOrder,hDefinition,hContext,hRespondent⟩
  exact ⟨hOrder,hDefinition,hContext,hRespondent⟩

end DomesticViolenceAct
