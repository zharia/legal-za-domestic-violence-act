import DVAActOnly.Relationships
import DVAActOnly.Weapon
import DVAActOnly.Complainant

namespace DomesticViolenceAct

/-!
# DVA section 18(1): protected prosecutorial decisions

This module represents the DVA's protected offence classes, aggravating
features, authorisation alternatives and identity continuity. Related-person
and weapon classifications use only the DVA's own section 1 definitions;
external NPA appointment/office rules remain opaque. U-096 remains open:
the trailing authorisation proviso may be read broadly or as limited to the
weapon-threat branch. Both readings are exposed without selecting one.
-/

inductive DVASection18OffenceClass
  | contraventionOfSection17_1_a
  | otherOffenceAgainstPersonInDomesticRelationship
  deriving DecidableEq, Repr

structure DVASection18AggravatingFacts where
  grievousBodilyHarmInflictedOnComplainant : Prop
  grievousBodilyHarmInflictedOnRelatedPerson : Option DVASection1RelatedPersonEvidence
  dangerousWoundInflictedOnComplainant : Prop
  dangerousWoundInflictedOnRelatedPerson : Option DVASection1RelatedPersonEvidence
  complainantThreatenedWithWeapon : Prop
  relatedPersonThreatenedWithWeapon : Option DVASection1RelatedPersonEvidence
  weaponThreatEvidence : Option DVASection1WeaponEvidence

def DVASection18AggravatingFactsHasFeature
    (f : DVASection18AggravatingFacts) : Prop :=
  f.grievousBodilyHarmInflictedOnComplainant ∨
  f.grievousBodilyHarmInflictedOnRelatedPerson.isSome ∨
  f.dangerousWoundInflictedOnComplainant ∨
  f.dangerousWoundInflictedOnRelatedPerson.isSome ∨
  f.complainantThreatenedWithWeapon ∨
  f.relatedPersonThreatenedWithWeapon.isSome

def DVASection18RelatedPersonTargetsQualified
    (complainantIdentity : Nat)
    (f : DVASection18AggravatingFacts) : Prop :=
  (∀ evidence,
    f.grievousBodilyHarmInflictedOnRelatedPerson = some evidence →
      evidence.complainantIdentity = complainantIdentity ∧
        DVASection1RelatedPersonEstablished evidence) ∧
  (∀ evidence,
    f.dangerousWoundInflictedOnRelatedPerson = some evidence →
      evidence.complainantIdentity = complainantIdentity ∧
        DVASection1RelatedPersonEstablished evidence) ∧
  (∀ evidence,
    f.relatedPersonThreatenedWithWeapon = some evidence →
      evidence.complainantIdentity = complainantIdentity ∧
        DVASection1RelatedPersonEstablished evidence)

def DVASection18WeaponThreatDefinitionLinked
    (f : DVASection18AggravatingFacts) : Prop :=
  (f.complainantThreatenedWithWeapon ∨
    f.relatedPersonThreatenedWithWeapon.isSome) ↔
    f.weaponThreatEvidence.isSome

def DVASection18WeaponThreatEvidenceQualified
    (f : DVASection18AggravatingFacts) : Prop :=
  ∀ evidence, f.weaponThreatEvidence = some evidence →
    DVASection1WeaponQualifies evidence

structure DVASection18ProtectedProsecutionFacts where
  offenceClass : DVASection18OffenceClass
  complainantIdentity : Nat
  complainantEvidence : DVASection1ComplainantEvidence
  offenceVictimIdentity : Nat
  offenceAgainstPersonInDomesticRelationship : Prop
  aggravating : DVASection18AggravatingFacts

def DVASection18ComplainantIdentityLinked
    (f : DVASection18ProtectedProsecutionFacts) : Prop :=
  DVASection1ComplainantQualifies f.complainantEvidence ∧
    DVASection1ComplainantPersonIdentity f.complainantEvidence =
      f.complainantIdentity

def DVASection18RelationshipParties
    (evidence : DVASection1ComplainantEvidence) : Nat × Nat :=
  match evidence with
  | .direct facts => (facts.personIdentity,facts.respondentIdentity)
  | .childInCare facts =>
      (facts.primaryComplainantFacts.personIdentity,
        facts.primaryComplainantFacts.respondentIdentity)

def DVASection18OffenceVictimIdentityLinked
    (f : DVASection18ProtectedProsecutionFacts) : Prop :=
  let parties := DVASection18RelationshipParties f.complainantEvidence
  f.offenceVictimIdentity = parties.1 ∨ f.offenceVictimIdentity = parties.2

def DVASection18ProtectedProsecutionQualifies
    (f : DVASection18ProtectedProsecutionFacts) : Prop :=
  DVASection18ComplainantIdentityLinked f ∧
    (f.offenceClass = .contraventionOfSection17_1_a ∨
    (f.offenceClass = .otherOffenceAgainstPersonInDomesticRelationship ∧
      f.offenceAgainstPersonInDomesticRelationship ∧
      DVASection18OffenceVictimIdentityLinked f ∧
      DVASection18RelatedPersonTargetsQualified
        f.complainantIdentity f.aggravating ∧
      DVASection18WeaponThreatDefinitionLinked f.aggravating ∧
      DVASection18WeaponThreatEvidenceQualified f.aggravating ∧
      DVASection18AggravatingFactsHasFeature f.aggravating))

inductive DVASection18AuthorisingOffice
  | directorOfPublicProsecutions
  | seniorMemberDesignatedInWritingByDPP
  deriving DecidableEq, Repr

structure DVASection18AuthorisationFacts where
  office : DVASection18AuthorisingOffice
  generalOrSpecificCaseAuthority : Prop
  writtenDesignationByDPP : Prop

def DVASection18AuthorisationValid
    (f : DVASection18AuthorisationFacts) : Prop :=
  f.generalOrSpecificCaseAuthority ∧
    (f.office = .directorOfPublicProsecutions ∨
      (f.office = .seniorMemberDesignatedInWritingByDPP ∧
        f.writtenDesignationByDPP))

inductive DVASection18ProsecutorialAction
  | refuseToInstituteProsecution
  | withdrawCharge
  | continueProsecution
  deriving DecidableEq, Repr

def DVASection18ActionProhibited
    (p : DVASection18ProtectedProsecutionFacts)
    (action : DVASection18ProsecutorialAction) : Prop :=
  DVASection18ProtectedProsecutionQualifies p ∧
    (action = .refuseToInstituteProsecution ∨
      action = .withdrawCharge)

structure DVASection18AuthorisationIdentityLink where
  authorisation : DVASection18AuthorisationFacts
  authorisingPersonIdentity : Nat
  dppIdentity : Nat
  designatedSeniorIdentity : Nat
  designationDPPIdentity : Nat
  designationSeniorIdentity : Nat

def DVASection18AuthorisationIdentityLinkedValid
    (f : DVASection18AuthorisationIdentityLink) : Prop :=
  DVASection18AuthorisationValid f.authorisation ∧
    (match f.authorisation.office with
     | .directorOfPublicProsecutions =>
         f.authorisingPersonIdentity = f.dppIdentity
     | .seniorMemberDesignatedInWritingByDPP =>
         f.authorisingPersonIdentity = f.designatedSeniorIdentity ∧
           f.dppIdentity = f.designationDPPIdentity ∧
           f.designatedSeniorIdentity = f.designationSeniorIdentity)

/-- Broad reading of the trailing authorisation proviso: authorisation is
required for refusal or withdrawal in any protected s 18(1) case. This is
retained as provisional under U-096, not asserted as settled interpretation. -/
def DVASection18DecisionPermittedBroad
    (p : DVASection18ProtectedProsecutionFacts)
    (action : DVASection18ProsecutorialAction)
    (authorisation : Option DVASection18AuthorisationIdentityLink) : Prop :=
  ¬ DVASection18ActionProhibited p action ∨
    ∃ a, authorisation = some a ∧ DVASection18AuthorisationIdentityLinkedValid a

/-- Narrow reading of the trailing proviso: its authorisation gate attaches
only to the weapon-threat aggravator in the other-offence limb. The text and
legal reach remain subject to U-096 review. -/
def DVASection18WeaponThreatBranchQualifies
    (p : DVASection18ProtectedProsecutionFacts) : Prop :=
  DVASection18ComplainantIdentityLinked p ∧
  p.offenceClass = .otherOffenceAgainstPersonInDomesticRelationship ∧
  p.offenceAgainstPersonInDomesticRelationship ∧
  DVASection18OffenceVictimIdentityLinked p ∧
  (p.aggravating.complainantThreatenedWithWeapon ∨
    p.aggravating.relatedPersonThreatenedWithWeapon.isSome) ∧
  DVASection18RelatedPersonTargetsQualified
    p.complainantIdentity p.aggravating ∧
  DVASection18WeaponThreatDefinitionLinked p.aggravating ∧
  DVASection18WeaponThreatEvidenceQualified p.aggravating

def DVASection18DecisionPermittedWeaponThreatOnly
    (p : DVASection18ProtectedProsecutionFacts)
    (action : DVASection18ProsecutorialAction)
    (authorisation : Option DVASection18AuthorisationIdentityLink) : Prop :=
  (¬ (DVASection18WeaponThreatBranchQualifies p ∧
      (action = .refuseToInstituteProsecution ∨
        action = .withdrawCharge))) ∨
    ∃ a, authorisation = some a ∧ DVASection18AuthorisationIdentityLinkedValid a

theorem dva_s18_1_weapon_threat_refusal_requires_identity_linked_authorisation_under_narrow_reading
    (p : DVASection18ProtectedProsecutionFacts)
    (a : Option DVASection18AuthorisationIdentityLink)
    (hWeapon : DVASection18WeaponThreatBranchQualifies p)
    (hPermitted : DVASection18DecisionPermittedWeaponThreatOnly
      p .refuseToInstituteProsecution a) :
    ∃ auth, a = some auth ∧ DVASection18AuthorisationIdentityLinkedValid auth := by
  rcases hPermitted with hNotWeaponBranch | hAuthorised
  · exact False.elim (hNotWeaponBranch ⟨hWeapon,Or.inl rfl⟩)
  · exact hAuthorised

theorem dva_s18_protected_prosecution_requires_DVA_complainant
    (f : DVASection18ProtectedProsecutionFacts)
    (h : DVASection18ProtectedProsecutionQualifies f) :
    DVASection1ComplainantQualifies f.complainantEvidence ∧
      DVASection1ComplainantPersonIdentity f.complainantEvidence =
        f.complainantIdentity :=
  h.1

theorem dva_s18_1_dpp_route_binds_authorising_identity
    (f : DVASection18AuthorisationIdentityLink)
    (h : DVASection18AuthorisationIdentityLinkedValid f)
    (hOffice : f.authorisation.office =
      .directorOfPublicProsecutions) :
    f.authorisingPersonIdentity = f.dppIdentity := by
  simpa [DVASection18AuthorisationIdentityLinkedValid,hOffice] using h.2

theorem dva_s18_1_senior_route_binds_authorising_identity_and_dpp
    (f : DVASection18AuthorisationIdentityLink)
    (h : DVASection18AuthorisationIdentityLinkedValid f)
    (hOffice : f.authorisation.office =
      .seniorMemberDesignatedInWritingByDPP) :
    f.authorisingPersonIdentity = f.designatedSeniorIdentity ∧
      f.dppIdentity = f.designationDPPIdentity ∧
      f.designatedSeniorIdentity = f.designationSeniorIdentity := by
  simpa [DVASection18AuthorisationIdentityLinkedValid,hOffice] using h.2

theorem dva_s18_1_senior_route_requires_written_designation
    (f : DVASection18AuthorisationFacts)
    (h : DVASection18AuthorisationValid f)
    (hOffice : f.office = .seniorMemberDesignatedInWritingByDPP) :
    f.writtenDesignationByDPP := by
  rcases h.2 with hDPP | hSenior
  · simp [hOffice] at hDPP
  · exact hSenior.2

theorem dva_s18_1_protected_refusal_requires_authorisation_under_broad_reading
    (p : DVASection18ProtectedProsecutionFacts)
    (hProtected : DVASection18ProtectedProsecutionQualifies p)
    (a : Option DVASection18AuthorisationIdentityLink)
    (hPermitted : DVASection18DecisionPermittedBroad p
      .refuseToInstituteProsecution a) :
    ∃ auth, a = some auth ∧ DVASection18AuthorisationIdentityLinkedValid auth := by
  rcases hPermitted with hNotProhibited | hAuthorised
  · exact False.elim (hNotProhibited ⟨hProtected,Or.inl rfl⟩)
  · exact hAuthorised

theorem dva_s18_1_continuing_prosecution_not_prohibited
    (p : DVASection18ProtectedProsecutionFacts) :
    ¬ DVASection18ActionProhibited p .continueProsecution := by
  intro h
  rcases h.2 with hRefuse | hWithdraw
  · cases hRefuse
  · cases hWithdraw

private def s18NoAggravators : DVASection18AggravatingFacts :=
  { grievousBodilyHarmInflictedOnComplainant := False
    grievousBodilyHarmInflictedOnRelatedPerson := none
    dangerousWoundInflictedOnComplainant := False
    dangerousWoundInflictedOnRelatedPerson := none
    complainantThreatenedWithWeapon := False
    relatedPersonThreatenedWithWeapon := none
    weaponThreatEvidence := none }

private def s18ComplainantEvidence : DVASection1ComplainantEvidence :=
  .direct {
    personIdentity := 1
    respondentIdentity := 2
    isOrHasBeenSubjectedOrAllegedlySubjectedToAct := True
    domesticRelationshipEvidence := {
      complainantIdentity := 1
      respondentIdentity := 2
      route := .familyConsanguinityAffinityOrAdoption
      marriedUnderLawCustomOrReligion := False
      cohabitedInNatureOfMarriage := False
      parentOrHadParentalResponsibility := False
      familyRelatedByConsanguinityAffinityOrAdoption := True
      engagedDatingCustomaryOrActualOrPerceivedIntimateRelationship := False
      closeRelationshipAssessment := none
      sharedOrFormerlySharedResidence := False }
    domesticViolenceFacts := {
      complainantIdentity := 1
      form := .physicalAbuse
      evidence := .physicalAbuse {
        complainantIdentity := 1
        mechanism := .physicalViolence
        directedAtComplainant := True
        substanceClass := none
        substanceAdministrationWithoutConsent := False } } }

example : DVASection18ProtectedProsecutionQualifies
    { offenceClass := .contraventionOfSection17_1_a
      complainantIdentity := 1
      complainantEvidence := s18ComplainantEvidence
      offenceVictimIdentity := 1

      offenceAgainstPersonInDomesticRelationship := False
      aggravating := s18NoAggravators } := by
  simp [DVASection18ProtectedProsecutionQualifies,
    DVASection18ComplainantIdentityLinked,DVASection18OffenceVictimIdentityLinked,DVASection18RelationshipParties,
    DVASection1ComplainantQualifies,DVASection1DirectComplainantQualifies,
    DVASection1ComplainantPersonIdentity,
    DVASection1DomesticRelationshipEstablished,
    DVASection1DomesticViolenceQualifies,
    DVASection1DomesticViolenceEvidenceForm,
    DVASection1DomesticViolenceEvidenceComplainantIdentity,
    DVASection1DomesticViolenceEvidenceQualifies,
    DVASection1PhysicalAbuseQualifies,s18ComplainantEvidence]

example : ¬ DVASection18ProtectedProsecutionQualifies
    { offenceClass := .otherOffenceAgainstPersonInDomesticRelationship
      complainantIdentity := 1
      complainantEvidence := s18ComplainantEvidence
      offenceVictimIdentity := 1

      offenceAgainstPersonInDomesticRelationship := True
      aggravating := s18NoAggravators } := by
  simp [DVASection18ProtectedProsecutionQualifies,
    DVASection18ComplainantIdentityLinked,DVASection18OffenceVictimIdentityLinked,DVASection18RelationshipParties,
    DVASection1ComplainantQualifies,DVASection1DirectComplainantQualifies,
    DVASection1ComplainantPersonIdentity,
    DVASection1DomesticRelationshipEstablished,
    DVASection1DomesticViolenceQualifies,
    DVASection1DomesticViolenceEvidenceForm,
    DVASection1DomesticViolenceEvidenceComplainantIdentity,
    DVASection1DomesticViolenceEvidenceQualifies,
    DVASection1PhysicalAbuseQualifies,s18ComplainantEvidence,s18NoAggravators,
    DVASection18RelatedPersonTargetsQualified,
    DVASection18WeaponThreatDefinitionLinked,
    DVASection18WeaponThreatEvidenceQualified,
    DVASection18AggravatingFactsHasFeature]

example : DVASection18ProtectedProsecutionQualifies
    { offenceClass := .otherOffenceAgainstPersonInDomesticRelationship
      complainantIdentity := 1
      complainantEvidence := s18ComplainantEvidence
      offenceVictimIdentity := 1

      offenceAgainstPersonInDomesticRelationship := True
      aggravating := { s18NoAggravators with
        grievousBodilyHarmInflictedOnComplainant := True } } := by
  simp [DVASection18ProtectedProsecutionQualifies,
    DVASection18ComplainantIdentityLinked,DVASection18OffenceVictimIdentityLinked,DVASection18RelationshipParties,
    DVASection1ComplainantQualifies,DVASection1DirectComplainantQualifies,
    DVASection1ComplainantPersonIdentity,
    DVASection1DomesticRelationshipEstablished,
    DVASection1DomesticViolenceQualifies,
    DVASection1DomesticViolenceEvidenceForm,
    DVASection1DomesticViolenceEvidenceComplainantIdentity,
    DVASection1DomesticViolenceEvidenceQualifies,
    DVASection1PhysicalAbuseQualifies,s18ComplainantEvidence,s18NoAggravators,
    DVASection18RelatedPersonTargetsQualified,
    DVASection18WeaponThreatDefinitionLinked,
    DVASection18WeaponThreatEvidenceQualified,
    DVASection18AggravatingFactsHasFeature]

example : DVASection18ProtectedProsecutionQualifies
    { offenceClass := .otherOffenceAgainstPersonInDomesticRelationship
      complainantIdentity := 1
      complainantEvidence := s18ComplainantEvidence
      offenceVictimIdentity := 1

      offenceAgainstPersonInDomesticRelationship := True
      aggravating := { s18NoAggravators with
        complainantThreatenedWithWeapon := True
        weaponThreatEvidence := some {
          weaponIdentity := 77
          weaponClass := .otherObject
          likelyToInflictDangerousWoundIfUsedToCommitAssault := True } } } := by
  simp [DVASection18ProtectedProsecutionQualifies,
    DVASection18ComplainantIdentityLinked,DVASection18OffenceVictimIdentityLinked,DVASection18RelationshipParties,
    DVASection1ComplainantQualifies,DVASection1DirectComplainantQualifies,
    DVASection1ComplainantPersonIdentity,
    DVASection1DomesticRelationshipEstablished,
    DVASection1DomesticViolenceQualifies,
    DVASection1DomesticViolenceEvidenceForm,
    DVASection1DomesticViolenceEvidenceComplainantIdentity,
    DVASection1DomesticViolenceEvidenceQualifies,
    DVASection1PhysicalAbuseQualifies,s18ComplainantEvidence,s18NoAggravators,
    DVASection18RelatedPersonTargetsQualified,
    DVASection18WeaponThreatDefinitionLinked,
    DVASection18WeaponThreatEvidenceQualified,
    DVASection18AggravatingFactsHasFeature,
    DVASection1WeaponQualifies]

example : ¬ DVASection18ProtectedProsecutionQualifies
    { offenceClass := .otherOffenceAgainstPersonInDomesticRelationship
      complainantIdentity := 1
      complainantEvidence := s18ComplainantEvidence
      offenceVictimIdentity := 1

      offenceAgainstPersonInDomesticRelationship := True
      aggravating := { s18NoAggravators with
        complainantThreatenedWithWeapon := True
        weaponThreatEvidence := some {
          weaponIdentity := 77
          weaponClass := .otherObject
          likelyToInflictDangerousWoundIfUsedToCommitAssault := False
          likelyToInflictGrievousBodilyHarmIfUsedToCommitAssault := False } } } := by
  simp [DVASection18ProtectedProsecutionQualifies,
    DVASection18ComplainantIdentityLinked,DVASection18OffenceVictimIdentityLinked,DVASection18RelationshipParties,
    DVASection1ComplainantQualifies,DVASection1DirectComplainantQualifies,
    DVASection1ComplainantPersonIdentity,
    DVASection1DomesticRelationshipEstablished,
    DVASection1DomesticViolenceQualifies,
    DVASection1DomesticViolenceEvidenceForm,
    DVASection1DomesticViolenceEvidenceComplainantIdentity,
    DVASection1DomesticViolenceEvidenceQualifies,
    DVASection1PhysicalAbuseQualifies,s18ComplainantEvidence,s18NoAggravators,
    DVASection18RelatedPersonTargetsQualified,
    DVASection18WeaponThreatDefinitionLinked,
    DVASection18WeaponThreatEvidenceQualified,
    DVASection18AggravatingFactsHasFeature,
    DVASection1WeaponQualifies]

example : DVASection18AuthorisationValid
    { office := .seniorMemberDesignatedInWritingByDPP
      generalOrSpecificCaseAuthority := True
      writtenDesignationByDPP := True } := by
  exact ⟨True.intro,Or.inr ⟨rfl,True.intro⟩⟩

example : ¬ DVASection18AuthorisationValid
    { office := .seniorMemberDesignatedInWritingByDPP
      generalOrSpecificCaseAuthority := True
      writtenDesignationByDPP := False } := by
  simp [DVASection18AuthorisationValid]


private def s18Section17ProtectedFixture : DVASection18ProtectedProsecutionFacts :=
  { offenceClass := .contraventionOfSection17_1_a
    complainantIdentity := 1
    complainantEvidence := s18ComplainantEvidence
    offenceVictimIdentity := 1

    offenceAgainstPersonInDomesticRelationship := False
    aggravating := s18NoAggravators }

private def s18WeaponThreatProtectedFixture : DVASection18ProtectedProsecutionFacts :=
  { offenceClass := .otherOffenceAgainstPersonInDomesticRelationship
    complainantIdentity := 1
    complainantEvidence := s18ComplainantEvidence
    offenceVictimIdentity := 1

    offenceAgainstPersonInDomesticRelationship := True
    aggravating := { s18NoAggravators with
      complainantThreatenedWithWeapon := True
      weaponThreatEvidence := some {
        weaponIdentity := 78
        weaponClass := .otherObject
        likelyToInflictGrievousBodilyHarmIfUsedToCommitAssault := True } } }

example : DVASection18ProtectedProsecutionQualifies
    { offenceClass := .otherOffenceAgainstPersonInDomesticRelationship
      complainantIdentity := 1
      complainantEvidence := s18ComplainantEvidence
      offenceVictimIdentity := 1

      offenceAgainstPersonInDomesticRelationship := True
      aggravating := { s18NoAggravators with
        relatedPersonThreatenedWithWeapon := some {
          complainantIdentity := 1
          relatedPersonIdentity := 2
          familyMemberOfComplainant := True
          memberOfComplainantHousehold := False
          closeRelationshipAssessment := none }
        weaponThreatEvidence := some {
          weaponIdentity := 79
          weaponClass := .otherObject
          likelyToInflictDangerousWoundIfUsedToCommitAssault := True } } } := by
  simp [DVASection18ProtectedProsecutionQualifies,
    DVASection18ComplainantIdentityLinked,DVASection18OffenceVictimIdentityLinked,DVASection18RelationshipParties,
    DVASection1ComplainantQualifies,DVASection1DirectComplainantQualifies,
    DVASection1ComplainantPersonIdentity,
    DVASection1DomesticRelationshipEstablished,
    DVASection1DomesticViolenceQualifies,
    DVASection1DomesticViolenceEvidenceForm,
    DVASection1DomesticViolenceEvidenceComplainantIdentity,
    DVASection1DomesticViolenceEvidenceQualifies,
    DVASection1PhysicalAbuseQualifies,s18ComplainantEvidence,
    DVASection18RelatedPersonTargetsQualified,
    DVASection18WeaponThreatDefinitionLinked,
    DVASection18WeaponThreatEvidenceQualified,
    DVASection18AggravatingFactsHasFeature,
    DVASection1RelatedPersonEstablished,
    DVASection1WeaponQualifies,s18NoAggravators]

example : ¬ DVASection18ProtectedProsecutionQualifies
    { offenceClass := .otherOffenceAgainstPersonInDomesticRelationship
      complainantIdentity := 1
      complainantEvidence := s18ComplainantEvidence
      offenceVictimIdentity := 1

      offenceAgainstPersonInDomesticRelationship := True
      aggravating := { s18NoAggravators with
        relatedPersonThreatenedWithWeapon := some {
          complainantIdentity := 9
          relatedPersonIdentity := 2
          familyMemberOfComplainant := True
          memberOfComplainantHousehold := False
          closeRelationshipAssessment := none }
        weaponThreatEvidence := some {
          weaponIdentity := 79
          weaponClass := .otherObject
          likelyToInflictDangerousWoundIfUsedToCommitAssault := True } } } := by
  simp [DVASection18ProtectedProsecutionQualifies,
    DVASection18ComplainantIdentityLinked,DVASection18OffenceVictimIdentityLinked,DVASection18RelationshipParties,
    DVASection1ComplainantQualifies,DVASection1DirectComplainantQualifies,
    DVASection1ComplainantPersonIdentity,
    DVASection1DomesticRelationshipEstablished,
    DVASection1DomesticViolenceQualifies,
    DVASection1DomesticViolenceEvidenceForm,
    DVASection1DomesticViolenceEvidenceComplainantIdentity,
    DVASection1DomesticViolenceEvidenceQualifies,
    DVASection1PhysicalAbuseQualifies,s18ComplainantEvidence,
    DVASection18RelatedPersonTargetsQualified,
    DVASection18WeaponThreatDefinitionLinked,
    DVASection18WeaponThreatEvidenceQualified,
    DVASection18AggravatingFactsHasFeature,
    DVASection1RelatedPersonEstablished,
    DVASection1WeaponQualifies,s18NoAggravators]

/-- U-096 witness: under the broad reading, the s 17(1)(a) protected route
requires authorisation for refusal; under the narrow weapon-threat-only
reading, it does not. The model preserves this unresolved difference. -/
example : ¬ DVASection18DecisionPermittedBroad
    s18Section17ProtectedFixture .refuseToInstituteProsecution none := by
  simp [DVASection18DecisionPermittedBroad,
    DVASection18ActionProhibited,
    DVASection18ProtectedProsecutionQualifies,
    DVASection18ComplainantIdentityLinked,DVASection18OffenceVictimIdentityLinked,DVASection18RelationshipParties,
    DVASection1ComplainantQualifies,DVASection1DirectComplainantQualifies,
    DVASection1ComplainantPersonIdentity,
    DVASection1DomesticRelationshipEstablished,
    DVASection1DomesticViolenceQualifies,
    DVASection1DomesticViolenceEvidenceForm,
    DVASection1DomesticViolenceEvidenceComplainantIdentity,
    DVASection1DomesticViolenceEvidenceQualifies,
    DVASection1PhysicalAbuseQualifies,s18ComplainantEvidence,
    s18Section17ProtectedFixture,s18NoAggravators]

example : DVASection18DecisionPermittedWeaponThreatOnly
    s18Section17ProtectedFixture .refuseToInstituteProsecution none := by
  simp [DVASection18DecisionPermittedWeaponThreatOnly,
    DVASection18WeaponThreatBranchQualifies,
    DVASection18ComplainantIdentityLinked,DVASection18OffenceVictimIdentityLinked,DVASection18RelationshipParties,
    DVASection1ComplainantQualifies,DVASection1DirectComplainantQualifies,
    DVASection1ComplainantPersonIdentity,
    DVASection1DomesticRelationshipEstablished,
    DVASection1DomesticViolenceQualifies,
    DVASection1DomesticViolenceEvidenceForm,
    DVASection1DomesticViolenceEvidenceComplainantIdentity,
    DVASection1DomesticViolenceEvidenceQualifies,
    DVASection1PhysicalAbuseQualifies,s18ComplainantEvidence,
    s18Section17ProtectedFixture,s18NoAggravators]

example : ¬ DVASection18DecisionPermittedBroad
    s18WeaponThreatProtectedFixture .refuseToInstituteProsecution none := by
  simp [DVASection18DecisionPermittedBroad,
    DVASection18ActionProhibited,
    DVASection18ProtectedProsecutionQualifies,
    DVASection18ComplainantIdentityLinked,DVASection18OffenceVictimIdentityLinked,DVASection18RelationshipParties,
    DVASection1ComplainantQualifies,DVASection1DirectComplainantQualifies,
    DVASection1ComplainantPersonIdentity,
    DVASection1DomesticRelationshipEstablished,
    DVASection1DomesticViolenceQualifies,
    DVASection1DomesticViolenceEvidenceForm,
    DVASection1DomesticViolenceEvidenceComplainantIdentity,
    DVASection1DomesticViolenceEvidenceQualifies,
    DVASection1PhysicalAbuseQualifies,s18ComplainantEvidence,
    s18WeaponThreatProtectedFixture,s18NoAggravators,
    DVASection18RelatedPersonTargetsQualified,
    DVASection18WeaponThreatDefinitionLinked,
    DVASection18WeaponThreatEvidenceQualified,
    DVASection18AggravatingFactsHasFeature,
    DVASection1WeaponQualifies]

private def s18DppAuthorisationFixture : DVASection18AuthorisationFacts :=
  { office := .directorOfPublicProsecutions
    generalOrSpecificCaseAuthority := True
    writtenDesignationByDPP := False }

private def s18DppAuthorisationIdentityFixture :
    DVASection18AuthorisationIdentityLink :=
  { authorisation := s18DppAuthorisationFixture
    authorisingPersonIdentity := 3
    dppIdentity := 3
    designatedSeniorIdentity := 0
    designationDPPIdentity := 0
    designationSeniorIdentity := 0 }

private def s18DppAuthorisationIdentityMismatchFixture :
    DVASection18AuthorisationIdentityLink :=
  { s18DppAuthorisationIdentityFixture with dppIdentity := 4 }

private def s18SeniorMemberAuthorisationFixture : DVASection18AuthorisationFacts :=
  { office := .seniorMemberDesignatedInWritingByDPP
    generalOrSpecificCaseAuthority := True
    writtenDesignationByDPP := True }

private def s18SeniorMemberAuthorisationIdentityFixture :
    DVASection18AuthorisationIdentityLink :=
  { authorisation := s18SeniorMemberAuthorisationFixture
    authorisingPersonIdentity := 5
    dppIdentity := 3
    designatedSeniorIdentity := 5
    designationDPPIdentity := 3
    designationSeniorIdentity := 5 }

private def s18SeniorMemberAuthorisationIdentityMismatchFixture :
    DVASection18AuthorisationIdentityLink :=
  { s18SeniorMemberAuthorisationIdentityFixture with designationSeniorIdentity := 6 }

example : DVASection18DecisionPermittedWeaponThreatOnly
    s18WeaponThreatProtectedFixture .refuseToInstituteProsecution
    (some s18DppAuthorisationIdentityFixture) := by
  simp [DVASection18DecisionPermittedWeaponThreatOnly,
    DVASection18WeaponThreatBranchQualifies,
    DVASection18ComplainantIdentityLinked,DVASection18OffenceVictimIdentityLinked,DVASection18RelationshipParties,
    DVASection1ComplainantQualifies,DVASection1DirectComplainantQualifies,
    DVASection1ComplainantPersonIdentity,
    DVASection1DomesticRelationshipEstablished,
    DVASection1DomesticViolenceQualifies,
    DVASection1DomesticViolenceEvidenceForm,
    DVASection1DomesticViolenceEvidenceComplainantIdentity,
    DVASection1DomesticViolenceEvidenceQualifies,
    DVASection1PhysicalAbuseQualifies,s18ComplainantEvidence,
    s18WeaponThreatProtectedFixture,s18NoAggravators,
    DVASection18RelatedPersonTargetsQualified,
    DVASection18WeaponThreatDefinitionLinked,
    DVASection18WeaponThreatEvidenceQualified,
    DVASection1WeaponQualifies,
    DVASection18AuthorisationIdentityLinkedValid,
    DVASection18AuthorisationValid,
    s18DppAuthorisationFixture,s18DppAuthorisationIdentityFixture]

example : DVASection18DecisionPermittedWeaponThreatOnly
    s18WeaponThreatProtectedFixture .refuseToInstituteProsecution
    (some s18SeniorMemberAuthorisationIdentityFixture) := by
  simp [DVASection18DecisionPermittedWeaponThreatOnly,
    DVASection18WeaponThreatBranchQualifies,
    DVASection18ComplainantIdentityLinked,DVASection18OffenceVictimIdentityLinked,DVASection18RelationshipParties,
    DVASection1ComplainantQualifies,DVASection1DirectComplainantQualifies,
    DVASection1ComplainantPersonIdentity,
    DVASection1DomesticRelationshipEstablished,
    DVASection1DomesticViolenceQualifies,
    DVASection1DomesticViolenceEvidenceForm,
    DVASection1DomesticViolenceEvidenceComplainantIdentity,
    DVASection1DomesticViolenceEvidenceQualifies,
    DVASection1PhysicalAbuseQualifies,s18ComplainantEvidence,
    s18WeaponThreatProtectedFixture,s18NoAggravators,
    DVASection18RelatedPersonTargetsQualified,
    DVASection18WeaponThreatDefinitionLinked,
    DVASection18WeaponThreatEvidenceQualified,
    DVASection1WeaponQualifies,
    DVASection18AuthorisationIdentityLinkedValid,
    DVASection18AuthorisationValid,
    s18SeniorMemberAuthorisationFixture,s18SeniorMemberAuthorisationIdentityFixture]

example : ¬ DVASection18DecisionPermittedWeaponThreatOnly
    s18WeaponThreatProtectedFixture .refuseToInstituteProsecution
    (some s18SeniorMemberAuthorisationIdentityMismatchFixture) := by
  simp [DVASection18DecisionPermittedWeaponThreatOnly,
    DVASection18WeaponThreatBranchQualifies,
    DVASection18ComplainantIdentityLinked,DVASection18OffenceVictimIdentityLinked,DVASection18RelationshipParties,
    DVASection1ComplainantQualifies,DVASection1DirectComplainantQualifies,
    DVASection1ComplainantPersonIdentity,
    DVASection1DomesticRelationshipEstablished,
    DVASection1DomesticViolenceQualifies,
    DVASection1DomesticViolenceEvidenceForm,
    DVASection1DomesticViolenceEvidenceComplainantIdentity,
    DVASection1DomesticViolenceEvidenceQualifies,
    DVASection1PhysicalAbuseQualifies,s18ComplainantEvidence,
    s18WeaponThreatProtectedFixture,s18NoAggravators,
    DVASection18RelatedPersonTargetsQualified,
    DVASection18WeaponThreatDefinitionLinked,
    DVASection18WeaponThreatEvidenceQualified,
    DVASection1WeaponQualifies,
    DVASection18AuthorisationIdentityLinkedValid,
    DVASection18AuthorisationValid,
    s18SeniorMemberAuthorisationFixture,s18SeniorMemberAuthorisationIdentityFixture,
    s18SeniorMemberAuthorisationIdentityMismatchFixture]

example : ¬ DVASection18DecisionPermittedWeaponThreatOnly
    s18WeaponThreatProtectedFixture .refuseToInstituteProsecution
    (some s18DppAuthorisationIdentityMismatchFixture) := by
  simp [DVASection18DecisionPermittedWeaponThreatOnly,
    DVASection18WeaponThreatBranchQualifies,
    DVASection18ComplainantIdentityLinked,DVASection18OffenceVictimIdentityLinked,DVASection18RelationshipParties,
    DVASection1ComplainantQualifies,DVASection1DirectComplainantQualifies,
    DVASection1ComplainantPersonIdentity,
    DVASection1DomesticRelationshipEstablished,
    DVASection1DomesticViolenceQualifies,
    DVASection1DomesticViolenceEvidenceForm,
    DVASection1DomesticViolenceEvidenceComplainantIdentity,
    DVASection1DomesticViolenceEvidenceQualifies,
    DVASection1PhysicalAbuseQualifies,s18ComplainantEvidence,
    s18WeaponThreatProtectedFixture,s18NoAggravators,
    DVASection18RelatedPersonTargetsQualified,
    DVASection18WeaponThreatDefinitionLinked,
    DVASection18WeaponThreatEvidenceQualified,
    DVASection1WeaponQualifies,
    DVASection18AuthorisationIdentityLinkedValid,
    DVASection18AuthorisationValid,
    s18DppAuthorisationFixture,s18DppAuthorisationIdentityFixture,
    s18DppAuthorisationIdentityMismatchFixture]

example : ¬ DVASection18DecisionPermittedWeaponThreatOnly
    s18WeaponThreatProtectedFixture .refuseToInstituteProsecution none := by
  simp [DVASection18DecisionPermittedWeaponThreatOnly,
    DVASection18WeaponThreatBranchQualifies,
    DVASection18ComplainantIdentityLinked,DVASection18OffenceVictimIdentityLinked,DVASection18RelationshipParties,
    DVASection1ComplainantQualifies,DVASection1DirectComplainantQualifies,
    DVASection1ComplainantPersonIdentity,
    DVASection1DomesticRelationshipEstablished,
    DVASection1DomesticViolenceQualifies,
    DVASection1DomesticViolenceEvidenceForm,
    DVASection1DomesticViolenceEvidenceComplainantIdentity,
    DVASection1DomesticViolenceEvidenceQualifies,
    DVASection1PhysicalAbuseQualifies,s18ComplainantEvidence,
    s18WeaponThreatProtectedFixture,s18NoAggravators,
    DVASection18RelatedPersonTargetsQualified,
    DVASection18WeaponThreatDefinitionLinked,
    DVASection18WeaponThreatEvidenceQualified,
    DVASection1WeaponQualifies]

example : DVASection18AuthorisationIdentityLinkedValid
    { authorisation := {
        office := .directorOfPublicProsecutions
        generalOrSpecificCaseAuthority := True
        writtenDesignationByDPP := False }
      authorisingPersonIdentity := 3
      dppIdentity := 3
      designatedSeniorIdentity := 0
      designationDPPIdentity := 0
      designationSeniorIdentity := 0 } := by
  simp [DVASection18AuthorisationIdentityLinkedValid,
    DVASection18AuthorisationValid]

example : ¬ DVASection18AuthorisationIdentityLinkedValid
    { authorisation := {
        office := .directorOfPublicProsecutions
        generalOrSpecificCaseAuthority := True
        writtenDesignationByDPP := False }
      authorisingPersonIdentity := 3
      dppIdentity := 4
      designatedSeniorIdentity := 0
      designationDPPIdentity := 0
      designationSeniorIdentity := 0 } := by
  simp [DVASection18AuthorisationIdentityLinkedValid,
    DVASection18AuthorisationValid]


example : DVASection18AuthorisationIdentityLinkedValid
    { authorisation := {
        office := .seniorMemberDesignatedInWritingByDPP
        generalOrSpecificCaseAuthority := True
        writtenDesignationByDPP := True }
      authorisingPersonIdentity := 8
      dppIdentity := 3
      designatedSeniorIdentity := 8
      designationDPPIdentity := 3
      designationSeniorIdentity := 8 } := by
  simp [DVASection18AuthorisationIdentityLinkedValid,
    DVASection18AuthorisationValid]

example : ¬ DVASection18AuthorisationIdentityLinkedValid
    { authorisation := {
        office := .seniorMemberDesignatedInWritingByDPP
        generalOrSpecificCaseAuthority := True
        writtenDesignationByDPP := True }
      authorisingPersonIdentity := 8
      dppIdentity := 3
      designatedSeniorIdentity := 8
      designationDPPIdentity := 3
      designationSeniorIdentity := 9 } := by
  simp [DVASection18AuthorisationIdentityLinkedValid,
    DVASection18AuthorisationValid]

example : ¬ DVASection18AuthorisationIdentityLinkedValid
    { authorisation := {
        office := .seniorMemberDesignatedInWritingByDPP
        generalOrSpecificCaseAuthority := True
        writtenDesignationByDPP := True }
      authorisingPersonIdentity := 8
      dppIdentity := 3
      designatedSeniorIdentity := 8
      designationDPPIdentity := 4
      designationSeniorIdentity := 8 } := by
  simp [DVASection18AuthorisationIdentityLinkedValid,
    DVASection18AuthorisationValid]

example : DVASection18DecisionPermittedBroad
    s18Section17ProtectedFixture .refuseToInstituteProsecution
    (some s18DppAuthorisationIdentityFixture) := by
  simp [DVASection18DecisionPermittedBroad,
    DVASection18ActionProhibited,
    DVASection18ProtectedProsecutionQualifies,
    DVASection18ComplainantIdentityLinked,DVASection18OffenceVictimIdentityLinked,DVASection18RelationshipParties,
    DVASection1ComplainantQualifies,DVASection1DirectComplainantQualifies,
    DVASection1ComplainantPersonIdentity,
    DVASection1DomesticRelationshipEstablished,
    DVASection1DomesticViolenceQualifies,
    DVASection1DomesticViolenceEvidenceForm,
    DVASection1DomesticViolenceEvidenceComplainantIdentity,
    DVASection1DomesticViolenceEvidenceQualifies,
    DVASection1PhysicalAbuseQualifies,s18ComplainantEvidence,
    s18Section17ProtectedFixture,s18NoAggravators,
    DVASection18AuthorisationValid,DVASection18AuthorisationIdentityLinkedValid,
    s18DppAuthorisationFixture,s18DppAuthorisationIdentityFixture]

example : ¬ DVASection18DecisionPermittedBroad
    s18Section17ProtectedFixture .refuseToInstituteProsecution
    (some s18DppAuthorisationIdentityMismatchFixture) := by
  simp [DVASection18DecisionPermittedBroad,
    DVASection18ActionProhibited,
    DVASection18ProtectedProsecutionQualifies,
    DVASection18ComplainantIdentityLinked,DVASection18OffenceVictimIdentityLinked,DVASection18RelationshipParties,
    DVASection1ComplainantQualifies,DVASection1DirectComplainantQualifies,
    DVASection1ComplainantPersonIdentity,
    DVASection1DomesticRelationshipEstablished,
    DVASection1DomesticViolenceQualifies,
    DVASection1DomesticViolenceEvidenceForm,
    DVASection1DomesticViolenceEvidenceComplainantIdentity,
    DVASection1DomesticViolenceEvidenceQualifies,
    DVASection1PhysicalAbuseQualifies,s18ComplainantEvidence,
    s18Section17ProtectedFixture,s18NoAggravators,
    DVASection18AuthorisationValid,DVASection18AuthorisationIdentityLinkedValid,
    s18DppAuthorisationFixture,s18DppAuthorisationIdentityFixture,
    s18DppAuthorisationIdentityMismatchFixture]

example : ¬ DVASection18ProtectedProsecutionQualifies
    { s18Section17ProtectedFixture with complainantIdentity := 9 } := by
  simp [DVASection18ProtectedProsecutionQualifies,
    DVASection18ComplainantIdentityLinked,DVASection18OffenceVictimIdentityLinked,DVASection18RelationshipParties,
    DVASection1ComplainantQualifies,DVASection1DirectComplainantQualifies,
    DVASection1ComplainantPersonIdentity,
    DVASection1DomesticRelationshipEstablished,
    DVASection1DomesticViolenceQualifies,
    DVASection1DomesticViolenceEvidenceForm,
    DVASection1DomesticViolenceEvidenceComplainantIdentity,
    DVASection1DomesticViolenceEvidenceQualifies,
    DVASection1PhysicalAbuseQualifies,
    s18Section17ProtectedFixture,s18ComplainantEvidence]

private def s18ChildInCareComplainantEvidence : DVASection1ComplainantEvidence :=
  .childInCare {
    childIdentity := 3
    childAgeInYears := 12
    primaryComplainantFacts := {
      personIdentity := 1
      respondentIdentity := 2
      isOrHasBeenSubjectedOrAllegedlySubjectedToAct := True
      domesticRelationshipEvidence := {
        complainantIdentity := 1
        respondentIdentity := 2
        route := .familyConsanguinityAffinityOrAdoption
        marriedUnderLawCustomOrReligion := False
        cohabitedInNatureOfMarriage := False
        parentOrHadParentalResponsibility := False
        familyRelatedByConsanguinityAffinityOrAdoption := True
        engagedDatingCustomaryOrActualOrPerceivedIntimateRelationship := False
        closeRelationshipAssessment := none
        sharedOrFormerlySharedResidence := False }
      domesticViolenceFacts := {
        complainantIdentity := 1
        form := .physicalAbuse
        evidence := .physicalAbuse {
          complainantIdentity := 1
          mechanism := .physicalViolence
          directedAtComplainant := True
          substanceClass := none
          substanceAdministrationWithoutConsent := False } } }
    childInCareOfPrimaryComplainant := True }

example : DVASection18ProtectedProsecutionQualifies
    { offenceClass := .otherOffenceAgainstPersonInDomesticRelationship
      complainantIdentity := 3
      complainantEvidence := s18ChildInCareComplainantEvidence
      offenceVictimIdentity := 1
      offenceAgainstPersonInDomesticRelationship := True
      aggravating := { s18NoAggravators with
        grievousBodilyHarmInflictedOnComplainant := True } } := by
  simp [DVASection18ProtectedProsecutionQualifies,
    DVASection18ComplainantIdentityLinked,DVASection18OffenceVictimIdentityLinked,
    DVASection18RelationshipParties,DVASection1ComplainantQualifies,
    DVASection1DirectComplainantQualifies,DVASection1ComplainantPersonIdentity,
    DVASection1Child,DVASection1DomesticRelationshipEstablished,
    DVASection1DomesticViolenceQualifies,DVASection1DomesticViolenceEvidenceForm,
    DVASection1DomesticViolenceEvidenceComplainantIdentity,
    DVASection1DomesticViolenceEvidenceQualifies,DVASection1PhysicalAbuseQualifies,
    DVASection18RelatedPersonTargetsQualified,DVASection18WeaponThreatDefinitionLinked,
    DVASection18WeaponThreatEvidenceQualified,DVASection18AggravatingFactsHasFeature,
    s18ChildInCareComplainantEvidence,s18NoAggravators]

example : DVASection18ProtectedProsecutionQualifies
    { s18WeaponThreatProtectedFixture with offenceVictimIdentity := 2 } := by
  simp [DVASection18ProtectedProsecutionQualifies,
    DVASection18ComplainantIdentityLinked,DVASection18OffenceVictimIdentityLinked,
    DVASection18RelationshipParties,DVASection1ComplainantQualifies,
    DVASection1DirectComplainantQualifies,DVASection1ComplainantPersonIdentity,
    DVASection1DomesticRelationshipEstablished,DVASection1DomesticViolenceQualifies,
    DVASection1DomesticViolenceEvidenceForm,DVASection1DomesticViolenceEvidenceComplainantIdentity,
    DVASection1DomesticViolenceEvidenceQualifies,DVASection1PhysicalAbuseQualifies,
    DVASection18RelatedPersonTargetsQualified,DVASection18WeaponThreatDefinitionLinked,
    DVASection18WeaponThreatEvidenceQualified,DVASection18AggravatingFactsHasFeature,
    DVASection1WeaponQualifies,s18WeaponThreatProtectedFixture,s18ComplainantEvidence,
    s18NoAggravators]

example : ¬ DVASection18ProtectedProsecutionQualifies
    { s18WeaponThreatProtectedFixture with offenceVictimIdentity := 99 } := by
  simp [DVASection18ProtectedProsecutionQualifies,
    DVASection18ComplainantIdentityLinked,DVASection18OffenceVictimIdentityLinked,
    DVASection18RelationshipParties,DVASection1ComplainantQualifies,
    DVASection1DirectComplainantQualifies,DVASection1ComplainantPersonIdentity,
    DVASection1DomesticRelationshipEstablished,DVASection1DomesticViolenceQualifies,
    DVASection1DomesticViolenceEvidenceForm,DVASection1DomesticViolenceEvidenceComplainantIdentity,
    DVASection1DomesticViolenceEvidenceQualifies,DVASection1PhysicalAbuseQualifies,
    DVASection18RelatedPersonTargetsQualified,DVASection18WeaponThreatDefinitionLinked,
    DVASection18WeaponThreatEvidenceQualified,DVASection18AggravatingFactsHasFeature,
    DVASection1WeaponQualifies,s18WeaponThreatProtectedFixture,s18ComplainantEvidence,
    s18NoAggravators]

end DomesticViolenceAct
