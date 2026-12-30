import DVAActOnly.Court
import DVAActOnly.PeaceOfficer
import DVAActOnly.Weapon
import DVAActOnly.Section7SharedResidenceHousingPayments
import DVAActOnly.Section7ProhibitionRoutes

namespace DomesticViolenceAct

/-!
# DVA section 7(2): additional conditions

The general power is discretionary and every imposed additional condition
must be reasonably necessary to protect and provide for the complainant's
safety, health or wellbeing. The examples in paragraphs (a) and (b) are
typed separately. The DVA's express reference to section 9 is retained as
an internal DVA cross-reference input pending the dedicated section 9
formalisation.

Paragraph (a)'s subparagraphs (i) and (ii) are preserved as sibling terms
inside one order record. The printed conjunction is not silently rewritten:
the model exposes the unresolved B2 reading as an explicit parameter
(both terms required, or either term selected) rather than choosing one.
Both single-term branches under the permissive reading and the no-term
boundary are regression-tested. Paragraph (b)'s police-station
recommendation remains a sibling route.
-/

/-- The two possible readings of the printed "and" between s 7(2)(a)(i)
and (ii). This is an explicit interpretation parameter, not an asserted
resolution of the statutory wording. -/
inductive DVASection7_2OrderConjunctionReading
  | bothTermsRequired
  | eitherTermMayBeSelected
  deriving DecidableEq, Repr

structure DVASection7_2WeaponSeizureTermFacts where
  protectionOrderIdentity : Nat
  respondentIdentity : Nat
  weaponEvidence : DVASection1WeaponEvidence
  section9WeaponIdentity : Nat
  weaponInRespondentPossessionOrControl : Prop
  possessionRespondentIdentity : Nat
  section9DVAReferenceSatisfied : Prop
  termImposed : Prop

def DVASection7_2WeaponSeizureTermCompliant
    (f : DVASection7_2WeaponSeizureTermFacts)
    (expectedOrder expectedRespondent : Nat) : Prop :=
  f.termImposed →
    (f.protectionOrderIdentity = expectedOrder ∧
      f.respondentIdentity = expectedRespondent ∧
      f.weaponInRespondentPossessionOrControl ∧
      f.possessionRespondentIdentity = expectedRespondent ∧
      DVASection1WeaponQualifies f.weaponEvidence ∧
      f.section9WeaponIdentity = f.weaponEvidence.weaponIdentity ∧
      f.section9DVAReferenceSatisfied)

structure DVASection7_2PeaceOfficerAccompanimentTermFacts where
  protectionOrderIdentity : Nat
  complainantIdentity : Nat
  peaceOfficerFacts : DVASection1PeaceOfficerFacts
  accompanyingPeaceOfficerIdentity : Nat
  accompaniedComplainantIdentity : Nat
  specifiedPlaceIdentity : Nat
  peaceOfficerAccompaniesComplainantToSpecifiedPlace : Prop
  assistsWithPersonalPropertyCollectionArrangements : Prop
  termImposed : Prop

def DVASection7_2PeaceOfficerAccompanimentTermCompliant
    (f : DVASection7_2PeaceOfficerAccompanimentTermFacts)
    (expectedOrder expectedComplainant : Nat) : Prop :=
  f.termImposed →
    (f.protectionOrderIdentity = expectedOrder ∧
      f.complainantIdentity = expectedComplainant ∧
      DVASection1PeaceOfficerQualifies f.peaceOfficerFacts ∧
      f.peaceOfficerFacts.personIdentity = f.accompanyingPeaceOfficerIdentity ∧
      f.accompaniedComplainantIdentity = expectedComplainant ∧
      f.peaceOfficerAccompaniesComplainantToSpecifiedPlace ∧
      f.assistsWithPersonalPropertyCollectionArrangements)

structure DVASection7_2OrderTermsFacts where
  protectionOrderIdentity : Nat
  complainantIdentity : Nat
  respondentIdentity : Nat
  interpretation : DVASection7_2OrderConjunctionReading
  weaponSeizureTerm : DVASection7_2WeaponSeizureTermFacts
  peaceOfficerAccompanimentTerm : DVASection7_2PeaceOfficerAccompanimentTermFacts
  orderImposed : Prop

def DVASection7_2OrderTermsCompliant
    (f : DVASection7_2OrderTermsFacts) : Prop :=
  f.orderImposed →
    (f.weaponSeizureTerm.protectionOrderIdentity = f.protectionOrderIdentity ∧
      f.peaceOfficerAccompanimentTerm.protectionOrderIdentity =
        f.protectionOrderIdentity ∧
      (match f.interpretation with
       | .bothTermsRequired =>
           f.weaponSeizureTerm.termImposed ∧
             f.peaceOfficerAccompanimentTerm.termImposed
       | .eitherTermMayBeSelected =>
           f.weaponSeizureTerm.termImposed ∨
             f.peaceOfficerAccompanimentTerm.termImposed) ∧
      DVASection7_2WeaponSeizureTermCompliant f.weaponSeizureTerm
        f.protectionOrderIdentity f.respondentIdentity ∧
      DVASection7_2PeaceOfficerAccompanimentTermCompliant
        f.peaceOfficerAccompanimentTerm
        f.protectionOrderIdentity f.complainantIdentity)

structure DVASection7_2PoliceStationRecommendationFacts where
  protectionOrderIdentity : Nat
  complainantIdentity : Nat
  respondentIdentity : Nat
  relevantPoliceStationIdentity : Nat
  recommendationMade : Prop
  recommendsInvestigationOfMatter : Prop
  investigationWithViewToCriminalProsecutionAgainstRespondent : Prop

def DVASection7_2PoliceStationRecommendationCompliant
    (f : DVASection7_2PoliceStationRecommendationFacts)
    (expectedOrder expectedComplainant expectedRespondent : Nat) : Prop :=
  f.recommendationMade →
    (f.protectionOrderIdentity = expectedOrder ∧
      f.complainantIdentity = expectedComplainant ∧
      f.respondentIdentity = expectedRespondent ∧
      f.recommendsInvestigationOfMatter ∧
      f.investigationWithViewToCriminalProsecutionAgainstRespondent)

inductive DVASection7_2ConditionEvidence
  | orderUnderParagraphA (facts : DVASection7_2OrderTermsFacts)
  | recommendationUnderParagraphB (facts : DVASection7_2PoliceStationRecommendationFacts)
  | otherConditionSpecified (conditionSpecified : Prop)

structure DVASection7_2AdditionalConditionFacts where
  baseProhibitionContext : DVASection7_1ProhibitionContextFacts
  baseSection7_1OrderMade : Prop
  protectionOrderIdentity : Nat
  protectionOrderSource : DVASection7ProtectionOrderSource
  courtIdentity : Nat
  courtFacts : DVASection1CourtFacts
  complainantIdentity : Nat
  respondentIdentity : Nat
  courtImposesAdditionalCondition : Prop
  reasonablyNecessaryToProtectAndProvideForSafetyHealthOrWellbeing : Prop
  conditionEvidence : DVASection7_2ConditionEvidence

def DVASection7_2ConditionEvidenceQualifies
    (e : DVASection7_2ConditionEvidence)
    (expectedOrder expectedComplainant expectedRespondent : Nat) : Prop :=
  match e with
  | .orderUnderParagraphA facts =>
      facts.orderImposed ∧
      facts.protectionOrderIdentity = expectedOrder ∧
      facts.complainantIdentity = expectedComplainant ∧
      facts.respondentIdentity = expectedRespondent ∧
      DVASection7_2OrderTermsCompliant facts
  | .recommendationUnderParagraphB facts =>
      facts.recommendationMade ∧
      DVASection7_2PoliceStationRecommendationCompliant facts
        expectedOrder expectedComplainant expectedRespondent
  | .otherConditionSpecified conditionSpecified =>
      conditionSpecified

def DVASection7_2AdditionalConditionPermitted
    (f : DVASection7_2AdditionalConditionFacts) : Prop :=
  f.courtImposesAdditionalCondition →
    (DVASection7_1ProhibitionContextQualifies f.baseProhibitionContext ∧
      f.baseProhibitionContext.protectionOrderIdentity = f.protectionOrderIdentity ∧
      f.baseProhibitionContext.protectionOrderSource = f.protectionOrderSource ∧
      f.baseProhibitionContext.courtIdentity = f.courtIdentity ∧
      f.baseProhibitionContext.complainantIdentity = f.complainantIdentity ∧
      f.baseProhibitionContext.respondentIdentity = f.respondentIdentity ∧
      f.baseSection7_1OrderMade ∧
      f.courtFacts.courtIdentity = f.courtIdentity ∧
      DVASection1CourtQualifies f.courtFacts ∧
      f.reasonablyNecessaryToProtectAndProvideForSafetyHealthOrWellbeing ∧
      DVASection7_2ConditionEvidenceQualifies f.conditionEvidence
        f.protectionOrderIdentity f.complainantIdentity f.respondentIdentity)

theorem dva_s7_2_imposed_additional_condition_requires_base_context
    (f : DVASection7_2AdditionalConditionFacts)
    (h : DVASection7_2AdditionalConditionPermitted f)
    (hImposed : f.courtImposesAdditionalCondition) :
    DVASection7_1ProhibitionContextQualifies f.baseProhibitionContext :=
  (h hImposed).1

theorem dva_s7_2_imposed_additional_condition_requires_condition_evidence
    (f : DVASection7_2AdditionalConditionFacts)
    (h : DVASection7_2AdditionalConditionPermitted f)
    (hImposed : f.courtImposesAdditionalCondition) :
    DVASection7_2ConditionEvidenceQualifies f.conditionEvidence
      f.protectionOrderIdentity f.complainantIdentity f.respondentIdentity := by
  rcases h hImposed with ⟨_,_,_,_,_,_,_,_,_,_,hEvidence⟩
  exact hEvidence

theorem dva_s7_2_imposed_additional_condition_requires_reasonable_necessity
    (f : DVASection7_2AdditionalConditionFacts)
    (h : DVASection7_2AdditionalConditionPermitted f)
    (hImposed : f.courtImposesAdditionalCondition) :
    f.reasonablyNecessaryToProtectAndProvideForSafetyHealthOrWellbeing := by
  rcases h hImposed with ⟨_,_,_,_,_,_,_,_,_,hNecessary,_⟩
  exact hNecessary

theorem dva_s7_2_imposed_additional_condition_requires_DVA_court
    (f : DVASection7_2AdditionalConditionFacts)
    (h : DVASection7_2AdditionalConditionPermitted f)
    (hImposed : f.courtImposesAdditionalCondition) :
    DVASection1CourtQualifies f.courtFacts := by
  rcases h hImposed with ⟨_,_,_,_,_,_,_,_,hCourt,_,_⟩
  exact hCourt

theorem dva_s7_2_additional_condition_requires_base_section7_1_order
    (f : DVASection7_2AdditionalConditionFacts)
    (h : DVASection7_2AdditionalConditionPermitted f)
    (hImposed : f.courtImposesAdditionalCondition) :
    f.baseSection7_1OrderMade := by
  rcases h hImposed with ⟨_,_,_,_,_,_,hBaseOrder,_,_,_,_⟩
  exact hBaseOrder

theorem dva_s7_2_order_preserves_both_subparagraph_terms
    (f : DVASection7_2OrderTermsFacts)
    (h : DVASection7_2OrderTermsCompliant f)
    (hOrder : f.orderImposed)
    (hReading : f.interpretation = .bothTermsRequired) :
    f.weaponSeizureTerm.termImposed ∧
      f.peaceOfficerAccompanimentTerm.termImposed := by
  have hTerms := h hOrder
  rw [hReading] at hTerms
  exact hTerms.2.2.1

theorem dva_s7_2_order_preserves_either_term_reading
    (f : DVASection7_2OrderTermsFacts)
    (h : DVASection7_2OrderTermsCompliant f)
    (hOrder : f.orderImposed)
    (hReading : f.interpretation = .eitherTermMayBeSelected) :
    f.weaponSeizureTerm.termImposed ∨
      f.peaceOfficerAccompanimentTerm.termImposed := by
  have hTerms := h hOrder
  rw [hReading] at hTerms
  exact hTerms.2.2.1

private def s7_2CourtFacts : DVASection1CourtFacts :=
  { courtIdentity := 1
    anyCourtContemplatedUnderReferencedMagistratesCourtsAct := False
    familyCourtEstablishedInTermsOfAnActOfParliament := False
    magistratesCourtForDistrictContemplatedUnderReferencedAct := True }


private def s7_2BaseContext (order respondent : Nat)
    (source : DVASection7ProtectionOrderSource := .section6) :
    DVASection7_1ProhibitionContextFacts :=
  { protectionOrderIdentity := order
    protectionOrderSource := source
    courtIdentity := 1
    courtFacts := s7_2CourtFacts
    complainantIdentity := 2
    complainantEvidence := .direct {
      personIdentity := 2
      respondentIdentity := respondent
      isOrHasBeenSubjectedOrAllegedlySubjectedToAct := True
      domesticRelationshipEvidence := {
        complainantIdentity := 2
        respondentIdentity := respondent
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
    respondentIdentity := respondent }

private theorem s7_2BaseContextSatisfies (order respondent : Nat)
    (source : DVASection7ProtectionOrderSource := .section6) :
    DVASection7_1ProhibitionContextQualifies
        (s7_2BaseContext order respondent source) ∧
      (s7_2BaseContext order respondent source).protectionOrderIdentity = order ∧
      (s7_2BaseContext order respondent source).protectionOrderSource = source ∧
      (s7_2BaseContext order respondent source).courtIdentity = 1 ∧
      (s7_2BaseContext order respondent source).complainantIdentity = 2 ∧
      (s7_2BaseContext order respondent source).respondentIdentity = respondent := by
  simp [s7_2BaseContext,s7_2CourtFacts,
    DVASection7_1ProhibitionContextQualifies,
    DVASection7_1ComplainantRespondentIdentityLinked,
    DVASection1ComplainantQualifies,DVASection1DirectComplainantQualifies,
    DVASection1ComplainantPersonIdentity,
    DVASection1DomesticRelationshipEstablished,
    DVASection1DomesticViolenceQualifies,
    DVASection1DomesticViolenceEvidenceForm,
    DVASection1DomesticViolenceEvidenceComplainantIdentity,
    DVASection1DomesticViolenceEvidenceQualifies,
    DVASection1PhysicalAbuseQualifies,
    DVASection1CourtQualifies,DVASection1CourtQualifiesForVersion]


private def s7_2WeaponTerm : DVASection7_2WeaponSeizureTermFacts :=
  { protectionOrderIdentity := 10
    respondentIdentity := 3
    weaponEvidence :=
      { weaponIdentity := 20
        weaponClass := .otherObject
        likelyToInflictGrievousBodilyHarmIfUsedToCommitAssault := True }
    section9WeaponIdentity := 20
    weaponInRespondentPossessionOrControl := True
    possessionRespondentIdentity := 3
    section9DVAReferenceSatisfied := True
    termImposed := True }

private def s7_2PeaceOfficerTerm : DVASection7_2PeaceOfficerAccompanimentTermFacts :=
  { protectionOrderIdentity := 10
    complainantIdentity := 2
    peaceOfficerFacts :=
      { personIdentity := 4
        qualifiesAsPeaceOfficerUnderReferencedSection1 := True }
    accompanyingPeaceOfficerIdentity := 4
    accompaniedComplainantIdentity := 2
    specifiedPlaceIdentity := 5
    peaceOfficerAccompaniesComplainantToSpecifiedPlace := True
    assistsWithPersonalPropertyCollectionArrangements := True
    termImposed := True }

private def s7_2BothTermsOrder : DVASection7_2OrderTermsFacts :=
  { protectionOrderIdentity := 10
    complainantIdentity := 2
    respondentIdentity := 3
    interpretation := .bothTermsRequired
    weaponSeizureTerm := s7_2WeaponTerm
    peaceOfficerAccompanimentTerm := s7_2PeaceOfficerTerm
    orderImposed := True }

private def s7_2Recommendation : DVASection7_2PoliceStationRecommendationFacts :=
  { protectionOrderIdentity := 10
    complainantIdentity := 2
    respondentIdentity := 3
    relevantPoliceStationIdentity := 6
    recommendationMade := True
    recommendsInvestigationOfMatter := True
    investigationWithViewToCriminalProsecutionAgainstRespondent := True }

private def s7_2OrderCondition : DVASection7_2AdditionalConditionFacts :=
  { baseProhibitionContext := s7_2BaseContext 10 3 .section6
    baseSection7_1OrderMade := True
    protectionOrderIdentity := 10
    protectionOrderSource := .section6
    courtIdentity := 1
    courtFacts := s7_2CourtFacts
    complainantIdentity := 2
    respondentIdentity := 3
    courtImposesAdditionalCondition := True
    reasonablyNecessaryToProtectAndProvideForSafetyHealthOrWellbeing := True
    conditionEvidence := .orderUnderParagraphA s7_2BothTermsOrder }

private def s7_2RecommendationCondition : DVASection7_2AdditionalConditionFacts :=
  { baseProhibitionContext := s7_2BaseContext 10 3 .section5
    baseSection7_1OrderMade := True
    protectionOrderIdentity := 10
    protectionOrderSource := .section5
    courtIdentity := 1
    courtFacts := s7_2CourtFacts
    complainantIdentity := 2
    respondentIdentity := 3
    courtImposesAdditionalCondition := True
    reasonablyNecessaryToProtectAndProvideForSafetyHealthOrWellbeing := True
    conditionEvidence := .recommendationUnderParagraphB s7_2Recommendation }



example : ¬ DVASection7_2AdditionalConditionPermitted
    { s7_2OrderCondition with baseSection7_1OrderMade := False } := by
  simp [DVASection7_2AdditionalConditionPermitted, s7_2BaseContextSatisfies,
    s7_2BaseContextSatisfies,s7_2OrderCondition]

example : ¬ DVASection7_2AdditionalConditionPermitted
    { s7_2OrderCondition with
      baseProhibitionContext := s7_2BaseContext 11 3 .section6 } := by
  simp [DVASection7_2AdditionalConditionPermitted, s7_2BaseContextSatisfies,
    s7_2BaseContextSatisfies,s7_2OrderCondition]

example : DVASection7_2AdditionalConditionPermitted s7_2OrderCondition := by
  simp [DVASection7_2AdditionalConditionPermitted, s7_2BaseContextSatisfies,
    DVASection7_2ConditionEvidenceQualifies,
    DVASection7_2OrderTermsCompliant,
    DVASection7_2WeaponSeizureTermCompliant,
    DVASection7_2PeaceOfficerAccompanimentTermCompliant,
    DVASection1CourtQualifies,DVASection1CourtQualifiesForVersion,
    DVASection1WeaponQualifies,DVASection1PeaceOfficerQualifies,
    s7_2OrderCondition,s7_2BothTermsOrder,s7_2WeaponTerm,
    s7_2PeaceOfficerTerm,s7_2CourtFacts]

example : DVASection7_2AdditionalConditionPermitted s7_2RecommendationCondition := by
  simp [DVASection7_2AdditionalConditionPermitted, s7_2BaseContextSatisfies,
    DVASection7_2ConditionEvidenceQualifies,
    DVASection7_2PoliceStationRecommendationCompliant,
    DVASection1CourtQualifies,DVASection1CourtQualifiesForVersion,
    s7_2RecommendationCondition,s7_2Recommendation,s7_2CourtFacts]


example : ¬ DVASection7_2AdditionalConditionPermitted
    { s7_2OrderCondition with
      conditionEvidence := .orderUnderParagraphA
        { s7_2BothTermsOrder with orderImposed := False } } := by
  simp [DVASection7_2AdditionalConditionPermitted, s7_2BaseContextSatisfies,
    DVASection7_2ConditionEvidenceQualifies,
    DVASection7_2OrderTermsCompliant,
    DVASection7_2WeaponSeizureTermCompliant,
    DVASection7_2PeaceOfficerAccompanimentTermCompliant,
    DVASection1CourtQualifies,DVASection1CourtQualifiesForVersion,
    DVASection1WeaponQualifies,DVASection1PeaceOfficerQualifies,
    s7_2OrderCondition,s7_2BothTermsOrder,s7_2WeaponTerm,
    s7_2PeaceOfficerTerm,s7_2CourtFacts]

example : ¬ DVASection7_2AdditionalConditionPermitted
    { s7_2RecommendationCondition with
      conditionEvidence := .recommendationUnderParagraphB
        { s7_2Recommendation with recommendationMade := False } } := by
  simp [DVASection7_2AdditionalConditionPermitted, s7_2BaseContextSatisfies,
    DVASection7_2ConditionEvidenceQualifies,
    DVASection7_2PoliceStationRecommendationCompliant,
    DVASection1CourtQualifies,DVASection1CourtQualifiesForVersion,
    s7_2RecommendationCondition,s7_2Recommendation,s7_2CourtFacts]

example : DVASection7_2AdditionalConditionPermitted
    { s7_2OrderCondition with courtImposesAdditionalCondition := False } := by
  simp [DVASection7_2AdditionalConditionPermitted]

example : ¬ DVASection7_2AdditionalConditionPermitted
    { s7_2OrderCondition with
      reasonablyNecessaryToProtectAndProvideForSafetyHealthOrWellbeing := False } := by
  simp [DVASection7_2AdditionalConditionPermitted,s7_2OrderCondition]

example : ¬ DVASection7_2AdditionalConditionPermitted
    { s7_2RecommendationCondition with
      conditionEvidence := .recommendationUnderParagraphB
        { s7_2Recommendation with
          investigationWithViewToCriminalProsecutionAgainstRespondent := False } } := by
  simp [DVASection7_2AdditionalConditionPermitted, s7_2BaseContextSatisfies,
    DVASection7_2ConditionEvidenceQualifies,
    DVASection7_2PoliceStationRecommendationCompliant,
    DVASection1CourtQualifies,DVASection1CourtQualifiesForVersion,
    s7_2RecommendationCondition,s7_2Recommendation,s7_2CourtFacts]

example : DVASection7_2AdditionalConditionPermitted
    { s7_2OrderCondition with
      conditionEvidence := .orderUnderParagraphA
        { s7_2BothTermsOrder with
          interpretation := .eitherTermMayBeSelected
          peaceOfficerAccompanimentTerm :=
            { s7_2PeaceOfficerTerm with termImposed := False } } } := by
  simp [DVASection7_2AdditionalConditionPermitted, s7_2BaseContextSatisfies,
    DVASection7_2ConditionEvidenceQualifies,
    DVASection7_2OrderTermsCompliant,
    DVASection7_2WeaponSeizureTermCompliant,
    DVASection7_2PeaceOfficerAccompanimentTermCompliant,
    DVASection1CourtQualifies,DVASection1CourtQualifiesForVersion,
    DVASection1WeaponQualifies,DVASection1PeaceOfficerQualifies,
    s7_2OrderCondition,s7_2BothTermsOrder,s7_2WeaponTerm,
    s7_2PeaceOfficerTerm,s7_2CourtFacts]


example : DVASection7_2AdditionalConditionPermitted
    { s7_2OrderCondition with
      conditionEvidence := .orderUnderParagraphA
        { s7_2BothTermsOrder with
          interpretation := .eitherTermMayBeSelected
          weaponSeizureTerm := { s7_2WeaponTerm with termImposed := False } } } := by
  simp [DVASection7_2AdditionalConditionPermitted, s7_2BaseContextSatisfies,
    DVASection7_2ConditionEvidenceQualifies,
    DVASection7_2OrderTermsCompliant,
    DVASection7_2WeaponSeizureTermCompliant,
    DVASection7_2PeaceOfficerAccompanimentTermCompliant,
    DVASection1CourtQualifies,DVASection1CourtQualifiesForVersion,
    DVASection1WeaponQualifies,DVASection1PeaceOfficerQualifies,
    s7_2OrderCondition,s7_2BothTermsOrder,s7_2WeaponTerm,
    s7_2PeaceOfficerTerm,s7_2CourtFacts]

example : ¬ DVASection7_2AdditionalConditionPermitted
    { s7_2OrderCondition with
      conditionEvidence := .orderUnderParagraphA
        { s7_2BothTermsOrder with
          interpretation := .eitherTermMayBeSelected
          weaponSeizureTerm := { s7_2WeaponTerm with termImposed := False }
          peaceOfficerAccompanimentTerm :=
            { s7_2PeaceOfficerTerm with termImposed := False } } } := by
  simp [DVASection7_2AdditionalConditionPermitted, s7_2BaseContextSatisfies,
    DVASection7_2ConditionEvidenceQualifies,
    DVASection7_2OrderTermsCompliant,
    DVASection7_2WeaponSeizureTermCompliant,
    DVASection7_2PeaceOfficerAccompanimentTermCompliant,
    DVASection1CourtQualifies,DVASection1CourtQualifiesForVersion,
    DVASection1WeaponQualifies,DVASection1PeaceOfficerQualifies,
    s7_2OrderCondition,s7_2BothTermsOrder,s7_2WeaponTerm,
    s7_2PeaceOfficerTerm,s7_2CourtFacts]

example : ¬ DVASection7_2AdditionalConditionPermitted
    { s7_2OrderCondition with
      conditionEvidence := .orderUnderParagraphA
        { s7_2BothTermsOrder with
          interpretation := .bothTermsRequired
          peaceOfficerAccompanimentTerm :=
            { s7_2PeaceOfficerTerm with termImposed := False } } } := by
  simp [DVASection7_2AdditionalConditionPermitted, s7_2BaseContextSatisfies,
    DVASection7_2ConditionEvidenceQualifies,
    DVASection7_2OrderTermsCompliant,
    DVASection7_2WeaponSeizureTermCompliant,
    DVASection7_2PeaceOfficerAccompanimentTermCompliant,
    DVASection1CourtQualifies,DVASection1CourtQualifiesForVersion,
    DVASection1WeaponQualifies,DVASection1PeaceOfficerQualifies,
    s7_2OrderCondition,s7_2BothTermsOrder,s7_2WeaponTerm,
    s7_2PeaceOfficerTerm,s7_2CourtFacts]

example : ¬ DVASection7_2AdditionalConditionPermitted
    { s7_2OrderCondition with
      conditionEvidence := .orderUnderParagraphA
        { s7_2BothTermsOrder with
          weaponSeizureTerm :=
            { s7_2WeaponTerm with section9WeaponIdentity := 99 } } } := by
  simp [DVASection7_2AdditionalConditionPermitted, s7_2BaseContextSatisfies,
    DVASection7_2ConditionEvidenceQualifies,
    DVASection7_2OrderTermsCompliant,
    DVASection7_2WeaponSeizureTermCompliant,
    DVASection7_2PeaceOfficerAccompanimentTermCompliant,
    DVASection1CourtQualifies,DVASection1CourtQualifiesForVersion,
    DVASection1WeaponQualifies,DVASection1PeaceOfficerQualifies,
    s7_2OrderCondition,s7_2BothTermsOrder,s7_2WeaponTerm,
    s7_2PeaceOfficerTerm,s7_2CourtFacts]

example : ¬ DVASection7_2AdditionalConditionPermitted
    { s7_2OrderCondition with
      conditionEvidence := .orderUnderParagraphA
        { s7_2BothTermsOrder with
          peaceOfficerAccompanimentTerm :=
            { s7_2PeaceOfficerTerm with
              accompanyingPeaceOfficerIdentity := 99 } } } := by
  simp [DVASection7_2AdditionalConditionPermitted, s7_2BaseContextSatisfies,
    DVASection7_2ConditionEvidenceQualifies,
    DVASection7_2OrderTermsCompliant,
    DVASection7_2WeaponSeizureTermCompliant,
    DVASection7_2PeaceOfficerAccompanimentTermCompliant,
    DVASection1CourtQualifies,DVASection1CourtQualifiesForVersion,
    DVASection1WeaponQualifies,DVASection1PeaceOfficerQualifies,
    s7_2OrderCondition,s7_2BothTermsOrder,s7_2WeaponTerm,
    s7_2PeaceOfficerTerm,s7_2CourtFacts]


example : ¬ DVASection7_2AdditionalConditionPermitted
    { s7_2OrderCondition with
      conditionEvidence := .orderUnderParagraphA
        { s7_2BothTermsOrder with
          weaponSeizureTerm :=
            { s7_2WeaponTerm with respondentIdentity := 99 } } } := by
  simp [DVASection7_2AdditionalConditionPermitted, s7_2BaseContextSatisfies,
    DVASection7_2ConditionEvidenceQualifies,
    DVASection7_2OrderTermsCompliant,
    DVASection7_2WeaponSeizureTermCompliant,
    DVASection7_2PeaceOfficerAccompanimentTermCompliant,
    DVASection1CourtQualifies,DVASection1CourtQualifiesForVersion,
    DVASection1WeaponQualifies,DVASection1PeaceOfficerQualifies,
    s7_2OrderCondition,s7_2BothTermsOrder,s7_2WeaponTerm,
    s7_2PeaceOfficerTerm,s7_2CourtFacts]

example : ¬ DVASection7_2AdditionalConditionPermitted
    { s7_2OrderCondition with
      conditionEvidence := .orderUnderParagraphA
        { s7_2BothTermsOrder with
          peaceOfficerAccompanimentTerm :=
            { s7_2PeaceOfficerTerm with accompaniedComplainantIdentity := 99 } } } := by
  simp [DVASection7_2AdditionalConditionPermitted, s7_2BaseContextSatisfies,
    DVASection7_2ConditionEvidenceQualifies,
    DVASection7_2OrderTermsCompliant,
    DVASection7_2WeaponSeizureTermCompliant,
    DVASection7_2PeaceOfficerAccompanimentTermCompliant,
    DVASection1CourtQualifies,DVASection1CourtQualifiesForVersion,
    DVASection1WeaponQualifies,DVASection1PeaceOfficerQualifies,
    s7_2OrderCondition,s7_2BothTermsOrder,s7_2WeaponTerm,
    s7_2PeaceOfficerTerm,s7_2CourtFacts]

example : ¬ DVASection7_2AdditionalConditionPermitted
    { s7_2OrderCondition with
      conditionEvidence := .orderUnderParagraphA
        { s7_2BothTermsOrder with protectionOrderIdentity := 99 } } := by
  simp [DVASection7_2AdditionalConditionPermitted, s7_2BaseContextSatisfies,
    DVASection7_2ConditionEvidenceQualifies,
    DVASection7_2OrderTermsCompliant,
    DVASection7_2WeaponSeizureTermCompliant,
    DVASection7_2PeaceOfficerAccompanimentTermCompliant,
    DVASection1CourtQualifies,DVASection1CourtQualifiesForVersion,
    DVASection1WeaponQualifies,DVASection1PeaceOfficerQualifies,
    s7_2OrderCondition,s7_2BothTermsOrder,s7_2WeaponTerm,
    s7_2PeaceOfficerTerm,s7_2CourtFacts]

example : ¬ DVASection7_2AdditionalConditionPermitted
    { s7_2RecommendationCondition with
      conditionEvidence := .recommendationUnderParagraphB
        { s7_2Recommendation with complainantIdentity := 99 } } := by
  simp [DVASection7_2AdditionalConditionPermitted, s7_2BaseContextSatisfies,
    DVASection7_2ConditionEvidenceQualifies,
    DVASection7_2PoliceStationRecommendationCompliant,
    DVASection1CourtQualifies,DVASection1CourtQualifiesForVersion,
    s7_2RecommendationCondition,s7_2Recommendation,s7_2CourtFacts]

end DomesticViolenceAct
