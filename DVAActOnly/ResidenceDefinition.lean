import DVAActOnly.Definitions

namespace DomesticViolenceAct

/-!
# DVA section 1(1): residence

The amended DVA definition is an inclusive list of structures/places,
followed by the qualifying condition that the structure or place is used
as a place of residence by a natural person. It does not require exclusive
occupancy. No property, tenancy, housing or municipal-law test is imported.
-/

inductive DVASection1ResidenceKind
  | building
  | house
  | room
  | shed
  | hut
  | tent
  | mobileHome
  | caravan
  | boat
  | otherPlace
  deriving DecidableEq, Repr

def dvaSection1ResidenceKinds : List DVASection1ResidenceKind :=
  [.building,.house,.room,.shed,.hut,.tent,.mobileHome,.caravan,.boat,.otherPlace]

theorem dva_s1_residence_examples_inventory :
    dvaSection1ResidenceKinds.length = 10 := by decide

structure DVASection1ResidenceFacts where
  residenceIdentity : Nat
  kind : DVASection1ResidenceKind
  usedAsPlaceOfResidenceByNaturalPerson : Prop
  otherPersonsAlsoOccupy : Prop

def DVASection1ResidenceQualifies
    (f : DVASection1ResidenceFacts) : Prop :=
  f.usedAsPlaceOfResidenceByNaturalPerson

theorem dva_s1_residence_requires_natural_person_residential_use
    (f : DVASection1ResidenceFacts)
    (h : DVASection1ResidenceQualifies f) :
    f.usedAsPlaceOfResidenceByNaturalPerson :=
  h

/-- A relation record keeps the residence ID and the relevant parties
separate from the definition of the place itself. Shared occupancy and
complainant use are independent facts. -/
structure DVASection1ResidenceRelationFacts where
  residenceIdentity : Nat
  complainantIdentity : Nat
  respondentIdentity : Nat
  sharedByComplainantAndRespondent : Prop
  complainantUsesResidence : Prop
  complainantOrdinarilyLivesOrLivedInResidence : Prop

theorem dva_s1_residence_does_not_require_exclusive_occupancy
    (f : DVASection1ResidenceFacts)
    (h : DVASection1ResidenceQualifies f) :
    f.otherPersonsAlsoOccupy → DVASection1ResidenceQualifies f :=
  fun _ => h

private def s1ResidenceBoatFixture : DVASection1ResidenceFacts :=
  { residenceIdentity := 40
    kind := .boat
    usedAsPlaceOfResidenceByNaturalPerson := True
    otherPersonsAlsoOccupy := True }

example : DVASection1ResidenceQualifies s1ResidenceBoatFixture := by
  simp [DVASection1ResidenceQualifies,s1ResidenceBoatFixture]

example : ¬ DVASection1ResidenceQualifies
    { s1ResidenceBoatFixture with
      usedAsPlaceOfResidenceByNaturalPerson := False } := by
  simp [DVASection1ResidenceQualifies,s1ResidenceBoatFixture]

end DomesticViolenceAct
