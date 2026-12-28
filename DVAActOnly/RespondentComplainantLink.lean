import DVAActOnly.RespondentAttribution
import DVAActOnly.Complainant

namespace DomesticViolenceAct

/-!
# DVA section 1 respondent ↔ complainant definition link

The respondent definition refers to a complainant. This bridge composes the
DVA respondent predicate with the DVA complainant definition and binds the
same respondent and the same underlying direct complainant/domestic-
relationship evidence.

For the complainant's child-in-care extension, the respondent's domestic
relationship remains linked to the primary complainant facts, while the
child remains separately identified as the child included by the complainant
definition. No separate respondent relationship or domestic-violence act is
invented for that child.
-/

def DVASection1ComplainantPrimaryPersonIdentity :
    DVASection1ComplainantEvidence → Nat
  | .direct facts => facts.personIdentity
  | .childInCare facts => facts.primaryComplainantFacts.personIdentity

def DVASection1ComplainantPrimaryRespondentIdentity :
    DVASection1ComplainantEvidence → Nat
  | .direct facts => facts.respondentIdentity
  | .childInCare facts => facts.primaryComplainantFacts.respondentIdentity

def DVASection1ComplainantPrimaryRelationshipEvidence :
    DVASection1ComplainantEvidence →
      DVASection1DomesticRelationshipEvidence
  | .direct facts => facts.domesticRelationshipEvidence
  | .childInCare facts =>
      facts.primaryComplainantFacts.domesticRelationshipEvidence

structure DVASection1RespondentComplainantDefinitionLinkFacts where
  respondentFacts : DVASection1RespondentFacts
  complainantEvidence : DVASection1ComplainantEvidence

def DVASection1RespondentComplainantDefinitionLinkQualifies
    (f : DVASection1RespondentComplainantDefinitionLinkFacts) : Prop :=
  DVASection1RespondentQualifies f.respondentFacts ∧
  DVASection1ComplainantQualifies f.complainantEvidence ∧
  DVASection1ComplainantPrimaryPersonIdentity f.complainantEvidence =
    f.respondentFacts.complainantIdentity ∧
  DVASection1ComplainantPrimaryRespondentIdentity f.complainantEvidence =
    f.respondentFacts.respondentIdentity ∧
  DVASection1ComplainantPrimaryRelationshipEvidence f.complainantEvidence =
    f.respondentFacts.domesticRelationshipEvidence

theorem dva_s1_respondent_complainant_link_requires_both_DVA_definitions
    (f : DVASection1RespondentComplainantDefinitionLinkFacts)
    (h : DVASection1RespondentComplainantDefinitionLinkQualifies f) :
    DVASection1RespondentQualifies f.respondentFacts ∧
    DVASection1ComplainantQualifies f.complainantEvidence :=
  ⟨h.1,h.2.1⟩

theorem dva_s1_respondent_complainant_link_binds_same_primary_person_and_respondent
    (f : DVASection1RespondentComplainantDefinitionLinkFacts)
    (h : DVASection1RespondentComplainantDefinitionLinkQualifies f) :
    DVASection1ComplainantPrimaryPersonIdentity f.complainantEvidence =
      f.respondentFacts.complainantIdentity ∧
    DVASection1ComplainantPrimaryRespondentIdentity f.complainantEvidence =
      f.respondentFacts.respondentIdentity :=
  ⟨h.2.2.1,h.2.2.2.1⟩

theorem dva_s1_respondent_complainant_link_binds_same_domestic_relationship
    (f : DVASection1RespondentComplainantDefinitionLinkFacts)
    (h : DVASection1RespondentComplainantDefinitionLinkQualifies f) :
    DVASection1ComplainantPrimaryRelationshipEvidence f.complainantEvidence =
      f.respondentFacts.domesticRelationshipEvidence :=
  h.2.2.2.2

private def respondentComplainantRelationship
    (complainant respondent : Nat) :
    DVASection1DomesticRelationshipEvidence :=
  { complainantIdentity := complainant
    respondentIdentity := respondent
    route := .familyConsanguinityAffinityOrAdoption
    marriedUnderLawCustomOrReligion := False
    cohabitedInNatureOfMarriage := False
    parentOrHadParentalResponsibility := False
    familyRelatedByConsanguinityAffinityOrAdoption := True
    engagedDatingCustomaryOrActualOrPerceivedIntimateRelationship := False
    closeRelationshipAssessment := none
    sharedOrFormerlySharedResidence := False }

private def respondentComplainantDomesticViolence
    (complainant : Nat) : DVASection1DomesticViolenceFacts :=
  { complainantIdentity := complainant
    form := .physicalAbuse
    evidence := .physicalAbuse {
      complainantIdentity := complainant
      mechanism := .physicalViolence
      directedAtComplainant := True
      substanceClass := none
      substanceAdministrationWithoutConsent := False } }

private def respondentComplainantDirectFacts
    (complainant respondent : Nat) : DVASection1DirectComplainantFacts :=
  { personIdentity := complainant
    respondentIdentity := respondent
    isOrHasBeenSubjectedOrAllegedlySubjectedToAct := True
    domesticRelationshipEvidence :=
      respondentComplainantRelationship complainant respondent
    domesticViolenceFacts := respondentComplainantDomesticViolence complainant }

private def respondentComplainantRespondentFacts
    (complainant respondent : Nat) :
    DVASection1RespondentFacts :=
  { respondentIdentity := respondent
    complainantIdentity := complainant
    domesticRelationshipEvidence :=
      respondentComplainantRelationship complainant respondent
    respondentCommittedOrAllegedlyCommittedActOfDomesticViolenceAgainstComplainant := True
    respondentUsedOrAllegedlyUsedThirdPartyActor := False
    thirdPartyActorEvidence := none }

example : DVASection1RespondentComplainantDefinitionLinkQualifies
    { respondentFacts := respondentComplainantRespondentFacts 1 2
      complainantEvidence := .direct (respondentComplainantDirectFacts 1 2) } := by
  simp [DVASection1RespondentComplainantDefinitionLinkQualifies,
    DVASection1RespondentQualifies,
    DVASection1RespondentDomesticRelationshipLinked,
    DVASection1DomesticRelationshipEstablished,
    DVASection1ComplainantQualifies,
    DVASection1DirectComplainantQualifies,
    DVASection1DomesticViolenceQualifies,
    DVASection1DomesticViolenceEvidenceForm,
    DVASection1DomesticViolenceEvidenceComplainantIdentity,
    DVASection1DomesticViolenceEvidenceQualifies,
    DVASection1PhysicalAbuseQualifies,
    DVASection1ComplainantPrimaryPersonIdentity,
    DVASection1ComplainantPrimaryRespondentIdentity,
    DVASection1ComplainantPrimaryRelationshipEvidence,
    respondentComplainantRelationship,respondentComplainantDomesticViolence,
    respondentComplainantDirectFacts,respondentComplainantRespondentFacts]

example : DVASection1RespondentComplainantDefinitionLinkQualifies
    { respondentFacts := respondentComplainantRespondentFacts 1 2
      complainantEvidence := .childInCare {
        childIdentity := 3
        childAgeInYears := 12
        primaryComplainantFacts := respondentComplainantDirectFacts 1 2
        childInCareOfPrimaryComplainant := True } } := by
  simp [DVASection1RespondentComplainantDefinitionLinkQualifies,
    DVASection1RespondentQualifies,
    DVASection1RespondentDomesticRelationshipLinked,
    DVASection1DomesticRelationshipEstablished,
    DVASection1ComplainantQualifies,
    DVASection1DirectComplainantQualifies,
    DVASection1DomesticViolenceQualifies,
    DVASection1DomesticViolenceEvidenceForm,
    DVASection1DomesticViolenceEvidenceComplainantIdentity,
    DVASection1DomesticViolenceEvidenceQualifies,
    DVASection1PhysicalAbuseQualifies,
    DVASection1Child,
    DVASection1ComplainantPrimaryPersonIdentity,
    DVASection1ComplainantPrimaryRespondentIdentity,
    DVASection1ComplainantPrimaryRelationshipEvidence,
    respondentComplainantRelationship,respondentComplainantDomesticViolence,
    respondentComplainantDirectFacts,respondentComplainantRespondentFacts]

example : ¬ DVASection1RespondentComplainantDefinitionLinkQualifies
    { respondentFacts :=
        { respondentComplainantRespondentFacts 1 2 with respondentIdentity := 9 }
      complainantEvidence := .direct (respondentComplainantDirectFacts 1 2) } := by
  simp [DVASection1RespondentComplainantDefinitionLinkQualifies,
    DVASection1RespondentQualifies,
    DVASection1RespondentDomesticRelationshipLinked,
    DVASection1DomesticRelationshipEstablished,
    DVASection1ComplainantQualifies,
    DVASection1DirectComplainantQualifies,
    DVASection1DomesticViolenceQualifies,
    DVASection1DomesticViolenceEvidenceForm,
    DVASection1DomesticViolenceEvidenceComplainantIdentity,
    DVASection1DomesticViolenceEvidenceQualifies,
    DVASection1PhysicalAbuseQualifies,
    DVASection1ComplainantPrimaryPersonIdentity,
    DVASection1ComplainantPrimaryRespondentIdentity,
    DVASection1ComplainantPrimaryRelationshipEvidence,
    respondentComplainantRelationship,respondentComplainantDomesticViolence,
    respondentComplainantDirectFacts,respondentComplainantRespondentFacts]


example : ¬ DVASection1RespondentComplainantDefinitionLinkQualifies
    { respondentFacts :=
        { respondentComplainantRespondentFacts 1 2 with complainantIdentity := 9 }
      complainantEvidence := .direct (respondentComplainantDirectFacts 1 2) } := by
  simp [DVASection1RespondentComplainantDefinitionLinkQualifies,
    DVASection1RespondentQualifies,
    DVASection1RespondentDomesticRelationshipLinked,
    DVASection1DomesticRelationshipEstablished,
    DVASection1ComplainantQualifies,
    DVASection1DirectComplainantQualifies,
    DVASection1DomesticViolenceQualifies,
    DVASection1DomesticViolenceEvidenceForm,
    DVASection1DomesticViolenceEvidenceComplainantIdentity,
    DVASection1DomesticViolenceEvidenceQualifies,
    DVASection1PhysicalAbuseQualifies,
    DVASection1ComplainantPrimaryPersonIdentity,
    DVASection1ComplainantPrimaryRespondentIdentity,
    DVASection1ComplainantPrimaryRelationshipEvidence,
    respondentComplainantRelationship,respondentComplainantDomesticViolence,
    respondentComplainantDirectFacts,respondentComplainantRespondentFacts]

example : ¬ DVASection1RespondentComplainantDefinitionLinkQualifies
    { respondentFacts := respondentComplainantRespondentFacts 9 2
        (respondentComplainantRelationship 9 2)
      complainantEvidence := .childInCare {
        childIdentity := 3
        childAgeInYears := 12
        primaryComplainantFacts := respondentComplainantDirectFacts 1 2
        childInCareOfPrimaryComplainant := True } } := by
  simp [DVASection1RespondentComplainantDefinitionLinkQualifies,
    DVASection1RespondentQualifies,
    DVASection1RespondentDomesticRelationshipLinked,
    DVASection1DomesticRelationshipEstablished,
    DVASection1ComplainantQualifies,
    DVASection1DirectComplainantQualifies,
    DVASection1DomesticViolenceQualifies,
    DVASection1DomesticViolenceEvidenceForm,
    DVASection1DomesticViolenceEvidenceComplainantIdentity,
    DVASection1DomesticViolenceEvidenceQualifies,
    DVASection1PhysicalAbuseQualifies,
    DVASection1Child,
    DVASection1ComplainantPrimaryPersonIdentity,
    DVASection1ComplainantPrimaryRespondentIdentity,
    DVASection1ComplainantPrimaryRelationshipEvidence,
    respondentComplainantRelationship,respondentComplainantDomesticViolence,
    respondentComplainantDirectFacts,respondentComplainantRespondentFacts]

end DomesticViolenceAct
