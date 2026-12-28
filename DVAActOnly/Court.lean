import DVAActOnly.Definitions

namespace DomesticViolenceAct

/-!
# DVA section 1(1): court

The DVA defines "court" as any magistrate's court for a district
contemplated in the Magistrates' Courts Act, 1944. The district/court
classification is retained as one opaque qualification input. No
Magistrates' Courts Act definition, district map, jurisdictional rule or
external court procedure is imported.
-/

structure DVASection1CourtFacts where
  courtIdentity : Nat
  isMagistratesCourtForDistrictUnderReferencedAct : Prop

def DVASection1CourtQualifies
    (f : DVASection1CourtFacts) : Prop :=
  f.isMagistratesCourtForDistrictUnderReferencedAct

theorem dva_s1_court_preserves_referenced_magistrates_court_class
    (f : DVASection1CourtFacts)
    (h : DVASection1CourtQualifies f) :
    f.isMagistratesCourtForDistrictUnderReferencedAct :=
  h

theorem dva_s1_court_adds_no_independent_external_test
    (f : DVASection1CourtFacts) :
    DVASection1CourtQualifies f =
      f.isMagistratesCourtForDistrictUnderReferencedAct :=
  rfl

example : DVASection1CourtQualifies
    { courtIdentity := 1
      isMagistratesCourtForDistrictUnderReferencedAct := True } := by
  simp [DVASection1CourtQualifies]

example : ¬ DVASection1CourtQualifies
    { courtIdentity := 2
      isMagistratesCourtForDistrictUnderReferencedAct := False } := by
  simp [DVASection1CourtQualifies]

end DomesticViolenceAct
