import DVAActOnly.Court

namespace DomesticViolenceAct

/-!
# DVA section 13(1)(c): court-authorised alternative service

This models only the conditional judicial power in section 13(1)(c), as
substituted by Act 14 of 2021 section 19. Prescribed service manner/content
remains an opaque statutory reference; no service regulation is imported.
-/

structure DVASection13AlternativeServiceOrderFacts where
  /-- Identity of the court order containing the inability finding and specified alternative. -/
  alternativeServiceOrderIdentity : Nat
  courtFacts : DVASection1CourtFacts
  courtSatisfiedPrescribedServiceCannotBeEffected : Prop
  courtMadeAlternativeServiceOrder : Prop
  orderSpecifiesAlternativeFormOrManner : Prop

/-- An alternative-service order may be made only by a DVA-defined court
which is satisfied that service cannot be effected in the prescribed manner;
the order must specify the alternative form or manner. -/
def DVASection13AlternativeServiceOrderCompliant
    (f : DVASection13AlternativeServiceOrderFacts) : Prop :=
  f.courtMadeAlternativeServiceOrder →
    (DVASection1CourtQualifies f.courtFacts ∧
      f.courtSatisfiedPrescribedServiceCannotBeEffected ∧
      f.orderSpecifiesAlternativeFormOrManner ∧
      0 < f.alternativeServiceOrderIdentity)

theorem dva_s13_1_c_alternative_service_requires_qualified_court_and_inability_finding
    (f : DVASection13AlternativeServiceOrderFacts)
    (h : DVASection13AlternativeServiceOrderCompliant f)
    (hOrder : f.courtMadeAlternativeServiceOrder) :
    DVASection1CourtQualifies f.courtFacts ∧
      f.courtSatisfiedPrescribedServiceCannotBeEffected ∧
      f.orderSpecifiesAlternativeFormOrManner ∧
      0 < f.alternativeServiceOrderIdentity :=
  h hOrder

private def s13AlternativeServiceCourt : DVASection1CourtFacts :=
  { courtIdentity := 13
    magistratesCourtForDistrictContemplatedUnderReferencedAct := True }

example : DVASection13AlternativeServiceOrderCompliant
    { alternativeServiceOrderIdentity := 130
      courtFacts := s13AlternativeServiceCourt
      courtSatisfiedPrescribedServiceCannotBeEffected := True
      courtMadeAlternativeServiceOrder := True
      orderSpecifiesAlternativeFormOrManner := True } := by
  simp [DVASection13AlternativeServiceOrderCompliant,
    DVASection1CourtQualifies,
    s13AlternativeServiceCourt]

example : ¬ DVASection13AlternativeServiceOrderCompliant
    { alternativeServiceOrderIdentity := 130
      courtFacts := s13AlternativeServiceCourt
      courtSatisfiedPrescribedServiceCannotBeEffected := False
      courtMadeAlternativeServiceOrder := True
      orderSpecifiesAlternativeFormOrManner := True } := by
  simp [DVASection13AlternativeServiceOrderCompliant,
    DVASection1CourtQualifies,
    s13AlternativeServiceCourt]

example : ¬ DVASection13AlternativeServiceOrderCompliant
    { alternativeServiceOrderIdentity := 130
      courtFacts := s13AlternativeServiceCourt
      courtSatisfiedPrescribedServiceCannotBeEffected := True
      courtMadeAlternativeServiceOrder := True
      orderSpecifiesAlternativeFormOrManner := False } := by
  simp [DVASection13AlternativeServiceOrderCompliant,
    DVASection1CourtQualifies,
    s13AlternativeServiceCourt]

example : ¬ DVASection13AlternativeServiceOrderCompliant
    { alternativeServiceOrderIdentity := 0
      courtFacts := s13AlternativeServiceCourt
      courtSatisfiedPrescribedServiceCannotBeEffected := True
      courtMadeAlternativeServiceOrder := True
      orderSpecifiesAlternativeFormOrManner := True } := by
  simp [DVASection13AlternativeServiceOrderCompliant,
    DVASection1CourtQualifies,
    s13AlternativeServiceCourt]


end DomesticViolenceAct
