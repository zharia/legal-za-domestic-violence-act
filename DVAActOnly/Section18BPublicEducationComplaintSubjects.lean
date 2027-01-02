import DVAActOnly.Section18BDirectives
import DVAActOnly.Functionary
import DVAActOnly.MemberOfSAPS
import DVAActOnly.PeaceOfficer

namespace DomesticViolenceAct

/-!
# DVA section 18B(2)(e): complete complaint-subject class bridge

The public-education topic includes institutions where complaints may be
lodged against a functionary, a member of SAPS, or a peace officer. These
three statutory subject classes are linked to their respective DVA section 1
qualifications. External professional, SAPS and peace-officer qualifications
remain opaque inputs. Institution identities and complaint procedures are
not invented or imported.
-/

inductive DVASection18BComplaintSubjectRoute
  | functionary
  | memberOfSAPS
  | peaceOfficer
  deriving DecidableEq, Repr

def dvaSection18BComplaintSubjectRoutes :
    List DVASection18BComplaintSubjectRoute :=
  [ .functionary, .memberOfSAPS, .peaceOfficer ]

theorem dva_s18b_has_three_public_education_complaint_subject_routes :
    dvaSection18BComplaintSubjectRoutes.length = 3 := by decide

structure DVASection18BComplaintSubjectFacts where
  personIdentity : Nat
  route : DVASection18BComplaintSubjectRoute
  functionaryEvidence : Option DVASection1FunctionaryDetailedEvidence
  memberOfSAPSEvidence : Option DVASection1MemberOfSAPSFact
  peaceOfficerEvidence : Option DVASection1PeaceOfficerFacts

def DVASection18BComplaintSubjectQualifies
    (f : DVASection18BComplaintSubjectFacts) : Prop :=
  match f.route with
  | .functionary =>
      ∃ evidence, f.functionaryEvidence = some evidence ∧
        evidence.personIdentity = f.personIdentity ∧
        DVASection1FunctionaryDetailedQualifies evidence
  | .memberOfSAPS =>
      ∃ evidence, f.memberOfSAPSEvidence = some evidence ∧
        evidence.personIdentity = f.personIdentity ∧
        DVASection1MemberOfSAPSQualifies evidence
  | .peaceOfficer =>
      ∃ evidence, f.peaceOfficerEvidence = some evidence ∧
        evidence.personIdentity = f.personIdentity ∧
        DVASection1PeaceOfficerQualifies evidence

structure DVASection18BPublicEducationComplaintInstitutionFacts where
  directiveContentFacts : DVASection18BDirectiveContentFacts
  complaintInstitutionAvailableFor :
    DVASection18BComplaintSubjectFacts → Prop

/-- The public-education minimum topic includes complaint institutions for
each person who satisfies one of the three DVA-defined subject classes. -/
def DVASection18BPublicEducationComplaintInstitutionsCompliant
    (f : DVASection18BPublicEducationComplaintInstitutionFacts) : Prop :=
  f.directiveContentFacts.requiredTopicProvided
      .publicEducationAndCommunicationInitiative ∧
    ∀ subject, DVASection18BComplaintSubjectQualifies subject →
      f.complaintInstitutionAvailableFor subject

theorem dva_s18b_2_e_public_education_covers_all_DVA_complaint_subject_classes
    (f : DVASection18BPublicEducationComplaintInstitutionFacts)
    (h : DVASection18BPublicEducationComplaintInstitutionsCompliant f)
    (subject : DVASection18BComplaintSubjectFacts)
    (hSubject : DVASection18BComplaintSubjectQualifies subject) :
    f.complaintInstitutionAvailableFor subject :=
  h.2 subject hSubject

private def s18b2eFunctionarySubject : DVASection18BComplaintSubjectFacts :=
  { personIdentity := 71
    route := .functionary
    functionaryEvidence := some
      { personIdentity := 71
        route := .socialWorker
        medicalPractitionerEvidence := none
        healthCarePersonnelEvidence := none
        socialWorkerEvidence := some
          { personIdentity := 71, qualifiesUnderReferencedDefinition := True }
        publicHealthEstablishmentOfficialEvidence := none
        educatorEvidence := none
        careGiverEvidence := none
        section2A1Designation := none }
    memberOfSAPSEvidence := none
    peaceOfficerEvidence := none }

private def s18b2eSAPSSubject : DVASection18BComplaintSubjectFacts :=
  { personIdentity := 72
    route := .memberOfSAPS
    functionaryEvidence := none
    memberOfSAPSEvidence := some
      { personIdentity := 72, qualifiesAsMemberUnderReferencedDefinition := True }
    peaceOfficerEvidence := none }

private def s18b2ePeaceOfficerSubject : DVASection18BComplaintSubjectFacts :=
  { personIdentity := 73
    route := .peaceOfficer
    functionaryEvidence := none
    memberOfSAPSEvidence := none
    peaceOfficerEvidence := some
      { personIdentity := 73, qualifiesAsPeaceOfficerUnderReferencedSection1 := True } }

example : DVASection18BComplaintSubjectQualifies s18b2eFunctionarySubject := by
  simp [DVASection18BComplaintSubjectQualifies,s18b2eFunctionarySubject,
    DVASection1FunctionaryDetailedQualifies,DVASection1SocialWorkerQualifies]

example : DVASection18BComplaintSubjectQualifies s18b2eSAPSSubject := by
  simp [DVASection18BComplaintSubjectQualifies,s18b2eSAPSSubject,
    DVASection1MemberOfSAPSQualifies]

example : DVASection18BComplaintSubjectQualifies s18b2ePeaceOfficerSubject := by
  simp [DVASection18BComplaintSubjectQualifies,s18b2ePeaceOfficerSubject,
    DVASection1PeaceOfficerQualifies]

example : DVASection18BPublicEducationComplaintInstitutionsCompliant
    { directiveContentFacts := { requiredTopicProvided := fun _ => True }
      complaintInstitutionAvailableFor := DVASection18BComplaintSubjectQualifies } := by
  constructor
  exact True.intro
  · intro subject hSubject
    exact hSubject

example : ¬ DVASection18BPublicEducationComplaintInstitutionsCompliant
    { directiveContentFacts :=
        { requiredTopicProvided := fun topic =>
            topic ≠ .publicEducationAndCommunicationInitiative }
      complaintInstitutionAvailableFor := DVASection18BComplaintSubjectQualifies } := by
  intro h
  exact h.1 rfl

example : ¬ DVASection18BPublicEducationComplaintInstitutionsCompliant
    { directiveContentFacts := { requiredTopicProvided := fun _ => True }
      complaintInstitutionAvailableFor := fun _ => False } := by
  intro h
  have hSubject : DVASection18BComplaintSubjectQualifies s18b2eSAPSSubject := by
    unfold DVASection18BComplaintSubjectQualifies s18b2eSAPSSubject
    exact ⟨{ personIdentity := 72
             qualifiesAsMemberUnderReferencedDefinition := True },
      rfl, rfl, True.intro⟩
  have hInstitution := h.2 s18b2eSAPSSubject hSubject
  exact hInstitution

example : ¬ DVASection18BComplaintSubjectQualifies
    { s18b2eFunctionarySubject with personIdentity := 99 } := by
  simp [DVASection18BComplaintSubjectQualifies,s18b2eFunctionarySubject,
    DVASection1FunctionaryDetailedQualifies,DVASection1SocialWorkerQualifies]

end DomesticViolenceAct
