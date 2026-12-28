import DVAActOnly.Relationships
import DVAActOnly.DomesticViolenceUmbrella

namespace DomesticViolenceAct

/-!
# DVA section 1: complainant, including a child in the complainant's care

The direct complainant route requires the person's DVA domestic relationship
with the respondent and the person's qualification as having been subjected
or allegedly subjected to an act of domestic violence.

The definition expressly includes any child in the care of the complainant.
That extension is represented as a distinct route: the primary complainant
must qualify under the direct route, and the child must be under 18 and in
that complainant's care. The child-in-care route does not invent a separate
domestic-relationship or domestic-violence requirement for the child.

No external child-care, custody or guardianship test is imported.
-/

structure DVASection1DirectComplainantFacts where
  personIdentity : Nat
  respondentIdentity : Nat
  isOrHasBeenSubjectedOrAllegedlySubjectedToAct : Prop
  domesticRelationshipEvidence : DVASection1DomesticRelationshipEvidence
  domesticViolenceFacts : DVASection1DomesticViolenceFacts

def DVASection1DirectComplainantQualifies
    (f : DVASection1DirectComplainantFacts) : Prop :=
  f.isOrHasBeenSubjectedOrAllegedlySubjectedToAct ∧
  f.domesticRelationshipEvidence.complainantIdentity = f.personIdentity ∧
  f.domesticRelationshipEvidence.respondentIdentity = f.respondentIdentity ∧
  DVASection1DomesticRelationshipEstablished f.domesticRelationshipEvidence ∧
  f.domesticViolenceFacts.complainantIdentity = f.personIdentity ∧
  DVASection1DomesticViolenceQualifies f.domesticViolenceFacts

structure DVASection1ChildInCareOfComplainantFacts where
  childIdentity : Nat
  childAgeInYears : Nat
  primaryComplainantFacts : DVASection1DirectComplainantFacts
  childInCareOfPrimaryComplainant : Prop

inductive DVASection1ComplainantEvidence
  | direct (facts : DVASection1DirectComplainantFacts)
  | childInCare (facts : DVASection1ChildInCareOfComplainantFacts)

/-- Identity of the person who is the complainant under the DVA
definition. For the child-in-care extension this is the child, not the
primary complainant whose qualification makes the extension available. -/
def DVASection1ComplainantPersonIdentity :
    DVASection1ComplainantEvidence → Nat
  | .direct facts => facts.personIdentity
  | .childInCare facts => facts.childIdentity

/-- The primary complainant whose direct qualification supports a
child-in-care complainant remains separately identifiable. -/
def DVASection1ComplainantPrimaryPersonIdentity :
    DVASection1ComplainantEvidence → Nat
  | .direct facts => facts.personIdentity
  | .childInCare facts => facts.primaryComplainantFacts.personIdentity

theorem dva_s1_complainant_person_identity_direct
    (facts : DVASection1DirectComplainantFacts) :
    DVASection1ComplainantPersonIdentity (.direct facts) =
      facts.personIdentity := rfl

theorem dva_s1_complainant_person_identity_child_in_care
    (facts : DVASection1ChildInCareOfComplainantFacts) :
    DVASection1ComplainantPersonIdentity (.childInCare facts) =
      facts.childIdentity := rfl

def DVASection1ComplainantQualifies :
    DVASection1ComplainantEvidence → Prop
  | .direct facts => DVASection1DirectComplainantQualifies facts
  | .childInCare facts =>
      DVASection1Child facts.childAgeInYears ∧
      DVASection1DirectComplainantQualifies facts.primaryComplainantFacts ∧
      facts.childInCareOfPrimaryComplainant

theorem dva_s1_complainant_direct_requires_relationship_and_domestic_violence
    (facts : DVASection1DirectComplainantFacts)
    (h : DVASection1DirectComplainantQualifies facts) :
    DVASection1DomesticRelationshipEstablished facts.domesticRelationshipEvidence ∧
    DVASection1DomesticViolenceQualifies facts.domesticViolenceFacts :=
  ⟨h.2.2.2.1,h.2.2.2.2.2⟩

theorem dva_s1_complainant_child_in_care_requires_under_18_and_qualifying_primary_complainant
    (facts : DVASection1ChildInCareOfComplainantFacts)
    (h : DVASection1ComplainantQualifies (.childInCare facts)) :
    DVASection1Child facts.childAgeInYears ∧
    DVASection1DirectComplainantQualifies facts.primaryComplainantFacts :=
  ⟨h.1,h.2.1⟩

theorem dva_s1_complainant_child_in_care_does_not_require_separate_DV_evidence_for_child
    (facts : DVASection1ChildInCareOfComplainantFacts)
    (h : DVASection1ComplainantQualifies (.childInCare facts)) :
    facts.childInCareOfPrimaryComplainant :=
  h.2.2

private def complainantRelationshipFixture
    (person respondent : Nat) :
    DVASection1DomesticRelationshipEvidence :=
  { complainantIdentity := person
    respondentIdentity := respondent
    route := .familyConsanguinityAffinityOrAdoption
    marriedUnderLawCustomOrReligion := False
    cohabitedInNatureOfMarriage := False
    parentOrHadParentalResponsibility := False
    familyRelatedByConsanguinityAffinityOrAdoption := True
    engagedDatingCustomaryOrActualOrPerceivedIntimateRelationship := False
    closeRelationshipAssessment := none
    sharedOrFormerlySharedResidence := False }

private def complainantDomesticViolenceFixture
    (person : Nat) : DVASection1DomesticViolenceFacts :=
  { complainantIdentity := person
    form := .physicalAbuse
    evidence := .physicalAbuse {
      complainantIdentity := person
      mechanism := .physicalViolence
      directedAtComplainant := True
      substanceClass := none
      substanceAdministrationWithoutConsent := False } }

private def directComplainantFixture
    (person respondent : Nat) : DVASection1DirectComplainantFacts :=
  { personIdentity := person
    respondentIdentity := respondent
    isOrHasBeenSubjectedOrAllegedlySubjectedToAct := True
    domesticRelationshipEvidence :=
      complainantRelationshipFixture person respondent
    domesticViolenceFacts := complainantDomesticViolenceFixture person }

example : DVASection1ComplainantQualifies
    (.direct (directComplainantFixture 1 2)) := by
  simp [DVASection1ComplainantQualifies,
    DVASection1DirectComplainantQualifies,
    DVASection1DomesticRelationshipEstablished,
    DVASection1DomesticViolenceQualifies,
    DVASection1DomesticViolenceEvidenceForm,
    DVASection1DomesticViolenceEvidenceComplainantIdentity,
    DVASection1DomesticViolenceEvidenceQualifies,
    DVASection1PhysicalAbuseQualifies,
    complainantRelationshipFixture,complainantDomesticViolenceFixture,
    directComplainantFixture]

example : DVASection1ComplainantQualifies
    (.childInCare {
      childIdentity := 3
      childAgeInYears := 12
      primaryComplainantFacts := directComplainantFixture 1 2
      childInCareOfPrimaryComplainant := True }) := by
  simp [DVASection1ComplainantQualifies,
    DVASection1DirectComplainantQualifies,
    DVASection1DomesticRelationshipEstablished,
    DVASection1DomesticViolenceQualifies,
    DVASection1DomesticViolenceEvidenceForm,
    DVASection1DomesticViolenceEvidenceComplainantIdentity,
    DVASection1DomesticViolenceEvidenceQualifies,
    DVASection1PhysicalAbuseQualifies,
    DVASection1Child,complainantRelationshipFixture,
    complainantDomesticViolenceFixture,directComplainantFixture]

example : ¬ DVASection1ComplainantQualifies
    (.childInCare {
      childIdentity := 3
      childAgeInYears := 18
      primaryComplainantFacts := directComplainantFixture 1 2
      childInCareOfPrimaryComplainant := True }) := by
  simp [DVASection1ComplainantQualifies,
    DVASection1DirectComplainantQualifies,
    DVASection1DomesticRelationshipEstablished,
    DVASection1DomesticViolenceQualifies,
    DVASection1DomesticViolenceEvidenceForm,
    DVASection1DomesticViolenceEvidenceComplainantIdentity,
    DVASection1DomesticViolenceEvidenceQualifies,
    DVASection1PhysicalAbuseQualifies,
    DVASection1Child,complainantRelationshipFixture,
    complainantDomesticViolenceFixture,directComplainantFixture]

example : ¬ DVASection1ComplainantQualifies
    (.childInCare {
      childIdentity := 3
      childAgeInYears := 12
      primaryComplainantFacts := directComplainantFixture 1 2
      childInCareOfPrimaryComplainant := False }) := by
  simp [DVASection1ComplainantQualifies,
    DVASection1DirectComplainantQualifies,
    DVASection1DomesticRelationshipEstablished,
    DVASection1DomesticViolenceQualifies,
    DVASection1DomesticViolenceEvidenceForm,
    DVASection1DomesticViolenceEvidenceComplainantIdentity,
    DVASection1DomesticViolenceEvidenceQualifies,
    DVASection1PhysicalAbuseQualifies,
    DVASection1Child,complainantRelationshipFixture,
    complainantDomesticViolenceFixture,directComplainantFixture]

example : ¬ DVASection1DirectComplainantQualifies
    { (directComplainantFixture 1 2) with
      domesticViolenceFacts := complainantDomesticViolenceFixture 9 } := by
  simp [DVASection1DirectComplainantQualifies,
    DVASection1DomesticRelationshipEstablished,
    DVASection1DomesticViolenceQualifies,
    DVASection1DomesticViolenceEvidenceForm,
    DVASection1DomesticViolenceEvidenceComplainantIdentity,
    DVASection1DomesticViolenceEvidenceQualifies,
    DVASection1PhysicalAbuseQualifies,
    complainantRelationshipFixture,complainantDomesticViolenceFixture,
    directComplainantFixture]


example : ¬ DVASection1DirectComplainantQualifies
    { (directComplainantFixture 1 2) with
      isOrHasBeenSubjectedOrAllegedlySubjectedToAct := False } := by
  simp [DVASection1DirectComplainantQualifies,
    DVASection1DomesticRelationshipEstablished,
    DVASection1DomesticViolenceQualifies,
    DVASection1DomesticViolenceEvidenceForm,
    DVASection1DomesticViolenceEvidenceComplainantIdentity,
    DVASection1DomesticViolenceEvidenceQualifies,
    DVASection1PhysicalAbuseQualifies,
    complainantRelationshipFixture,complainantDomesticViolenceFixture,
    directComplainantFixture]

end DomesticViolenceAct
