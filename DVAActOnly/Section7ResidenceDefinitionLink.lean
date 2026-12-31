import DVAActOnly.ResidenceDefinition
import DVAActOnly.Section7SharedResidenceHousingPayments
import DVAActOnly.Section7ProhibitionRoutes

namespace DomesticViolenceAct

/-!
# DVA section 1 "residence" — section 7(1)(c)–(e) consumer links

The section 1 residence definition is consumed by shared-residence
prohibition (c), specified-part prohibition (d), and complainant-residence
prohibition (e). The shared routes bind the same complainant, respondent
and residence. The complainant-only route does not invent a shared-occupancy
condition. The natural-person residential-use condition applies to each
place. No external property or housing law is imported.
-/

structure DVASection7_1_CResidenceDefinitionLinkFacts where
  prohibitionFacts : DVASection7_1_CSharedResidenceProhibitionFacts
  residenceFacts : DVASection1ResidenceFacts
  relationFacts : DVASection1ResidenceRelationFacts

def DVASection7_1_CResidenceDefinitionLinked
    (f : DVASection7_1_CResidenceDefinitionLinkFacts) : Prop :=
  DVASection7_1_CSharedResidenceProhibitionPermitted f.prohibitionFacts ∧
  (f.prohibitionFacts.prohibitionImposed →
    (DVASection1ResidenceQualifies f.residenceFacts ∧
      f.residenceFacts.residenceIdentity =
        f.prohibitionFacts.sharedResidenceIdentity ∧
      f.relationFacts.residenceIdentity = f.residenceFacts.residenceIdentity ∧
      f.relationFacts.complainantIdentity =
        f.prohibitionFacts.complainantIdentity ∧
      f.relationFacts.respondentIdentity =
        f.prohibitionFacts.respondentIdentity ∧
      f.relationFacts.sharedByComplainantAndRespondent ∧
      f.prohibitionFacts.sharedByComplainantAndRespondent))

theorem dva_s7_1_c_shared_residence_uses_DVA_definition_and_same_parties
    (f : DVASection7_1_CResidenceDefinitionLinkFacts)
    (h : DVASection7_1_CResidenceDefinitionLinked f)
    (hImposed : f.prohibitionFacts.prohibitionImposed) :
    DVASection1ResidenceQualifies f.residenceFacts ∧
    f.residenceFacts.residenceIdentity =
      f.prohibitionFacts.sharedResidenceIdentity ∧
    f.relationFacts.complainantIdentity =
      f.prohibitionFacts.complainantIdentity ∧
    f.relationFacts.respondentIdentity =
      f.prohibitionFacts.respondentIdentity := by
  rcases h.2 hImposed with
    ⟨hResidence,hResidenceIdentity,_,hComplainant,hRespondent,_,_⟩
  exact ⟨hResidence,hResidenceIdentity,hComplainant,hRespondent⟩

structure DVASection7_1_DResidenceDefinitionLinkFacts where
  prohibitionFacts : DVASection7_1DSpecifiedPartProhibitionFacts
  residenceFacts : DVASection1ResidenceFacts
  relationFacts : DVASection1ResidenceRelationFacts

def DVASection7_1_DResidenceDefinitionLinked
    (f : DVASection7_1_DResidenceDefinitionLinkFacts) : Prop :=
  DVASection7_1DSpecifiedPartProhibitionPermitted f.prohibitionFacts ∧
  (f.prohibitionFacts.prohibitionImposed →
    (DVASection1ResidenceQualifies f.residenceFacts ∧
      f.residenceFacts.residenceIdentity =
        f.prohibitionFacts.sharedResidenceIdentity ∧
      f.relationFacts.residenceIdentity = f.residenceFacts.residenceIdentity ∧
      f.relationFacts.complainantIdentity =
        f.prohibitionFacts.context.complainantIdentity ∧
      f.relationFacts.respondentIdentity =
        f.prohibitionFacts.context.respondentIdentity ∧
      f.relationFacts.sharedByComplainantAndRespondent ∧
      f.prohibitionFacts.sharedByComplainantAndRespondent))

theorem dva_s7_1_d_specified_part_uses_DVA_residence_without_c_best_interests
    (f : DVASection7_1_DResidenceDefinitionLinkFacts)
    (h : DVASection7_1_DResidenceDefinitionLinked f)
    (hImposed : f.prohibitionFacts.prohibitionImposed) :
    DVASection1ResidenceQualifies f.residenceFacts ∧
    f.residenceFacts.residenceIdentity =
      f.prohibitionFacts.sharedResidenceIdentity ∧
    f.relationFacts.sharedByComplainantAndRespondent ∧
    f.prohibitionFacts.specifiedPartParentResidenceIdentity =
      f.residenceFacts.residenceIdentity ∧
    f.prohibitionFacts.specifiedPartBelongsToSharedResidence := by
  rcases h.2 hImposed with
    ⟨hResidence,hResidenceIdentity,_,_,_,hShared,_⟩
  have hPart := h.1 hImposed
  have hPartSameResidence := hPart.2.2.2.1.trans hResidenceIdentity.symm
  exact ⟨hResidence,hResidenceIdentity,hShared,hPartSameResidence,hPart.2.2.2.2⟩



structure DVASection7_1_GResidenceDefinitionLinkFacts where
  prohibitionFacts : DVASection7_1GPreventionProhibitionFacts
  residenceFacts : DVASection1ResidenceFacts
  relationFacts : DVASection1ResidenceRelationFacts

def DVASection7_1_GResidenceDefinitionLinked
    (f : DVASection7_1_GResidenceDefinitionLinkFacts) : Prop :=
  DVASection7_1GPreventionProhibitionPermitted f.prohibitionFacts ∧
  (f.prohibitionFacts.prohibitionImposed →
    (DVASection1ResidenceQualifies f.residenceFacts ∧
      f.residenceFacts.residenceIdentity =
        f.prohibitionFacts.sharedResidenceIdentity ∧
      f.relationFacts.residenceIdentity = f.residenceFacts.residenceIdentity ∧
      f.relationFacts.complainantIdentity =
        f.prohibitionFacts.context.complainantIdentity ∧
      f.relationFacts.respondentIdentity =
        f.prohibitionFacts.context.respondentIdentity ∧
      f.relationFacts.sharedByComplainantAndRespondent ∧
      f.prohibitionFacts.sharedByComplainantAndRespondent ∧
      f.relationFacts.complainantOrdinarilyLivesOrLivedInResidence))

theorem dva_s7_1_g_shared_residence_uses_DVA_definition_and_same_parties
    (f : DVASection7_1_GResidenceDefinitionLinkFacts)
    (h : DVASection7_1_GResidenceDefinitionLinked f)
    (hImposed : f.prohibitionFacts.prohibitionImposed) :
    DVASection1ResidenceQualifies f.residenceFacts ∧
      f.residenceFacts.residenceIdentity =
        f.prohibitionFacts.sharedResidenceIdentity ∧
      f.relationFacts.complainantIdentity =
        f.prohibitionFacts.context.complainantIdentity ∧
      f.relationFacts.respondentIdentity =
        f.prohibitionFacts.context.respondentIdentity ∧
      f.relationFacts.complainantOrdinarilyLivesOrLivedInResidence := by
  rcases h.2 hImposed with
    ⟨hResidence,hResidenceIdentity,_,hComplainant,hRespondent,_,_,hOrdinarily⟩
  exact ⟨hResidence,hResidenceIdentity,hComplainant,hRespondent,hOrdinarily⟩


structure DVASection7_1_EResidenceDefinitionLinkFacts where
  prohibitionFacts : DVASection7_1EComplainantResidenceProhibitionFacts
  residenceFacts : DVASection1ResidenceFacts
  relationFacts : DVASection1ResidenceRelationFacts

def DVASection7_1_EResidenceDefinitionLinked
    (f : DVASection7_1_EResidenceDefinitionLinkFacts) : Prop :=
  DVASection7_1EComplainantResidenceProhibitionPermitted
    f.prohibitionFacts ∧
  (f.prohibitionFacts.prohibitionImposed →
    (DVASection1ResidenceQualifies f.residenceFacts ∧
      f.residenceFacts.residenceIdentity =
        f.prohibitionFacts.complainantResidenceIdentity ∧
      f.relationFacts.residenceIdentity = f.residenceFacts.residenceIdentity ∧
      f.relationFacts.complainantIdentity =
        f.prohibitionFacts.context.complainantIdentity ∧
      f.relationFacts.complainantUsesResidence ∧
      f.prohibitionFacts.identifiedAsComplainantResidence))

theorem dva_s7_1_e_complainant_residence_uses_DVA_definition_without_sharedness
    (f : DVASection7_1_EResidenceDefinitionLinkFacts)
    (h : DVASection7_1_EResidenceDefinitionLinked f)
    (hImposed : f.prohibitionFacts.prohibitionImposed) :
    DVASection1ResidenceQualifies f.residenceFacts ∧
    f.residenceFacts.residenceIdentity =
      f.prohibitionFacts.complainantResidenceIdentity ∧
    f.relationFacts.complainantIdentity =
      f.prohibitionFacts.context.complainantIdentity ∧
    f.relationFacts.complainantUsesResidence := by
  rcases h.2 hImposed with
    ⟨hResidence,hResidenceIdentity,_,hComplainant,hUses,_⟩
  exact ⟨hResidence,hResidenceIdentity,hComplainant,hUses⟩

private def s7ResidenceComplainantEvidence :
    DVASection1ComplainantEvidence :=
  .direct {
    personIdentity := 2
    respondentIdentity := 3
    isOrHasBeenSubjectedOrAllegedlySubjectedToAct := True
    domesticRelationshipEvidence := {
      complainantIdentity := 2
      respondentIdentity := 3
      route := .familyConsanguinityAffinityOrAdoption
      marriedUnderLawCustomOrReligion := False
      cohabitedInNatureOfMarriage := False
      parentOrHadParentalResponsibility := False
      familyRelatedByConsanguinityAffinityOrAdoption := True
      engagedDatingCustomaryOrActualOrPerceivedIntimateRelationship := False
      closeRelationshipAssessment := none
      sharedOrFormerlySharedResidence := False }
    domesticViolenceFacts := {
      complainantIdentity := 2
      form := .physicalAbuse
      evidence := .physicalAbuse {
        complainantIdentity := 2
        mechanism := .physicalViolence
        directedAtComplainant := True
        substanceClass := none
        substanceAdministrationWithoutConsent := False } } }

private def s7ResidenceCourt : DVASection1CourtFacts :=
  { courtIdentity := 1
    anyCourtContemplatedUnderReferencedMagistratesCourtsAct := False
    familyCourtEstablishedInTermsOfAnActOfParliament := False
    magistratesCourtForDistrictContemplatedUnderReferencedAct := True }

private def s7ResidenceEvidence : DVASection1ResidenceFacts :=
  { residenceIdentity := 40
    kind := .boat
    usedAsPlaceOfResidenceByNaturalPerson := True
    otherPersonsAlsoOccupy := True }

private def s7SharedResidenceRelation : DVASection1ResidenceRelationFacts :=
  { residenceIdentity := 40
    complainantIdentity := 2
    respondentIdentity := 3
    sharedByComplainantAndRespondent := True
    complainantUsesResidence := True
    complainantOrdinarilyLivesOrLivedInResidence := True }

private def s7SharedResidenceLink : DVASection7_1_CResidenceDefinitionLinkFacts :=
  { prohibitionFacts := {
      protectionOrderIdentity := 10
      protectionOrderSource := .section6
      courtIdentity := 1
      courtFacts := s7ResidenceCourt
      complainantIdentity := 2
      complainantEvidence := s7ResidenceComplainantEvidence
      respondentIdentity := 3
      sharedResidenceIdentity := 40
      sharedByComplainantAndRespondent := True
      courtSatisfiedBestInterestsOfComplainant := True
      prohibitionImposed := True }
    residenceFacts := s7ResidenceEvidence
    relationFacts := s7SharedResidenceRelation }

private def s7SpecifiedPartResidenceLink : DVASection7_1_DResidenceDefinitionLinkFacts :=
  { prohibitionFacts := {
      context := {
        protectionOrderIdentity := 10
        protectionOrderSource := .section6
        courtIdentity := 1
        courtFacts := s7ResidenceCourt
        complainantIdentity := 2
        complainantEvidence := s7ResidenceComplainantEvidence
        respondentIdentity := 3 }
      sharedResidenceIdentity := 40
      sharedByComplainantAndRespondent := True
      specifiedPartIdentity := 41
      orderSpecifiedPartIdentity := 41
      specifiedPartParentResidenceIdentity := 40
      specifiedPartBelongsToSharedResidence := True
      prohibitionImposed := True }
    residenceFacts := s7ResidenceEvidence
    relationFacts := s7SharedResidenceRelation }



private def s7PreventionResidenceLink : DVASection7_1_GResidenceDefinitionLinkFacts :=
  { prohibitionFacts := {
      context := {
        protectionOrderIdentity := 12
        protectionOrderSource := .section6
        courtIdentity := 1
        courtFacts := s7ResidenceCourt
        complainantIdentity := 2
        complainantEvidence := s7ResidenceComplainantEvidence
        respondentIdentity := 3 }
      sharedResidenceIdentity := 40
      sharedByComplainantAndRespondent := True
      complainantOrdinarilyLivesOrLivedInSharedResidence := True
      locationKind := .specifiedPart
      specifiedPartIdentity := some 41
      orderSpecifiedPartIdentity := some 41
      specifiedPartParentResidenceIdentity := some 40
      specifiedPartBelongsToSharedResidence := True
      respondentPreventionOfEntryOrRemainingSpecifiedAsProhibited := True
      prohibitionImposed := True }
    residenceFacts := s7ResidenceEvidence
    relationFacts := s7SharedResidenceRelation }


private def s7ComplainantResidenceLink : DVASection7_1_EResidenceDefinitionLinkFacts :=
  { prohibitionFacts := {
      context := {
        protectionOrderIdentity := 11
        protectionOrderSource := .section5
        courtIdentity := 1
        courtFacts := s7ResidenceCourt
        complainantIdentity := 2
        complainantEvidence := s7ResidenceComplainantEvidence
        respondentIdentity := 3 }
      complainantResidenceIdentity := 42
      identifiedAsComplainantResidence := True
      prohibitionImposed := True }
    residenceFacts := {
      residenceIdentity := 42
      kind := .room
      usedAsPlaceOfResidenceByNaturalPerson := True
      otherPersonsAlsoOccupy := False }
    relationFacts := {
      residenceIdentity := 42
      complainantIdentity := 2
      respondentIdentity := 3
      sharedByComplainantAndRespondent := False
      complainantUsesResidence := True
      complainantOrdinarilyLivesOrLivedInResidence := True } }

example : DVASection7_1_CResidenceDefinitionLinked s7SharedResidenceLink := by
  simp [DVASection7_1_CResidenceDefinitionLinked,
    DVASection7_1_CSharedResidenceProhibitionPermitted,
    DVASection7_1_CComplainantRespondentIdentityLinked,
    DVASection1ComplainantQualifies,DVASection1DirectComplainantQualifies,
    DVASection1ComplainantPersonIdentity,
    DVASection1DomesticRelationshipEstablished,
    DVASection1DomesticViolenceQualifies,
    DVASection1DomesticViolenceEvidenceForm,
    DVASection1DomesticViolenceEvidenceComplainantIdentity,
    DVASection1DomesticViolenceEvidenceQualifies,
    DVASection1PhysicalAbuseQualifies,s7ResidenceComplainantEvidence,
    DVASection1ResidenceQualifies,DVASection1CourtQualifies,
    DVASection1CourtQualifiesForVersion,s7SharedResidenceLink,
    s7ResidenceEvidence,s7SharedResidenceRelation,s7ResidenceCourt]

example : DVASection7_1_DResidenceDefinitionLinked
    s7SpecifiedPartResidenceLink := by
  simp [DVASection7_1_DResidenceDefinitionLinked,
    DVASection7_1DSpecifiedPartProhibitionPermitted,
    DVASection7_1ProhibitionContextQualifies,
    DVASection7_1ComplainantRespondentIdentityLinked,
    DVASection1ComplainantQualifies,DVASection1DirectComplainantQualifies,
    DVASection1ComplainantPersonIdentity,
    DVASection1DomesticRelationshipEstablished,
    DVASection1DomesticViolenceQualifies,
    DVASection1DomesticViolenceEvidenceForm,
    DVASection1DomesticViolenceEvidenceComplainantIdentity,
    DVASection1DomesticViolenceEvidenceQualifies,
    DVASection1PhysicalAbuseQualifies,s7ResidenceComplainantEvidence,
    DVASection1ResidenceQualifies,DVASection1CourtQualifies,
    DVASection1CourtQualifiesForVersion,s7SpecifiedPartResidenceLink,
    s7ResidenceEvidence,s7SharedResidenceRelation,s7ResidenceCourt]



example : DVASection7_1_GResidenceDefinitionLinked
    s7PreventionResidenceLink := by
  simp [DVASection7_1_GResidenceDefinitionLinked,
    DVASection7_1GPreventionProhibitionPermitted,
    DVASection7_1ProhibitionContextQualifies,
    DVASection7_1ComplainantRespondentIdentityLinked,
    DVASection1ComplainantQualifies,DVASection1DirectComplainantQualifies,
    DVASection1ComplainantPersonIdentity,
    DVASection1DomesticRelationshipEstablished,
    DVASection1DomesticViolenceQualifies,
    DVASection1DomesticViolenceEvidenceForm,
    DVASection1DomesticViolenceEvidenceComplainantIdentity,
    DVASection1DomesticViolenceEvidenceQualifies,
    DVASection1PhysicalAbuseQualifies,s7ResidenceComplainantEvidence,
    DVASection1ResidenceQualifies,DVASection1CourtQualifies,
    DVASection1CourtQualifiesForVersion,s7PreventionResidenceLink,
    s7ResidenceEvidence,s7SharedResidenceRelation,s7ResidenceCourt]

example : ¬ DVASection7_1_GResidenceDefinitionLinked
    { s7PreventionResidenceLink with
      relationFacts :=
        { s7SharedResidenceRelation with
          complainantOrdinarilyLivesOrLivedInResidence := False } } := by
  simp [DVASection7_1_GResidenceDefinitionLinked,
    DVASection7_1GPreventionProhibitionPermitted,
    DVASection7_1ProhibitionContextQualifies,
    DVASection7_1ComplainantRespondentIdentityLinked,
    DVASection1ComplainantQualifies,DVASection1DirectComplainantQualifies,
    DVASection1ComplainantPersonIdentity,
    DVASection1DomesticRelationshipEstablished,
    DVASection1DomesticViolenceQualifies,
    DVASection1DomesticViolenceEvidenceForm,
    DVASection1DomesticViolenceEvidenceComplainantIdentity,
    DVASection1DomesticViolenceEvidenceQualifies,
    DVASection1PhysicalAbuseQualifies,s7ResidenceComplainantEvidence,
    DVASection1ResidenceQualifies,DVASection1CourtQualifies,
    DVASection1CourtQualifiesForVersion,s7PreventionResidenceLink,
    s7ResidenceEvidence,s7SharedResidenceRelation,s7ResidenceCourt]


example : DVASection7_1_EResidenceDefinitionLinked
    s7ComplainantResidenceLink := by
  simp [DVASection7_1_EResidenceDefinitionLinked,
    DVASection7_1EComplainantResidenceProhibitionPermitted,
    DVASection7_1ProhibitionContextQualifies,
    DVASection7_1ComplainantRespondentIdentityLinked,
    DVASection1ComplainantQualifies,DVASection1DirectComplainantQualifies,
    DVASection1ComplainantPersonIdentity,
    DVASection1DomesticRelationshipEstablished,
    DVASection1DomesticViolenceQualifies,
    DVASection1DomesticViolenceEvidenceForm,
    DVASection1DomesticViolenceEvidenceComplainantIdentity,
    DVASection1DomesticViolenceEvidenceQualifies,
    DVASection1PhysicalAbuseQualifies,s7ResidenceComplainantEvidence,
    DVASection1ResidenceQualifies,DVASection1CourtQualifies,
    DVASection1CourtQualifiesForVersion,s7ComplainantResidenceLink,
    s7ResidenceCourt]

example : ¬ DVASection7_1_CResidenceDefinitionLinked
    { s7SharedResidenceLink with
      relationFacts := {
        s7SharedResidenceRelation with residenceIdentity := 99 } } := by
  simp [DVASection7_1_CResidenceDefinitionLinked,
    DVASection7_1_CSharedResidenceProhibitionPermitted,
    DVASection7_1_CComplainantRespondentIdentityLinked,
    DVASection1ComplainantQualifies,DVASection1DirectComplainantQualifies,
    DVASection1ComplainantPersonIdentity,
    DVASection1DomesticRelationshipEstablished,
    DVASection1DomesticViolenceQualifies,
    DVASection1DomesticViolenceEvidenceForm,
    DVASection1DomesticViolenceEvidenceComplainantIdentity,
    DVASection1DomesticViolenceEvidenceQualifies,
    DVASection1PhysicalAbuseQualifies,s7ResidenceComplainantEvidence,
    DVASection1ResidenceQualifies,DVASection1CourtQualifies,
    DVASection1CourtQualifiesForVersion,s7SharedResidenceLink,
    s7ResidenceEvidence,s7SharedResidenceRelation,s7ResidenceCourt]

example : ¬ DVASection7_1_CResidenceDefinitionLinked
    { s7SharedResidenceLink with
      residenceFacts := {
        s7ResidenceEvidence with usedAsPlaceOfResidenceByNaturalPerson := False } } := by
  simp [DVASection7_1_CResidenceDefinitionLinked,
    DVASection7_1_CSharedResidenceProhibitionPermitted,
    DVASection7_1_CComplainantRespondentIdentityLinked,
    DVASection1ComplainantQualifies,DVASection1DirectComplainantQualifies,
    DVASection1ComplainantPersonIdentity,
    DVASection1DomesticRelationshipEstablished,
    DVASection1DomesticViolenceQualifies,
    DVASection1DomesticViolenceEvidenceForm,
    DVASection1DomesticViolenceEvidenceComplainantIdentity,
    DVASection1DomesticViolenceEvidenceQualifies,
    DVASection1PhysicalAbuseQualifies,s7ResidenceComplainantEvidence,
    DVASection1ResidenceQualifies,DVASection1CourtQualifies,
    DVASection1CourtQualifiesForVersion,s7SharedResidenceLink,
    s7ResidenceEvidence,s7SharedResidenceRelation,s7ResidenceCourt]

example : DVASection7_1_EResidenceDefinitionLinked
    { s7ComplainantResidenceLink with
      relationFacts := {
        s7ComplainantResidenceLink.relationFacts with
        sharedByComplainantAndRespondent := False } } := by
  simp [DVASection7_1_EResidenceDefinitionLinked,
    DVASection7_1EComplainantResidenceProhibitionPermitted,
    DVASection7_1ProhibitionContextQualifies,
    DVASection7_1ComplainantRespondentIdentityLinked,
    DVASection1ComplainantQualifies,DVASection1DirectComplainantQualifies,
    DVASection1ComplainantPersonIdentity,
    DVASection1DomesticRelationshipEstablished,
    DVASection1DomesticViolenceQualifies,
    DVASection1DomesticViolenceEvidenceForm,
    DVASection1DomesticViolenceEvidenceComplainantIdentity,
    DVASection1DomesticViolenceEvidenceQualifies,
    DVASection1PhysicalAbuseQualifies,s7ResidenceComplainantEvidence,
    DVASection1ResidenceQualifies,DVASection1CourtQualifies,
    DVASection1CourtQualifiesForVersion,s7ComplainantResidenceLink,
    s7ResidenceCourt]

end DomesticViolenceAct
