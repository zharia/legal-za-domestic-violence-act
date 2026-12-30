import DVAActOnly.Functionary
import DVAActOnly.Complainant
import DVAActOnly.RespondentAttribution
import DVAActOnly.RespondentComplainantLink
import DVAActOnly.ClerkConsumers
import DVAActOnly.Court
import DVAActOnly.Section12Jurisdiction

namespace DomesticViolenceAct

/-!
# DVA section 4(1)(a): complainant's protection-order application

The applicant must be a person qualifying as a complainant under the DVA's
own section 1 definition. The prescribed form and manner are retained as
opaque statutory conditions; their contents are not modelled.
-/

structure DVASection4DirectApplicationFacts where
  applicantIdentity : Nat
  complainantEvidence : DVASection1ComplainantEvidence
  applicationMade : Prop
  applicationMadeExParte : Prop
  prescribedFormAndMannerRequirementSatisfied : Prop

def DVASection4DirectApplicationPermitted
    (f : DVASection4DirectApplicationFacts) : Prop :=
  DVASection1ComplainantQualifies f.complainantEvidence ∧
  DVASection1ComplainantPersonIdentity f.complainantEvidence =
    f.applicantIdentity ∧
  f.applicationMade ∧
  f.applicationMadeExParte ∧
  f.prescribedFormAndMannerRequirementSatisfied

theorem dva_s4_1_a_applicant_must_qualify_as_DVA_complainant
    (f : DVASection4DirectApplicationFacts)
    (h : DVASection4DirectApplicationPermitted f) :
    DVASection1ComplainantQualifies f.complainantEvidence :=
  h.1

theorem dva_s4_1_a_binds_applicant_to_actual_complainant
    (f : DVASection4DirectApplicationFacts)
    (h : DVASection4DirectApplicationPermitted f) :
    DVASection1ComplainantPersonIdentity f.complainantEvidence =
      f.applicantIdentity :=
  h.2.1

theorem dva_s4_1_a_requires_ex_parte_and_prescribed_form_and_manner
    (f : DVASection4DirectApplicationFacts)
    (h : DVASection4DirectApplicationPermitted f) :
    f.applicationMadeExParte ∧
      f.prescribedFormAndMannerRequirementSatisfied :=
  ⟨h.2.2.2.1,h.2.2.2.2⟩

/-!
# DVA section 4(1)(b): application lodgement routes

The three statutory routes are the clerk, electronic submission to an
electronic address of the court having jurisdiction, and (only for an urgent
application outside ordinary hours or on a non-ordinary court day) direct
submission to the court subject to any court direction. Jurisdiction consumes
the DVA's own section 12 model.
-/

structure DVASection4ApplicationLodgementDefinitionLinkFacts where
  applicationFacts : DVASection4DirectApplicationFacts
  lodgementFacts : DVASection4ApplicationLodgementFacts
  jurisdictionFacts : DVASection12JurisdictionFacts
  applicationIdentity : Nat
  lodgementApplicationIdentity : Nat
  destinationCourtIdentity : Nat
  clerkCourtIdentity : Nat
  electronicAddressCourtIdentity : Nat
  directSubmissionCourtIdentity : Nat

def DVASection4LodgementDestinationMatchesCourt
    (f : DVASection4ApplicationLodgementDefinitionLinkFacts) : Prop :=
  match f.lodgementFacts.route with
  | .withClerk => f.clerkCourtIdentity = f.destinationCourtIdentity
  | .electronically =>
      f.electronicAddressCourtIdentity = f.destinationCourtIdentity
  | .urgentDirectToCourt =>
      f.directSubmissionCourtIdentity = f.destinationCourtIdentity

def DVASection4ApplicationLodgementDefinitionLinked
    (f : DVASection4ApplicationLodgementDefinitionLinkFacts) : Prop :=
  DVASection4DirectApplicationPermitted f.applicationFacts ∧
  DVASection4ApplicationLodgementQualifies f.lodgementFacts ∧
  DVASection12CourtHasJurisdiction f.jurisdictionFacts ∧
  f.jurisdictionFacts.courtFacts.courtIdentity =
    f.destinationCourtIdentity ∧
  f.applicationIdentity = f.lodgementApplicationIdentity ∧
  DVASection4LodgementDestinationMatchesCourt f

theorem dva_s4_1_b_lodgement_requires_s12_jurisdiction_and_same_court
    (f : DVASection4ApplicationLodgementDefinitionLinkFacts)
    (h : DVASection4ApplicationLodgementDefinitionLinked f) :
    DVASection12CourtHasJurisdiction f.jurisdictionFacts ∧
    f.jurisdictionFacts.courtFacts.courtIdentity =
      f.destinationCourtIdentity := by
  rcases h with ⟨_,_,hJurisdiction,hCourtIdentity,_,_⟩
  exact ⟨hJurisdiction,hCourtIdentity⟩

theorem dva_s4_1_b_lodgement_keeps_same_application_and_destination
    (f : DVASection4ApplicationLodgementDefinitionLinkFacts)
    (h : DVASection4ApplicationLodgementDefinitionLinked f) :
    f.applicationIdentity = f.lodgementApplicationIdentity ∧
    DVASection4LodgementDestinationMatchesCourt f := by
  rcases h with ⟨_,_,_,_,hSameApplication,hDestination⟩
  exact ⟨hSameApplication,hDestination⟩

/-!
# DVA section 4(7)(b): clerk submission of the lodged application

The clerk's immediate submission duty is composed with the same application
that passed the s 4(1)(b) lodgement/jurisdiction gateway. The submission
record must name the same application and court, and all supporting
affidavits in the application record must be forwarded.
-/

structure DVASection4ClerkSubmissionApplicationLinkFacts where
  lodgementLink : DVASection4ApplicationLodgementDefinitionLinkFacts
  submissionFacts : DVASection4ClerkSubmissionFacts
  submissionApplicationIdentity : Nat
  submissionCourtIdentity : Nat

def DVASection4ClerkSubmissionApplicationLinked
    (f : DVASection4ClerkSubmissionApplicationLinkFacts) : Prop :=
  DVASection4ApplicationLodgementDefinitionLinked f.lodgementLink ∧
  DVASection4ClerkSubmissionDutySatisfied f.submissionFacts ∧
  f.submissionFacts.applicationReferredUnderSection4_1_b_i ∧
  f.submissionApplicationIdentity = f.lodgementLink.applicationIdentity ∧
  f.submissionCourtIdentity =
    f.lodgementLink.destinationCourtIdentity

theorem dva_s4_7_b_submission_binds_same_application_and_court
    (f : DVASection4ClerkSubmissionApplicationLinkFacts)
    (h : DVASection4ClerkSubmissionApplicationLinked f) :
    f.submissionApplicationIdentity = f.lodgementLink.applicationIdentity ∧
    f.submissionCourtIdentity =
      f.lodgementLink.destinationCourtIdentity :=
  ⟨h.2.2.2.1,h.2.2.2.2⟩

theorem dva_s4_7_b_submission_is_immediate_and_includes_supporting_affidavits
    (f : DVASection4ClerkSubmissionApplicationLinkFacts)
    (h : DVASection4ClerkSubmissionApplicationLinked f) :
    f.submissionFacts.applicationSubmittedToCourt ∧
    f.submissionFacts.applicationSubmittedImmediately ∧
    (∀ affidavit,
      affidavit ∈ f.submissionFacts.supportingAffidavitIdentities →
        affidavit ∈ f.submissionFacts.submittedSupportingAffidavitIdentities) :=
  h.2.1.2.2 h.2.2.1

/-- A selected s 12 territorial basis must belong to the same party named
by the application. Cause-of-action location is an independent basis and
does not denote either party's residence, study, business or employment. -/
def DVASection4JurisdictionBasisPersonMatches
    (basis : DVASection12JurisdictionBasis)
    (connectingPersonIdentity complainantIdentity respondentIdentity : Nat) : Prop :=
  match basis with
  | .complainantPermanentResidence | .complainantTemporaryResidence
  | .complainantStudy | .complainantBusiness | .complainantEmployment =>
      connectingPersonIdentity = complainantIdentity
  | .respondentResidence | .respondentPermanentResidence
  | .respondentTemporaryResidence | .respondentStudy
  | .respondentBusiness | .respondentEmployment =>
      connectingPersonIdentity = respondentIdentity
  | .causeOfAction => True


structure DVASection4DirectApplicationJurisdictionIdentityLinkFacts where
  lodgementLink : DVASection4ApplicationLodgementDefinitionLinkFacts
  jurisdictionConnectingBasis : DVASection12JurisdictionBasis
  jurisdictionConnectingPersonIdentity : Nat

def DVASection4DirectApplicationJurisdictionIdentityLinked
    (f : DVASection4DirectApplicationJurisdictionIdentityLinkFacts) : Prop :=
  DVASection4ApplicationLodgementDefinitionLinked f.lodgementLink ∧
  DVASection12BasisAllowed f.lodgementLink.jurisdictionFacts.textVersion
    f.jurisdictionConnectingBasis ∧
  f.lodgementLink.jurisdictionFacts.connectingBasisMatchesCourtArea
    f.jurisdictionConnectingBasis ∧
  DVASection4JurisdictionBasisPersonMatches
    f.jurisdictionConnectingBasis f.jurisdictionConnectingPersonIdentity
    (DVASection1ComplainantPersonIdentity
      f.lodgementLink.applicationFacts.complainantEvidence)
    (DVASection1ComplainantPrimaryRespondentIdentity
      f.lodgementLink.applicationFacts.complainantEvidence)

theorem dva_s4_1_b_direct_jurisdiction_basis_binds_same_party_identity
    (f : DVASection4DirectApplicationJurisdictionIdentityLinkFacts)
    (h : DVASection4DirectApplicationJurisdictionIdentityLinked f) :
    DVASection4JurisdictionBasisPersonMatches
      f.jurisdictionConnectingBasis f.jurisdictionConnectingPersonIdentity
      (DVASection1ComplainantPersonIdentity
        f.lodgementLink.applicationFacts.complainantEvidence)
      (DVASection1ComplainantPrimaryRespondentIdentity
        f.lodgementLink.applicationFacts.complainantEvidence) :=
  h.2.2.2


/-!
# DVA section 4(5): consideration outside ordinary court hours

This is an eligibility power, not a duty to hear every application outside
ordinary hours. The statutory belief must arise from information in the
application and concern harm to the same DVA-defined complainant if the
application is not dealt with immediately.
-/

structure DVASection4OutsideHoursConsiderationFacts where
  applicationFacts : DVASection4DirectApplicationFacts
  courtFacts : DVASection1CourtFacts
  courtIdentity : Nat
  applicationCourtIdentity : Nat
  applicationIdentity : Nat
  considerationApplicationIdentity : Nat
  assessmentCourtIdentity : Nat
  assessmentComplainantIdentity : Nat
  informationInApplicationSupportsReasonableBeliefOfHarm : Prop
  courtSatisfiedReasonableBeliefOfHarm : Prop
  complainantSufferingOrMaySufferHarm : Prop
  harmIfApplicationNotDealtWithImmediately : Prop
  considerationOutsideOrdinaryCourtHours : Prop
  considerationOnNonOrdinaryCourtDay : Prop

def DVASection4OutsideHoursConsiderationAvailable
    (f : DVASection4OutsideHoursConsiderationFacts) : Prop :=
  DVASection4DirectApplicationPermitted f.applicationFacts ∧
  DVASection1CourtQualifies f.courtFacts ∧
  f.courtFacts.courtIdentity = f.courtIdentity ∧
  f.applicationCourtIdentity = f.courtIdentity ∧
  f.applicationIdentity = f.considerationApplicationIdentity ∧
  f.assessmentCourtIdentity = f.courtIdentity ∧
  f.assessmentComplainantIdentity =
    DVASection1ComplainantPersonIdentity f.applicationFacts.complainantEvidence ∧
  f.informationInApplicationSupportsReasonableBeliefOfHarm ∧
  f.courtSatisfiedReasonableBeliefOfHarm ∧
  f.complainantSufferingOrMaySufferHarm ∧
  f.harmIfApplicationNotDealtWithImmediately ∧
  (f.considerationOutsideOrdinaryCourtHours ∨
    f.considerationOnNonOrdinaryCourtDay)

theorem dva_s4_5_outside_hours_power_requires_qualified_court_and_same_application_court
    (f : DVASection4OutsideHoursConsiderationFacts)
    (h : DVASection4OutsideHoursConsiderationAvailable f) :
    DVASection1CourtQualifies f.courtFacts ∧
      f.courtFacts.courtIdentity = f.courtIdentity ∧
      f.applicationCourtIdentity = f.courtIdentity :=
  by
    rcases h with ⟨_,hCourt,hCourtIdentity,hApplicationCourtIdentity,
      hSameApplication,hAssessmentCourt,_,_,_,_,_,_⟩
    exact ⟨hCourt,hCourtIdentity,hApplicationCourtIdentity⟩

theorem dva_s4_5_requires_application_information_and_immediate_harm_basis
    (f : DVASection4OutsideHoursConsiderationFacts)
    (h : DVASection4OutsideHoursConsiderationAvailable f) :
    f.informationInApplicationSupportsReasonableBeliefOfHarm ∧
      f.courtSatisfiedReasonableBeliefOfHarm ∧
      f.complainantSufferingOrMaySufferHarm ∧
      f.harmIfApplicationNotDealtWithImmediately :=
  by
    rcases h with ⟨_,_,_,_,_,_,_,hInformation,hCourtSatisfied,
      hComplainantHarm,hImmediateHarm,_⟩
    exact ⟨hInformation,hCourtSatisfied,hComplainantHarm,hImmediateHarm⟩


theorem dva_s4_5_consideration_binds_same_application_court_and_complainant
    (f : DVASection4OutsideHoursConsiderationFacts)
    (h : DVASection4OutsideHoursConsiderationAvailable f) :
    f.applicationIdentity = f.considerationApplicationIdentity ∧
    f.assessmentCourtIdentity = f.courtIdentity ∧
    f.assessmentComplainantIdentity =
      DVASection1ComplainantPersonIdentity f.applicationFacts.complainantEvidence := by
  rcases h with ⟨_,_,_,_,hApplication,hCourt,hComplainant,_,_,_,_,_⟩
  exact ⟨hApplication,hCourt,hComplainant⟩


/-!
# DVA section 4(5) — consideration joined to the same lodged application

The out-of-hours consideration power is joined to the same direct
s 4(1)(b) application and destination court. This does not make consideration
mandatory and does not extend the s 4(1) cross-reference to the independent
s 4(4) child route.
-/

structure DVASection4OutsideHoursApplicationLinkFacts where
  considerationFacts : DVASection4OutsideHoursConsiderationFacts
  lodgementLink : DVASection4DirectApplicationJurisdictionIdentityLinkFacts

def DVASection4OutsideHoursApplicationLinked
    (f : DVASection4OutsideHoursApplicationLinkFacts) : Prop :=
  DVASection4OutsideHoursConsiderationAvailable f.considerationFacts ∧
  DVASection4DirectApplicationJurisdictionIdentityLinked f.lodgementLink ∧
  f.considerationFacts.applicationIdentity =
    f.lodgementLink.lodgementLink.applicationIdentity ∧
  f.considerationFacts.courtIdentity =
    f.lodgementLink.lodgementLink.destinationCourtIdentity ∧
  DVASection1ComplainantPersonIdentity
    f.considerationFacts.applicationFacts.complainantEvidence =
  DVASection1ComplainantPersonIdentity
    f.lodgementLink.lodgementLink.applicationFacts.complainantEvidence

theorem dva_s4_5_consideration_is_for_same_lodged_application_and_court
    (f : DVASection4OutsideHoursApplicationLinkFacts)
    (h : DVASection4OutsideHoursApplicationLinked f) :
    f.considerationFacts.applicationIdentity =
      f.lodgementLink.lodgementLink.applicationIdentity ∧
    f.considerationFacts.courtIdentity =
      f.lodgementLink.lodgementLink.destinationCourtIdentity := by
  exact ⟨h.2.2.1,h.2.2.2.1⟩

/-!
# DVA section 4(6): supporting affidavits

The provision is permissive: an affidavit may accompany the application.
It does not require an affidavit in every application. Where one accompanies
the application, its deponent must have knowledge of the matter concerned.
-/

structure DVASection4SupportingAffidavitFacts where
  applicationIdentity : Nat
  affidavitIdentity : Nat
  affiantIdentity : Nat
  affiantHasKnowledgeOfMatter : Prop
  affidavitAccompaniesApplication : Prop

def DVASection4SupportingAffidavitMayAccompany
    (f : DVASection4SupportingAffidavitFacts) : Prop :=
  f.affidavitAccompaniesApplication →
    f.affiantHasKnowledgeOfMatter

structure DVASection4SupportingAffidavitApplicationLinkFacts where
  applicationIdentity : Nat
  applicationWasMade : Prop
  affidavitFacts : DVASection4SupportingAffidavitFacts

def DVASection4SupportingAffidavitApplicationLinked
    (f : DVASection4SupportingAffidavitApplicationLinkFacts) : Prop :=
  f.applicationWasMade ∧
  f.affidavitFacts.applicationIdentity = f.applicationIdentity ∧
  DVASection4SupportingAffidavitMayAccompany f.affidavitFacts

theorem dva_s4_6_accompanying_affidavit_requires_knowledge_of_matter
    (f : DVASection4SupportingAffidavitApplicationLinkFacts)
    (h : DVASection4SupportingAffidavitApplicationLinked f)
    (hAccompanies : f.affidavitFacts.affidavitAccompaniesApplication) :
    f.affidavitFacts.affiantHasKnowledgeOfMatter :=
  h.2.2 hAccompanies

theorem dva_s4_6_affidavit_is_linked_to_same_application
    (f : DVASection4SupportingAffidavitApplicationLinkFacts)
    (h : DVASection4SupportingAffidavitApplicationLinked f) :
    f.affidavitFacts.applicationIdentity = f.applicationIdentity :=
  h.2.1

/-- An application remains valid when no supporting affidavit accompanies it:
s 4(6) is permissive, not a universal affidavit prerequisite. -/
example (applicationIdentity : Nat) :
    DVASection4SupportingAffidavitApplicationLinked
      { applicationIdentity := applicationIdentity
        applicationWasMade := True
        affidavitFacts := {
          applicationIdentity := applicationIdentity
          affidavitIdentity := 2
          affiantIdentity := 3
          affiantHasKnowledgeOfMatter := False
          affidavitAccompaniesApplication := False } } := by
  simp [DVASection4SupportingAffidavitApplicationLinked,
    DVASection4SupportingAffidavitMayAccompany]

/-- A knowledgeable deponent's affidavit may accompany the same application. -/
example (applicationIdentity : Nat) :
    DVASection4SupportingAffidavitApplicationLinked
      { applicationIdentity := applicationIdentity
        applicationWasMade := True
        affidavitFacts := {
          applicationIdentity := applicationIdentity
          affidavitIdentity := 2
          affiantIdentity := 3
          affiantHasKnowledgeOfMatter := True
          affidavitAccompaniesApplication := True } } := by
  simp [DVASection4SupportingAffidavitApplicationLinked,
    DVASection4SupportingAffidavitMayAccompany]

/-- An accompanying affidavit from a person without knowledge is rejected. -/
example (applicationIdentity : Nat) :
    ¬ DVASection4SupportingAffidavitApplicationLinked
      { applicationIdentity := applicationIdentity
        applicationWasMade := True
        affidavitFacts := {
          applicationIdentity := applicationIdentity
          affidavitIdentity := 2
          affiantIdentity := 3
          affiantHasKnowledgeOfMatter := False
          affidavitAccompaniesApplication := True } } := by
  simp [DVASection4SupportingAffidavitApplicationLinked,
    DVASection4SupportingAffidavitMayAccompany]

/-- An affidavit for another application cannot be attached to this one. -/
example (applicationIdentity : Nat) :
    ¬ DVASection4SupportingAffidavitApplicationLinked
      { applicationIdentity := applicationIdentity
        applicationWasMade := True
        affidavitFacts := {
          applicationIdentity := applicationIdentity + 1
          affidavitIdentity := 2
          affiantIdentity := 3
          affiantHasKnowledgeOfMatter := True
          affidavitAccompaniesApplication := True } } := by
  simp [DVASection4SupportingAffidavitApplicationLinked,
    DVASection4SupportingAffidavitMayAccompany]

/-!
# DVA section 4(3)–(4): applications on behalf of complainants and child applications

Section 4(3)(a) permits an application on behalf of a complainant by a
functionary or another person with a material interest in the complainant's
wellbeing. Section 4(3)(b) requires written consent, subject to its two
stated exceptions. Section 4(4) separately permits any child, or any person
on behalf of a child, to apply without consent or assistance of a parent,
guardian or any other person.

Only the DVA's own child and functionary definitions are consumed. The
court's best-interests and inability opinions remain facts required by the
DVA text; no external consent or guardianship law is imported.
-/

inductive DVASection4OnBehalfApplicantRoute
  | functionary
  | otherPersonWithMaterialInterest
  deriving DecidableEq, Repr

structure DVASection4ChildComplainantFacts where
  complainantIdentity : Nat
  ageInYears : Nat

structure DVASection4OnBehalfApplicationFacts where
  complainantIdentity : Nat
  applicantIdentity : Nat
  applicantRoute : DVASection4OnBehalfApplicantRoute
  functionaryEvidence : Option DVASection1FunctionaryDetailedEvidence
  otherPersonHasMaterialInterestInComplainantWellbeing : Prop
  writtenConsentOfComplainant : Prop
  childComplainantEvidence : Option DVASection4ChildComplainantFacts
  courtConsidersApplicationInChildBestInterests : Prop
  courtConsidersComplainantUnableToProvideRequiredConsent : Prop

def DVASection4OnBehalfApplicantQualifies
    (f : DVASection4OnBehalfApplicationFacts) : Prop :=
  match f.applicantRoute with
  | .functionary =>
      ∃ functionaryFacts,
        f.functionaryEvidence = some functionaryFacts ∧
        functionaryFacts.personIdentity = f.applicantIdentity ∧
        DVASection1FunctionaryDetailedQualifies functionaryFacts
  | .otherPersonWithMaterialInterest =>
      f.otherPersonHasMaterialInterestInComplainantWellbeing

def DVASection4ChildBestInterestsConsentException
    (f : DVASection4OnBehalfApplicationFacts) : Prop :=
  ∃ childFacts,
    f.childComplainantEvidence = some childFacts ∧
    childFacts.complainantIdentity = f.complainantIdentity ∧
    DVASection1Child childFacts.ageInYears ∧
    f.courtConsidersApplicationInChildBestInterests

def DVASection4OnBehalfConsentRequirementSatisfied
    (f : DVASection4OnBehalfApplicationFacts) : Prop :=
  f.writtenConsentOfComplainant ∨
  DVASection4ChildBestInterestsConsentException f ∨
  f.courtConsidersComplainantUnableToProvideRequiredConsent

def DVASection4OnBehalfApplicationQualifies
    (f : DVASection4OnBehalfApplicationFacts) : Prop :=
  DVASection4OnBehalfApplicantQualifies f ∧
  DVASection4OnBehalfConsentRequirementSatisfied f

/-- Section 4(3) uses the DVA-defined complainant class. The
identity is the actual complainant: for the child-in-care extension it is
the child, while the primary complainant remains the qualifying person
whose care relationship supports that extension. -/
structure DVASection4OnBehalfComplainantDefinitionLinkFacts where
  applicationFacts : DVASection4OnBehalfApplicationFacts
  complainantEvidence : DVASection1ComplainantEvidence

def DVASection4OnBehalfComplainantDefinitionLinked
    (f : DVASection4OnBehalfComplainantDefinitionLinkFacts) : Prop :=
  DVASection4OnBehalfApplicationQualifies f.applicationFacts ∧
  DVASection1ComplainantQualifies f.complainantEvidence ∧
  DVASection1ComplainantPersonIdentity f.complainantEvidence =
    f.applicationFacts.complainantIdentity

theorem dva_s4_3_on_behalf_application_consumes_DVA_complainant_definition
    (f : DVASection4OnBehalfComplainantDefinitionLinkFacts)
    (h : DVASection4OnBehalfComplainantDefinitionLinked f) :
    DVASection4OnBehalfApplicationQualifies f.applicationFacts ∧
    DVASection1ComplainantQualifies f.complainantEvidence :=
  ⟨h.1,h.2.1⟩

theorem dva_s4_3_on_behalf_application_binds_actual_complainant_identity
    (f : DVASection4OnBehalfComplainantDefinitionLinkFacts)
    (h : DVASection4OnBehalfComplainantDefinitionLinked f) :
    DVASection1ComplainantPersonIdentity f.complainantEvidence =
      f.applicationFacts.complainantIdentity :=
  h.2.2

theorem dva_s4_3_on_behalf_requires_functionary_or_material_interest
    (f : DVASection4OnBehalfApplicationFacts)
    (h : DVASection4OnBehalfApplicationQualifies f) :
    DVASection4OnBehalfApplicantQualifies f :=
  h.1

theorem dva_s4_3_functionary_applicant_requires_same_applicant_identity
    (f : DVASection4OnBehalfApplicationFacts)
    (h : DVASection4OnBehalfApplicantQualifies f)
    (hRoute : f.applicantRoute = .functionary) :
    ∃ functionaryFacts,
      f.functionaryEvidence = some functionaryFacts ∧
      functionaryFacts.personIdentity = f.applicantIdentity ∧
      DVASection1FunctionaryDetailedQualifies functionaryFacts := by
  simpa [DVASection4OnBehalfApplicantQualifies,hRoute] using h

theorem dva_s4_3_care_giver_functionary_applicant_binds_same_applicant
    (f : DVASection4OnBehalfApplicationFacts)
    (h : DVASection4OnBehalfApplicationQualifies f)
    (hApplicantRoute : f.applicantRoute = .functionary)
    (functionaryFacts : DVASection1FunctionaryDetailedEvidence)
    (hEvidence : f.functionaryEvidence = some functionaryFacts)
    (hRoute : functionaryFacts.route = .careGiver) :
    functionaryFacts.personIdentity = f.applicantIdentity ∧
    ∃ careGiverFacts,
      functionaryFacts.careGiverEvidence = some careGiverFacts ∧
      careGiverFacts.personIdentity = f.applicantIdentity ∧
      DVASection1CareGiverQualifies careGiverFacts := by
  have hApplicant :
      functionaryFacts.personIdentity = f.applicantIdentity ∧
      DVASection1FunctionaryDetailedQualifies functionaryFacts := by
    simpa [DVASection4OnBehalfApplicantQualifies,hApplicantRoute,hEvidence] using h.1
  rcases dva_s1_functionary_care_giver_uses_DVA_care_giver_definition
      functionaryFacts hRoute hApplicant.2 with
    ⟨careGiverFacts,hCareGiverEvidence,hCareGiverIdentity,hCareGiver⟩
  exact ⟨hApplicant.1,careGiverFacts,hCareGiverEvidence,
    hCareGiverIdentity.trans hApplicant.1,hCareGiver⟩


theorem dva_s4_3_on_behalf_requires_written_consent_or_statutory_exception
    (f : DVASection4OnBehalfApplicationFacts)
    (h : DVASection4OnBehalfApplicationQualifies f) :
    DVASection4OnBehalfConsentRequirementSatisfied f :=
  h.2

theorem dva_s4_3_child_exception_requires_same_complainant_and_under_18
    (f : DVASection4OnBehalfApplicationFacts)
    (h : DVASection4ChildBestInterestsConsentException f) :
    ∃ childFacts,
      f.childComplainantEvidence = some childFacts ∧
      childFacts.complainantIdentity = f.complainantIdentity ∧
      DVASection1Child childFacts.ageInYears ∧
      f.courtConsidersApplicationInChildBestInterests :=
  h


/-! Section 4(4) is a separate route: it does not inherit s 4(3)'s written
consent requirement or its functionary/material-interest applicant limits. -/

inductive DVASection4ChildApplicationApplicantRoute
  | childApplyingPersonally
  | personApplyingOnBehalfOfChild
  deriving DecidableEq, Repr

def dvaSection4ChildApplicationApplicantRoutes :
    List DVASection4ChildApplicationApplicantRoute :=
  [.childApplyingPersonally,.personApplyingOnBehalfOfChild]

theorem dva_s4_4_has_two_child_application_routes :
    dvaSection4ChildApplicationApplicantRoutes.length = 2 := by decide

structure DVASection4ChildIndependentApplicationFacts where
  childIdentity : Nat
  courtFacts : DVASection1CourtFacts
  applicationCourtIdentity : Nat
  childAgeInYears : Nat
  applicantIdentity : Nat
  applicantRoute : DVASection4ChildApplicationApplicantRoute
  applicationMadeOnBehalfOfChildIdentity : Option Nat
  applicationMade : Prop

def DVASection4ChildIndependentApplicationPermitted
    (f : DVASection4ChildIndependentApplicationFacts) : Prop :=
  DVASection1CourtQualifies f.courtFacts ∧
  f.courtFacts.courtIdentity = f.applicationCourtIdentity ∧
  DVASection1Child f.childAgeInYears ∧
  f.applicationMade ∧
  match f.applicantRoute with
  | .childApplyingPersonally =>
      f.applicantIdentity = f.childIdentity
  | .personApplyingOnBehalfOfChild =>
      f.applicationMadeOnBehalfOfChildIdentity = some f.childIdentity

theorem dva_s4_4_requires_DVA_defined_court
    (f : DVASection4ChildIndependentApplicationFacts)
    (h : DVASection4ChildIndependentApplicationPermitted f) :
    DVASection1CourtQualifies f.courtFacts :=
  h.1

theorem dva_s4_4_binds_application_to_same_DVA_court
    (f : DVASection4ChildIndependentApplicationFacts)
    (h : DVASection4ChildIndependentApplicationPermitted f) :
    f.courtFacts.courtIdentity = f.applicationCourtIdentity :=
  h.2.1

theorem dva_s4_4_child_application_requires_under_18
    (f : DVASection4ChildIndependentApplicationFacts)
    (h : DVASection4ChildIndependentApplicationPermitted f) :
    DVASection1Child f.childAgeInYears :=
  h.2.2.1

theorem dva_s4_4_child_or_person_on_behalf_may_apply
    (f : DVASection4ChildIndependentApplicationFacts)
    (h : DVASection4ChildIndependentApplicationPermitted f) :
    f.applicantRoute = .childApplyingPersonally ∧
      f.applicantIdentity = f.childIdentity ∨
    f.applicantRoute = .personApplyingOnBehalfOfChild := by
  cases f with
  | mk childIdentity courtFacts applicationCourtIdentity childAgeInYears applicantIdentity applicantRoute applicationMadeOnBehalfOfChildIdentity applicationMade =>
    cases applicantRoute with
    | childApplyingPersonally =>
        exact Or.inl ⟨rfl,h.2.2.2.2⟩
    | personApplyingOnBehalfOfChild =>
        exact Or.inr rfl


example : ¬ DVASection4ChildIndependentApplicationPermitted
    { childIdentity := 20
      courtFacts := {
        courtIdentity := 1
        anyCourtContemplatedUnderReferencedMagistratesCourtsAct := False
        familyCourtEstablishedInTermsOfAnActOfParliament := False
        magistratesCourtForDistrictContemplatedUnderReferencedAct := False }
      applicationCourtIdentity := 1
      childAgeInYears := 17
      applicantIdentity := 20
      applicantRoute := .childApplyingPersonally
      applicationMadeOnBehalfOfChildIdentity := none
      applicationMade := True } := by
  simp [DVASection4ChildIndependentApplicationPermitted,
    DVASection1CourtQualifies,DVASection1CourtQualifiesForVersion,
    DVASection1Child]

example : ¬ DVASection4ChildIndependentApplicationPermitted
    { childIdentity := 20
      courtFacts := {
        courtIdentity := 1
        anyCourtContemplatedUnderReferencedMagistratesCourtsAct := False
        familyCourtEstablishedInTermsOfAnActOfParliament := False
        magistratesCourtForDistrictContemplatedUnderReferencedAct := True }
      applicationCourtIdentity := 2
      childAgeInYears := 17
      applicantIdentity := 20
      applicantRoute := .childApplyingPersonally
      applicationMadeOnBehalfOfChildIdentity := none
      applicationMade := True } := by
  simp [DVASection4ChildIndependentApplicationPermitted,
    DVASection1CourtQualifies,DVASection1CourtQualifiesForVersion,
    DVASection1Child]


private def section4FunctionaryCareGiver
    (personIdentity : Nat) : DVASection1FunctionaryDetailedEvidence :=
  { personIdentity := personIdentity
    route := .careGiver
    medicalPractitionerEvidence := none
    healthCarePersonnelEvidence := none
    socialWorkerQualifies := False
    publicHealthEstablishmentOfficialEvidence := none
    educatorEvidence := none
    careGiverEvidence := some {
      personIdentity := personIdentity
      personAgeInYears := 30
      careRecipientIdentity := 90
      careRecipientFacts := {
        personIdentity := 90
        statusEvidence := .child 12 }
      takesResponsibilityForMeetingDailyNeeds := True
      isInSubstantialContact := False }
    section2A1Designation := none }

example : DVASection4OnBehalfApplicationQualifies
    { complainantIdentity := 90
      applicantIdentity := 10
      applicantRoute := .functionary
      functionaryEvidence := some (section4FunctionaryCareGiver 10)
      otherPersonHasMaterialInterestInComplainantWellbeing := False
      writtenConsentOfComplainant := True
      childComplainantEvidence := none
      courtConsidersApplicationInChildBestInterests := False
      courtConsidersComplainantUnableToProvideRequiredConsent := False } := by
  simp [DVASection4OnBehalfApplicationQualifies,
    DVASection4OnBehalfApplicantQualifies,
    DVASection4OnBehalfConsentRequirementSatisfied,
    section4FunctionaryCareGiver,
    DVASection1FunctionaryDetailedQualifies,
    DVASection1CareGiverQualifies,DVASection1CareRecipientQualifies,
    DVASection1ProtectedPersonQualifies,DVASection1Child]

example : DVASection4OnBehalfApplicationQualifies
    { complainantIdentity := 90
      applicantIdentity := 10
      applicantRoute := .functionary
      functionaryEvidence := some (section4FunctionaryCareGiver 10)
      otherPersonHasMaterialInterestInComplainantWellbeing := False
      writtenConsentOfComplainant := False
      childComplainantEvidence := some {
        complainantIdentity := 90
        ageInYears := 12 }
      courtConsidersApplicationInChildBestInterests := True
      courtConsidersComplainantUnableToProvideRequiredConsent := False } := by
  simp [DVASection4OnBehalfApplicationQualifies,
    DVASection4OnBehalfApplicantQualifies,
    DVASection4OnBehalfConsentRequirementSatisfied,
    DVASection4ChildBestInterestsConsentException,
    section4FunctionaryCareGiver,
    DVASection1FunctionaryDetailedQualifies,
    DVASection1CareGiverQualifies,DVASection1CareRecipientQualifies,
    DVASection1ProtectedPersonQualifies,DVASection1Child]

example : ¬ DVASection4OnBehalfApplicationQualifies
    { complainantIdentity := 90
      applicantIdentity := 10
      applicantRoute := .functionary
      functionaryEvidence := some (section4FunctionaryCareGiver 10)
      otherPersonHasMaterialInterestInComplainantWellbeing := False
      writtenConsentOfComplainant := False
      childComplainantEvidence := none
      courtConsidersApplicationInChildBestInterests := False
      courtConsidersComplainantUnableToProvideRequiredConsent := False } := by
  simp [DVASection4OnBehalfApplicationQualifies,
    DVASection4OnBehalfApplicantQualifies,
    DVASection4OnBehalfConsentRequirementSatisfied,
    DVASection4ChildBestInterestsConsentException,
    section4FunctionaryCareGiver,
    DVASection1FunctionaryDetailedQualifies,
    DVASection1CareGiverQualifies,DVASection1CareRecipientQualifies,
    DVASection1ProtectedPersonQualifies,DVASection1Child]

example : DVASection4ChildIndependentApplicationPermitted
    { childIdentity := 20
      courtFacts := {
        courtIdentity := 1
        anyCourtContemplatedUnderReferencedMagistratesCourtsAct := False
        familyCourtEstablishedInTermsOfAnActOfParliament := False
        magistratesCourtForDistrictContemplatedUnderReferencedAct := True }
      applicationCourtIdentity := 1
      childAgeInYears := 17
      applicantIdentity := 20
      applicantRoute := .childApplyingPersonally
      applicationMadeOnBehalfOfChildIdentity := none
      applicationMade := True } := by
  simp [DVASection4ChildIndependentApplicationPermitted,
    DVASection1CourtQualifies,DVASection1CourtQualifiesForVersion,
    DVASection1Child]

example : DVASection4ChildIndependentApplicationPermitted
    { childIdentity := 20
      courtFacts := {
        courtIdentity := 1
        anyCourtContemplatedUnderReferencedMagistratesCourtsAct := False
        familyCourtEstablishedInTermsOfAnActOfParliament := False
        magistratesCourtForDistrictContemplatedUnderReferencedAct := True }
      applicationCourtIdentity := 1
      childAgeInYears := 12
      applicantIdentity := 99
      applicantRoute := .personApplyingOnBehalfOfChild
      applicationMadeOnBehalfOfChildIdentity := some 20
      applicationMade := True } := by
  simp [DVASection4ChildIndependentApplicationPermitted,
    DVASection1CourtQualifies,DVASection1CourtQualifiesForVersion,
    DVASection1Child]

example : ¬ DVASection4ChildIndependentApplicationPermitted
    { childIdentity := 20
      courtFacts := {
        courtIdentity := 1
        anyCourtContemplatedUnderReferencedMagistratesCourtsAct := False
        familyCourtEstablishedInTermsOfAnActOfParliament := False
        magistratesCourtForDistrictContemplatedUnderReferencedAct := True }
      applicationCourtIdentity := 1
      childAgeInYears := 18
      applicantIdentity := 20
      applicantRoute := .childApplyingPersonally
      applicationMadeOnBehalfOfChildIdentity := none
      applicationMade := True } := by
  simp [DVASection4ChildIndependentApplicationPermitted,
    DVASection1CourtQualifies,DVASection1CourtQualifiesForVersion,
    DVASection1Child]

example : ¬ DVASection4ChildIndependentApplicationPermitted
    { childIdentity := 20
      courtFacts := {
        courtIdentity := 1
        anyCourtContemplatedUnderReferencedMagistratesCourtsAct := False
        familyCourtEstablishedInTermsOfAnActOfParliament := False
        magistratesCourtForDistrictContemplatedUnderReferencedAct := True }
      applicationCourtIdentity := 1
      childAgeInYears := 17
      applicantIdentity := 99
      applicantRoute := .childApplyingPersonally
      applicationMadeOnBehalfOfChildIdentity := none
      applicationMade := True } := by
  simp [DVASection4ChildIndependentApplicationPermitted,
    DVASection1CourtQualifies,DVASection1CourtQualifiesForVersion,
    DVASection1Child]

example : ¬ DVASection4ChildIndependentApplicationPermitted
    { childIdentity := 20
      courtFacts := {
        courtIdentity := 1
        anyCourtContemplatedUnderReferencedMagistratesCourtsAct := False
        familyCourtEstablishedInTermsOfAnActOfParliament := False
        magistratesCourtForDistrictContemplatedUnderReferencedAct := True }
      applicationCourtIdentity := 1
      childAgeInYears := 17
      applicantIdentity := 99
      applicantRoute := .personApplyingOnBehalfOfChild
      applicationMadeOnBehalfOfChildIdentity := some 21
      applicationMade := True } := by
  simp [DVASection4ChildIndependentApplicationPermitted,
    DVASection1CourtQualifies,DVASection1CourtQualifiesForVersion,
    DVASection1Child]

theorem dva_s4_4_representative_route_binds_application_to_same_child
    (f : DVASection4ChildIndependentApplicationFacts)
    (h : DVASection4ChildIndependentApplicationPermitted f)
    (hRoute : f.applicantRoute = .personApplyingOnBehalfOfChild) :
    f.applicationMadeOnBehalfOfChildIdentity = some f.childIdentity := by
  cases f with
  | mk childIdentity courtFacts applicationCourtIdentity childAgeInYears applicantIdentity applicantRoute applicationMadeOnBehalfOfChildIdentity applicationMade =>
    cases applicantRoute with
    | childApplyingPersonally =>
        cases hRoute
    | personApplyingOnBehalfOfChild =>
        simpa [DVASection4ChildIndependentApplicationPermitted] using h.2.2.2.2


example : DVASection4OnBehalfApplicationQualifies
    { complainantIdentity := 91
      applicantIdentity := 11
      applicantRoute := .otherPersonWithMaterialInterest
      functionaryEvidence := none
      otherPersonHasMaterialInterestInComplainantWellbeing := True
      writtenConsentOfComplainant := True
      childComplainantEvidence := none
      courtConsidersApplicationInChildBestInterests := False
      courtConsidersComplainantUnableToProvideRequiredConsent := False } := by
  simp [DVASection4OnBehalfApplicationQualifies,
    DVASection4OnBehalfApplicantQualifies,
    DVASection4OnBehalfConsentRequirementSatisfied]

example : ¬ DVASection4OnBehalfApplicationQualifies
    { complainantIdentity := 91
      applicantIdentity := 11
      applicantRoute := .otherPersonWithMaterialInterest
      functionaryEvidence := none
      otherPersonHasMaterialInterestInComplainantWellbeing := False
      writtenConsentOfComplainant := True
      childComplainantEvidence := none
      courtConsidersApplicationInChildBestInterests := False
      courtConsidersComplainantUnableToProvideRequiredConsent := False } := by
  simp [DVASection4OnBehalfApplicationQualifies,
    DVASection4OnBehalfApplicantQualifies,
    DVASection4OnBehalfConsentRequirementSatisfied]

example : DVASection4OnBehalfApplicationQualifies
    { complainantIdentity := 90
      applicantIdentity := 10
      applicantRoute := .functionary
      functionaryEvidence := some (section4FunctionaryCareGiver 10)
      otherPersonHasMaterialInterestInComplainantWellbeing := False
      writtenConsentOfComplainant := False
      childComplainantEvidence := none
      courtConsidersApplicationInChildBestInterests := False
      courtConsidersComplainantUnableToProvideRequiredConsent := True } := by
  simp [DVASection4OnBehalfApplicationQualifies,
    DVASection4OnBehalfApplicantQualifies,
    DVASection4OnBehalfConsentRequirementSatisfied,
    section4FunctionaryCareGiver,
    DVASection1FunctionaryDetailedQualifies,
    DVASection1CareGiverQualifies,DVASection1CareRecipientQualifies,
    DVASection1ProtectedPersonQualifies,DVASection1Child]

example : ¬ DVASection4OnBehalfApplicationQualifies
    { complainantIdentity := 90
      applicantIdentity := 10
      applicantRoute := .functionary
      functionaryEvidence := some (section4FunctionaryCareGiver 10)
      otherPersonHasMaterialInterestInComplainantWellbeing := False
      writtenConsentOfComplainant := False
      childComplainantEvidence := some {
        complainantIdentity := 91
        ageInYears := 12 }
      courtConsidersApplicationInChildBestInterests := True
      courtConsidersComplainantUnableToProvideRequiredConsent := False } := by
  simp [DVASection4OnBehalfApplicationQualifies,
    DVASection4OnBehalfApplicantQualifies,
    DVASection4OnBehalfConsentRequirementSatisfied,
    DVASection4ChildBestInterestsConsentException,
    section4FunctionaryCareGiver,
    DVASection1FunctionaryDetailedQualifies,
    DVASection1CareGiverQualifies,DVASection1CareRecipientQualifies,
    DVASection1ProtectedPersonQualifies,DVASection1Child]


private def section4ComplainantRelationship
    (person respondent : Nat) : DVASection1DomesticRelationshipEvidence :=
  { complainantIdentity := person
    respondentIdentity := respondent
    route := .familyConsanguinityAffinityOrAdoption
    marriedUnderLawCustomOrReligion := False
    cohabitedInNatureOfMarriage := False
    parentOrHadParentalResponsibility := False
    familyRelatedByConsanguinityAffinityOrAdoption := True
    engagedDatingCustomaryOrActualOrPerceivedIntimateRelationship := False
    closeRelationshipAssessment := none
    sharedOrFormerlySharedResidence := False }

private def section4ComplainantDV
    (person : Nat) : DVASection1DomesticViolenceFacts :=
  { complainantIdentity := person
    form := .physicalAbuse
    evidence := .physicalAbuse {
      complainantIdentity := person
      mechanism := .physicalViolence
      directedAtComplainant := True
      substanceClass := none
      substanceAdministrationWithoutConsent := False } }

private def section4PrimaryComplainant
    (person respondent : Nat) : DVASection1DirectComplainantFacts :=
  { personIdentity := person
    respondentIdentity := respondent
    isOrHasBeenSubjectedOrAllegedlySubjectedToAct := True
    domesticRelationshipEvidence :=
      section4ComplainantRelationship person respondent
    domesticViolenceFacts := section4ComplainantDV person }

private def section4ChildInCareEvidence :
    DVASection1ComplainantEvidence :=
  .childInCare {
    childIdentity := 90
    childAgeInYears := 12
    primaryComplainantFacts := section4PrimaryComplainant 10 20
    childInCareOfPrimaryComplainant := True }

/-- Section 4(2) distinguishes the complainant from the person
applying on the complainant's behalf under subsection (3). Both recipient
branches retain evidence for the underlying DVA-defined complainant and bind
the respondent's relationship to that complainant's primary-person identity.
The subsection (3) applicant remains a distinct recipient and is not treated
as the complainant. -/
inductive DVASection4ClerkInformationRecipientEvidence
  | complainant (evidence : DVASection1ComplainantEvidence)
  | subsection3Applicant (evidence : DVASection1ComplainantEvidence)

structure DVASection4ClerkInformationComplainantLinkFacts where
  informationFacts : DVASection4ClerkInformationFacts
  recipientEvidence : DVASection4ClerkInformationRecipientEvidence

def DVASection4ClerkInformationComplainantLinked
    (f : DVASection4ClerkInformationComplainantLinkFacts) : Prop :=
  DVASection4ClerkInformationDutySatisfied f.informationFacts ∧
  ((∃ evidence,
      f.recipientEvidence = .complainant evidence ∧
      f.informationFacts.recipientRole = .complainant ∧
      DVASection1ComplainantQualifies evidence ∧
      DVASection1ComplainantPersonIdentity evidence =
        f.informationFacts.complainantIdentity ∧
      DVASection1ComplainantPrimaryPersonIdentity evidence =
        f.informationFacts.respondentRelationshipComplainantIdentity) ∨
    (∃ evidence,
      f.recipientEvidence = .subsection3Applicant evidence ∧
      f.informationFacts.recipientRole = .subsection3Applicant ∧
      DVASection1ComplainantQualifies evidence ∧
      DVASection1ComplainantPersonIdentity evidence =
        f.informationFacts.complainantIdentity ∧
      DVASection1ComplainantPrimaryPersonIdentity evidence =
        f.informationFacts.respondentRelationshipComplainantIdentity))

theorem dva_s4_2_complainant_information_recipient_uses_DVA_definition
    (f : DVASection4ClerkInformationComplainantLinkFacts)
    (h : DVASection4ClerkInformationComplainantLinked f)
    (evidence : DVASection1ComplainantEvidence)
    (hEvidence : f.recipientEvidence = .complainant evidence) :
    DVASection1ComplainantQualifies evidence ∧
    DVASection1ComplainantPersonIdentity evidence =
      f.informationFacts.complainantIdentity ∧
    DVASection1ComplainantPrimaryPersonIdentity evidence =
      f.informationFacts.respondentRelationshipComplainantIdentity := by
  rcases h.2 with hComplainant | hApplicant
  · obtain ⟨actualEvidence,hActual,hRole,hQualifies,hIdentity,hPrimary⟩ := hComplainant
    have hSame : actualEvidence = evidence := by
      injection (hActual.symm.trans hEvidence)
    subst evidence
    exact ⟨hQualifies,hIdentity,hPrimary⟩
  · obtain ⟨actualEvidence,hActual,_,_,_,_⟩ := hApplicant
    have : DVASection4ClerkInformationRecipientEvidence.subsection3Applicant actualEvidence =
        DVASection4ClerkInformationRecipientEvidence.complainant evidence :=
      hActual.symm.trans hEvidence
    cases this

theorem dva_s4_2_recipient_link_binds_primary_respondent_relationship
    (f : DVASection4ClerkInformationComplainantLinkFacts)
    (h : DVASection4ClerkInformationComplainantLinked f)
    (evidence : DVASection1ComplainantEvidence)
    (hRecipient :
      f.recipientEvidence = .complainant evidence ∨
        f.recipientEvidence = .subsection3Applicant evidence) :
    DVASection1ComplainantPrimaryPersonIdentity evidence =
      f.informationFacts.respondentRelationshipComplainantIdentity := by
  rcases h.2 with hComplainant | hApplicant
  · obtain ⟨actualEvidence,hActual,_,_,_,hPrimary⟩ := hComplainant
    have hSame : actualEvidence = evidence := by
      rcases hRecipient with hDirect | hApplicantRoute
      · injection (hActual.symm.trans hDirect)
      · cases (hApplicantRoute.symm.trans hActual)
    subst evidence
    exact hPrimary
  · obtain ⟨actualEvidence,hActual,_,_,_,hPrimary⟩ := hApplicant
    have hSame : actualEvidence = evidence := by
      rcases hRecipient with hDirect | hApplicantRoute
      · cases (hDirect.symm.trans hActual)
      · injection (hActual.symm.trans hApplicantRoute)
    subst evidence
    exact hPrimary

theorem dva_s4_2_subsection3_applicant_branch_does_not_impose_complainant_status
    (f : DVASection4ClerkInformationComplainantLinkFacts)
    (h : DVASection4ClerkInformationComplainantLinked f)
    (evidence : DVASection1ComplainantEvidence)
    (hApplicant : f.recipientEvidence =
      .subsection3Applicant evidence) :
    f.informationFacts.recipientRole = .subsection3Applicant := by
  rcases h.2 with hComplainant | hSubsection3Applicant
  · obtain ⟨actualEvidence,hEvidence,_,_,_,_⟩ := hComplainant
    have : DVASection4ClerkInformationRecipientEvidence.complainant actualEvidence =
        DVASection4ClerkInformationRecipientEvidence.subsection3Applicant evidence :=
      hEvidence.symm.trans hApplicant
    cases this
  · obtain ⟨actualEvidence,hEvidence,hRole,_,_,_⟩ := hSubsection3Applicant
    have hSame : actualEvidence = evidence := by
      injection (hEvidence.symm.trans hApplicant)
    subst evidence
    exact hRole


private def section4JurisdictionFacts :
    DVASection12JurisdictionFacts :=
  { textVersion := .substitutedByAct14Of2021
    courtTextVersion := .act14Of2021Section2
    courtFacts := {
      courtIdentity := 70
      anyCourtContemplatedUnderReferencedMagistratesCourtsAct := False
      familyCourtEstablishedInTermsOfAnActOfParliament := False
      magistratesCourtForDistrictContemplatedUnderReferencedAct := True }
    connectingBasisMatchesCourtArea := fun basis =>
      basis = .complainantTemporaryResidence }

private def section4LodgementLinkBase
    (route : DVASection4ApplicationLodgementRoute) :
    DVASection4ApplicationLodgementDefinitionLinkFacts :=
  { applicationFacts := {
      applicantIdentity := 90
      complainantEvidence := section4ChildInCareEvidence
      applicationMade := True
      applicationMadeExParte := True
      prescribedFormAndMannerRequirementSatisfied := True }
    lodgementFacts := {
      route := route
      clerkIdentity := 50
      clerkFacts := if route = .withClerk then some {
        personIdentity := 50
        role := .clerk
        appointedUnderReferencedMagistratesCourtsActSection13 := True }
        else none
      applicationUrgent := True
      outsideOrdinaryCourtHours := True
      notAnOrdinaryCourtDay := False
      submissionConsistentWithAnyCourtDirection := True }
    jurisdictionFacts := section4JurisdictionFacts
    applicationIdentity := 100
    lodgementApplicationIdentity := 100
    destinationCourtIdentity := 70
    clerkCourtIdentity := 70
    electronicAddressCourtIdentity := 70
    directSubmissionCourtIdentity := 70 }

example : DVASection4ApplicationLodgementDefinitionLinked
    (section4LodgementLinkBase .withClerk) := by
  simp [DVASection4ApplicationLodgementDefinitionLinked,
    DVASection4DirectApplicationPermitted,
    DVASection4ApplicationLodgementQualifies,
    DVASection4LodgementDestinationMatchesCourt,
    DVASection12CourtHasJurisdiction,DVASection12BasisAllowed,
    DVASection1CourtQualifies,DVASection1CourtQualifiesForVersion,
    DVASection1ComplainantQualifies,
    DVASection1DirectComplainantQualifies,
    DVASection1DomesticRelationshipEstablished,
    DVASection1DomesticViolenceQualifies,
    DVASection1DomesticViolenceEvidenceForm,
    DVASection1DomesticViolenceEvidenceComplainantIdentity,
    DVASection1DomesticViolenceEvidenceQualifies,
    DVASection1PhysicalAbuseQualifies,
    DVASection1Child,DVASection1ComplainantPersonIdentity,
    DVASection1ComplainantPrimaryPersonIdentity,
    DVASection1ClerkOfCourtQualifies,
    section4LodgementLinkBase,section4JurisdictionFacts,
    section4ChildInCareEvidence,section4PrimaryComplainant,
    section4ComplainantRelationship,section4ComplainantDV]

example : DVASection4ApplicationLodgementDefinitionLinked
    (section4LodgementLinkBase .electronically) := by
  simp [DVASection4ApplicationLodgementDefinitionLinked,
    DVASection4DirectApplicationPermitted,
    DVASection4ApplicationLodgementQualifies,
    DVASection4LodgementDestinationMatchesCourt,
    DVASection12CourtHasJurisdiction,DVASection12BasisAllowed,
    DVASection1CourtQualifies,DVASection1CourtQualifiesForVersion,
    DVASection1ComplainantQualifies,
    DVASection1DirectComplainantQualifies,
    DVASection1DomesticRelationshipEstablished,
    DVASection1DomesticViolenceQualifies,
    DVASection1DomesticViolenceEvidenceForm,
    DVASection1DomesticViolenceEvidenceComplainantIdentity,
    DVASection1DomesticViolenceEvidenceQualifies,
    DVASection1PhysicalAbuseQualifies,
    DVASection1Child,DVASection1ComplainantPersonIdentity,
    DVASection1ComplainantPrimaryPersonIdentity,
    section4LodgementLinkBase,section4JurisdictionFacts,
    section4ChildInCareEvidence,section4PrimaryComplainant,
    section4ComplainantRelationship,section4ComplainantDV]

example : DVASection4ApplicationLodgementDefinitionLinked
    (section4LodgementLinkBase .urgentDirectToCourt) := by
  simp [DVASection4ApplicationLodgementDefinitionLinked,
    DVASection4DirectApplicationPermitted,
    DVASection4ApplicationLodgementQualifies,
    DVASection4LodgementDestinationMatchesCourt,
    DVASection12CourtHasJurisdiction,DVASection12BasisAllowed,
    DVASection1CourtQualifies,DVASection1CourtQualifiesForVersion,
    DVASection1ComplainantQualifies,
    DVASection1DirectComplainantQualifies,
    DVASection1DomesticRelationshipEstablished,
    DVASection1DomesticViolenceQualifies,
    DVASection1DomesticViolenceEvidenceForm,
    DVASection1DomesticViolenceEvidenceComplainantIdentity,
    DVASection1DomesticViolenceEvidenceQualifies,
    DVASection1PhysicalAbuseQualifies,
    DVASection1Child,DVASection1ComplainantPersonIdentity,
    DVASection1ComplainantPrimaryPersonIdentity,
    section4LodgementLinkBase,section4JurisdictionFacts,
    section4ChildInCareEvidence,section4PrimaryComplainant,
    section4ComplainantRelationship,section4ComplainantDV]

example : ¬ DVASection4ApplicationLodgementDefinitionLinked
    { section4LodgementLinkBase .urgentDirectToCourt with
      lodgementFacts := {
        (section4LodgementLinkBase .urgentDirectToCourt).lodgementFacts with
        applicationUrgent := False } } := by
  simp [DVASection4ApplicationLodgementDefinitionLinked,
    DVASection4DirectApplicationPermitted,
    DVASection4ApplicationLodgementQualifies,
    DVASection4LodgementDestinationMatchesCourt,
    DVASection12CourtHasJurisdiction,DVASection12BasisAllowed,
    DVASection1CourtQualifies,DVASection1CourtQualifiesForVersion,
    DVASection1ComplainantQualifies,
    DVASection1DirectComplainantQualifies,
    DVASection1DomesticRelationshipEstablished,
    DVASection1DomesticViolenceQualifies,
    DVASection1DomesticViolenceEvidenceForm,
    DVASection1DomesticViolenceEvidenceComplainantIdentity,
    DVASection1DomesticViolenceEvidenceQualifies,
    DVASection1PhysicalAbuseQualifies,
    DVASection1Child,DVASection1ComplainantPersonIdentity,
    DVASection1ComplainantPrimaryPersonIdentity,
    section4LodgementLinkBase,section4JurisdictionFacts,
    section4ChildInCareEvidence,section4PrimaryComplainant,
    section4ComplainantRelationship,section4ComplainantDV]



private def section4ClerkSubmissionFixture :
    DVASection4ClerkSubmissionFacts :=
  { clerkIdentity := 50
    clerkFacts := {
      personIdentity := 50
      role := .clerk
      appointedUnderReferencedMagistratesCourtsActSection13 := True }
    applicationReferredUnderSection4_1_b_i := True
    applicationSubmittedToCourt := True
    applicationSubmittedImmediately := True
    supportingAffidavitIdentities := [201,202]
    submittedSupportingAffidavitIdentities := [201,202] }

private def section4ClerkSubmissionLink :
    DVASection4ClerkSubmissionApplicationLinkFacts :=
  { lodgementLink := section4LodgementLinkBase .electronically
    submissionFacts := section4ClerkSubmissionFixture
    submissionApplicationIdentity := 100
    submissionCourtIdentity := 70 }

example : DVASection4ClerkSubmissionApplicationLinked
    section4ClerkSubmissionLink := by
  simp [DVASection4ClerkSubmissionApplicationLinked,
    DVASection4ApplicationLodgementDefinitionLinked,
    DVASection4DirectApplicationPermitted,
    DVASection4ApplicationLodgementQualifies,
    DVASection4LodgementDestinationMatchesCourt,
    DVASection4ClerkSubmissionDutySatisfied,
    DVASection12CourtHasJurisdiction,DVASection12BasisAllowed,
    DVASection1CourtQualifies,DVASection1CourtQualifiesForVersion,
    DVASection1ComplainantQualifies,
    DVASection1DirectComplainantQualifies,
    DVASection1DomesticRelationshipEstablished,
    DVASection1DomesticViolenceQualifies,
    DVASection1DomesticViolenceEvidenceForm,
    DVASection1DomesticViolenceEvidenceComplainantIdentity,
    DVASection1DomesticViolenceEvidenceQualifies,
    DVASection1PhysicalAbuseQualifies,
    DVASection1Child,DVASection1ComplainantPersonIdentity,
    DVASection1ComplainantPrimaryPersonIdentity,
    DVASection1ClerkOfCourtQualifies,
    section4ClerkSubmissionLink,section4ClerkSubmissionFixture,
    section4LodgementLinkBase,section4JurisdictionFacts,
    section4ChildInCareEvidence,section4PrimaryComplainant,
    section4ComplainantRelationship,section4ComplainantDV]

example : ¬ DVASection4ClerkSubmissionApplicationLinked
    { section4ClerkSubmissionLink with
      submissionApplicationIdentity := 999 } := by
  simp [DVASection4ClerkSubmissionApplicationLinked,
    DVASection4ApplicationLodgementDefinitionLinked,
    DVASection4DirectApplicationPermitted,
    DVASection4ApplicationLodgementQualifies,
    DVASection4LodgementDestinationMatchesCourt,
    DVASection4ClerkSubmissionDutySatisfied,
    DVASection12CourtHasJurisdiction,DVASection12BasisAllowed,
    DVASection1CourtQualifies,DVASection1CourtQualifiesForVersion,
    DVASection1ComplainantQualifies,
    DVASection1DirectComplainantQualifies,
    DVASection1DomesticRelationshipEstablished,
    DVASection1DomesticViolenceQualifies,
    DVASection1DomesticViolenceEvidenceForm,
    DVASection1DomesticViolenceEvidenceComplainantIdentity,
    DVASection1DomesticViolenceEvidenceQualifies,
    DVASection1PhysicalAbuseQualifies,
    DVASection1Child,DVASection1ComplainantPersonIdentity,
    DVASection1ComplainantPrimaryPersonIdentity,
    DVASection1ClerkOfCourtQualifies,
    section4ClerkSubmissionLink,section4ClerkSubmissionFixture,
    section4LodgementLinkBase,section4JurisdictionFacts,
    section4ChildInCareEvidence,section4PrimaryComplainant,
    section4ComplainantRelationship,section4ComplainantDV]

example : ¬ DVASection4ClerkSubmissionApplicationLinked
    { section4ClerkSubmissionLink with
      submissionCourtIdentity := 999 } := by
  simp [DVASection4ClerkSubmissionApplicationLinked,
    DVASection4ApplicationLodgementDefinitionLinked,
    DVASection4DirectApplicationPermitted,
    DVASection4ApplicationLodgementQualifies,
    DVASection4LodgementDestinationMatchesCourt,
    DVASection4ClerkSubmissionDutySatisfied,
    DVASection12CourtHasJurisdiction,DVASection12BasisAllowed,
    DVASection1CourtQualifies,DVASection1CourtQualifiesForVersion,
    DVASection1ComplainantQualifies,
    DVASection1DirectComplainantQualifies,
    DVASection1DomesticRelationshipEstablished,
    DVASection1DomesticViolenceQualifies,
    DVASection1DomesticViolenceEvidenceForm,
    DVASection1DomesticViolenceEvidenceComplainantIdentity,
    DVASection1DomesticViolenceEvidenceQualifies,
    DVASection1PhysicalAbuseQualifies,
    DVASection1Child,DVASection1ComplainantPersonIdentity,
    DVASection1ComplainantPrimaryPersonIdentity,
    DVASection1ClerkOfCourtQualifies,
    section4ClerkSubmissionLink,section4ClerkSubmissionFixture,
    section4LodgementLinkBase,section4JurisdictionFacts,
    section4ChildInCareEvidence,section4PrimaryComplainant,
    section4ComplainantRelationship,section4ComplainantDV]


private def section4ClerkInformationRelationship
    (complainant respondent : Nat) :
    DVASection1DomesticRelationshipEvidence :=
  { complainantIdentity := complainant
    respondentIdentity := respondent
    route := .familyConsanguinityAffinityOrAdoption
    marriedUnderLawCustomOrReligion := False
    cohabitedInNatureOfMarriage := False
    parentOrHadParentalResponsibility := False
    familyRelatedByConsanguinityAffinityOrAdoption := True
    engagedDatingCustomaryOrActualOrPerceivedIntimateRelationship := False
    closeRelationshipAssessment := none
    sharedOrFormerlySharedResidence := False }

private def section4ClerkInformationRespondentFacts
    (complainant respondent : Nat) : DVASection1RespondentFacts :=
  { respondentIdentity := respondent
    complainantIdentity := complainant
    domesticRelationshipEvidence :=
      section4ClerkInformationRelationship complainant respondent
    respondentCommittedOrAllegedlyCommittedActOfDomesticViolenceAgainstComplainant := True
    respondentUsedOrAllegedlyUsedThirdPartyActor := False
    thirdPartyActorEvidence := none }

private def section4ClerkInformationFixture
    (recipientIdentity complainantIdentity primaryComplainantIdentity
      respondentIdentity : Nat) :
    DVASection4ClerkInformationFacts :=
  { clerkIdentity := 50
    clerkFacts := {
      personIdentity := 50
      role := .clerk
      appointedUnderReferencedMagistratesCourtsActSection13 := True }
    recipientRole := .complainant
    recipientIdentity := recipientIdentity
    complainantIdentity := complainantIdentity
    respondentIdentity := respondentIdentity
    respondentRelationshipComplainantIdentity := primaryComplainantIdentity
    respondentFacts :=
      section4ClerkInformationRespondentFacts primaryComplainantIdentity
        respondentIdentity
    subsection3ApplicantIdentity := 60
    recipientNotRepresentedByLegalRepresentative := True
    respondentCommittedCriminalOffence := True
    informedOfReliefAvailableUnderThisAct := True
    informedOfRightToLayCriminalComplaint := True
    informationProvidedInPrescribedManner := True }

example : DVASection4ClerkInformationComplainantLinked
    { informationFacts := section4ClerkInformationFixture 90 90 10 20
      recipientEvidence := .complainant section4ChildInCareEvidence } := by
  simp [DVASection4ClerkInformationComplainantLinked,
    DVASection4ClerkInformationDutySatisfied,
    DVASection1RespondentQualifies,
    DVASection1RespondentDomesticRelationshipLinked,
    DVASection1DomesticRelationshipEstablished,
    section4ClerkInformationRespondentFacts,
    section4ClerkInformationRelationship,
    DVASection1ClerkOfCourtQualifies,
    DVASection1ComplainantQualifies,
    DVASection1DirectComplainantQualifies,
    DVASection1DomesticRelationshipEstablished,
    DVASection1DomesticViolenceQualifies,
    DVASection1DomesticViolenceEvidenceForm,
    DVASection1DomesticViolenceEvidenceComplainantIdentity,
    DVASection1DomesticViolenceEvidenceQualifies,
    DVASection1PhysicalAbuseQualifies,
    DVASection1Child,DVASection1ComplainantPersonIdentity,
    DVASection1ComplainantPrimaryPersonIdentity,
    section4ClerkInformationFixture,section4ChildInCareEvidence,
    section4PrimaryComplainant,section4ComplainantRelationship,
    section4ComplainantDV]

example : ¬ DVASection4ClerkInformationComplainantLinked
    { informationFacts := section4ClerkInformationFixture 91 90 10 20
      recipientEvidence := .complainant section4ChildInCareEvidence } := by
  simp [DVASection4ClerkInformationComplainantLinked,
    DVASection4ClerkInformationDutySatisfied,
    DVASection1RespondentQualifies,
    DVASection1RespondentDomesticRelationshipLinked,
    DVASection1DomesticRelationshipEstablished,
    section4ClerkInformationRespondentFacts,
    section4ClerkInformationRelationship,
    DVASection1ClerkOfCourtQualifies,
    DVASection1ComplainantQualifies,
    DVASection1DirectComplainantQualifies,
    DVASection1DomesticRelationshipEstablished,
    DVASection1DomesticViolenceQualifies,
    DVASection1DomesticViolenceEvidenceForm,
    DVASection1DomesticViolenceEvidenceComplainantIdentity,
    DVASection1DomesticViolenceEvidenceQualifies,
    DVASection1PhysicalAbuseQualifies,
    DVASection1Child,DVASection1ComplainantPersonIdentity,
    DVASection1ComplainantPrimaryPersonIdentity,
    section4ClerkInformationFixture,section4ChildInCareEvidence,
    section4PrimaryComplainant,section4ComplainantRelationship,
    section4ComplainantDV]

example : DVASection4ClerkInformationComplainantLinked
    { informationFacts :=
        { section4ClerkInformationFixture 60 90 10 20 with
          recipientRole := .subsection3Applicant
          recipientIdentity := 60 }
      recipientEvidence := .subsection3Applicant section4ChildInCareEvidence } := by
  simp [DVASection4ClerkInformationComplainantLinked,
    DVASection4ClerkInformationDutySatisfied,
    DVASection1RespondentQualifies,
    DVASection1RespondentDomesticRelationshipLinked,
    DVASection1DomesticRelationshipEstablished,
    section4ClerkInformationRespondentFacts,
    section4ClerkInformationRelationship,
    DVASection1ClerkOfCourtQualifies,
    DVASection1ComplainantQualifies,
    DVASection1DirectComplainantQualifies,
    DVASection1ComplainantPersonIdentity,
    DVASection1ComplainantPrimaryPersonIdentity,
    DVASection1DomesticRelationshipEstablished,
    DVASection1DomesticViolenceQualifies,
    DVASection1DomesticViolenceEvidenceForm,
    DVASection1DomesticViolenceEvidenceComplainantIdentity,
    DVASection1DomesticViolenceEvidenceQualifies,
    DVASection1PhysicalAbuseQualifies,
    DVASection1Child,
    section4ClerkInformationFixture,section4ChildInCareEvidence,
    section4PrimaryComplainant,section4ComplainantRelationship,
    section4ComplainantDV]


/-!
# DVA section 4(2) — representative recipient joined to the actual s 4(3) application

The earlier recipient link established the underlying complainant identity
but did not prove that the person receiving the clerk's explanation was the
same person who actually brought the qualifying s 4(3) application. This
composite closes that identity gap without treating the representative as
the complainant.
-/

structure DVASection4ClerkInformationRepresentativeApplicationLinkFacts where
  informationLink : DVASection4ClerkInformationComplainantLinkFacts
  representativeApplicationFacts : DVASection4OnBehalfApplicationFacts
  representativeComplainantEvidence : DVASection1ComplainantEvidence

def DVASection4ClerkInformationRepresentativeApplicationLinked
    (f : DVASection4ClerkInformationRepresentativeApplicationLinkFacts) : Prop :=
  DVASection4ClerkInformationComplainantLinked f.informationLink ∧
  DVASection4OnBehalfComplainantDefinitionLinked {
    applicationFacts := f.representativeApplicationFacts
    complainantEvidence := f.representativeComplainantEvidence } ∧
  f.informationLink.informationFacts.recipientRole = .subsection3Applicant ∧
  f.informationLink.informationFacts.recipientIdentity =
    f.representativeApplicationFacts.applicantIdentity ∧
  f.informationLink.informationFacts.complainantIdentity =
    f.representativeApplicationFacts.complainantIdentity ∧
  f.informationLink.informationFacts.respondentRelationshipComplainantIdentity =
    DVASection1ComplainantPrimaryPersonIdentity
      f.representativeComplainantEvidence

theorem dva_s4_2_representative_recipient_is_actual_s4_3_applicant
    (f : DVASection4ClerkInformationRepresentativeApplicationLinkFacts)
    (h : DVASection4ClerkInformationRepresentativeApplicationLinked f) :
    DVASection4OnBehalfApplicationQualifies f.representativeApplicationFacts ∧
    f.informationLink.informationFacts.recipientIdentity =
      f.representativeApplicationFacts.applicantIdentity ∧
    f.informationLink.informationFacts.complainantIdentity =
      f.representativeApplicationFacts.complainantIdentity := by
  exact ⟨h.2.1.1,h.2.2.2.1,h.2.2.2.2.1⟩

theorem dva_s4_2_representative_link_preserves_actual_complainant_and_primary_identity
    (f : DVASection4ClerkInformationRepresentativeApplicationLinkFacts)
    (h : DVASection4ClerkInformationRepresentativeApplicationLinked f) :
    DVASection1ComplainantPersonIdentity f.representativeComplainantEvidence =
      f.representativeApplicationFacts.complainantIdentity ∧
    f.informationLink.informationFacts.respondentRelationshipComplainantIdentity =
      DVASection1ComplainantPrimaryPersonIdentity
        f.representativeComplainantEvidence := by
  exact ⟨h.2.1.2.2,h.2.2.2.2.2⟩

private def section4ClerkInformationRepresentativeApplicationFixture :
    DVASection4ClerkInformationRepresentativeApplicationLinkFacts :=
  { informationLink := {
      informationFacts :=
        { section4ClerkInformationFixture 60 90 10 20 with
          recipientRole := .subsection3Applicant
          recipientIdentity := 60 }
      recipientEvidence := .subsection3Applicant section4ChildInCareEvidence }
    representativeApplicationFacts := {
      complainantIdentity := 90
      applicantIdentity := 60
      applicantRoute := .otherPersonWithMaterialInterest
      functionaryEvidence := none
      otherPersonHasMaterialInterestInComplainantWellbeing := True
      writtenConsentOfComplainant := True
      childComplainantEvidence := none
      courtConsidersApplicationInChildBestInterests := False
      courtConsidersComplainantUnableToProvideRequiredConsent := False }
    representativeComplainantEvidence := section4ChildInCareEvidence }

example : DVASection4ClerkInformationRepresentativeApplicationLinked
    section4ClerkInformationRepresentativeApplicationFixture := by
  simp [DVASection4ClerkInformationRepresentativeApplicationLinked,
    DVASection4ClerkInformationComplainantLinked,
    DVASection4ClerkInformationDutySatisfied,
    DVASection4OnBehalfComplainantDefinitionLinked,
    DVASection4OnBehalfApplicationQualifies,
    DVASection4OnBehalfApplicantQualifies,
    DVASection4OnBehalfConsentRequirementSatisfied,
    DVASection1RespondentQualifies,
    DVASection1RespondentDomesticRelationshipLinked,
    DVASection1DomesticRelationshipEstablished,
    section4ClerkInformationRespondentFacts,
    section4ClerkInformationRelationship,
    DVASection1ClerkOfCourtQualifies,
    DVASection1ComplainantQualifies,
    DVASection1DirectComplainantQualifies,
    DVASection1DomesticViolenceQualifies,
    DVASection1DomesticViolenceEvidenceForm,
    DVASection1DomesticViolenceEvidenceComplainantIdentity,
    DVASection1DomesticViolenceEvidenceQualifies,
    DVASection1PhysicalAbuseQualifies,
    DVASection1Child,DVASection1ComplainantPersonIdentity,
    DVASection1ComplainantPrimaryPersonIdentity,
    section4ClerkInformationRepresentativeApplicationFixture,
    section4ClerkInformationFixture,section4ChildInCareEvidence,
    section4PrimaryComplainant,section4ComplainantRelationship,
    section4ComplainantDV]

example : ¬ DVASection4ClerkInformationRepresentativeApplicationLinked
    { section4ClerkInformationRepresentativeApplicationFixture with
      representativeApplicationFacts := {
        section4ClerkInformationRepresentativeApplicationFixture.representativeApplicationFacts with
        applicantIdentity := 61 } } := by
  simp [DVASection4ClerkInformationRepresentativeApplicationLinked,
    DVASection4ClerkInformationComplainantLinked,
    DVASection4ClerkInformationDutySatisfied,
    DVASection4OnBehalfComplainantDefinitionLinked,
    DVASection4OnBehalfApplicationQualifies,
    DVASection4OnBehalfApplicantQualifies,
    DVASection4OnBehalfConsentRequirementSatisfied,
    DVASection1RespondentQualifies,
    DVASection1RespondentDomesticRelationshipLinked,
    DVASection1DomesticRelationshipEstablished,
    section4ClerkInformationRespondentFacts,
    section4ClerkInformationRelationship,
    DVASection1ClerkOfCourtQualifies,
    DVASection1ComplainantQualifies,
    DVASection1DirectComplainantQualifies,
    DVASection1DomesticViolenceQualifies,
    DVASection1DomesticViolenceEvidenceForm,
    DVASection1DomesticViolenceEvidenceComplainantIdentity,
    DVASection1DomesticViolenceEvidenceQualifies,
    DVASection1PhysicalAbuseQualifies,
    DVASection1Child,DVASection1ComplainantPersonIdentity,
    DVASection1ComplainantPrimaryPersonIdentity,
    section4ClerkInformationRepresentativeApplicationFixture,
    section4ClerkInformationFixture,section4ChildInCareEvidence,
    section4PrimaryComplainant,section4ComplainantRelationship,
    section4ComplainantDV]

example : ¬ DVASection4ClerkInformationRepresentativeApplicationLinked
    { section4ClerkInformationRepresentativeApplicationFixture with
      representativeApplicationFacts := {
        section4ClerkInformationRepresentativeApplicationFixture.representativeApplicationFacts with
        complainantIdentity := 91 } } := by
  simp [DVASection4ClerkInformationRepresentativeApplicationLinked,
    DVASection4ClerkInformationComplainantLinked,
    DVASection4ClerkInformationDutySatisfied,
    DVASection4OnBehalfComplainantDefinitionLinked,
    DVASection4OnBehalfApplicationQualifies,
    DVASection4OnBehalfApplicantQualifies,
    DVASection4OnBehalfConsentRequirementSatisfied,
    DVASection1RespondentQualifies,
    DVASection1RespondentDomesticRelationshipLinked,
    DVASection1DomesticRelationshipEstablished,
    section4ClerkInformationRespondentFacts,
    section4ClerkInformationRelationship,
    DVASection1ClerkOfCourtQualifies,
    DVASection1ComplainantQualifies,
    DVASection1DirectComplainantQualifies,
    DVASection1DomesticViolenceQualifies,
    DVASection1DomesticViolenceEvidenceForm,
    DVASection1DomesticViolenceEvidenceComplainantIdentity,
    DVASection1DomesticViolenceEvidenceQualifies,
    DVASection1PhysicalAbuseQualifies,
    DVASection1Child,DVASection1ComplainantPersonIdentity,
    DVASection1ComplainantPrimaryPersonIdentity,
    section4ClerkInformationRepresentativeApplicationFixture,
    section4ClerkInformationFixture,section4ChildInCareEvidence,
    section4PrimaryComplainant,section4ComplainantRelationship,
    section4ComplainantDV]

/-!
# DVA section 4(1)(b) — identity-bound jurisdiction connection for a direct application

The s 12 court-area connection is tied to the actual complainant or
respondent identity selected by the territorial basis. A cause-of-action
connection remains independent of either party's personal location.
-/


/-!
# DVA section 4(1)(b) — representative s 4(3) application lodgement

The original lodgement composite used only the direct-applicant facts, which
require applicant/complainant identity equality. That is correct for the
personal route but cannot represent a distinct person who validly applies
on behalf of the complainant under s 4(3). This parallel composite carries
the actual s 4(3) applicant through the same s 12 jurisdiction and
destination-court checks.
-/



structure DVASection4RepresentativeApplicationLodgementLinkFacts where
  representativeApplicationLink : DVASection4OnBehalfComplainantDefinitionLinkFacts
  lodgementFacts : DVASection4ApplicationLodgementFacts
  jurisdictionFacts : DVASection12JurisdictionFacts
  applicationIdentity : Nat
  lodgementApplicationIdentity : Nat
  destinationCourtIdentity : Nat
  jurisdictionConnectingBasis : DVASection12JurisdictionBasis
  jurisdictionConnectingPersonIdentity : Nat
  clerkCourtIdentity : Nat
  electronicAddressCourtIdentity : Nat
  directSubmissionCourtIdentity : Nat

def DVASection4RepresentativeLodgementDestinationMatchesCourt
    (f : DVASection4RepresentativeApplicationLodgementLinkFacts) : Prop :=
  match f.lodgementFacts.route with
  | .withClerk => f.clerkCourtIdentity = f.destinationCourtIdentity
  | .electronically =>
      f.electronicAddressCourtIdentity = f.destinationCourtIdentity
  | .urgentDirectToCourt =>
      f.directSubmissionCourtIdentity = f.destinationCourtIdentity

def DVASection4RepresentativeApplicationLodgementLinked
    (f : DVASection4RepresentativeApplicationLodgementLinkFacts) : Prop :=
  DVASection4OnBehalfComplainantDefinitionLinked
    f.representativeApplicationLink ∧
  DVASection4ApplicationLodgementQualifies f.lodgementFacts ∧
  DVASection12CourtHasJurisdiction f.jurisdictionFacts ∧
  f.jurisdictionFacts.courtFacts.courtIdentity =
    f.destinationCourtIdentity ∧
  DVASection12BasisAllowed f.jurisdictionFacts.textVersion
    f.jurisdictionConnectingBasis ∧
  f.jurisdictionFacts.connectingBasisMatchesCourtArea
    f.jurisdictionConnectingBasis ∧
  DVASection4JurisdictionBasisPersonMatches
    f.jurisdictionConnectingBasis f.jurisdictionConnectingPersonIdentity
    (DVASection1ComplainantPersonIdentity
      f.representativeApplicationLink.complainantEvidence)
    (DVASection1ComplainantPrimaryRespondentIdentity
      f.representativeApplicationLink.complainantEvidence) ∧
  f.applicationIdentity = f.lodgementApplicationIdentity ∧
  DVASection4RepresentativeLodgementDestinationMatchesCourt f

theorem dva_s4_1_b_representative_application_requires_s12_jurisdiction_and_same_court
    (f : DVASection4RepresentativeApplicationLodgementLinkFacts)
    (h : DVASection4RepresentativeApplicationLodgementLinked f) :
    DVASection12CourtHasJurisdiction f.jurisdictionFacts ∧
    f.jurisdictionFacts.courtFacts.courtIdentity =
      f.destinationCourtIdentity := by
  rcases h with ⟨_,_,hJurisdiction,hCourtIdentity,_,_,_,_,_⟩
  exact ⟨hJurisdiction,hCourtIdentity⟩

theorem dva_s4_1_b_representative_lodgement_keeps_same_application_and_destination
    (f : DVASection4RepresentativeApplicationLodgementLinkFacts)
    (h : DVASection4RepresentativeApplicationLodgementLinked f) :
    f.applicationIdentity = f.lodgementApplicationIdentity ∧
    DVASection4RepresentativeLodgementDestinationMatchesCourt f := by
  rcases h with ⟨_,_,_,_,_,_,_,hSameApplication,hDestination⟩
  exact ⟨hSameApplication,hDestination⟩

theorem dva_s4_1_b_representative_rejects_basis_not_allowed_by_text_version
    (f : DVASection4RepresentativeApplicationLodgementLinkFacts)
    (hNotAllowed :
      ¬ DVASection12BasisAllowed f.jurisdictionFacts.textVersion
        f.jurisdictionConnectingBasis) :
    ¬ DVASection4RepresentativeApplicationLodgementLinked f := by
  intro h
  rcases h with ⟨_, _, _, _, hAllowed, _, _, _, _⟩
  exact hNotAllowed hAllowed

private def section4RepresentativeLodgementFixture :
    DVASection4RepresentativeApplicationLodgementLinkFacts :=
  { representativeApplicationLink := {
      applicationFacts := {
        complainantIdentity := 90
        applicantIdentity := 60
        applicantRoute := .otherPersonWithMaterialInterest
        functionaryEvidence := none
        otherPersonHasMaterialInterestInComplainantWellbeing := True
        writtenConsentOfComplainant := True
        childComplainantEvidence := none
        courtConsidersApplicationInChildBestInterests := False
        courtConsidersComplainantUnableToProvideRequiredConsent := False }
      complainantEvidence := section4ChildInCareEvidence }
    lodgementFacts := {
      route := .electronically
      clerkIdentity := 50
      clerkFacts := none
      applicationUrgent := False
      outsideOrdinaryCourtHours := False
      notAnOrdinaryCourtDay := False
      submissionConsistentWithAnyCourtDirection := True }
    jurisdictionFacts := section4JurisdictionFacts
    applicationIdentity := 100
    lodgementApplicationIdentity := 100
    destinationCourtIdentity := 70
    jurisdictionConnectingBasis := .complainantTemporaryResidence
    jurisdictionConnectingPersonIdentity := 90
    clerkCourtIdentity := 70
    electronicAddressCourtIdentity := 70
    directSubmissionCourtIdentity := 70 }

example :
    ¬ DVASection4RepresentativeApplicationLodgementLinked
      { section4RepresentativeLodgementFixture with
        jurisdictionFacts :=
          { section4RepresentativeLodgementFixture.jurisdictionFacts with
            textVersion := .originalAct116
            courtTextVersion := .act31Of2008Schedule1Item1
            connectingBasisMatchesCourtArea := fun basis =>
              basis = .complainantStudy }
        jurisdictionConnectingBasis := .complainantStudy } := by
  apply dva_s4_1_b_representative_rejects_basis_not_allowed_by_text_version
  simp [DVASection12BasisAllowed, section4RepresentativeLodgementFixture,
    section4JurisdictionFacts]

example : DVASection4RepresentativeApplicationLodgementLinked
    section4RepresentativeLodgementFixture := by
  simp [DVASection4RepresentativeApplicationLodgementLinked,
    DVASection4RepresentativeLodgementDestinationMatchesCourt,
    DVASection4JurisdictionBasisPersonMatches,
    DVASection1ComplainantPrimaryRespondentIdentity,
    DVASection4OnBehalfComplainantDefinitionLinked,
    DVASection4OnBehalfApplicationQualifies,
    DVASection4OnBehalfApplicantQualifies,
    DVASection4OnBehalfConsentRequirementSatisfied,
    DVASection4ApplicationLodgementQualifies,
    DVASection12CourtHasJurisdiction,DVASection12BasisAllowed,
    DVASection1CourtQualifies,DVASection1CourtQualifiesForVersion,
    DVASection1ComplainantQualifies,
    DVASection1DirectComplainantQualifies,
    DVASection1DomesticRelationshipEstablished,
    DVASection1DomesticViolenceQualifies,
    DVASection1DomesticViolenceEvidenceForm,
    DVASection1DomesticViolenceEvidenceComplainantIdentity,
    DVASection1DomesticViolenceEvidenceQualifies,
    DVASection1PhysicalAbuseQualifies,
    DVASection1Child,DVASection1ComplainantPersonIdentity,
    section4RepresentativeLodgementFixture,section4JurisdictionFacts,
    section4ChildInCareEvidence,section4PrimaryComplainant,
    section4ComplainantRelationship,section4ComplainantDV]

example : ¬ DVASection4RepresentativeApplicationLodgementLinked
    { section4RepresentativeLodgementFixture with
      lodgementApplicationIdentity := 999 } := by
  simp [DVASection4RepresentativeApplicationLodgementLinked,
    DVASection4RepresentativeLodgementDestinationMatchesCourt,
    DVASection4JurisdictionBasisPersonMatches,
    DVASection1ComplainantPrimaryRespondentIdentity,
    DVASection4OnBehalfComplainantDefinitionLinked,
    DVASection4OnBehalfApplicationQualifies,
    DVASection4OnBehalfApplicantQualifies,
    DVASection4OnBehalfConsentRequirementSatisfied,
    DVASection4ApplicationLodgementQualifies,
    DVASection12CourtHasJurisdiction,DVASection12BasisAllowed,
    DVASection1CourtQualifies,DVASection1CourtQualifiesForVersion,
    DVASection1ComplainantQualifies,
    DVASection1DirectComplainantQualifies,
    DVASection1DomesticRelationshipEstablished,
    DVASection1DomesticViolenceQualifies,
    DVASection1DomesticViolenceEvidenceForm,
    DVASection1DomesticViolenceEvidenceComplainantIdentity,
    DVASection1DomesticViolenceEvidenceQualifies,
    DVASection1PhysicalAbuseQualifies,
    DVASection1Child,DVASection1ComplainantPersonIdentity,
    section4RepresentativeLodgementFixture,section4JurisdictionFacts,
    section4ChildInCareEvidence,section4PrimaryComplainant,
    section4ComplainantRelationship,section4ComplainantDV]

example : ¬ DVASection4RepresentativeApplicationLodgementLinked
    { section4RepresentativeLodgementFixture with
      destinationCourtIdentity := 71 } := by
  simp [DVASection4RepresentativeApplicationLodgementLinked,
    DVASection4RepresentativeLodgementDestinationMatchesCourt,
    DVASection4JurisdictionBasisPersonMatches,
    DVASection1ComplainantPrimaryRespondentIdentity,
    DVASection4OnBehalfComplainantDefinitionLinked,
    DVASection4OnBehalfApplicationQualifies,
    DVASection4OnBehalfApplicantQualifies,
    DVASection4OnBehalfConsentRequirementSatisfied,
    DVASection4ApplicationLodgementQualifies,
    DVASection12CourtHasJurisdiction,DVASection12BasisAllowed,
    DVASection1CourtQualifies,DVASection1CourtQualifiesForVersion,
    DVASection1ComplainantQualifies,
    DVASection1DirectComplainantQualifies,
    DVASection1DomesticRelationshipEstablished,
    DVASection1DomesticViolenceQualifies,
    DVASection1DomesticViolenceEvidenceForm,
    DVASection1DomesticViolenceEvidenceComplainantIdentity,
    DVASection1DomesticViolenceEvidenceQualifies,
    DVASection1PhysicalAbuseQualifies,
    DVASection1Child,DVASection1ComplainantPersonIdentity,
    section4RepresentativeLodgementFixture,section4JurisdictionFacts,
    section4ChildInCareEvidence,section4PrimaryComplainant,
    section4ComplainantRelationship,section4ComplainantDV]


private def section4DirectJurisdictionIdentityFixture :
    DVASection4DirectApplicationJurisdictionIdentityLinkFacts :=
  { lodgementLink := section4LodgementLinkBase .electronically
    jurisdictionConnectingBasis := .complainantTemporaryResidence
    jurisdictionConnectingPersonIdentity := 90 }

example : DVASection4DirectApplicationJurisdictionIdentityLinked
    section4DirectJurisdictionIdentityFixture := by
  simp [DVASection4DirectApplicationJurisdictionIdentityLinked,
    DVASection4JurisdictionBasisPersonMatches,
    DVASection4ApplicationLodgementDefinitionLinked,
    DVASection4DirectApplicationPermitted,
    DVASection4ApplicationLodgementQualifies,
    DVASection4LodgementDestinationMatchesCourt,
    DVASection12CourtHasJurisdiction,DVASection12BasisAllowed,
    DVASection1CourtQualifies,DVASection1CourtQualifiesForVersion,
    DVASection1ComplainantQualifies,
    DVASection1DirectComplainantQualifies,
    DVASection1DomesticRelationshipEstablished,
    DVASection1DomesticViolenceQualifies,
    DVASection1DomesticViolenceEvidenceForm,
    DVASection1DomesticViolenceEvidenceComplainantIdentity,
    DVASection1DomesticViolenceEvidenceQualifies,
    DVASection1PhysicalAbuseQualifies,
    DVASection1Child,DVASection1ComplainantPersonIdentity,
    DVASection1ComplainantPrimaryRespondentIdentity,
    section4DirectJurisdictionIdentityFixture,section4LodgementLinkBase,
    section4JurisdictionFacts,section4ChildInCareEvidence,
    section4PrimaryComplainant,section4ComplainantRelationship,
    section4ComplainantDV]

example : ¬ DVASection4DirectApplicationJurisdictionIdentityLinked
    { section4DirectJurisdictionIdentityFixture with
      jurisdictionConnectingPersonIdentity := 91 } := by
  simp [DVASection4DirectApplicationJurisdictionIdentityLinked,
    DVASection4JurisdictionBasisPersonMatches,
    DVASection4ApplicationLodgementDefinitionLinked,
    DVASection4DirectApplicationPermitted,
    DVASection4ApplicationLodgementQualifies,
    DVASection4LodgementDestinationMatchesCourt,
    DVASection12CourtHasJurisdiction,DVASection12BasisAllowed,
    DVASection1CourtQualifies,DVASection1CourtQualifiesForVersion,
    DVASection1ComplainantQualifies,
    DVASection1DirectComplainantQualifies,
    DVASection1DomesticRelationshipEstablished,
    DVASection1DomesticViolenceQualifies,
    DVASection1DomesticViolenceEvidenceForm,
    DVASection1DomesticViolenceEvidenceComplainantIdentity,
    DVASection1DomesticViolenceEvidenceQualifies,
    DVASection1PhysicalAbuseQualifies,
    DVASection1Child,DVASection1ComplainantPersonIdentity,
    DVASection1ComplainantPrimaryRespondentIdentity,
    section4DirectJurisdictionIdentityFixture,section4LodgementLinkBase,
    section4JurisdictionFacts,section4ChildInCareEvidence,
    section4PrimaryComplainant,section4ComplainantRelationship,
    section4ComplainantDV]

example : ¬ DVASection4RepresentativeApplicationLodgementLinked
    { section4RepresentativeLodgementFixture with
      jurisdictionConnectingPersonIdentity := 91 } := by
  simp [DVASection4RepresentativeApplicationLodgementLinked,
    DVASection4RepresentativeLodgementDestinationMatchesCourt,
    DVASection4JurisdictionBasisPersonMatches,
    DVASection1ComplainantPrimaryRespondentIdentity,
    DVASection4OnBehalfComplainantDefinitionLinked,
    DVASection4OnBehalfApplicationQualifies,
    DVASection4OnBehalfApplicantQualifies,
    DVASection4OnBehalfConsentRequirementSatisfied,
    DVASection4ApplicationLodgementQualifies,
    DVASection12CourtHasJurisdiction,DVASection12BasisAllowed,
    DVASection1CourtQualifies,DVASection1CourtQualifiesForVersion,
    DVASection1ComplainantQualifies,
    DVASection1DirectComplainantQualifies,
    DVASection1DomesticRelationshipEstablished,
    DVASection1DomesticViolenceQualifies,
    DVASection1DomesticViolenceEvidenceForm,
    DVASection1DomesticViolenceEvidenceComplainantIdentity,
    DVASection1DomesticViolenceEvidenceQualifies,
    DVASection1PhysicalAbuseQualifies,
    DVASection1Child,DVASection1ComplainantPersonIdentity,
    section4RepresentativeLodgementFixture,section4JurisdictionFacts,
    section4ChildInCareEvidence,section4PrimaryComplainant,
    section4ComplainantRelationship,section4ComplainantDV]


private def section4RespondentJurisdictionIdentityFixture :
    DVASection4DirectApplicationJurisdictionIdentityLinkFacts :=
  { lodgementLink := {
      section4LodgementLinkBase .electronically with
      jurisdictionFacts := {
        section4JurisdictionFacts with
        connectingBasisMatchesCourtArea := fun basis =>
          basis = .respondentTemporaryResidence } }
    jurisdictionConnectingBasis := .respondentTemporaryResidence
    jurisdictionConnectingPersonIdentity := 20 }

example : DVASection4DirectApplicationJurisdictionIdentityLinked
    section4RespondentJurisdictionIdentityFixture := by
  simp [DVASection4DirectApplicationJurisdictionIdentityLinked,
    DVASection4JurisdictionBasisPersonMatches,
    DVASection4ApplicationLodgementDefinitionLinked,
    DVASection4DirectApplicationPermitted,
    DVASection4ApplicationLodgementQualifies,
    DVASection4LodgementDestinationMatchesCourt,
    DVASection12CourtHasJurisdiction,DVASection12BasisAllowed,
    DVASection1CourtQualifies,DVASection1CourtQualifiesForVersion,
    DVASection1ComplainantQualifies,
    DVASection1DirectComplainantQualifies,
    DVASection1DomesticRelationshipEstablished,
    DVASection1DomesticViolenceQualifies,
    DVASection1DomesticViolenceEvidenceForm,
    DVASection1DomesticViolenceEvidenceComplainantIdentity,
    DVASection1DomesticViolenceEvidenceQualifies,
    DVASection1PhysicalAbuseQualifies,
    DVASection1Child,DVASection1ComplainantPersonIdentity,
    DVASection1ComplainantPrimaryRespondentIdentity,
    section4RespondentJurisdictionIdentityFixture,
    section4LodgementLinkBase,section4JurisdictionFacts,
    section4ChildInCareEvidence,section4PrimaryComplainant,
    section4ComplainantRelationship,section4ComplainantDV]

example : ¬ DVASection4DirectApplicationJurisdictionIdentityLinked
    { section4RespondentJurisdictionIdentityFixture with
      jurisdictionConnectingPersonIdentity := 90 } := by
  simp [DVASection4DirectApplicationJurisdictionIdentityLinked,
    DVASection4JurisdictionBasisPersonMatches,
    DVASection4ApplicationLodgementDefinitionLinked,
    DVASection4DirectApplicationPermitted,
    DVASection4ApplicationLodgementQualifies,
    DVASection4LodgementDestinationMatchesCourt,
    DVASection12CourtHasJurisdiction,DVASection12BasisAllowed,
    DVASection1CourtQualifies,DVASection1CourtQualifiesForVersion,
    DVASection1ComplainantQualifies,
    DVASection1DirectComplainantQualifies,
    DVASection1DomesticRelationshipEstablished,
    DVASection1DomesticViolenceQualifies,
    DVASection1DomesticViolenceEvidenceForm,
    DVASection1DomesticViolenceEvidenceComplainantIdentity,
    DVASection1DomesticViolenceEvidenceQualifies,
    DVASection1PhysicalAbuseQualifies,
    DVASection1Child,DVASection1ComplainantPersonIdentity,
    DVASection1ComplainantPrimaryRespondentIdentity,
    section4RespondentJurisdictionIdentityFixture,
    section4LodgementLinkBase,section4JurisdictionFacts,
    section4ChildInCareEvidence,section4PrimaryComplainant,
    section4ComplainantRelationship,section4ComplainantDV]

private def section4CauseOfActionJurisdictionIdentityFixture :
    DVASection4DirectApplicationJurisdictionIdentityLinkFacts :=
  { lodgementLink := {
      section4LodgementLinkBase .electronically with
      jurisdictionFacts := {
        section4JurisdictionFacts with
        connectingBasisMatchesCourtArea := fun basis =>
          basis = .causeOfAction } }
    jurisdictionConnectingBasis := .causeOfAction
    jurisdictionConnectingPersonIdentity := 999 }

example : DVASection4DirectApplicationJurisdictionIdentityLinked
    section4CauseOfActionJurisdictionIdentityFixture := by
  simp [DVASection4DirectApplicationJurisdictionIdentityLinked,
    DVASection4JurisdictionBasisPersonMatches,
    DVASection4ApplicationLodgementDefinitionLinked,
    DVASection4DirectApplicationPermitted,
    DVASection4ApplicationLodgementQualifies,
    DVASection4LodgementDestinationMatchesCourt,
    DVASection12CourtHasJurisdiction,DVASection12BasisAllowed,
    DVASection1CourtQualifies,DVASection1CourtQualifiesForVersion,
    DVASection1ComplainantQualifies,
    DVASection1DirectComplainantQualifies,
    DVASection1DomesticRelationshipEstablished,
    DVASection1DomesticViolenceQualifies,
    DVASection1DomesticViolenceEvidenceForm,
    DVASection1DomesticViolenceEvidenceComplainantIdentity,
    DVASection1DomesticViolenceEvidenceQualifies,
    DVASection1PhysicalAbuseQualifies,
    DVASection1Child,DVASection1ComplainantPersonIdentity,
    DVASection1ComplainantPrimaryRespondentIdentity,
    section4CauseOfActionJurisdictionIdentityFixture,
    section4LodgementLinkBase,section4JurisdictionFacts,
    section4ChildInCareEvidence,section4PrimaryComplainant,
    section4ComplainantRelationship,section4ComplainantDV]


private def section4OutsideHoursConsiderationFixture :
    DVASection4OutsideHoursConsiderationFacts :=
  { applicationFacts := {
      applicantIdentity := 90
      complainantEvidence := section4ChildInCareEvidence
      applicationMade := True
      applicationMadeExParte := True
      prescribedFormAndMannerRequirementSatisfied := True }
    courtFacts := section4JurisdictionFacts.courtFacts
    courtIdentity := 70
    applicationCourtIdentity := 70
    applicationIdentity := 100
    considerationApplicationIdentity := 100
    assessmentCourtIdentity := 70
    assessmentComplainantIdentity := 90
    informationInApplicationSupportsReasonableBeliefOfHarm := True
    courtSatisfiedReasonableBeliefOfHarm := True
    complainantSufferingOrMaySufferHarm := True
    harmIfApplicationNotDealtWithImmediately := True
    considerationOutsideOrdinaryCourtHours := True
    considerationOnNonOrdinaryCourtDay := False }

example : DVASection4OutsideHoursConsiderationAvailable
    section4OutsideHoursConsiderationFixture := by
  simp [DVASection4OutsideHoursConsiderationAvailable,
    DVASection4DirectApplicationPermitted,
    DVASection1CourtQualifies,DVASection1CourtQualifiesForVersion,
    DVASection1ComplainantQualifies,
    DVASection1DirectComplainantQualifies,
    DVASection1DomesticRelationshipEstablished,
    DVASection1DomesticViolenceQualifies,
    DVASection1DomesticViolenceEvidenceForm,
    DVASection1DomesticViolenceEvidenceComplainantIdentity,
    DVASection1DomesticViolenceEvidenceQualifies,
    DVASection1PhysicalAbuseQualifies,
    DVASection1Child,DVASection1ComplainantPersonIdentity,
    section4OutsideHoursConsiderationFixture,section4JurisdictionFacts,
    section4ChildInCareEvidence,
    section4PrimaryComplainant,section4ComplainantRelationship,
    section4ComplainantDV]

example : ¬ DVASection4OutsideHoursConsiderationAvailable
    { section4OutsideHoursConsiderationFixture with
      considerationApplicationIdentity := 999 } := by
  simp [DVASection4OutsideHoursConsiderationAvailable,
    DVASection4DirectApplicationPermitted,
    DVASection1CourtQualifies,DVASection1CourtQualifiesForVersion,
    DVASection1ComplainantQualifies,
    DVASection1DirectComplainantQualifies,
    DVASection1DomesticRelationshipEstablished,
    DVASection1DomesticViolenceQualifies,
    DVASection1DomesticViolenceEvidenceForm,
    DVASection1DomesticViolenceEvidenceComplainantIdentity,
    DVASection1DomesticViolenceEvidenceQualifies,
    DVASection1PhysicalAbuseQualifies,
    DVASection1Child,DVASection1ComplainantPersonIdentity,
    section4OutsideHoursConsiderationFixture,section4JurisdictionFacts,
    section4ChildInCareEvidence,
    section4PrimaryComplainant,section4ComplainantRelationship,
    section4ComplainantDV]

example : ¬ DVASection4OutsideHoursConsiderationAvailable
    { section4OutsideHoursConsiderationFixture with
      assessmentCourtIdentity := 71 } := by
  simp [DVASection4OutsideHoursConsiderationAvailable,
    DVASection4DirectApplicationPermitted,
    DVASection1CourtQualifies,DVASection1CourtQualifiesForVersion,
    DVASection1ComplainantQualifies,
    DVASection1DirectComplainantQualifies,
    DVASection1DomesticRelationshipEstablished,
    DVASection1DomesticViolenceQualifies,
    DVASection1DomesticViolenceEvidenceForm,
    DVASection1DomesticViolenceEvidenceComplainantIdentity,
    DVASection1DomesticViolenceEvidenceQualifies,
    DVASection1PhysicalAbuseQualifies,
    DVASection1Child,DVASection1ComplainantPersonIdentity,
    section4OutsideHoursConsiderationFixture,section4JurisdictionFacts,
    section4ChildInCareEvidence,
    section4PrimaryComplainant,section4ComplainantRelationship,
    section4ComplainantDV]

example : ¬ DVASection4OutsideHoursConsiderationAvailable
    { section4OutsideHoursConsiderationFixture with
      assessmentComplainantIdentity := 10 } := by
  simp [DVASection4OutsideHoursConsiderationAvailable,
    DVASection4DirectApplicationPermitted,
    DVASection1CourtQualifies,DVASection1CourtQualifiesForVersion,
    DVASection1ComplainantQualifies,
    DVASection1DirectComplainantQualifies,
    DVASection1DomesticRelationshipEstablished,
    DVASection1DomesticViolenceQualifies,
    DVASection1DomesticViolenceEvidenceForm,
    DVASection1DomesticViolenceEvidenceComplainantIdentity,
    DVASection1DomesticViolenceEvidenceQualifies,
    DVASection1PhysicalAbuseQualifies,
    DVASection1Child,DVASection1ComplainantPersonIdentity,
    section4OutsideHoursConsiderationFixture,section4JurisdictionFacts,
    section4ChildInCareEvidence,
    section4PrimaryComplainant,section4ComplainantRelationship,
    section4ComplainantDV]


private def section4OutsideHoursApplicationLinkFixture :
    DVASection4OutsideHoursApplicationLinkFacts :=
  { considerationFacts := section4OutsideHoursConsiderationFixture
    lodgementLink := {
      lodgementLink := section4LodgementLinkBase .urgentDirectToCourt
      jurisdictionConnectingBasis := .complainantTemporaryResidence
      jurisdictionConnectingPersonIdentity := 90 } }

example : DVASection4OutsideHoursApplicationLinked
    section4OutsideHoursApplicationLinkFixture := by
  simp [DVASection4OutsideHoursApplicationLinked,
    DVASection4OutsideHoursConsiderationAvailable,
    DVASection4DirectApplicationJurisdictionIdentityLinked,
    DVASection4JurisdictionBasisPersonMatches,
    DVASection4ApplicationLodgementDefinitionLinked,
    DVASection4DirectApplicationPermitted,
    DVASection4ApplicationLodgementQualifies,
    DVASection4LodgementDestinationMatchesCourt,
    DVASection1CourtQualifies,DVASection1CourtQualifiesForVersion,
    DVASection12CourtHasJurisdiction,DVASection12BasisAllowed,
    DVASection1ComplainantQualifies,
    DVASection1DirectComplainantQualifies,
    DVASection1DomesticRelationshipEstablished,
    DVASection1DomesticViolenceQualifies,
    DVASection1DomesticViolenceEvidenceForm,
    DVASection1DomesticViolenceEvidenceComplainantIdentity,
    DVASection1DomesticViolenceEvidenceQualifies,
    DVASection1PhysicalAbuseQualifies,
    DVASection1Child,DVASection1ComplainantPersonIdentity,
    DVASection1ComplainantPrimaryRespondentIdentity,
    section4OutsideHoursApplicationLinkFixture,
    section4OutsideHoursConsiderationFixture,section4LodgementLinkBase,
    section4JurisdictionFacts,section4ChildInCareEvidence,
    section4PrimaryComplainant,section4ComplainantRelationship,
    section4ComplainantDV]

example : ¬ DVASection4OutsideHoursApplicationLinked
    { section4OutsideHoursApplicationLinkFixture with
      considerationFacts := {
        section4OutsideHoursConsiderationFixture with
        applicationIdentity := 999 } } := by
  simp [DVASection4OutsideHoursApplicationLinked,
    DVASection4OutsideHoursConsiderationAvailable,
    DVASection4DirectApplicationJurisdictionIdentityLinked,
    DVASection4JurisdictionBasisPersonMatches,
    DVASection4ApplicationLodgementDefinitionLinked,
    DVASection4DirectApplicationPermitted,
    DVASection4ApplicationLodgementQualifies,
    DVASection4LodgementDestinationMatchesCourt,
    DVASection1CourtQualifies,DVASection1CourtQualifiesForVersion,
    DVASection12CourtHasJurisdiction,DVASection12BasisAllowed,
    DVASection1ComplainantQualifies,
    DVASection1DirectComplainantQualifies,
    DVASection1DomesticRelationshipEstablished,
    DVASection1DomesticViolenceQualifies,
    DVASection1DomesticViolenceEvidenceForm,
    DVASection1DomesticViolenceEvidenceComplainantIdentity,
    DVASection1DomesticViolenceEvidenceQualifies,
    DVASection1PhysicalAbuseQualifies,
    DVASection1Child,DVASection1ComplainantPersonIdentity,
    DVASection1ComplainantPrimaryRespondentIdentity,
    section4OutsideHoursApplicationLinkFixture,
    section4OutsideHoursConsiderationFixture,section4LodgementLinkBase,
    section4JurisdictionFacts,section4ChildInCareEvidence,
    section4PrimaryComplainant,section4ComplainantRelationship,
    section4ComplainantDV]

example : ¬ DVASection4OutsideHoursApplicationLinked
    { section4OutsideHoursApplicationLinkFixture with
      lodgementLink := {
        section4OutsideHoursApplicationLinkFixture.lodgementLink with
        jurisdictionConnectingPersonIdentity := 91 } } := by
  simp [DVASection4OutsideHoursApplicationLinked,
    DVASection4OutsideHoursConsiderationAvailable,
    DVASection4DirectApplicationJurisdictionIdentityLinked,
    DVASection4JurisdictionBasisPersonMatches,
    DVASection4ApplicationLodgementDefinitionLinked,
    DVASection4DirectApplicationPermitted,
    DVASection4ApplicationLodgementQualifies,
    DVASection4LodgementDestinationMatchesCourt,
    DVASection1CourtQualifies,DVASection1CourtQualifiesForVersion,
    DVASection12CourtHasJurisdiction,DVASection12BasisAllowed,
    DVASection1ComplainantQualifies,
    DVASection1DirectComplainantQualifies,
    DVASection1DomesticRelationshipEstablished,
    DVASection1DomesticViolenceQualifies,
    DVASection1DomesticViolenceEvidenceForm,
    DVASection1DomesticViolenceEvidenceComplainantIdentity,
    DVASection1DomesticViolenceEvidenceQualifies,
    DVASection1PhysicalAbuseQualifies,
    DVASection1Child,DVASection1ComplainantPersonIdentity,
    DVASection1ComplainantPrimaryRespondentIdentity,
    section4OutsideHoursApplicationLinkFixture,
    section4OutsideHoursConsiderationFixture,section4LodgementLinkBase,
    section4JurisdictionFacts,section4ChildInCareEvidence,
    section4PrimaryComplainant,section4ComplainantRelationship,
    section4ComplainantDV]


end DomesticViolenceAct
