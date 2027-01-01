import DVAActOnly.Section13AlternativeService

namespace DomesticViolenceAct

/-!
# DVA section 13(1)(c) — alternative-service order and execution

The DVA-only order gateway is joined to the actual document/recipient
service record. The ordered alternative form or manner is opaque: this
module records compliance with the court's specified alternative without
inventing its content or importing prescribed forms or regulations.
-/

structure DVASection13AlternativeServiceExecutionFacts where
  orderFacts : DVASection13AlternativeServiceOrderFacts
  documentIdentity : Nat
  /-- Identity of the alternative-service execution event, distinct from the court-order event. -/
  serviceAttemptEventIdentity : Nat := 0
  personAffectedIdentity : Nat
  servedPersonIdentity : Option Nat
  orderDocumentIdentity : Nat
  orderAffectedPersonIdentity : Nat
  alternativeServiceWasEffected : Prop
  alternativeServiceMatchesOrderSpecification : Prop

/-- Where the court makes an alternative-service order, the statutory
gateway and the execution record must concern the same document and person;
the recipient must be the person affected and the executed alternative
must match the order's specified form or manner. -/
def DVASection13AlternativeServiceExecutionCompliant
    (f : DVASection13AlternativeServiceExecutionFacts) : Prop :=
  DVASection13AlternativeServiceOrderCompliant f.orderFacts ∧
  (f.alternativeServiceWasEffected →
    f.orderFacts.courtMadeAlternativeServiceOrder) ∧
  (f.orderFacts.courtMadeAlternativeServiceOrder →
    (f.orderFacts.courtSatisfiedPrescribedServiceCannotBeEffected ∧
      f.orderFacts.orderSpecifiesAlternativeFormOrManner ∧
      f.orderDocumentIdentity = f.documentIdentity ∧
      f.orderAffectedPersonIdentity = f.personAffectedIdentity ∧
      (f.alternativeServiceWasEffected →
        (f.servedPersonIdentity = some f.personAffectedIdentity ∧
          f.alternativeServiceMatchesOrderSpecification)))) ∧
  (f.alternativeServiceWasEffected →
    0 < f.serviceAttemptEventIdentity)


theorem dva_s13_1_c_effected_alternative_service_requires_positive_event_identity
    (f : DVASection13AlternativeServiceExecutionFacts)
    (h : DVASection13AlternativeServiceExecutionCompliant f)
    (hExecuted : f.alternativeServiceWasEffected) :
    0 < f.serviceAttemptEventIdentity :=
  h.2.2.2 hExecuted

theorem dva_s13_1_c_alternative_execution_binds_document_and_person
    (f : DVASection13AlternativeServiceExecutionFacts)
    (h : DVASection13AlternativeServiceExecutionCompliant f)
    (hOrder : f.orderFacts.courtMadeAlternativeServiceOrder)
    (hExecuted : f.alternativeServiceWasEffected) :
    f.orderDocumentIdentity = f.documentIdentity ∧
    f.orderAffectedPersonIdentity = f.personAffectedIdentity ∧
    f.servedPersonIdentity = some f.personAffectedIdentity ∧
    f.alternativeServiceMatchesOrderSpecification := by
  rcases h with ⟨_hOrderCompliant, _hExecutionRequiresOrder, hOrderDetails, _hPositiveEventIdentity⟩
  have hCore := hOrderDetails hOrder
  rcases hCore with ⟨_hSatisfied, _hSpecified, hDocument, hAffected, hExecution⟩
  rcases hExecution hExecuted with ⟨hRecipient, hMatches⟩
  exact ⟨hDocument, hAffected, hRecipient, hMatches⟩


theorem dva_s13_1_c_alternative_execution_requires_court_order
    (f : DVASection13AlternativeServiceExecutionFacts)
    (h : DVASection13AlternativeServiceExecutionCompliant f)
    (hExecuted : f.alternativeServiceWasEffected) :
    f.orderFacts.courtMadeAlternativeServiceOrder :=
  h.2.1 hExecuted


private def s13AltCourt : DVASection1CourtFacts :=
  { courtIdentity := 13
    magistratesCourtForDistrictContemplatedUnderReferencedAct := True }

private def s13AltExecution : DVASection13AlternativeServiceExecutionFacts :=
  { orderFacts := {
      alternativeServiceOrderIdentity := 130
      courtFacts := s13AltCourt
      courtSatisfiedPrescribedServiceCannotBeEffected := True
      courtMadeAlternativeServiceOrder := True
      orderSpecifiesAlternativeFormOrManner := True }
    documentIdentity := 31
    personAffectedIdentity := 21
    servedPersonIdentity := some 21
    orderDocumentIdentity := 31
    orderAffectedPersonIdentity := 21
    alternativeServiceWasEffected := True
    alternativeServiceMatchesOrderSpecification := True
    serviceAttemptEventIdentity := 32 }

example : DVASection13AlternativeServiceExecutionCompliant
    s13AltExecution := by
  simp [DVASection13AlternativeServiceExecutionCompliant,
    DVASection13AlternativeServiceOrderCompliant,
    DVASection1CourtQualifies,
    s13AltExecution,s13AltCourt]


example : ¬ DVASection13AlternativeServiceExecutionCompliant
    { s13AltExecution with serviceAttemptEventIdentity := 0 } := by
  simp [DVASection13AlternativeServiceExecutionCompliant,
    DVASection13AlternativeServiceOrderCompliant,
    DVASection1CourtQualifies,
    s13AltExecution,s13AltCourt]

example : ¬ DVASection13AlternativeServiceExecutionCompliant
    { s13AltExecution with orderDocumentIdentity := 99 } := by
  intro h
  have hBound := dva_s13_1_c_alternative_execution_binds_document_and_person
    { s13AltExecution with orderDocumentIdentity := 99 } h (by simp [s13AltExecution]) (by simp [s13AltExecution])
  simp [s13AltExecution] at hBound

example : ¬ DVASection13AlternativeServiceExecutionCompliant
    { s13AltExecution with servedPersonIdentity := some 22 } := by
  simp [DVASection13AlternativeServiceExecutionCompliant,
    DVASection13AlternativeServiceOrderCompliant,
    DVASection1CourtQualifies,
    s13AltExecution,s13AltCourt]

example : ¬ DVASection13AlternativeServiceExecutionCompliant
    { s13AltExecution with
      alternativeServiceMatchesOrderSpecification := False } := by
  simp [DVASection13AlternativeServiceExecutionCompliant,
    DVASection13AlternativeServiceOrderCompliant,
    DVASection1CourtQualifies,
    s13AltExecution,s13AltCourt]


example : ¬ DVASection13AlternativeServiceExecutionCompliant
    { s13AltExecution with
      orderFacts := { s13AltExecution.orderFacts with
        courtMadeAlternativeServiceOrder := False } } := by
  simp [DVASection13AlternativeServiceExecutionCompliant,
    DVASection13AlternativeServiceOrderCompliant,
    DVASection1CourtQualifies,
    s13AltExecution,s13AltCourt]


end DomesticViolenceAct
