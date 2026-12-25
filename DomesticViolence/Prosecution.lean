import DomesticViolence.Model
import DomesticViolence.Definitions

/-!
# Section 18 prosecutorial safeguards

This module models the section 18(1) protected-prosecution gate, section 18(2)
prosecution policy/directives, and the national-instruction, SAPS non-compliance,
disciplinary and parliamentary-reporting duties in sections 18(3)–(5). It does
not model the merits of prosecution or prosecutorial discretion outside the
specific statutory gate.
-/

namespace DomesticViolenceAct

/-- The statutory offence/incident classes that activate section 18(1). -/
inductive Section18OffenceClass
  | contraventionOfSection17_1_a
  | otherOffenceAgainstPersonInDomesticRelationship
  deriving DecidableEq, Repr

/-- The aggravating factual alternatives in section 18(1)(i) and (ii).
Each "related person" branch carries the person and complainant to whom the
section 1 definition is relative. Complainant-targeted branches remain
independent of that definition. -/
structure Section18AggravatingFacts where
  grievousBodilyHarmInflictedOnComplainant : Prop
  grievousBodilyHarmInflictedOnRelatedPerson : Option RelatedPersonDefinitionEvidence
  dangerousWoundInflictedOnComplainant : Prop
  dangerousWoundInflictedOnRelatedPerson : Option RelatedPersonDefinitionEvidence
  complainantThreatenedWithWeapon : Prop
  relatedPersonThreatenedWithWeapon : Option RelatedPersonDefinitionEvidence
  /-- Statutory section 1 weapon class relied upon for a weapon-threat limb. -/
  weaponThreatEvidence : Option WeaponDefinitionEvidence

def Section18AggravatingFacts.HasAggravatingFeature
    (f : Section18AggravatingFacts) : Prop :=
  f.grievousBodilyHarmInflictedOnComplainant ∨
  f.grievousBodilyHarmInflictedOnRelatedPerson.isSome ∨
  f.dangerousWoundInflictedOnComplainant ∨
  f.dangerousWoundInflictedOnRelatedPerson.isSome ∨
  f.complainantThreatenedWithWeapon ∨
  f.relatedPersonThreatenedWithWeapon.isSome

/-- A weapon threat is tied to typed weapon evidence whether the target is
the complainant or a statutorily qualified related person. -/
def Section18AggravatingFacts.WeaponThreatDefinitionLinked
    (f : Section18AggravatingFacts) : Prop :=
  (f.complainantThreatenedWithWeapon ∨
    f.relatedPersonThreatenedWithWeapon.isSome) ↔
    f.weaponThreatEvidence.isSome

def Section18AggravatingFacts.WeaponThreatEvidenceQualified
    (f : Section18AggravatingFacts) : Prop :=
  ∀ evidence, f.weaponThreatEvidence = some evidence → IsDvaWeapon evidence

/-- A complainant- or related-person weapon threat in the section 18(1)(ii)
branch must carry evidence classified by the DVA section 1 weapon definition. -/
theorem section18_weapon_threat_requires_dva_weapon
    (f : Section18AggravatingFacts)
    (hThreat : f.complainantThreatenedWithWeapon ∨
      f.relatedPersonThreatenedWithWeapon.isSome)
    (hLinked : f.WeaponThreatDefinitionLinked)
    (hQualified : f.WeaponThreatEvidenceQualified) :
    ∃ evidence, f.weaponThreatEvidence = some evidence ∧ IsDvaWeapon evidence := by
  have hSome : f.weaponThreatEvidence.isSome := hLinked.mp hThreat
  cases hEvidence : f.weaponThreatEvidence with
  | none => simp [hEvidence] at hSome
  | some evidence => exact ⟨evidence, hEvidence, hQualified evidence hEvidence⟩

/-- A typed section 1 weapon record cannot be attached to a section 18
weapon-threat branch when neither the complainant nor a related person was
threatened with a weapon. -/
theorem section18_no_weapon_threat_no_dva_weapon_evidence
    (f : Section18AggravatingFacts)
    (hNoThreat : ¬ (f.complainantThreatenedWithWeapon ∨
      f.relatedPersonThreatenedWithWeapon.isSome))
    (hLinked : f.WeaponThreatDefinitionLinked) :
    f.weaponThreatEvidence = none := by
  cases hEvidence : f.weaponThreatEvidence with
  | none => rfl
  | some evidence =>
      have hThreat : f.complainantThreatenedWithWeapon ∨
          f.relatedPersonThreatenedWithWeapon.isSome :=
        hLinked.mpr (by simp [hEvidence])
      exact False.elim (hNoThreat hThreat)

structure Section18ProtectedProsecution where
  offenceClass : Section18OffenceClass
  /-- Identity of the complainant against whom the related-person definition
  is evaluated. -/
  complainantIdentity : Person
  offenceAgainstPersonInDomesticRelationship : Prop
  aggravating : Section18AggravatingFacts

/-- Every related-person aggravator must identify a person who satisfies
section 1's definition relative to this prosecution's complainant. -/
def Section18ProtectedProsecution.RelatedPersonTargetsQualified
    (p : Section18ProtectedProsecution) : Prop :=
  (∀ evidence,
    p.aggravating.grievousBodilyHarmInflictedOnRelatedPerson = some evidence →
      evidence.complainant = p.complainantIdentity ∧
        IsRelatedPersonByStatutoryDefinition evidence) ∧
  (∀ evidence,
    p.aggravating.dangerousWoundInflictedOnRelatedPerson = some evidence →
      evidence.complainant = p.complainantIdentity ∧
        IsRelatedPersonByStatutoryDefinition evidence) ∧
  (∀ evidence,
    p.aggravating.relatedPersonThreatenedWithWeapon = some evidence →
      evidence.complainant = p.complainantIdentity ∧
        IsRelatedPersonByStatutoryDefinition evidence)

def Section18ProtectedProsecution.Qualifies
    (p : Section18ProtectedProsecution) : Prop :=
  (p.offenceClass = .contraventionOfSection17_1_a ∨
    (p.offenceClass = .otherOffenceAgainstPersonInDomesticRelationship ∧
      p.offenceAgainstPersonInDomesticRelationship ∧
      p.RelatedPersonTargetsQualified ∧
      p.aggravating.WeaponThreatDefinitionLinked ∧
      p.aggravating.WeaponThreatEvidenceQualified ∧
      p.aggravating.HasAggravatingFeature))

/-- Section 18(1) recognises authority from a DPP, or from a senior
prosecutorial-authority member designated in writing by a DPP. -/
inductive Section18AuthorisingOffice
  | directorOfPublicProsecutions
  | seniorMemberDesignatedInWritingByDPP
  deriving DecidableEq, Repr

structure Section18Authorisation where
  office : Section18AuthorisingOffice
  generalOrSpecificCaseAuthority : Prop
  writtenDesignationByDPP : Prop

def Section18Authorisation.Valid
    (a : Section18Authorisation) : Prop :=
  a.generalOrSpecificCaseAuthority ∧
    (a.office = .directorOfPublicProsecutions ∨
      (a.office = .seniorMemberDesignatedInWritingByDPP ∧
        a.writtenDesignationByDPP))

inductive Section18ProsecutorialAction
  | refuseToInstituteProsecution
  | withdrawCharge
  | continueProsecution
  deriving DecidableEq, Repr

/-- The statutory prohibition attaches to refusal or withdrawal. Continuing
a prosecution is not prohibited by this subsection. -/
def Section18ActionProhibited
    (p : Section18ProtectedProsecution)
    (action : Section18ProsecutorialAction) : Prop :=
  p.Qualifies ∧
    (action = .refuseToInstituteProsecution ∨ action = .withdrawCharge)

/-- A refusal or withdrawal is permitted under this gate only when the
incident is not within section 18(1), or valid statutory authorisation exists.
This predicate does not assert that authorisation compels refusal/withdrawal. -/
def Section18DecisionPermitted
    (p : Section18ProtectedProsecution)
    (action : Section18ProsecutorialAction)
    (authorisation : Option Section18Authorisation) : Prop :=
  ¬ Section18ActionProhibited p action ∨
    ∃ a, authorisation = some a ∧ a.Valid

theorem protected_refusal_requires_authorisation
    (p : Section18ProtectedProsecution)
    (hAction : Section18ActionProhibited p .refuseToInstituteProsecution)
    (a : Option Section18Authorisation)
    (hPermitted : Section18DecisionPermitted p
      .refuseToInstituteProsecution a) :
    ∃ auth, a = some auth ∧ auth.Valid := by
  unfold Section18DecisionPermitted at hPermitted
  rcases hPermitted with hNotProhibited | hAuthorised
  · exact False.elim (hNotProhibited hAction)
  · exact hAuthorised

theorem protected_withdrawal_requires_authorisation
    (p : Section18ProtectedProsecution)
    (hAction : Section18ActionProhibited p .withdrawCharge)
    (a : Option Section18Authorisation)
    (hPermitted : Section18DecisionPermitted p .withdrawCharge a) :
    ∃ auth, a = some auth ∧ auth.Valid := by
  unfold Section18DecisionPermitted at hPermitted
  rcases hPermitted with hNotProhibited | hAuthorised
  · exact False.elim (hNotProhibited hAction)
  · exact hAuthorised

theorem no_section18_gate_for_continuation
    (p : Section18ProtectedProsecution) :
    ¬ Section18ActionProhibited p .continueProsecution := by
  intro h
  rcases h.2 with hRefuse | hWithdraw
  · cases hRefuse
  · cases hWithdraw

theorem section18_authority_requires_written_dpp_designation
    (a : Section18Authorisation)
    (h : a.Valid)
    (hOffice : a.office = .seniorMemberDesignatedInWritingByDPP) :
    a.writtenDesignationByDPP := by
  rcases h.2 with hDpp | hSenior
  · have hFalse : False := by simp [hOffice] at hDpp
    exact False.elim hFalse
  · exact hSenior.2


/-! ## Section 18(1) — authorisation identity and written-designation continuity

The DPP route and senior-member route must bind the prosecutor taking the
action to the person who holds the relevant authority. For the senior-member
route, the written designation must identify that same senior member and
must originate from the same DPP whose statutory authority is invoked. -/

structure Section18AuthorisationIdentityLink where
  authorisation : Section18Authorisation
  prosecutorIdentity : Person
  dppIdentity : Person
  designatedSeniorIdentity : Person
  designationDPPIdentity : Person
  designationSeniorIdentity : Person

def Section18AuthorisationIdentityLinkedValid
    (link : Section18AuthorisationIdentityLink) : Prop :=
  link.authorisation.Valid ∧
    (match link.authorisation.office with
     | .directorOfPublicProsecutions =>
         link.prosecutorIdentity = link.dppIdentity
     | .seniorMemberDesignatedInWritingByDPP =>
         link.prosecutorIdentity = link.designatedSeniorIdentity ∧
           link.dppIdentity = link.designationDPPIdentity ∧
           link.designatedSeniorIdentity = link.designationSeniorIdentity)

theorem section18_1_dpp_authorisation_binds_same_prosecutor
    (link : Section18AuthorisationIdentityLink)
    (h : Section18AuthorisationIdentityLinkedValid link)
    (hOffice : link.authorisation.office = .directorOfPublicProsecutions) :
    link.prosecutorIdentity = link.dppIdentity := by
  simpa [Section18AuthorisationIdentityLinkedValid, hOffice] using h.2

theorem section18_1_senior_member_authorisation_binds_same_person_and_dpp
    (link : Section18AuthorisationIdentityLink)
    (h : Section18AuthorisationIdentityLinkedValid link)
    (hOffice :
      link.authorisation.office = .seniorMemberDesignatedInWritingByDPP) :
    link.prosecutorIdentity = link.designatedSeniorIdentity ∧
      link.dppIdentity = link.designationDPPIdentity ∧
      link.designatedSeniorIdentity = link.designationSeniorIdentity := by
  simpa [Section18AuthorisationIdentityLinkedValid, hOffice] using h.2

theorem section18_1_rejects_substituted_designated_senior_member
    (link : Section18AuthorisationIdentityLink)
    (h : Section18AuthorisationIdentityLinkedValid link)
    (hOffice :
      link.authorisation.office = .seniorMemberDesignatedInWritingByDPP)
    (hMismatch :
      link.prosecutorIdentity ≠ link.designationSeniorIdentity) :
    False :=
  hMismatch
    ((section18_1_senior_member_authorisation_binds_same_person_and_dpp
      link h hOffice).1.trans
        (section18_1_senior_member_authorisation_binds_same_person_and_dpp
          link h hOffice).2.2)

theorem section18_1_rejects_substituted_designating_dpp
    (link : Section18AuthorisationIdentityLink)
    (h : Section18AuthorisationIdentityLinkedValid link)
    (hOffice :
      link.authorisation.office = .seniorMemberDesignatedInWritingByDPP)
    (hMismatch : link.dppIdentity ≠ link.designationDPPIdentity) :
    False :=
  hMismatch
    (section18_1_senior_member_authorisation_binds_same_person_and_dpp
      link h hOffice).2.1


/-- Section 18(2) is an NDPP duty to determine policy and issue directives.
Consultation with the Minister and prior consultation with the Directors of
Public Prosecutions are separate mandatory conditions. This models the
statutory issuance requirements, not the contents or actual existence of
the Part 28 directive instrument. -/
structure Section18PolicyDirectiveFacts where
  ndppDeterminesProsecutionPolicy : Prop
  ministerConsulted : Prop
  /-- Identity token of the Minister actually consulted under s 18(2). -/
  ministerConsultationMinisterIdentity : Nat
  directorsOfPublicProsecutionsConsulted : Prop
  policyDirectivesIssued : Prop
  directivesAddressAnyOffenceArisingFromDomesticViolenceIncident : Prop

def Section18PolicyDirectiveDutySatisfied
    (f : Section18PolicyDirectiveFacts) : Prop :=
  f.ndppDeterminesProsecutionPolicy ∧
  f.ministerConsulted ∧
  f.directorsOfPublicProsecutionsConsulted ∧
  f.policyDirectivesIssued ∧
  f.directivesAddressAnyOffenceArisingFromDomesticViolenceIncident

theorem section18_2_requires_both_consultation_stages
    (f : Section18PolicyDirectiveFacts)
    (h : Section18PolicyDirectiveDutySatisfied f) :
    f.ministerConsulted ∧ f.directorsOfPublicProsecutionsConsulted :=
  ⟨h.2.1, h.2.2.1⟩

theorem section18_2_requires_policy_and_directives
    (f : Section18PolicyDirectiveFacts)
    (h : Section18PolicyDirectiveDutySatisfied f) :
    f.ndppDeterminesProsecutionPolicy ∧ f.policyDirectivesIssued :=
  ⟨h.1, h.2.2.2.1⟩

theorem section18_2_directives_cover_domestic_violence_offences
    (f : Section18PolicyDirectiveFacts)
    (h : Section18PolicyDirectiveDutySatisfied f) :
    f.directivesAddressAnyOffenceArisingFromDomesticViolenceIncident :=
  h.2.2.2.2



/-- Section 18(2): the person consulted by the NDPP as “the Minister” must
satisfy the section 1 definition. The identity token is carried on the
consultation facts and joined to the qualification record; it is not inferred
from the office label. -/
structure Section18MinisterConsultationDefinitionLink where
  qualification : MinisterQualification
  qualificationIdentity : Nat
  facts : Section18PolicyDirectiveFacts

def Section18MinisterConsultationDefinitionLinkedCompliant
    (link : Section18MinisterConsultationDefinitionLink) : Prop :=
  Section18PolicyDirectiveDutySatisfied link.facts ∧
    (link.facts.ministerConsulted →
      (link.qualificationIdentity =
        link.facts.ministerConsultationMinisterIdentity ∧
        IsDvaMinister link.qualification))

theorem section18_2_consultation_requires_statutory_minister
    (link : Section18MinisterConsultationDefinitionLink)
    (h : Section18MinisterConsultationDefinitionLinkedCompliant link) :
    IsDvaMinister link.qualification := by
  have hConsulted : link.facts.ministerConsulted :=
    (section18_2_requires_both_consultation_stages link.facts h.1).1
  exact (h.2 hConsulted).2

theorem section18_2_consultation_requires_same_minister_identity
    (link : Section18MinisterConsultationDefinitionLink)
    (h : Section18MinisterConsultationDefinitionLinkedCompliant link) :
    link.qualificationIdentity =
      link.facts.ministerConsultationMinisterIdentity := by
  have hConsulted : link.facts.ministerConsulted :=
    (section18_2_requires_both_consultation_stages link.facts h.1).1
  exact (h.2 hConsulted).1

theorem section18_2_consultation_rejects_identity_mismatch
    (link : Section18MinisterConsultationDefinitionLink)
    (h : Section18MinisterConsultationDefinitionLinkedCompliant link)
    (hMismatch :
      link.qualificationIdentity ≠
        link.facts.ministerConsultationMinisterIdentity) : False :=
  hMismatch (section18_2_consultation_requires_same_minister_identity link h)


/-! ## Section 18(2) — complete consultation coverage of the DPP set

The phrase “the Directors of Public Prosecutions” is modelled as a
source-backed external set of DPP identities. The Act does not itself list
those officeholders. The interface therefore requires evidence that the
required set is complete, and then checks that every identity in that set
appears in the consultation record. No fixed DPP count or names are invented. -/

structure Section18DPPConsultationCoverage where
  requiredDPPIdentities : List Person
  consultedDPPIdentities : List Person
  requiredDPPSetComplete : Prop

def Section18DPPConsultationCoverageComplete
    (coverage : Section18DPPConsultationCoverage) : Prop :=
  coverage.requiredDPPSetComplete ∧
    coverage.requiredDPPIdentities ≠ [] ∧
    ∀ dppIdentity, dppIdentity ∈ coverage.requiredDPPIdentities →
      dppIdentity ∈ coverage.consultedDPPIdentities

structure Section18PolicyDirectiveCompleteConsultationLink where
  ministerLink : Section18MinisterConsultationDefinitionLink
  dppCoverage : Section18DPPConsultationCoverage

def Section18PolicyDirectiveCompleteConsultationLinkedCompliant
    (link : Section18PolicyDirectiveCompleteConsultationLink) : Prop :=
  Section18MinisterConsultationDefinitionLinkedCompliant link.ministerLink ∧
    (link.ministerLink.facts.directorsOfPublicProsecutionsConsulted →
      Section18DPPConsultationCoverageComplete link.dppCoverage)

theorem section18_2_requires_complete_dpp_consultation_coverage
    (link : Section18PolicyDirectiveCompleteConsultationLink)
    (h : Section18PolicyDirectiveCompleteConsultationLinkedCompliant link) :
    Section18DPPConsultationCoverageComplete link.dppCoverage := by
  have hConsulted :=
    (section18_2_requires_both_consultation_stages
      link.ministerLink.facts h.1.1).2
  exact h.2 hConsulted

theorem section18_2_requires_every_dpp_in_scope_to_be_consulted
    (link : Section18PolicyDirectiveCompleteConsultationLink)
    (h : Section18PolicyDirectiveCompleteConsultationLinkedCompliant link)
    (dppIdentity : Person)
    (hRequired : dppIdentity ∈ link.dppCoverage.requiredDPPIdentities) :
    dppIdentity ∈ link.dppCoverage.consultedDPPIdentities :=
  (section18_2_requires_complete_dpp_consultation_coverage link h).2.2
    dppIdentity hRequired


/-!
## Section 18(2) — Part 28 instrument evidence boundary

The statutory duty is modelled above. This evidence record distinguishes the
Minister's public confirmation that the directives were tabled from the
underlying NDPP-issued instrument, its consultation/approval records and the
official parliamentary tabling record.
-/

structure Section18PolicyInstrumentEvidence where
  ndppDeterminationAndIssueVerified : Prop
  ministerConsultationVerified : Prop
  directorsOfPublicProsecutionsConsultationVerified : Prop
  fullPolicyDirectiveTextObtained : Prop
  officialParliamentaryTablingRecordObtained : Prop
  tablingDateVerified : Prop
  amendmentsAndCurrentVersionChecked : Prop

def Section18PolicyInstrumentFullyVerified
    (e : Section18PolicyInstrumentEvidence) : Prop :=
  e.ndppDeterminationAndIssueVerified ∧
  e.ministerConsultationVerified ∧
  e.directorsOfPublicProsecutionsConsultationVerified ∧
  e.fullPolicyDirectiveTextObtained ∧
  e.officialParliamentaryTablingRecordObtained ∧
  e.tablingDateVerified ∧
  e.amendmentsAndCurrentVersionChecked

theorem section18_full_verification_requires_actual_directive_text
    (e : Section18PolicyInstrumentEvidence)
    (h : Section18PolicyInstrumentFullyVerified e) :
    e.fullPolicyDirectiveTextObtained := h.2.2.2.1

theorem section18_full_verification_requires_official_tabling_record
    (e : Section18PolicyInstrumentEvidence)
    (h : Section18PolicyInstrumentFullyVerified e) :
    e.officialParliamentaryTablingRecordObtained := h.2.2.2.2.1

theorem section18_full_verification_requires_consultation
    (e : Section18PolicyInstrumentEvidence)
    (h : Section18PolicyInstrumentFullyVerified e) :
    e.ministerConsultationVerified ∧
      e.directorsOfPublicProsecutionsConsultationVerified :=
  ⟨h.2.1,h.2.2.1⟩


/- Section 18(3): national instructions and member compliance. -/

structure Section18NationalInstructionsFacts where
  nationalCommissionerIssued : Prop
  instructionsNecessaryForActFunctions : Prop
  instructionsPublishedInGazette : Prop

def Section18NationalInstructionsCompliant
    (f : Section18NationalInstructionsFacts) : Prop :=
  f.nationalCommissionerIssued ∧
    f.instructionsNecessaryForActFunctions ∧
    f.instructionsPublishedInGazette

structure Section18MemberInstructionFacts where
  instructionAppliesToMember : Prop
  memberCompliesWithInstruction : Prop

def Section18MemberInstructionCompliant
    (f : Section18MemberInstructionFacts) : Prop :=
  f.instructionAppliesToMember → f.memberCompliesWithInstruction

theorem section18_3_requires_national_commissioner
    (f : Section18NationalInstructionsFacts)
    (h : Section18NationalInstructionsCompliant f) :
    f.nationalCommissionerIssued := h.1

theorem section18_3_requires_necessary_instructions
    (f : Section18NationalInstructionsFacts)
    (h : Section18NationalInstructionsCompliant f) :
    f.instructionsNecessaryForActFunctions := h.2.1

theorem section18_3_requires_gazette_publication
    (f : Section18NationalInstructionsFacts)
    (h : Section18NationalInstructionsCompliant f) :
    f.instructionsPublishedInGazette := h.2.2

theorem section18_3_members_must_comply_when_instruction_applies
    (f : Section18MemberInstructionFacts)
    (h : Section18MemberInstructionCompliant f)
    (hApplies : f.instructionAppliesToMember) :
    f.memberCompliesWithInstruction := h hApplies


/-! ## Section 18(3) — same-instruction, same-issuer and SAPS-member continuity

The instruction issued and published under s 18(3) must be the same
instruction to which the member's compliance duty attaches. The issuing
officer must be the National Commissioner, and the individual member
audience is linked to the DVA/SAPS Act member definition. Qualification is
conditional on an instruction actually applying to that member. -/

structure Section18NationalInstructionIdentityLink where
  issuanceFacts : Section18NationalInstructionsFacts
  memberFacts : Section18MemberInstructionFacts
  nationalCommissionerIdentity : Person
  issuingCommissionerIdentity : Person
  instructionIdentity : Nat
  gazetteInstructionIdentity : Nat
  appliedInstructionIdentity : Nat
  memberIdentity : Person
  complianceMemberIdentity : Person
  memberQualification : SAPSMemberQualification
  qualificationIdentity : Person

def Section18NationalInstructionIdentityLinkedCompliant
    (link : Section18NationalInstructionIdentityLink) : Prop :=
  Section18NationalInstructionsCompliant link.issuanceFacts ∧
    Section18MemberInstructionCompliant link.memberFacts ∧
    link.nationalCommissionerIdentity = link.issuingCommissionerIdentity ∧
    link.instructionIdentity = link.gazetteInstructionIdentity ∧
    (link.memberFacts.instructionAppliesToMember →
      (link.instructionIdentity = link.appliedInstructionIdentity ∧
        link.memberIdentity = link.complianceMemberIdentity ∧
        link.memberIdentity = link.qualificationIdentity ∧
        IsDvaSAPSMember link.memberQualification))

theorem section18_3_issued_instruction_is_the_published_instruction
    (link : Section18NationalInstructionIdentityLink)
    (h : Section18NationalInstructionIdentityLinkedCompliant link) :
    link.instructionIdentity = link.gazetteInstructionIdentity :=
  h.2.2.2.1

theorem section18_3_member_complies_with_same_published_instruction
    (link : Section18NationalInstructionIdentityLink)
    (h : Section18NationalInstructionIdentityLinkedCompliant link)
    (hApplies : link.memberFacts.instructionAppliesToMember) :
    link.instructionIdentity = link.appliedInstructionIdentity ∧
      link.memberIdentity = link.complianceMemberIdentity ∧
      link.memberIdentity = link.qualificationIdentity ∧
      IsDvaSAPSMember link.memberQualification :=
  h.2.2.2.2 hApplies

theorem section18_3_rejects_substituted_instruction
    (link : Section18NationalInstructionIdentityLink)
    (h : Section18NationalInstructionIdentityLinkedCompliant link)
    (hMismatch : link.instructionIdentity ≠ link.appliedInstructionIdentity)
    (hApplies : link.memberFacts.instructionAppliesToMember) :
    False :=
  hMismatch
    (section18_3_member_complies_with_same_published_instruction
      link h hApplies).1

theorem section18_3_rejects_unqualified_member
    (link : Section18NationalInstructionIdentityLink)
    (h : Section18NationalInstructionIdentityLinkedCompliant link)
    (hApplies : link.memberFacts.instructionAppliesToMember)
    (hUnqualified : ¬ IsDvaSAPSMember link.memberQualification) :
    False :=
  hUnqualified
    (section18_3_member_complies_with_same_published_instruction
      link h hApplies).2.2.2

/- Section 18(4): misconduct, immediate Secretariat notice and discipline. -/

structure Section18SAPSNonComplianceFacts where
  memberIsSAPS : Prop
  failureOfActObligation : Prop
  failureOfNationalInstruction : Prop
  failureReportedToSAPS : Prop
  secretariatInformedImmediately : Prop
  allegedFailureOfActObligation : Prop
  allegedFailureOfNationalInstruction : Prop
  secretariatDirectedOtherwise : Prop
  disciplinaryProceedingsInstituted : Prop

def Section18SAPSFailureIsMisconduct
    (f : Section18SAPSNonComplianceFacts) : Prop :=
  f.memberIsSAPS ∧
    (f.failureOfActObligation ∨ f.failureOfNationalInstruction)

def Section18SAPSNonComplianceCompliant
    (f : Section18SAPSNonComplianceFacts) : Prop :=
  (Section18SAPSFailureIsMisconduct f →
    f.failureReportedToSAPS → f.secretariatInformedImmediately) ∧
  (f.memberIsSAPS ∧
    (f.allegedFailureOfActObligation ∨
      f.allegedFailureOfNationalInstruction) →
    (f.secretariatDirectedOtherwise ∨ f.disciplinaryProceedingsInstituted))

theorem section18_4_failure_is_misconduct
    (f : Section18SAPSNonComplianceFacts)
    (h : Section18SAPSFailureIsMisconduct f) :
    f.memberIsSAPS ∧
      (f.failureOfActObligation ∨ f.failureOfNationalInstruction) := h

theorem section18_4_reported_failure_requires_immediate_secretariat_notice
    (f : Section18SAPSNonComplianceFacts)
    (h : Section18SAPSNonComplianceCompliant f)
    (hFailure : Section18SAPSFailureIsMisconduct f)
    (hReported : f.failureReportedToSAPS) :
    f.secretariatInformedImmediately := h.1 hFailure hReported

theorem section18_4_alleged_failure_requires_discipline_unless_secretariat_directs_otherwise
    (f : Section18SAPSNonComplianceFacts)
    (h : Section18SAPSNonComplianceCompliant f)
    (hMember : f.memberIsSAPS)
    (hAlleged : f.allegedFailureOfActObligation ∨
      f.allegedFailureOfNationalInstruction) :
    f.secretariatDirectedOtherwise ∨ f.disciplinaryProceedingsInstituted :=
  h.2 ⟨hMember, hAlleged⟩


/-! ## Section 18(4)(a)-(b) — same-member and same-failure continuity

The referral to the Secretariat and the disciplinary process concern the
same alleged failure by the same SAPS member. The wrapper below binds the
reporting/referral and disciplinary consequences to a stable member identity
and failure identity; it does not assume that every failure is in fact
reported or that the Secretariat cannot direct otherwise. -/

structure Section18SAPSFailureIdentityLink where
  facts : Section18SAPSNonComplianceFacts
  memberIdentity : Person
  referralMemberIdentity : Person
  disciplinaryMemberIdentity : Person
  failureIdentity : Nat
  reportedFailureIdentity : Nat
  disciplinaryFailureIdentity : Nat

def Section18SAPSFailureIdentityLinkedCompliant
    (link : Section18SAPSFailureIdentityLink) : Prop :=
  Section18SAPSNonComplianceCompliant link.facts ∧
    ((Section18SAPSFailureIsMisconduct link.facts ∧
      link.facts.failureReportedToSAPS) →
      (link.memberIdentity = link.referralMemberIdentity ∧
        link.failureIdentity = link.reportedFailureIdentity)) ∧
    ((link.facts.memberIsSAPS ∧
      (link.facts.allegedFailureOfActObligation ∨
        link.facts.allegedFailureOfNationalInstruction)) →
      (link.memberIdentity = link.disciplinaryMemberIdentity ∧
        link.failureIdentity = link.disciplinaryFailureIdentity))

theorem section18_4_secretariat_referral_preserves_member_and_failure
    (link : Section18SAPSFailureIdentityLink)
    (h : Section18SAPSFailureIdentityLinkedCompliant link)
    (hFailure : Section18SAPSFailureIsMisconduct link.facts)
    (hReported : link.facts.failureReportedToSAPS) :
    link.memberIdentity = link.referralMemberIdentity ∧
      link.failureIdentity = link.reportedFailureIdentity :=
  h.2.1 ⟨hFailure, hReported⟩

theorem section18_4_disciplinary_process_preserves_member_and_failure
    (link : Section18SAPSFailureIdentityLink)
    (h : Section18SAPSFailureIdentityLinkedCompliant link)
    (hMember : link.facts.memberIsSAPS)
    (hAlleged : link.facts.allegedFailureOfActObligation ∨
      link.facts.allegedFailureOfNationalInstruction) :
    link.memberIdentity = link.disciplinaryMemberIdentity ∧
      link.failureIdentity = link.disciplinaryFailureIdentity :=
  h.2.2 ⟨hMember, hAlleged⟩

theorem section18_4_rejects_wrong_secretariat_member
    (link : Section18SAPSFailureIdentityLink)
    (h : Section18SAPSFailureIdentityLinkedCompliant link)
    (hFailure : Section18SAPSFailureIsMisconduct link.facts)
    (hReported : link.facts.failureReportedToSAPS)
    (hMismatch : link.memberIdentity ≠ link.referralMemberIdentity) :
    False :=
  hMismatch (section18_4_secretariat_referral_preserves_member_and_failure
    link h hFailure hReported).1

theorem section18_4_rejects_wrong_disciplinary_failure
    (link : Section18SAPSFailureIdentityLink)
    (h : Section18SAPSFailureIdentityLinkedCompliant link)
    (hMember : link.facts.memberIsSAPS)
    (hAlleged : link.facts.allegedFailureOfActObligation ∨
      link.facts.allegedFailureOfNationalInstruction)
    (hMismatch : link.failureIdentity ≠ link.disciplinaryFailureIdentity) :
    False :=
  hMismatch (section18_4_disciplinary_process_preserves_member_and_failure
    link h hMember hAlleged).2

/- Section 18(5)(a)–(b): parliamentary submission of policies and instructions. -/

inductive Section18ParliamentaryInstrument
  | prosecutionPolicy
  | policyDirectives
  | nationalInstructions
  deriving DecidableEq

inductive Section18ParliamentarySubmittingOffice
  | nationalDirectorOfPublicProsecutions
  | nationalCommissionerOfSAPS
  deriving DecidableEq

def Section18SubmissionOfficeMatches
    (instrument : Section18ParliamentaryInstrument)
    (office : Section18ParliamentarySubmittingOffice) : Prop :=
  match instrument, office with
  | .prosecutionPolicy, .nationalDirectorOfPublicProsecutions => True
  | .policyDirectives, .nationalDirectorOfPublicProsecutions => True
  | .nationalInstructions, .nationalCommissionerOfSAPS => True
  | _, _ => False

structure Section18ParliamentarySubmissionFacts where
  instrument : Section18ParliamentaryInstrument
  office : Section18ParliamentarySubmittingOffice
  instrumentIssued : Prop
  submittedToParliament : Prop
  isFirstInstrument : Prop
  firstInstrumentSubmittedWithinSixMonthsOfCommencement : Prop

def Section18ParliamentarySubmissionCompliant
    (f : Section18ParliamentarySubmissionFacts) : Prop :=
  Section18SubmissionOfficeMatches f.instrument f.office ∧
    (f.instrumentIssued →
      (f.submittedToParliament ∧
        (f.isFirstInstrument →
          f.firstInstrumentSubmittedWithinSixMonthsOfCommencement)))

theorem section18_5_requires_correct_submitting_office
    (f : Section18ParliamentarySubmissionFacts)
    (h : Section18ParliamentarySubmissionCompliant f) :
    Section18SubmissionOfficeMatches f.instrument f.office := h.1

theorem section18_5_issued_instrument_must_be_submitted
    (f : Section18ParliamentarySubmissionFacts)
    (h : Section18ParliamentarySubmissionCompliant f)
    (hIssued : f.instrumentIssued) :
    f.submittedToParliament := (h.2 hIssued).1

theorem section18_5_first_instrument_has_six_month_deadline
    (f : Section18ParliamentarySubmissionFacts)
    (h : Section18ParliamentarySubmissionCompliant f)
    (hIssued : f.instrumentIssued)
    (hFirst : f.isFirstInstrument) :
    f.firstInstrumentSubmittedWithinSixMonthsOfCommencement :=
  (h.2 hIssued).2 hFirst

/- Section 18(5)(c): Secretariat's six-monthly report to Parliament. -/

structure Section18SecretariatSixMonthlyReportFacts where
  reportingIntervalMonths : Nat
  reportSubmittedToParliament : Prop
  numberOfReportedMattersIncluded : Prop
  particularsOfReportedMattersIncluded : Prop
  recommendationsIncluded : Prop

def Section18SecretariatSixMonthlyReportCompliant
    (f : Section18SecretariatSixMonthlyReportFacts) : Prop :=
  f.reportingIntervalMonths = 6 ∧
    f.reportSubmittedToParliament ∧
    f.numberOfReportedMattersIncluded ∧
    f.particularsOfReportedMattersIncluded ∧
    f.recommendationsIncluded

theorem section18_5c_secretariat_reports_every_six_months
    (f : Section18SecretariatSixMonthlyReportFacts)
    (h : Section18SecretariatSixMonthlyReportCompliant f) :
    f.reportingIntervalMonths = 6 := h.1

theorem section18_5c_secretariat_report_contains_required_matter
    (f : Section18SecretariatSixMonthlyReportFacts)
    (h : Section18SecretariatSixMonthlyReportCompliant f) :
    f.numberOfReportedMattersIncluded ∧
      f.particularsOfReportedMattersIncluded ∧
      f.recommendationsIncluded :=
  ⟨h.2.2.1, h.2.2.2.1, h.2.2.2.2⟩

/- Section 18(5)(d): National Commissioner's six-monthly report.
The current substituted paragraph (d) contains only subparagraph (iii):
steps taken as a result of Secretariat recommendations. -/

structure Section18NationalCommissionerSixMonthlyReportFacts where
  reportingIntervalMonths : Nat
  reportSubmittedToParliament : Prop
  stepsTakenAsResultOfSecretariatRecommendationsIncluded : Prop

def Section18NationalCommissionerSixMonthlyReportCompliant
    (f : Section18NationalCommissionerSixMonthlyReportFacts) : Prop :=
  f.reportingIntervalMonths = 6 ∧
    f.reportSubmittedToParliament ∧
    f.stepsTakenAsResultOfSecretariatRecommendationsIncluded

theorem section18_5d_national_commissioner_reports_every_six_months
    (f : Section18NationalCommissionerSixMonthlyReportFacts)
    (h : Section18NationalCommissionerSixMonthlyReportCompliant f) :
    f.reportingIntervalMonths = 6 := h.1

theorem section18_5d_report_includes_steps_taken_on_recommendations
    (f : Section18NationalCommissionerSixMonthlyReportFacts)
    (h : Section18NationalCommissionerSixMonthlyReportCompliant f) :
    f.stepsTakenAsResultOfSecretariatRecommendationsIncluded := h.2.2

end DomesticViolenceAct
