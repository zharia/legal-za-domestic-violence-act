import DomesticViolence.Model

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

/-- The aggravating factual alternatives in section 18(1)(i) and (ii). -/
structure Section18AggravatingFacts where
  grievousBodilyHarmInflictedOnComplainantOrRelatedPerson : Prop
  dangerousWoundInflictedOnComplainantOrRelatedPerson : Prop
  complainantOrRelatedPersonThreatenedWithWeapon : Prop

/-- A qualifying incident is one of the listed offence classes and has at
least one of the statutory aggravating features. The second offence class is
expressly limited to an offence against a person in a domestic relationship. -/
structure Section18ProtectedProsecution where
  offenceClass : Section18OffenceClass
  offenceAgainstPersonInDomesticRelationship : Prop
  aggravating : Section18AggravatingFacts

def Section18ProtectedProsecution.Qualifies
    (p : Section18ProtectedProsecution) : Prop :=
  (p.offenceClass = .contraventionOfSection17_1_a ∨
    (p.offenceClass = .otherOffenceAgainstPersonInDomesticRelationship ∧
      p.offenceAgainstPersonInDomesticRelationship ∧
      (p.aggravating.grievousBodilyHarmInflictedOnComplainantOrRelatedPerson ∨
       p.aggravating.dangerousWoundInflictedOnComplainantOrRelatedPerson ∨
       p.aggravating.complainantOrRelatedPersonThreatenedWithWeapon)))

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
    (hQualifies : p.Qualifies)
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
    (hQualifies : p.Qualifies)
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
  exact h.2 (by decide)

theorem section18_authority_requires_written_dpp_designation
    (a : Section18Authorisation)
    (h : a.Valid)
    (hOffice : a.office = .seniorMemberDesignatedInWritingByDPP) :
    a.writtenDesignationByDPP := by
  rcases h.2 with hDpp | hSenior
  · have hFalse : False := by simpa [hOffice] using hDpp
    exact False.elim hFalse
  · exact hSenior.2

end DomesticViolenceAct
