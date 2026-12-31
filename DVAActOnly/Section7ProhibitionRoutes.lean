import DVAActOnly.Complainant
import DVAActOnly.Court
import DVAActOnly.DomesticViolenceUmbrella
import DVAActOnly.Section7SharedResidenceHousingPayments

namespace DomesticViolenceAct

/-!
# DVA section 7(1)(a), (b), (d), (e), (f), (g) and (h)

This module formalises the remaining section 7(1) prohibition routes. The
shared-residence paragraph (c) and electronic-disclosure paragraph (gA)
remain in their dedicated modules.

Paragraph (d)'s specified-part prohibition is not subjected to paragraph
(c)'s express best-interests proviso. The model therefore requires a shared
residence and a part of that residence, but does not import the (c) proviso
into (d). Domestic-violence evidence actor identity is enforced only where
the DVA's constituent evidence actually supplies one; no universal actor
field is invented.
-/

/-- Shared statutory context for the section 7(1) prohibition powers. -/
structure DVASection7_1ProhibitionContextFacts where
  protectionOrderIdentity : Nat
  protectionOrderSource : DVASection7ProtectionOrderSource
  courtIdentity : Nat
  courtFacts : DVASection1CourtFacts
  complainantIdentity : Nat
  complainantEvidence : DVASection1ComplainantEvidence
  respondentIdentity : Nat

/-- Direct complainant evidence carries the respondent identity and must
agree with the respondent named by the protection-order context. The
child-in-care extension has no separate respondent identity in its evidence
record, so its application-level respondent remains explicit. -/
def DVASection7_1ComplainantRespondentIdentityLinked
    (evidence : DVASection1ComplainantEvidence)
    (respondentIdentity : Nat) : Prop :=
  match evidence with
  | .direct facts => facts.respondentIdentity = respondentIdentity
  | .childInCare _ => True

def DVASection7_1ProhibitionContextQualifies
    (f : DVASection7_1ProhibitionContextFacts) : Prop :=
  f.courtFacts.courtIdentity = f.courtIdentity ∧
    DVASection1CourtQualifies f.courtFacts ∧
    DVASection1ComplainantQualifies f.complainantEvidence ∧
    DVASection1ComplainantPersonIdentity f.complainantEvidence =
      f.complainantIdentity ∧
    DVASection7_1ComplainantRespondentIdentityLinked
      f.complainantEvidence f.respondentIdentity

theorem dva_s7_1_context_binds_direct_complainant_respondent
    (f : DVASection7_1ProhibitionContextFacts)
    (h : DVASection7_1ProhibitionContextQualifies f) :
    DVASection7_1ComplainantRespondentIdentityLinked
      f.complainantEvidence f.respondentIdentity := by
  rcases h with ⟨_, _, _, _, hRespondent⟩
  exact hRespondent

inductive DVASection7_1AConductMode
  | committing
  | attempting
  deriving DecidableEq, Repr

/-- Section 7(1)(a): prohibit the respondent from committing or attempting
any DVA-defined act of domestic violence against the same complainant. -/
structure DVASection7_1AProhibitionFacts where
  context : DVASection7_1ProhibitionContextFacts
  actEvidence : DVASection1DomesticViolenceEvidence
  conductMode : DVASection7_1AConductMode
  prohibitionImposed : Prop

def DVASection7_1AProhibitionPermitted
    (f : DVASection7_1AProhibitionFacts) : Prop :=
  f.prohibitionImposed →
    (DVASection7_1ProhibitionContextQualifies f.context ∧
      DVASection1DomesticViolenceEvidenceComplainantIdentity f.actEvidence =
        f.context.complainantIdentity ∧
      DVASection1DomesticViolenceEvidenceQualifies f.actEvidence ∧
      (match DVASection1DomesticViolenceEvidenceActorIdentity f.actEvidence with
       | some actorIdentity => actorIdentity = f.context.respondentIdentity
       | none => True))

/-- Section 7(1)(b): prohibit the respondent from enlisting another person
to commit an act of domestic violence. Where the selected DVA evidence
supplies an actor identity, it must be the enlisted helper. -/
structure DVASection7_1BProhibitionFacts where
  context : DVASection7_1ProhibitionContextFacts
  actEvidence : DVASection1DomesticViolenceEvidence
  helperIdentity : Nat
  respondentEnlistedHelper : Prop
  helperIntendedToCommitAct : Prop
  prohibitionImposed : Prop

def DVASection7_1BProhibitionPermitted
    (f : DVASection7_1BProhibitionFacts) : Prop :=
  f.prohibitionImposed →
    (DVASection7_1ProhibitionContextQualifies f.context ∧
      DVASection1DomesticViolenceEvidenceComplainantIdentity f.actEvidence =
        f.context.complainantIdentity ∧
      DVASection1DomesticViolenceEvidenceQualifies f.actEvidence ∧
      f.helperIdentity ≠ f.context.respondentIdentity ∧
      f.respondentEnlistedHelper ∧
      f.helperIntendedToCommitAct ∧
      (match DVASection1DomesticViolenceEvidenceActorIdentity f.actEvidence with
       | some actorIdentity => actorIdentity = f.helperIdentity
       | none => True))

/-- Section 7(1)(d): the specified part must belong to a residence shared
by the complainant and respondent. The paragraph (c) best-interests proviso
is deliberately not imposed on this separate paragraph (d) route. -/
structure DVASection7_1DSpecifiedPartProhibitionFacts where
  context : DVASection7_1ProhibitionContextFacts
  sharedResidenceIdentity : Nat
  sharedByComplainantAndRespondent : Prop
  specifiedPartIdentity : Nat
  orderSpecifiedPartIdentity : Nat
  specifiedPartParentResidenceIdentity : Nat
  specifiedPartBelongsToSharedResidence : Prop
  prohibitionImposed : Prop

def DVASection7_1DSpecifiedPartProhibitionPermitted
    (f : DVASection7_1DSpecifiedPartProhibitionFacts) : Prop :=
  f.prohibitionImposed →
    (DVASection7_1ProhibitionContextQualifies f.context ∧
      f.sharedByComplainantAndRespondent ∧
      f.specifiedPartIdentity = f.orderSpecifiedPartIdentity ∧
      f.specifiedPartParentResidenceIdentity = f.sharedResidenceIdentity ∧
      f.specifiedPartBelongsToSharedResidence)

/-- Section 7(1)(e): prohibit entry into the complainant's residence. -/
structure DVASection7_1EComplainantResidenceProhibitionFacts where
  context : DVASection7_1ProhibitionContextFacts
  complainantResidenceIdentity : Nat
  identifiedAsComplainantResidence : Prop
  prohibitionImposed : Prop

def DVASection7_1EComplainantResidenceProhibitionPermitted
    (f : DVASection7_1EComplainantResidenceProhibitionFacts) : Prop :=
  f.prohibitionImposed →
    (DVASection7_1ProhibitionContextQualifies f.context ∧
      f.identifiedAsComplainantResidence)

/-- Section 7(1)(f): the complainant's workplace and place of studies are
distinct statutory place kinds. -/
inductive DVASection7_1FPlaceKind
  | workplace
  | placeOfStudies
  deriving DecidableEq, Repr

structure DVASection7_1FPlaceProhibitionFacts where
  context : DVASection7_1ProhibitionContextFacts
  placeIdentity : Nat
  orderPlaceIdentity : Nat
  placeKind : DVASection7_1FPlaceKind
  placeIsComplainantWorkplace : Prop
  placeIsComplainantPlaceOfStudies : Prop
  prohibitionImposed : Prop

def DVASection7_1FPlaceProhibitionPermitted
    (f : DVASection7_1FPlaceProhibitionFacts) : Prop :=
  f.prohibitionImposed →
    (DVASection7_1ProhibitionContextQualifies f.context ∧
      f.placeIdentity = f.orderPlaceIdentity ∧
      (match f.placeKind with
       | .workplace => f.placeIsComplainantWorkplace
       | .placeOfStudies => f.placeIsComplainantPlaceOfStudies))

/-- Section 7(1)(g): the complainant must ordinarily live or have lived in
the shared residence contemplated in paragraph (c). The prohibited
respondent conduct is preventing entry or remaining. -/
inductive DVASection7_1GLocationKind
  | sharedResidence
  | specifiedPart
  deriving DecidableEq, Repr

structure DVASection7_1GPreventionProhibitionFacts where
  context : DVASection7_1ProhibitionContextFacts
  sharedResidenceIdentity : Nat
  sharedByComplainantAndRespondent : Prop
  complainantOrdinarilyLivesOrLivedInSharedResidence : Prop
  locationKind : DVASection7_1GLocationKind
  specifiedPartIdentity : Option Nat
  orderSpecifiedPartIdentity : Option Nat
  specifiedPartParentResidenceIdentity : Option Nat
  specifiedPartBelongsToSharedResidence : Prop
  respondentPreventionOfEntryOrRemainingSpecifiedAsProhibited : Prop
  prohibitionImposed : Prop

def DVASection7_1GPreventionProhibitionPermitted
    (f : DVASection7_1GPreventionProhibitionFacts) : Prop :=
  f.prohibitionImposed →
    (DVASection7_1ProhibitionContextQualifies f.context ∧
      f.sharedByComplainantAndRespondent ∧
      f.complainantOrdinarilyLivesOrLivedInSharedResidence ∧
      (match f.locationKind with
       | .sharedResidence =>
           f.specifiedPartIdentity = none ∧
             f.orderSpecifiedPartIdentity = none ∧
             f.specifiedPartParentResidenceIdentity = none
       | .specifiedPart =>
           f.specifiedPartIdentity.isSome ∧
             f.orderSpecifiedPartIdentity = f.specifiedPartIdentity ∧
             f.specifiedPartParentResidenceIdentity =
               some f.sharedResidenceIdentity ∧
             f.specifiedPartBelongsToSharedResidence) ∧
      f.respondentPreventionOfEntryOrRemainingSpecifiedAsProhibited)

theorem dva_s7_1_g_specified_part_binds_same_shared_residence
    (f : DVASection7_1GPreventionProhibitionFacts)
    (h : DVASection7_1GPreventionProhibitionPermitted f)
    (hImposed : f.prohibitionImposed)
    (hSpecifiedPart : f.locationKind = .specifiedPart) :
    f.specifiedPartParentResidenceIdentity =
      some f.sharedResidenceIdentity := by
  rcases h hImposed with ⟨_, _, _, hLocation, _⟩
  rw [hSpecifiedPart] at hLocation
  rcases hLocation with ⟨_,_,hSameResidence,_⟩
  exact hSameResidence

/-- Section 7(1)(h): the open residual prohibition is tied to an act
actually specified in the protection order. -/
structure DVASection7_1HOtherSpecifiedActProhibitionFacts where
  context : DVASection7_1ProhibitionContextFacts
  otherActIdentity : Nat
  orderSpecifiedActIdentity : Nat
  otherActSpecifiedInProtectionOrder : Prop
  prohibitionImposed : Prop

def DVASection7_1HOtherSpecifiedActProhibitionPermitted
    (f : DVASection7_1HOtherSpecifiedActProhibitionFacts) : Prop :=
  f.prohibitionImposed →
    (DVASection7_1ProhibitionContextQualifies f.context ∧
      f.otherActIdentity = f.orderSpecifiedActIdentity ∧
      f.otherActSpecifiedInProtectionOrder)


theorem dva_s7_1_f_place_is_the_same_place_named_by_order
    (f : DVASection7_1FPlaceProhibitionFacts)
    (h : DVASection7_1FPlaceProhibitionPermitted f)
    (hImposed : f.prohibitionImposed) :
    f.placeIdentity = f.orderPlaceIdentity ∧
      (match f.placeKind with
       | .workplace => f.placeIsComplainantWorkplace
       | .placeOfStudies => f.placeIsComplainantPlaceOfStudies) := by
  exact (h hImposed).2

theorem dva_s7_1_h_other_act_is_the_same_act_named_by_order
    (f : DVASection7_1HOtherSpecifiedActProhibitionFacts)
    (h : DVASection7_1HOtherSpecifiedActProhibitionPermitted f)
    (hImposed : f.prohibitionImposed) :
    f.otherActIdentity = f.orderSpecifiedActIdentity :=
  (h hImposed).2.1


theorem dva_s7_1_d_specified_part_matches_order_target
    (f : DVASection7_1DSpecifiedPartProhibitionFacts)
    (h : DVASection7_1DSpecifiedPartProhibitionPermitted f)
    (hImposed : f.prohibitionImposed) :
    f.specifiedPartIdentity = f.orderSpecifiedPartIdentity := by
  rcases h hImposed with ⟨_,_,hSame,_,_⟩
  exact hSame

theorem dva_s7_1_g_specified_part_matches_order_target
    (f : DVASection7_1GPreventionProhibitionFacts)
    (h : DVASection7_1GPreventionProhibitionPermitted f)
    (hImposed : f.prohibitionImposed)
    (hSpecifiedPart : f.locationKind = .specifiedPart) :
    f.orderSpecifiedPartIdentity = f.specifiedPartIdentity := by
  rcases h hImposed with ⟨_,_,_,hLocation,_⟩
  rw [hSpecifiedPart] at hLocation
  rcases hLocation with ⟨_,hSameOrderTarget,_,_⟩
  exact hSameOrderTarget.symm

theorem dva_s7_1_a_prohibition_requires_qualifying_DVA_act
    (f : DVASection7_1AProhibitionFacts)
    (h : DVASection7_1AProhibitionPermitted f)
    (hImposed : f.prohibitionImposed) :
    DVASection1DomesticViolenceEvidenceQualifies f.actEvidence :=
  (h hImposed).2.2.1

theorem dva_s7_1_b_helper_must_be_another_person_and_enlisted
    (f : DVASection7_1BProhibitionFacts)
    (h : DVASection7_1BProhibitionPermitted f)
    (hImposed : f.prohibitionImposed) :
    f.helperIdentity ≠ f.context.respondentIdentity ∧
      f.respondentEnlistedHelper ∧
      f.helperIntendedToCommitAct := by
  rcases h hImposed with ⟨_, _, _, hDifferent, hEnlisted, hIntended, _⟩
  exact ⟨hDifferent,hEnlisted,hIntended⟩

theorem dva_s7_1_d_specified_part_requires_shared_residence_but_not_c_proviso
    (f : DVASection7_1DSpecifiedPartProhibitionFacts)
    (h : DVASection7_1DSpecifiedPartProhibitionPermitted f)
    (hImposed : f.prohibitionImposed) :
    f.sharedByComplainantAndRespondent ∧
      f.specifiedPartParentResidenceIdentity = f.sharedResidenceIdentity ∧
      f.specifiedPartBelongsToSharedResidence := by
  rcases h hImposed with ⟨_, hShared, _, hSameResidence, hBelongs⟩
  exact ⟨hShared, hSameResidence, hBelongs⟩

private def s7_1ProhibitionCourtFacts : DVASection1CourtFacts :=
  { courtIdentity := 1
    anyCourtContemplatedUnderReferencedMagistratesCourtsAct := False
    familyCourtEstablishedInTermsOfAnActOfParliament := False
    magistratesCourtForDistrictContemplatedUnderReferencedAct := True }

private def s7_1ComplainantEvidence : DVASection1ComplainantEvidence :=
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

private def s7_1ProhibitionContext : DVASection7_1ProhibitionContextFacts :=
  { protectionOrderIdentity := 10
    protectionOrderSource := .section6
    courtIdentity := 1
    courtFacts := s7_1ProhibitionCourtFacts
    complainantIdentity := 2
    complainantEvidence := s7_1ComplainantEvidence
    respondentIdentity := 3 }
example : ¬ DVASection7_1ProhibitionContextQualifies
    { s7_1ProhibitionContext with respondentIdentity := 99 } := by
  simp [DVASection7_1ProhibitionContextQualifies,
    DVASection7_1ComplainantRespondentIdentityLinked,
    DVASection7_1ComplainantRespondentIdentityLinked,
    DVASection1ComplainantQualifies,DVASection1DirectComplainantQualifies,
    DVASection1ComplainantPersonIdentity,
    DVASection1DomesticRelationshipEstablished,
    DVASection1DomesticViolenceQualifies,
    DVASection1DomesticViolenceEvidenceForm,
    DVASection1DomesticViolenceEvidenceComplainantIdentity,
    DVASection1DomesticViolenceEvidenceQualifies,
    DVASection1PhysicalAbuseQualifies,
    DVASection1CourtQualifies,DVASection1CourtQualifiesForVersion,
    s7_1ProhibitionContext,s7_1ProhibitionCourtFacts,s7_1ComplainantEvidence]


private def s7_1ChildInCareComplainantEvidence : DVASection1ComplainantEvidence :=
  .childInCare {
    childIdentity := 5
    childAgeInYears := 12
    primaryComplainantFacts :=
      match s7_1ComplainantEvidence with
      | .direct facts => facts
      | .childInCare childFacts => childFacts.primaryComplainantFacts
    childInCareOfPrimaryComplainant := True }

example : DVASection7_1ComplainantRespondentIdentityLinked
    s7_1ChildInCareComplainantEvidence 99 := by
  simp [DVASection7_1ComplainantRespondentIdentityLinked,
    s7_1ChildInCareComplainantEvidence]


example : ¬ DVASection7_1ProhibitionContextQualifies
    { s7_1ProhibitionContext with complainantIdentity := 9 } := by
  simp [DVASection7_1ProhibitionContextQualifies,
    DVASection7_1ComplainantRespondentIdentityLinked,
    DVASection1ComplainantQualifies,DVASection1DirectComplainantQualifies,DVASection1ComplainantPersonIdentity,
    DVASection1DomesticRelationshipEstablished,
    DVASection1DomesticViolenceQualifies,
    DVASection1DomesticViolenceEvidenceForm,
    DVASection1DomesticViolenceEvidenceComplainantIdentity,
    DVASection1DomesticViolenceEvidenceQualifies,
    DVASection1PhysicalAbuseQualifies,
    DVASection1CourtQualifies,DVASection1CourtQualifiesForVersion,
    s7_1ProhibitionContext,s7_1ProhibitionCourtFacts,s7_1ComplainantEvidence]

private def s7_1PhysicalViolenceEvidence : DVASection1DomesticViolenceEvidence :=
  .physicalAbuse
    { complainantIdentity := 2
      mechanism := .physicalViolence
      directedAtComplainant := True
      substanceClass := none
      substanceAdministrationWithoutConsent := False }

example : DVASection7_1AProhibitionPermitted
    { context := s7_1ProhibitionContext
      actEvidence := s7_1PhysicalViolenceEvidence
      conductMode := .attempting
      prohibitionImposed := True } := by
  simp [DVASection7_1AProhibitionPermitted,
    DVASection7_1ProhibitionContextQualifies,
    DVASection7_1ComplainantRespondentIdentityLinked,
    DVASection1ComplainantQualifies,
    DVASection1DirectComplainantQualifies,
    DVASection1ComplainantPersonIdentity,
    DVASection1DomesticRelationshipEstablished,
    DVASection1DomesticViolenceQualifies,
    DVASection1DomesticViolenceEvidenceForm,
    DVASection1DomesticViolenceEvidenceComplainantIdentity,
    DVASection1DomesticViolenceEvidenceQualifies,
    DVASection1PhysicalAbuseQualifies,
    s7_1ComplainantEvidence,
    DVASection1DomesticViolenceEvidenceComplainantIdentity,
    DVASection1DomesticViolenceEvidenceQualifies,
    DVASection1DomesticViolenceEvidenceActorIdentity,
    DVASection1CourtQualifies,DVASection1CourtQualifiesForVersion,
    DVASection1PhysicalAbuseQualifies,
    s7_1ProhibitionContext,s7_1ProhibitionCourtFacts,
    s7_1PhysicalViolenceEvidence]

example : DVASection7_1BProhibitionPermitted
    { context := s7_1ProhibitionContext
      actEvidence := s7_1PhysicalViolenceEvidence
      helperIdentity := 4
      respondentEnlistedHelper := True
      helperIntendedToCommitAct := True
      prohibitionImposed := True } := by
  simp [DVASection7_1BProhibitionPermitted,
    DVASection7_1ProhibitionContextQualifies,
    DVASection7_1ComplainantRespondentIdentityLinked,
    DVASection1ComplainantQualifies,
    DVASection1DirectComplainantQualifies,
    DVASection1ComplainantPersonIdentity,
    DVASection1DomesticRelationshipEstablished,
    DVASection1DomesticViolenceQualifies,
    DVASection1DomesticViolenceEvidenceForm,
    DVASection1DomesticViolenceEvidenceComplainantIdentity,
    DVASection1DomesticViolenceEvidenceQualifies,
    DVASection1PhysicalAbuseQualifies,
    s7_1ComplainantEvidence,
    DVASection1DomesticViolenceEvidenceComplainantIdentity,
    DVASection1DomesticViolenceEvidenceQualifies,
    DVASection1DomesticViolenceEvidenceActorIdentity,
    DVASection1CourtQualifies,DVASection1CourtQualifiesForVersion,
    DVASection1PhysicalAbuseQualifies,
    s7_1ProhibitionContext,s7_1ProhibitionCourtFacts,
    s7_1PhysicalViolenceEvidence]

example : DVASection7_1DSpecifiedPartProhibitionPermitted
    { context := s7_1ProhibitionContext
      sharedResidenceIdentity := 20
      sharedByComplainantAndRespondent := True
      specifiedPartIdentity := 21
      orderSpecifiedPartIdentity := 21
      specifiedPartParentResidenceIdentity := 20
      specifiedPartBelongsToSharedResidence := True
      prohibitionImposed := True } := by
  simp [DVASection7_1DSpecifiedPartProhibitionPermitted,
    DVASection7_1ProhibitionContextQualifies,
    DVASection7_1ComplainantRespondentIdentityLinked,
    DVASection1ComplainantQualifies,
    DVASection1DirectComplainantQualifies,
    DVASection1ComplainantPersonIdentity,
    DVASection1DomesticRelationshipEstablished,
    DVASection1DomesticViolenceQualifies,
    DVASection1DomesticViolenceEvidenceForm,
    DVASection1DomesticViolenceEvidenceComplainantIdentity,
    DVASection1DomesticViolenceEvidenceQualifies,
    DVASection1PhysicalAbuseQualifies,
    s7_1ComplainantEvidence,
    DVASection1CourtQualifies,DVASection1CourtQualifiesForVersion,
    s7_1ProhibitionContext,s7_1ProhibitionCourtFacts]

example : ¬ DVASection7_1DSpecifiedPartProhibitionPermitted
    { context := s7_1ProhibitionContext
      sharedResidenceIdentity := 20
      sharedByComplainantAndRespondent := True
      specifiedPartIdentity := 21
      orderSpecifiedPartIdentity := 21
      specifiedPartParentResidenceIdentity := 22
      specifiedPartBelongsToSharedResidence := True
      prohibitionImposed := True } := by
  simp [DVASection7_1DSpecifiedPartProhibitionPermitted,
    DVASection7_1ProhibitionContextQualifies,
    DVASection7_1ComplainantRespondentIdentityLinked,
    DVASection1ComplainantQualifies,
    DVASection1DirectComplainantQualifies,
    DVASection1ComplainantPersonIdentity,
    DVASection1DomesticRelationshipEstablished,
    DVASection1DomesticViolenceQualifies,
    DVASection1DomesticViolenceEvidenceForm,
    DVASection1DomesticViolenceEvidenceComplainantIdentity,
    DVASection1DomesticViolenceEvidenceQualifies,
    DVASection1PhysicalAbuseQualifies,
    s7_1ComplainantEvidence,
    s7_1ProhibitionContext,s7_1ProhibitionCourtFacts]

example : DVASection7_1EComplainantResidenceProhibitionPermitted
    { context := s7_1ProhibitionContext
      complainantResidenceIdentity := 30
      identifiedAsComplainantResidence := True
      prohibitionImposed := True } := by
  simp [DVASection7_1EComplainantResidenceProhibitionPermitted,
    DVASection7_1ProhibitionContextQualifies,
    DVASection7_1ComplainantRespondentIdentityLinked,
    DVASection1ComplainantQualifies,
    DVASection1DirectComplainantQualifies,
    DVASection1ComplainantPersonIdentity,
    DVASection1DomesticRelationshipEstablished,
    DVASection1DomesticViolenceQualifies,
    DVASection1DomesticViolenceEvidenceForm,
    DVASection1DomesticViolenceEvidenceComplainantIdentity,
    DVASection1DomesticViolenceEvidenceQualifies,
    DVASection1PhysicalAbuseQualifies,
    s7_1ComplainantEvidence,
    DVASection1CourtQualifies,DVASection1CourtQualifiesForVersion,
    s7_1ProhibitionContext,s7_1ProhibitionCourtFacts]

example : DVASection7_1FPlaceProhibitionPermitted
    { context := s7_1ProhibitionContext
      placeIdentity := 40
      orderPlaceIdentity := 40
      placeKind := .workplace
      placeIsComplainantWorkplace := True
      placeIsComplainantPlaceOfStudies := False
      prohibitionImposed := True } := by
  simp [DVASection7_1FPlaceProhibitionPermitted,
    DVASection7_1ProhibitionContextQualifies,
    DVASection7_1ComplainantRespondentIdentityLinked,
    DVASection1ComplainantQualifies,
    DVASection1DirectComplainantQualifies,
    DVASection1ComplainantPersonIdentity,
    DVASection1DomesticRelationshipEstablished,
    DVASection1DomesticViolenceQualifies,
    DVASection1DomesticViolenceEvidenceForm,
    DVASection1DomesticViolenceEvidenceComplainantIdentity,
    DVASection1DomesticViolenceEvidenceQualifies,
    DVASection1PhysicalAbuseQualifies,
    s7_1ComplainantEvidence,
    DVASection1CourtQualifies,DVASection1CourtQualifiesForVersion,
    s7_1ProhibitionContext,s7_1ProhibitionCourtFacts]


example : DVASection7_1FPlaceProhibitionPermitted
    { context := s7_1ProhibitionContext
      placeIdentity := 42
      orderPlaceIdentity := 42
      placeKind := .placeOfStudies
      placeIsComplainantWorkplace := False
      placeIsComplainantPlaceOfStudies := True
      prohibitionImposed := True } := by
  simp [DVASection7_1FPlaceProhibitionPermitted,
    DVASection7_1ProhibitionContextQualifies,
    DVASection7_1ComplainantRespondentIdentityLinked,
    DVASection1ComplainantQualifies,DVASection1DirectComplainantQualifies,
    DVASection1ComplainantPersonIdentity,
    DVASection1DomesticRelationshipEstablished,
    DVASection1DomesticViolenceQualifies,
    DVASection1DomesticViolenceEvidenceForm,
    DVASection1DomesticViolenceEvidenceComplainantIdentity,
    DVASection1DomesticViolenceEvidenceQualifies,
    DVASection1PhysicalAbuseQualifies,s7_1ComplainantEvidence,
    DVASection1CourtQualifies,DVASection1CourtQualifiesForVersion,
    s7_1ProhibitionContext,s7_1ProhibitionCourtFacts]

example : DVASection7_1GPreventionProhibitionPermitted
    { context := s7_1ProhibitionContext
      sharedResidenceIdentity := 20
      sharedByComplainantAndRespondent := True
      complainantOrdinarilyLivesOrLivedInSharedResidence := True
      locationKind := .specifiedPart
      specifiedPartIdentity := some 21
      orderSpecifiedPartIdentity := some 21
      specifiedPartParentResidenceIdentity := some 20
      specifiedPartBelongsToSharedResidence := True
      respondentPreventionOfEntryOrRemainingSpecifiedAsProhibited := True
      prohibitionImposed := True } := by
  simp [DVASection7_1GPreventionProhibitionPermitted,
    DVASection7_1ProhibitionContextQualifies,
    DVASection7_1ComplainantRespondentIdentityLinked,
    DVASection1ComplainantQualifies,
    DVASection1DirectComplainantQualifies,
    DVASection1ComplainantPersonIdentity,
    DVASection1DomesticRelationshipEstablished,
    DVASection1DomesticViolenceQualifies,
    DVASection1DomesticViolenceEvidenceForm,
    DVASection1DomesticViolenceEvidenceComplainantIdentity,
    DVASection1DomesticViolenceEvidenceQualifies,
    DVASection1PhysicalAbuseQualifies,
    s7_1ComplainantEvidence,
    DVASection1CourtQualifies,DVASection1CourtQualifiesForVersion,
    s7_1ProhibitionContext,s7_1ProhibitionCourtFacts]

example : DVASection7_1HOtherSpecifiedActProhibitionPermitted
    { context := s7_1ProhibitionContext
      otherActIdentity := 50
      orderSpecifiedActIdentity := 50
      otherActSpecifiedInProtectionOrder := True
      prohibitionImposed := True } := by
  simp [DVASection7_1HOtherSpecifiedActProhibitionPermitted,
    DVASection7_1ProhibitionContextQualifies,
    DVASection7_1ComplainantRespondentIdentityLinked,
    DVASection1ComplainantQualifies,
    DVASection1DirectComplainantQualifies,
    DVASection1ComplainantPersonIdentity,
    DVASection1DomesticRelationshipEstablished,
    DVASection1DomesticViolenceQualifies,
    DVASection1DomesticViolenceEvidenceForm,
    DVASection1DomesticViolenceEvidenceComplainantIdentity,
    DVASection1DomesticViolenceEvidenceQualifies,
    DVASection1PhysicalAbuseQualifies,
    s7_1ComplainantEvidence,
    DVASection1CourtQualifies,DVASection1CourtQualifiesForVersion,
    s7_1ProhibitionContext,s7_1ProhibitionCourtFacts]

example : ¬ DVASection7_1BProhibitionPermitted
    { context := s7_1ProhibitionContext
      actEvidence := s7_1PhysicalViolenceEvidence
      helperIdentity := 3
      respondentEnlistedHelper := True
      helperIntendedToCommitAct := True
      prohibitionImposed := True } := by
  simp [DVASection7_1BProhibitionPermitted,
    DVASection7_1ProhibitionContextQualifies,
    DVASection7_1ComplainantRespondentIdentityLinked,
    DVASection1ComplainantQualifies,
    DVASection1DirectComplainantQualifies,
    DVASection1ComplainantPersonIdentity,
    DVASection1DomesticRelationshipEstablished,
    DVASection1DomesticViolenceQualifies,
    DVASection1DomesticViolenceEvidenceForm,
    DVASection1DomesticViolenceEvidenceComplainantIdentity,
    DVASection1DomesticViolenceEvidenceQualifies,
    DVASection1PhysicalAbuseQualifies,
    s7_1ComplainantEvidence,
    DVASection1DomesticViolenceEvidenceComplainantIdentity,
    DVASection1DomesticViolenceEvidenceQualifies,
    DVASection1DomesticViolenceEvidenceActorIdentity,
    DVASection1PhysicalAbuseQualifies,
    s7_1ProhibitionContext,s7_1ProhibitionCourtFacts,
    s7_1PhysicalViolenceEvidence]

example : ¬ DVASection7_1DSpecifiedPartProhibitionPermitted
    { context := s7_1ProhibitionContext
      sharedResidenceIdentity := 20
      sharedByComplainantAndRespondent := True
      specifiedPartIdentity := 21
      orderSpecifiedPartIdentity := 21
      specifiedPartParentResidenceIdentity := 20
      specifiedPartBelongsToSharedResidence := False
      prohibitionImposed := True } := by
  simp [DVASection7_1DSpecifiedPartProhibitionPermitted,
    DVASection7_1ProhibitionContextQualifies,
    DVASection7_1ComplainantRespondentIdentityLinked,
    DVASection1ComplainantQualifies,
    DVASection1DirectComplainantQualifies,
    DVASection1ComplainantPersonIdentity,
    DVASection1DomesticRelationshipEstablished,
    DVASection1DomesticViolenceQualifies,
    DVASection1DomesticViolenceEvidenceForm,
    DVASection1DomesticViolenceEvidenceComplainantIdentity,
    DVASection1DomesticViolenceEvidenceQualifies,
    DVASection1PhysicalAbuseQualifies,
    s7_1ComplainantEvidence,
    s7_1ProhibitionContext,s7_1ProhibitionCourtFacts]

example : ¬ DVASection7_1EComplainantResidenceProhibitionPermitted
    { context := s7_1ProhibitionContext
      complainantResidenceIdentity := 30
      identifiedAsComplainantResidence := False
      prohibitionImposed := True } := by
  simp [DVASection7_1EComplainantResidenceProhibitionPermitted,
    s7_1ProhibitionContext]

example : ¬ DVASection7_1FPlaceProhibitionPermitted
    { context := s7_1ProhibitionContext
      placeIdentity := 40
      orderPlaceIdentity := 40
      placeKind := .placeOfStudies
      placeIsComplainantWorkplace := False
      placeIsComplainantPlaceOfStudies := False
      prohibitionImposed := True } := by
  simp [DVASection7_1FPlaceProhibitionPermitted,
    s7_1ProhibitionContext]

example : ¬ DVASection7_1GPreventionProhibitionPermitted
    { context := s7_1ProhibitionContext
      sharedResidenceIdentity := 20
      sharedByComplainantAndRespondent := True
      complainantOrdinarilyLivesOrLivedInSharedResidence := True
      locationKind := .specifiedPart
      specifiedPartIdentity := some 21
      orderSpecifiedPartIdentity := some 21
      specifiedPartParentResidenceIdentity := some 22
      specifiedPartBelongsToSharedResidence := True
      respondentPreventionOfEntryOrRemainingSpecifiedAsProhibited := True
      prohibitionImposed := True } := by
  simp [DVASection7_1GPreventionProhibitionPermitted,
    s7_1ProhibitionContext]

example : ¬ DVASection7_1GPreventionProhibitionPermitted
    { context := s7_1ProhibitionContext
      sharedResidenceIdentity := 20
      sharedByComplainantAndRespondent := True
      complainantOrdinarilyLivesOrLivedInSharedResidence := False
      locationKind := .sharedResidence
      specifiedPartIdentity := none
      orderSpecifiedPartIdentity := none
      specifiedPartParentResidenceIdentity := none
      specifiedPartBelongsToSharedResidence := False
      respondentPreventionOfEntryOrRemainingSpecifiedAsProhibited := True
      prohibitionImposed := True } := by
  simp [DVASection7_1GPreventionProhibitionPermitted,
    s7_1ProhibitionContext]

example : ¬ DVASection7_1HOtherSpecifiedActProhibitionPermitted
    { context := s7_1ProhibitionContext
      otherActIdentity := 50
      orderSpecifiedActIdentity := 50
      otherActSpecifiedInProtectionOrder := False
      prohibitionImposed := True } := by
  simp [DVASection7_1HOtherSpecifiedActProhibitionPermitted,
    s7_1ProhibitionContext]

example : DVASection7_1AProhibitionPermitted
    { context := s7_1ProhibitionContext
      actEvidence := s7_1PhysicalViolenceEvidence
      conductMode := .committing
      prohibitionImposed := False } := by
  simp [DVASection7_1AProhibitionPermitted]


private def s7_1SexualHarassmentEvidence :
    DVASection1DomesticViolenceEvidence :=
  .sexualHarassment
    { mechanism := .unwelcomeSexualAttention
      respondentIdentity := 3
      complainantIdentity := 2
      actorIdentity := 3
      targetIdentity := 2
      sexualAttentionOccurred := True
      respondentKnowsOrOughtToKnowAttentionIsUnwelcome := True }

example : DVASection7_1AProhibitionPermitted
    { context := s7_1ProhibitionContext
      actEvidence := s7_1SexualHarassmentEvidence
      conductMode := .committing
      prohibitionImposed := True } := by
  simp [DVASection7_1AProhibitionPermitted,
    DVASection7_1ProhibitionContextQualifies,
    DVASection7_1ComplainantRespondentIdentityLinked,
    DVASection1ComplainantQualifies,
    DVASection1DirectComplainantQualifies,
    DVASection1ComplainantPersonIdentity,
    DVASection1DomesticRelationshipEstablished,
    DVASection1DomesticViolenceQualifies,
    DVASection1DomesticViolenceEvidenceForm,
    DVASection1DomesticViolenceEvidenceComplainantIdentity,
    DVASection1DomesticViolenceEvidenceQualifies,
    DVASection1PhysicalAbuseQualifies,
    s7_1ComplainantEvidence,
    DVASection1DomesticViolenceEvidenceComplainantIdentity,
    DVASection1DomesticViolenceEvidenceQualifies,
    DVASection1DomesticViolenceEvidenceActorIdentity,
    DVASection1SexualHarassmentQualifies,
    DVASection1SexualHarassmentActorTargetLinked,
    DVASection1CourtQualifies,DVASection1CourtQualifiesForVersion,
    s7_1ProhibitionContext,s7_1ProhibitionCourtFacts,
    s7_1SexualHarassmentEvidence]

example : ¬ DVASection7_1AProhibitionPermitted
    { context := { s7_1ProhibitionContext with respondentIdentity := 99 }
      actEvidence := s7_1SexualHarassmentEvidence
      conductMode := .committing
      prohibitionImposed := True } := by
  simp [DVASection7_1AProhibitionPermitted,
    DVASection7_1ProhibitionContextQualifies,
    DVASection7_1ComplainantRespondentIdentityLinked,
    DVASection1ComplainantQualifies,
    DVASection1DirectComplainantQualifies,
    DVASection1ComplainantPersonIdentity,
    DVASection1DomesticRelationshipEstablished,
    DVASection1DomesticViolenceQualifies,
    DVASection1DomesticViolenceEvidenceForm,
    DVASection1DomesticViolenceEvidenceComplainantIdentity,
    DVASection1DomesticViolenceEvidenceQualifies,
    DVASection1PhysicalAbuseQualifies,
    s7_1ComplainantEvidence,
    DVASection1DomesticViolenceEvidenceComplainantIdentity,
    DVASection1DomesticViolenceEvidenceQualifies,
    DVASection1DomesticViolenceEvidenceActorIdentity,
    DVASection1SexualHarassmentQualifies,
    DVASection1SexualHarassmentActorTargetLinked,
    s7_1ProhibitionContext,s7_1ProhibitionCourtFacts,
    s7_1SexualHarassmentEvidence]

example : ¬ DVASection7_1BProhibitionPermitted
    { context := s7_1ProhibitionContext
      actEvidence := s7_1SexualHarassmentEvidence
      helperIdentity := 4
      respondentEnlistedHelper := True
      helperIntendedToCommitAct := True
      prohibitionImposed := True } := by
  simp [DVASection7_1BProhibitionPermitted,
    DVASection7_1ProhibitionContextQualifies,
    DVASection7_1ComplainantRespondentIdentityLinked,
    DVASection1ComplainantQualifies,
    DVASection1DirectComplainantQualifies,
    DVASection1ComplainantPersonIdentity,
    DVASection1DomesticRelationshipEstablished,
    DVASection1DomesticViolenceQualifies,
    DVASection1DomesticViolenceEvidenceForm,
    DVASection1DomesticViolenceEvidenceComplainantIdentity,
    DVASection1DomesticViolenceEvidenceQualifies,
    DVASection1PhysicalAbuseQualifies,
    s7_1ComplainantEvidence,
    DVASection1DomesticViolenceEvidenceComplainantIdentity,
    DVASection1DomesticViolenceEvidenceQualifies,
    DVASection1DomesticViolenceEvidenceActorIdentity,
    DVASection1SexualHarassmentQualifies,
    DVASection1SexualHarassmentActorTargetLinked,
    s7_1ProhibitionContext,s7_1ProhibitionCourtFacts,
    s7_1SexualHarassmentEvidence]


example : DVASection7_1AProhibitionPermitted
    { context := s7_1ProhibitionContext
      actEvidence := s7_1SexualHarassmentEvidence
      conductMode := .attempting
      prohibitionImposed := True } := by
  simp [DVASection7_1AProhibitionPermitted,
    DVASection7_1ProhibitionContextQualifies,
    DVASection7_1ComplainantRespondentIdentityLinked,
    DVASection1ComplainantQualifies,
    DVASection1DirectComplainantQualifies,
    DVASection1ComplainantPersonIdentity,
    DVASection1DomesticRelationshipEstablished,
    DVASection1DomesticViolenceQualifies,
    DVASection1DomesticViolenceEvidenceForm,
    DVASection1DomesticViolenceEvidenceComplainantIdentity,
    DVASection1DomesticViolenceEvidenceQualifies,
    DVASection1PhysicalAbuseQualifies,
    s7_1ComplainantEvidence,
    DVASection1DomesticViolenceEvidenceActorIdentity,
    DVASection1SexualHarassmentQualifies,
    DVASection1SexualHarassmentActorTargetLinked,
    DVASection1CourtQualifies,DVASection1CourtQualifiesForVersion,
    s7_1ProhibitionContext,s7_1ProhibitionCourtFacts,
    s7_1SexualHarassmentEvidence]

example : ¬ DVASection7_1AProhibitionPermitted
    { context := { s7_1ProhibitionContext with complainantIdentity := 99 }
      actEvidence := s7_1SexualHarassmentEvidence
      conductMode := .attempting
      prohibitionImposed := True } := by
  simp [DVASection7_1AProhibitionPermitted,
    DVASection7_1ProhibitionContextQualifies,
    DVASection7_1ComplainantRespondentIdentityLinked,
    DVASection1ComplainantQualifies,
    DVASection1DirectComplainantQualifies,
    DVASection1ComplainantPersonIdentity,
    DVASection1DomesticRelationshipEstablished,
    DVASection1DomesticViolenceQualifies,
    DVASection1DomesticViolenceEvidenceForm,
    DVASection1DomesticViolenceEvidenceComplainantIdentity,
    DVASection1DomesticViolenceEvidenceQualifies,
    DVASection1PhysicalAbuseQualifies,
    s7_1ComplainantEvidence,
    DVASection1DomesticViolenceEvidenceActorIdentity,
    DVASection1SexualHarassmentQualifies,
    DVASection1SexualHarassmentActorTargetLinked,
    DVASection1CourtQualifies,DVASection1CourtQualifiesForVersion,
    s7_1ProhibitionContext,s7_1ProhibitionCourtFacts,
    s7_1SexualHarassmentEvidence]

example : ¬ DVASection7_1BProhibitionPermitted
    { context := s7_1ProhibitionContext
      actEvidence := s7_1PhysicalViolenceEvidence
      helperIdentity := 4
      respondentEnlistedHelper := False
      helperIntendedToCommitAct := True
      prohibitionImposed := True } := by
  simp [DVASection7_1BProhibitionPermitted,
    DVASection7_1ProhibitionContextQualifies,
    DVASection7_1ComplainantRespondentIdentityLinked,
    DVASection1ComplainantQualifies,
    DVASection1DirectComplainantQualifies,
    DVASection1ComplainantPersonIdentity,
    DVASection1DomesticRelationshipEstablished,
    DVASection1DomesticViolenceQualifies,
    DVASection1DomesticViolenceEvidenceForm,
    DVASection1DomesticViolenceEvidenceComplainantIdentity,
    DVASection1DomesticViolenceEvidenceQualifies,
    DVASection1PhysicalAbuseQualifies,
    DVASection1DomesticViolenceEvidenceActorIdentity,
    s7_1ComplainantEvidence,s7_1PhysicalViolenceEvidence,
    DVASection1CourtQualifies,DVASection1CourtQualifiesForVersion,
    s7_1ProhibitionContext,s7_1ProhibitionCourtFacts]

example : ¬ DVASection7_1BProhibitionPermitted
    { context := s7_1ProhibitionContext
      actEvidence := s7_1PhysicalViolenceEvidence
      helperIdentity := 4
      respondentEnlistedHelper := True
      helperIntendedToCommitAct := False
      prohibitionImposed := True } := by
  simp [DVASection7_1BProhibitionPermitted,
    DVASection7_1ProhibitionContextQualifies,
    DVASection7_1ComplainantRespondentIdentityLinked,
    DVASection1ComplainantQualifies,
    DVASection1DirectComplainantQualifies,
    DVASection1ComplainantPersonIdentity,
    DVASection1DomesticRelationshipEstablished,
    DVASection1DomesticViolenceQualifies,
    DVASection1DomesticViolenceEvidenceForm,
    DVASection1DomesticViolenceEvidenceComplainantIdentity,
    DVASection1DomesticViolenceEvidenceQualifies,
    DVASection1PhysicalAbuseQualifies,
    DVASection1DomesticViolenceEvidenceActorIdentity,
    s7_1ComplainantEvidence,s7_1PhysicalViolenceEvidence,
    DVASection1CourtQualifies,DVASection1CourtQualifiesForVersion,
    s7_1ProhibitionContext,s7_1ProhibitionCourtFacts]


example : ¬ DVASection7_1FPlaceProhibitionPermitted
    { context := s7_1ProhibitionContext
      placeIdentity := 40
      orderPlaceIdentity := 41
      placeKind := .workplace
      placeIsComplainantWorkplace := True
      placeIsComplainantPlaceOfStudies := False
      prohibitionImposed := True } := by
  simp [DVASection7_1FPlaceProhibitionPermitted,
    DVASection7_1ProhibitionContextQualifies,
    DVASection7_1ComplainantRespondentIdentityLinked,
    DVASection1ComplainantQualifies,DVASection1DirectComplainantQualifies,
    DVASection1ComplainantPersonIdentity,
    DVASection1DomesticRelationshipEstablished,
    DVASection1DomesticViolenceQualifies,
    DVASection1DomesticViolenceEvidenceForm,
    DVASection1DomesticViolenceEvidenceComplainantIdentity,
    DVASection1DomesticViolenceEvidenceQualifies,
    DVASection1PhysicalAbuseQualifies,s7_1ComplainantEvidence,
    DVASection1CourtQualifies,DVASection1CourtQualifiesForVersion,
    s7_1ProhibitionContext,s7_1ProhibitionCourtFacts]

example : ¬ DVASection7_1HOtherSpecifiedActProhibitionPermitted
    { context := s7_1ProhibitionContext
      otherActIdentity := 50
      orderSpecifiedActIdentity := 51
      otherActSpecifiedInProtectionOrder := True
      prohibitionImposed := True } := by
  simp [DVASection7_1HOtherSpecifiedActProhibitionPermitted,
    DVASection7_1ProhibitionContextQualifies,
    DVASection7_1ComplainantRespondentIdentityLinked,
    DVASection1ComplainantQualifies,DVASection1DirectComplainantQualifies,
    DVASection1ComplainantPersonIdentity,
    DVASection1DomesticRelationshipEstablished,
    DVASection1DomesticViolenceQualifies,
    DVASection1DomesticViolenceEvidenceForm,
    DVASection1DomesticViolenceEvidenceComplainantIdentity,
    DVASection1DomesticViolenceEvidenceQualifies,
    DVASection1PhysicalAbuseQualifies,s7_1ComplainantEvidence,
    DVASection1CourtQualifies,DVASection1CourtQualifiesForVersion,
    s7_1ProhibitionContext,s7_1ProhibitionCourtFacts]


example : ¬ DVASection7_1FPlaceProhibitionPermitted
    { context := s7_1ProhibitionContext
      placeIdentity := 43
      orderPlaceIdentity := 43
      placeKind := .workplace
      placeIsComplainantWorkplace := False
      placeIsComplainantPlaceOfStudies := True
      prohibitionImposed := True } := by
  simp [DVASection7_1FPlaceProhibitionPermitted,
    DVASection7_1ProhibitionContextQualifies,
    DVASection7_1ComplainantRespondentIdentityLinked,
    DVASection1ComplainantQualifies,DVASection1DirectComplainantQualifies,
    DVASection1ComplainantPersonIdentity,
    DVASection1DomesticRelationshipEstablished,
    DVASection1DomesticViolenceQualifies,
    DVASection1DomesticViolenceEvidenceForm,
    DVASection1DomesticViolenceEvidenceComplainantIdentity,
    DVASection1DomesticViolenceEvidenceQualifies,
    DVASection1PhysicalAbuseQualifies,s7_1ComplainantEvidence,
    DVASection1CourtQualifies,DVASection1CourtQualifiesForVersion,
    s7_1ProhibitionContext,s7_1ProhibitionCourtFacts]


example : ¬ DVASection7_1DSpecifiedPartProhibitionPermitted
    { context := s7_1ProhibitionContext
      sharedResidenceIdentity := 20
      sharedByComplainantAndRespondent := True
      specifiedPartIdentity := 21
      orderSpecifiedPartIdentity := 22
      specifiedPartParentResidenceIdentity := 20
      specifiedPartBelongsToSharedResidence := True
      prohibitionImposed := True } := by
  simp [DVASection7_1DSpecifiedPartProhibitionPermitted,
    DVASection7_1ProhibitionContextQualifies,
    DVASection7_1ComplainantRespondentIdentityLinked,
    DVASection1ComplainantQualifies,DVASection1DirectComplainantQualifies,
    DVASection1ComplainantPersonIdentity,
    DVASection1DomesticRelationshipEstablished,
    DVASection1DomesticViolenceQualifies,
    DVASection1DomesticViolenceEvidenceForm,
    DVASection1DomesticViolenceEvidenceComplainantIdentity,
    DVASection1DomesticViolenceEvidenceQualifies,
    DVASection1PhysicalAbuseQualifies,s7_1ComplainantEvidence,
    DVASection1CourtQualifies,DVASection1CourtQualifiesForVersion,
    s7_1ProhibitionContext,s7_1ProhibitionCourtFacts]

example : ¬ DVASection7_1GPreventionProhibitionPermitted
    { context := s7_1ProhibitionContext
      sharedResidenceIdentity := 20
      sharedByComplainantAndRespondent := True
      complainantOrdinarilyLivesOrLivedInSharedResidence := True
      locationKind := .specifiedPart
      specifiedPartIdentity := some 21
      orderSpecifiedPartIdentity := some 22
      specifiedPartParentResidenceIdentity := some 20
      specifiedPartBelongsToSharedResidence := True
      respondentPreventionOfEntryOrRemainingSpecifiedAsProhibited := True
      prohibitionImposed := True } := by
  simp [DVASection7_1GPreventionProhibitionPermitted,
    DVASection7_1ProhibitionContextQualifies,
    DVASection7_1ComplainantRespondentIdentityLinked,
    DVASection1ComplainantQualifies,DVASection1DirectComplainantQualifies,
    DVASection1ComplainantPersonIdentity,
    DVASection1DomesticRelationshipEstablished,
    DVASection1DomesticViolenceQualifies,
    DVASection1DomesticViolenceEvidenceForm,
    DVASection1DomesticViolenceEvidenceComplainantIdentity,
    DVASection1DomesticViolenceEvidenceQualifies,
    DVASection1PhysicalAbuseQualifies,s7_1ComplainantEvidence,
    DVASection1CourtQualifies,DVASection1CourtQualifiesForVersion,
    s7_1ProhibitionContext,s7_1ProhibitionCourtFacts]

end DomesticViolenceAct
