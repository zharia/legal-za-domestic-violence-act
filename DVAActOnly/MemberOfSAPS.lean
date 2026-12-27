import DVAActOnly.Definitions

namespace DomesticViolenceAct

/-!
# DVA section 1(1): member of the South African Police Service

The DVA definition identifies any member as defined in section 1 of the
expressly referenced South African Police Service Act. That external
membership classification is retained as an opaque qualification. No
external Act or police-service membership rules are imported.
-/

structure DVASection1MemberOfSAPSFact where
  personIdentity : Nat
  qualifiesAsMemberUnderReferencedDefinition : Prop

def DVASection1MemberOfSAPSQualifies
    (f : DVASection1MemberOfSAPSFact) : Prop :=
  f.qualifiesAsMemberUnderReferencedDefinition

@[simp] theorem dva_s1_member_of_saps_qualification_iff
    (f : DVASection1MemberOfSAPSFact) :
    DVASection1MemberOfSAPSQualifies f ↔
      f.qualifiesAsMemberUnderReferencedDefinition :=
  Iff.rfl

example : DVASection1MemberOfSAPSQualifies
    { personIdentity := 1
      qualifiesAsMemberUnderReferencedDefinition := True } := by
  simp [DVASection1MemberOfSAPSQualifies]

example : ¬ DVASection1MemberOfSAPSQualifies
    { personIdentity := 2
      qualifiesAsMemberUnderReferencedDefinition := False } := by
  simp [DVASection1MemberOfSAPSQualifies]

end DomesticViolenceAct
