import DomesticViolence.Definitions

namespace DomesticViolenceAct

/-- The ordinary section 4(1)(b)(i) filing channels. -/
inductive Section4OrdinaryLodgement
  | withCourtClerk
  | electronicCourtAddress
  deriving DecidableEq, Repr

/-- Section 4(1)(b)(ii): direct-to-court filing is a narrow urgent,
out-of-hours/non-court-day route, subject to judicial direction. -/
structure Section4UrgentDirectLodgement where
  urgent : Prop
  outsideOrdinaryCourtHoursOrNonCourtDay : Prop
  compliesWithCourtDirection : Prop

def Section4UrgentDirectLodgement.Permitted
    (f : Section4UrgentDirectLodgement) : Prop :=
  f.urgent ∧ f.outsideOrdinaryCourtHoursOrNonCourtDay ∧
    f.compliesWithCourtDirection

/-- Section 4(1)(a): any complainant may apply ex parte, using the
prescribed form and manner, to a court with jurisdiction. -/
structure Section4ApplicationFacts where
  applicantIsComplainant : Prop
  exParte : Prop
  prescribedForm : Prop
  prescribedManner : Prop
  courtHasJurisdiction : Prop

def Section4ApplicationPermitted (f : Section4ApplicationFacts) : Prop :=
  f.applicantIsComplainant ∧ f.exParte ∧ f.prescribedForm ∧
    f.prescribedManner ∧ f.courtHasJurisdiction

theorem section4_application_requires_ex_parte_and_prescribed_process
    (f : Section4ApplicationFacts) (h : Section4ApplicationPermitted f) :
    f.exParte ∧ f.prescribedForm ∧ f.prescribedManner := by
  exact ⟨h.2.1, h.2.2.1, h.2.2.2.1⟩

/-- Section 4(2): the clerk's information duty is triggered for an
unrepresented complainant or representative. The two subjects are cumulative. -/
structure Section4ClerkInformationFacts where
  complainantOrRepresentativeUnrepresented : Prop
  reliefExplained : Prop
  criminalComplaintRightExplained : Prop

def Section4ClerkInformationDuty
    (f : Section4ClerkInformationFacts) : Prop :=
  f.complainantOrRepresentativeUnrepresented →
    (f.reliefExplained ∧ f.criminalComplaintRightExplained)

theorem section4_unrepresented_applicant_receives_both_explanations
    (f : Section4ClerkInformationFacts)
    (hUnrepresented : f.complainantOrRepresentativeUnrepresented)
    (h : Section4ClerkInformationDuty f) :
    f.reliefExplained ∧ f.criminalComplaintRightExplained :=
  h hUnrepresented

/-- Section 4(5): out-of-hours consideration is discretionary, but its
statutory gateway is a reasonable belief, on information in the application,
that delay may expose the complainant to harm. -/
structure Section4UrgentConsiderationFacts where
  courtOutsideOrdinaryHoursOrNonCourtDay : Prop
  informationContainedInApplication : Prop
  reasonableBeliefOfHarmIfNotImmediate : Prop

def Section4UrgentConsiderationGateway
    (f : Section4UrgentConsiderationFacts) : Prop :=
  f.courtOutsideOrdinaryHoursOrNonCourtDay ∧
    f.informationContainedInApplication ∧
    f.reasonableBeliefOfHarmIfNotImmediate

theorem section4_urgent_consideration_requires_application_information
    (f : Section4UrgentConsiderationFacts)
    (h : Section4UrgentConsiderationGateway f) :
    f.informationContainedInApplication ∧
      f.reasonableBeliefOfHarmIfNotImmediate := ⟨h.2.1, h.2.2⟩

/-- Section 4(6) is permissive: knowledgeable persons' supporting affidavits
may accompany the application; their absence is not made a filing bar here. -/
structure Section4SupportingAffidavitFacts where
  personHasKnowledgeOfMatter : Prop
  affidavitAccompaniesApplication : Prop

def Section4SupportingAffidavitPermitted
    (f : Section4SupportingAffidavitFacts) : Prop :=
  f.personHasKnowledgeOfMatter ∧ f.affidavitAccompaniesApplication

/-- Section 4(7)(a): the clerk captures the application, accompanying
supporting affidavits and other prescribed information in the repository. -/
structure Section4RepositoryCaptureFacts where
  applicationCaptured : Prop
  supportingAffidavitsCaptured : Prop
  otherPrescribedInformationCaptured : Prop

def Section4RepositoryCaptureComplete
    (f : Section4RepositoryCaptureFacts) : Prop :=
  f.applicationCaptured ∧ f.supportingAffidavitsCaptured ∧
    f.otherPrescribedInformationCaptured

/-- Section 4(7)(b): the clerk immediately submits the ordinary-route
application and its supporting affidavits to the court. -/
structure Section4ImmediateSubmissionFacts where
  ordinarySection4Lodgement : Prop
  applicationSubmittedToCourt : Prop
  supportingAffidavitsSubmitted : Prop

def Section4ImmediateSubmissionCompliant
    (f : Section4ImmediateSubmissionFacts) : Prop :=
  f.ordinarySection4Lodgement →
    (f.applicationSubmittedToCourt ∧ f.supportingAffidavitsSubmitted)

theorem section4_clerk_must_immediately_submit_application_and_affidavits
    (f : Section4ImmediateSubmissionFacts)
    (hOrdinary : f.ordinarySection4Lodgement)
    (h : Section4ImmediateSubmissionCompliant f) :
    f.applicationSubmittedToCourt ∧ f.supportingAffidavitsSubmitted :=
  h hOrdinary

end DomesticViolenceAct
