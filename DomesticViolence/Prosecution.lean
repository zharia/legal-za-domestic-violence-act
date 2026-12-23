import DomesticViolence.Model
import DomesticViolence.Definitions

/-!
# Section 18 prosecutorial safeguards

This module models the mandatory authorisation gate in section 18(1) of the
Domestic Violence Act as amended by Act 14 of 2021. It does not model the
merits of prosecution, prosecutorial discretion outside this statutory gate,
or the content of the section 18(2) National Policy Directives.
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

end DomesticViolenceAct
