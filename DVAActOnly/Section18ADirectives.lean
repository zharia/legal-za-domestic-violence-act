import DVAActOnly.ClerkOfCourt
import DVAActOnly.DirectorGeneral
import DVAActOnly.Minister

namespace DomesticViolenceAct

/-!
# DVA section 18A: directives for clerks of court

Section 18A was inserted by Act 14 of 2021, s 24. Its commencement is
proclamation-dependent and not established by permitted Act text. This
module therefore takes operative status as an explicit input.
Directive text and external disciplinary procedures remain opaque.
-/

inductive DVASection18ADirectiveAction
  | issue
  | amend
  | withdraw
  deriving DecidableEq, Repr

structure DVASection18ADirectiveEventFacts where
  section18AOperative : Prop
  action : DVASection18ADirectiveAction
  eventOccurs : Prop
  directorGeneralOffice : DVASection1DirectorGeneralOffice
  directorGeneralPerformsAction : Prop
  directiveRequiresClerksOfCourtToComply : Prop
  directiveAppliesToClerkFunctionsUnderThisAct : Prop
  directivesPublishedInGazette : Prop
  ministerFacts : DVASection1MinisterFacts
  ministerSubmittingIdentity : Nat
  ministerSubmittedDirectivesToParliament : Prop
  submissionBeforeDirectivesTakeEffect : Prop
  disciplinaryStepsAdequateForClerk : DVASection1ClerkOfCourtFacts → Prop

/-- If a section 18A directive event occurs, the provision must be operative
and the statutory manner applies. No proclamation-derived commencement date
is inferred. Issue, amendment and withdrawal share the same requirements. -/
def DVASection18ADirectiveEventCompliant
    (f : DVASection18ADirectiveEventFacts) : Prop :=
  f.eventOccurs →
    f.section18AOperative ∧
      (f.directorGeneralOffice =
          .justiceAndConstitutionalDevelopment ∧
        f.directorGeneralPerformsAction ∧
        f.directiveRequiresClerksOfCourtToComply ∧
        f.directiveAppliesToClerkFunctionsUnderThisAct ∧
        f.directivesPublishedInGazette ∧
        DVASection1MinisterQualifies f.ministerFacts ∧
        f.ministerSubmittingIdentity = f.ministerFacts.personIdentity ∧
        f.ministerSubmittedDirectivesToParliament ∧
        f.submissionBeforeDirectivesTakeEffect ∧
        ∀ clerkFacts, DVASection1ClerkOfCourtQualifies clerkFacts →
          f.disciplinaryStepsAdequateForClerk clerkFacts)

theorem dva_s18a_directive_event_requires_director_general_and_publication
    (f : DVASection18ADirectiveEventFacts)
    (h : DVASection18ADirectiveEventCompliant f)
    (hEvent : f.eventOccurs) :
    f.section18AOperative ∧
    f.directorGeneralOffice =
        .justiceAndConstitutionalDevelopment ∧
      f.directorGeneralPerformsAction ∧
      f.directiveRequiresClerksOfCourtToComply ∧
      f.directiveAppliesToClerkFunctionsUnderThisAct ∧
      f.directivesPublishedInGazette :=
  by
    rcases h hEvent with
      ⟨hOperative,hOffice,hAction,hClerks,hScope,hGazette,_,_,_,_,_⟩
    exact ⟨hOperative,hOffice,hAction,hClerks,hScope,hGazette⟩

theorem dva_s18a_submission_must_precede_effect_and_include_disciplinary_provision
    (f : DVASection18ADirectiveEventFacts)
    (h : DVASection18ADirectiveEventCompliant f)
    (hEvent : f.eventOccurs) :
    f.section18AOperative ∧
      f.ministerSubmittingIdentity = f.ministerFacts.personIdentity ∧
      f.ministerSubmittedDirectivesToParliament ∧
      f.submissionBeforeDirectivesTakeEffect ∧
      (∀ clerkFacts, DVASection1ClerkOfCourtQualifies clerkFacts →
        f.disciplinaryStepsAdequateForClerk clerkFacts) := by
  rcases h hEvent with
    ⟨hOperative, _, _, _, _, _, hMinister, hMinisterIdentity, hSubmitted, hBefore, hDiscipline⟩
  exact ⟨hOperative,hMinisterIdentity,hSubmitted,hBefore,hDiscipline⟩

theorem dva_s18a_disciplinary_steps_cover_every_DVA_defined_clerk
    (f : DVASection18ADirectiveEventFacts)
    (h : DVASection18ADirectiveEventCompliant f)
    (hEvent : f.eventOccurs) :
    f.section18AOperative ∧
      ∀ clerkFacts, DVASection1ClerkOfCourtQualifies clerkFacts →
      f.disciplinaryStepsAdequateForClerk clerkFacts := by
  rcases h hEvent with
    ⟨hOperative, _, _, _, _, _, _, _, _, _, hDiscipline⟩
  exact ⟨hOperative,hDiscipline⟩

private def s18AMinister : DVASection1MinisterFacts :=
  { personIdentity := 18
    isCabinetMember := True
    responsibleForAdministrationOfJustice := True }

private def s18AIssuance : DVASection18ADirectiveEventFacts :=
  { section18AOperative := True
    action := .issue
    eventOccurs := True
    directorGeneralOffice := .justiceAndConstitutionalDevelopment
    directorGeneralPerformsAction := True
    directiveRequiresClerksOfCourtToComply := True
    directiveAppliesToClerkFunctionsUnderThisAct := True
    directivesPublishedInGazette := True
    ministerFacts := s18AMinister
    ministerSubmittingIdentity := 18
    ministerSubmittedDirectivesToParliament := True
    submissionBeforeDirectivesTakeEffect := True
    disciplinaryStepsAdequateForClerk := fun _ => True }

example : DVASection18ADirectiveEventCompliant s18AIssuance := by
  simp [DVASection18ADirectiveEventCompliant,s18AIssuance,
    s18AMinister,DVASection1MinisterQualifies]

example : DVASection18ADirectiveEventCompliant
    { s18AIssuance with action := .amend } := by
  simp [DVASection18ADirectiveEventCompliant,s18AIssuance,
    s18AMinister,DVASection1MinisterQualifies]

example : DVASection18ADirectiveEventCompliant
    { s18AIssuance with action := .withdraw } := by
  simp [DVASection18ADirectiveEventCompliant,s18AIssuance,
    s18AMinister,DVASection1MinisterQualifies]

example : ¬ DVASection18ADirectiveEventCompliant
    { s18AIssuance with section18AOperative := False } := by
  simp [DVASection18ADirectiveEventCompliant,s18AIssuance,
    s18AMinister,DVASection1MinisterQualifies]

example : ¬ DVASection18ADirectiveEventCompliant
    { s18AIssuance with directivesPublishedInGazette := False } := by
  simp [DVASection18ADirectiveEventCompliant,s18AIssuance,
    s18AMinister,DVASection1MinisterQualifies]

example : ¬ DVASection18ADirectiveEventCompliant
    { s18AIssuance with directiveAppliesToClerkFunctionsUnderThisAct := False } := by
  simp [DVASection18ADirectiveEventCompliant,s18AIssuance,
    s18AMinister,DVASection1MinisterQualifies]

example : ¬ DVASection18ADirectiveEventCompliant
    { s18AIssuance with
      ministerSubmittingIdentity := 19 } := by
  simp [DVASection18ADirectiveEventCompliant,s18AIssuance,
    s18AMinister,DVASection1MinisterQualifies]

example : ¬ DVASection18ADirectiveEventCompliant
    { s18AIssuance with
      ministerSubmittedDirectivesToParliament := False } := by
  simp [DVASection18ADirectiveEventCompliant,s18AIssuance,
    s18AMinister,DVASection1MinisterQualifies]

example : ¬ DVASection18ADirectiveEventCompliant
    { s18AIssuance with
      submissionBeforeDirectivesTakeEffect := False } := by
  simp [DVASection18ADirectiveEventCompliant,s18AIssuance,
    s18AMinister,DVASection1MinisterQualifies]

example : ¬ DVASection18ADirectiveEventCompliant
    { s18AIssuance with
      disciplinaryStepsAdequateForClerk := fun _ => False } := by
  intro h
  have hEvent :
      ( { s18AIssuance with
          disciplinaryStepsAdequateForClerk := fun _ => False } :
        DVASection18ADirectiveEventFacts).eventOccurs := by
    simp [s18AIssuance]
  have hCoverage :=
    dva_s18a_disciplinary_steps_cover_every_DVA_defined_clerk
      { s18AIssuance with
        disciplinaryStepsAdequateForClerk := fun _ => False }
      h hEvent
  have hAssistantClerk : DVASection1ClerkOfCourtQualifies
      { personIdentity := 19
        role := .assistantClerk
        appointedUnderReferencedMagistratesCourtsActSection13 := True } := by
    simp [DVASection1ClerkOfCourtQualifies]
  exact hCoverage.2 _ hAssistantClerk

example : DVASection18ADirectiveEventCompliant
    { s18AIssuance with
      section18AOperative := False
      eventOccurs := False
      directorGeneralPerformsAction := False
      directiveRequiresClerksOfCourtToComply := False
      directiveAppliesToClerkFunctionsUnderThisAct := False
      directivesPublishedInGazette := False
      ministerSubmittedDirectivesToParliament := False
      submissionBeforeDirectivesTakeEffect := False
      disciplinaryStepsAdequateForClerk := fun _ => False } := by
  simp [DVASection18ADirectiveEventCompliant,s18AIssuance]

end DomesticViolenceAct
