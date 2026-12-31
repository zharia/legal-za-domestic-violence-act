import DVAActOnly.Definitions

namespace DomesticViolenceAct

/-!
# Current amended Act section 1(1): court

The active model uses only the current DVA definition: a magistrates' court
for a district as contemplated under the referenced Magistrates' Courts Act.
The superseded family-court alternative and earlier definition states are
not represented as active alternatives. Institutional classification is an
opaque input; no external court or jurisdiction rules are imported.
-/

structure DVASection1CourtFacts where
  courtIdentity : Nat
  magistratesCourtForDistrictContemplatedUnderReferencedAct : Prop

def DVASection1CourtQualifies (f : DVASection1CourtFacts) : Prop :=
  f.magistratesCourtForDistrictContemplatedUnderReferencedAct

theorem dva_s1_current_court_definition_requires_district_magistrates_court
    (f : DVASection1CourtFacts)
    (h : DVASection1CourtQualifies f) :
    f.magistratesCourtForDistrictContemplatedUnderReferencedAct :=
  h

example : DVASection1CourtQualifies
    { courtIdentity := 1
      magistratesCourtForDistrictContemplatedUnderReferencedAct := True } := by
  simp [DVASection1CourtQualifies]

example : ¬ DVASection1CourtQualifies
    { courtIdentity := 2
      magistratesCourtForDistrictContemplatedUnderReferencedAct := False } := by
  simp [DVASection1CourtQualifies]

end DomesticViolenceAct
