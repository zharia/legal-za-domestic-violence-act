namespace DomesticViolenceAct

/-!
# DVA section 14: legal representation

Section 14 is retained text in the bounded amendment corpus. This module
models the DVA entitlement only; it does not import professional-regulation
or court-rule content governing legal representatives.
-/

structure DVASection14LegalRepresentationFacts where
  partyIdentity : Nat
  personIsPartyToProceedings : Prop
  representationOccurs : Prop
  representativeQualifiesAsLegalRepresentative : Prop
  representativeActsForPartyIdentity : Nat

/-- Section 14 permits a legal representative to represent any party to
proceedings under the Act. The predicate is conditional: it does not require
a party to obtain representation. -/
def DVASection14LegalRepresentationPermitted
    (f : DVASection14LegalRepresentationFacts) : Prop :=
  f.representationOccurs →
    (f.personIsPartyToProceedings ∧
      f.representativeQualifiesAsLegalRepresentative ∧
      f.representativeActsForPartyIdentity = f.partyIdentity)

theorem dva_s14_representation_is_available_to_party
    (f : DVASection14LegalRepresentationFacts)
    (h : DVASection14LegalRepresentationPermitted f)
    (hRepresentation : f.representationOccurs) :
    f.personIsPartyToProceedings ∧
      f.representativeQualifiesAsLegalRepresentative ∧
      f.representativeActsForPartyIdentity = f.partyIdentity :=
  h hRepresentation

example : DVASection14LegalRepresentationPermitted
    { partyIdentity := 14
      personIsPartyToProceedings := True
      representationOccurs := True
      representativeQualifiesAsLegalRepresentative := True
      representativeActsForPartyIdentity := 14 } := by
  exact fun _ => ⟨True.intro,True.intro,rfl⟩

example : ¬ DVASection14LegalRepresentationPermitted
    { partyIdentity := 14
      personIsPartyToProceedings := False
      representationOccurs := True
      representativeQualifiesAsLegalRepresentative := True
      representativeActsForPartyIdentity := 14 } := by
  intro h
  exact (h True.intro).1

example : ¬ DVASection14LegalRepresentationPermitted
    { partyIdentity := 14
      personIsPartyToProceedings := True
      representationOccurs := True
      representativeQualifiesAsLegalRepresentative := True
      representativeActsForPartyIdentity := 15 } := by
  intro h
  exact Nat.noConfusion (h True.intro).2.2

end DomesticViolenceAct
