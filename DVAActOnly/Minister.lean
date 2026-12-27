import DVAActOnly.Definitions

namespace DomesticViolenceAct

/-!
# DVA section 1(1): Minister

The DVA defines "Minister" as the Cabinet member responsible for the
administration of justice. Both the Cabinet-member status and the assigned
responsibility are preserved as cumulative facts. No external appointment
law, Cabinet allocation or additional portfolio rule is imported.
-/

structure DVASection1MinisterFacts where
  personIdentity : Nat
  isCabinetMember : Prop
  responsibleForAdministrationOfJustice : Prop

def DVASection1MinisterQualifies
    (f : DVASection1MinisterFacts) : Prop :=
  f.isCabinetMember ∧ f.responsibleForAdministrationOfJustice

theorem dva_s1_minister_requires_cabinet_member_and_justice_responsibility
    (f : DVASection1MinisterFacts)
    (h : DVASection1MinisterQualifies f) :
    f.isCabinetMember ∧ f.responsibleForAdministrationOfJustice :=
  h

example : DVASection1MinisterQualifies
    { personIdentity := 1
      isCabinetMember := True
      responsibleForAdministrationOfJustice := True } := by
  simp [DVASection1MinisterQualifies]

example : ¬ DVASection1MinisterQualifies
    { personIdentity := 2
      isCabinetMember := False
      responsibleForAdministrationOfJustice := True } := by
  simp [DVASection1MinisterQualifies]

example : ¬ DVASection1MinisterQualifies
    { personIdentity := 3
      isCabinetMember := True
      responsibleForAdministrationOfJustice := False } := by
  simp [DVASection1MinisterQualifies]

end DomesticViolenceAct
