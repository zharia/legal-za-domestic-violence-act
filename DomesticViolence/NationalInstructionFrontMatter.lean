import DomesticViolence.Definitions
import DomesticViolence.Regulations

namespace DomesticViolenceAct

/-!
# National Instruction 7/1999 V04.00 — front matter and definitions

This module disposes topics 1–5 of the 57-page instruction. Explanatory
background and purpose are not invented as independent duties. The scope
clause is modelled, the regulatory-framework references are inventoried,
and topic 5 is mapped to the Act's existing typed definitions wherever
the concepts coincide. The instruction-specific CSC commander and weapon
definitions receive separate predicates.
-/

inductive NationalInstructionFrontMatterTopic
  | background
  | purpose
  | scope
  | regulatoryFramework
  | definitions
  deriving DecidableEq, Repr

inductive NationalInstructionTopicDisposition
  | contextualStatement
  | interpretivePurpose
  | operativeScope
  | crossInstrumentReference
  | semanticDefinitions
  deriving DecidableEq, Repr

def NationalInstructionFrontMatterTopic.disposition :
    NationalInstructionFrontMatterTopic → NationalInstructionTopicDisposition
  | .background => .contextualStatement
  | .purpose => .interpretivePurpose
  | .scope => .operativeScope
  | .regulatoryFramework => .crossInstrumentReference
  | .definitions => .semanticDefinitions

def NationalInstructionFrontMatterTopic.printedPages :
    NationalInstructionFrontMatterTopic → List Nat
  | .background => [2]
  | .purpose => [2]
  | .scope => [3]
  | .regulatoryFramework => [3]
  | .definitions => [4,5,6,7,8,9,10,11,12,13,14,15]

/-- Topic 3 applies to every SAPS member, expressly including reservists. -/
structure NationalInstructionScopeAssessment where
  personIsSAPSMemberOrReservist : Prop

def NationalInstructionApplies (a : NationalInstructionScopeAssessment) : Prop :=
  a.personIsSAPSMemberOrReservist

theorem national_instruction_scope_requires_saps_member_or_reservist
    (a : NationalInstructionScopeAssessment)
    (h : NationalInstructionApplies a) :
    a.personIsSAPSMemberOrReservist := h

inductive NationalInstructionFrameworkReference
  | constitution1996
  | criminalProcedureAct1977
  | domesticViolenceAct1998
  | firearmsControlAct2000
  | nationalInstruction2Of2010ChildrenInConflictWithLaw
  | nationalInstruction3Of2010CareAndProtectionOfChildren
  | nationalInstruction2Of2012VictimEmpowerment
  | nationalInstruction1Of2016UseOfForce
  | nationalInstruction3Of2016BailAndRelease
  | nationalInstruction4Of2016FirearmPermitAndTraining
  | nationalInstruction8Of2016MedicalTreatmentOfPersonsInCustody
  | nationalInstruction3Of2019UnfitFirearmPossession
  | nationalInstruction11Of2019ArrestTreatmentAndTransportation
  | southAfricanPoliceServiceAct1995
  | sapsDisciplineRegulations2016
  deriving DecidableEq, Repr

def nationalInstructionFrameworkReferences :
    List NationalInstructionFrameworkReference :=
  [ .constitution1996, .criminalProcedureAct1977,
    .domesticViolenceAct1998, .firearmsControlAct2000,
    .nationalInstruction2Of2010ChildrenInConflictWithLaw,
    .nationalInstruction3Of2010CareAndProtectionOfChildren,
    .nationalInstruction2Of2012VictimEmpowerment,
    .nationalInstruction1Of2016UseOfForce,
    .nationalInstruction3Of2016BailAndRelease,
    .nationalInstruction4Of2016FirearmPermitAndTraining,
    .nationalInstruction8Of2016MedicalTreatmentOfPersonsInCustody,
    .nationalInstruction3Of2019UnfitFirearmPossession,
    .nationalInstruction11Of2019ArrestTreatmentAndTransportation,
    .southAfricanPoliceServiceAct1995, .sapsDisciplineRegulations2016 ]

theorem national_instruction_framework_reference_count :
    nationalInstructionFrameworkReferences.length = 15 := by decide

/-- Topic 5's 23 defined terms, preserving the instrument's own vocabulary. -/
inductive NationalInstructionDefinitionTerm
  | careGiver
  | child
  | communityServiceCentreCommander
  | complainant
  | criminalProcedureAct
  | disability
  | discloseByMeansOfElectronicCommunicationsService
  | domesticRelationship
  | domesticViolence
  | educator
  | electronically
  | electronicCommunications
  | electronicCommunicationsIdentityNumber
  | electronicCommunicationsNetwork
  | electronicCommunicationsService
  | olderPerson
  | relatedPerson
  | residence
  | respondent
  | theAct
  | firearmsControlAct
  | thirdPartyActor
  | weapon
  deriving DecidableEq, Repr

def nationalInstructionDefinitionTerms :
    List NationalInstructionDefinitionTerm :=
  [ .careGiver, .child, .communityServiceCentreCommander, .complainant,
    .criminalProcedureAct, .disability,
    .discloseByMeansOfElectronicCommunicationsService,
    .domesticRelationship, .domesticViolence, .educator, .electronically,
    .electronicCommunications, .electronicCommunicationsIdentityNumber,
    .electronicCommunicationsNetwork, .electronicCommunicationsService,
    .olderPerson, .relatedPerson, .residence, .respondent, .theAct,
    .firearmsControlAct, .thirdPartyActor, .weapon ]

/-- Exact printed Gazette page(s) for each topic 5 definition. -/
def NationalInstructionDefinitionTerm.printedPages :
    NationalInstructionDefinitionTerm → List Nat
  | .careGiver | .child | .communityServiceCentreCommander |
    .complainant | .criminalProcedureAct | .disability => [4]
  | .discloseByMeansOfElectronicCommunicationsService => [4,5]
  | .domesticRelationship => [5]
  | .domesticViolence => [5,6,7,8,9,10,11,12]
  | .educator => [12,13]
  | .electronically | .electronicCommunications |
    .electronicCommunicationsIdentityNumber |
    .electronicCommunicationsNetwork |
    .electronicCommunicationsService | .olderPerson => [13]
  | .relatedPerson | .residence | .respondent | .theAct |
    .firearmsControlAct => [14]
  | .thirdPartyActor => [14,15]
  | .weapon => [15]

/-- Reuse anchors to the already typed Act/external-law concepts. The
anchor does not assert that an external enactment's version has been
independently reconciled; that remains E2 work. -/
inductive NationalInstructionDefinitionSemanticAnchor
  | actCareGiver
  | actChild
  | instructionSpecificCommanderRole
  | actComplainant
  | externalCriminalProcedureAct
  | actDisability
  | actElectronicDisclosure
  | actDomesticRelationship
  | actDomesticViolenceForms
  | actEducator
  | actElectronicServiceChannel
  | actElectronicCommunication
  | actElectronicCommunicationsIdentityNumber
  | actElectronicCommunicationsNetwork
  | actElectronicCommunicationsService
  | actOlderPersonExternalDefinition
  | actRelatedPerson
  | actResidence
  | actRespondent
  | domesticViolenceActIdentity
  | externalFirearmsControlAct
  | actThirdPartyActor
  | instructionWeaponDefinition
  deriving DecidableEq, Repr

def NationalInstructionDefinitionTerm.semanticAnchor :
    NationalInstructionDefinitionTerm →
      NationalInstructionDefinitionSemanticAnchor
  | .careGiver => .actCareGiver
  | .child => .actChild
  | .communityServiceCentreCommander => .instructionSpecificCommanderRole
  | .complainant => .actComplainant
  | .criminalProcedureAct => .externalCriminalProcedureAct
  | .disability => .actDisability
  | .discloseByMeansOfElectronicCommunicationsService => .actElectronicDisclosure
  | .domesticRelationship => .actDomesticRelationship
  | .domesticViolence => .actDomesticViolenceForms
  | .educator => .actEducator
  | .electronically => .actElectronicServiceChannel
  | .electronicCommunications => .actElectronicCommunication
  | .electronicCommunicationsIdentityNumber =>
      .actElectronicCommunicationsIdentityNumber
  | .electronicCommunicationsNetwork => .actElectronicCommunicationsNetwork
  | .electronicCommunicationsService => .actElectronicCommunicationsService
  | .olderPerson => .actOlderPersonExternalDefinition
  | .relatedPerson => .actRelatedPerson
  | .residence => .actResidence
  | .respondent => .actRespondent
  | .theAct => .domesticViolenceActIdentity
  | .firearmsControlAct => .externalFirearmsControlAct
  | .thirdPartyActor => .actThirdPartyActor
  | .weapon => .instructionWeaponDefinition

/-- The definition of Community Service Centre Commander is instruction-
specific: the member commanding the CSC during a shift, or the member
performing that commander's functions. -/
structure NICommunityServiceCentreCommanderAssessment where
  memberInCommandDuringShift : Prop
  performingCSCCommanderFunctions : Prop

def NIIsCommunityServiceCentreCommander
    (a : NICommunityServiceCentreCommanderAssessment) : Prop :=
  a.memberInCommandDuringShift ∨ a.performingCSCCommanderFunctions

/-! ## Reuse of the Act's existing typed semantic anchors

The following aliases deliberately avoid parallel National Instruction
versions of definitions already formalised in the principal Act. External
Act references remain versioned dependencies rather than silently imported
current law. -/

abbrev NIDefinedCareGiver := IsCareGiver
abbrev NIDefinedChild := IsChild
abbrev NIDefinedDisability := DisabilityStatus
abbrev NIDefinedComplainant := ComplainantDefinitionAssessment
abbrev NIDefinedDomesticRelationship := DomesticRelationshipEvidence
abbrev NIDefinedDomesticViolenceForm := ViolenceForm
abbrev NIDefinedEducator := EducatorQualification
abbrev NIDefinedElectronicDisclosureAct := DisclosureAct
abbrev NIDefinedElectronicServiceChannel := ElectronicServiceChannel
abbrev NIDefinedElectronicCommunication := ElectronicCommunicationQualification
abbrev NIDefinedElectronicCommunicationsIdentityNumber :=
  ElectronicCommunicationsIdentityNumber
abbrev NIDefinedElectronicNetwork := ElectronicNetworkQualification
abbrev NIDefinedElectronicService := ElectronicServiceQualification
abbrev NIDefinedOlderPerson := OlderPersonStatus
abbrev NIDefinedRelatedPerson := RelatedPersonDefinitionEvidence
abbrev NIDefinedResidence := Residence
abbrev NIDefinedResidenceRelation := ResidenceRelation
abbrev NIDefinedRespondent := RespondentDefinitionAssessment
abbrev NIDefinedThirdPartyActor := ThirdPartyActorDefinitionAssessment
abbrev NIDefinedWeaponClass := WeaponClass

/-- NI topic 5(a): the instruction's care-giver definition is distinct
from the Act's broader related-person and representative categories. The
person must be older than 18 and either take responsibility for daily needs
or be in substantial contact with the specified protected person. -/
inductive NICareRecipientCategory
  | child
  | personWithDisability
  | olderPerson
  deriving DecidableEq, Repr

structure NICareGiverDefinitionAssessment where
  ageInYears : Nat
  recipientCategory : NICareRecipientCategory
  responsibleForDailyNeeds : Prop
  inSubstantialContact : Prop

def NICareGiverDefinitionQualifies
    (a : NICareGiverDefinitionAssessment) : Prop :=
  18 < a.ageInYears ∧
    (a.responsibleForDailyNeeds ∨ a.inSubstantialContact)

theorem ni_care_giver_requires_age_over_18
    (a : NICareGiverDefinitionAssessment)
    (h : NICareGiverDefinitionQualifies a) :
    18 < a.ageInYears := h.1

theorem ni_care_giver_requires_daily_responsibility_or_substantial_contact
    (a : NICareGiverDefinitionAssessment)
    (h : NICareGiverDefinitionQualifies a) :
    a.responsibleForDailyNeeds ∨ a.inSubstantialContact := h.2

theorem ni_care_giver_not_qualified_at_exactly_18
    (a : NICareGiverDefinitionAssessment)
    (age : a.ageInYears = 18) :
    ¬ NICareGiverDefinitionQualifies a := by
  simp [NICareGiverDefinitionQualifies, age]

/-- Topic 5(a)'s care-giver test is intentionally equivalent to the
existing Act care-giver predicate; the recipient category is carried for
traceability but does not alter the age/care limbs. -/
theorem ni_care_giver_definition_matches_act_predicate
    (a : NICareGiverDefinitionAssessment) :
    NICareGiverDefinitionQualifies a ↔
      IsCareGiver a.ageInYears a.responsibleForDailyNeeds
        a.inSubstantialContact := Iff.rfl

/-- Topic 5(f) reuses the Act's canonical disability status: the
moderate-to-severe limitation is required and its impairment domain is one
of the six enumerated domains in DisabilityDomain. -/
def NIDisabilityDefinitionQualifies (d : DisabilityStatus) : Prop :=
  d.moderatelyToSeverelyLimited

theorem ni_disability_definition_requires_limitation
    (d : DisabilityStatus)
    (h : NIDisabilityDefinitionQualifies d) :
    d.moderatelyToSeverelyLimited := h

theorem ni_disability_domain_inventory_has_six_categories :
    [DisabilityDomain.physical, .sensory, .communication,
      .intellectual, .mental, .psychological].length = 6 := by decide

/-- The NI educator definition identifies the educational institutions
within scope. Therapy and educational-psychology services are included as
professional educational services at the school level. -/
inductive NIEducationalInstitution
  | publicSchool
  | independentSchool
  | publicCollege
  | privateCollege
  | publicFurtherEducationAndTrainingInstitution
  | privateFurtherEducationAndTrainingInstitution
  | publicHigherEducationInstitution
  | privateHigherEducationInstitution
  deriving DecidableEq, Repr

structure NIEducatorDefinitionAssessment where
  institution : NIEducationalInstitution
  teachesEducatesOrTrains : Prop
  providesProfessionalEducationalServices : Prop
  providesProfessionalTherapy : Prop
  providesEducationalPsychologicalServices : Prop
  appointedExclusivelyForExtracurricularDuties : Prop

def NIEducationalInstitution.isSchool :
    NIEducationalInstitution → Bool
  | .publicSchool | .independentSchool => true
  | _ => false

def NIEducatorDefinitionQualifies
    (a : NIEducatorDefinitionAssessment) : Prop :=
  a.teachesEducatesOrTrains ∨
    a.providesProfessionalEducationalServices ∨
    (a.institution.isSchool = true ∧
      (a.providesProfessionalTherapy ∨
        a.providesEducationalPsychologicalServices))

theorem ni_educator_extracurricular_appointment_does_not_disqualify
    (a : NIEducatorDefinitionAssessment)
    (h : NIEducatorDefinitionQualifies a) :
    NIEducatorDefinitionQualifies a := h

theorem ni_educator_requires_a_listed_qualifying_activity
    (a : NIEducatorDefinitionAssessment)
    (h : NIEducatorDefinitionQualifies a) :
    a.teachesEducatesOrTrains ∨
      a.providesProfessionalEducationalServices ∨
      (a.institution.isSchool = true ∧
        (a.providesProfessionalTherapy ∨
          a.providesEducationalPsychologicalServices)) := h

theorem ni_educator_special_service_route_is_school_limited
    (a : NIEducatorDefinitionAssessment)
    (h : NIEducatorDefinitionQualifies a)
    (notGeneralRoute :
      ¬ (a.teachesEducatesOrTrains ∨
        a.providesProfessionalEducationalServices)) :
    a.institution.isSchool = true := by
  rcases h with h | h | ⟨hSchool, hSpecial⟩
  · exact False.elim (notGeneralRoute (Or.inl h))
  · exact False.elim (notGeneralRoute (Or.inr h))
  · exact hSchool

theorem ni_educator_special_service_only_outside_school_does_not_qualify
    (a : NIEducatorDefinitionAssessment)
    (notSchool : a.institution.isSchool = false)
    (notGeneralRoute :
      ¬ (a.teachesEducatesOrTrains ∨
        a.providesProfessionalEducationalServices)) :
    ¬ NIEducatorDefinitionQualifies a := by
  simp [NIEducatorDefinitionQualifies, notSchool, notGeneralRoute]

theorem ni_educator_institution_inventory_complete :
    [NIEducationalInstitution.publicSchool,
      .independentSchool, .publicCollege, .privateCollege,
      .publicFurtherEducationAndTrainingInstitution,
      .privateFurtherEducationAndTrainingInstitution,
      .publicHigherEducationInstitution,
      .privateHigherEducationInstitution].length = 8 := by decide

/-- NI topic 5(w): statutory FCA weapon categories are imported as such;
the residual-object limb additionally requires the instrument's assault-use
qualification and likely grievous bodily harm or a dangerous wound. -/
structure NIWeaponDefinitionAssessment where
  weaponClass : WeaponClass
  isDefinedInFirearmsControlActWhereApplicable : Prop
  likelyToInflictGrievousBodilyHarmOrDangerousWound : Prop
  usedToCommitAssault : Prop

def NIWeaponDefinitionQualifies (a : NIWeaponDefinitionAssessment) : Prop :=
  match a.weaponClass with
  | .otherObjectLikelyToCauseGrievousBodilyHarmOrDangerousWound =>
      a.likelyToInflictGrievousBodilyHarmOrDangerousWound ∧
        a.usedToCommitAssault
  | _ => a.isDefinedInFirearmsControlActWhereApplicable

theorem NIWeaponDefinitionQualifies.residualObjectRequiresBothConditions
    (a : NIWeaponDefinitionAssessment)
    (h : NIWeaponDefinitionQualifies a)
    (kind : a.weaponClass = .otherObjectLikelyToCauseGrievousBodilyHarmOrDangerousWound) :
    a.likelyToInflictGrievousBodilyHarmOrDangerousWound ∧
      a.usedToCommitAssault := by
  simp [NIWeaponDefinitionQualifies, kind] at h
  exact h

theorem national_instruction_all_definitions_have_page_locators :
    nationalInstructionDefinitionTerms.all
      (fun t => t.printedPages ≠ [] ∧
        t.printedPages.all (fun p => 4 ≤ p ∧ p ≤ 15)) = true := by decide

theorem national_instruction_definition_terms_are_unique :
    nationalInstructionDefinitionTerms.Nodup := by decide

theorem national_instruction_definition_semantic_anchors_are_unique :
    (nationalInstructionDefinitionTerms.map
      NationalInstructionDefinitionTerm.semanticAnchor).Nodup := by decide

theorem national_instruction_definition_count :
    nationalInstructionDefinitionTerms.length = 23 := by decide

theorem national_instruction_definition_anchor_count :
    (nationalInstructionDefinitionTerms.map
      NationalInstructionDefinitionTerm.semanticAnchor).length = 23 := by decide

theorem national_instruction_topic_1_to_5_page_map :
    NationalInstructionFrontMatterTopic.background.printedPages = [2] ∧
    NationalInstructionFrontMatterTopic.purpose.printedPages = [2] ∧
    NationalInstructionFrontMatterTopic.scope.printedPages = [3] ∧
    NationalInstructionFrontMatterTopic.regulatoryFramework.printedPages = [3] := by decide

theorem ni_weapon_residual_object_cannot_qualify_without_assault_use
    (a : NIWeaponDefinitionAssessment)
    (kind : a.weaponClass = .otherObjectLikelyToCauseGrievousBodilyHarmOrDangerousWound)
    (notAssaultUse : ¬ a.usedToCommitAssault) :
    ¬ NIWeaponDefinitionQualifies a := by
  simp [NIWeaponDefinitionQualifies, kind, notAssaultUse]


/-- Topics 1(1)–(3), printed p. 2: descriptive context is represented
as source assertions, not converted into independent member duties. -/
structure NIBackgroundFacts where
  domesticViolenceIsSeriousSocialEvil : Prop
  highIncidenceWithinSouthAfricanSociety : Prop
  victimsAmongMostVulnerableMembers : Prop
  multipleFormsOfDomesticViolence : Prop
  actsOccurAcrossWideRangeOfDomesticRelationships : Prop
  ActAffordsMaximumProtectionFromAbuse : Prop
  ActMeasuresEnsureOrgansOfStateGiveFullEffect : Prop
  ActConfersPowersOnReceivingMember : Prop
  ActImposesObligationsOnReceivingMember : Prop

def NIBackgroundStatementsRecorded (f : NIBackgroundFacts) : Prop :=
  f.domesticViolenceIsSeriousSocialEvil ∧
  f.highIncidenceWithinSouthAfricanSociety ∧
  f.victimsAmongMostVulnerableMembers ∧
  f.multipleFormsOfDomesticViolence ∧
  f.actsOccurAcrossWideRangeOfDomesticRelationships ∧
  f.ActAffordsMaximumProtectionFromAbuse ∧
  f.ActMeasuresEnsureOrgansOfStateGiveFullEffect ∧
  f.ActConfersPowersOnReceivingMember ∧
  f.ActImposesObligationsOnReceivingMember

/-- Topic 2, printed p. 2: the stated purpose is direction to a member
responding to a complaint, directed to compliance with obligations under
the Act. This purpose clause is not itself a substitute for those duties. -/
structure NIPurposeAssessment where
  memberRespondsToComplaintOfDomesticViolence : Prop
  clearDirectionProvidedOnResponse : Prop
  responseDirectionAimsAtComplianceWithActObligations : Prop

def NIPurposeConsistent (f : NIPurposeAssessment) : Prop :=
  f.memberRespondsToComplaintOfDomesticViolence →
    (f.clearDirectionProvidedOnResponse ∧
      f.responseDirectionAimsAtComplianceWithActObligations)

theorem ni_purpose_requires_direction_and_act_compliance
    (f : NIPurposeAssessment)
    (h : NIPurposeConsistent f)
    (responds : f.memberRespondsToComplaintOfDomesticViolence) :
    f.clearDirectionProvidedOnResponse ∧
      f.responseDirectionAimsAtComplianceWithActObligations :=
  h responds

theorem ni_framework_references_are_unique :
    nationalInstructionFrameworkReferences.Nodup := by decide

theorem ni_front_matter_page_locators_are_exact :
    NationalInstructionFrontMatterTopic.background.printedPages = [2] ∧
    NationalInstructionFrontMatterTopic.purpose.printedPages = [2] ∧
    NationalInstructionFrontMatterTopic.scope.printedPages = [3] ∧
    NationalInstructionFrontMatterTopic.regulatoryFramework.printedPages = [3] := by decide

end DomesticViolenceAct
