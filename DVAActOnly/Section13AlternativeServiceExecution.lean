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
  (f.orderFacts.courtMadeAlternativeServiceOrder →
    f.orderFacts.courtSatisfiedPrescribedServiceCannotBeEffected ∧
    f.orderFacts.orderSpecifiesAlternativeFormOrManner ∧
    f.orderDocumentIdentity = f.documentIdentity ∧
    f.orderAffectedPersonIdentity = f.personAffectedIdentity ∧
    f.alternativeServiceWasEffected →
      f.servedPersonIdentity = some f.personAffectedIdentity ∧
      f.alternativeServiceMatchesOrderSpecification)

theorem dva_s13_1_c_alternative_execution_binds_document_and_person
    (f : DVASection13AlternativeServiceExecutionFacts)
    (h : DVASection13AlternativeServiceExecutionCompliant f)
    (hOrder : f.orderFacts.courtMadeAlternativeServiceOrder)
    (hExecuted : f.alternativeServiceWasEffected) :
    f.orderDocumentIdentity = f.documentIdentity ∧
    f.orderAffectedPersonIdentity = f.personAffectedIdentity ∧
    f.servedPersonIdentity = some f.personAffectedIdentity ∧
    f.alternativeServiceMatchesOrderSpecification := by
  have hCore := h.2 hOrder
  exact ⟨hCore.2.2.2.1,hCore.2.2.2.2.1,
    (hCore.2.2.2.2.2 hExecuted).1,
    (hCore.2.2.2.2.2 hExecuted).2⟩

private def s13AltCourt : DVASection1CourtFacts :=
  { courtIdentity := 13
    anyCourtContemplatedUnderReferencedMagistratesCourtsAct := False
    familyCourtEstablishedInTermsOfAnActOfParliament := False
    magistratesCourtForDistrictContemplatedUnderReferencedAct := True }

private def s13AltExecution : DVASection13AlternativeServiceExecutionFacts :=
  { orderFacts := {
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
    alternativeServiceMatchesOrderSpecification := True }

example : DVASection13AlternativeServiceExecutionCompliant
    s13AltExecution := by
  simp [DVASection13AlternativeServiceExecutionCompliant,
    DVASection13AlternativeServiceOrderCompliant,
    DVASection1CourtQualifies,DVASection1CourtQualifiesForVersion,
    s13AltExecution,s13AltCourt]

example : ¬ DVASection13AlternativeServiceExecutionCompliant
    { s13AltExecution with orderDocumentIdentity := 99 } := by
  simp [DVASection13AlternativeServiceExecutionCompliant,
    DVASection13AlternativeServiceOrderCompliant,
    DVASection1CourtQualifies,DVASection1CourtQualifiesForVersion,
    s13AltExecution,s13AltCourt]

example : ¬ DVASection13AlternativeServiceExecutionCompliant
    { s13AltExecution with servedPersonIdentity := some 22 } := by
  simp [DVASection13AlternativeServiceExecutionCompliant,
    DVASection13AlternativeServiceOrderCompliant,
    DVASection1CourtQualifies,DVASection1CourtQualifiesForVersion,
    s13AltExecution,s13AltCourt]

example : ¬ DVASection13AlternativeServiceExecutionCompliant
    { s13AltExecution with
      alternativeServiceMatchesOrderSpecification := False } := by
  simp [DVASection13AlternativeServiceExecutionCompliant,
    DVASection13AlternativeServiceOrderCompliant,
    DVASection1CourtQualifies,DVASection1CourtQualifiesForVersion,
    s13AltExecution,s13AltCourt]

end DomesticViolenceAct
