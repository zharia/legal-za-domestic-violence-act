import DomesticViolence.Regulations
import DomesticViolence.ElectronicCommunications

/-!
# Domestic Violence Regulations 2022 — substantive rules for regulations 2–8

This module models regulatory procedure separately from the Act's enabling
duties. It preserves the Gazette's “corresponds substantially” standard and
does not treat form presence as proof that statutory facts are true.
-/

namespace DomesticViolenceAct

/-! ## Regulation 1 — definitions and interpretation

These definitions are kept at the delegated-instrument layer. They do not
silently redefine terms already assigned meanings by the Act. -/

def Regulation1ActName : String := "Domestic Violence Act, 1998"
def Regulation1ActNumber : Nat := 116
def Regulation1ICMSMeaning : String := "integrated case management system"

inductive Regulation1ElectronicServiceMedium where
  | facsimile
  | electronicMail
  | shortMessageService
  | multimediaMessagingService
  | socialMedia
  | otherElectronicMedium
  deriving DecidableEq, Repr

inductive Regulation1MaterialInterestKind where
  | economic
  | financial
  | physical
  | psychological
  | medical
  | emotional
  | otherMaterialInterest
  deriving DecidableEq, Repr

inductive Regulation1OfficialLanguage where
  | sepedi
  | sesotho
  | setswana
  | siSwati
  | tshivenda
  | xitsonga
  | afrikaans
  | english
  | isiNdebele
  | isiXhosa
  | isiZulu
  deriving DecidableEq, Repr

def Regulation1OfficialLanguages : List Regulation1OfficialLanguage :=
  [.sepedi, .sesotho, .setswana, .siSwati, .tshivenda, .xitsonga,
   .afrikaans, .english, .isiNdebele, .isiXhosa, .isiZulu]

inductive Regulation1AgeCategory where
  | male
  | female
  deriving DecidableEq, Repr

def Regulation1OlderPersonAgeThreshold (category : Regulation1AgeCategory) : Nat :=
  match category with
  | .male => 65
  | .female => 60

def Regulation1IsOlderPerson
    (category : Regulation1AgeCategory) (age : Nat) : Prop :=
  Regulation1OlderPersonAgeThreshold category ≤ age

inductive Regulation1DocumentOrigin where
  | scannedFromOriginal
  | createdElectronically
  | uploadedFromIntegratedRepository
  | downloadedFromIntegratedRepository
  | uploadedFromOnlinePortal
  | downloadedFromOnlinePortal
  deriving DecidableEq, Repr

def Regulation1DocumentIsOriginal
    (_origin : Regulation1DocumentOrigin) : Prop := True

structure Regulation1ElectronicOathProcedure where
  documentRequiresOathOrAffirmation : Prop
  documentSubmittedElectronicallyOrPortal : Prop
  audioVisualOathUsed : Prop
  clerkAdministersOathOrAffirmationByAudioVisual : Prop
  documentSignedBeforeOathOrAffirmation : Prop

def Regulation1ElectronicOathCompliant
    (o : Regulation1ElectronicOathProcedure) : Prop :=
  o.audioVisualOathUsed →
    (o.documentRequiresOathOrAffirmation ∧
     o.documentSubmittedElectronicallyOrPortal ∧
     o.clerkAdministersOathOrAffirmationByAudioVisual ∧
     o.documentSignedBeforeOathOrAffirmation)

structure Regulation1OnlinePortalCharacteristics where
  webBasedPlatform : Prop
  speciallyDesignedForDomesticViolenceAccess : Prop
  complainantOrAnyPersonCanApplyForProtectionOrder : Prop
  complainantOrAnyPersonCanAccessRelatedInformationAndDocuments : Prop

def Regulation1OnlinePortalCompliant
    (p : Regulation1OnlinePortalCharacteristics) : Prop :=
  p.webBasedPlatform ∧
  p.speciallyDesignedForDomesticViolenceAccess ∧
  p.complainantOrAnyPersonCanApplyForProtectionOrder ∧
  p.complainantOrAnyPersonCanAccessRelatedInformationAndDocuments

structure Regulation1SocialMediaCharacteristics where
  onlineTechnologyToolOrForm : Prop
  electronicCommunicationViaInternet : Prop
  usersCreateOnlineCommunities : Prop
  usersShareInformationIdeasMessagesOrContent : Prop

def Regulation1SocialMediaCompliant
    (s : Regulation1SocialMediaCharacteristics) : Prop :=
  s.onlineTechnologyToolOrForm ∧
  s.electronicCommunicationViaInternet ∧
  s.usersCreateOnlineCommunities ∧
  s.usersShareInformationIdeasMessagesOrContent


inductive RegulationRecipient
  | socialWorker
  | sapsMember
  deriving DecidableEq, Repr

/-- Protected-person classes expressly named in Regulations 4(1) and 5(1). -/
inductive RegulationProtectedPersonClass
  | child
  | personWithDisability
  | olderPerson
  deriving DecidableEq, Repr

inductive RegulationSubmissionChannel
  | byHand
  | electronically
  | onlinePortal
  deriving DecidableEq, Repr

/-- Regulation 2: the section 2(b) notice must correspond substantially
with Form 1. -/
structure Regulation2Notice where
  correspondsSubstantiallyWithForm1 : Prop

def Regulation2Compliant (n : Regulation2Notice) : Prop :=
  n.correspondsSubstantiallyWithForm1

/-- Regulation 3(1)(a) permits the substantive explanation to be given
to either the complainant or a person acting on the complainant's behalf.
The remaining notice-delivery, reading, inquiry and request steps are
addressed to the complainant as the regulation separately specifies. -/
inductive Regulation3ExplanationRecipient where
  | complainant
  | personActingOnComplainantBehalf
  deriving DecidableEq, Repr

/-- Regulation 3 expands the content and delivery steps for the section 2(c)
explanation. The responsible actor and the two recipient routes are explicit;
request-dependent explanations remain conditional. -/
structure Regulation3Explanation where
  reasonablyPossibleToPerformRegulation3 : Prop
  actorIdentity : Nat
  actorIsSapsMember : Prop
  complainantIdentity : Nat
  explanationRecipient : Regulation3ExplanationRecipient
  explanationRecipientIdentity : Nat
  explainsSapsAssistanceAsCircumstancesRequire : Prop
  explainsSuitableShelterAndMedicalTreatmentArrangements : Prop
  explainsProtectionOrderRightEvenWithoutCriminalComplaint : Prop
  explainsSimultaneousSafetyMonitoringNoticeForSafetyHealthWellbeing : Prop
  explainsCriminalComplaintRight : Prop
  explainsPurposeOfNotice : Prop
  handsNoticeToComplainant : Prop
  readsNoticeToComplainant : Prop
  directsComplainantToWebsiteForNotice : Prop
  asksWhetherContentsUnderstood : Prop
  asksWhetherFurtherInformationRequired : Prop
  complainantRequestsFurtherExplanation : Prop
  explainsUnunderstoodNoticePartOnRequest : Prop
  explainsRemediesAndComplaintRightOnRequest : Prop
  informsClerkCanAnswerRemainingQuestions : Prop
  informsOfOnlineApplicationOptionAndAccess : Prop

def Regulation3Compliant (e : Regulation3Explanation) : Prop :=
  e.reasonablyPossibleToPerformRegulation3 →
    (0 < e.actorIdentity ∧
     e.actorIsSapsMember ∧
     0 < e.complainantIdentity ∧
     0 < e.explanationRecipientIdentity ∧
     (match e.explanationRecipient with
      | .complainant =>
          e.explanationRecipientIdentity = e.complainantIdentity
      | .personActingOnComplainantBehalf =>
          e.explanationRecipientIdentity ≠ e.complainantIdentity) ∧
     e.explainsSapsAssistanceAsCircumstancesRequire ∧
     e.explainsSuitableShelterAndMedicalTreatmentArrangements ∧
     e.explainsProtectionOrderRightEvenWithoutCriminalComplaint ∧
     e.explainsSimultaneousSafetyMonitoringNoticeForSafetyHealthWellbeing ∧
     e.explainsCriminalComplaintRight ∧
     e.explainsPurposeOfNotice ∧
     e.handsNoticeToComplainant ∧
     e.readsNoticeToComplainant ∧
     e.directsComplainantToWebsiteForNotice ∧
     e.asksWhetherContentsUnderstood ∧
     e.asksWhetherFurtherInformationRequired ∧
     (e.complainantRequestsFurtherExplanation →
       e.explainsUnunderstoodNoticePartOnRequest ∧
       e.explainsRemediesAndComplaintRightOnRequest) ∧
     e.informsClerkCanAnswerRemainingQuestions ∧
     e.informsOfOnlineApplicationOptionAndAccess)

/-- Regulation 4: Form 2 is prepared, signed and submitted by hand or
electronically to one of the two statutory recipients. -/
structure Regulation4FunctionaryReport where
  reasonableGroundsAssessment : ReasonableGroundsAssessment
  /-- Correlation token for the functionary who makes the regulation 4 report. -/
  functionaryIdentity : Option Nat := none
  potentialComplainantProtectedClass : Option RegulationProtectedPersonClass := none
  reportPrepared : Prop
  reportSubmitted : Prop
  reportCorrespondsSubstantiallyWithForm2 : Prop
  reportSignedByFunctionary : Prop
  recipient : RegulationRecipient
  channel : RegulationSubmissionChannel

def Regulation4ReportingTrigger (r : Regulation4FunctionaryReport) : Prop :=
  r.reasonableGroundsAssessment.FunctionaryDetermined

def Regulation4Compliant (r : Regulation4FunctionaryReport) : Prop :=
  Regulation4ReportingTrigger r →
    (r.potentialComplainantProtectedClass.isSome = true ∧
     r.reportPrepared ∧ r.reportSubmitted ∧
     r.reportCorrespondsSubstantiallyWithForm2 ∧
     r.reportSignedByFunctionary ∧ r.channel ≠ .onlinePortal)

/-- The functionary who makes the regulation 4(1) assessment/report must
satisfy the section 1 definition. The identity token binds that qualification
to the same person represented by the Form 2 reporting record. -/
structure Regulation4FunctionaryDefinitionLink where
  report : Regulation4FunctionaryReport
  qualification : FunctionaryQualification
  qualificationIdentity : Nat

def Regulation4FunctionaryDefinitionLinkedCompliant
    (link : Regulation4FunctionaryDefinitionLink) : Prop :=
  Regulation4Compliant link.report ∧
    (Regulation4ReportingTrigger link.report →
      (link.report.functionaryIdentity = some link.qualificationIdentity ∧
       IsFunctionary link.qualification))

theorem regulation4_link_requires_qualified_functionary
    (link : Regulation4FunctionaryDefinitionLink)
    (h : Regulation4FunctionaryDefinitionLinkedCompliant link)
    (hTrigger : Regulation4ReportingTrigger link.report) :
    IsFunctionary link.qualification :=
  (h.2 hTrigger).2

theorem regulation4_link_requires_same_functionary_identity
    (link : Regulation4FunctionaryDefinitionLink)
    (h : Regulation4FunctionaryDefinitionLinkedCompliant link)
    (hTrigger : Regulation4ReportingTrigger link.report) :
    link.report.functionaryIdentity = some link.qualificationIdentity :=
  (h.2 hTrigger).1

/-- Regulation 5: the adult report is an affidavit substantially corresponding
with Form 3 and is submitted as soon as possible. -/
structure Regulation5AdultReport where
  reporterIsAdult : Prop
  reportedPersonProtectedClass : Option RegulationProtectedPersonClass := none
  knows : Prop
  reasonableGroundsAssessment : ReasonableGroundsAssessment
  submittedAsSoonAsPossible : Prop
  affidavitPrepared : Prop
  affidavitCorrespondsSubstantiallyWithForm3 : Prop
  affidavitSignedByAdultReporter : Prop
  recipient : RegulationRecipient
  channel : RegulationSubmissionChannel

def Regulation5ReportingTrigger (r : Regulation5AdultReport) : Prop :=
  r.reporterIsAdult ∧
    r.reportedPersonProtectedClass.isSome = true ∧
    (r.knows ∨ r.reasonableGroundsAssessment.AdultReporterDetermined)

def Regulation5Compliant (r : Regulation5AdultReport) : Prop :=
  Regulation5ReportingTrigger r →
    (r.submittedAsSoonAsPossible ∧ r.affidavitPrepared ∧
     r.affidavitCorrespondsSubstantiallyWithForm3 ∧
     r.affidavitSignedByAdultReporter ∧ r.channel ≠ .onlinePortal)

/-- Regulation 6 distinguishes the shelter/health-establishment list (Form 4)
from the peace-officer notice (Form 5), including publication and language. -/
structure Regulation6ListAndNotice where
  listCorrespondsSubstantiallyWithForm4 : Prop
  listPublishedOnHealthJusticeAndSocialDevelopmentWebsites : Prop
  listGivenByHandOrElectronically : Prop
  recipientOrRepresentativeDirectedToAccessLocation : Prop
  reasonablyPossibleToProvideChosenOfficialLanguage : Prop
  listProvidedInChosenOfficialLanguage : Prop
  noticeHandedToComplainant : Prop
  noticeCorrespondsSubstantiallyWithForm5 : Prop
  listAndNoticeAccessibleOnJusticeWebsite : Prop
  relevantDepartmentWebsiteAddressIncluded : Prop

def Regulation6Compliant (f : Regulation6ListAndNotice) : Prop :=
  f.listCorrespondsSubstantiallyWithForm4 ∧
  f.listPublishedOnHealthJusticeAndSocialDevelopmentWebsites ∧
  f.listGivenByHandOrElectronically ∧
  f.recipientOrRepresentativeDirectedToAccessLocation ∧
  (f.reasonablyPossibleToProvideChosenOfficialLanguage →
    f.listProvidedInChosenOfficialLanguage) ∧
  f.noticeHandedToComplainant ∧
  f.noticeCorrespondsSubstantiallyWithForm5 ∧
  f.listAndNoticeAccessibleOnJusticeWebsite ∧
  f.relevantDepartmentWebsiteAddressIncluded

/-- Regulation 7 prescribes the application channel, affidavit content and
additional evidence for representative applications. -/
structure Regulation7Application where
  formCorrespondsSubstantiallyWithForm6 : Prop
  applicationSubmittedToClerk : Prop
  channel : RegulationSubmissionChannel
  affidavitStatesUnderlyingFacts : Prop
  affidavitStatesNatureOfOrder : Prop
  affidavitStatesPoliceStationForLikelyBreachReport : Prop
  affidavitStatesPreferredOrAttendableCourt : Prop
  madeByRepresentative : Prop
  representativeStatesMaterialInterestGrounds : Prop
  representativeStatesOccupationAndCapacity : Prop
  statutoryConsentExceptionApplies : Prop
  proofOfWrittenConsentIncluded : Prop
  consentFormCorrespondsSubstantiallyWithForm7 : Prop
  supportingAffidavitSubmitted : Prop

def Regulation7Compliant (a : Regulation7Application) : Prop :=
  a.formCorrespondsSubstantiallyWithForm6 ∧
  a.applicationSubmittedToClerk ∧
  (a.channel = .byHand ∨ a.channel = .electronically ∨
    a.channel = .onlinePortal) ∧
  a.affidavitStatesUnderlyingFacts ∧
  a.affidavitStatesNatureOfOrder ∧
  a.affidavitStatesPoliceStationForLikelyBreachReport ∧
  a.affidavitStatesPreferredOrAttendableCourt ∧
  (a.madeByRepresentative →
    (a.representativeStatesMaterialInterestGrounds ∧
     a.representativeStatesOccupationAndCapacity ∧
     (a.statutoryConsentExceptionApplies ∨
       (a.proofOfWrittenConsentIncluded ∧
        a.consentFormCorrespondsSubstantiallyWithForm7))))


/-! Regulation 7(1A), inserted by R.5966 (GG 52228, 7 March 2025):
the applicant/complainant's personal information is on Form 6A and the
Form 6A is not served on the respondent. This is versioned; it is not
backdated to the earlier Form 6 Part 1/Part 2 arrangement. -/

structure RegulationEffectiveDate where
  year : Nat
  month : Nat
  day : Nat
  deriving DecidableEq, Repr

def RegulationDateBefore
    (left right : RegulationEffectiveDate) : Prop :=
  left.year < right.year ∨
    (left.year = right.year ∧ left.month < right.month) ∨
    (left.year = right.year ∧ left.month = right.month ∧ left.day < right.day)

def RegulationDateOnOrAfter
    (left right : RegulationEffectiveDate) : Prop :=
  ¬ RegulationDateBefore left right


/-! R.7372 (GG 54519, 17 April 2026) inserted the defined term “sign”
into regulation 1(1). The Regulation-specific definition is prospective
from publication; it is not used to invalidate earlier signatures. -/

structure Regulation1VersionedSignatureFacts where
  signatureDate : RegulationEffectiveDate
  signature : RegulatorySignature

def Regulation1VersionedSignatureCompliant
    (f : Regulation1VersionedSignatureFacts) : Prop :=
  RegulationDateOnOrAfter f.signatureDate ⟨2026,4,17⟩ →
    QualifiesAsSignUnderRegulation1 f.signature

structure Regulation7VersionedApplicationFacts where
  applicationDate : RegulationEffectiveDate
  applicationIdentity : Nat
  form6AApplicationIdentity : Nat
  application : Regulation7Application
  personalInformationBelongsToComplainantOrApplicant : Prop
  form6ACorrespondsSubstantiallyWithPrescribedForm : Prop
  form6AHandling : Form6InformationHandling

def Regulation7VersionedApplicationCompliant
    (f : Regulation7VersionedApplicationFacts) : Prop :=
  Regulation7Compliant f.application ∧
    (RegulationDateOnOrAfter f.applicationDate ⟨2025,3,7⟩ →
      (f.form6AApplicationIdentity = f.applicationIdentity ∧
       f.personalInformationBelongsToComplainantOrApplicant ∧
       f.form6ACorrespondsSubstantiallyWithPrescribedForm ∧
       Form6HandlingCompliant f.form6AHandling))

theorem regulation7_post_r5966_form6a_is_not_served
    (f : Regulation7VersionedApplicationFacts)
    (h : Regulation7VersionedApplicationCompliant f)
    (hCurrent : RegulationDateOnOrAfter f.applicationDate ⟨2025,3,7⟩) :
    ¬ f.form6AHandling.form6AServedOnRespondent := by
  have hHandling := (h.2 hCurrent).2.2.2.2
  change f.form6AHandling.form6AKeptForOfficeUse ∧
    ¬ f.form6AHandling.form6AServedOnRespondent at hHandling
  exact hHandling.2

theorem regulation7_post_r5966_form6a_matches_application
    (f : Regulation7VersionedApplicationFacts)
    (h : Regulation7VersionedApplicationCompliant f)
    (hCurrent : RegulationDateOnOrAfter f.applicationDate ⟨2025,3,7⟩) :
    f.form6AApplicationIdentity = f.applicationIdentity :=
  (h.2 hCurrent).1


/-! Regulation 7(1A) information-flow integration.

The earlier model established the legal prohibition and a generic bundle
invariant independently. This link joins the office-use record and the
respondent-service bundle to the same application identity, so a compliant
standalone empty bundle cannot be substituted from another proceeding. -/

structure Regulation7Form6AInformationFlow where
  application : Regulation7VersionedApplicationFacts
  officeUseApplicationIdentity : Nat
  respondentServiceApplicationIdentity : Nat
  officeUseRecord : Form6AInformationBundle
  respondentServiceBundle : Form6AInformationBundle

def Regulation7Form6AInformationFlowCompliant
    (flow : Regulation7Form6AInformationFlow) : Prop :=
  Regulation7VersionedApplicationCompliant flow.application ∧
    (RegulationDateOnOrAfter flow.application.applicationDate
        ⟨2025,3,7⟩ →
      (flow.officeUseApplicationIdentity =
          flow.application.applicationIdentity ∧
       flow.respondentServiceApplicationIdentity =
          flow.application.applicationIdentity ∧
       flow.officeUseRecord.destination = .officeUseRecord ∧
       flow.respondentServiceBundle.destination =
          .respondentServiceBundle ∧
       Form6AInformationBundle.Compliant flow.officeUseRecord ∧
       Form6AInformationBundle.Compliant flow.respondentServiceBundle))

theorem regulation7_form6a_flow_uses_same_application_identity
    (flow : Regulation7Form6AInformationFlow)
    (h : Regulation7Form6AInformationFlowCompliant flow)
    (hCurrent : RegulationDateOnOrAfter
      flow.application.applicationDate ⟨2025,3,7⟩) :
    flow.officeUseApplicationIdentity =
        flow.application.applicationIdentity ∧
      flow.respondentServiceApplicationIdentity =
        flow.application.applicationIdentity := by
  exact ⟨(h.2 hCurrent).1, (h.2 hCurrent).2.1⟩

theorem regulation7_form6a_flow_excludes_fields_from_respondent_service
    (flow : Regulation7Form6AInformationFlow)
    (h : Regulation7Form6AInformationFlowCompliant flow)
    (hCurrent : RegulationDateOnOrAfter
      flow.application.applicationDate ⟨2025,3,7⟩) :
    flow.respondentServiceBundle.fields = [] := by
  rcases h.2 hCurrent with
    ⟨_, _, _, hRespondentDestination, _, hRespondentBundle⟩
  exact compliant_respondent_bundle_contains_no_form6a_fields
    flow.respondentServiceBundle hRespondentBundle hRespondentDestination

theorem regulation7_form6a_flow_requires_office_use_destination
    (flow : Regulation7Form6AInformationFlow)
    (h : Regulation7Form6AInformationFlowCompliant flow)
    (hCurrent : RegulationDateOnOrAfter
      flow.application.applicationDate ⟨2025,3,7⟩) :
    flow.officeUseRecord.destination = .officeUseRecord := by
  rcases h.2 hCurrent with
    ⟨_, _, hOfficeDestination, _, _, _⟩
  exact hOfficeDestination

theorem regulation7_form6a_flow_rejects_substituted_respondent_application
    (flow : Regulation7Form6AInformationFlow)
    (hCurrent : RegulationDateOnOrAfter
      flow.application.applicationDate ⟨2025,3,7⟩)
    (hMismatch : flow.respondentServiceApplicationIdentity ≠
      flow.application.applicationIdentity) :
    ¬ Regulation7Form6AInformationFlowCompliant flow := by
  intro h
  rcases h.2 hCurrent with ⟨_, hRespondentIdentity, _, _, _, _⟩
  exact hMismatch hRespondentIdentity

theorem regulation7_form6a_flow_rejects_nonempty_respondent_bundle
    (flow : Regulation7Form6AInformationFlow)
    (hCurrent : RegulationDateOnOrAfter
      flow.application.applicationDate ⟨2025,3,7⟩)
    (hField : flow.respondentServiceBundle.fields ≠ []) :
    ¬ Regulation7Form6AInformationFlowCompliant flow := by
  intro h
  rcases h.2 hCurrent with
    ⟨_, _, _, hRespondentDestination, _, hRespondentBundle⟩
  have hEmpty := compliant_respondent_bundle_contains_no_form6a_fields
    flow.respondentServiceBundle hRespondentBundle hRespondentDestination
  exact hField hEmpty

/-- Regulation 8 adds an auditable information/confirmation workflow for
unrepresented applicants and applies with necessary changes to s 4(3) persons. -/
structure Regulation8ClerkInformation where
  complainantNotRepresented : Prop
  beforeApplication : Prop
  clerkIdentity : Nat
  actorIsClerkOfCourt : Prop
  noticeCorrespondsSubstantiallyWithForm8 : Prop
  writtenNoticeHandedToComplainant : Prop
  noticeInChosenOfficialLanguage : Prop
  complainantUnableToRead : Prop
  noticeReadIfUnableToRead : Prop
  asksWhetherNoticeUnderstood : Prop
  asksWhetherFurtherInformationRequired : Prop
  furtherExplanationRequested : Prop
  furtherExplanationProvided : Prop
  informsWrittenConfirmationRequired : Prop
  confirmationScannedAndCapturedOnICMS : Prop
  confirmationFiledInCourtFile : Prop
  form8AvailableOnPortalInAllOfficialLanguages : Prop
  onlinePortalUsed : Prop
  portalUserConfirmsNoticeReadAndUnderstood : Prop
  applicantIsSection4_3Representative : Prop

def Regulation8Compliant (f : Regulation8ClerkInformation) : Prop :=
  (((f.complainantNotRepresented ∨ f.applicantIsSection4_3Representative) ∧
    f.beforeApplication) →
    (0 < f.clerkIdentity ∧
     f.actorIsClerkOfCourt ∧
     f.noticeCorrespondsSubstantiallyWithForm8 ∧
     f.writtenNoticeHandedToComplainant ∧
     f.noticeInChosenOfficialLanguage ∧
     (f.complainantUnableToRead → f.noticeReadIfUnableToRead) ∧
     f.asksWhetherNoticeUnderstood ∧
     f.asksWhetherFurtherInformationRequired ∧
     (f.furtherExplanationRequested → f.furtherExplanationProvided) ∧
     f.informsWrittenConfirmationRequired ∧
     f.confirmationScannedAndCapturedOnICMS ∧
     f.confirmationFiledInCourtFile)) ∧
  f.form8AvailableOnPortalInAllOfficialLanguages ∧
  (f.onlinePortalUsed → f.portalUserConfirmsNoticeReadAndUnderstood)


/-- Regulation 9(1)(a)–(s): the closed set of document classes the clerk
must capture in the integrated electronic repository. -/
inductive Regulation9DocumentKind
  | applicationAndSupportingAffidavit
  | safetyMonitoringApplication
  | safetyMonitoringNotice
  | safetyMonitoringReturnOnRespondent
  | safetyMonitoringReturnOnStationCommander
  | interimProtectionOrder
  | interimOrderReturnOnRespondent
  | noticeToShowCause
  | showCauseReturnOnRespondent
  | noticeAnticipatingReturnDate
  | applicationAffidavitsEvidenceAndInterimOrderReturn
  | interimOrderAndWarrantReturnOnComplainant
  | finalProtectionOrder
  | warrantOfArrest
  | finalOrderReturnOnRespondent
  | finalOrderAndWarrantReturnOnComplainant
  | variationOrSetAsideNotice
  | variationNoticeReturnOnRespondent
  | variationNoticeReturnOnComplainant
  deriving DecidableEq, Repr

def regulation9DocumentKinds : List Regulation9DocumentKind :=
  [.applicationAndSupportingAffidavit,
   .safetyMonitoringApplication,
   .safetyMonitoringNotice,
   .safetyMonitoringReturnOnRespondent,
   .safetyMonitoringReturnOnStationCommander,
   .interimProtectionOrder,
   .interimOrderReturnOnRespondent,
   .noticeToShowCause,
   .showCauseReturnOnRespondent,
   .noticeAnticipatingReturnDate,
   .applicationAffidavitsEvidenceAndInterimOrderReturn,
   .interimOrderAndWarrantReturnOnComplainant,
   .finalProtectionOrder,
   .warrantOfArrest,
   .finalOrderReturnOnRespondent,
   .finalOrderAndWarrantReturnOnComplainant,
   .variationOrSetAsideNotice,
   .variationNoticeReturnOnRespondent,
   .variationNoticeReturnOnComplainant]

theorem regulation9_document_kind_count :
    regulation9DocumentKinds.length = 19 := by decide

theorem every_regulation9_document_kind_is_registered
    (kind : Regulation9DocumentKind) :
    kind ∈ regulation9DocumentKinds := by
  cases kind <;> simp [regulation9DocumentKinds]

structure Regulation9Capture where
  documentKind : Regulation9DocumentKind
  clerkIdentity : Nat
  actorIsClerkOfCourt : Prop
  caseOrUniqueReference : String
  relatedSafetyMonitoringNoticeIdentity : Option Nat
  scannedOrConvertedToRepositoryCompatibleFormat : Prop
  uploadedUnderCaseOrUniqueReference : Prop
  partyNamesCaptured : Prop
  partyIdentityNumbersCaptured : Prop
  partyDatesOfBirthCaptured : Prop
  legalPractitionerParticularsCaptured : Prop
  returnDateCapturedWhenApplicable : Prop
  uploadedAsSoonAsPossibleAfterSubmissionOrFiling : Prop

def Regulation9Compliant (c : Regulation9Capture) : Prop :=
  0 < c.clerkIdentity ∧
  c.actorIsClerkOfCourt ∧
  c.scannedOrConvertedToRepositoryCompatibleFormat ∧
  c.uploadedUnderCaseOrUniqueReference ∧
  c.caseOrUniqueReference ≠ "" ∧
  c.partyNamesCaptured ∧
  c.partyIdentityNumbersCaptured ∧
  c.partyDatesOfBirthCaptured ∧
  c.legalPractitionerParticularsCaptured ∧
  c.returnDateCapturedWhenApplicable ∧
  c.uploadedAsSoonAsPossibleAfterSubmissionOrFiling

theorem regulation9_requires_clerk_actor
    (c : Regulation9Capture)
    (h : Regulation9Compliant c) :
    c.actorIsClerkOfCourt :=
  h.2.1

theorem regulation9_requires_identified_clerk
    (c : Regulation9Capture)
    (h : Regulation9Compliant c) :
    0 < c.clerkIdentity :=
  h.1

theorem regulation9_requires_nonempty_case_or_unique_reference
    (c : Regulation9Capture)
    (h : Regulation9Compliant c) :
    c.caseOrUniqueReference ≠ "" :=
  h.2.2.2.2.1

/-- The prescribed Form 10 court-order terms under regulation 10(2).
These are kept distinct from the later member duties in regulation 10(5)(b):
Form 10 contains an immediate post-receipt contact, a shared-residence/private-
communication sequence, a conditional entry/force clause, and a six-hour
return deadline. -/
inductive Regulation10ExpiryReportActor
  | stationCommander
  | delegate
  deriving DecidableEq, Repr

structure Regulation10Form10Order where
  orderServiceDate : RegulationEffectiveDate
  orderValidUntilDate : RegulationEffectiveDate
  expiryReportActor : Regulation10ExpiryReportActor
  expiryReportIdentity : Nat
  expiryReportSubmitterIdentity : Nat
  expiryReportDelegateIdentity : Option Nat
  stationCommanderIdentity : Nat
  expiryReportCourtIdentity : Nat
  delegateAuthorisedByStationCommander : Prop
  expiryReportSubmittedToCourt : Prop
  protectionOrderAlreadyGranted : Prop
  complainantAndRespondentShareSameResidence : Prop
  complainantAppliedForSafetyMonitoringNotice : Prop
  reasonableGroundsToSuspectThreatToComplainantPersonalSafety : Prop
  courtIssuesSafetyMonitoringNotice : Prop
  memberContactsComplainantImmediatelyAfterReceivingCourtOrder : Prop
  memberUsesContactMeansContainedInAnnexure : Prop
  memberGoesToSharedResidence : Prop
  memberServesOrderWithin24HoursOfAssignment : Prop
  memberAttemptsHandServiceAtSharedResidence : Prop
  memberCommunicatesWithComplainantInPrivate : Prop
  memberAscertainsComplainantWellbeing : Prop
  memberPreventedFromSeeingComplainant : Prop
  memberEntersJointResidenceIfPrevented : Prop
  memberOvercomesResistanceUsingReasonableForceIfNecessary : Prop
  noticeCouldNotBeServed : Prop
  memberContactsComplainantOrRepresentativeForWhereaboutsIfNoticeUnserved : Prop
  memberUsesInPersonOrTelephonicWhereaboutsContact : Prop
  memberSubmitsReturnWithin6HoursOfReceivingCourtOrder : Prop
  memberSubmitsReturnByHandOrElectronically : Prop
  expiryReportSubmittedToCourtWithin48Hours : Prop

def Regulation10ExpiryReportCompliant
    (o : Regulation10Form10Order) : Prop :=
  0 < o.expiryReportIdentity ∧
  0 < o.expiryReportSubmitterIdentity ∧
  0 < o.stationCommanderIdentity ∧
  0 < o.expiryReportCourtIdentity ∧
  o.expiryReportSubmittedToCourt ∧
  (match o.expiryReportActor with
   | .stationCommander =>
       o.expiryReportSubmitterIdentity = o.stationCommanderIdentity ∧
       o.expiryReportDelegateIdentity = none
   | .delegate =>
       o.delegateAuthorisedByStationCommander ∧
       o.expiryReportDelegateIdentity = some o.expiryReportSubmitterIdentity)

/-- Form 10's expiry report is distinct from Form 11: it is filed by the
station commander or an authorised delegate with the court within 48 hours
after expiry of the order. -/
def Regulation10Form10OrderCompliant (o : Regulation10Form10Order) : Prop :=
  RegulationDateOnOrAfter o.orderValidUntilDate o.orderServiceDate ∧
  Regulation10ExpiryReportCompliant o ∧
  o.protectionOrderAlreadyGranted ∧
  o.complainantAndRespondentShareSameResidence ∧
  o.complainantAppliedForSafetyMonitoringNotice ∧
  o.reasonableGroundsToSuspectThreatToComplainantPersonalSafety ∧
  o.courtIssuesSafetyMonitoringNotice ∧
  o.memberContactsComplainantImmediatelyAfterReceivingCourtOrder ∧
  o.memberUsesContactMeansContainedInAnnexure ∧
  o.memberGoesToSharedResidence ∧
  o.memberServesOrderWithin24HoursOfAssignment ∧
  o.memberAttemptsHandServiceAtSharedResidence ∧
  o.memberCommunicatesWithComplainantInPrivate ∧
  o.memberAscertainsComplainantWellbeing ∧
  (o.memberPreventedFromSeeingComplainant →
    (o.memberEntersJointResidenceIfPrevented ∧
     o.memberOvercomesResistanceUsingReasonableForceIfNecessary)) ∧
  (o.noticeCouldNotBeServed →
    (o.memberContactsComplainantOrRepresentativeForWhereaboutsIfNoticeUnserved ∧
     o.memberUsesInPersonOrTelephonicWhereaboutsContact)) ∧
  o.memberSubmitsReturnWithin6HoursOfReceivingCourtOrder ∧
  o.memberSubmitsReturnByHandOrElectronically ∧
  o.expiryReportSubmittedToCourtWithin48Hours

/-- Identity/correlation evidence for the single safety-monitoring notice
workflow. The assigned member is the member who performs the service,
complainant-contact and Form 11 reporting duties. Conditional event identities
are present only for the outcome branches that actually occur. -/
structure Regulation10IdentityLink where
  caseOrUniqueReference : String
  assignedMemberIdentity : Nat
  memberWhoAttemptsServiceIdentity : Nat
  memberWhoContactsOnReceiptIdentity : Nat
  memberWhoServesAtSharedResidenceIdentity : Nat
  memberWhoCommunicatesPrivatelyWithComplainantIdentity : Nat
  memberWhoSubmitsForm10ReturnIdentity : Nat
  memberWhoContactsForForm10WhereaboutsIdentity : Option Nat
  memberWhoContactsAfterServiceIdentity : Option Nat
  memberWhoContactsForWhereaboutsIdentity : Option Nat
  memberWhoFilesServiceReturnIdentity : Option Nat
  memberWhoFilesNonServiceReturnIdentity : Option Nat
  memberWhoWritesForm11Identity : Nat
  complainantIdentity : Nat
  complainantContactedOnReceiptIdentity : Nat
  complainantContactedPrivatelyIdentity : Nat
  complainantContactedAfterServiceIdentity : Option Nat
  complainantContactedForWhereaboutsIdentity : Option Nat
  form11ComplainantIdentity : Nat
  noticeIdentity : Nat
  form10OrderNoticeIdentity : Nat
  form10ReturnNoticeIdentity : Nat
  stationCommanderIdentity : Nat
  noticeServedOnStationCommanderIdentity : Nat
  noticeAssignedToMemberIdentity : Nat
  noticeSubmittedForRespondentServiceIdentity : Nat
  serviceReturnNoticeIdentity : Option Nat
  nonServiceReturnNoticeIdentity : Option Nat
  form11NoticeIdentity : Nat

/-- Regulation 10's notice workflow preserves distinct actors and deadlines:
clerk (two hours / immediately), station commander (immediately), assigned
member (24 hours / contact / 12-hour return), then clerk again. -/
structure Regulation10SafetyMonitoringWorkflow where
  applicationCorrespondsSubstantiallyWithForm9 : Prop
  issuedNoticeCorrespondsSubstantiallyWithForm10 : Prop
  form10Order : Regulation10Form10Order
  clerkNotifiesComplainantWithinTwoHoursAfterDecision : Prop
  clerkServesStationCommanderImmediately : Prop
  stationCommanderAssignsSapsMemberImmediately : Prop
  memberAttemptsServiceWithin24Hours : Prop
  respondentCopyExcludesAnnexure : Prop
  applicationOrNoticeCouldNotBeServed : Prop
  respondentWasServed : Prop
  respondentStillCouldNotBeServedDespiteAssistance : Prop
  memberContactsComplainantImmediatelyAfterService : Prop
  memberContactsComplainantForRespondentWhereaboutsIfUnserved : Prop
  returnOfServiceSubmittedAsSoonAsReasonablyPossible : Prop
  returnOfServiceSubmittedWithin12HoursAfterService : Prop
  returnOfNonServiceFiledWithin12HoursOfInability : Prop
  returnOfNonServiceStatesReason : Prop
  clerkNotifiesComplainantImmediatelyOfServiceOrNonService : Prop
  clerkUploadsNoticeAndReturnInformationToRepository : Prop
  reportCorrespondsSubstantiallyWithForm11 : Prop
  reportRecordsContactTimeAndMethod : Prop
  reportRecordsInjuryOrThreat : Prop
  reportRecordsPropertyDamageOrThreat : Prop
  reportRecordsAnimalHarmOrThreat : Prop
  complainantAppearedHurtOrThreatened : Prop
  relatedPersonAppearedHurtOrThreatened : Prop
  reportRecordsInformationGivenWhenHurtOrThreatened : Prop
  medicalAssistanceReferralInformationGiven : Prop
  reportRecordsMedicalAssistanceReferralInformation : Prop
  shelterReferralInformationGiven : Prop
  reportRecordsShelterReferralInformation : Prop
  criminalComplaintOpeningInformationGiven : Prop
  reportRecordsCriminalComplaintOpeningInformation : Prop
  reportFiledWithin48HoursAfterNoticePeriodExpires : Prop
  singleForm11UsedForEveryComplainantContact : Prop
  singleForm11RecordsOutcomeOfSafetyMonitoring : Prop
  clerkCapturesReportOnICMS : Prop
  identityLink : Regulation10IdentityLink

/-- Regulation 10(5)(b) and (7): the assigned member remains the actor for
the service attempt, receipt/post-service/whereabouts contacts, applicable
return and Form 11. The complainant and the safety-monitoring notice remain
the same referents throughout the workflow. -/
def Regulation10IdentityLinked
    (w : Regulation10SafetyMonitoringWorkflow) : Prop :=
  let l := w.identityLink
  l.assignedMemberIdentity = l.memberWhoAttemptsServiceIdentity ∧
  l.assignedMemberIdentity = l.memberWhoContactsOnReceiptIdentity ∧
  l.assignedMemberIdentity = l.memberWhoServesAtSharedResidenceIdentity ∧
  l.assignedMemberIdentity = l.memberWhoCommunicatesPrivatelyWithComplainantIdentity ∧
  l.assignedMemberIdentity = l.memberWhoSubmitsForm10ReturnIdentity ∧
  (w.form10Order.noticeCouldNotBeServed →
    l.memberWhoContactsForForm10WhereaboutsIdentity = some l.assignedMemberIdentity) ∧
  (w.respondentWasServed →
    (l.memberWhoContactsAfterServiceIdentity = some l.assignedMemberIdentity ∧
     l.memberWhoFilesServiceReturnIdentity = some l.assignedMemberIdentity ∧
     l.complainantContactedAfterServiceIdentity = some l.complainantIdentity ∧
     l.serviceReturnNoticeIdentity = some l.noticeIdentity)) ∧
  (w.applicationOrNoticeCouldNotBeServed →
    (l.memberWhoContactsForWhereaboutsIdentity = some l.assignedMemberIdentity ∧
     l.complainantContactedForWhereaboutsIdentity = some l.complainantIdentity)) ∧
  (w.respondentStillCouldNotBeServedDespiteAssistance →
    (l.memberWhoFilesNonServiceReturnIdentity = some l.assignedMemberIdentity ∧
     l.nonServiceReturnNoticeIdentity = some l.noticeIdentity)) ∧
  l.assignedMemberIdentity = l.memberWhoWritesForm11Identity ∧
  l.complainantIdentity = l.complainantContactedOnReceiptIdentity ∧
  l.complainantIdentity = l.complainantContactedPrivatelyIdentity ∧
  l.complainantIdentity = l.form11ComplainantIdentity ∧
  l.noticeIdentity = l.form10OrderNoticeIdentity ∧
  l.noticeIdentity = l.form10ReturnNoticeIdentity ∧
  l.noticeIdentity = l.noticeServedOnStationCommanderIdentity ∧
  l.stationCommanderIdentity = w.form10Order.stationCommanderIdentity ∧
  l.noticeIdentity = l.noticeAssignedToMemberIdentity ∧
  l.noticeIdentity = l.noticeSubmittedForRespondentServiceIdentity ∧
  l.noticeIdentity = l.form11NoticeIdentity

/-- The operational duties in regulation 10(1)–(7). Initial inability to
serve the application or notice triggers a whereabouts contact even if
service later succeeds. A non-service return is due only if the respondent
remains unserved despite that assistance. -/
def Regulation10OperationalCompliant
    (w : Regulation10SafetyMonitoringWorkflow) : Prop :=
  w.applicationCorrespondsSubstantiallyWithForm9 ∧
  w.issuedNoticeCorrespondsSubstantiallyWithForm10 ∧
  w.clerkNotifiesComplainantWithinTwoHoursAfterDecision ∧
  w.clerkServesStationCommanderImmediately ∧
  w.stationCommanderAssignsSapsMemberImmediately ∧
  w.memberAttemptsServiceWithin24Hours ∧
  w.respondentCopyExcludesAnnexure ∧
  (w.form10Order.noticeCouldNotBeServed →
    w.applicationOrNoticeCouldNotBeServed) ∧
  (w.applicationOrNoticeCouldNotBeServed →
    w.memberContactsComplainantForRespondentWhereaboutsIfUnserved) ∧
  (w.respondentWasServed →
    (w.memberContactsComplainantImmediatelyAfterService ∧
     w.returnOfServiceSubmittedAsSoonAsReasonablyPossible ∧
     w.returnOfServiceSubmittedWithin12HoursAfterService)) ∧
  (w.respondentStillCouldNotBeServedDespiteAssistance →
    (w.applicationOrNoticeCouldNotBeServed ∧
     ¬ w.respondentWasServed ∧
     w.returnOfNonServiceFiledWithin12HoursOfInability ∧
     w.returnOfNonServiceStatesReason)) ∧
  (w.respondentWasServed ↔
    ¬ w.respondentStillCouldNotBeServedDespiteAssistance) ∧
  w.clerkNotifiesComplainantImmediatelyOfServiceOrNonService ∧
  w.clerkUploadsNoticeAndReturnInformationToRepository

/-- Regulation 10(7): Form 11 content, one-form-per-monitoring workflow,
48-hour filing deadline and ICMS capture. Referral details are conditional:
the report records information actually given if the complainant appeared
hurt or threatened; it does not assume that every possible referral was made. -/
def Regulation10ReportCompliant
    (w : Regulation10SafetyMonitoringWorkflow) : Prop :=
  w.reportCorrespondsSubstantiallyWithForm11 ∧
  w.reportRecordsContactTimeAndMethod ∧
  w.reportRecordsInjuryOrThreat ∧
  w.reportRecordsPropertyDamageOrThreat ∧
  w.reportRecordsAnimalHarmOrThreat ∧
  (w.complainantAppearedHurtOrThreatened →
    (w.reportRecordsInformationGivenWhenHurtOrThreatened ∧
     (w.medicalAssistanceReferralInformationGiven →
       w.reportRecordsMedicalAssistanceReferralInformation) ∧
     (w.shelterReferralInformationGiven →
       w.reportRecordsShelterReferralInformation) ∧
     (w.criminalComplaintOpeningInformationGiven →
       w.reportRecordsCriminalComplaintOpeningInformation))) ∧
  w.reportFiledWithin48HoursAfterNoticePeriodExpires ∧
  w.singleForm11UsedForEveryComplainantContact ∧
  w.singleForm11RecordsOutcomeOfSafetyMonitoring ∧
  w.clerkCapturesReportOnICMS

def Regulation10Compliant (w : Regulation10SafetyMonitoringWorkflow) : Prop :=
  Regulation10OperationalCompliant w ∧
  Regulation10ReportCompliant w ∧
  Regulation10Form10OrderCompliant w.form10Order ∧
  Regulation10IdentityLinked w

theorem regulation10_form10_requires_immediate_receipt_contact
    (o : Regulation10Form10Order)
    (h : Regulation10Form10OrderCompliant o) :
    o.memberContactsComplainantImmediatelyAfterReceivingCourtOrder := by
  rcases h with ⟨_, _, _, _, _, _, _, hContact, _, _, _, _, _, _, _, _, _, _, _⟩
  exact hContact

theorem regulation10_form10_requires_entry_and_reasonable_force_if_prevented
    (o : Regulation10Form10Order)
    (h : Regulation10Form10OrderCompliant o)
    (hPrevented : o.memberPreventedFromSeeingComplainant) :
    o.memberEntersJointResidenceIfPrevented ∧
      o.memberOvercomesResistanceUsingReasonableForceIfNecessary := by
  rcases h with ⟨_, _, _, _, _, _, _, _, _, _, _, _, _, _, hConditional, _, _, _, _⟩
  exact hConditional hPrevented

theorem regulation10_form10_requires_whereabouts_contact_if_notice_unserved
    (o : Regulation10Form10Order)
    (h : Regulation10Form10OrderCompliant o)
    (hUnserved : o.noticeCouldNotBeServed) :
    o.memberContactsComplainantOrRepresentativeForWhereaboutsIfNoticeUnserved ∧
      o.memberUsesInPersonOrTelephonicWhereaboutsContact := by
  rcases h with ⟨_, _, _, _, _, _, _, _, _, _, _, _, _, _, _, hWhereabouts, _, _, _⟩
  exact hWhereabouts hUnserved

theorem regulation10_form10_requires_six_hour_return
    (o : Regulation10Form10Order)
    (h : Regulation10Form10OrderCompliant o) :
    o.memberSubmitsReturnWithin6HoursOfReceivingCourtOrder := by
  rcases h with ⟨_, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, hSixHours, _, _⟩
  exact hSixHours

theorem regulation10_form10_requires_return_by_hand_or_electronically
    (o : Regulation10Form10Order)
    (h : Regulation10Form10OrderCompliant o) :
    o.memberSubmitsReturnByHandOrElectronically := by
  rcases h with ⟨_, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, hMethod, _⟩
  exact hMethod

theorem regulation10_report_records_information_when_hurt_or_threatened
    (w : Regulation10SafetyMonitoringWorkflow)
    (h : Regulation10ReportCompliant w)
    (hHurtOrThreatened : w.complainantAppearedHurtOrThreatened) :
    w.reportRecordsInformationGivenWhenHurtOrThreatened :=
  (h.2.2.2.2.2.1 hHurtOrThreatened).1

theorem regulation10_report_filing_deadline_is_48_hours_after_notice_period
    (w : Regulation10SafetyMonitoringWorkflow)
    (h : Regulation10ReportCompliant w) :
    w.reportFiledWithin48HoursAfterNoticePeriodExpires :=
  h.2.2.2.2.2.2.1

theorem regulation10_single_form11_covers_every_contact_and_outcome
    (w : Regulation10SafetyMonitoringWorkflow)
    (h : Regulation10ReportCompliant w) :
    w.singleForm11UsedForEveryComplainantContact ∧
      w.singleForm11RecordsOutcomeOfSafetyMonitoring :=
  ⟨h.2.2.2.2.2.2.2.1, h.2.2.2.2.2.2.2.2.1⟩

theorem regulation10_clerk_captures_form11_on_icms
    (w : Regulation10SafetyMonitoringWorkflow)
    (h : Regulation10ReportCompliant w) :
    w.clerkCapturesReportOnICMS :=
  h.2.2.2.2.2.2.2.2.2

theorem regulation10_requires_24_hour_service_attempt
    (w : Regulation10SafetyMonitoringWorkflow)
    (h : Regulation10Compliant w) :
    w.memberAttemptsServiceWithin24Hours :=
  h.1.2.2.2.2.2.1

theorem regulation10_initial_failure_requires_whereabouts_contact
    (w : Regulation10SafetyMonitoringWorkflow)
    (h : Regulation10Compliant w)
    (hInitialFailure : w.applicationOrNoticeCouldNotBeServed) :
    w.memberContactsComplainantForRespondentWhereaboutsIfUnserved := by
  rcases h.1 with
    ⟨_, _, _, _, _, _, _, _, hWhereabouts, _, _, _, _, _⟩
  exact hWhereabouts hInitialFailure

theorem regulation10_requires_receipt_contact
    (w : Regulation10SafetyMonitoringWorkflow)
    (h : Regulation10Compliant w) :
    w.form10Order.memberContactsComplainantImmediatelyAfterReceivingCourtOrder :=
  regulation10_form10_requires_immediate_receipt_contact
    w.form10Order h.2.2.1

theorem regulation10_requires_linked_member_and_notice_identities
    (w : Regulation10SafetyMonitoringWorkflow)
    (h : Regulation10Compliant w) :
    Regulation10IdentityLinked w := h.2.2.2



/-- Regulation 10(7) Form 11 report and the clerk's ICMS capture are
linked to the same court matter, notice, complainant and assigned member. This
is an ICMS record model, not an assertion that the deployed system enforces it. -/
structure Regulation10Form11RepositoryCapture where
  caseOrUniqueReference : String
  noticeIdentity : Nat
  complainantIdentity : Nat
  reportingMemberIdentity : Nat
  reportCorrespondsSubstantiallyWithForm11 : Prop
  reportFiledWithin48HoursAfterNoticePeriodExpires : Prop
  singleForm11UsedForEveryComplainantContact : Prop
  singleForm11RecordsOutcomeOfSafetyMonitoring : Prop
  clerkCapturesReportOnICMS : Prop

def Regulation10Form11RepositoryCaptureLinked
    (c : Regulation10Form11RepositoryCapture)
    (w : Regulation10SafetyMonitoringWorkflow) : Prop :=
  c.caseOrUniqueReference ≠ "" ∧
  c.caseOrUniqueReference = w.identityLink.caseOrUniqueReference ∧
  c.noticeIdentity = w.identityLink.noticeIdentity ∧
  c.complainantIdentity = w.identityLink.complainantIdentity ∧
  c.reportingMemberIdentity = w.identityLink.assignedMemberIdentity ∧
  c.reportCorrespondsSubstantiallyWithForm11 ∧
  c.reportFiledWithin48HoursAfterNoticePeriodExpires ∧
  c.singleForm11UsedForEveryComplainantContact ∧
  c.singleForm11RecordsOutcomeOfSafetyMonitoring ∧
  c.clerkCapturesReportOnICMS ∧
  Regulation10ReportCompliant w

inductive Regulation9SafetyMonitoringReturnOutcome
  | service
  | nonService
  deriving DecidableEq, Repr

/-- Regulation 9(1)(b)–(e) records are joined to the single notice and matter
that Regulation 10(4)–(6) executes. The two return records are separate
documents: the station-commander service return and the respondent service or
non-service return. -/
structure Regulation9To10RepositoryJoin where
  applicationCapture : Regulation9Capture
  noticeCapture : Regulation9Capture
  respondentReturnCapture : Regulation9Capture
  stationCommanderReturnCapture : Regulation9Capture
  respondentReturnOutcome : Regulation9SafetyMonitoringReturnOutcome
  form11Capture : Regulation10Form11RepositoryCapture
  workflow : Regulation10SafetyMonitoringWorkflow

def Regulation9To10CaseReferenceLinked
    (j : Regulation9To10RepositoryJoin) : Prop :=
  j.applicationCapture.caseOrUniqueReference =
    j.noticeCapture.caseOrUniqueReference ∧
  j.noticeCapture.caseOrUniqueReference =
    j.respondentReturnCapture.caseOrUniqueReference ∧
  j.respondentReturnCapture.caseOrUniqueReference =
    j.stationCommanderReturnCapture.caseOrUniqueReference ∧
  j.stationCommanderReturnCapture.caseOrUniqueReference =
    j.workflow.identityLink.caseOrUniqueReference

def Regulation9To10NoticeIdentityLinked
    (j : Regulation9To10RepositoryJoin) : Prop :=
  j.applicationCapture.relatedSafetyMonitoringNoticeIdentity =
    some j.workflow.identityLink.noticeIdentity ∧
  j.noticeCapture.relatedSafetyMonitoringNoticeIdentity =
    some j.workflow.identityLink.noticeIdentity ∧
  j.respondentReturnCapture.relatedSafetyMonitoringNoticeIdentity =
    some j.workflow.identityLink.noticeIdentity ∧
  j.stationCommanderReturnCapture.relatedSafetyMonitoringNoticeIdentity =
    some j.workflow.identityLink.noticeIdentity

def Regulation9To10ReturnOutcomeMatchesWorkflow
    (j : Regulation9To10RepositoryJoin) : Prop :=
  (j.workflow.respondentWasServed →
    j.respondentReturnOutcome = .service) ∧
  (j.workflow.respondentStillCouldNotBeServedDespiteAssistance →
    j.respondentReturnOutcome = .nonService)

def Regulation9To10RepositoryJoinCompliant
    (j : Regulation9To10RepositoryJoin) : Prop :=
  Regulation9Compliant j.applicationCapture ∧
  Regulation9Compliant j.noticeCapture ∧
  Regulation9Compliant j.respondentReturnCapture ∧
  Regulation9Compliant j.stationCommanderReturnCapture ∧
  j.applicationCapture.documentKind = .safetyMonitoringApplication ∧
  j.noticeCapture.documentKind = .safetyMonitoringNotice ∧
  j.respondentReturnCapture.documentKind = .safetyMonitoringReturnOnRespondent ∧
  j.stationCommanderReturnCapture.documentKind = .safetyMonitoringReturnOnStationCommander ∧
  Regulation9To10CaseReferenceLinked j ∧
  Regulation9To10NoticeIdentityLinked j ∧
  Regulation9To10ReturnOutcomeMatchesWorkflow j ∧
  Regulation10Form11RepositoryCaptureLinked j.form11Capture j.workflow ∧
  Regulation10Compliant j.workflow

theorem regulation9_to_regulation10_same_case_reference
    (j : Regulation9To10RepositoryJoin)
    (h : Regulation9To10RepositoryJoinCompliant j) :
    j.applicationCapture.caseOrUniqueReference =
      j.workflow.identityLink.caseOrUniqueReference := by
  rcases h with ⟨_, _, _, _, _, _, _, _, hReferences, _, _, _⟩
  rcases hReferences with ⟨hApplicationNotice, hNoticeRespondent,
    hRespondentStationCommander, hStationCommanderWorkflow⟩
  exact hApplicationNotice.trans
    (hNoticeRespondent.trans
      (hRespondentStationCommander.trans hStationCommanderWorkflow))


inductive RegulationServiceMode
  | inPerson
  | electronic
  deriving DecidableEq, Repr

inductive RegulationComplainantNoticeChannel
  | telephonic
  | written
  | byHand
  | electronic
  deriving DecidableEq, Repr

/-- Regulation 11: Form 12 interim order service to the respondent and
immediate complainant notification are separate duties. -/
structure Regulation11InterimOrderService where
  orderCorrespondsSubstantiallyWithForm12 : Prop
  serviceMode : RegulationServiceMode
  certifiedOrderApplicationAndSupportingAffidavitServed : Prop
  serviceAsSoonAsPossible : Prop
  servedWithin24HoursIfInPerson : Prop
  serviceCompliesWithRegulation32 : Prop
  complainantNotifiedImmediatelyOfIssue : Prop
  complainantNoticeChannel : RegulationComplainantNoticeChannel

def Regulation11Compliant (s : Regulation11InterimOrderService) : Prop :=
  s.orderCorrespondsSubstantiallyWithForm12 ∧
  s.certifiedOrderApplicationAndSupportingAffidavitServed ∧
  s.serviceAsSoonAsPossible ∧
  (s.serviceMode = .inPerson → s.servedWithin24HoursIfInPerson) ∧
  s.serviceCompliesWithRegulation32 ∧
  s.complainantNotifiedImmediatelyOfIssue

/-- Regulation 12: Form 13 and service of the notice, application and
supporting affidavits are mandatory; complainant notification is triggered
only where no interim protection order was issued. -/
structure Regulation12ShowCauseNotice where
  noticeCorrespondsSubstantiallyWithForm13 : Prop
  returnDateSpecifiedInNotice : Prop
  applicationAndSupportingAffidavitsAreCertifiedCopies : Prop
  noticeApplicationAndSupportingAffidavitsServed : Prop
  serviceCompliesWithRegulation32 : Prop
  interimProtectionOrderWasNotIssued : Prop
  complainantNotifiedNoInterimOrder : Prop
  complainantNotifiedNoticeToShowCauseIssued : Prop
  complainantNotifiedHearingDate : Prop
  complainantNoticeChannel : RegulationComplainantNoticeChannel

def Regulation12Compliant (n : Regulation12ShowCauseNotice) : Prop :=
  n.noticeCorrespondsSubstantiallyWithForm13 ∧
  n.returnDateSpecifiedInNotice ∧
  n.applicationAndSupportingAffidavitsAreCertifiedCopies ∧
  n.noticeApplicationAndSupportingAffidavitsServed ∧
  n.serviceCompliesWithRegulation32 ∧
  (n.interimProtectionOrderWasNotIssued →
    (n.complainantNotifiedNoInterimOrder ∧
     n.complainantNotifiedNoticeToShowCauseIssued ∧
     n.complainantNotifiedHearingDate))

/-- Regulation 13 requires certified copies of the interim order and the
original warrant to be served on the complainant under regulation 32. -/
structure Regulation13ComplainantService where
  certifiedInterimOrderCopyServed : Prop
  originalWarrantServed : Prop
  serviceCompliesWithRegulation32 : Prop

def Regulation13Compliant (s : Regulation13ComplainantService) : Prop :=
  s.certifiedInterimOrderCopyServed ∧
  s.originalWarrantServed ∧
  s.serviceCompliesWithRegulation32

theorem regulation11_personal_service_has_24_hour_limit
    (s : Regulation11InterimOrderService)
    (h : Regulation11Compliant s)
    (hInPerson : s.serviceMode = .inPerson) :
    s.servedWithin24HoursIfInPerson :=
  (h.2.2.2.1 hInPerson)

theorem regulation12_no_interim_order_requires_three_notices
    (n : Regulation12ShowCauseNotice)
    (h : Regulation12Compliant n)
    (hNoInterim : n.interimProtectionOrderWasNotIssued) :
    n.complainantNotifiedNoInterimOrder ∧
      n.complainantNotifiedNoticeToShowCauseIssued ∧
      n.complainantNotifiedHearingDate :=
  h.2.2.2.2.2 hNoInterim


inductive Regulation14SubpoenaPurpose
  | witnessAppearance
  | produceBookDocumentOrObject
  deriving DecidableEq, Repr

inductive Regulation14ProductionChannel
  | byHand
  | electronicallyWhenPractical
  | onlinePortalWhenPractical
  deriving DecidableEq, Repr

/-- Regulation 14's subpoena content, service, timing, production, objection
and audio-visual testimony branches. -/
structure Regulation14Subpoena where
  purpose : Regulation14SubpoenaPurpose
  form14Or15CorrespondsSubstantially : Prop
  appearanceDateAndTimeIncluded : Prop
  physicalCourtAddressAndCourtroomIncluded : Prop
  audiovisualTestimonySuitable : Prop
  audiovisualContactIncludedWhenSuitable : Prop
  consequencesOfNonComplianceIncluded : Prop
  serviceMode : RegulationServiceMode
  copyGivenIfServedByHand : Prop
  purposeExplainedToPersonServed : Prop
  consequencesExplainedToPersonServed : Prop
  rightToObjectExplainedForProductionSubpoena : Prop
  returnOfServiceAndDuplicateSubmittedToClerk : Prop
  returnAndDuplicateCapturedOnICMSAndRepository : Prop
  servedAtLeast10DaysBeforeHearing : Prop
  productionChannel : Regulation14ProductionChannel
  producedBeforeNoonDayBeforeHearing : Prop
  objectionRaised : Prop
  objectionWrittenBeforeNoonDayBeforeHearing : Prop
  objectionNotifiedToClerkInPersonOrElectronically : Prop
  objectionGroundsStated : Prop
  objectorAttendsHearingToRaiseObjection : Prop
  audiovisualTestimonyUsed : Prop
  audiovisualLinkSentBeforeHearing : Prop
  witnessFailsToAttendAudiovisualHearing : Prop
  proofOfLinkAndAnyResponseSubmittedToCourt : Prop
  witnessUnableToConnect : Prop
  inabilityReportedToClerkForAssistance : Prop

def Regulation14Compliant (s : Regulation14Subpoena) : Prop :=
  s.form14Or15CorrespondsSubstantially ∧
  s.appearanceDateAndTimeIncluded ∧
  s.physicalCourtAddressAndCourtroomIncluded ∧
  (s.audiovisualTestimonySuitable → s.audiovisualContactIncludedWhenSuitable) ∧
  s.consequencesOfNonComplianceIncluded ∧
  (s.serviceMode = .inPerson → s.copyGivenIfServedByHand) ∧
  s.purposeExplainedToPersonServed ∧
  s.consequencesExplainedToPersonServed ∧
  (s.purpose = .produceBookDocumentOrObject →
    s.rightToObjectExplainedForProductionSubpoena) ∧
  s.returnOfServiceAndDuplicateSubmittedToClerk ∧
  s.returnAndDuplicateCapturedOnICMSAndRepository ∧
  s.servedAtLeast10DaysBeforeHearing ∧
  (s.purpose = .produceBookDocumentOrObject →
    (s.producedBeforeNoonDayBeforeHearing ∧
     (s.productionChannel = .byHand ∨
      s.productionChannel = .electronicallyWhenPractical ∨
      s.productionChannel = .onlinePortalWhenPractical))) ∧
  (s.objectionRaised →
    (s.purpose = .produceBookDocumentOrObject ∧
     s.objectionWrittenBeforeNoonDayBeforeHearing ∧
     s.objectionNotifiedToClerkInPersonOrElectronically ∧
     s.objectionGroundsStated ∧
     s.objectorAttendsHearingToRaiseObjection)) ∧
  (s.audiovisualTestimonyUsed →
    (s.audiovisualLinkSentBeforeHearing ∧
     (s.witnessFailsToAttendAudiovisualHearing →
       s.proofOfLinkAndAnyResponseSubmittedToCourt) ∧
     (s.witnessUnableToConnect →
       s.inabilityReportedToClerkForAssistance)))

theorem regulation14_subpoena_requires_ten_days_notice
    (s : Regulation14Subpoena)
    (h : Regulation14Compliant s) :
    s.servedAtLeast10DaysBeforeHearing := h.2.2.2.2.2.2.2.2.2.2.2.1

theorem regulation14_production_requires_pre_hearing_deadline
    (s : Regulation14Subpoena)
    (h : Regulation14Compliant s)
    (hProduction : s.purpose = .produceBookDocumentOrObject) :
    s.producedBeforeNoonDayBeforeHearing :=
  ((h.2.2.2.2.2.2.2.2.2.2.2.2).1 hProduction).1


/-! ## Regulations 15–22: electronic communications service provider procedure -/

/-- Regulation 15: Form 16 direction service/capture and Form 17 tariff order. -/
structure Regulation15ProviderDirection where
  directionCorrespondsSubstantiallyWithForm16 : Prop
  directionServedOnProviderByHandOrElectronically : Prop
  directionAndReturnCapturedOnICMS : Prop
  tariffOrderMade : Prop
  tariffOrderCorrespondsSubstantiallyWithForm17 : Prop
  tariffOrderServedOnPersonLiableToPay : Prop

def Regulation15Compliant (d : Regulation15ProviderDirection) : Prop :=
  d.directionCorrespondsSubstantiallyWithForm16 ∧
  d.directionServedOnProviderByHandOrElectronically ∧
  d.directionAndReturnCapturedOnICMS ∧
  (d.tariffOrderMade →
    (d.tariffOrderCorrespondsSubstantiallyWithForm17 ∧
     d.tariffOrderServedOnPersonLiableToPay))

/-- Form 18's substantive affidavit content. The two information-basis
routes correspond to the direction's identified-originating-number and
originating-number-unavailable branches. The model records conditional
provider/client and communication particulars without treating absent data as
a positive fact. -/
inductive Regulation16Form18InformationBasis
  | originatingNumberSpecifiedInDirection
  | originatingNumberUnavailableInDirection
  deriving DecidableEq, Repr

structure Regulation16Form18Content where
  affidavitIdentity : Nat
  directionIdentity : Nat
  providerIdentity : Nat
  deponentIdentity : Nat
  informationBasis : Regulation16Form18InformationBasis
  applicationAndDirectionNumbersRecorded : Prop
  clerkNameAndContactDetailsRecorded : Prop
  deponentNameDesignationProviderAndAddressRecorded : Prop
  originNumberAssignedToThisProvider : Prop
  clientParticularsRecorded : Prop
  communicationOutcomeRecorded : Prop
  originNumberContactedRecipient : Prop
  communicationDateTimeAndDurationRecorded : Prop
  otherProviderKnown : Prop
  otherProviderDetailsRecorded : Prop
  originNumberSearchInProviderRecordsCompleted : Prop
  originNumberFoundInProviderRecords : Prop
  hostingProviderInformationRecorded : Prop
  removalAndDisablingCapabilityAssessmentRecorded : Prop
  respondentOrProviderIdentificationInformationAvailable : Prop
  respondentOrProviderIdentificationInformationRecorded : Prop
  respondentNotifiedWithin48HoursOfProvidingInformation : Prop
  respondentNotificationElectronicMethodRecorded : Prop
  respondentNotificationRecipientIdentity : Nat
  respondentNotificationIdentifiesInformationProvided : Prop
  respondentNotificationIncludesDirectionReference : Prop
  respondentNotificationIncludesCourtNameAndAddress : Prop
  deponentAuthorisationAttached : Prop
  confidentialityMarked : Prop
  declarationSigned : Prop
  oathOrAffirmationAdministered : Prop
  signaturePlacedInCommissionerPresence : Prop
  commissionerOfOathsIdentity : Nat
  commissionerDetailsRecorded : Prop
  additionalPartBInformationProvided : Prop

def Regulation16Form18ContentCompliant
    (f : Regulation16Form18Content) : Prop :=
  0 < f.affidavitIdentity ∧
  0 < f.directionIdentity ∧
  0 < f.providerIdentity ∧
  0 < f.deponentIdentity ∧
  f.applicationAndDirectionNumbersRecorded ∧
  f.clerkNameAndContactDetailsRecorded ∧
  f.deponentNameDesignationProviderAndAddressRecorded ∧
  (match f.informationBasis with
   | .originatingNumberSpecifiedInDirection =>
       ((f.originNumberAssignedToThisProvider → f.clientParticularsRecorded) ∧
        f.communicationOutcomeRecorded ∧
        (f.originNumberContactedRecipient →
          f.communicationDateTimeAndDurationRecorded) ∧
        (¬ f.originNumberAssignedToThisProvider ∧ f.otherProviderKnown →
          f.otherProviderDetailsRecorded))
   | .originatingNumberUnavailableInDirection =>
       (f.originNumberSearchInProviderRecordsCompleted ∧
        (f.originNumberFoundInProviderRecords →
          ((f.originNumberAssignedToThisProvider → f.clientParticularsRecorded) ∧
           f.communicationOutcomeRecorded ∧
           (f.originNumberContactedRecipient →
             f.communicationDateTimeAndDurationRecorded))) ∧
        (f.otherProviderKnown → f.otherProviderDetailsRecorded) ∧
        (f.respondentOrProviderIdentificationInformationAvailable →
          f.respondentOrProviderIdentificationInformationRecorded))) ∧
  f.hostingProviderInformationRecorded ∧
  f.removalAndDisablingCapabilityAssessmentRecorded ∧
  f.respondentNotifiedWithin48HoursOfProvidingInformation ∧
  f.respondentNotificationElectronicMethodRecorded ∧
  0 < f.respondentNotificationRecipientIdentity ∧
  f.respondentNotificationIdentifiesInformationProvided ∧
  f.respondentNotificationIncludesDirectionReference ∧
  f.respondentNotificationIncludesCourtNameAndAddress ∧
  f.deponentAuthorisationAttached ∧
  f.confidentialityMarked ∧
  f.declarationSigned ∧
  f.oathOrAffirmationAdministered ∧
  f.signaturePlacedInCommissionerPresence ∧
  0 < f.commissionerOfOathsIdentity ∧
  f.commissionerDetailsRecorded

structure Regulation16ProviderAffidavit where
  affidavitCorrespondsSubstantiallyWithForm18 : Prop
  affidavitSentToClerkByHandOrElectronically : Prop
  clerkUploadsAndCapturesAffidavitOnICMS : Prop
  clerkSubmitsAffidavitToCourt : Prop

def Regulation16Compliant (a : Regulation16ProviderAffidavit) : Prop :=
  a.affidavitCorrespondsSubstantiallyWithForm18 ∧
  a.affidavitSentToClerkByHandOrElectronically ∧
  a.clerkUploadsAndCapturesAffidavitOnICMS ∧
  a.clerkSubmitsAffidavitToCourt

/-- Regulation 17: Form 19 application by provider for extension/cancellation. -/
structure Regulation17ProviderApplication where
  affidavitCorrespondsSubstantiallyWithForm19 : Prop
  applicationFiledWithClerkByHandOrElectronically : Prop
  clerkCapturesApplicationOnICMS : Prop
  clerkSubmitsApplicationToCourt : Prop

def Regulation17Compliant (a : Regulation17ProviderApplication) : Prop :=
  a.affidavitCorrespondsSubstantiallyWithForm19 ∧
  a.applicationFiledWithClerkByHandOrElectronically ∧
  a.clerkCapturesApplicationOnICMS ∧
  a.clerkSubmitsApplicationToCourt

/-- Regulations 16 and 17 prescribe filing by hand or electronically;
the online-portal channel from Regulation 32(10) is not silently imported. -/
inductive RegulationECSPSubmissionChannel
  | byHand
  | electronically
  deriving DecidableEq, Repr

structure Regulation16FilingIdentityLink where
  directionIdentity : Nat
  directionIdentityInAffidavit : Nat
  providerIdentityInDirection : Nat
  providerIdentityInAffidavit : Nat
  caseReferenceInDirection : String
  caseReferenceInAffidavit : String
  caseReferenceInICMSCapture : String
  caseReferenceInCourtSubmission : String
  affidavitIdentity : Nat
  affidavitIdentityInICMSCapture : Nat
  affidavitIdentityInCourtSubmission : Nat
  deponentIdentityInAuthorisation : Nat

structure Regulation16FilingJoin where
  affidavit : Regulation16ProviderAffidavit
  form18Content : Regulation16Form18Content
  channel : RegulationECSPSubmissionChannel
  identityLink : Regulation16FilingIdentityLink

def Regulation16FilingIdentityLinked (j : Regulation16FilingJoin) : Prop :=
  let l := j.identityLink
  l.directionIdentity = l.directionIdentityInAffidavit ∧
  l.providerIdentityInDirection = l.providerIdentityInAffidavit ∧
  l.caseReferenceInDirection = l.caseReferenceInAffidavit ∧
  l.caseReferenceInDirection = l.caseReferenceInICMSCapture ∧
  l.caseReferenceInDirection = l.caseReferenceInCourtSubmission ∧
  l.affidavitIdentity = l.affidavitIdentityInICMSCapture ∧
  l.affidavitIdentity = l.affidavitIdentityInCourtSubmission ∧
  j.form18Content.affidavitIdentity = l.affidavitIdentity ∧
  j.form18Content.directionIdentity = l.directionIdentity ∧
  j.form18Content.providerIdentity = l.providerIdentityInAffidavit ∧
  j.form18Content.deponentIdentity = l.deponentIdentityInAuthorisation

def Regulation16FilingJoinCompliant (j : Regulation16FilingJoin) : Prop :=
  Regulation16Compliant j.affidavit ∧
  Regulation16Form18ContentCompliant j.form18Content ∧
  Regulation16FilingIdentityLinked j

structure Regulation17FilingIdentityLink where
  directionIdentity : Nat
  directionIdentityInApplication : Nat
  providerIdentityInDirection : Nat
  providerIdentityInApplication : Nat
  caseReferenceInDirection : String
  caseReferenceInApplication : String
  caseReferenceInICMSCapture : String
  caseReferenceInCourtSubmission : String
  applicationIdentity : Nat
  applicationIdentityInICMSCapture : Nat
  applicationIdentityInCourtSubmission : Nat
  deponentIdentityInAuthorisation : Nat

inductive Regulation17RequestedRelief
  | extension
  | cancellation
  deriving DecidableEq, Repr

inductive Regulation17CancellationGround
  | noServiceToRespondent
  | noServiceToComplainant
  | requestedInformationUnavailableInProviderRecords
  | providerDoesNotHostOrDiscloseCommunication
  deriving DecidableEq, Repr

/-- Form 19's selected relief and supporting affidavit particulars. The
extension route is specifically for a further five court days; cancellation
must select one of the prescribed grounds. -/
structure Regulation17Form19Content where
  applicationIdentity : Nat
  directionIdentity : Nat
  providerIdentity : Nat
  deponentIdentity : Nat
  requestedRelief : Regulation17RequestedRelief
  cancellationGround : Option Regulation17CancellationGround
  applicationAndDirectionNumbersRecorded : Prop
  clerkNameAndContactDetailsRecorded : Prop
  providerContactDetailsRecorded : Prop
  deponentNameIdentityDesignationAndProviderAddressRecorded : Prop
  supportingGroundsAndFactsRecorded : Prop
  extensionOfFurtherFiveCourtDaysRequested : Prop
  deponentAuthorisedOnBehalfOfProvider : Prop
  deponentAuthorisationAttached : Prop
  declarationSigned : Prop
  oathOrAffirmationAdministered : Prop
  commissionerOfOathsIdentity : Nat
  commissionerDetailsRecorded : Prop

def Regulation17Form19ContentCompliant
    (f : Regulation17Form19Content) : Prop :=
  0 < f.applicationIdentity ∧
  0 < f.directionIdentity ∧
  0 < f.providerIdentity ∧
  0 < f.deponentIdentity ∧
  f.applicationAndDirectionNumbersRecorded ∧
  f.clerkNameAndContactDetailsRecorded ∧
  f.providerContactDetailsRecorded ∧
  f.deponentNameIdentityDesignationAndProviderAddressRecorded ∧
  f.supportingGroundsAndFactsRecorded ∧
  (match f.requestedRelief with
   | .extension =>
       (f.cancellationGround = none ∧
        f.extensionOfFurtherFiveCourtDaysRequested)
   | .cancellation =>
       (f.cancellationGround.isSome = true ∧
        ¬ f.extensionOfFurtherFiveCourtDaysRequested)) ∧
  f.deponentAuthorisedOnBehalfOfProvider ∧
  f.deponentAuthorisationAttached ∧
  f.declarationSigned ∧
  f.oathOrAffirmationAdministered ∧
  0 < f.commissionerOfOathsIdentity ∧
  f.commissionerDetailsRecorded

structure Regulation17FilingJoin where
  application : Regulation17ProviderApplication
  form19Content : Regulation17Form19Content
  channel : RegulationECSPSubmissionChannel
  requestedRelief : Regulation17RequestedRelief
  identityLink : Regulation17FilingIdentityLink

def Regulation17FilingIdentityLinked (j : Regulation17FilingJoin) : Prop :=
  let l := j.identityLink
  l.directionIdentity = l.directionIdentityInApplication ∧
  l.providerIdentityInDirection = l.providerIdentityInApplication ∧
  l.caseReferenceInDirection = l.caseReferenceInApplication ∧
  l.caseReferenceInDirection = l.caseReferenceInICMSCapture ∧
  l.caseReferenceInDirection = l.caseReferenceInCourtSubmission ∧
  l.applicationIdentity = l.applicationIdentityInICMSCapture ∧
  l.applicationIdentity = l.applicationIdentityInCourtSubmission ∧
  j.form19Content.applicationIdentity = l.applicationIdentity ∧
  j.form19Content.directionIdentity = l.directionIdentity ∧
  j.form19Content.providerIdentity = l.providerIdentityInApplication ∧
  j.form19Content.deponentIdentity = l.deponentIdentityInAuthorisation ∧
  j.form19Content.requestedRelief = j.requestedRelief

def Regulation17FilingJoinCompliant (j : Regulation17FilingJoin) : Prop :=
  Regulation17Compliant j.application ∧
  Regulation17Form19ContentCompliant j.form19Content ∧
  Regulation17FilingIdentityLinked j

/-- Field-level content for prescribed Form 20. The court's request is
bound to the underlying application, direction and provider; the directed
clerk and destination are explicit, and the affidavit deadline is a date/time. -/
structure Regulation18Form20Content where
  requestIdentity : Nat
  applicationIdentity : Nat
  directionIdentity : Nat
  providerIdentity : Nat
  requestedRelief : Regulation17RequestedRelief
  cancellationGround : Option Regulation17CancellationGround
  magistrateCourtFaxRecorded : Prop
  magistrateCourtEmailRecorded : Prop
  magistrateCourtPhoneRecorded : Prop
  additionalEvidenceParticularsRecorded : Prop
  directedClerkIdentity : Nat
  directedClerkIsClerkOfCourt : Prop
  providerServiceFaxOrEmailRecorded : Prop
  affidavitDeadlineDateSerial : Nat
  affidavitDeadlineMinuteOfDay : Nat
  confidentialMarking : Prop
  magistrateSignatureRecorded : Prop
  magistrateDateRecorded : Prop
  clerkFaxTelephoneCellularEmailAndPhysicalAddressRecorded : Prop
  clerkSignatureRecorded : Prop
  clerkPersalNumberRecorded : Prop
  clerkDateRecorded : Prop

def Regulation18Form20ContentCompliant (f : Regulation18Form20Content) : Prop :=
  0 < f.requestIdentity ∧
  0 < f.applicationIdentity ∧
  0 < f.directionIdentity ∧
  0 < f.providerIdentity ∧
  (match f.requestedRelief with
   | .extension => f.cancellationGround = none
   | .cancellation => f.cancellationGround.isSome = true) ∧
  f.magistrateCourtFaxRecorded ∧
  f.magistrateCourtEmailRecorded ∧
  f.magistrateCourtPhoneRecorded ∧
  f.additionalEvidenceParticularsRecorded ∧
  0 < f.directedClerkIdentity ∧
  f.directedClerkIsClerkOfCourt ∧
  f.providerServiceFaxOrEmailRecorded ∧
  0 < f.affidavitDeadlineDateSerial ∧
  f.affidavitDeadlineMinuteOfDay < 1440 ∧
  f.confidentialMarking ∧
  f.magistrateSignatureRecorded ∧
  f.magistrateDateRecorded ∧
  f.clerkFaxTelephoneCellularEmailAndPhysicalAddressRecorded ∧
  f.clerkSignatureRecorded ∧
  f.clerkPersalNumberRecorded ∧
  f.clerkDateRecorded

/-- Field-level content for prescribed Form 21, including the designated
provider deponent, response to the request, oath-question answers and
commissioner particulars. -/
structure Regulation18Form21Content where
  affidavitIdentity : Nat
  requestIdentity : Nat
  applicationIdentity : Nat
  directionIdentity : Nat
  providerIdentity : Nat
  deponentIdentity : Nat
  clerkIdentity : Nat
  clerkNameAndFaxEmailRecorded : Prop
  designatedPersonAndProviderContactDetailsRecorded : Prop
  deponentNameIdentityDesignationProviderAndAddressRecorded : Prop
  responseToRequestedEvidenceRecorded : Prop
  declarationSignatureRecorded : Prop
  declarationDateRecorded : Prop
  deponentUnderstandsDeclarationAnswerRecorded : Prop
  oathObjectionAnswerRecorded : Prop
  oathConscienceAnswerRecorded : Prop
  commissionerAcknowledgesUnderstanding : Prop
  signaturePlacedInCommissionerPresence : Prop
  oathOrAffirmationAdministered : Prop
  commissionerOfOathsIdentity : Nat
  commissionerFullNameDesignationAreaAndWorkAddressRecorded : Prop
  confidentialMarking : Prop

def Regulation18Form21ContentCompliant (f : Regulation18Form21Content) : Prop :=
  0 < f.affidavitIdentity ∧
  0 < f.requestIdentity ∧
  0 < f.applicationIdentity ∧
  0 < f.directionIdentity ∧
  0 < f.providerIdentity ∧
  0 < f.deponentIdentity ∧
  0 < f.clerkIdentity ∧
  f.clerkNameAndFaxEmailRecorded ∧
  f.designatedPersonAndProviderContactDetailsRecorded ∧
  f.deponentNameIdentityDesignationProviderAndAddressRecorded ∧
  f.responseToRequestedEvidenceRecorded ∧
  f.declarationSignatureRecorded ∧
  f.declarationDateRecorded ∧
  f.deponentUnderstandsDeclarationAnswerRecorded ∧
  f.oathObjectionAnswerRecorded ∧
  f.oathConscienceAnswerRecorded ∧
  f.commissionerAcknowledgesUnderstanding ∧
  f.signaturePlacedInCommissionerPresence ∧
  f.oathOrAffirmationAdministered ∧
  0 < f.commissionerOfOathsIdentity ∧
  f.commissionerFullNameDesignationAreaAndWorkAddressRecorded ∧
  f.confidentialMarking

/-- Regulation 18: Form 20 court request, service/capture, and Form 21
provider affidavit with court submission. -/
structure Regulation18AdditionalEvidence where
  form20Content : Regulation18Form20Content
  form21Content : Regulation18Form21Content
  requestCorrespondsSubstantiallyWithForm20 : Prop
  requestRelief : Regulation17RequestedRelief
  requestMarkedConfidential : Prop
  requestIdentifiesApplicationAndDirection : Prop
  requestIdentifiesProviderAndCourtContactChannels : Prop
  requestStatesAdditionalEvidenceSought : Prop
  requestSpecifiesAffidavitFilingDeadline : Prop
  requestIdentifiesCourtDirectedClerkAndServiceAddress : Prop
  requestServedOnProviderByHandOrElectronically : Prop
  requestAndReturnCapturedOnICMSAndRepository : Prop
  providerAffidavitCorrespondsSubstantiallyWithForm21 : Prop
  providerAffidavitMarkedConfidential : Prop
  providerAffidavitIdentifiesApplicationAndDirection : Prop
  providerAffidavitIdentifiesClerkAndProviderDeponent : Prop
  providerAffidavitRespondsToRequestedEvidence : Prop
  providerAffidavitProperlySwornOrAffirmed : Prop
  providerAffidavitSubmittedBySpecifiedDeadline : Prop
  providerAffidavitSubmissionDateSerial : Nat
  providerAffidavitSubmissionMinuteOfDay : Nat
  providerAffidavitSubmittedToClerkByHandOrElectronically : Prop
  clerkCapturesAdditionalEvidenceOnICMS : Prop
  clerkSubmitsAdditionalEvidenceToCourt : Prop

def Regulation18Compliant (e : Regulation18AdditionalEvidence) : Prop :=
  Regulation18Form20ContentCompliant e.form20Content ∧
  Regulation18Form21ContentCompliant e.form21Content ∧
  e.form20Content.requestedRelief = e.requestRelief ∧
  e.form21Content.requestIdentity = e.form20Content.requestIdentity ∧
  e.form21Content.applicationIdentity = e.form20Content.applicationIdentity ∧
  e.form21Content.directionIdentity = e.form20Content.directionIdentity ∧
  e.form21Content.providerIdentity = e.form20Content.providerIdentity ∧
  e.requestCorrespondsSubstantiallyWithForm20 ∧
  e.requestMarkedConfidential ∧
  e.requestIdentifiesApplicationAndDirection ∧
  e.requestIdentifiesProviderAndCourtContactChannels ∧
  e.requestStatesAdditionalEvidenceSought ∧
  e.requestSpecifiesAffidavitFilingDeadline ∧
  e.requestIdentifiesCourtDirectedClerkAndServiceAddress ∧
  e.requestServedOnProviderByHandOrElectronically ∧
  e.requestAndReturnCapturedOnICMSAndRepository ∧
  e.providerAffidavitCorrespondsSubstantiallyWithForm21 ∧
  e.providerAffidavitMarkedConfidential ∧
  e.providerAffidavitIdentifiesApplicationAndDirection ∧
  e.providerAffidavitIdentifiesClerkAndProviderDeponent ∧
  e.providerAffidavitRespondsToRequestedEvidence ∧
  e.providerAffidavitProperlySwornOrAffirmed ∧
  e.providerAffidavitSubmittedBySpecifiedDeadline ∧
  0 < e.providerAffidavitSubmissionDateSerial ∧
  e.providerAffidavitSubmissionMinuteOfDay < 1440 ∧
  (e.providerAffidavitSubmissionDateSerial < e.form20Content.affidavitDeadlineDateSerial ∨
   (e.providerAffidavitSubmissionDateSerial = e.form20Content.affidavitDeadlineDateSerial ∧
    e.providerAffidavitSubmissionMinuteOfDay ≤
      e.form20Content.affidavitDeadlineMinuteOfDay)) ∧
  e.providerAffidavitSubmittedToClerkByHandOrElectronically ∧
  e.clerkCapturesAdditionalEvidenceOnICMS ∧
  e.clerkSubmitsAdditionalEvidenceToCourt

/-- Field-level Form 22 outcome notice. It identifies the underlying
application, direction and provider; records the court's outcome and reasons;
and identifies the court-directed clerk and service particulars. -/
structure Regulation19Form22Content where
  outcomeIdentity : Nat
  applicationIdentity : Nat
  directionIdentity : Nat
  providerIdentity : Nat
  requestedRelief : Regulation17RequestedRelief
  cancellationGround : Option Regulation17CancellationGround
  outcomeMarkedSuccessful : Prop
  outcomeMarkedUnsuccessful : Prop
  reasonsForUnsuccessfulOutcomeRecorded : Prop
  courtIdentifiedClerkIdentity : Nat
  providerFaxEmailPhoneAndPhysicalAddressRecorded : Prop
  providerServiceFaxOrEmailRecorded : Prop
  magistrateSignatureRecorded : Prop
  magistrateDateRecorded : Prop
  clerkIdentity : Nat
  clerkContactDetailsRecorded : Prop
  clerkSignatureRecorded : Prop
  clerkPersalNumberRecorded : Prop
  clerkDateRecorded : Prop
  officeStampRecorded : Prop

def Regulation19Form22ContentCompliant (f : Regulation19Form22Content) : Prop :=
  0 < f.outcomeIdentity ∧
  0 < f.applicationIdentity ∧
  0 < f.directionIdentity ∧
  0 < f.providerIdentity ∧
  (match f.requestedRelief with
   | .extension => f.cancellationGround = none
   | .cancellation => f.cancellationGround.isSome = true) ∧
  (f.outcomeMarkedSuccessful ≠ f.outcomeMarkedUnsuccessful) ∧
  (f.outcomeMarkedUnsuccessful → f.reasonsForUnsuccessfulOutcomeRecorded) ∧
  0 < f.courtIdentifiedClerkIdentity ∧
  f.providerFaxEmailPhoneAndPhysicalAddressRecorded ∧
  f.providerServiceFaxOrEmailRecorded ∧
  f.magistrateSignatureRecorded ∧
  f.magistrateDateRecorded ∧
  0 < f.clerkIdentity ∧
  f.clerkContactDetailsRecorded ∧
  f.clerkSignatureRecorded ∧
  f.clerkPersalNumberRecorded ∧
  f.clerkDateRecorded ∧
  f.officeStampRecorded

/-- Regulation 19 Form 22 records the application type and the court's
successful/unsuccessful outcome; reasons are required for an unsuccessful
application. -/
structure Regulation19ProviderOutcome where
  form22Content : Regulation19Form22Content
  outcomeCorrespondsSubstantiallyWithForm22 : Prop
  requestedRelief : Regulation17RequestedRelief
  outcomeMarkedSuccessful : Prop
  outcomeMarkedUnsuccessful : Prop
  reasonsForUnsuccessfulOutcomeRecorded : Prop
  outcomeServedOnProviderByHandOrElectronically : Prop
  outcomeAndReturnCapturedOnICMSAndRepository : Prop

def Regulation19Compliant (o : Regulation19ProviderOutcome) : Prop :=
  Regulation19Form22ContentCompliant o.form22Content ∧
  o.form22Content.requestedRelief = o.requestedRelief ∧
  o.form22Content.outcomeMarkedSuccessful = o.outcomeMarkedSuccessful ∧
  o.form22Content.outcomeMarkedUnsuccessful = o.outcomeMarkedUnsuccessful ∧
  o.form22Content.reasonsForUnsuccessfulOutcomeRecorded =
    o.reasonsForUnsuccessfulOutcomeRecorded ∧
  o.outcomeCorrespondsSubstantiallyWithForm22 ∧
  (o.outcomeMarkedSuccessful ≠ o.outcomeMarkedUnsuccessful) ∧
  (o.outcomeMarkedUnsuccessful → o.reasonsForUnsuccessfulOutcomeRecorded) ∧
  o.outcomeServedOnProviderByHandOrElectronically ∧
  o.outcomeAndReturnCapturedOnICMSAndRepository

/-- Regulation 20: urgent removal order, provider challenge, additional
evidence and good-cause variation/set-aside order. -/
structure Regulation20RemovalAndChallenge where
  removalOrderCorrespondsSubstantiallyWithForm23 : Prop
  clerkServesProviderElectronically : Prop
  serviceImmediate : Prop
  serviceNoLaterThanOneHourAfterOrder : Prop
  providerChallengeMade : Prop
  providerChallengeAffidavitCorrespondsWithForm24 : Prop
  providerChallengeWithin14DaysAfterService : Prop
  providerChallengeServedOnClerkByHandOrElectronically : Prop
  courtRequestsAdditionalEvidence : Prop
  additionalEvidenceRequestCorrespondsWithForm25 : Prop
  additionalEvidenceRequestServedOnProviderByHandOrElectronically : Prop
  providerAdditionalEvidenceAffidavitCorrespondsWithForm26 : Prop
  providerAdditionalEvidenceSubmittedByHandOrElectronically : Prop
  goodCauseAssessment : GoodCauseAssessment
  variationOrSetAsideOrderCorrespondsWithForm27 : Prop
  clerkServesVariationOrSetAsideOrderOnProvider : Prop

def Regulation20Compliant (r : Regulation20RemovalAndChallenge) : Prop :=
  r.removalOrderCorrespondsSubstantiallyWithForm23 ∧
  r.clerkServesProviderElectronically ∧
  r.serviceImmediate ∧
  r.serviceNoLaterThanOneHourAfterOrder ∧
  (r.providerChallengeMade →
    (r.providerChallengeAffidavitCorrespondsWithForm24 ∧
     r.providerChallengeWithin14DaysAfterService ∧
     r.providerChallengeServedOnClerkByHandOrElectronically)) ∧
  (r.courtRequestsAdditionalEvidence →
    (r.additionalEvidenceRequestCorrespondsWithForm25 ∧
     r.additionalEvidenceRequestServedOnProviderByHandOrElectronically ∧
     r.providerAdditionalEvidenceAffidavitCorrespondsWithForm26 ∧
     r.providerAdditionalEvidenceSubmittedByHandOrElectronically)) ∧
  (r.providerChallengeMade ∧ r.goodCauseAssessment.CourtDetermined →
    (r.variationOrSetAsideOrderCorrespondsWithForm27 ∧
     r.clerkServesVariationOrSetAsideOrderOnProvider))

/-- Regulation 21: written provider particulars update and two-way list
publication/distribution between the communications and justice DGs. -/
structure Regulation21ProviderList where
  providerParticularsChanged : Prop
  providerNotifiesCommunicationsDGInWritingOfChangedParticulars : Prop
  providerListAvailableOnCommunicationsDepartmentInternalWebsite : Prop
  communicationsDGEmailsOrHandDeliversListToJusticeDG : Prop

def Regulation21Compliant (l : Regulation21ProviderList) : Prop :=
  (l.providerParticularsChanged →
    l.providerNotifiesCommunicationsDGInWritingOfChangedParticulars) ∧
  l.providerListAvailableOnCommunicationsDepartmentInternalWebsite ∧
  l.communicationsDGEmailsOrHandDeliversListToJusticeDG




/-- Regulation 22: State tariff refund order uses Form 28. -/
structure Regulation22StateTariffRefund where
  refundOrderMade : Prop
  refundOrderCorrespondsSubstantiallyWithForm28 : Prop

def Regulation22Compliant (r : Regulation22StateTariffRefund) : Prop :=
  r.refundOrderMade → r.refundOrderCorrespondsSubstantiallyWithForm28

theorem regulation20_requires_one_hour_provider_service
    (r : Regulation20RemovalAndChallenge)
    (h : Regulation20Compliant r) :
    r.serviceNoLaterThanOneHourAfterOrder := h.2.2.2.1

theorem regulation20_challenge_has_14_day_limit
    (r : Regulation20RemovalAndChallenge)
    (h : Regulation20Compliant r)
    (hChallenge : r.providerChallengeMade) :
    r.providerChallengeWithin14DaysAfterService :=
  ((h.2.2.2.2.1 hChallenge).2.1)


/-! ## Regulations 23–31 and 33–37: final orders, warrants, breach, service,
appeals, assistance and commencement. Regulation 32 is modelled separately. -/

/-- Regulation 23: final order form depends on the interim-order/criminal-court
route; service to respondent and complainant are different instruments. -/
structure Regulation23FinalProtectionOrder where
  interimOrderWasIssued : Prop
  issuedUnderCriminalProcedureActSection60_12 : Prop
  finalOrderForm29CorrespondsSubstantially : Prop
  finalOrderForm30CorrespondsSubstantially : Prop
  criminalCourtOrderDealtWithAsActOrder : Prop
  criminalCourtRecordSubmittedToProtectionOrderClerk : Prop
  originalFinalOrderServedOnRespondent : Prop
  certifiedFinalOrderCopyServedOnComplainant : Prop
  originalWarrantServedOnComplainant : Prop

/-- Regulation 23's order-form selection and criminal-court transfer
requirements are independent of whether a particular service attempt has
succeeded. -/
@[simp] def Regulation23OrderAndRouteCompliant
    (o : Regulation23FinalProtectionOrder) : Prop :=
  (o.interimOrderWasIssued ∧
    ¬ o.issuedUnderCriminalProcedureActSection60_12 →
      (o.finalOrderForm29CorrespondsSubstantially ∧
       ¬ o.finalOrderForm30CorrespondsSubstantially)) ∧
  (¬ o.interimOrderWasIssued ∨
    o.issuedUnderCriminalProcedureActSection60_12 →
      (o.finalOrderForm30CorrespondsSubstantially ∧
       ¬ o.finalOrderForm29CorrespondsSubstantially)) ∧
  (o.issuedUnderCriminalProcedureActSection60_12 →
    (o.criminalCourtOrderDealtWithAsActOrder ∧
     o.criminalCourtRecordSubmittedToProtectionOrderClerk))

/-- Complete Regulation 23 status: order/route requirements plus the
separate successful-service outcomes for respondent, complainant and warrant. -/
def Regulation23Compliant (o : Regulation23FinalProtectionOrder) : Prop :=
  (o.interimOrderWasIssued ∧
    ¬ o.issuedUnderCriminalProcedureActSection60_12 →
      (o.finalOrderForm29CorrespondsSubstantially ∧
       ¬ o.finalOrderForm30CorrespondsSubstantially)) ∧
  (¬ o.interimOrderWasIssued ∨
    o.issuedUnderCriminalProcedureActSection60_12 →
      (o.finalOrderForm30CorrespondsSubstantially ∧
       ¬ o.finalOrderForm29CorrespondsSubstantially)) ∧
  (o.issuedUnderCriminalProcedureActSection60_12 →
    (o.criminalCourtOrderDealtWithAsActOrder ∧
     o.criminalCourtRecordSubmittedToProtectionOrderClerk)) ∧
  o.originalFinalOrderServedOnRespondent ∧
  o.certifiedFinalOrderCopyServedOnComplainant ∧
  o.originalWarrantServedOnComplainant

/-- Regulation 24: extension/discharge and extended-date notices, service
on both parties, and conditional alternative-service request. -/
structure Regulation24ExtendedDateNotice where
  interimOrderExtendedOrDischarged : Prop
  orderOrDischargeCorrespondsSubstantiallyWithForm31 : Prop
  interimOrderExtended : Prop
  extendedDateNoticeCorrespondsSubstantiallyWithForm32 : Prop
  formsServedOnComplainantAndRespondentByHandOrElectronically : Prop
  clerkUnableToServeOneOrBothParties : Prop
  form40NonServiceReturnCompleted : Prop
  form41AlternativeServiceRequestCompleted : Prop
  clerkApproachesCourtForAlternativeService : Prop

def Regulation24FormsRequired (n : Regulation24ExtendedDateNotice) : Prop :=
  n.interimOrderExtendedOrDischarged ∨ n.interimOrderExtended

def Regulation24Compliant (n : Regulation24ExtendedDateNotice) : Prop :=
  (n.interimOrderExtended →
    n.interimOrderExtendedOrDischarged) ∧
  (n.interimOrderExtendedOrDischarged →
    n.orderOrDischargeCorrespondsSubstantiallyWithForm31) ∧
  (¬ n.interimOrderExtendedOrDischarged →
    ¬ n.orderOrDischargeCorrespondsSubstantiallyWithForm31) ∧
  (n.interimOrderExtended →
    n.extendedDateNoticeCorrespondsSubstantiallyWithForm32) ∧
  (¬ n.interimOrderExtended →
    ¬ n.extendedDateNoticeCorrespondsSubstantiallyWithForm32) ∧
  (Regulation24FormsRequired n ∧ ¬ n.clerkUnableToServeOneOrBothParties →
    n.formsServedOnComplainantAndRespondentByHandOrElectronically) ∧
  (n.clerkUnableToServeOneOrBothParties →
    (Regulation24FormsRequired n ∧
     n.form40NonServiceReturnCompleted ∧
     n.form41AlternativeServiceRequestCompleted ∧
     n.clerkApproachesCourtForAlternativeService))

/-- Documentary source packet for Regulation 24's alternative-service
route. Form 40, Form 41, the requester's immediate notification and Form 42
remain distinct records; Forms 40/41 have their own ICMS and repository
capture identities. -/
structure Regulation24AlternativeServiceSourceEvidence where
  form40DocumentIdentity : Nat
  form40DocumentIdentityInRecord : Nat
  form40ArtifactIdentity : Nat
  form40ArtifactIdentityInICMSCapture : Nat
  form40ArtifactIdentityInRepository : Nat
  form41DocumentIdentity : Nat
  form41DocumentIdentityInRecord : Nat
  form41ArtifactIdentity : Nat
  form41ArtifactIdentityInICMSCapture : Nat
  form41ArtifactIdentityInRepository : Nat
  form42DocumentIdentity : Nat
  form42DocumentIdentityInCourtRecord : Nat
  form42ArtifactIdentity : Nat
  form42ArtifactIdentityInCourtRecord : Nat
  requesterNotificationDocumentIdentity : Nat
  requesterNotificationDocumentIdentityInRecord : Nat
  requesterNotificationArtifactIdentity : Nat
  requesterNotificationArtifactIdentityInRecord : Nat
  nonServiceEventIdentity : Nat
  nonServiceEventIdentityInReturn : Nat
  caseReference : String
  caseReferenceInReturn : String
  interimOrderIdentity : Nat
  interimOrderIdentityInForm41 : Nat
  partyIdentity : Nat
  partyIdentityInForm40 : Nat
  partyIdentityInForm41 : Nat
  serviceRequesterIdentity : Nat
  serviceRequesterIdentityInNotification : Nat
  serviceRequesterIdentityInForm41 : Nat
  alternativeRequestIdentity : Nat
  alternativeRequestIdentityInForm41 : Nat
  alternativeOrderIdentity : Nat
  alternativeOrderIdentityInForm42 : Nat
  form40SourceOriginRecorded : Prop
  form40AuthenticityAssessmentRecorded : Prop
  form41SourceOriginRecorded : Prop
  form41AuthenticityAssessmentRecorded : Prop
  form42SourceOriginRecorded : Prop
  form42AuthenticityAssessmentRecorded : Prop
  requesterNotificationSourceOriginRecorded : Prop
  requesterNotificationAuthenticityAssessmentRecorded : Prop
  form40ArtifactMatchesCaptureAndRepository : Prop
  form41ArtifactMatchesCaptureAndRepository : Prop
  form42ArtifactMatchesCourtRecord : Prop
  requesterNotificationArtifactMatchesRecord : Prop

/-- Regulation 25(2)(c): the clerk forwards by hand or electronically.
A hand-delivered protection-order copy must also satisfy Regulation 32(2)(b). -/
inductive Regulation25PoliceSubmissionMode
  | handDelivery
  | electronic
  deriving DecidableEq, Repr

/-- Field-level Form 33 content. Applicant/respondent identity fields
accept an identity number, date of birth, or both, as the prescribed form
indicates. These form fields do not replace the substantive section 8
warrant gateway. -/
structure Regulation25Form33Content where
  applicantIdentity : Nat
  respondentIdentity : Nat
  identifiesCourtDistrict : Prop
  identifiesCourtSittingPlace : Prop
  recordsApplicationNumber : Prop
  identifiesApplicant : Prop
  applicantIdentityNumberRecorded : Prop
  applicantDateOfBirthRecorded : Prop
  identifiesRespondent : Prop
  respondentIdentityNumberRecorded : Prop
  respondentDateOfBirthRecorded : Prop
  identifiesCourtAndDateOfProtectionOrder : Prop
  statesWarrantAuthorisedUnderSection8_1_a : Prop
  statesExecutionSuspendedUntilBreach : Prop
  statesSuspensionNamesProhibitionConditionObligationOrOtherOrder : Prop
  statesRespondentMustHaveBeenServedWithProtectionOrder : Prop
  statesComplainantMustSubmitAffidavitOfBreach : Prop
  statesAffidavitMustDescribeNatureAndCircumstancesOfBreach : Prop
  statesPoliceMayArrestUponReceiptOfAffidavit : Prop
  statesImmediateArrestUnderSection8_4_b : Prop
  identifiesAllegedOffenceUnderSection17_1_a : Prop
  recordsIssuePlaceAndDate : Prop
  magistrateSignatureRecorded : Prop

def Regulation25Form33ContentComplete (f : Regulation25Form33Content) : Prop :=
  0 < f.applicantIdentity ∧
  0 < f.respondentIdentity ∧
  f.identifiesCourtDistrict ∧
  f.identifiesCourtSittingPlace ∧
  f.recordsApplicationNumber ∧
  f.identifiesApplicant ∧
  (f.applicantIdentityNumberRecorded ∨ f.applicantDateOfBirthRecorded) ∧
  f.identifiesRespondent ∧
  (f.respondentIdentityNumberRecorded ∨ f.respondentDateOfBirthRecorded) ∧
  f.identifiesCourtAndDateOfProtectionOrder ∧
  f.statesWarrantAuthorisedUnderSection8_1_a ∧
  f.statesExecutionSuspendedUntilBreach ∧
  f.statesSuspensionNamesProhibitionConditionObligationOrOtherOrder ∧
  f.statesRespondentMustHaveBeenServedWithProtectionOrder ∧
  f.statesComplainantMustSubmitAffidavitOfBreach ∧
  f.statesAffidavitMustDescribeNatureAndCircumstancesOfBreach ∧
  f.statesPoliceMayArrestUponReceiptOfAffidavit ∧
  f.statesImmediateArrestUnderSection8_4_b ∧
  f.identifiesAllegedOffenceUnderSection17_1_a ∧
  f.recordsIssuePlaceAndDate ∧
  f.magistrateSignatureRecorded

/-- Regulation 25: Form 33 warrant, court issue, same-day capture and
separate warrant/order documents sent to the complainant's chosen station. -/
structure Regulation25WarrantIssue where
  form33Content : Regulation25Form33Content
  warrantAuthorisedAndIssuedByCourt : Prop
  warrantCorrespondsSubstantiallyWithForm33 : Prop
  capturedOnICMSOnDayOfIssue : Prop
  uploadedToRepositoryWithRelevantInformation : Prop
  certifiedCopyOfWarrantSentToChosenPoliceStation : Prop
  copyOfProtectionOrderSentToChosenPoliceStation : Prop
  protectionOrderCopyCertifiedIfHandDelivered : Prop
  submissionMode : Regulation25PoliceSubmissionMode
  submissionOnDayOfIssue : Prop

def Regulation25Compliant (w : Regulation25WarrantIssue) : Prop :=
  Regulation25Form33ContentComplete w.form33Content ∧
  w.warrantAuthorisedAndIssuedByCourt ∧
  w.warrantCorrespondsSubstantiallyWithForm33 ∧
  w.capturedOnICMSOnDayOfIssue ∧
  w.uploadedToRepositoryWithRelevantInformation ∧
  w.certifiedCopyOfWarrantSentToChosenPoliceStation ∧
  w.copyOfProtectionOrderSentToChosenPoliceStation ∧
  (w.submissionMode = .handDelivery →
    w.protectionOrderCopyCertifiedIfHandDelivered) ∧
  w.submissionOnDayOfIssue

structure Regulation25WarrantIdentityLink where
  protectionOrderIdentity : Nat
  protectionOrderIdentityInWarrant : Nat
  protectionOrderIdentityInRepository : Nat
  protectionOrderIdentityInPoliceBundle : Nat
  warrantIdentity : Nat
  warrantIdentityInICMS : Nat
  warrantIdentityInRepository : Nat
  warrantIdentityInPoliceBundle : Nat
  caseIdentity : Nat
  caseReference : String
  caseReferenceInWarrant : String
  caseReferenceInICMS : String
  caseReferenceInRepository : String
  caseReferenceInPoliceBundle : String
  caseIdentityInWarrant : Nat
  caseIdentityInICMS : Nat
  caseIdentityInRepository : Nat
  caseIdentityInPoliceBundle : Nat
  complainantIdentityInOrder : Nat
  complainantIdentityInForm33 : Nat
  complainantIdentityInStationChoice : Nat
  respondentIdentity : Nat
  respondentIdentityInProtectionOrder : Nat
  respondentIdentityInWarrant : Nat
  respondentIdentityInForm33 : Nat
  chosenPoliceStationIdentity : Nat
  chosenPoliceStationIdentityInSubmission : Nat
  issueDay : Nat
  icmsCaptureDay : Nat
  repositoryUploadDay : Nat
  policeSubmissionDay : Nat

structure Regulation25WarrantJoin where
  warrant : Regulation25WarrantIssue
  identityLink : Regulation25WarrantIdentityLink

def Regulation25WarrantIdentityLinked (j : Regulation25WarrantJoin) : Prop :=
  let l := j.identityLink
  0 < l.protectionOrderIdentity ∧
  0 < l.warrantIdentity ∧
  0 < l.caseIdentity ∧
  l.caseReference ≠ "" ∧
  l.caseReference = l.caseReferenceInWarrant ∧
  l.caseReference = l.caseReferenceInICMS ∧
  l.caseReference = l.caseReferenceInRepository ∧
  l.caseReference = l.caseReferenceInPoliceBundle ∧
  0 < l.complainantIdentityInOrder ∧
  l.complainantIdentityInOrder = l.complainantIdentityInForm33 ∧
  l.complainantIdentityInForm33 = j.warrant.form33Content.applicantIdentity ∧
  0 < l.respondentIdentity ∧
  l.respondentIdentity = l.respondentIdentityInProtectionOrder ∧
  l.respondentIdentity = l.respondentIdentityInWarrant ∧
  l.respondentIdentity = l.respondentIdentityInForm33 ∧
  l.respondentIdentityInForm33 = j.warrant.form33Content.respondentIdentity ∧
  0 < l.chosenPoliceStationIdentity ∧
  0 < l.issueDay ∧
  l.protectionOrderIdentity = l.protectionOrderIdentityInWarrant ∧
  l.protectionOrderIdentity = l.protectionOrderIdentityInRepository ∧
  l.protectionOrderIdentity = l.protectionOrderIdentityInPoliceBundle ∧
  l.warrantIdentity = l.warrantIdentityInICMS ∧
  l.warrantIdentity = l.warrantIdentityInRepository ∧
  l.warrantIdentity = l.warrantIdentityInPoliceBundle ∧
  l.caseIdentity = l.caseIdentityInWarrant ∧
  l.caseIdentity = l.caseIdentityInICMS ∧
  l.caseIdentity = l.caseIdentityInRepository ∧
  l.caseIdentity = l.caseIdentityInPoliceBundle ∧
  l.complainantIdentityInOrder = l.complainantIdentityInStationChoice ∧
  l.chosenPoliceStationIdentity = l.chosenPoliceStationIdentityInSubmission ∧
  l.issueDay = l.icmsCaptureDay ∧
  l.issueDay = l.repositoryUploadDay ∧
  l.issueDay = l.policeSubmissionDay

def Regulation25WarrantJoinCompliant (j : Regulation25WarrantJoin) : Prop :=
  Regulation25Compliant j.warrant ∧
  Regulation25WarrantIdentityLinked j

/-- Source evidence for Regulation 25's Form 33 warrant issue and
same-day ICMS, repository and chosen-police-station transmission. -/
structure Regulation25WarrantSourceEvidence where
  warrantDocumentIdentity : Nat
  warrantDocumentIdentityInCourtRecord : Nat
  warrantArtifactIdentity : Nat
  warrantArtifactIdentityInCourtRecord : Nat
  warrantIdentity : Nat
  warrantIdentityInICMSCapture : Nat
  warrantIdentityInRepository : Nat
  warrantIdentityInPoliceBundle : Nat
  form33Identity : Nat
  form33IdentityInWarrant : Nat
  form33IdentityInCourtRecord : Nat
  protectionOrderDocumentIdentity : Nat
  protectionOrderDocumentIdentityInCourtRecord : Nat
  protectionOrderArtifactIdentity : Nat
  protectionOrderArtifactIdentityInCourtRecord : Nat
  protectionOrderIdentity : Nat
  protectionOrderIdentityInWarrant : Nat
  protectionOrderIdentityInRepository : Nat
  protectionOrderIdentityInPoliceBundle : Nat
  caseIdentity : Nat
  caseReference : String
  caseReferenceInWarrant : String
  caseReferenceInICMSCapture : String
  caseReferenceInRepository : String
  caseReferenceInPoliceBundle : String
  caseIdentityInWarrant : Nat
  caseIdentityInICMSCapture : Nat
  caseIdentityInRepository : Nat
  caseIdentityInPoliceBundle : Nat
  complainantIdentity : Nat
  complainantIdentityInOrder : Nat
  complainantIdentityInForm33 : Nat
  complainantIdentityInStationChoice : Nat
  respondentIdentity : Nat
  respondentIdentityInProtectionOrder : Nat
  respondentIdentityInWarrant : Nat
  respondentIdentityInForm33 : Nat
  chosenPoliceStationIdentity : Nat
  chosenPoliceStationIdentityInSubmission : Nat
  icmsCaptureRecordIdentity : Nat
  repositoryUploadRecordIdentity : Nat
  policeSubmissionRecordIdentity : Nat
  icmsCaptureArtifactIdentity : Nat
  icmsCaptureArtifactIdentityInRecord : Nat
  repositoryUploadArtifactIdentity : Nat
  repositoryUploadArtifactIdentityInRecord : Nat
  policeSubmissionArtifactIdentity : Nat
  policeSubmissionArtifactIdentityInRecord : Nat
  issueDay : Nat
  icmsCaptureDay : Nat
  repositoryUploadDay : Nat
  policeSubmissionDay : Nat
  warrantSourceOriginRecorded : Prop
  warrantAuthenticityAssessmentRecorded : Prop
  form33SourceOriginRecorded : Prop
  form33AuthenticityAssessmentRecorded : Prop
  protectionOrderSourceOriginRecorded : Prop
  protectionOrderAuthenticityAssessmentRecorded : Prop
  icmsCaptureSourceOriginRecorded : Prop
  repositoryUploadSourceOriginRecorded : Prop
  policeSubmissionSourceOriginRecorded : Prop
  warrantArtifactMatchesCourtRecord : Prop
  form33MatchesWarrantRecord : Prop
  protectionOrderArtifactMatchesCourtRecord : Prop
  icmsCaptureMatchesWarrant : Prop
  repositoryUploadMatchesWarrant : Prop
  policeSubmissionMatchesWarrant : Prop

def Regulation25WarrantSourceEvidenceLinked
    (join : Regulation25WarrantJoin)
    (source : Regulation25WarrantSourceEvidence) : Prop :=
  Regulation25WarrantJoinCompliant join ∧
  source.complainantIdentity = join.warrant.form33Content.applicantIdentity ∧
  source.respondentIdentity = join.warrant.form33Content.respondentIdentity ∧
  0 < source.warrantDocumentIdentity ∧
  source.warrantDocumentIdentity =
    source.warrantDocumentIdentityInCourtRecord ∧
  0 < source.warrantArtifactIdentity ∧
  source.warrantArtifactIdentity =
    source.warrantArtifactIdentityInCourtRecord ∧
  0 < source.warrantIdentity ∧
  source.warrantIdentity = join.identityLink.warrantIdentity ∧
  source.warrantIdentity = source.warrantIdentityInICMSCapture ∧
  source.warrantIdentity = source.warrantIdentityInRepository ∧
  source.warrantIdentity = source.warrantIdentityInPoliceBundle ∧
  0 < source.form33Identity ∧
  source.form33Identity = source.form33IdentityInWarrant ∧
  source.form33Identity = source.form33IdentityInCourtRecord ∧
  0 < source.protectionOrderDocumentIdentity ∧
  source.protectionOrderDocumentIdentity =
    source.protectionOrderDocumentIdentityInCourtRecord ∧
  0 < source.protectionOrderArtifactIdentity ∧
  source.protectionOrderArtifactIdentity =
    source.protectionOrderArtifactIdentityInCourtRecord ∧
  0 < source.protectionOrderIdentity ∧
  source.protectionOrderIdentity =
    join.identityLink.protectionOrderIdentity ∧
  source.protectionOrderIdentity = source.protectionOrderIdentityInWarrant ∧
  source.protectionOrderIdentity =
    source.protectionOrderIdentityInRepository ∧
  source.protectionOrderIdentity =
    source.protectionOrderIdentityInPoliceBundle ∧
  0 < source.caseIdentity ∧
  source.caseIdentity = join.identityLink.caseIdentity ∧
  source.caseReference ≠ "" ∧
  source.caseReference = join.identityLink.caseReference ∧
  source.caseReference = source.caseReferenceInWarrant ∧
  source.caseReference = source.caseReferenceInICMSCapture ∧
  source.caseReference = source.caseReferenceInRepository ∧
  source.caseReference = source.caseReferenceInPoliceBundle ∧
  source.caseIdentity = source.caseIdentityInWarrant ∧
  source.caseIdentity = source.caseIdentityInICMSCapture ∧
  source.caseIdentity = source.caseIdentityInRepository ∧
  source.caseIdentity = source.caseIdentityInPoliceBundle ∧
  0 < source.complainantIdentity ∧
  source.complainantIdentity = join.identityLink.complainantIdentityInOrder ∧
  source.complainantIdentity = source.complainantIdentityInOrder ∧
  source.complainantIdentity = source.complainantIdentityInForm33 ∧
  source.complainantIdentity =
    source.complainantIdentityInStationChoice ∧
  0 < source.respondentIdentity ∧
  source.respondentIdentity = join.identityLink.respondentIdentity ∧
  source.respondentIdentity = source.respondentIdentityInProtectionOrder ∧
  source.respondentIdentity = source.respondentIdentityInWarrant ∧
  source.respondentIdentity = source.respondentIdentityInForm33 ∧
  0 < source.chosenPoliceStationIdentity ∧
  source.chosenPoliceStationIdentity =
    join.identityLink.chosenPoliceStationIdentity ∧
  source.chosenPoliceStationIdentity =
    source.chosenPoliceStationIdentityInSubmission ∧
  0 < source.icmsCaptureRecordIdentity ∧
  0 < source.repositoryUploadRecordIdentity ∧
  0 < source.policeSubmissionRecordIdentity ∧
  0 < source.icmsCaptureArtifactIdentity ∧
  source.icmsCaptureArtifactIdentity = source.icmsCaptureArtifactIdentityInRecord ∧
  0 < source.repositoryUploadArtifactIdentity ∧
  source.repositoryUploadArtifactIdentity =
    source.repositoryUploadArtifactIdentityInRecord ∧
  0 < source.policeSubmissionArtifactIdentity ∧
  source.policeSubmissionArtifactIdentity =
    source.policeSubmissionArtifactIdentityInRecord ∧
  source.icmsCaptureRecordIdentity ≠ source.repositoryUploadRecordIdentity ∧
  source.icmsCaptureRecordIdentity ≠ source.policeSubmissionRecordIdentity ∧
  source.repositoryUploadRecordIdentity ≠ source.policeSubmissionRecordIdentity ∧
  0 < source.issueDay ∧
  source.issueDay = join.identityLink.issueDay ∧
  source.issueDay = source.icmsCaptureDay ∧
  source.issueDay = source.repositoryUploadDay ∧
  source.issueDay = source.policeSubmissionDay ∧
  source.warrantSourceOriginRecorded ∧
  source.warrantAuthenticityAssessmentRecorded ∧
  source.form33SourceOriginRecorded ∧
  source.form33AuthenticityAssessmentRecorded ∧
  source.protectionOrderSourceOriginRecorded ∧
  source.protectionOrderAuthenticityAssessmentRecorded ∧
  source.icmsCaptureSourceOriginRecorded ∧
  source.repositoryUploadSourceOriginRecorded ∧
  source.policeSubmissionSourceOriginRecorded ∧
  source.warrantArtifactMatchesCourtRecord ∧
  source.form33MatchesWarrantRecord ∧
  source.protectionOrderArtifactMatchesCourtRecord ∧
  source.icmsCaptureMatchesWarrant ∧
  source.repositoryUploadMatchesWarrant ∧
  source.policeSubmissionMatchesWarrant

/-- Regulation 26(2)(b): the existing warrant must have been executed
and cancelled, or lost, or destroyed. -/
inductive Regulation26ExistingWarrantDisposition
  | executedAndCancelled
  | lost
  | destroyed
  deriving DecidableEq, Repr

inductive Regulation26AffidavitSubmissionMode
  | handDelivery
  | electronic
  deriving DecidableEq, Repr

inductive Regulation26PoliceSubmissionMode
  | handDelivery
  | electronic
  deriving DecidableEq, Repr

/- Regulation 26: Form 34 affidavit, further warrant, repository capture,
police delivery and electronic complainant notice. Unlike Regulation 25,
the express capture destination here is the integrated repository; no ICMS
capture condition is imported. -/
/-- Field-level Form 34 content. The record distinguishes the
complainant's affidavit particulars, the existing-warrant disposition,
and the commissioner's oath/affirmation certification. -/
structure Regulation26Form34Content where
  caseIdentity : Nat
  courtIdentity : Nat
  applicantIdentity : Nat
  complainantIdentity : Nat
  deponentIdentity : Nat
  protectionOrderIdentity : Nat
  respondentHeadingIdentity : Nat
  respondentIdentity : Nat
  applicantNameRecorded : Prop
  applicantIdOrDateOfBirthRecorded : Prop
  respondentHeadingNameRecorded : Prop
  respondentHeadingIdOrDateOfBirthRecorded : Prop
  identifiesCourtDistrict : Prop
  identifiesCourtSittingPlace : Prop
  recordsApplicationNumber : Prop
  complainantSurnameRecorded : Prop
  complainantFullNamesRecorded : Prop
  complainantIdOrDateOfBirthRecorded : Prop
  complainantHomeOrTemporaryAddressRecorded : Prop
  complainantHomeContactTelephoneRecorded : Prop
  complainantWorkAddressRecorded : Prop
  complainantWorkTelephoneRecorded : Prop
  complainantOccupationRecorded : Prop
  protectionOrderDateRecorded : Prop
  protectionOrderCourtRecorded : Prop
  respondentNameRecorded : Prop
  respondentSurnameRecorded : Prop
  respondentFullNamesRecorded : Prop
  respondentIdOrDateOfBirthRecorded : Prop
  respondentHomeAddressRecorded : Prop
  respondentHomeTelephoneRecorded : Prop
  respondentWorkAddressRecorded : Prop
  respondentWorkTelephoneRecorded : Prop
  warrantRequiredForComplainantProtectionRecorded : Prop
  existingWarrantDisposition : Regulation26ExistingWarrantDisposition
  lostOrDestroyedCircumstancesRecorded : Prop
  deponentSignatureRecorded : Prop
  deponentDateRecorded : Prop
  commissionerAskedWhetherContentsUnderstood : Prop
  answerAboutUnderstandingRecorded : Prop
  commissionerAskedWhetherOathObjectedTo : Prop
  answerAboutOathObjectionRecorded : Prop
  commissionerAskedWhetherOathBindingOnConscience : Prop
  answerAboutConscienceRecorded : Prop
  commissionerAcknowledgementRecorded : Prop
  commissionerSignatureRecorded : Prop
  deponentSignatureOrMarkPlacedInCommissionerPresence : Prop
  swornOrAffirmedAtPlaceRecorded : Prop
  swornOrAffirmedDateRecorded : Prop
  commissionerFullNamesRecorded : Prop
  commissionerDesignationRecorded : Prop
  commissionerAppointmentAreaRecorded : Prop
  commissionerBusinessAddressRecorded : Prop

def Regulation26Form34ContentCompliant
    (f : Regulation26Form34Content) : Prop :=
  0 < f.caseIdentity ∧
  0 < f.courtIdentity ∧
  0 < f.applicantIdentity ∧
  f.applicantIdentity = f.complainantIdentity ∧
  0 < f.complainantIdentity ∧
  f.applicantNameRecorded ∧
  f.applicantIdOrDateOfBirthRecorded ∧
  0 < f.respondentHeadingIdentity ∧
  f.respondentHeadingIdentity = f.respondentIdentity ∧
  f.respondentHeadingNameRecorded ∧
  f.respondentHeadingIdOrDateOfBirthRecorded ∧
  f.deponentIdentity = f.complainantIdentity ∧
  0 < f.deponentIdentity ∧
  0 < f.protectionOrderIdentity ∧
  0 < f.respondentIdentity ∧
  f.identifiesCourtDistrict ∧
  f.identifiesCourtSittingPlace ∧
  f.recordsApplicationNumber ∧
  f.complainantSurnameRecorded ∧
  f.complainantFullNamesRecorded ∧
  f.complainantIdOrDateOfBirthRecorded ∧
  f.complainantHomeOrTemporaryAddressRecorded ∧
  f.complainantHomeContactTelephoneRecorded ∧
  f.complainantWorkAddressRecorded ∧
  f.complainantWorkTelephoneRecorded ∧
  f.complainantOccupationRecorded ∧
  f.protectionOrderDateRecorded ∧
  f.protectionOrderCourtRecorded ∧
  f.respondentNameRecorded ∧
  f.respondentSurnameRecorded ∧
  f.respondentFullNamesRecorded ∧
  f.respondentIdOrDateOfBirthRecorded ∧
  f.respondentHomeAddressRecorded ∧
  f.respondentHomeTelephoneRecorded ∧
  f.respondentWorkAddressRecorded ∧
  f.respondentWorkTelephoneRecorded ∧
  f.warrantRequiredForComplainantProtectionRecorded ∧
  (match f.existingWarrantDisposition with
   | .lost | .destroyed => f.lostOrDestroyedCircumstancesRecorded
   | .executedAndCancelled => True) ∧
  f.deponentSignatureRecorded ∧
  f.deponentDateRecorded ∧
  f.commissionerAskedWhetherContentsUnderstood ∧
  f.answerAboutUnderstandingRecorded ∧
  f.commissionerAskedWhetherOathObjectedTo ∧
  f.answerAboutOathObjectionRecorded ∧
  f.commissionerAskedWhetherOathBindingOnConscience ∧
  f.answerAboutConscienceRecorded ∧
  f.commissionerAcknowledgementRecorded ∧
  f.commissionerSignatureRecorded ∧
  f.deponentSignatureOrMarkPlacedInCommissionerPresence ∧
  f.swornOrAffirmedAtPlaceRecorded ∧
  f.swornOrAffirmedDateRecorded ∧
  f.commissionerFullNamesRecorded ∧
  f.commissionerDesignationRecorded ∧
  f.commissionerAppointmentAreaRecorded ∧
  f.commissionerBusinessAddressRecorded

/-- Regulation 26: Form 34 affidavit, further warrant, repository capture,
police delivery and electronic complainant notice. Unlike Regulation 25,
the express capture destination here is the integrated repository; no ICMS
capture condition is imported. -/
structure Regulation26FurtherWarrant where
  furtherWarrantAuthorisedAndIssuedByCourt : Prop
  affidavitCorrespondsSubstantiallyWithForm34 : Prop
  form34Content : Regulation26Form34Content
  affidavitStatesWarrantRequiredForComplainantProtection : Prop
  affidavitRecordsExistingWarrantDisposition : Prop
  affidavitSubmittedToClerk : Prop
  affidavitSubmittedByHand : Prop
  affidavitSubmittedElectronically : Prop
  existingWarrantDisposition : Regulation26ExistingWarrantDisposition
  affidavitSubmissionMode : Regulation26AffidavitSubmissionMode
  warrantUploadedAndCapturedOnRepositoryOnDayOfIssue : Prop
  warrantAndRelevantInformationUploadedAndCapturedOnRepositoryOnDayOfIssue : Prop
  certifiedCopyOfFurtherWarrantSentToChosenPoliceStation : Prop
  copyOfProtectionOrderSentToChosenPoliceStation : Prop
  protectionOrderCopyCertifiedIfHandDelivered : Prop
  policeSubmissionMode : Regulation26PoliceSubmissionMode
  complainantNotifiedElectronicallyOfSubmission : Prop
  notificationStatesCertifiedFurtherWarrantSubmitted : Prop
  notificationStatesProtectionOrderCopySubmitted : Prop
  notificationIdentifiesChosenPoliceStation : Prop
  complainantNotificationOnDayOfIssue : Prop

def Regulation26Compliant (w : Regulation26FurtherWarrant) : Prop :=
  w.furtherWarrantAuthorisedAndIssuedByCourt ∧
  w.affidavitCorrespondsSubstantiallyWithForm34 ∧
  Regulation26Form34ContentCompliant w.form34Content ∧
  w.form34Content.existingWarrantDisposition = w.existingWarrantDisposition ∧
  w.affidavitStatesWarrantRequiredForComplainantProtection ∧
  w.affidavitRecordsExistingWarrantDisposition ∧
  w.affidavitSubmittedToClerk ∧
  (match w.affidavitSubmissionMode with
   | .handDelivery =>
       w.affidavitSubmittedByHand ∧
       ¬ w.affidavitSubmittedElectronically
   | .electronic =>
       w.affidavitSubmittedElectronically ∧
       ¬ w.affidavitSubmittedByHand) ∧
  (match w.existingWarrantDisposition with
   | .executedAndCancelled | .lost | .destroyed => True) ∧
  w.warrantUploadedAndCapturedOnRepositoryOnDayOfIssue ∧
  w.warrantAndRelevantInformationUploadedAndCapturedOnRepositoryOnDayOfIssue ∧
  w.certifiedCopyOfFurtherWarrantSentToChosenPoliceStation ∧
  w.copyOfProtectionOrderSentToChosenPoliceStation ∧
  (w.policeSubmissionMode = .handDelivery →
    w.protectionOrderCopyCertifiedIfHandDelivered) ∧
  w.complainantNotifiedElectronicallyOfSubmission ∧
  w.notificationStatesCertifiedFurtherWarrantSubmitted ∧
  w.notificationStatesProtectionOrderCopySubmitted ∧
  w.notificationIdentifiesChosenPoliceStation ∧
  w.complainantNotificationOnDayOfIssue

structure Regulation26FurtherWarrantIdentityLink where
  caseIdentity : Nat
  caseIdentityInAffidavit : Nat
  courtIdentity : Nat
  courtIdentityInAffidavit : Nat
  courtIdentityInProtectionOrder : Nat
  caseIdentityInWarrant : Nat
  caseIdentityInRepository : Nat
  caseIdentityInPoliceBundle : Nat
  caseIdentityInNotification : Nat
  protectionOrderIdentity : Nat
  protectionOrderIdentityInWarrant : Nat
  protectionOrderIdentityInRepository : Nat
  protectionOrderIdentityInPoliceBundle : Nat
  existingWarrantIdentity : Nat
  existingWarrantIdentityInAffidavit : Nat
  furtherWarrantIdentity : Nat
  furtherWarrantIdentityInRepository : Nat
  furtherWarrantIdentityInRelevantInfo : Nat
  furtherWarrantIdentityInPoliceBundle : Nat
  furtherWarrantIdentityInNotification : Nat
  complainantIdentity : Nat
  complainantIdentityInAffidavit : Nat
  respondentIdentity : Nat
  respondentIdentityInAffidavit : Nat
  respondentIdentityInProtectionOrder : Nat
  complainantIdentityInOrder : Nat
  complainantIdentityInNotification : Nat
  chosenPoliceStationIdentity : Nat
  chosenPoliceStationIdentityInSubmission : Nat
  issueDay : Nat
  warrantRepositoryCaptureDay : Nat
  relevantInfoCaptureDay : Nat
  policeSubmissionDay : Nat
  complainantNotificationDay : Nat

structure Regulation26FurtherWarrantJoin where
  warrant : Regulation26FurtherWarrant
  identityLink : Regulation26FurtherWarrantIdentityLink

def Regulation26FurtherWarrantIdentityLinked
    (j : Regulation26FurtherWarrantJoin) : Prop :=
  let l := j.identityLink
  0 < l.caseIdentity ∧
  0 < l.courtIdentity ∧
  l.courtIdentity = l.courtIdentityInAffidavit ∧
  l.courtIdentity = l.courtIdentityInProtectionOrder ∧
  0 < l.protectionOrderIdentity ∧
  0 < l.existingWarrantIdentity ∧
  0 < l.furtherWarrantIdentity ∧
  0 < l.complainantIdentity ∧
  0 < l.chosenPoliceStationIdentity ∧
  0 < l.issueDay ∧
  l.caseIdentity = l.caseIdentityInAffidavit ∧
  l.caseIdentity = l.caseIdentityInWarrant ∧
  l.caseIdentity = l.caseIdentityInRepository ∧
  l.caseIdentity = l.caseIdentityInPoliceBundle ∧
  l.caseIdentity = l.caseIdentityInNotification ∧
  l.protectionOrderIdentity = l.protectionOrderIdentityInWarrant ∧
  l.protectionOrderIdentity = l.protectionOrderIdentityInRepository ∧
  l.protectionOrderIdentity = l.protectionOrderIdentityInPoliceBundle ∧
  l.existingWarrantIdentity = l.existingWarrantIdentityInAffidavit ∧
  l.furtherWarrantIdentity = l.furtherWarrantIdentityInRepository ∧
  l.furtherWarrantIdentity = l.furtherWarrantIdentityInRelevantInfo ∧
  l.furtherWarrantIdentity = l.furtherWarrantIdentityInPoliceBundle ∧
  l.furtherWarrantIdentity = l.furtherWarrantIdentityInNotification ∧
  l.respondentIdentity > 0 ∧
  l.respondentIdentity = l.respondentIdentityInAffidavit ∧
  l.respondentIdentity = l.respondentIdentityInProtectionOrder ∧
  l.complainantIdentity = l.complainantIdentityInAffidavit ∧
  l.complainantIdentity = l.complainantIdentityInOrder ∧
  l.complainantIdentity = l.complainantIdentityInNotification ∧
  j.warrant.form34Content.caseIdentity = l.caseIdentity ∧
  j.warrant.form34Content.courtIdentity = l.courtIdentity ∧
  j.warrant.form34Content.complainantIdentity = l.complainantIdentity ∧
  j.warrant.form34Content.protectionOrderIdentity = l.protectionOrderIdentity ∧
  j.warrant.form34Content.respondentIdentity = l.respondentIdentity ∧
  l.chosenPoliceStationIdentity = l.chosenPoliceStationIdentityInSubmission ∧
  l.issueDay = l.warrantRepositoryCaptureDay ∧
  l.issueDay = l.relevantInfoCaptureDay ∧
  l.issueDay = l.policeSubmissionDay ∧
  l.issueDay = l.complainantNotificationDay

def Regulation26FurtherWarrantJoinCompliant
    (j : Regulation26FurtherWarrantJoin) : Prop :=
  Regulation26Compliant j.warrant ∧
  Regulation26FurtherWarrantIdentityLinked j

/-- Source evidence for Regulation 26's Form 34 affidavit, further
warrant, repository capture, chosen-station submission and electronic
complainant notification. This packet deliberately has no ICMS field:
Regulation 26's capture destination is the integrated repository. -/
structure Regulation26FurtherWarrantSourceEvidence where
  affidavitSubmissionModeInClerkRecord : Regulation26AffidavitSubmissionMode
  affidavitDocumentIdentity : Nat
  affidavitDocumentIdentityInClerkRecord : Nat
  affidavitArtifactIdentity : Nat
  affidavitArtifactIdentityInClerkRecord : Nat
  existingWarrantIdentity : Nat
  existingWarrantIdentityInAffidavit : Nat
  furtherWarrantDocumentIdentity : Nat
  furtherWarrantDocumentIdentityInCourtRecord : Nat
  furtherWarrantArtifactIdentity : Nat
  furtherWarrantArtifactIdentityInCourtRecord : Nat
  furtherWarrantArtifactIdentityInPoliceBundle : Nat
  protectionOrderDocumentIdentity : Nat
  protectionOrderDocumentIdentityInCourtRecord : Nat
  protectionOrderDocumentIdentityInPoliceBundle : Nat
  protectionOrderArtifactIdentity : Nat
  protectionOrderArtifactIdentityInCourtRecord : Nat
  protectionOrderArtifactIdentityInPoliceBundle : Nat
  furtherWarrantIdentity : Nat
  furtherWarrantIdentityInRepository : Nat
  furtherWarrantIdentityInRelevantInformation : Nat
  furtherWarrantIdentityInPoliceBundle : Nat
  furtherWarrantIdentityInNotification : Nat
  protectionOrderIdentity : Nat
  protectionOrderIdentityInWarrant : Nat
  protectionOrderIdentityInRepository : Nat
  protectionOrderIdentityInPoliceBundle : Nat
  caseIdentity : Nat
  caseIdentityInAffidavit : Nat
  courtIdentity : Nat
  courtIdentityInAffidavit : Nat
  courtIdentityInProtectionOrder : Nat
  caseIdentityInWarrant : Nat
  caseIdentityInRepository : Nat
  caseIdentityInPoliceBundle : Nat
  caseIdentityInNotification : Nat
  complainantIdentity : Nat
  complainantIdentityInAffidavit : Nat
  respondentIdentity : Nat
  respondentIdentityInAffidavit : Nat
  respondentIdentityInProtectionOrder : Nat
  complainantIdentityInOrder : Nat
  complainantIdentityInNotification : Nat
  chosenPoliceStationIdentity : Nat
  chosenPoliceStationIdentityInSubmission : Nat
  repositoryCaptureRecordIdentity : Nat
  relevantInformationCaptureRecordIdentity : Nat
  policeSubmissionRecordIdentity : Nat
  complainantNotificationRecordIdentity : Nat
  repositoryCaptureArtifactIdentity : Nat
  repositoryCaptureArtifactIdentityInRecord : Nat
  relevantInformationCaptureArtifactIdentity : Nat
  relevantInformationCaptureArtifactIdentityInRecord : Nat
  policeSubmissionArtifactIdentity : Nat
  policeSubmissionArtifactIdentityInRecord : Nat
  complainantNotificationArtifactIdentity : Nat
  complainantNotificationArtifactIdentityInRecord : Nat
  issueDay : Nat
  repositoryCaptureDay : Nat
  relevantInformationCaptureDay : Nat
  policeSubmissionDay : Nat
  complainantNotificationDay : Nat
  affidavitSourceOriginRecorded : Prop
  affidavitAuthenticityAssessmentRecorded : Prop
  protectionOrderSourceOriginRecorded : Prop
  protectionOrderAuthenticityAssessmentRecorded : Prop
  warrantSourceOriginRecorded : Prop
  warrantAuthenticityAssessmentRecorded : Prop
  repositoryCaptureSourceOriginRecorded : Prop
  relevantInformationCaptureSourceOriginRecorded : Prop
  policeSubmissionSourceOriginRecorded : Prop
  complainantNotificationSourceOriginRecorded : Prop
  affidavitArtifactMatchesClerkRecord : Prop
  protectionOrderArtifactMatchesCourtRecord : Prop
  protectionOrderArtifactMatchesPoliceBundle : Prop
  furtherWarrantArtifactMatchesPoliceBundle : Prop
  warrantArtifactMatchesCourtRecord : Prop
  repositoryCaptureMatchesWarrant : Prop
  relevantInformationMatchesWarrant : Prop
  policeSubmissionMatchesWarrant : Prop
  complainantNotificationMatchesSubmission : Prop

def Regulation26FurtherWarrantSourceEvidenceLinked
    (join : Regulation26FurtherWarrantJoin)
    (source : Regulation26FurtherWarrantSourceEvidence) : Prop :=
  Regulation26FurtherWarrantJoinCompliant join ∧
  source.affidavitSubmissionModeInClerkRecord =
    join.warrant.affidavitSubmissionMode ∧
  0 < source.affidavitDocumentIdentity ∧
  source.affidavitDocumentIdentity =
    source.affidavitDocumentIdentityInClerkRecord ∧
  0 < source.affidavitArtifactIdentity ∧
  source.affidavitArtifactIdentity =
    source.affidavitArtifactIdentityInClerkRecord ∧
  0 < source.existingWarrantIdentity ∧
  source.existingWarrantIdentity =
    join.identityLink.existingWarrantIdentity ∧
  source.existingWarrantIdentity =
    source.existingWarrantIdentityInAffidavit ∧
  0 < source.furtherWarrantDocumentIdentity ∧
  source.furtherWarrantDocumentIdentity =
    source.furtherWarrantDocumentIdentityInCourtRecord ∧
  0 < source.furtherWarrantArtifactIdentity ∧
  source.furtherWarrantArtifactIdentity =
    source.furtherWarrantArtifactIdentityInCourtRecord ∧
  source.furtherWarrantArtifactIdentity =
    source.furtherWarrantArtifactIdentityInPoliceBundle ∧
  0 < source.protectionOrderDocumentIdentity ∧
  source.protectionOrderDocumentIdentity =
    source.protectionOrderDocumentIdentityInCourtRecord ∧
  source.protectionOrderDocumentIdentity =
    source.protectionOrderDocumentIdentityInPoliceBundle ∧
  0 < source.protectionOrderArtifactIdentity ∧
  source.protectionOrderArtifactIdentity =
    source.protectionOrderArtifactIdentityInCourtRecord ∧
  source.protectionOrderArtifactIdentity =
    source.protectionOrderArtifactIdentityInPoliceBundle ∧
  0 < source.furtherWarrantIdentity ∧
  source.furtherWarrantIdentity =
    join.identityLink.furtherWarrantIdentity ∧
  source.furtherWarrantIdentity =
    source.furtherWarrantIdentityInRepository ∧
  source.furtherWarrantIdentity =
    source.furtherWarrantIdentityInRelevantInformation ∧
  source.furtherWarrantIdentity =
    source.furtherWarrantIdentityInPoliceBundle ∧
  source.furtherWarrantIdentity =
    source.furtherWarrantIdentityInNotification ∧
  0 < source.protectionOrderIdentity ∧
  source.protectionOrderIdentity =
    join.identityLink.protectionOrderIdentity ∧
  source.protectionOrderIdentity =
    source.protectionOrderIdentityInWarrant ∧
  source.protectionOrderIdentity =
    source.protectionOrderIdentityInRepository ∧
  source.protectionOrderIdentity =
    source.protectionOrderIdentityInPoliceBundle ∧
  0 < source.courtIdentity ∧
  source.courtIdentity = join.identityLink.courtIdentity ∧
  source.courtIdentity = source.courtIdentityInAffidavit ∧
  source.courtIdentity = source.courtIdentityInProtectionOrder ∧
  0 < source.caseIdentity ∧
  source.caseIdentity = join.identityLink.caseIdentity ∧
  source.caseIdentity = source.caseIdentityInAffidavit ∧
  source.caseIdentity = source.caseIdentityInWarrant ∧
  source.caseIdentity = source.caseIdentityInRepository ∧
  source.caseIdentity = source.caseIdentityInPoliceBundle ∧
  source.caseIdentity = source.caseIdentityInNotification ∧
  0 < source.respondentIdentity ∧
  source.respondentIdentity = join.identityLink.respondentIdentity ∧
  source.respondentIdentity = source.respondentIdentityInAffidavit ∧
  source.respondentIdentity = source.respondentIdentityInProtectionOrder ∧
  0 < source.complainantIdentity ∧
  source.complainantIdentity = join.identityLink.complainantIdentity ∧
  source.complainantIdentity = source.complainantIdentityInAffidavit ∧
  source.complainantIdentity = source.complainantIdentityInOrder ∧
  source.complainantIdentity = source.complainantIdentityInNotification ∧
  0 < source.chosenPoliceStationIdentity ∧
  source.chosenPoliceStationIdentity =
    join.identityLink.chosenPoliceStationIdentity ∧
  source.chosenPoliceStationIdentity =
    source.chosenPoliceStationIdentityInSubmission ∧
  0 < source.repositoryCaptureRecordIdentity ∧
  0 < source.relevantInformationCaptureRecordIdentity ∧
  0 < source.policeSubmissionRecordIdentity ∧
  0 < source.complainantNotificationRecordIdentity ∧
  source.repositoryCaptureRecordIdentity ≠ source.relevantInformationCaptureRecordIdentity ∧
  source.repositoryCaptureRecordIdentity ≠ source.policeSubmissionRecordIdentity ∧
  source.repositoryCaptureRecordIdentity ≠ source.complainantNotificationRecordIdentity ∧
  source.relevantInformationCaptureRecordIdentity ≠ source.policeSubmissionRecordIdentity ∧
  source.relevantInformationCaptureRecordIdentity ≠ source.complainantNotificationRecordIdentity ∧
  source.policeSubmissionRecordIdentity ≠ source.complainantNotificationRecordIdentity ∧
  0 < source.repositoryCaptureArtifactIdentity ∧
  source.repositoryCaptureArtifactIdentity =
    source.repositoryCaptureArtifactIdentityInRecord ∧
  0 < source.relevantInformationCaptureArtifactIdentity ∧
  source.relevantInformationCaptureArtifactIdentity =
    source.relevantInformationCaptureArtifactIdentityInRecord ∧
  0 < source.policeSubmissionArtifactIdentity ∧
  source.policeSubmissionArtifactIdentity =
    source.policeSubmissionArtifactIdentityInRecord ∧
  0 < source.complainantNotificationArtifactIdentity ∧
  source.complainantNotificationArtifactIdentity =
    source.complainantNotificationArtifactIdentityInRecord ∧
  0 < source.issueDay ∧
  source.issueDay = join.identityLink.issueDay ∧
  source.issueDay = source.repositoryCaptureDay ∧
  source.issueDay = source.relevantInformationCaptureDay ∧
  source.issueDay = source.policeSubmissionDay ∧
  source.issueDay = source.complainantNotificationDay ∧
  source.affidavitSourceOriginRecorded ∧
  source.affidavitAuthenticityAssessmentRecorded ∧
  source.protectionOrderSourceOriginRecorded ∧
  source.protectionOrderAuthenticityAssessmentRecorded ∧
  source.warrantSourceOriginRecorded ∧
  source.warrantAuthenticityAssessmentRecorded ∧
  source.repositoryCaptureSourceOriginRecorded ∧
  source.relevantInformationCaptureSourceOriginRecorded ∧
  source.policeSubmissionSourceOriginRecorded ∧
  source.complainantNotificationSourceOriginRecorded ∧
  source.affidavitArtifactMatchesClerkRecord ∧
  source.protectionOrderArtifactMatchesCourtRecord ∧
  source.protectionOrderArtifactMatchesPoliceBundle ∧
  source.furtherWarrantArtifactMatchesPoliceBundle ∧
  source.warrantArtifactMatchesCourtRecord ∧
  source.repositoryCaptureMatchesWarrant ∧
  source.relevantInformationMatchesWarrant ∧
  source.policeSubmissionMatchesWarrant ∧
  source.complainantNotificationMatchesSubmission

inductive Regulation27DocumentBundleMode
  | paper
  | electronic
  deriving DecidableEq, Repr

/- Regulation 27(1)–(3): Form 35, precise breach particulars and the
complainant's police-report bundle. The affidavit itself is handed to police;
the order/warrant pair may be paper or electronic. -/
/-- Typed Form 35 Part A and Part B content. Identity keys connect
the named parties, protection order, breached term, breach event and
destination police station to the police-report packet. -/
structure Regulation27Form35Content where
  complainantIdentity : Nat
  deponentIdentity : Nat
  respondentIdentity : Nat
  protectionOrderIdentity : Nat
  breachedTermIdentity : Nat
  breachEventIdentity : Nat
  policeStationIdentity : Nat
  complainantSurnameRecorded : Prop
  complainantFullNamesRecorded : Prop
  complainantIdOrDateOfBirthRecorded : Prop
  complainantHomeOrTemporaryAddressRecorded : Prop
  complainantHomeContactTelephoneRecorded : Prop
  complainantWorkAddressRecorded : Prop
  complainantWorkTelephoneRecorded : Prop
  complainantOccupationRecorded : Prop
  protectionOrderDateAndCourtRecorded : Prop
  respondentNameRecorded : Prop
  respondentSurnameRecorded : Prop
  respondentFullNamesRecorded : Prop
  respondentIdOrDateOfBirthRecorded : Prop
  respondentHomeAddressRecorded : Prop
  respondentHomeTelephoneRecorded : Prop
  respondentWorkAddressRecorded : Prop
  respondentWorkTelephoneRecorded : Prop
  breachDatesRecorded : Prop
  breachPlacesRecorded : Prop
  statesRespondentContravenedProtectionOrder : Prop
  breachedTermIdentified : Prop
  fullMannerOrExtentDetailsRecorded : Prop
  deponentSignatureRecorded : Prop
  deponentDateRecorded : Prop
  commissionerAskedWhetherContentsUnderstood : Prop
  answerAboutUnderstandingRecorded : Prop
  commissionerAskedWhetherOathObjectedTo : Prop
  answerAboutOathObjectionRecorded : Prop
  commissionerAskedWhetherOathBindingOnConscience : Prop
  answerAboutConscienceRecorded : Prop
  commissionerAcknowledgementRecorded : Prop
  commissionerSignatureRecorded : Prop
  deponentSignatureOrMarkPlacedInCommissionerPresence : Prop
  swornOrAffirmedAtPlaceRecorded : Prop
  swornOrAffirmedDateRecorded : Prop
  commissionerFullNamesRecorded : Prop
  commissionerDesignationRecorded : Prop
  commissionerAppointmentAreaRecorded : Prop
  commissionerBusinessAddressRecorded : Prop

def Regulation27Form35ContentCompliant
    (f : Regulation27Form35Content) : Prop :=
  0 < f.complainantIdentity ∧
  0 < f.deponentIdentity ∧
  f.deponentIdentity = f.complainantIdentity ∧
  0 < f.respondentIdentity ∧
  0 < f.protectionOrderIdentity ∧
  0 < f.breachedTermIdentity ∧
  0 < f.breachEventIdentity ∧
  0 < f.policeStationIdentity ∧
  f.complainantSurnameRecorded ∧
  f.complainantFullNamesRecorded ∧
  f.complainantIdOrDateOfBirthRecorded ∧
  f.complainantHomeOrTemporaryAddressRecorded ∧
  f.complainantHomeContactTelephoneRecorded ∧
  f.complainantWorkAddressRecorded ∧
  f.complainantWorkTelephoneRecorded ∧
  f.complainantOccupationRecorded ∧
  f.protectionOrderDateAndCourtRecorded ∧
  f.respondentNameRecorded ∧
  f.respondentSurnameRecorded ∧
  f.respondentFullNamesRecorded ∧
  f.respondentIdOrDateOfBirthRecorded ∧
  f.respondentHomeAddressRecorded ∧
  f.respondentHomeTelephoneRecorded ∧
  f.respondentWorkAddressRecorded ∧
  f.respondentWorkTelephoneRecorded ∧
  f.breachDatesRecorded ∧
  f.breachPlacesRecorded ∧
  f.statesRespondentContravenedProtectionOrder ∧
  f.breachedTermIdentified ∧
  f.fullMannerOrExtentDetailsRecorded ∧
  f.deponentSignatureRecorded ∧
  f.deponentDateRecorded ∧
  f.commissionerAskedWhetherContentsUnderstood ∧
  f.answerAboutUnderstandingRecorded ∧
  f.commissionerAskedWhetherOathObjectedTo ∧
  f.answerAboutOathObjectionRecorded ∧
  f.commissionerAskedWhetherOathBindingOnConscience ∧
  f.answerAboutConscienceRecorded ∧
  f.commissionerAcknowledgementRecorded ∧
  f.commissionerSignatureRecorded ∧
  f.deponentSignatureOrMarkPlacedInCommissionerPresence ∧
  f.swornOrAffirmedAtPlaceRecorded ∧
  f.swornOrAffirmedDateRecorded ∧
  f.commissionerFullNamesRecorded ∧
  f.commissionerDesignationRecorded ∧
  f.commissionerAppointmentAreaRecorded ∧
  f.commissionerBusinessAddressRecorded

/-- Regulation 27(1)–(3): Form 35, precise breach particulars and the
complainant's police-report bundle. The affidavit itself is handed to police;
the order/warrant pair may be paper or electronic. -/
structure Regulation27BreachAffidavit where
  form35Content : Regulation27Form35Content
  affidavitCorrespondsSubstantiallyWithForm35 : Prop
  /-- Form 35 Part A is completed by the complainant. -/
  affidavitMadeByComplainant : Prop
  /-- Form 35 Part 1: complainant particulars. -/
  identifiesComplainantParticulars : Prop
  /-- Form 35 Part 2: protection-order date and issuing court. -/
  identifiesProtectionOrderDateAndCourt : Prop
  /-- Form 35 Part 3: respondent particulars. -/
  identifiesRespondentParticulars : Prop
  /-- Form 35 Part 4: date(s) and place(s) of the alleged breach. -/
  recordsBreachDates : Prop
  recordsBreachPlaces : Prop
  identifiesContravenedProhibitionConditionObligationOrOrder : Prop
  statesMannerOrExtentOfContravention : Prop
  /-- Form 35 asks for reasons only if any exist; absence is not a defect. -/
  reasonsForBelievingHarmMayBeSufferedExist : Prop
  reasonsRecordedWhenProvided : Prop
  attachesProtectionOrderCopyIndicatingTerms : Prop
  attachesOriginalWarrantToAffidavit : Prop
  identifiesPoliceStationToWhichDocumentsWereForwarded : Prop
  deponentSignatureAndDateRecorded : Prop
  oathOrAffirmationCertificationComplete : Prop
  affidavitHandedToPolice : Prop
  orderAndWarrantSubmittedWithAffidavit : Prop
  documentBundleMode : Regulation27DocumentBundleMode
  certifiedCopyOfProtectionOrderSubmitted : Prop
  originalWarrantSubmitted : Prop
  electronicCopiesNeedNotBeCertified : Prop

def Regulation27Compliant (b : Regulation27BreachAffidavit) : Prop :=
  Regulation27Form35ContentCompliant b.form35Content ∧
  b.affidavitCorrespondsSubstantiallyWithForm35 ∧
  b.affidavitMadeByComplainant ∧
  b.identifiesComplainantParticulars ∧
  b.identifiesProtectionOrderDateAndCourt ∧
  b.identifiesRespondentParticulars ∧
  b.recordsBreachDates ∧
  b.recordsBreachPlaces ∧
  b.identifiesContravenedProhibitionConditionObligationOrOrder ∧
  b.statesMannerOrExtentOfContravention ∧
  (b.reasonsForBelievingHarmMayBeSufferedExist →
    b.reasonsRecordedWhenProvided) ∧
  b.attachesProtectionOrderCopyIndicatingTerms ∧
  b.attachesOriginalWarrantToAffidavit ∧
  b.identifiesPoliceStationToWhichDocumentsWereForwarded ∧
  b.deponentSignatureAndDateRecorded ∧
  b.oathOrAffirmationCertificationComplete ∧
  b.affidavitHandedToPolice ∧
  b.orderAndWarrantSubmittedWithAffidavit ∧
  (match b.documentBundleMode with
   | .paper =>
       b.certifiedCopyOfProtectionOrderSubmitted ∧
       b.originalWarrantSubmitted
   | .electronic => b.electronicCopiesNeedNotBeCertified)

structure Regulation27BreachIdentityLink where
  caseIdentity : Nat
  caseIdentityInAffidavit : Nat
  caseIdentityInPoliceReport : Nat
  protectionOrderIdentity : Nat
  protectionOrderIdentityInAffidavit : Nat
  protectionOrderIdentityInBundle : Nat
  warrantIdentity : Nat
  warrantIdentityInWarrantRecord : Nat
  warrantIdentityInPoliceBundle : Nat
  complainantIdentity : Nat
  complainantIdentityInAffidavit : Nat
  complainantIdentityInPoliceReport : Nat
  affidavitDeponentIdentity : Nat
  affidavitDeponentIdentityInForm35 : Nat
  affidavitDeponentIdentityInPoliceReceipt : Nat
  respondentIdentity : Nat
  respondentIdentityInAffidavit : Nat
  respondentIdentityInProtectionOrder : Nat
  breachedTermIdentity : Nat
  breachedTermIdentityInAffidavit : Nat
  breachedTermIdentityInProtectionOrder : Nat
  breachEventIdentity : Nat
  breachEventIdentityInAffidavit : Nat
  breachEventIdentityInPoliceReport : Nat
  policeStationIdentity : Nat
  policeStationIdentityInReceipt : Nat

structure Regulation27BreachReportJoin where
  affidavit : Regulation27BreachAffidavit
  identityLink : Regulation27BreachIdentityLink

def Regulation27BreachIdentityLinked (j : Regulation27BreachReportJoin) : Prop :=
  let l := j.identityLink
  0 < l.caseIdentity ∧
  0 < l.protectionOrderIdentity ∧
  0 < l.warrantIdentity ∧
  0 < l.complainantIdentity ∧
  0 < l.affidavitDeponentIdentity ∧
  0 < l.respondentIdentity ∧
  0 < l.breachedTermIdentity ∧
  0 < l.breachEventIdentity ∧
  0 < l.policeStationIdentity ∧
  j.affidavit.form35Content.complainantIdentity = l.complainantIdentity ∧
  j.affidavit.form35Content.deponentIdentity = l.affidavitDeponentIdentity ∧
  j.affidavit.form35Content.respondentIdentity = l.respondentIdentity ∧
  j.affidavit.form35Content.protectionOrderIdentity = l.protectionOrderIdentity ∧
  j.affidavit.form35Content.breachedTermIdentity = l.breachedTermIdentity ∧
  j.affidavit.form35Content.breachEventIdentity = l.breachEventIdentity ∧
  j.affidavit.form35Content.policeStationIdentity = l.policeStationIdentity ∧
  l.caseIdentity = l.caseIdentityInAffidavit ∧
  l.caseIdentity = l.caseIdentityInPoliceReport ∧
  l.protectionOrderIdentity = l.protectionOrderIdentityInAffidavit ∧
  l.protectionOrderIdentity = l.protectionOrderIdentityInBundle ∧
  l.warrantIdentity = l.warrantIdentityInWarrantRecord ∧
  l.warrantIdentity = l.warrantIdentityInPoliceBundle ∧
  l.complainantIdentity = l.complainantIdentityInAffidavit ∧
  l.complainantIdentity = l.complainantIdentityInPoliceReport ∧
  l.affidavitDeponentIdentity = l.complainantIdentity ∧
  l.affidavitDeponentIdentity = l.affidavitDeponentIdentityInForm35 ∧
  l.affidavitDeponentIdentity = l.affidavitDeponentIdentityInPoliceReceipt ∧
  l.respondentIdentity = l.respondentIdentityInAffidavit ∧
  l.respondentIdentity = l.respondentIdentityInProtectionOrder ∧
  l.breachedTermIdentity = l.breachedTermIdentityInAffidavit ∧
  l.breachedTermIdentity = l.breachedTermIdentityInProtectionOrder ∧
  l.breachEventIdentity = l.breachEventIdentityInAffidavit ∧
  l.breachEventIdentity = l.breachEventIdentityInPoliceReport ∧
  l.policeStationIdentity = l.policeStationIdentityInReceipt

def Regulation27BreachReportJoinCompliant
    (j : Regulation27BreachReportJoin) : Prop :=
  Regulation27Compliant j.affidavit ∧
  Regulation27BreachIdentityLinked j



/-- Documentary provenance for Regulation 27's Form 35 breach affidavit
and the order/warrant bundle handed to police. The bundle-mode branch
preserves the paper certified-copy/original-warrant requirement and the
electronic-copy alternative already expressed by Regulation27Compliant. -/
structure Regulation27BreachSourceEvidence where
  affidavitDocumentIdentity : Nat
  affidavitDocumentIdentityInPoliceReceipt : Nat
  affidavitArtifactIdentity : Nat
  affidavitArtifactIdentityInPoliceReceipt : Nat
  protectionOrderDocumentIdentity : Nat
  protectionOrderDocumentIdentityInPoliceBundle : Nat
  protectionOrderArtifactIdentity : Nat
  protectionOrderArtifactIdentityInPoliceBundle : Nat
  warrantDocumentIdentity : Nat
  warrantDocumentIdentityInWarrantRecord : Nat
  warrantArtifactIdentity : Nat
  warrantArtifactIdentityInPoliceBundle : Nat
  policeReceiptDocumentIdentity : Nat
  policeReceiptDocumentIdentityInRecord : Nat
  policeReceiptRecordIdentity : Nat
  policeReceiptArtifactIdentity : Nat
  policeReceiptArtifactIdentityInRecord : Nat
  caseIdentity : Nat
  caseIdentityInAffidavit : Nat
  caseIdentityInPoliceReport : Nat
  protectionOrderIdentity : Nat
  protectionOrderIdentityInAffidavit : Nat
  protectionOrderIdentityInBundle : Nat
  warrantIdentity : Nat
  warrantIdentityInWarrantRecord : Nat
  warrantIdentityInPoliceBundle : Nat
  complainantIdentity : Nat
  complainantIdentityInAffidavit : Nat
  complainantIdentityInPoliceReport : Nat
  deponentIdentity : Nat
  deponentIdentityInForm35 : Nat
  deponentIdentityInPoliceReceipt : Nat
  respondentIdentity : Nat
  respondentIdentityInAffidavit : Nat
  respondentIdentityInProtectionOrder : Nat
  breachedTermIdentity : Nat
  breachedTermIdentityInAffidavit : Nat
  breachedTermIdentityInProtectionOrder : Nat
  breachEventIdentity : Nat
  breachEventIdentityInAffidavit : Nat
  breachEventIdentityInPoliceReport : Nat
  policeStationIdentity : Nat
  policeStationIdentityInReceipt : Nat
  affidavitSourceOriginRecorded : Prop
  affidavitAuthenticityAssessmentRecorded : Prop
  protectionOrderSourceOriginRecorded : Prop
  protectionOrderAuthenticityAssessmentRecorded : Prop
  warrantSourceOriginRecorded : Prop
  warrantAuthenticityAssessmentRecorded : Prop
  policeReceiptSourceOriginRecorded : Prop
  policeReceiptAuthenticityAssessmentRecorded : Prop
  policeReceiptArtifactMatchesRecord : Prop
  affidavitArtifactMatchesPoliceReceipt : Prop
  protectionOrderArtifactMatchesBundle : Prop
  warrantArtifactMatchesRecordAndBundle : Prop

def Regulation27BreachSourceEvidenceLinked
    (join : Regulation27BreachReportJoin)
    (source : Regulation27BreachSourceEvidence) : Prop :=
  Regulation27BreachReportJoinCompliant join ∧
  0 < source.affidavitDocumentIdentity ∧
  source.affidavitDocumentIdentity = source.affidavitDocumentIdentityInPoliceReceipt ∧
  0 < source.affidavitArtifactIdentity ∧
  source.affidavitArtifactIdentity = source.affidavitArtifactIdentityInPoliceReceipt ∧
  0 < source.protectionOrderDocumentIdentity ∧
  source.protectionOrderDocumentIdentity = source.protectionOrderDocumentIdentityInPoliceBundle ∧
  0 < source.protectionOrderArtifactIdentity ∧
  source.protectionOrderArtifactIdentity = source.protectionOrderArtifactIdentityInPoliceBundle ∧
  0 < source.warrantDocumentIdentity ∧
  source.warrantDocumentIdentity = source.warrantDocumentIdentityInWarrantRecord ∧
  0 < source.warrantArtifactIdentity ∧
  source.warrantArtifactIdentity = source.warrantArtifactIdentityInPoliceBundle ∧
  0 < source.policeReceiptDocumentIdentity ∧
  source.policeReceiptDocumentIdentity =
    source.policeReceiptDocumentIdentityInRecord ∧
  0 < source.policeReceiptRecordIdentity ∧
  0 < source.policeReceiptArtifactIdentity ∧
  source.policeReceiptArtifactIdentity =
    source.policeReceiptArtifactIdentityInRecord ∧
  source.affidavitDocumentIdentity ≠ source.protectionOrderDocumentIdentity ∧
  source.affidavitDocumentIdentity ≠ source.warrantDocumentIdentity ∧
  source.affidavitDocumentIdentity ≠ source.policeReceiptDocumentIdentity ∧
  source.protectionOrderDocumentIdentity ≠ source.warrantDocumentIdentity ∧
  source.protectionOrderDocumentIdentity ≠ source.policeReceiptDocumentIdentity ∧
  source.warrantDocumentIdentity ≠ source.policeReceiptDocumentIdentity ∧
  0 < source.caseIdentity ∧
  source.caseIdentity = join.identityLink.caseIdentity ∧
  source.caseIdentity = source.caseIdentityInAffidavit ∧
  source.caseIdentity = source.caseIdentityInPoliceReport ∧
  0 < source.protectionOrderIdentity ∧
  source.protectionOrderIdentity = join.identityLink.protectionOrderIdentity ∧
  source.protectionOrderIdentity = source.protectionOrderIdentityInAffidavit ∧
  source.protectionOrderIdentity = source.protectionOrderIdentityInBundle ∧
  0 < source.warrantIdentity ∧
  source.warrantIdentity = join.identityLink.warrantIdentity ∧
  source.warrantIdentity = source.warrantIdentityInWarrantRecord ∧
  source.warrantIdentity = source.warrantIdentityInPoliceBundle ∧
  0 < source.complainantIdentity ∧
  source.complainantIdentity = join.identityLink.complainantIdentity ∧
  source.complainantIdentity = source.complainantIdentityInAffidavit ∧
  source.complainantIdentity = source.complainantIdentityInPoliceReport ∧
  0 < source.deponentIdentity ∧
  source.deponentIdentity = join.identityLink.affidavitDeponentIdentity ∧
  source.deponentIdentity = source.complainantIdentity ∧
  source.deponentIdentity = source.deponentIdentityInForm35 ∧
  source.deponentIdentity = source.deponentIdentityInPoliceReceipt ∧
  0 < source.respondentIdentity ∧
  source.respondentIdentity = join.identityLink.respondentIdentity ∧
  source.respondentIdentity = source.respondentIdentityInAffidavit ∧
  source.respondentIdentity = source.respondentIdentityInProtectionOrder ∧
  0 < source.breachedTermIdentity ∧
  source.breachedTermIdentity = join.identityLink.breachedTermIdentity ∧
  source.breachedTermIdentity = source.breachedTermIdentityInAffidavit ∧
  source.breachedTermIdentity = source.breachedTermIdentityInProtectionOrder ∧
  0 < source.breachEventIdentity ∧
  source.breachEventIdentity = join.identityLink.breachEventIdentity ∧
  source.breachEventIdentity = source.breachEventIdentityInAffidavit ∧
  source.breachEventIdentity = source.breachEventIdentityInPoliceReport ∧
  0 < source.policeStationIdentity ∧
  source.policeStationIdentity = join.identityLink.policeStationIdentity ∧
  source.policeStationIdentity = source.policeStationIdentityInReceipt ∧
  source.affidavitSourceOriginRecorded ∧
  source.affidavitAuthenticityAssessmentRecorded ∧
  source.protectionOrderSourceOriginRecorded ∧
  source.protectionOrderAuthenticityAssessmentRecorded ∧
  source.warrantSourceOriginRecorded ∧
  source.warrantAuthenticityAssessmentRecorded ∧
  source.policeReceiptSourceOriginRecorded ∧
  source.policeReceiptAuthenticityAssessmentRecorded ∧
  source.policeReceiptArtifactMatchesRecord ∧
  source.affidavitArtifactMatchesPoliceReceipt ∧
  source.protectionOrderArtifactMatchesBundle ∧
  source.warrantArtifactMatchesRecordAndBundle ∧
  (match join.affidavit.documentBundleMode with
   | .paper =>
       join.affidavit.certifiedCopyOfProtectionOrderSubmitted ∧
       join.affidavit.originalWarrantSubmitted
   | .electronic =>
       join.affidavit.electronicCopiesNeedNotBeCertified)

inductive Regulation28DocumentDeliveryMode
  | hand
  | electronic
  deriving DecidableEq, Repr

/-- Form 36 facts that must be present in the notice: court/case,
respondent particulars, personal attendance, hearing date/time, and the
section 17(1)(a) charge particulars. -/
structure Regulation28Form36Content where
  caseIdentity : Nat
  respondentIdentity : Nat
  /-- Calendar day of the hearing stated in Form 36; time/place remain
  represented by the prescribed-form completeness proposition. -/
  hearingDay : Nat
  identifiesCourtAndCase : Prop
  identifiesRespondent : Prop
  identifiesRespondentHomeAddress : Prop
  identifiesRespondentSex : Prop
  identifiesRespondentOccupationOrStatus : Prop
  identifiesRespondentIdOrDateOfBirth : Prop
  specifiesPersonalAppearance : Prop
  specifiesHearingPlaceDateAndTime : Prop
  identifiesSection17_1_aCharge : Prop
  statesDatePlaceAndDistrictOfAllegedContravention : Prop
  statesParticularsOfAllegedContravention : Prop
  statesFailureToAppearWarning : Prop
  memberCertifiesHandingOriginalToRespondent : Prop
  memberCertifiesExplanationToRespondent : Prop

def Regulation28Form36ContentComplete (f : Regulation28Form36Content) : Prop :=
  0 < f.caseIdentity ∧
  0 < f.respondentIdentity ∧
  0 < f.hearingDay ∧
  f.identifiesCourtAndCase ∧
  f.identifiesRespondent ∧
  f.identifiesRespondentHomeAddress ∧
  f.identifiesRespondentSex ∧
  f.identifiesRespondentOccupationOrStatus ∧
  f.identifiesRespondentIdOrDateOfBirth ∧
  f.specifiesPersonalAppearance ∧
  f.specifiesHearingPlaceDateAndTime ∧
  f.identifiesSection17_1_aCharge ∧
  f.statesDatePlaceAndDistrictOfAllegedContravention ∧
  f.statesParticularsOfAllegedContravention ∧
  f.statesFailureToAppearWarning ∧
  f.memberCertifiesHandingOriginalToRespondent ∧
  f.memberCertifiesExplanationToRespondent

/-- Regulation 28(1)–(2): Form 36 notice, ICMS capture and the two
separate SAPS filing/delivery duties. -/
structure Regulation28WrittenNotice where
  form36 : Regulation28Form36Content
  noticeCorrespondsSubstantiallyWithForm36 : Prop
  noticeCapturedOnICMS : Prop
  sapsMemberFilesCopyInDocketForProsecutorByHearingDate : Prop
  sapsMemberSendsCopyToProtectionOrderClerk : Prop
  clerkCopyDeliveryMode : Regulation28DocumentDeliveryMode

def Regulation28Compliant (n : Regulation28WrittenNotice) : Prop :=
  Regulation28Form36ContentComplete n.form36 ∧
  n.noticeCorrespondsSubstantiallyWithForm36 ∧
  n.noticeCapturedOnICMS ∧
  n.sapsMemberFilesCopyInDocketForProsecutorByHearingDate ∧
  n.sapsMemberSendsCopyToProtectionOrderClerk

/-- Regulation 28(3): failure to appear at the specified place/date/time,
or failure to remain in attendance, constitutes an offence. Conviction
and sentence are subsequent events; imprisonment may not exceed one year. -/
structure Regulation28FailureFacts where
  failedToAppearAtSpecifiedPlaceDateTime : Prop
  failedToRemainInAttendance : Prop
  convicted : Prop
  fineImposed : Prop
  imprisonmentImposed : Prop
  imprisonmentYears : Nat

def Regulation28OffenceEstablished (f : Regulation28FailureFacts) : Prop :=
  f.failedToAppearAtSpecifiedPlaceDateTime ∨ f.failedToRemainInAttendance

def Regulation28SentenceLawful (f : Regulation28FailureFacts) : Prop :=
  ((f.fineImposed ∨ f.imprisonmentImposed) → f.convicted) ∧
  (f.imprisonmentImposed → f.imprisonmentYears ≤ 1)

/-- Regulation 28(4): the court has a discretion, not a duty, to issue a
warrant. Its statutory gateway requires satisfaction from the duplicate
notice that the original was handed to the respondent and that the
respondent failed to appear or failed to remain. -/
structure Regulation28WarrantFacts where
  duplicateNoticeIdentity : Nat
  duplicateNoticeIsOfSameNotice : Prop
  duplicateNoticeShowsOriginalHandedToRespondent : Prop
  duplicateNoticeShowsFailureToAppearAtSpecifiedPlaceDateTime : Prop
  duplicateNoticeShowsFailureToRemain : Prop
  courtSatisfiedFromDuplicateNotice : Prop
  courtElectsToIssueWarrant : Prop

def Regulation28WarrantGatewaySatisfied (w : Regulation28WarrantFacts) : Prop :=
  w.duplicateNoticeIsOfSameNotice ∧
  w.duplicateNoticeShowsOriginalHandedToRespondent ∧
  (w.duplicateNoticeShowsFailureToAppearAtSpecifiedPlaceDateTime ∨
    w.duplicateNoticeShowsFailureToRemain) ∧
  w.courtSatisfiedFromDuplicateNotice

def Regulation28WarrantIssueLawful (w : Regulation28WarrantFacts) : Prop :=
  w.courtElectsToIssueWarrant → Regulation28WarrantGatewaySatisfied w

structure Regulation28IdentityLink where
  caseIdentity : Nat
  caseIdentityInNotice : Nat
  caseIdentityInDocket : Nat
  caseIdentityInClerkCopy : Nat
  protectionOrderClerkIdentity : Nat
  protectionOrderClerkIdentityInDispatch : Nat
  prosecutorDocketIdentity : Nat
  prosecutorDocketIdentityInFilingRecord : Nat
  respondentIdentity : Nat
  respondentIdentityInNotice : Nat
  respondentIdentityInHandingCertificate : Nat
  respondentIdentityInDuplicateNotice : Nat
  policeMemberIdentity : Nat
  policeMemberIdentityInHandingCertificate : Nat
  policeMemberIdentityInExplanationCertificate : Nat
  hearingIdentity : Nat
  hearingIdentityInNotice : Nat
  hearingIdentityInDocket : Nat
  noticeIdentity : Nat
  noticeIdentityInICMS : Nat
  noticeIdentityInDocket : Nat
  noticeIdentityInClerkCopy : Nat
  noticeIdentityInDuplicate : Nat

structure Regulation28IntegratedNotice where
  notice : Regulation28WrittenNotice
  identity : Regulation28IdentityLink
  warrant : Regulation28WarrantFacts

def Regulation28IdentityLinked (j : Regulation28IntegratedNotice) : Prop :=
  let i := j.identity
  0 < i.caseIdentity ∧
  0 < i.protectionOrderClerkIdentity ∧
  0 < i.prosecutorDocketIdentity ∧
  0 < i.respondentIdentity ∧
  0 < i.policeMemberIdentity ∧
  0 < i.hearingIdentity ∧
  0 < i.noticeIdentity ∧
  i.caseIdentity = i.caseIdentityInNotice ∧
  i.caseIdentity = i.caseIdentityInDocket ∧
  i.caseIdentity = i.caseIdentityInClerkCopy ∧
  j.notice.form36.caseIdentity = i.caseIdentity ∧
  j.notice.form36.respondentIdentity = i.respondentIdentity ∧
  i.protectionOrderClerkIdentity =
    i.protectionOrderClerkIdentityInDispatch ∧
  i.prosecutorDocketIdentity =
    i.prosecutorDocketIdentityInFilingRecord ∧
  i.respondentIdentity = i.respondentIdentityInNotice ∧
  i.respondentIdentity = i.respondentIdentityInHandingCertificate ∧
  i.respondentIdentity = i.respondentIdentityInDuplicateNotice ∧
  i.policeMemberIdentity = i.policeMemberIdentityInHandingCertificate ∧
  i.policeMemberIdentity = i.policeMemberIdentityInExplanationCertificate ∧
  i.hearingIdentity = i.hearingIdentityInNotice ∧
  i.hearingIdentity = i.hearingIdentityInDocket ∧
  i.noticeIdentity = i.noticeIdentityInICMS ∧
  i.noticeIdentity = i.noticeIdentityInDocket ∧
  i.noticeIdentity = i.noticeIdentityInClerkCopy ∧
  i.noticeIdentity = i.noticeIdentityInDuplicate ∧
  j.warrant.duplicateNoticeIdentity = i.noticeIdentity

def Regulation28IntegratedNoticeCompliant
    (j : Regulation28IntegratedNotice) : Prop :=
  Regulation28Compliant j.notice ∧
  Regulation28IdentityLinked j ∧
  Regulation28WarrantIssueLawful j.warrant



/-- Source provenance for Regulation 28's Form 36 notice, ICMS capture,
prosecutor-docket filing, copy to the protection-order clerk, respondent
handover/explanation certificates and duplicate notice used for the
discretionary warrant gateway. -/
structure Regulation28NoticeSourceEvidence where
  noticeDocumentIdentity : Nat
  noticeDocumentIdentityInDocket : Nat
  noticeArtifactIdentity : Nat
  noticeArtifactIdentityInDocket : Nat
  duplicateNoticeDocumentIdentity : Nat
  duplicateNoticeDocumentIdentityInCourtRecord : Nat
  duplicateNoticeArtifactIdentity : Nat
  duplicateNoticeArtifactIdentityInCourtRecord : Nat
  handingCertificateDocumentIdentity : Nat
  handingCertificateDocumentIdentityInNotice : Nat
  handingCertificateArtifactIdentity : Nat
  explanationCertificateDocumentIdentity : Nat
  explanationCertificateDocumentIdentityInNotice : Nat
  explanationCertificateArtifactIdentity : Nat
  noticeIdentity : Nat
  noticeIdentityInICMS : Nat
  noticeIdentityInDocket : Nat
  noticeIdentityInClerkCopy : Nat
  noticeIdentityInDuplicate : Nat
  caseIdentity : Nat
  caseIdentityInNotice : Nat
  caseIdentityInDocket : Nat
  caseIdentityInClerkCopy : Nat
  respondentIdentity : Nat
  respondentIdentityInNotice : Nat
  respondentIdentityInHandingCertificate : Nat
  respondentIdentityInDuplicateNotice : Nat
  policeMemberIdentity : Nat
  policeMemberIdentityInHandingCertificate : Nat
  policeMemberIdentityInExplanationCertificate : Nat
  hearingIdentity : Nat
  hearingIdentityInNotice : Nat
  hearingIdentityInDocket : Nat
  icmsCaptureRecordIdentity : Nat
  icmsCaptureArtifactIdentity : Nat
  icmsCaptureArtifactIdentityInRecord : Nat
  prosecutorDocketFilingRecordIdentity : Nat
  prosecutorDocketIdentity : Nat
  prosecutorDocketIdentityInFilingRecord : Nat
  prosecutorDocketFilingCompleted : Prop
  prosecutorDocketFilingArtifactIdentity : Nat
  prosecutorDocketFilingArtifactIdentityInRecord : Nat
  clerkCopyDispatchRecordIdentity : Nat
  protectionOrderClerkIdentity : Nat
  clerkCopyDispatchRecipientIdentity : Nat
  clerkCopyDeliveryModeInDispatch : Regulation28DocumentDeliveryMode
  clerkCopyDispatchCompleted : Prop
  clerkCopyDocumentIdentity : Nat
  clerkCopyDocumentIdentityInDispatch : Nat
  clerkCopyArtifactIdentity : Nat
  clerkCopyArtifactIdentityInDispatch : Nat
  duplicateNoticeRecordIdentity : Nat
  hearingDay : Nat
  docketFilingDay : Nat
  noticeSourceOriginRecorded : Prop
  noticeAuthenticityAssessmentRecorded : Prop
  duplicateNoticeSourceOriginRecorded : Prop
  duplicateNoticeAuthenticityAssessmentRecorded : Prop
  handingCertificateSourceOriginRecorded : Prop
  handingCertificateAuthenticityAssessmentRecorded : Prop
  explanationCertificateSourceOriginRecorded : Prop
  explanationCertificateAuthenticityAssessmentRecorded : Prop
  icmsCaptureSourceOriginRecorded : Prop
  docketFilingSourceOriginRecorded : Prop
  clerkCopyDispatchSourceOriginRecorded : Prop
  clerkCopyArtifactMatchesDispatch : Prop
  noticeArtifactMatchesDocket : Prop
  duplicateNoticeArtifactMatchesCourtRecord : Prop
  handingCertificateMatchesNoticeAndRespondent : Prop
  explanationCertificateMatchesPoliceMember : Prop
  duplicateNoticeShowsOriginalHandedToRespondent : Prop
  duplicateNoticeShowsFailureToAppear : Prop
  duplicateNoticeShowsFailureToRemain : Prop

def Regulation28NoticeSourceEvidenceLinked
    (join : Regulation28IntegratedNotice)
    (source : Regulation28NoticeSourceEvidence) : Prop :=
  Regulation28IntegratedNoticeCompliant join ∧
  0 < source.noticeDocumentIdentity ∧
  source.noticeDocumentIdentity = source.noticeDocumentIdentityInDocket ∧
  0 < source.noticeArtifactIdentity ∧
  source.noticeArtifactIdentity = source.noticeArtifactIdentityInDocket ∧
  0 < source.duplicateNoticeDocumentIdentity ∧
  source.duplicateNoticeDocumentIdentity =
    source.duplicateNoticeDocumentIdentityInCourtRecord ∧
  0 < source.duplicateNoticeArtifactIdentity ∧
  source.duplicateNoticeArtifactIdentity =
    source.duplicateNoticeArtifactIdentityInCourtRecord ∧
  0 < source.handingCertificateDocumentIdentity ∧
  source.handingCertificateDocumentIdentity =
    source.handingCertificateDocumentIdentityInNotice ∧
  source.handingCertificateDocumentIdentityInNotice =
    source.noticeDocumentIdentity ∧
  0 < source.handingCertificateArtifactIdentity ∧
  0 < source.explanationCertificateDocumentIdentity ∧
  source.explanationCertificateDocumentIdentity =
    source.explanationCertificateDocumentIdentityInNotice ∧
  source.explanationCertificateDocumentIdentityInNotice =
    source.noticeDocumentIdentity ∧
  0 < source.explanationCertificateArtifactIdentity ∧
  0 < source.noticeIdentity ∧
  source.noticeIdentity = join.identity.noticeIdentity ∧
  source.noticeIdentity = source.noticeIdentityInICMS ∧
  source.noticeIdentity = source.noticeIdentityInDocket ∧
  source.noticeIdentity = source.noticeIdentityInClerkCopy ∧
  source.noticeIdentity = source.noticeIdentityInDuplicate ∧
  0 < source.caseIdentity ∧
  source.caseIdentity = join.identity.caseIdentity ∧
  source.caseIdentity = source.caseIdentityInNotice ∧
  source.caseIdentity = source.caseIdentityInDocket ∧
  source.caseIdentity = source.caseIdentityInClerkCopy ∧
  0 < source.respondentIdentity ∧
  source.respondentIdentity = join.identity.respondentIdentity ∧
  source.respondentIdentity = source.respondentIdentityInNotice ∧
  source.respondentIdentity = source.respondentIdentityInHandingCertificate ∧
  source.respondentIdentity = source.respondentIdentityInDuplicateNotice ∧
  0 < source.policeMemberIdentity ∧
  source.policeMemberIdentity = join.identity.policeMemberIdentity ∧
  source.policeMemberIdentity = source.policeMemberIdentityInHandingCertificate ∧
  source.policeMemberIdentity = source.policeMemberIdentityInExplanationCertificate ∧
  0 < source.hearingIdentity ∧
  source.hearingIdentity = join.identity.hearingIdentity ∧
  source.hearingIdentity = source.hearingIdentityInNotice ∧
  source.hearingIdentity = source.hearingIdentityInDocket ∧
  0 < source.icmsCaptureRecordIdentity ∧
  0 < source.icmsCaptureArtifactIdentity ∧
  source.icmsCaptureArtifactIdentity =
    source.icmsCaptureArtifactIdentityInRecord ∧
  0 < source.prosecutorDocketFilingRecordIdentity ∧
  0 < source.prosecutorDocketIdentity ∧
  source.prosecutorDocketIdentity =
    join.identity.prosecutorDocketIdentity ∧
  source.prosecutorDocketIdentity =
    source.prosecutorDocketIdentityInFilingRecord ∧
  source.prosecutorDocketFilingCompleted ∧
  0 < source.prosecutorDocketFilingArtifactIdentity ∧
  source.prosecutorDocketFilingArtifactIdentity =
    source.prosecutorDocketFilingArtifactIdentityInRecord ∧
  0 < source.clerkCopyDispatchRecordIdentity ∧
  0 < source.protectionOrderClerkIdentity ∧
  source.protectionOrderClerkIdentity =
    join.identity.protectionOrderClerkIdentity ∧
  source.protectionOrderClerkIdentity =
    source.clerkCopyDispatchRecipientIdentity ∧
  source.clerkCopyDeliveryModeInDispatch =
    join.notice.clerkCopyDeliveryMode ∧
  source.clerkCopyDispatchCompleted ∧
  0 < source.clerkCopyDocumentIdentity ∧
  source.clerkCopyDocumentIdentity = source.noticeDocumentIdentity ∧
  source.clerkCopyDocumentIdentity =
    source.clerkCopyDocumentIdentityInDispatch ∧
  0 < source.clerkCopyArtifactIdentity ∧
  source.clerkCopyArtifactIdentity =
    source.clerkCopyArtifactIdentityInDispatch ∧
  0 < source.duplicateNoticeRecordIdentity ∧
  source.icmsCaptureRecordIdentity ≠ source.prosecutorDocketFilingRecordIdentity ∧
  source.icmsCaptureRecordIdentity ≠ source.clerkCopyDispatchRecordIdentity ∧
  source.icmsCaptureRecordIdentity ≠ source.duplicateNoticeRecordIdentity ∧
  source.prosecutorDocketFilingRecordIdentity ≠ source.clerkCopyDispatchRecordIdentity ∧
  source.prosecutorDocketFilingRecordIdentity ≠ source.duplicateNoticeRecordIdentity ∧
  source.clerkCopyDispatchRecordIdentity ≠ source.duplicateNoticeRecordIdentity ∧
  source.hearingDay = join.notice.form36.hearingDay ∧
  source.docketFilingDay ≤ source.hearingDay ∧
  source.noticeSourceOriginRecorded ∧
  source.noticeAuthenticityAssessmentRecorded ∧
  source.duplicateNoticeSourceOriginRecorded ∧
  source.duplicateNoticeAuthenticityAssessmentRecorded ∧
  source.handingCertificateSourceOriginRecorded ∧
  source.handingCertificateAuthenticityAssessmentRecorded ∧
  source.explanationCertificateSourceOriginRecorded ∧
  source.explanationCertificateAuthenticityAssessmentRecorded ∧
  source.icmsCaptureSourceOriginRecorded ∧
  source.docketFilingSourceOriginRecorded ∧
  source.clerkCopyDispatchSourceOriginRecorded ∧
  source.clerkCopyArtifactMatchesDispatch ∧
  source.noticeArtifactMatchesDocket ∧
  source.duplicateNoticeArtifactMatchesCourtRecord ∧
  source.handingCertificateMatchesNoticeAndRespondent ∧
  source.explanationCertificateMatchesPoliceMember ∧
  source.duplicateNoticeShowsOriginalHandedToRespondent =
    join.warrant.duplicateNoticeShowsOriginalHandedToRespondent ∧
  source.duplicateNoticeShowsFailureToAppear =
    join.warrant.duplicateNoticeShowsFailureToAppearAtSpecifiedPlaceDateTime ∧
  source.duplicateNoticeShowsFailureToRemain =
    join.warrant.duplicateNoticeShowsFailureToRemain

inductive Regulation30ApplicantRole
  | complainant
  | respondent
  deriving DecidableEq, Repr

inductive Regulation30RequestedRelief
  | setAside
  | vary
  deriving DecidableEq, Repr

inductive Regulation30SubmissionMode
  | hand
  | electronic
  deriving DecidableEq, Repr

structure Regulation30Form38Content where
  caseIdentity : Nat
  applicantIdentity : Nat
  respondentIdentity : Nat
  existingProtectionOrderIdentity : Nat
  identifiesCourtAndCase : Prop
  identifiesApplicantAndRespondent : Prop
  /-- Form 38 Part A, §1: applicant identity and contact particulars. -/
  recordsApplicantSurnameAndFullNames : Prop
  recordsApplicantIdNumberOrDateOfBirth : Prop
  applicantHomeOrTemporaryAddressAvailable : Prop
  recordsApplicantAddressWhenAvailable : Prop
  applicantHomeContactTelephoneAvailable : Prop
  recordsApplicantHomeContactWhenAvailable : Prop
  applicantWorkAddressAvailable : Prop
  recordsApplicantWorkAddressWhenAvailable : Prop
  applicantWorkTelephoneAvailable : Prop
  recordsApplicantWorkTelephoneWhenAvailable : Prop
  /-- Form 38 Part A, §2: respondent identity and contact particulars. -/
  recordsRespondentSurnameAndFullNames : Prop
  recordsRespondentIdNumberOrDateOfBirth : Prop
  respondentHomeAddressAvailable : Prop
  recordsRespondentHomeAddressWhenAvailable : Prop
  respondentHomeContactTelephoneAvailable : Prop
  recordsRespondentHomeContactWhenAvailable : Prop
  respondentWorkAddressAvailable : Prop
  recordsRespondentWorkAddressWhenAvailable : Prop
  respondentWorkTelephoneAvailable : Prop
  recordsRespondentWorkTelephoneWhenAvailable : Prop
  /-- Form 38 Part A, §3: the existing order and its issuing court/date. -/
  identifiesExistingProtectionOrderAndCourtDate : Prop
  recordsProtectionOrderRespondentName : Prop
  /-- §4: exactly which statutory form of relief is sought is recorded. -/
  identifiesRequestedRelief : Prop
  requestedRelief : Regulation30RequestedRelief
  variationTermsProvidedWhenVariationRequested : Prop
  reasonsForRequestedReliefProvided : Prop
  applicantDeclarationSignedAndDated : Prop
  /-- Form 38 Part B: the prescribed questions and the deponent's answers. -/
  recordsDeponentUnderstandsDeclarationAnswer : Prop
  recordsDeponentObjectionToOathAnswer : Prop
  recordsDeponentConscienceAnswer : Prop
  certifiesDeponentAcknowledgedUnderstanding : Prop
  recordsSignatureThumbprintOrMarkInCommissionersPresence : Prop
  recordsPlaceAndDateOfOathOrAffirmation : Prop
  oathOrAffirmationCertificationCompleted : Prop
  commissionerOfOathsParticularsRecorded : Prop
  recordsCommissionerFullNames : Prop
  recordsCommissionerDesignation : Prop
  recordsCommissionerAppointmentArea : Prop
  recordsCommissionerWorkAddress : Prop

def Regulation30Form38ContentComplete (f : Regulation30Form38Content) : Prop :=
  0 < f.caseIdentity ∧
  0 < f.applicantIdentity ∧
  0 < f.respondentIdentity ∧
  0 < f.existingProtectionOrderIdentity ∧
  f.identifiesCourtAndCase ∧ f.identifiesApplicantAndRespondent ∧
  f.recordsApplicantSurnameAndFullNames ∧
  f.recordsApplicantIdNumberOrDateOfBirth ∧
  (f.applicantHomeOrTemporaryAddressAvailable →
    f.recordsApplicantAddressWhenAvailable) ∧
  (f.applicantHomeContactTelephoneAvailable →
    f.recordsApplicantHomeContactWhenAvailable) ∧
  (f.applicantWorkAddressAvailable →
    f.recordsApplicantWorkAddressWhenAvailable) ∧
  (f.applicantWorkTelephoneAvailable →
    f.recordsApplicantWorkTelephoneWhenAvailable) ∧
  f.recordsRespondentSurnameAndFullNames ∧
  f.recordsRespondentIdNumberOrDateOfBirth ∧
  (f.respondentHomeAddressAvailable →
    f.recordsRespondentHomeAddressWhenAvailable) ∧
  (f.respondentHomeContactTelephoneAvailable →
    f.recordsRespondentHomeContactWhenAvailable) ∧
  (f.respondentWorkAddressAvailable →
    f.recordsRespondentWorkAddressWhenAvailable) ∧
  (f.respondentWorkTelephoneAvailable →
    f.recordsRespondentWorkTelephoneWhenAvailable) ∧
  f.identifiesExistingProtectionOrderAndCourtDate ∧
  f.recordsProtectionOrderRespondentName ∧
  f.identifiesRequestedRelief ∧
  (f.requestedRelief = .vary →
    f.variationTermsProvidedWhenVariationRequested) ∧
  f.reasonsForRequestedReliefProvided ∧
  f.applicantDeclarationSignedAndDated ∧
  f.recordsDeponentUnderstandsDeclarationAnswer ∧
  f.recordsDeponentObjectionToOathAnswer ∧
  f.recordsDeponentConscienceAnswer ∧
  f.certifiesDeponentAcknowledgedUnderstanding ∧
  f.recordsSignatureThumbprintOrMarkInCommissionersPresence ∧
  f.recordsPlaceAndDateOfOathOrAffirmation ∧
  f.oathOrAffirmationCertificationCompleted ∧
  f.commissionerOfOathsParticularsRecorded ∧
  f.recordsCommissionerFullNames ∧ f.recordsCommissionerDesignation ∧
  f.recordsCommissionerAppointmentArea ∧ f.recordsCommissionerWorkAddress

structure Regulation30IdentityLink where
  caseIdentity : Nat
  caseIdentityInForm38 : Nat
  applicationIdentity : Nat
  applicationIdentityInForm38 : Nat
  applicantRole : Regulation30ApplicantRole
  applicantIdentity : Nat
  complainantIdentity : Nat
  respondentIdentity : Nat
  existingProtectionOrderIdentity : Nat
  orderIdentityInForm38 : Nat
  applicantIdentityInForm38 : Nat
  otherPartyIdentity : Nat
  otherPartyIdentityInForwardedCopy : Nat

def Regulation30IdentityLinked (i : Regulation30IdentityLink) : Prop :=
  0 < i.caseIdentity ∧
  0 < i.applicationIdentity ∧
  0 < i.applicantIdentity ∧
  0 < i.complainantIdentity ∧
  0 < i.respondentIdentity ∧
  0 < i.existingProtectionOrderIdentity ∧
  0 < i.otherPartyIdentity ∧
  i.caseIdentity = i.caseIdentityInForm38 ∧
  i.applicationIdentity = i.applicationIdentityInForm38 ∧
  i.applicantIdentity = i.applicantIdentityInForm38 ∧
  i.existingProtectionOrderIdentity = i.orderIdentityInForm38 ∧
  (match i.applicantRole with
   | .complainant => i.applicantIdentity = i.complainantIdentity ∧
       i.otherPartyIdentity = i.respondentIdentity
   | .respondent => i.applicantIdentity = i.respondentIdentity ∧
       i.otherPartyIdentity = i.complainantIdentity) ∧
  i.otherPartyIdentity = i.otherPartyIdentityInForwardedCopy

/-- Form 38's typed case, party and existing-order keys must be the
same identities used by the application-level identity link. -/
@[simp] def Regulation30Form38IdentityLinked
    (i : Regulation30IdentityLink) (f : Regulation30Form38Content) : Prop :=
  f.caseIdentity = i.caseIdentity ∧
  f.applicantIdentity = i.applicantIdentity ∧
  f.respondentIdentity = i.respondentIdentity ∧
  f.existingProtectionOrderIdentity = i.existingProtectionOrderIdentity

structure Regulation30VariationApplication where
  identity : Regulation30IdentityLink
  form38 : Regulation30Form38Content
  requestedRelief : Regulation30RequestedRelief
  applicationCorrespondsSubstantiallyWithForm38 : Prop
  submittedToClerkMode : Regulation30SubmissionMode
  submittedToClerk : Prop
  copyForwardedToOtherParty : Prop

def Regulation30Compliant (a : Regulation30VariationApplication) : Prop :=
  Regulation30IdentityLinked a.identity ∧
  Regulation30Form38ContentComplete a.form38 ∧
  Regulation30Form38IdentityLinked a.identity a.form38 ∧
  a.form38.requestedRelief = a.requestedRelief ∧
  (a.requestedRelief = .vary → a.form38.variationTermsProvidedWhenVariationRequested) ∧
  a.applicationCorrespondsSubstantiallyWithForm38 ∧
  a.submittedToClerk ∧ a.copyForwardedToOtherParty



/-- Source provenance for the Form 38 variation/set-aside application,
its filing with the clerk and the copy forwarded to the other party. -/
structure Regulation30ApplicationSourceEvidence where
  form38DocumentIdentity : Nat
  form38DocumentIdentityInClerkRecord : Nat
  form38ArtifactIdentity : Nat
  form38ArtifactIdentityInClerkRecord : Nat
  forwardedCopyDocumentIdentity : Nat
  forwardedCopyDocumentIdentityInForwardingRecord : Nat
  forwardedCopyOfForm38DocumentIdentity : Nat
  forwardedCopyArtifactIdentity : Nat
  forwardedCopyArtifactIdentityInForwardingRecord : Nat
  caseIdentity : Nat
  caseIdentityInForm38 : Nat
  applicationIdentity : Nat
  applicationIdentityInForm38 : Nat
  applicantIdentity : Nat
  applicantIdentityInForm38 : Nat
  otherPartyIdentity : Nat
  otherPartyIdentityInForwardedCopy : Nat
  protectionOrderIdentity : Nat
  protectionOrderIdentityInForm38 : Nat
  clerkSubmissionRecordIdentity : Nat
  otherPartyForwardingRecordIdentity : Nat
  clerkSubmissionMode : Regulation30SubmissionMode
  form38SourceOriginRecorded : Prop
  form38AuthenticityAssessmentRecorded : Prop
  forwardedCopySourceOriginRecorded : Prop
  forwardedCopyAuthenticityAssessmentRecorded : Prop
  form38ArtifactMatchesClerkRecord : Prop
  forwardedCopyArtifactMatchesForwardingRecord : Prop

def Regulation30ApplicationSourceEvidenceLinked
    (application : Regulation30VariationApplication)
    (source : Regulation30ApplicationSourceEvidence) : Prop :=
  Regulation30Compliant application ∧
  0 < source.form38DocumentIdentity ∧
  source.form38DocumentIdentity = source.form38DocumentIdentityInClerkRecord ∧
  0 < source.form38ArtifactIdentity ∧
  source.form38ArtifactIdentity = source.form38ArtifactIdentityInClerkRecord ∧
  0 < source.forwardedCopyDocumentIdentity ∧
  source.forwardedCopyDocumentIdentity =
    source.forwardedCopyDocumentIdentityInForwardingRecord ∧
  source.forwardedCopyOfForm38DocumentIdentity =
    source.form38DocumentIdentity ∧
  0 < source.forwardedCopyArtifactIdentity ∧
  source.forwardedCopyArtifactIdentity =
    source.forwardedCopyArtifactIdentityInForwardingRecord ∧
  0 < source.caseIdentity ∧
  source.caseIdentity = application.identity.caseIdentity ∧
  source.caseIdentity = source.caseIdentityInForm38 ∧
  0 < source.applicationIdentity ∧
  source.applicationIdentity = application.identity.applicationIdentity ∧
  source.applicationIdentity = source.applicationIdentityInForm38 ∧
  0 < source.applicantIdentity ∧
  source.applicantIdentity = application.identity.applicantIdentity ∧
  source.applicantIdentity = source.applicantIdentityInForm38 ∧
  0 < source.otherPartyIdentity ∧
  source.otherPartyIdentity = application.identity.otherPartyIdentity ∧
  source.otherPartyIdentity = source.otherPartyIdentityInForwardedCopy ∧
  0 < source.protectionOrderIdentity ∧
  source.protectionOrderIdentity =
    application.identity.existingProtectionOrderIdentity ∧
  source.protectionOrderIdentity = source.protectionOrderIdentityInForm38 ∧
  0 < source.clerkSubmissionRecordIdentity ∧
  0 < source.otherPartyForwardingRecordIdentity ∧
  source.clerkSubmissionRecordIdentity ≠ source.otherPartyForwardingRecordIdentity ∧
  source.clerkSubmissionMode = application.submittedToClerkMode ∧
  source.form38SourceOriginRecorded ∧
  source.form38AuthenticityAssessmentRecorded ∧
  source.forwardedCopySourceOriginRecorded ∧
  source.forwardedCopyAuthenticityAssessmentRecorded ∧
  source.form38ArtifactMatchesClerkRecord ∧
  source.forwardedCopyArtifactMatchesForwardingRecord

inductive Regulation31CourtOutcome
  | setAside
  | vary
  deriving DecidableEq, Repr

structure Regulation31Form39Content where
  caseIdentity : Nat
  complainantIdentity : Nat
  respondentIdentity : Nat
  applicantIdentity : Nat
  existingProtectionOrderIdentity : Nat
  courtOutcome : Regulation31CourtOutcome
  applicantRole : Regulation30ApplicantRole
  requestedRelief : Regulation30RequestedRelief
  identifiesCourtAndCase : Prop
  identifiesComplainantAndRespondent : Prop
  recordsApplicantIdNumberOrDateOfBirth : Prop
  recordsRespondentIdNumberOrDateOfBirth : Prop
  identifiesExistingProtectionOrderAndDate : Prop
  recordsOriginalOrderIssuingCourt : Prop
  identifiesWhetherSetAsideOrVaried : Prop
  variationTermsRecordedWhenVaried : Prop
  statesCourtOrderDate : Prop
  recordsCourtOrderPlace : Prop
  magistrateSignsOrder : Prop

def Regulation31Form39ContentComplete (f : Regulation31Form39Content) : Prop :=
  0 < f.caseIdentity ∧
  0 < f.complainantIdentity ∧
  0 < f.respondentIdentity ∧
  0 < f.applicantIdentity ∧
  0 < f.existingProtectionOrderIdentity ∧
  f.identifiesCourtAndCase ∧ f.identifiesComplainantAndRespondent ∧
  f.recordsApplicantIdNumberOrDateOfBirth ∧
  f.recordsRespondentIdNumberOrDateOfBirth ∧
  f.identifiesExistingProtectionOrderAndDate ∧
  f.recordsOriginalOrderIssuingCourt ∧
  f.identifiesWhetherSetAsideOrVaried ∧
  (f.courtOutcome = .vary → f.variationTermsRecordedWhenVaried) ∧
  f.statesCourtOrderDate ∧ f.recordsCourtOrderPlace ∧
  f.magistrateSignsOrder

structure Regulation31PartyForwarding where
  recipientIdentity : Nat
  recipientIsIntendedParty : Prop
  noticeIdentity : Nat
  clerkIdentity : Nat
  clerkForwardsNotice : Prop
  deliveryMode : RegulationServiceMode
  certifiedCopyHandedIfInPerson : Prop

def Regulation31PartyForwardingCompliant (f : Regulation31PartyForwarding) : Prop :=
  f.recipientIsIntendedParty ∧ f.clerkForwardsNotice ∧
  (f.deliveryMode = .inPerson → f.certifiedCopyHandedIfInPerson)

structure Regulation31IdentityLink where
  caseIdentity : Nat
  caseIdentityInForm39 : Nat
  applicationIdentity : Nat
  applicationIdentityInForm39 : Nat
  complainantIdentity : Nat
  complainantIdentityInForm39 : Nat
  respondentIdentity : Nat
  respondentIdentityInForm39 : Nat
  applicantRole : Regulation30ApplicantRole
  applicantIdentity : Nat
  applicantIdentityInForm39 : Nat
  existingProtectionOrderIdentity : Nat
  orderIdentityInForm39 : Nat
  form39Identity : Nat
  form39IdentityInComplainantForwarding : Nat
  form39IdentityInRespondentForwarding : Nat
  clerkIdentity : Nat
  clerkIdentityInComplainantForwarding : Nat
  clerkIdentityInRespondentForwarding : Nat

def Regulation31IdentityLinked (i : Regulation31IdentityLink) : Prop :=
  0 < i.caseIdentity ∧
  0 < i.applicationIdentity ∧
  0 < i.complainantIdentity ∧
  0 < i.respondentIdentity ∧
  0 < i.applicantIdentity ∧
  0 < i.existingProtectionOrderIdentity ∧
  0 < i.form39Identity ∧
  0 < i.clerkIdentity ∧
  i.caseIdentity = i.caseIdentityInForm39 ∧
  i.applicationIdentity = i.applicationIdentityInForm39 ∧
  i.complainantIdentity = i.complainantIdentityInForm39 ∧
  i.respondentIdentity = i.respondentIdentityInForm39 ∧
  i.applicantIdentity = i.applicantIdentityInForm39 ∧
  (match i.applicantRole with
   | .complainant => i.applicantIdentity = i.complainantIdentity
   | .respondent => i.applicantIdentity = i.respondentIdentity) ∧
  i.existingProtectionOrderIdentity = i.orderIdentityInForm39 ∧
  i.form39Identity = i.form39IdentityInComplainantForwarding ∧
  i.form39Identity = i.form39IdentityInRespondentForwarding ∧
  i.clerkIdentity = i.clerkIdentityInComplainantForwarding ∧
  i.clerkIdentity = i.clerkIdentityInRespondentForwarding

@[simp] def Regulation31Form39IdentityLinked
    (i : Regulation31IdentityLink) (f : Regulation31Form39Content) : Prop :=
  f.caseIdentity = i.caseIdentity ∧
  f.complainantIdentity = i.complainantIdentity ∧
  f.respondentIdentity = i.respondentIdentity ∧
  f.applicantIdentity = i.applicantIdentity ∧
  f.existingProtectionOrderIdentity = i.existingProtectionOrderIdentity ∧
  f.applicantRole = i.applicantRole

structure Regulation31VariationNotice where
  identity : Regulation31IdentityLink
  form39 : Regulation31Form39Content
  noticeCorrespondsSubstantiallyWithForm39 : Prop
  complainantForwarding : Regulation31PartyForwarding
  respondentForwarding : Regulation31PartyForwarding

def Regulation31Compliant (n : Regulation31VariationNotice) : Prop :=
  Regulation31IdentityLinked n.identity ∧
  Regulation31Form39ContentComplete n.form39 ∧
  Regulation31Form39IdentityLinked n.identity n.form39 ∧
  n.form39.applicantRole = n.identity.applicantRole ∧
  n.noticeCorrespondsSubstantiallyWithForm39 ∧
  n.complainantForwarding.recipientIdentity = n.identity.complainantIdentity ∧
  n.respondentForwarding.recipientIdentity = n.identity.respondentIdentity ∧
  n.complainantForwarding.noticeIdentity = n.identity.form39Identity ∧
  n.respondentForwarding.noticeIdentity = n.identity.form39Identity ∧
  n.complainantForwarding.clerkIdentity = n.identity.clerkIdentity ∧
  n.respondentForwarding.clerkIdentity = n.identity.clerkIdentity ∧
  Regulation31PartyForwardingCompliant n.complainantForwarding ∧
  Regulation31PartyForwardingCompliant n.respondentForwarding

/-- End-to-end Regulation 30–31 continuity: the Form 39 notice concerns
the same case, application, parties, applicant and protection order as
the Form 38 filing, and records the relief for which that applicant applied.
The court's actual outcome remains a separate field and need not equal the
requested relief. -/
structure Regulation30To31Workflow where
  application : Regulation30VariationApplication
  notice : Regulation31VariationNotice

def Regulation30To31WorkflowCompliant (w : Regulation30To31Workflow) : Prop :=
  Regulation30Compliant w.application ∧
  Regulation31Compliant w.notice ∧
  w.application.identity.caseIdentity = w.notice.identity.caseIdentity ∧
  w.application.identity.applicationIdentity = w.notice.identity.applicationIdentity ∧
  w.application.identity.complainantIdentity = w.notice.identity.complainantIdentity ∧
  w.application.identity.respondentIdentity = w.notice.identity.respondentIdentity ∧
  w.application.identity.applicantRole = w.notice.identity.applicantRole ∧
  w.application.identity.applicantIdentity = w.notice.identity.applicantIdentity ∧
  w.application.identity.existingProtectionOrderIdentity =
    w.notice.identity.existingProtectionOrderIdentity ∧
  w.application.requestedRelief = w.notice.form39.requestedRelief



/-- Source provenance for the Form 39 court outcome and its separate
forwarding to the complainant and respondent. The workflow input preserves
continuity with the underlying Form 38 application. -/
structure Regulation31NoticeSourceEvidence where
  form39DocumentIdentity : Nat
  form39DocumentIdentityInCourtRecord : Nat
  form39ArtifactIdentity : Nat
  form39ArtifactIdentityInCourtRecord : Nat
  complainantCopyDocumentIdentity : Nat
  complainantCopyDocumentIdentityInForwardingRecord : Nat
  complainantCopyOfForm39DocumentIdentity : Nat
  complainantCopyArtifactIdentity : Nat
  complainantCopyArtifactIdentityInForwardingRecord : Nat
  respondentCopyDocumentIdentity : Nat
  respondentCopyDocumentIdentityInForwardingRecord : Nat
  respondentCopyOfForm39DocumentIdentity : Nat
  respondentCopyArtifactIdentity : Nat
  respondentCopyArtifactIdentityInForwardingRecord : Nat
  caseIdentity : Nat
  caseIdentityInForm39 : Nat
  applicationIdentity : Nat
  applicationIdentityInForm39 : Nat
  complainantIdentity : Nat
  complainantIdentityInForm39 : Nat
  complainantIdentityInForwardedCopy : Nat
  respondentIdentity : Nat
  respondentIdentityInForm39 : Nat
  respondentIdentityInForwardedCopy : Nat
  applicantIdentity : Nat
  applicantIdentityInForm39 : Nat
  protectionOrderIdentity : Nat
  protectionOrderIdentityInForm39 : Nat
  form39Identity : Nat
  form39IdentityInComplainantForwarding : Nat
  form39IdentityInRespondentForwarding : Nat
  clerkIdentity : Nat
  clerkIdentityInForm39 : Nat
  clerkIdentityInComplainantForwarding : Nat
  clerkIdentityInRespondentForwarding : Nat
  complainantForwardingRecordIdentity : Nat
  respondentForwardingRecordIdentity : Nat
  complainantForwardingDeliveryMode : RegulationServiceMode
  respondentForwardingDeliveryMode : RegulationServiceMode
  form39SourceOriginRecorded : Prop
  form39AuthenticityAssessmentRecorded : Prop
  complainantCopySourceOriginRecorded : Prop
  complainantCopyAuthenticityAssessmentRecorded : Prop
  respondentCopySourceOriginRecorded : Prop
  respondentCopyAuthenticityAssessmentRecorded : Prop
  form39ArtifactMatchesCourtRecord : Prop
  complainantCopyMatchesForwardingRecord : Prop
  respondentCopyMatchesForwardingRecord : Prop

def Regulation31NoticeSourceEvidenceLinked
    (workflow : Regulation30To31Workflow)
    (source : Regulation31NoticeSourceEvidence) : Prop :=
  Regulation30To31WorkflowCompliant workflow ∧
  0 < source.form39DocumentIdentity ∧
  source.form39DocumentIdentity = source.form39DocumentIdentityInCourtRecord ∧
  0 < source.form39ArtifactIdentity ∧
  source.form39ArtifactIdentity = source.form39ArtifactIdentityInCourtRecord ∧
  0 < source.complainantCopyDocumentIdentity ∧
  source.complainantCopyDocumentIdentity =
    source.complainantCopyDocumentIdentityInForwardingRecord ∧
  source.complainantCopyOfForm39DocumentIdentity =
    source.form39DocumentIdentity ∧
  0 < source.complainantCopyArtifactIdentity ∧
  source.complainantCopyArtifactIdentity =
    source.complainantCopyArtifactIdentityInForwardingRecord ∧
  0 < source.respondentCopyDocumentIdentity ∧
  source.respondentCopyDocumentIdentity =
    source.respondentCopyDocumentIdentityInForwardingRecord ∧
  source.respondentCopyOfForm39DocumentIdentity =
    source.form39DocumentIdentity ∧
  0 < source.respondentCopyArtifactIdentity ∧
  source.respondentCopyArtifactIdentity =
    source.respondentCopyArtifactIdentityInForwardingRecord ∧
  0 < source.caseIdentity ∧
  source.caseIdentity = workflow.notice.identity.caseIdentity ∧
  source.caseIdentity = source.caseIdentityInForm39 ∧
  source.caseIdentity = workflow.application.identity.caseIdentity ∧
  0 < source.applicationIdentity ∧
  source.applicationIdentity = workflow.notice.identity.applicationIdentity ∧
  source.applicationIdentity = source.applicationIdentityInForm39 ∧
  source.applicationIdentity = workflow.application.identity.applicationIdentity ∧
  0 < source.complainantIdentity ∧
  source.complainantIdentity = workflow.notice.identity.complainantIdentity ∧
  source.complainantIdentity = source.complainantIdentityInForm39 ∧
  source.complainantIdentity = source.complainantIdentityInForwardedCopy ∧
  0 < source.respondentIdentity ∧
  source.respondentIdentity = workflow.notice.identity.respondentIdentity ∧
  source.respondentIdentity = source.respondentIdentityInForm39 ∧
  source.respondentIdentity = source.respondentIdentityInForwardedCopy ∧
  0 < source.applicantIdentity ∧
  source.applicantIdentity = workflow.notice.identity.applicantIdentity ∧
  source.applicantIdentity = source.applicantIdentityInForm39 ∧
  0 < source.protectionOrderIdentity ∧
  source.protectionOrderIdentity =
    workflow.notice.identity.existingProtectionOrderIdentity ∧
  source.protectionOrderIdentity = source.protectionOrderIdentityInForm39 ∧
  0 < source.form39Identity ∧
  source.form39Identity = workflow.notice.identity.form39Identity ∧
  source.form39Identity = source.form39IdentityInComplainantForwarding ∧
  source.form39Identity = source.form39IdentityInRespondentForwarding ∧
  0 < source.clerkIdentity ∧
  source.clerkIdentity = workflow.notice.identity.clerkIdentity ∧
  source.clerkIdentity = source.clerkIdentityInForm39 ∧
  source.clerkIdentity = source.clerkIdentityInComplainantForwarding ∧
  source.clerkIdentity = source.clerkIdentityInRespondentForwarding ∧
  0 < source.complainantForwardingRecordIdentity ∧
  0 < source.respondentForwardingRecordIdentity ∧
  source.complainantForwardingRecordIdentity ≠
    source.respondentForwardingRecordIdentity ∧
  source.complainantForwardingDeliveryMode =
    workflow.notice.complainantForwarding.deliveryMode ∧
  source.respondentForwardingDeliveryMode =
    workflow.notice.respondentForwarding.deliveryMode ∧
  source.form39SourceOriginRecorded ∧
  source.form39AuthenticityAssessmentRecorded ∧
  source.complainantCopySourceOriginRecorded ∧
  source.complainantCopyAuthenticityAssessmentRecorded ∧
  source.respondentCopySourceOriginRecorded ∧
  source.respondentCopyAuthenticityAssessmentRecorded ∧
  source.form39ArtifactMatchesCourtRecord ∧
  source.complainantCopyMatchesForwardingRecord ∧
  source.respondentCopyMatchesForwardingRecord ∧
  workflow.notice.complainantForwarding.recipientIdentity =
    source.complainantIdentity ∧
  workflow.notice.respondentForwarding.recipientIdentity =
    source.respondentIdentity

/-- Identity continuity for one appeal/review record. Regulation 33
requires a register entry for notices, outcomes and related court orders;
the same notice and outcome must be captured in the systems specified by
subregulation (3). -/
structure Regulation33RecordIdentityLink where
  registerIdentity : Nat
  matterIdentity : Nat
  matterIdentityInNotice : Nat
  matterIdentityInOutcome : Nat
  noticeIdentity : Nat
  noticeIdentityInRegister : Nat
  noticeIdentityOnICMS : Nat
  noticeIdentityInRepository : Nat
  outcomeIdentity : Nat
  outcomeIdentityInRegister : Nat
  outcomeIdentityInRepository : Nat
  relatedOrderIdentity : Option Nat
  relatedOrderIdentityInRegister : Option Nat
  outcomeOrderIdentity : Option Nat
  outcomeOrderIdentityOnICMS : Option Nat
  clerkIdentity : Nat
  registerMaintainerIdentity : Nat

def Regulation33RecordIdentityLinked (i : Regulation33RecordIdentityLink) : Prop :=
  0 < i.registerIdentity ∧
  0 < i.matterIdentity ∧
  0 < i.noticeIdentity ∧
  0 < i.outcomeIdentity ∧
  0 < i.clerkIdentity ∧
  i.clerkIdentity = i.registerMaintainerIdentity ∧
  (match i.relatedOrderIdentity with
   | some order => 0 < order
   | none => True) ∧
  (match i.outcomeOrderIdentity with
   | some order => 0 < order
   | none => True) ∧
  i.matterIdentity = i.matterIdentityInNotice ∧
  i.matterIdentity = i.matterIdentityInOutcome ∧
  i.noticeIdentity = i.noticeIdentityInRegister ∧
  i.noticeIdentity = i.noticeIdentityOnICMS ∧
  i.noticeIdentity = i.noticeIdentityInRepository ∧
  i.outcomeIdentity = i.outcomeIdentityInRegister ∧
  i.outcomeIdentity = i.outcomeIdentityInRepository ∧
  i.relatedOrderIdentity = i.relatedOrderIdentityInRegister ∧
  (i.outcomeOrderIdentity.isSome → i.outcomeOrderIdentityOnICMS = i.outcomeOrderIdentity) ∧
  i.clerkIdentity = i.registerMaintainerIdentity

/-- Regulation 33(1)–(3): the clerk maintains a register; notices, outcomes
and related orders are entered; notices and outcome records are captured
on ICMS and the repository; court orders on outcomes are also captured
on ICMS. The model distinguishes the register, ICMS and repository duties. -/
structure Regulation33AppealReviewRegister where
  identity : Regulation33RecordIdentityLink
  noticeIsAppealOrReviewNotice : Prop
  registerMaintainedByClerk : Prop
  noticeRecordedInRegister : Prop
  outcomeRecordedInRegister : Prop
  relatedCourtOrderRecordedInRegister : Prop
  noticeCapturedOnICMS : Prop
  outcomeCourtOrderCapturedOnICMS : Prop
  noticeUploadedToRepository : Prop
  outcomeUploadedToRepository : Prop

def Regulation33Compliant (r : Regulation33AppealReviewRegister) : Prop :=
  Regulation33RecordIdentityLinked r.identity ∧
  r.noticeIsAppealOrReviewNotice ∧
  r.registerMaintainedByClerk ∧
  r.noticeRecordedInRegister ∧
  r.outcomeRecordedInRegister ∧
  (r.identity.relatedOrderIdentity.isSome → r.relatedCourtOrderRecordedInRegister) ∧
  r.noticeCapturedOnICMS ∧
  (r.identity.outcomeOrderIdentity.isSome → r.outcomeCourtOrderCapturedOnICMS) ∧
  r.noticeUploadedToRepository ∧
  r.outcomeUploadedToRepository

/-- A finite register is more than a single compliant sample row: every
entry must satisfy Regulation 33, all entries must belong to the same
clerk-maintained register, and notice identities must be unique. -/
structure Regulation33RegisterCollection where
  registerIdentity : Nat
  entries : List Regulation33AppealReviewRegister
  clerkIdentity : Nat

def Regulation33RegisterCollectionCompliant
    (register : Regulation33RegisterCollection) : Prop :=
  0 < register.registerIdentity ∧
  0 < register.clerkIdentity ∧
  register.entries ≠ [] ∧
  (∀ entry, entry ∈ register.entries →
    (Regulation33Compliant entry ∧
     entry.identity.registerIdentity = register.registerIdentity ∧
     entry.identity.clerkIdentity = register.clerkIdentity)) ∧
  List.Nodup
    (register.entries.map fun entry => entry.identity.noticeIdentity) ∧
  List.Nodup
    (register.entries.map fun entry => entry.identity.outcomeIdentity)


/-- Documentary provenance for Regulation 33's appeal/review register,
ICMS and repository records. Related court-order evidence is conditional:
an absent related order is represented as none, not a fabricated record. -/
structure Regulation33RegisterSourceEvidence where
  registerIdentity : Nat
  registerIdentityInRecord : Nat
  noticeRegisterIdentityInRecord : Nat
  outcomeRegisterIdentityInRecord : Nat
  relatedOrderRegisterIdentityInRecord : Option Nat
  noticeDocumentIdentity : Nat
  noticeDocumentIdentityInRegister : Nat
  noticeArtifactIdentity : Nat
  noticeArtifactIdentityInRegister : Nat
  outcomeDocumentIdentity : Nat
  outcomeDocumentIdentityInRegister : Nat
  outcomeArtifactIdentity : Nat
  outcomeArtifactIdentityInRegister : Nat
  relatedOrderDocumentIdentity : Option Nat
  relatedOrderDocumentIdentityInRegister : Option Nat
  relatedOrderIdentityInDocument : Option Nat
  relatedOrderArtifactIdentity : Option Nat
  relatedOrderArtifactIdentityInRegister : Option Nat
  relatedOrderIdentityInArtifact : Option Nat
  noticeRegisterRecordIdentity : Nat
  outcomeRegisterRecordIdentity : Nat
  relatedOrderRegisterRecordIdentity : Option Nat
  noticeICMSCaptureRecordIdentity : Nat
  noticeICMSCaptureArtifactIdentity : Nat
  noticeICMSCaptureArtifactIdentityInRecord : Nat
  noticeICMSCaptureSourceArtifactIdentity : Nat
  outcomeOrderICMSCaptureRecordIdentity : Option Nat
  outcomeOrderICMSCaptureArtifactIdentity : Option Nat
  outcomeOrderICMSCaptureArtifactIdentityInRecord : Option Nat
  outcomeOrderICMSCaptureSourceArtifactIdentity : Option Nat
  noticeRepositoryUploadRecordIdentity : Nat
  noticeRepositoryUploadArtifactIdentity : Nat
  noticeRepositoryUploadArtifactIdentityInRecord : Nat
  noticeRepositoryUploadSourceArtifactIdentity : Nat
  outcomeRepositoryUploadRecordIdentity : Nat
  outcomeRepositoryUploadArtifactIdentity : Nat
  outcomeRepositoryUploadArtifactIdentityInRecord : Nat
  outcomeRepositoryUploadSourceArtifactIdentity : Nat
  matterIdentity : Nat
  noticeIdentity : Nat
  outcomeIdentity : Nat
  relatedOrderIdentity : Option Nat
  outcomeOrderIdentity : Option Nat
  clerkIdentity : Nat
  registerMaintainerIdentity : Nat
  noticeSourceOriginRecorded : Prop
  noticeAuthenticityAssessmentRecorded : Prop
  outcomeSourceOriginRecorded : Prop
  outcomeAuthenticityAssessmentRecorded : Prop
  relatedOrderSourceOriginRecorded : Prop
  relatedOrderAuthenticityAssessmentRecorded : Prop
  registerSourceOriginRecorded : Prop
  icmsCaptureSourceOriginRecorded : Prop
  repositoryUploadSourceOriginRecorded : Prop
  noticeArtifactMatchesRegister : Prop
  outcomeArtifactMatchesRegister : Prop
  relatedOrderArtifactMatchesRegister : Prop
  noticeMatchesICMSAndRepository : Prop
  outcomeMatchesRepository : Prop
  outcomeOrderMatchesICMS : Prop

def Regulation33RegisterSourceEvidenceLinked
    (register : Regulation33AppealReviewRegister)
    (source : Regulation33RegisterSourceEvidence) : Prop :=
  Regulation33Compliant register ∧
  0 < source.registerIdentity ∧
  source.registerIdentity = register.identity.registerIdentity ∧
  source.registerIdentity = source.registerIdentityInRecord ∧
  source.noticeRegisterIdentityInRecord = source.registerIdentity ∧
  source.outcomeRegisterIdentityInRecord = source.registerIdentity ∧
  0 < source.noticeDocumentIdentity ∧
  source.noticeDocumentIdentity = source.noticeDocumentIdentityInRegister ∧
  0 < source.noticeArtifactIdentity ∧
  source.noticeArtifactIdentity = source.noticeArtifactIdentityInRegister ∧
  0 < source.outcomeDocumentIdentity ∧
  source.outcomeDocumentIdentity = source.outcomeDocumentIdentityInRegister ∧
  0 < source.outcomeArtifactIdentity ∧
  source.outcomeArtifactIdentity = source.outcomeArtifactIdentityInRegister ∧
  0 < source.noticeRegisterRecordIdentity ∧
  0 < source.outcomeRegisterRecordIdentity ∧
  source.noticeRegisterRecordIdentity ≠ source.outcomeRegisterRecordIdentity ∧
  source.noticeArtifactIdentity ≠ source.outcomeArtifactIdentity ∧
  0 < source.noticeICMSCaptureRecordIdentity ∧
  0 < source.noticeICMSCaptureArtifactIdentity ∧
  source.noticeICMSCaptureArtifactIdentity =
    source.noticeICMSCaptureArtifactIdentityInRecord ∧
  source.noticeICMSCaptureSourceArtifactIdentity =
    source.noticeArtifactIdentity ∧
  0 < source.noticeRepositoryUploadRecordIdentity ∧
  0 < source.noticeRepositoryUploadArtifactIdentity ∧
  source.noticeRepositoryUploadArtifactIdentity =
    source.noticeRepositoryUploadArtifactIdentityInRecord ∧
  source.noticeRepositoryUploadSourceArtifactIdentity =
    source.noticeArtifactIdentity ∧
  0 < source.outcomeRepositoryUploadRecordIdentity ∧
  0 < source.outcomeRepositoryUploadArtifactIdentity ∧
  source.outcomeRepositoryUploadArtifactIdentity =
    source.outcomeRepositoryUploadArtifactIdentityInRecord ∧
  source.outcomeRepositoryUploadSourceArtifactIdentity =
    source.outcomeArtifactIdentity ∧
  source.noticeRepositoryUploadRecordIdentity ≠
    source.outcomeRepositoryUploadRecordIdentity ∧
  source.matterIdentity = register.identity.matterIdentity ∧
  source.noticeIdentity = register.identity.noticeIdentity ∧
  source.outcomeIdentity = register.identity.outcomeIdentity ∧
  source.relatedOrderIdentity = register.identity.relatedOrderIdentity ∧
  source.outcomeOrderIdentity = register.identity.outcomeOrderIdentity ∧
  source.clerkIdentity = register.identity.clerkIdentity ∧
  source.registerMaintainerIdentity = register.identity.registerMaintainerIdentity ∧
  source.noticeSourceOriginRecorded ∧
  source.noticeAuthenticityAssessmentRecorded ∧
  source.outcomeSourceOriginRecorded ∧
  source.outcomeAuthenticityAssessmentRecorded ∧
  source.registerSourceOriginRecorded ∧
  source.icmsCaptureSourceOriginRecorded ∧
  source.repositoryUploadSourceOriginRecorded ∧
  source.noticeArtifactMatchesRegister ∧
  source.outcomeArtifactMatchesRegister ∧
  source.noticeMatchesICMSAndRepository ∧
  source.outcomeMatchesRepository ∧
  (register.identity.relatedOrderIdentity.isSome →
    (source.relatedOrderDocumentIdentity.isSome ∧
     source.relatedOrderArtifactIdentity.isSome ∧
     source.relatedOrderRegisterRecordIdentity.isSome ∧
     source.relatedOrderIdentityInDocument = register.identity.relatedOrderIdentity ∧
     source.relatedOrderIdentityInArtifact = register.identity.relatedOrderIdentity ∧
     source.relatedOrderDocumentIdentity = source.relatedOrderDocumentIdentityInRegister ∧
     source.relatedOrderArtifactIdentity = source.relatedOrderArtifactIdentityInRegister ∧
     source.relatedOrderRegisterRecordIdentity.isSome ∧
     source.relatedOrderRegisterIdentityInRecord = some source.registerIdentity ∧
     source.relatedOrderArtifactIdentity ≠ some source.noticeArtifactIdentity ∧
     source.relatedOrderArtifactIdentity ≠ some source.outcomeArtifactIdentity ∧
     source.relatedOrderRegisterRecordIdentity ≠
       some source.noticeRegisterRecordIdentity ∧
     source.relatedOrderRegisterRecordIdentity ≠
       some source.outcomeRegisterRecordIdentity ∧
     source.relatedOrderSourceOriginRecorded ∧
     source.relatedOrderAuthenticityAssessmentRecorded ∧
     source.relatedOrderArtifactMatchesRegister)) ∧
  (register.identity.relatedOrderIdentity.isNone →
    (source.relatedOrderDocumentIdentity = none ∧
     source.relatedOrderDocumentIdentityInRegister = none ∧
     source.relatedOrderIdentityInDocument = none ∧
     source.relatedOrderArtifactIdentity = none ∧
     source.relatedOrderArtifactIdentityInRegister = none ∧
     source.relatedOrderIdentityInArtifact = none ∧
     source.relatedOrderRegisterRecordIdentity = none ∧
     source.relatedOrderRegisterIdentityInRecord = none ∧
     ¬ source.relatedOrderSourceOriginRecorded ∧
     ¬ source.relatedOrderAuthenticityAssessmentRecorded ∧
     ¬ source.relatedOrderArtifactMatchesRegister)) ∧
  (register.identity.outcomeOrderIdentity.isSome →
    (source.outcomeOrderICMSCaptureRecordIdentity.isSome ∧
     source.outcomeOrderICMSCaptureArtifactIdentity.isSome ∧
     source.outcomeOrderICMSCaptureArtifactIdentity =
       source.outcomeOrderICMSCaptureArtifactIdentityInRecord ∧
     source.outcomeOrderICMSCaptureSourceArtifactIdentity =
       source.relatedOrderArtifactIdentity ∧
     source.outcomeOrderMatchesICMS)) ∧
  (register.identity.outcomeOrderIdentity.isNone →
    (source.outcomeOrderICMSCaptureRecordIdentity = none ∧
     source.outcomeOrderICMSCaptureArtifactIdentity = none ∧
     source.outcomeOrderICMSCaptureArtifactIdentityInRecord = none ∧
     source.outcomeOrderICMSCaptureSourceArtifactIdentity = none))

/-- Regulation 34(1) is a discretionary power: after considering such
proof as it requires, the court may direct the State to pay service costs
where the complainant, respondent or both lack means at the time service
is required. Eligibility does not compel an order. -/
structure Regulation34FinancialAssistance where
  complainantLacksMeansAtTimeServiceRequired : Prop
  respondentLacksMeansAtTimeServiceRequired : Prop
  courtConsidersProofItRequires : Prop
  courtSatisfiedPartyLacksMeans : Prop
  serviceCostsIdentified : Prop
  financialAssistanceOrderMade : Prop
  courtOrdersStateToPayServiceCosts : Prop
  witnessFinancialAssistanceInIssue : Prop
  witnessAssistanceGovernedByMagistratesCourtsAct : Prop

def Regulation34Compliant (a : Regulation34FinancialAssistance) : Prop :=
  (a.financialAssistanceOrderMade →
    ((a.complainantLacksMeansAtTimeServiceRequired ∨
      a.respondentLacksMeansAtTimeServiceRequired) ∧
     a.courtConsidersProofItRequires ∧
     a.courtSatisfiedPartyLacksMeans ∧
     a.serviceCostsIdentified ∧
     a.courtOrdersStateToPayServiceCosts)) ∧
  (a.witnessFinancialAssistanceInIssue →
    a.witnessAssistanceGovernedByMagistratesCourtsAct)



/-- Source provenance for any Regulation 34 State-service-costs order.
The order and cost evidence are conditional on an order actually being made;
no order or payment record is fabricated for a discretionary decision not
to grant assistance. -/
structure Regulation34FinancialAssistanceIdentityLink where
  caseIdentity : Nat
  serviceEventIdentity : Option Nat
  complainantIdentity : Nat
  respondentIdentity : Nat
  orderIdentity : Option Nat
  costEvidenceIdentity : Option Nat
  meansProofIdentity : Option Nat
  meansFindingSubjectIdentities : List Nat

structure Regulation34FinancialAssistanceJoin where
  assistance : Regulation34FinancialAssistance
  identity : Regulation34FinancialAssistanceIdentityLink

@[simp] def Regulation34OptionalIdentityPositive (identity : Option Nat) : Prop :=
  match identity with
  | some value => 0 < value
  | none => True

def Regulation34FinancialAssistanceIdentityLinked
    (join : Regulation34FinancialAssistanceJoin) : Prop :=
  0 < join.identity.caseIdentity ∧
  0 < join.identity.complainantIdentity ∧
  0 < join.identity.respondentIdentity ∧
  Regulation34OptionalIdentityPositive join.identity.serviceEventIdentity ∧
  Regulation34OptionalIdentityPositive join.identity.orderIdentity ∧
  Regulation34OptionalIdentityPositive join.identity.costEvidenceIdentity ∧
  Regulation34OptionalIdentityPositive join.identity.meansProofIdentity ∧
  List.Nodup join.identity.meansFindingSubjectIdentities ∧
  (join.assistance.complainantLacksMeansAtTimeServiceRequired ↔
    join.identity.complainantIdentity ∈ join.identity.meansFindingSubjectIdentities) ∧
  (join.assistance.respondentLacksMeansAtTimeServiceRequired ↔
    join.identity.respondentIdentity ∈ join.identity.meansFindingSubjectIdentities) ∧
  (∀ subject, subject ∈ join.identity.meansFindingSubjectIdentities →
    subject = join.identity.complainantIdentity ∨
    subject = join.identity.respondentIdentity) ∧
  (join.assistance.financialAssistanceOrderMade →
    (join.identity.serviceEventIdentity.isSome ∧
     join.identity.orderIdentity.isSome ∧
     join.identity.costEvidenceIdentity.isSome ∧
     join.identity.meansProofIdentity.isSome)) ∧
  (¬ join.assistance.financialAssistanceOrderMade →
    join.identity.orderIdentity = none)

def Regulation34FinancialAssistanceJoinCompliant
    (join : Regulation34FinancialAssistanceJoin) : Prop :=
  Regulation34Compliant join.assistance ∧
  Regulation34FinancialAssistanceIdentityLinked join

structure Regulation34FinancialAssistanceSourceEvidence where
  caseIdentity : Nat
  serviceEventIdentity : Option Nat
  complainantIdentity : Nat
  respondentIdentity : Nat
  orderIdentity : Option Nat
  costEvidenceIdentity : Option Nat
  meansProofIdentity : Option Nat
  meansFindingSubjectIdentities : List Nat
  meansFindingSubjectIdentitiesInRecord : List Nat
  orderDocumentIdentity : Option Nat
  orderDocumentIdentityInCourtRecord : Option Nat
  orderIdentityInDocument : Option Nat
  orderArtifactIdentity : Option Nat
  orderArtifactIdentityInCourtRecord : Option Nat
  orderIdentityInCourtRecord : Option Nat
  orderIdentityInArtifact : Option Nat
  costEvidenceDocumentIdentity : Option Nat
  costEvidenceDocumentIdentityInCourtRecord : Option Nat
  costEvidenceIdentityInDocument : Option Nat
  costEvidenceArtifactIdentity : Option Nat
  costEvidenceArtifactIdentityInCourtRecord : Option Nat
  costEvidenceIdentityInCourtRecord : Option Nat
  costEvidenceIdentityInArtifact : Option Nat
  meansProofRecordIdentity : Option Nat
  meansProofIdentityInRecord : Option Nat
  meansProofIdentityInCourtRecord : Option Nat
  meansProofArtifactIdentity : Option Nat
  meansProofIdentityInArtifact : Option Nat
  courtOrderRecordIdentity : Option Nat
  orderSourceOriginRecorded : Prop
  orderAuthenticityAssessmentRecorded : Prop
  costEvidenceSourceOriginRecorded : Prop
  costEvidenceAuthenticityAssessmentRecorded : Prop
  meansProofSourceOriginRecorded : Prop
  meansProofAuthenticityAssessmentRecorded : Prop
  orderArtifactMatchesCourtRecord : Prop
  costEvidenceMatchesCourtRecord : Prop
  meansProofMatchesCourtRecord : Prop

def Regulation34FinancialAssistanceSourceEvidenceLinked
    (join : Regulation34FinancialAssistanceJoin)
    (source : Regulation34FinancialAssistanceSourceEvidence) : Prop :=
  Regulation34FinancialAssistanceJoinCompliant join ∧
  Regulation34OptionalIdentityPositive source.serviceEventIdentity ∧
  Regulation34OptionalIdentityPositive source.orderIdentity ∧
  Regulation34OptionalIdentityPositive source.costEvidenceIdentity ∧
  Regulation34OptionalIdentityPositive source.meansProofIdentity ∧
  Regulation34OptionalIdentityPositive source.orderDocumentIdentity ∧
  Regulation34OptionalIdentityPositive source.orderDocumentIdentityInCourtRecord ∧
  Regulation34OptionalIdentityPositive source.orderIdentityInDocument ∧
  Regulation34OptionalIdentityPositive source.orderArtifactIdentity ∧
  Regulation34OptionalIdentityPositive source.orderArtifactIdentityInCourtRecord ∧
  Regulation34OptionalIdentityPositive source.orderIdentityInCourtRecord ∧
  Regulation34OptionalIdentityPositive source.orderIdentityInArtifact ∧
  Regulation34OptionalIdentityPositive source.costEvidenceDocumentIdentity ∧
  Regulation34OptionalIdentityPositive source.costEvidenceDocumentIdentityInCourtRecord ∧
  Regulation34OptionalIdentityPositive source.costEvidenceIdentityInDocument ∧
  Regulation34OptionalIdentityPositive source.costEvidenceArtifactIdentity ∧
  Regulation34OptionalIdentityPositive source.costEvidenceArtifactIdentityInCourtRecord ∧
  Regulation34OptionalIdentityPositive source.costEvidenceIdentityInCourtRecord ∧
  Regulation34OptionalIdentityPositive source.costEvidenceIdentityInArtifact ∧
  Regulation34OptionalIdentityPositive source.meansProofRecordIdentity ∧
  Regulation34OptionalIdentityPositive source.meansProofIdentityInRecord ∧
  Regulation34OptionalIdentityPositive source.meansProofIdentityInCourtRecord ∧
  Regulation34OptionalIdentityPositive source.meansProofArtifactIdentity ∧
  Regulation34OptionalIdentityPositive source.meansProofIdentityInArtifact ∧
  Regulation34OptionalIdentityPositive source.courtOrderRecordIdentity ∧
  source.caseIdentity = join.identity.caseIdentity ∧
  source.serviceEventIdentity = join.identity.serviceEventIdentity ∧
  source.complainantIdentity = join.identity.complainantIdentity ∧
  source.respondentIdentity = join.identity.respondentIdentity ∧
  source.orderIdentity = join.identity.orderIdentity ∧
  source.costEvidenceIdentity = join.identity.costEvidenceIdentity ∧
  source.meansProofIdentity = join.identity.meansProofIdentity ∧
  source.meansFindingSubjectIdentities =
    join.identity.meansFindingSubjectIdentities ∧
  source.meansFindingSubjectIdentities =
    source.meansFindingSubjectIdentitiesInRecord ∧
  (join.assistance.financialAssistanceOrderMade →
    (source.serviceEventIdentity.isSome ∧
     source.orderDocumentIdentity.isSome ∧
     source.orderDocumentIdentity = source.orderDocumentIdentityInCourtRecord ∧
     source.orderIdentityInDocument = source.orderIdentity ∧
     source.orderIdentityInCourtRecord = source.orderIdentity ∧
     source.orderArtifactIdentity.isSome ∧
     source.orderArtifactIdentity = source.orderArtifactIdentityInCourtRecord ∧
     source.orderIdentityInArtifact = source.orderIdentity ∧
     source.costEvidenceDocumentIdentity.isSome ∧
     source.costEvidenceDocumentIdentity =
       source.costEvidenceDocumentIdentityInCourtRecord ∧
     source.costEvidenceIdentityInDocument = source.costEvidenceIdentity ∧
     source.costEvidenceIdentityInCourtRecord = source.costEvidenceIdentity ∧
     source.costEvidenceArtifactIdentity.isSome ∧
     source.costEvidenceArtifactIdentity =
       source.costEvidenceArtifactIdentityInCourtRecord ∧
     source.costEvidenceIdentityInArtifact = source.costEvidenceIdentity ∧
     source.meansProofRecordIdentity.isSome ∧
     source.meansProofIdentityInRecord = source.meansProofIdentity ∧
     source.meansProofIdentityInCourtRecord = source.meansProofIdentity ∧
     source.meansProofArtifactIdentity.isSome ∧
     source.meansProofIdentityInArtifact = source.meansProofIdentity ∧
     source.courtOrderRecordIdentity.isSome ∧
     source.orderSourceOriginRecorded ∧
     source.orderAuthenticityAssessmentRecorded ∧
     source.costEvidenceSourceOriginRecorded ∧
     source.costEvidenceAuthenticityAssessmentRecorded ∧
     source.meansProofSourceOriginRecorded ∧
     source.meansProofAuthenticityAssessmentRecorded ∧
     source.orderArtifactMatchesCourtRecord ∧
     source.costEvidenceMatchesCourtRecord ∧
     source.meansProofMatchesCourtRecord ∧
     source.orderArtifactIdentity ≠ source.costEvidenceArtifactIdentity ∧
     source.orderArtifactIdentity ≠ source.meansProofArtifactIdentity ∧
     source.costEvidenceArtifactIdentity ≠ source.meansProofArtifactIdentity)) ∧
  (¬ join.assistance.financialAssistanceOrderMade →
    (source.orderDocumentIdentity = none ∧
     source.orderDocumentIdentityInCourtRecord = none ∧
     source.orderIdentityInDocument = none ∧
     source.orderArtifactIdentity = none ∧
     source.orderArtifactIdentityInCourtRecord = none ∧
     source.orderIdentityInCourtRecord = none ∧
     source.orderIdentityInArtifact = none ∧
     source.courtOrderRecordIdentity = none ∧
     ¬ source.orderSourceOriginRecorded ∧
     ¬ source.orderAuthenticityAssessmentRecorded ∧
     ¬ source.orderArtifactMatchesCourtRecord))

/-- Regulation 34(2) imports the Magistrates' Courts Act witness
financial-assistance regime. Section 51bis distinguishes the witness from
a person necessarily required to accompany a witness because of youth or
infirmity (including infirmity due to old age). The tariff is represented
as an evidenced, versioned external instrument rather than a hard-coded
amount. -/
inductive Regulation34WitnessAllowanceClaimant where
  | witness
  | necessaryCompanion
  deriving DecidableEq, Repr

structure Regulation34WitnessAllowanceEvent where
  caseIdentity : Nat
  proceedingIdentity : Nat
  /-- Stable calendar-date key for the witness attendance to which the tariff applies. -/
  attendanceDateIdentity : Nat
  proceedingIsCivilMatter : Prop
  witnessIdentity : Nat
  claimantIdentity : Nat
  claimantKind : Regulation34WitnessAllowanceClaimant
  witnessAttendedDVAProceeding : Prop
  companionNecessarilyRequired : Prop
  witnessYouthOrInfirmityGround : Prop
  courtTariffDecisionRecorded : Prop
  prescribedTariffAmount : Nat
  courtOrderedNoAllowance : Prop
  courtOrderedOnlyPortion : Prop
  allowedAllowanceAmount : Nat

def Regulation34WitnessAllowanceCompliant
    (event : Regulation34WitnessAllowanceEvent) : Prop :=
  0 < event.caseIdentity ∧
  0 < event.proceedingIdentity ∧
  0 < event.attendanceDateIdentity ∧
  event.proceedingIsCivilMatter ∧
  0 < event.witnessIdentity ∧
  0 < event.claimantIdentity ∧
  event.witnessAttendedDVAProceeding ∧
  event.courtTariffDecisionRecorded ∧
  (match event.claimantKind with
   | .witness =>
       event.claimantIdentity = event.witnessIdentity ∧
       ¬ event.companionNecessarilyRequired
   | .necessaryCompanion =>
       event.claimantIdentity ≠ event.witnessIdentity ∧
       event.companionNecessarilyRequired ∧
       event.witnessYouthOrInfirmityGround) ∧
  ¬ (event.courtOrderedNoAllowance ∧ event.courtOrderedOnlyPortion) ∧
  (event.courtOrderedNoAllowance →
    event.allowedAllowanceAmount = 0) ∧
  (event.courtOrderedOnlyPortion →
    (0 < event.allowedAllowanceAmount ∧
     event.allowedAllowanceAmount < event.prescribedTariffAmount)) ∧
  (¬ event.courtOrderedNoAllowance →
    ¬ event.courtOrderedOnlyPortion →
      event.allowedAllowanceAmount = event.prescribedTariffAmount) ∧
  event.allowedAllowanceAmount ≤ event.prescribedTariffAmount

/-- Evidence for the tariff actually applicable to the witness claim.
This model deliberately does not assume that a historical Gazette tariff
remains current. -/
structure Regulation34WitnessAllowanceSourceEvidence where
  caseIdentity : Nat
  proceedingIdentity : Nat
  /-- Date key carried by the source record's tariff-effective-date assessment. -/
  attendanceDateIdentity : Nat
  witnessIdentity : Nat
  claimantIdentity : Nat
  tariffInstrumentIdentity : Nat
  tariffProvisionIdentity : Nat
  tariffInstrumentIdentityInRecord : Nat
  tariffProvisionIdentityInRecord : Nat
  prescribedTariffAmount : Nat
  sourceLocatorRecorded : Prop
  sourceOriginRecorded : Prop
  authenticityAssessmentRecorded : Prop
  effectiveAtAttendanceDate : Prop
  sourceInstrumentIsSection51bisTariff : Prop

def Regulation34WitnessAllowanceSourceEvidenceLinked
    (event : Regulation34WitnessAllowanceEvent)
    (source : Regulation34WitnessAllowanceSourceEvidence) : Prop :=
  Regulation34WitnessAllowanceCompliant event ∧
  0 < source.caseIdentity ∧
  source.caseIdentity = event.caseIdentity ∧
  0 < source.proceedingIdentity ∧
  source.proceedingIdentity = event.proceedingIdentity ∧
  0 < source.attendanceDateIdentity ∧
  source.attendanceDateIdentity = event.attendanceDateIdentity ∧
  0 < source.witnessIdentity ∧
  source.witnessIdentity = event.witnessIdentity ∧
  0 < source.claimantIdentity ∧
  source.claimantIdentity = event.claimantIdentity ∧
  0 < source.tariffInstrumentIdentity ∧
  source.tariffInstrumentIdentity = source.tariffInstrumentIdentityInRecord ∧
  0 < source.tariffProvisionIdentity ∧
  source.tariffProvisionIdentity = source.tariffProvisionIdentityInRecord ∧
  source.prescribedTariffAmount = event.prescribedTariffAmount ∧
  source.sourceLocatorRecorded ∧
  source.sourceOriginRecorded ∧
  source.authenticityAssessmentRecorded ∧
  source.effectiveAtAttendanceDate ∧
  source.sourceInstrumentIsSection51bisTariff

/-- Regulation 35 imports the 2017 legal-aid regulations for the listed
protected classes, insofar as applicable to DVA proceedings. -/
structure Regulation35LegalAidScope where
  complainantCovered : Prop
  respondentCovered : Prop
  personWithDisabilityCovered : Prop
  olderPersonCovered : Prop
  childCovered : Prop
  legalAidRegulations2017ApplyInsofarRelevant : Prop

def Regulation35Compliant (a : Regulation35LegalAidScope) : Prop :=
  a.legalAidRegulations2017ApplyInsofarRelevant ∧
  a.complainantCovered ∧ a.respondentCovered ∧
  a.personWithDisabilityCovered ∧ a.olderPersonCovered ∧ a.childCovered

/-- Case-level subject classification for Regulation 35. A single person
may occupy more than one statutory class; identity, rather than class,
is the unit of person uniqueness. -/
structure Regulation35PersonScope where
  personIdentity : Nat
  isComplainant : Prop
  isRespondent : Prop
  isPersonWithDisability : Prop
  isOlderPerson : Prop
  isChild : Prop
  /-- Legal Aid Regulation 13(2)'s distinct "over 60" gateway; this is
  not interchangeable with the DVA-defined older-person class. -/
  personOver60 : Prop
  legalAidRegulations2017Apply : Prop

structure Regulation35CaseScope where
  caseIdentity : Nat
  persons : List Regulation35PersonScope

def Regulation35PersonScopeCompliant (person : Regulation35PersonScope) : Prop :=
  0 < person.personIdentity ∧
  (person.isComplainant ∨ person.isRespondent ∨
   person.isPersonWithDisability ∨ person.isOlderPerson ∨ person.isChild) ∧
  person.legalAidRegulations2017Apply

def Regulation35CaseScopeCompliant (scope : Regulation35CaseScope) : Prop :=
  0 < scope.caseIdentity ∧
  scope.persons ≠ [] ∧
  (∀ person, person ∈ scope.persons →
    Regulation35PersonScopeCompliant person) ∧
  List.Nodup (scope.persons.map fun person => person.personIdentity)

/-- The imported Legal Aid Regulations distinguish an initial
consultation from representation at a court hearing. Regulation 13 uses
"may": satisfying the modelled conditions makes a grant permissible; it
does not compel Legal Aid South Africa to grant assistance. -/
inductive Regulation35LegalAidPurpose where
  | initialConsultation
  | courtHearingRepresentation
  deriving DecidableEq, Repr

structure Regulation35LegalAidApplication where
  caseIdentity : Nat
  applicantIdentity : Nat
  purpose : Regulation35LegalAidPurpose
  domesticViolenceMatter : Prop
  proceedingIsCivilMatter : Prop
  applicationReceivedDate : String
  applicationReceivedDateEvidenceIdentity : Nat
  applicationReceivedDateISO8601Verified : Prop
  applicationReceivedDateSourceLocator : String
  applicationReceivedDateSourceOriginRecorded : Prop
  applicationReceivedDateAuthenticityAssessed : Prop
  adviceOnRights : Prop
  adviceOnProcedure : Prop
  adviceOnProspects : Prop
  claimOrDefenceGoodProspects : Prop
  opposingPartyRepresentedByPractitionerOrIsPractitioner : Prop
  applicantOver60 : Prop
  applicantDisabled : Prop

/-- The legal-aid applicant must be one of the persons identified in the
Regulation 35 case scope. The age-over-60 and disability gateways in
Legal Aid Regulation 13(2)(b)(ii) are represented separately from the
Domestic Violence Regulations' "older person" class. -/
def Regulation35LegalAidApplicationLinked
    (scope : Regulation35CaseScope)
    (application : Regulation35LegalAidApplication) : Prop :=
  Regulation35CaseScopeCompliant scope ∧
  0 < application.caseIdentity ∧
  application.caseIdentity = scope.caseIdentity ∧
  0 < application.applicantIdentity ∧
  (∃ person, person ∈ scope.persons ∧
    person.personIdentity = application.applicantIdentity ∧
    (match application.purpose with
     | .initialConsultation => True
     | .courtHearingRepresentation =>
         (application.applicantOver60 → person.personOver60) ∧
         (application.applicantDisabled → person.isPersonWithDisability))) ∧
  application.domesticViolenceMatter ∧
  (match application.purpose with
   | .initialConsultation =>
       application.adviceOnRights ∧
       application.adviceOnProcedure ∧
       application.adviceOnProspects
   | .courtHearingRepresentation =>
       application.claimOrDefenceGoodProspects ∧
       (application.opposingPartyRepresentedByPractitionerOrIsPractitioner ∨
        application.applicantOver60 ∨ application.applicantDisabled))

/-- Legal Aid Regulation 9(1), as amended in 2021, supplies the
general civil-matter merits, enforceability and resource gates. Regulation
9(3)(c) removes the requirement for a merit report in a domestic-violence
matter pursued to protect a child's best interests; it does not remove the
other Regulation 9(1) criteria. -/
structure Regulation35CivilLegalAidAssessment where
  caseIdentity : Nat
  applicantIdentity : Nat
  domesticViolenceMatter : Prop
  civilMatter : Prop
  waitingPeriodApplied : Prop
  civilProceedingInvolvesChild : Prop
  childMatterPriorityApplied : Prop
  protectionOfChildBestInterests : Prop
  protectedChildIdentity : Option Nat
  goodProspectsOfSuccess : Prop
  goodProspectsOfEnforcement : Prop
  necessaryResourcesAvailable : Prop
  meritReportApplicable : Prop
  writtenMeritReportRequired : Prop
  writtenMeritReportPrepared : Prop

def Regulation35CivilLegalAidAssessmentCompliant
    (assessment : Regulation35CivilLegalAidAssessment) : Prop :=
  0 < assessment.caseIdentity ∧
  0 < assessment.applicantIdentity ∧
  assessment.domesticViolenceMatter ∧
  assessment.civilMatter ∧
  (assessment.protectionOfChildBestInterests →
    assessment.civilProceedingInvolvesChild) ∧
  (assessment.waitingPeriodApplied ∧
      assessment.civilProceedingInvolvesChild →
    assessment.childMatterPriorityApplied) ∧
  assessment.goodProspectsOfSuccess ∧
  assessment.goodProspectsOfEnforcement ∧
  assessment.necessaryResourcesAvailable ∧
  (assessment.protectionOfChildBestInterests →
    (¬ assessment.writtenMeritReportRequired ∧
     ∃ childIdentity, assessment.protectedChildIdentity = some childIdentity ∧
       0 < childIdentity)) ∧
  (¬ assessment.protectionOfChildBestInterests →
    assessment.protectedChildIdentity = none) ∧
  (¬ assessment.protectionOfChildBestInterests ∧
      assessment.meritReportApplicable →
    assessment.writtenMeritReportRequired) ∧
  (assessment.writtenMeritReportRequired →
    (assessment.meritReportApplicable ∧
     assessment.writtenMeritReportPrepared))

/-- Join the general Regulation 9 civil-merits assessment to the exact
Regulation 13 applicant and case. -/
def Regulation35CivilLegalAidAssessmentLinked
    (scope : Regulation35CaseScope)
    (application : Regulation35LegalAidApplication)
    (assessment : Regulation35CivilLegalAidAssessment) : Prop :=
  Regulation35LegalAidApplicationLinked scope application ∧
  Regulation35CivilLegalAidAssessmentCompliant assessment ∧
  application.proceedingIsCivilMatter ∧
  assessment.caseIdentity = application.caseIdentity ∧
  assessment.applicantIdentity = application.applicantIdentity ∧
  (assessment.protectionOfChildBestInterests →
    (∃ child, child ∈ scope.persons ∧
      child.personIdentity = assessment.protectedChildIdentity.getD 0 ∧
      child.isChild)) ∧
  (assessment.civilProceedingInvolvesChild →
    ∃ child, child ∈ scope.persons ∧ child.isChild)

/-- Legal Aid Regulation 11(12) limits a person to one civil legal-aid
matter at a time unless Legal Aid South Africa approves more than one and is
satisfied that the cases have good prospects and their costs are justified
by the benefit to the applicant. -/
structure Regulation35ConcurrentCivilMatterDecision where
  caseIdentity : Nat
  applicantIdentity : Nat
  primaryDVAMatterIdentity : Nat
  activeCivilMatterIdentities : List Nat
  approvalIdentity : Option Nat
  approvalIdentityInRecord : Option Nat
  approvalRecorded : Prop
  allMattersHaveGoodProspects : Prop
  aggregateCostsJustifiedByBenefit : Prop

def Regulation35ConcurrentCivilMatterDecisionCompliant
    (decision : Regulation35ConcurrentCivilMatterDecision) : Prop :=
  0 < decision.caseIdentity ∧
  0 < decision.applicantIdentity ∧
  0 < decision.primaryDVAMatterIdentity ∧
  decision.activeCivilMatterIdentities ≠ [] ∧
  List.Nodup decision.activeCivilMatterIdentities ∧
  decision.primaryDVAMatterIdentity ∈ decision.activeCivilMatterIdentities ∧
  (∀ matterIdentity, matterIdentity ∈ decision.activeCivilMatterIdentities →
    0 < matterIdentity) ∧
  (1 < decision.activeCivilMatterIdentities.length →
    (∃ approval, decision.approvalIdentity = some approval ∧
      0 < approval ∧
      decision.approvalIdentityInRecord = some approval ∧
      decision.approvalRecorded ∧
      decision.allMattersHaveGoodProspects ∧
      decision.aggregateCostsJustifiedByBenefit))

def Regulation35ConcurrentCivilMatterDecisionLinked
    (scope : Regulation35CaseScope)
    (application : Regulation35LegalAidApplication)
    (decision : Regulation35ConcurrentCivilMatterDecision) : Prop :=
  Regulation35LegalAidApplicationLinked scope application ∧
  Regulation35ConcurrentCivilMatterDecisionCompliant decision ∧
  application.proceedingIsCivilMatter ∧
  decision.caseIdentity = application.caseIdentity ∧
  decision.applicantIdentity = application.applicantIdentity ∧
  decision.primaryDVAMatterIdentity = application.caseIdentity

/-- Legal Aid Regulation 11(1) bars civil legal aid where Legal Aid
South Africa considers that there is no substantial and identifiable
material benefit, subject to the impact-legal-services and equality-court
exceptions. Regulation 11(9) excludes a civil matter where the applicant is
entitled to representation at State Attorney or government-department
expense. These are grant gates, not declarations that every applicant must
receive legal aid. -/
structure Regulation35CivilLegalAidExclusionAssessment where
  caseIdentity : Nat
  applicantIdentity : Nat
  legalAidGrantMade : Prop
  substantialIdentifiableMaterialBenefit : Prop
  impactLegalServices : Prop
  equalityCourtLitigation : Prop
  entitledToStateAttorneyOrGovernmentDepartmentRepresentation : Prop

def Regulation35CivilLegalAidExclusionCompliant
    (assessment : Regulation35CivilLegalAidExclusionAssessment) : Prop :=
  0 < assessment.caseIdentity ∧
  0 < assessment.applicantIdentity ∧
  (assessment.legalAidGrantMade →
    ((assessment.substantialIdentifiableMaterialBenefit ∨
      assessment.impactLegalServices ∨
      assessment.equalityCourtLitigation) ∧
     ¬ assessment.entitledToStateAttorneyOrGovernmentDepartmentRepresentation))

def Regulation35CivilLegalAidExclusionLinked
    (application : Regulation35LegalAidApplication)
    (assessment : Regulation35CivilLegalAidExclusionAssessment) : Prop :=
  Regulation35CivilLegalAidExclusionCompliant assessment ∧
  application.proceedingIsCivilMatter ∧
  assessment.caseIdentity = application.caseIdentity ∧
  assessment.applicantIdentity = application.applicantIdentity

/-- Legal Aid Regulation 31, as amended in 2021, allows partial
subsidy for an applicant who fails the means test. Legal Aid South Africa
must consider the listed hardship/affordability factors and, for civil
matters, whether Regulation 9(1) is met. The factors are matters for
consideration, not automatic conjunctive eligibility conditions. -/
structure Regulation35PartialLegalAidAssessment where
  caseIdentity : Nat
  applicantIdentity : Nat
  partialAidDecisionMade : Prop
  meansTestFailed : Prop
  civilMatter : Prop
  substantialInjusticeIfNoAid : Prop
  canAffordOwnRepresentation : Prop
  canAdjustStandardOfLiving : Prop
  injusticeFactorConsidered : Prop
  affordabilityFactorConsidered : Prop
  livingStandardFactorConsidered : Prop
  regulation9CriteriaMet : Prop
  regulation9CriteriaConsidered : Prop
  partialAidGranted : Prop
  contributionScheduleIdentity : Option Nat

def Regulation35PartialLegalAidAssessmentCompliant
    (assessment : Regulation35PartialLegalAidAssessment) : Prop :=
  0 < assessment.caseIdentity ∧
  0 < assessment.applicantIdentity ∧
  (assessment.partialAidDecisionMade →
    (assessment.injusticeFactorConsidered ∧
     assessment.affordabilityFactorConsidered ∧
     assessment.livingStandardFactorConsidered ∧
     (assessment.civilMatter →
       assessment.regulation9CriteriaConsidered))) ∧
  (assessment.partialAidGranted →
    (assessment.partialAidDecisionMade ∧
     assessment.meansTestFailed ∧
     assessment.contributionScheduleIdentity.isSome))

def Regulation35PartialLegalAidAssessmentLinked
    (application : Regulation35LegalAidApplication)
    (assessment : Regulation35PartialLegalAidAssessment) : Prop :=
  Regulation35PartialLegalAidAssessmentCompliant assessment ∧
  (assessment.civilMatter ↔ application.proceedingIsCivilMatter) ∧
  assessment.caseIdentity = application.caseIdentity ∧
  assessment.applicantIdentity = application.applicantIdentity

/-- Legal Aid Regulation 31, as amended in 2021, permits partial subsidy
where the means test is not met. Regulation 32 contributions are paid monthly
in advance until cost recovery is complete, the criminal trial ceases, the
accused is convicted and sentenced to direct imprisonment, or a civil matter
is finalised. -/
structure Regulation35LegalAidContributionEvent where
  caseIdentity : Nat
  applicantIdentity : Nat
  /-- Identity of the contribution period governed by this schedule entry. -/
  contributionPeriodIdentity : Nat
  partialAidGranted : Prop
  contributionScheduleIdentity : Option Nat
  manualContributionAmount : Nat
  monthlyContributionsPaidInAdvance : Prop
  matterIsCivil : Prop
  matterIsCriminal : Prop
  costRecoveryPaidInFull : Prop
  criminalTrialCeased : Prop
  accusedConvictedAndDirectlyImprisoned : Prop
  civilMatterFinalised : Prop
  contributionsStopped : Prop
  circumstancesChanged : Prop
  contributionAmountAmended : Prop
  amendedContributionAmount : Option Nat
  courtOrderedLegalAid : Prop
  meansTestExceeded : Prop
  courtOrderProvidesForContribution : Prop

def Regulation35LegalAidContributionEventCompliant
    (event : Regulation35LegalAidContributionEvent) : Prop :=
  0 < event.caseIdentity ∧
  0 < event.applicantIdentity ∧
  0 < event.contributionPeriodIdentity ∧
  (event.matterIsCivil ∨ event.matterIsCriminal) ∧
  ¬ (event.matterIsCivil ∧ event.matterIsCriminal) ∧
  (event.partialAidGranted →
    (event.contributionScheduleIdentity.isSome ∧
     0 < event.manualContributionAmount ∧
     event.monthlyContributionsPaidInAdvance)) ∧
  (event.criminalTrialCeased →
    event.matterIsCriminal) ∧
  (event.accusedConvictedAndDirectlyImprisoned →
    event.matterIsCriminal) ∧
  (event.civilMatterFinalised →
    event.matterIsCivil) ∧
  ((event.costRecoveryPaidInFull ∨
    event.criminalTrialCeased ∨
    event.accusedConvictedAndDirectlyImprisoned ∨
    event.civilMatterFinalised) →
    event.contributionsStopped) ∧
  (event.contributionsStopped →
    (event.costRecoveryPaidInFull ∨
     event.criminalTrialCeased ∨
     event.accusedConvictedAndDirectlyImprisoned ∨
     event.civilMatterFinalised)) ∧
  (event.contributionAmountAmended →
    (event.circumstancesChanged ∧
     ∃ amount, event.amendedContributionAmount = some amount ∧
       0 < amount)) ∧
  (¬ event.contributionAmountAmended →
    event.amendedContributionAmount = none) ∧
  (event.courtOrderedLegalAid ∧ event.meansTestExceeded →
    event.courtOrderProvidesForContribution)

/-- Join the Regulation 32 contribution mechanism to the exact Regulation
31 partial-aid assessment, avoiding an unlinked contribution schedule. -/
structure Regulation35LegalAidContributionJoin where
  partialAidAssessment : Regulation35PartialLegalAidAssessment
  contributionEvent : Regulation35LegalAidContributionEvent

def Regulation35LegalAidContributionJoinCompliant
    (join : Regulation35LegalAidContributionJoin) : Prop :=
  Regulation35PartialLegalAidAssessmentCompliant join.partialAidAssessment ∧
  join.partialAidAssessment.partialAidGranted ∧
  Regulation35LegalAidContributionEventCompliant join.contributionEvent ∧
  join.contributionEvent.partialAidGranted ∧
  (join.contributionEvent.matterIsCivil ↔
    join.partialAidAssessment.civilMatter) ∧
  join.contributionEvent.caseIdentity =
    join.partialAidAssessment.caseIdentity ∧
  join.contributionEvent.applicantIdentity =
    join.partialAidAssessment.applicantIdentity ∧
  join.contributionEvent.contributionScheduleIdentity =
    join.partialAidAssessment.contributionScheduleIdentity

structure Regulation35LegalAidContributionSourceEvidence where
  caseIdentity : Nat
  applicantIdentity : Nat
  contributionPeriodIdentity : Nat
  contributionPeriodIdentityInManual : Nat
  contributionScheduleIdentity : Nat
  contributionScheduleIdentityInManual : Nat
  manualInstrumentIdentity : Nat
  manualInstrumentIdentityInRecord : Nat
  contributionAmount : Nat
  contributionAmountInManual : Nat
  sourceLocatorRecorded : Prop
  sourceOriginRecorded : Prop
  authenticityAssessmentRecorded : Prop
  effectiveForContributionPeriod : Prop

def Regulation35LegalAidContributionSourceEvidenceLinked
    (join : Regulation35LegalAidContributionJoin)
    (source : Regulation35LegalAidContributionSourceEvidence) : Prop :=
  Regulation35LegalAidContributionJoinCompliant join ∧
  0 < source.caseIdentity ∧
  source.caseIdentity = join.contributionEvent.caseIdentity ∧
  0 < source.applicantIdentity ∧
  source.applicantIdentity = join.contributionEvent.applicantIdentity ∧
  0 < source.contributionPeriodIdentity ∧
  source.contributionPeriodIdentity = join.contributionEvent.contributionPeriodIdentity ∧
  source.contributionPeriodIdentity = source.contributionPeriodIdentityInManual ∧
  0 < source.contributionScheduleIdentity ∧
  source.contributionScheduleIdentity =
    join.contributionEvent.contributionScheduleIdentity.getD 0 ∧
  source.contributionScheduleIdentity =
    source.contributionScheduleIdentityInManual ∧
  0 < source.manualInstrumentIdentity ∧
  source.manualInstrumentIdentity = source.manualInstrumentIdentityInRecord ∧
  0 < source.contributionAmount ∧
  source.contributionAmount = join.contributionEvent.manualContributionAmount ∧
  source.contributionAmount = source.contributionAmountInManual ∧
  source.sourceLocatorRecorded ∧
  source.sourceOriginRecorded ∧
  source.authenticityAssessmentRecorded ∧
  source.effectiveForContributionPeriod

/-- Reasons recognised by Legal Aid Regulation 33(3) for practitioner
withdrawal or termination. The final constructor preserves the regulation's
open-ended "may include" wording without treating the list as exhaustive. -/
inductive Regulation35PractitionerExitReason where
  | ethicalReason
  | ceasesToPractise
  | ceasesToBeAccredited
  | illHealthOrOtherImpossibility
  | failsToProceed
  | otherSpecifiedReason
  deriving DecidableEq, Repr

/-- Legal Aid Regulation 33 distinguishes discretionary recipient-conduct
termination, practitioner-mandate termination, policy/resource termination,
and mandatory civil withdrawal. -/
structure Regulation35LegalAidTerminationAssessment where
  caseIdentity : Nat
  applicantIdentity : Nat
  civilMatter : Prop
  trivialOrWithoutGroundsAndForAnnoyance : Prop
  noRealOrSubstantialBenefit : Prop
  legalCostsDisproportionateToRelief : Prop
  shouldNotHaveBeenGrantedForFinancialOrOtherReasons : Prop
  legalAidTerminated : Prop
  terminationReasonRecorded : Prop
  ceasesToQualifyUnderMeansTest : Prop
  failsToAppearWithoutGoodReasonAndWarrantIssued : Prop
  unreasonablyRefusesSettlement : Prop
  failsToPayContributionTimeously : Prop
  unreasonablyTerminatesPractitionerMandateWithoutGoodReason : Prop
  makesPractitionerMandateImpossible : Prop
  otherRecipientConductGroundForTermination : Prop
  recipientGivesJustCauseForPractitionerMandateTermination : Prop
  terminatedDueToPolicyOrResources : Prop
  recipientNotPrejudicedByPolicyOrResourceTermination : Prop
  practitionerMandateWithdrawnOrTerminated : Prop
  practitionerExitReasonRecorded : Prop
  practitionerExitReason : Option Regulation35PractitionerExitReason
  replacementPractitionerAppointed : Prop
  recipientContinuesToComply : Prop
  furtherPractitionerAppointedAfterRecipientTermination : Prop
  terminationFactsConsideredBeforeFurtherAppointment : Prop

def Regulation35LegalAidTerminationAssessmentCompliant
    (assessment : Regulation35LegalAidTerminationAssessment) : Prop :=
  0 < assessment.caseIdentity ∧
  0 < assessment.applicantIdentity ∧
  (assessment.civilMatter ∧
    (assessment.trivialOrWithoutGroundsAndForAnnoyance ∨
     assessment.noRealOrSubstantialBenefit ∨
     assessment.legalCostsDisproportionateToRelief ∨
     assessment.shouldNotHaveBeenGrantedForFinancialOrOtherReasons) →
    assessment.legalAidTerminated) ∧
  (assessment.legalAidTerminated →
    assessment.terminationReasonRecorded) ∧
  (assessment.terminatedDueToPolicyOrResources →
    (assessment.legalAidTerminated ∧
     assessment.recipientNotPrejudicedByPolicyOrResourceTermination)) ∧
  (assessment.practitionerMandateWithdrawnOrTerminated →
    (assessment.practitionerExitReasonRecorded ∧
     assessment.practitionerExitReason.isSome)) ∧
  (¬ assessment.practitionerMandateWithdrawnOrTerminated →
    assessment.practitionerExitReason = none) ∧
  (assessment.replacementPractitionerAppointed →
    (assessment.practitionerMandateWithdrawnOrTerminated ∧
     assessment.recipientContinuesToComply)) ∧
  (assessment.furtherPractitionerAppointedAfterRecipientTermination →
    (assessment.legalAidTerminated ∧
     assessment.terminationFactsConsideredBeforeFurtherAppointment))

def Regulation35LegalAidTerminationAssessmentLinked
    (application : Regulation35LegalAidApplication)
    (assessment : Regulation35LegalAidTerminationAssessment) : Prop :=
  Regulation35LegalAidTerminationAssessmentCompliant assessment ∧
  assessment.caseIdentity = application.caseIdentity ∧
  assessment.applicantIdentity = application.applicantIdentity

/-- General policy under Legal Aid Regulation 2, which remains
relevant to the Regulation 35 incorporation where the DVA proceeding is a
civil matter. The child-resident route is distinct from the ordinary
civil-applicant route and the exceptional non-resident route. -/
structure Regulation35LegalAidGeneralPolicy where
  caseIdentity : Nat
  applicantIdentity : Nat
  applicantIsNaturalPerson : Prop
  proceedingIsCivilMatter : Prop
  applicantIsChild : Prop
  applicantPhysicallyResidentInRepublic : Prop
  applicantCitizenOrPermanentResident : Prop
  qualifiesUnderApplicableLegalAidRules : Prop
  exceptionalCircumstancesForNonResident : Prop
  issuesJusticiableInRepublicCourt : Prop
  nonResidentQualificationInterpretationRecorded : Prop
  exceptionalNonResidentDecisionIdentity : Option Nat
  exceptionalNonResidentDecisionRecorded : Prop
  exceptionalNonResidentDecisionMadeByLegalAidSouthAfrica : Prop
  exceptionalNonResidentDecisionSourceLocator : String
  exceptionalNonResidentDecisionSourceOriginRecorded : Prop
  exceptionalNonResidentDecisionAuthenticityAssessed : Prop
  physicalPresenceFactuallyAssessedAtApplication : Prop
  legalEntitlementToResidenceNotConsidered : Prop

def Regulation35LegalAidGeneralPolicyLinked
    (scope : Regulation35CaseScope)
    (application : Regulation35LegalAidApplication)
    (policy : Regulation35LegalAidGeneralPolicy) : Prop :=
  Regulation35LegalAidApplicationLinked scope application ∧
  policy.caseIdentity = application.caseIdentity ∧
  policy.applicantIdentity = application.applicantIdentity ∧
  (policy.proceedingIsCivilMatter ↔ application.proceedingIsCivilMatter) ∧
  policy.applicantIsNaturalPerson ∧
  policy.physicalPresenceFactuallyAssessedAtApplication ∧
  policy.legalEntitlementToResidenceNotConsidered ∧
  (∃ person, person ∈ scope.persons ∧
    person.personIdentity = policy.applicantIdentity ∧
    person.isChild = policy.applicantIsChild) ∧
  (¬ policy.proceedingIsCivilMatter ∨
    (policy.applicantIsChild ∧
      policy.applicantPhysicallyResidentInRepublic) ∨
    (¬ policy.applicantIsChild ∧
      policy.applicantPhysicallyResidentInRepublic ∧
      policy.applicantCitizenOrPermanentResident ∧
      policy.qualifiesUnderApplicableLegalAidRules) ∨
    (¬ policy.applicantPhysicallyResidentInRepublic ∧
      policy.exceptionalCircumstancesForNonResident ∧
      policy.issuesJusticiableInRepublicCourt ∧
      policy.qualifiesUnderApplicableLegalAidRules ∧
      policy.nonResidentQualificationInterpretationRecorded ∧
      (∃ decisionIdentity,
        policy.exceptionalNonResidentDecisionIdentity = some decisionIdentity ∧
        0 < decisionIdentity ∧
        policy.exceptionalNonResidentDecisionRecorded ∧
        policy.exceptionalNonResidentDecisionMadeByLegalAidSouthAfrica ∧
        policy.exceptionalNonResidentDecisionSourceLocator ≠ "" ∧
        policy.exceptionalNonResidentDecisionSourceOriginRecorded ∧
        policy.exceptionalNonResidentDecisionAuthenticityAssessed)))

/-- Legal Aid South Africa's published means-test schedule effective
1 April 2026. The schedule is parameterised so later annual CPI revisions
can be represented by a new evidenced schedule rather than silently
reusing stale monetary limits. -/
structure Regulation35MeansTestSchedule where
  effectiveFrom : String
  individualMonthlyIncomeLimit : Nat
  householdMonthlyIncomeLimit : Nat
  movableAssetsLimitWithoutImmovableProperty : Nat
  combinedAssetsLimitWithImmovableProperty : Nat

structure Regulation35MeansTestScheduleSourceEvidence where
  sourceDocumentIdentity : Nat
  sourceArtifactIdentity : Nat
  sourceLocator : String
  effectiveFrom : String
  individualMonthlyIncomeLimit : Nat
  householdMonthlyIncomeLimit : Nat
  movableAssetsLimitWithoutImmovableProperty : Nat
  combinedAssetsLimitWithImmovableProperty : Nat
  annualCpiAdjustmentApplied : Prop
  thresholdsRoundedUpToNext100 : Prop
  effectiveFromFirstApril : Prop
  sourceOriginRecorded : Prop
  authenticityAssessed : Prop

def Regulation35MeansTestScheduleSourceCompliant
    (schedule : Regulation35MeansTestSchedule)
    (source : Regulation35MeansTestScheduleSourceEvidence) : Prop :=
  0 < source.sourceDocumentIdentity ∧
  0 < source.sourceArtifactIdentity ∧
  source.sourceLocator ≠ "" ∧
  source.effectiveFrom = "2026-04-01" ∧
  source.individualMonthlyIncomeLimit = 9400 ∧
  source.householdMonthlyIncomeLimit = 10200 ∧
  source.movableAssetsLimitWithoutImmovableProperty = 173300 ∧
  source.combinedAssetsLimitWithImmovableProperty = 812800 ∧
  source.annualCpiAdjustmentApplied ∧
  source.thresholdsRoundedUpToNext100 ∧
  source.effectiveFromFirstApril ∧
  source.sourceOriginRecorded ∧
  source.authenticityAssessed ∧
  schedule.effectiveFrom = source.effectiveFrom ∧
  schedule.individualMonthlyIncomeLimit = source.individualMonthlyIncomeLimit ∧
  schedule.householdMonthlyIncomeLimit = source.householdMonthlyIncomeLimit ∧
  schedule.movableAssetsLimitWithoutImmovableProperty =
    source.movableAssetsLimitWithoutImmovableProperty ∧
  schedule.combinedAssetsLimitWithImmovableProperty =
    source.combinedAssetsLimitWithImmovableProperty

/-- Regulation 27 means-test evidence for a DVA civil legal-aid
application. Household status and asset ownership select the applicable
thresholds. A property-owning applicant must reside in at least one owned
property unless Legal Aid South Africa decides otherwise. -/
structure Regulation35MeansTestAssessment where
  assessmentIdentity : Nat
  caseIdentity : Nat
  applicantIdentity : Nat
  incomeCalculationArtifactIdentity : Nat
  assetCalculationArtifactIdentity : Nat
  assessmentDate : String
  assessmentDateISO8601Verified : Prop
  isHouseholdMember : Prop
  netMonthlyIncomeAfterTax : Nat
  householdMonthlyIncomeAfterTax : Nat
  ownsImmovableProperty : Prop
  netMovableAssets : Nat
  combinedNetImmovableAndMovableAssets : Nat
  residesInOwnedImmovableProperty : Prop
  legalAidSAResidenceException : Prop
  legalAidSAResidenceExceptionDecisionIdentity : Option Nat
  legalAidSAResidenceExceptionDecisionRecorded : Prop
  legalAidSAResidenceExceptionMadeByLegalAidSouthAfrica : Prop
  legalAidSAResidenceExceptionSourceLocator : String
  legalAidSAResidenceExceptionSourceOriginRecorded : Prop
  legalAidSAResidenceExceptionAuthenticityAssessed : Prop
  childFamilyMeansTestRecorded : Prop
  householdStatusAssessmentRecorded : Prop
  incomeAssessmentRecorded : Prop
  assetAssessmentRecorded : Prop

def Regulation35MeansTestAssessmentLinked
    (scope : Regulation35CaseScope)
    (application : Regulation35LegalAidApplication)
    (policy : Regulation35LegalAidGeneralPolicy)
    (assessment : Regulation35MeansTestAssessment)
    (schedule : Regulation35MeansTestSchedule)
    (source : Regulation35MeansTestScheduleSourceEvidence) : Prop :=
  Regulation35LegalAidGeneralPolicyLinked scope application policy ∧
  policy.proceedingIsCivilMatter ∧
  policy.qualifiesUnderApplicableLegalAidRules ∧
  0 < assessment.assessmentIdentity ∧
  assessment.caseIdentity = application.caseIdentity ∧
  assessment.applicantIdentity = application.applicantIdentity ∧
  0 < assessment.incomeCalculationArtifactIdentity ∧
  0 < assessment.assetCalculationArtifactIdentity ∧
  assessment.householdStatusAssessmentRecorded ∧
  assessment.incomeAssessmentRecorded ∧
  assessment.assetAssessmentRecorded ∧
  0 < application.applicationReceivedDateEvidenceIdentity ∧
  application.applicationReceivedDateISO8601Verified ∧
  application.applicationReceivedDateSourceLocator ≠ "" ∧
  application.applicationReceivedDateSourceOriginRecorded ∧
  application.applicationReceivedDateAuthenticityAssessed ∧
  schedule.effectiveFrom ≤ application.applicationReceivedDate ∧
  assessment.assessmentDateISO8601Verified ∧
  application.applicationReceivedDate ≤ assessment.assessmentDate ∧
  (assessment.legalAidSAResidenceException →
    (∃ decisionIdentity,
      assessment.legalAidSAResidenceExceptionDecisionIdentity =
        some decisionIdentity ∧
      0 < decisionIdentity ∧
      assessment.legalAidSAResidenceExceptionDecisionRecorded ∧
      assessment.legalAidSAResidenceExceptionMadeByLegalAidSouthAfrica ∧
      assessment.legalAidSAResidenceExceptionSourceLocator ≠ "" ∧
      assessment.legalAidSAResidenceExceptionSourceOriginRecorded ∧
      assessment.legalAidSAResidenceExceptionAuthenticityAssessed)) ∧
  (policy.applicantIsChild → assessment.childFamilyMeansTestRecorded) ∧
  ((assessment.isHouseholdMember ∧
      assessment.householdMonthlyIncomeAfterTax <
        schedule.householdMonthlyIncomeLimit) ∨
    (¬ assessment.isHouseholdMember ∧
      assessment.netMonthlyIncomeAfterTax <
        schedule.individualMonthlyIncomeLimit)) ∧
  ((assessment.ownsImmovableProperty ∧
      assessment.combinedNetImmovableAndMovableAssets ≤
        schedule.combinedAssetsLimitWithImmovableProperty ∧
      (assessment.residesInOwnedImmovableProperty ∨
       assessment.legalAidSAResidenceException)) ∨
    (¬ assessment.ownsImmovableProperty ∧
      assessment.netMovableAssets ≤
        schedule.movableAssetsLimitWithoutImmovableProperty)) ∧
  Regulation35MeansTestScheduleSourceCompliant schedule source

/-- Regulation 28 treatment of income, assets and supporting proof.
The calculation artefacts are joined to the exact Regulation 27 assessment,
so an otherwise plausible threshold result cannot be based on unadjusted
income or omitted controlled assets. -/
structure Regulation35MeansTestTreatment where
  assessmentIdentity : Nat
  incomeCalculationArtifactIdentity : Nat
  assetCalculationArtifactIdentity : Nat
  sassaGrantReceived : Prop
  sassaGrantExcludedFromIncome : Prop
  maintenanceOrChildSupportReceived : Prop
  maintenanceOrChildSupportIncludedInIncome : Prop
  relatedEntityAssetControlledForApplicantBenefit : Prop
  controlledAssetIncludedInNetAssets : Prop
  litigationOrPossibleLitigationAgainstSpouse : Prop
  meansTestAssessedAsIfNoSpouse : Prop
  documentaryProofRequested : Prop
  documentaryProofProvided : Prop
  writtenAssetDisclosureRequested : Prop
  writtenAssetDisclosureProvided : Prop
  proofOfNaturalPersonProvided : Prop
  proofOfIndigenceProvided : Prop
  forensicInvestigationConducted : Prop

def Regulation35MeansTestTreatmentCompliant
    (assessment : Regulation35MeansTestAssessment)
    (treatment : Regulation35MeansTestTreatment) : Prop :=
  0 < treatment.assessmentIdentity ∧
  treatment.assessmentIdentity = assessment.assessmentIdentity ∧
  treatment.incomeCalculationArtifactIdentity =
    assessment.incomeCalculationArtifactIdentity ∧
  treatment.assetCalculationArtifactIdentity =
    assessment.assetCalculationArtifactIdentity ∧
  (treatment.sassaGrantReceived →
    treatment.sassaGrantExcludedFromIncome) ∧
  (treatment.maintenanceOrChildSupportReceived →
    treatment.maintenanceOrChildSupportIncludedInIncome) ∧
  (treatment.relatedEntityAssetControlledForApplicantBenefit →
    treatment.controlledAssetIncludedInNetAssets) ∧
  (treatment.litigationOrPossibleLitigationAgainstSpouse →
    treatment.meansTestAssessedAsIfNoSpouse) ∧
  (treatment.documentaryProofRequested →
    treatment.documentaryProofProvided) ∧
  (treatment.writtenAssetDisclosureRequested →
    treatment.writtenAssetDisclosureProvided) ∧
  treatment.proofOfNaturalPersonProvided ∧
  treatment.proofOfIndigenceProvided

/-- Regulation 29: a legal-aid applicant has no right to choose the
legal practitioner who will be instructed. The model preserves the
distinction between a preference/request and the Legal Aid South Africa
instruction decision. -/
structure Regulation35PractitionerAssignment where
  caseIdentity : Nat
  applicantIdentity : Nat
  applicantRequestedPractitionerIdentity : Option Nat
  instructedPractitionerIdentity : Option Nat
  instructionMadeByLegalAidSouthAfrica : Prop
  applicantHasRightToChoosePractitioner : Prop

def Regulation35PractitionerAssignmentCompliant
    (assignment : Regulation35PractitionerAssignment) : Prop :=
  0 < assignment.caseIdentity ∧
  0 < assignment.applicantIdentity ∧
  assignment.instructionMadeByLegalAidSouthAfrica ∧
  ¬ assignment.applicantHasRightToChoosePractitioner ∧
  (match assignment.instructedPractitionerIdentity with
   | some practitioner => 0 < practitioner
   | none => True)

/-- Regulation 30(1) gives Legal Aid South Africa a discretion to
authorise fully subsidised legal aid where the applicant exceeds the
means test by no more than R3,000 monthly gross income and R100,000 net
assets. It is a discretionary permission, not an entitlement. -/
structure Regulation35MeansTestDiscretion where
  caseIdentity : Nat
  applicantIdentity : Nat
  meansTestAssessmentIdentity : Nat
  grossMonthlyIncomeExcess : Nat
  netAssetsExcess : Nat
  discretionExercised : Prop
  fullySubsidizedLegalAidAuthorized : Prop

/- Exercising the discretion does not compel a grant: Legal Aid South
Africa may decide against authorisation even where both excesses fall
within the permitted margins. The thresholds constrain an authorisation,
not every exercise or refusal of the discretion. -/
def Regulation35MeansTestDiscretionCompliant
    (decision : Regulation35MeansTestDiscretion) : Prop :=
  0 < decision.caseIdentity ∧
  0 < decision.applicantIdentity ∧
  (decision.fullySubsidizedLegalAidAuthorized →
    (decision.discretionExercised ∧
     decision.grossMonthlyIncomeExcess ≤ 3000 ∧
     decision.netAssetsExcess ≤ 100000))

/-- The Regulation 30 excess figures are joined to the exact means-test
assessment and to the income/asset calculation artefacts used by that
assessment. This is an identity/provenance link; the artefacts still require
external evidential assessment. -/
structure Regulation35MeansTestDiscretionSourceEvidence where
  evidenceIdentity : Nat
  meansTestAssessmentIdentity : Nat
  caseIdentity : Nat
  applicantIdentity : Nat
  grossIncomeCalculationArtifactIdentity : Nat
  netAssetsCalculationArtifactIdentity : Nat
  grossMonthlyIncomeExcess : Nat
  netAssetsExcess : Nat
  sourceLocator : String
  sourceOriginRecorded : Prop
  authenticityAssessed : Prop

def Regulation35MeansTestDiscretionLinked
    (assessment : Regulation35MeansTestAssessment)
    (decision : Regulation35MeansTestDiscretion)
    (source : Regulation35MeansTestDiscretionSourceEvidence) : Prop :=
  Regulation35MeansTestDiscretionCompliant decision ∧
  0 < assessment.assessmentIdentity ∧
  0 < assessment.incomeCalculationArtifactIdentity ∧
  0 < assessment.assetCalculationArtifactIdentity ∧
  decision.meansTestAssessmentIdentity = assessment.assessmentIdentity ∧
  decision.caseIdentity = assessment.caseIdentity ∧
  decision.applicantIdentity = assessment.applicantIdentity ∧
  0 < source.evidenceIdentity ∧
  source.meansTestAssessmentIdentity = assessment.assessmentIdentity ∧
  source.caseIdentity = assessment.caseIdentity ∧
  source.applicantIdentity = assessment.applicantIdentity ∧
  source.grossIncomeCalculationArtifactIdentity =
    assessment.incomeCalculationArtifactIdentity ∧
  source.netAssetsCalculationArtifactIdentity =
    assessment.assetCalculationArtifactIdentity ∧
  source.grossMonthlyIncomeExcess = decision.grossMonthlyIncomeExcess ∧
  source.netAssetsExcess = decision.netAssetsExcess ∧
  source.sourceLocator ≠ "" ∧
  source.sourceOriginRecorded ∧
  source.authenticityAssessed

/-- Documentary provenance for the incorporated Legal Aid South Africa
Regulations: original GN R.745/2017, GN R.498/2019 and GN R.680/2021.
The source packet records the substituted Regulation 13 text and separately
reconciles the relevant Regulations 22(4), 23(5) and 30(2) provisions.
The supplied legal interpretations remain reviewable legal judgement. -/
structure Regulation35ImportedRuleSourceEvidence where
  originalInstrumentDocumentIdentity : Nat
  originalInstrumentArtifactIdentity : Nat
  originalInstrumentGazetteNumber : String
  originalInstrumentNoticeNumber : String
  originalInstrumentPublicationDate : String
  originalInstrumentSourceLocator : String
  originalInstrumentOriginRecorded : Prop
  originalInstrumentAuthenticityAssessed : Prop
  firstAmendmentInstrumentDocumentIdentity : Nat
  firstAmendmentInstrumentArtifactIdentity : Nat
  firstAmendmentGazetteNumber : String
  firstAmendmentNoticeNumber : String
  firstAmendmentPublicationDate : String
  firstAmendmentSourceLocator : String
  firstAmendmentOriginRecorded : Prop
  firstAmendmentAuthenticityAssessed : Prop
  amendmentInstrumentDocumentIdentity : Nat
  amendmentInstrumentArtifactIdentity : Nat
  amendmentGazetteNumber : String
  amendmentNoticeNumber : String
  amendmentPublicationDate : String
  amendmentSourceLocator : String
  amendmentInstrumentOriginRecorded : Prop
  amendmentInstrumentAuthenticityAssessed : Prop
  regulation13_1Substituted : Prop
  regulation13_2Substituted : Prop
  regulation30_2Reconciled : Prop
  regulation30_2SourceLocator : String
  regulation22_4Reconciled : Prop
  regulation22_4SourceLocator : String
  regulation23_5Reconciled : Prop
  regulation23_5SourceLocator : String
  currentTextConsolidated : Prop
  currentTextAssessmentRecorded : Prop

def Regulation35ImportedRuleSourceEvidenceCompliant
    (source : Regulation35ImportedRuleSourceEvidence) : Prop :=
  0 < source.originalInstrumentDocumentIdentity ∧
  0 < source.originalInstrumentArtifactIdentity ∧
  source.originalInstrumentGazetteNumber = "41005" ∧
  source.originalInstrumentNoticeNumber = "R.745" ∧
  source.originalInstrumentPublicationDate = "2017-07-26" ∧
  source.originalInstrumentSourceLocator ≠ "" ∧
  source.originalInstrumentOriginRecorded ∧
  source.originalInstrumentAuthenticityAssessed ∧
  0 < source.firstAmendmentInstrumentDocumentIdentity ∧
  0 < source.firstAmendmentInstrumentArtifactIdentity ∧
  source.firstAmendmentGazetteNumber = "42338" ∧
  source.firstAmendmentNoticeNumber = "R.498" ∧
  source.firstAmendmentPublicationDate = "2019-03-29" ∧
  source.firstAmendmentSourceLocator ≠ "" ∧
  source.firstAmendmentOriginRecorded ∧
  source.firstAmendmentAuthenticityAssessed ∧
  0 < source.amendmentInstrumentDocumentIdentity ∧
  0 < source.amendmentInstrumentArtifactIdentity ∧
  source.amendmentGazetteNumber = "44936" ∧
  source.amendmentNoticeNumber = "R.680" ∧
  source.amendmentPublicationDate = "2021-08-06" ∧
  source.amendmentSourceLocator ≠ "" ∧
  source.amendmentInstrumentOriginRecorded ∧
  source.amendmentInstrumentAuthenticityAssessed ∧
  source.regulation13_1Substituted ∧
  source.regulation13_2Substituted ∧
  source.regulation30_2Reconciled ∧
  source.regulation30_2SourceLocator ≠ "" ∧
  source.regulation22_4Reconciled ∧
  source.regulation22_4SourceLocator ≠ "" ∧
  source.regulation23_5Reconciled ∧
  source.regulation23_5SourceLocator ≠ "" ∧
  source.currentTextConsolidated ∧
  source.currentTextAssessmentRecorded

/-- Legal Aid Regulation 30(2) provides a separate exceptional/other
circumstances route for a person who does not qualify under the specified
Regulation 27 means-test provisions. The source's cross-reference to
Regulations 3(1) and 10(1) is preserved as an assessed legal qualification,
rather than silently resolved into an invented universal rule. -/
structure Regulation35ExceptionalMeansTestDiscretion where
  caseIdentity : Nat
  applicantIdentity : Nat
  doesNotQualifyUnderRegulation27_1_2 : Prop
  subjectiveIndigenceAssessmentRecorded : Prop
  subjectivelyJudgedIndigent : Prop
  deservesSympatheticConsideration : Prop
  exceptionalCircumstances : Prop
  otherCircumstances : Prop
  referencedQualificationInterpretationRecorded : Prop
  otherwiseQualifiesUnderRegulation3_1And10_1 : Prop
  applicationConsidered : Prop
  legalAidGranted : Prop

def Regulation35ExceptionalMeansTestDiscretionCompliant
    (decision : Regulation35ExceptionalMeansTestDiscretion) : Prop :=
  0 < decision.caseIdentity ∧
  0 < decision.applicantIdentity ∧
  (decision.applicationConsidered →
    (decision.doesNotQualifyUnderRegulation27_1_2 ∧
     decision.subjectiveIndigenceAssessmentRecorded ∧
     decision.subjectivelyJudgedIndigent ∧
     decision.deservesSympatheticConsideration ∧
     (decision.exceptionalCircumstances ∨ decision.otherCircumstances) ∧
     decision.referencedQualificationInterpretationRecorded ∧
     decision.otherwiseQualifiesUnderRegulation3_1And10_1)) ∧
  (decision.legalAidGranted → decision.applicationConsidered)

def Regulation35ExceptionalMeansTestDiscretionLinked
    (scope : Regulation35CaseScope)
    (application : Regulation35LegalAidApplication)
    (decision : Regulation35ExceptionalMeansTestDiscretion)
    (source : Regulation35ImportedRuleSourceEvidence) : Prop :=
  Regulation35LegalAidApplicationLinked scope application ∧
  Regulation35ImportedRuleSourceEvidenceCompliant source ∧
  Regulation35ExceptionalMeansTestDiscretionCompliant decision ∧
  decision.caseIdentity = application.caseIdentity ∧
  decision.applicantIdentity = application.applicantIdentity

/-- Evidence identity/chronology for a child means-test assessment.
Unlike the ordinary qualifying predicate, this record link does not presume
that the selected child's or assisting adult's means pass the thresholds:
Regulation 22(4)(c) expressly contemplates an assisting adult who exceeds them. -/
def Regulation35ChildMeansTestAssessmentEvidenceLinked
    (scope : Regulation35CaseScope)
    (application : Regulation35LegalAidApplication)
    (policy : Regulation35LegalAidGeneralPolicy)
    (assessment : Regulation35MeansTestAssessment)
    (schedule : Regulation35MeansTestSchedule)
    (scheduleSource : Regulation35MeansTestScheduleSourceEvidence) : Prop :=
  Regulation35LegalAidApplicationLinked scope application ∧
  Regulation35LegalAidGeneralPolicyLinked scope application policy ∧
  application.proceedingIsCivilMatter ∧
  policy.proceedingIsCivilMatter ∧
  policy.qualifiesUnderApplicableLegalAidRules ∧
  0 < assessment.assessmentIdentity ∧
  assessment.caseIdentity = application.caseIdentity ∧
  assessment.applicantIdentity = application.applicantIdentity ∧
  0 < assessment.incomeCalculationArtifactIdentity ∧
  0 < assessment.assetCalculationArtifactIdentity ∧
  assessment.householdStatusAssessmentRecorded ∧
  assessment.incomeAssessmentRecorded ∧
  assessment.assetAssessmentRecorded ∧
  assessment.childFamilyMeansTestRecorded ∧
  0 < application.applicationReceivedDateEvidenceIdentity ∧
  application.applicationReceivedDateISO8601Verified ∧
  application.applicationReceivedDateSourceLocator ≠ "" ∧
  application.applicationReceivedDateSourceOriginRecorded ∧
  application.applicationReceivedDateAuthenticityAssessed ∧
  schedule.effectiveFrom ≤ application.applicationReceivedDate ∧
  assessment.assessmentDateISO8601Verified ∧
  application.applicationReceivedDate ≤ assessment.assessmentDate ∧
  (assessment.legalAidSAResidenceException →
    (∃ decisionIdentity,
      assessment.legalAidSAResidenceExceptionDecisionIdentity =
        some decisionIdentity ∧
      0 < decisionIdentity ∧
      assessment.legalAidSAResidenceExceptionDecisionRecorded ∧
      assessment.legalAidSAResidenceExceptionMadeByLegalAidSouthAfrica ∧
      assessment.legalAidSAResidenceExceptionSourceLocator ≠ "" ∧
      assessment.legalAidSAResidenceExceptionSourceOriginRecorded ∧
      assessment.legalAidSAResidenceExceptionAuthenticityAssessed)) ∧
  Regulation35MeansTestScheduleSourceCompliant schedule scheduleSource

def Regulation35MeansTestWithinLimits
    (assessment : Regulation35MeansTestAssessment)
    (schedule : Regulation35MeansTestSchedule) : Prop :=
  ((assessment.isHouseholdMember ∧
      assessment.householdMonthlyIncomeAfterTax <
        schedule.householdMonthlyIncomeLimit) ∨
    (¬ assessment.isHouseholdMember ∧
      assessment.netMonthlyIncomeAfterTax <
        schedule.individualMonthlyIncomeLimit)) ∧
  ((assessment.ownsImmovableProperty ∧
      assessment.combinedNetImmovableAndMovableAssets ≤
        schedule.combinedAssetsLimitWithImmovableProperty ∧
      (assessment.residesInOwnedImmovableProperty ∨
       assessment.legalAidSAResidenceException)) ∨
    (¬ assessment.ownsImmovableProperty ∧
      assessment.netMovableAssets ≤
        schedule.movableAssetsLimitWithoutImmovableProperty))

/-- Legal Aid Regulation 22(4) supplies three distinct means-test routes
when the legal-aid applicant is a child: the child's own means where the child
is not assisted by a parent/guardian; the assisting parent/guardian's means;
or the latter route where that adult exceeds the means test, can afford
representation, but fails, refuses or neglects to provide it. The final route
permits (but does not compel) Legal Aid South Africa to provide aid and to
institute recovery proceedings against that adult. -/
inductive Regulation35ChildMeansTestBasis where
  | childOwnMeans
  | parentOrGuardianMeans
  | parentOrGuardianAbleButFails
  deriving DecidableEq, Repr

structure Regulation35ChildMeansTestDecision where
  caseIdentity : Nat
  applicantIdentity : Nat
  childIdentity : Nat
  meansTestAssessmentIdentity : Nat
  meansConsideredSubjectIdentity : Nat
  meansTestPassed : Prop
  basis : Regulation35ChildMeansTestBasis
  childNotAssistedByParentOrGuardian : Prop
  childAssistedByParentOrGuardian : Prop
  parentOrGuardianIdentity : Option Nat
  parentGuardianRelationshipRecorded : Prop
  parentGuardianRelationshipEvidenceIdentity : Option Nat
  parentGuardianRelationshipSourceLocator : String
  parentGuardianRelationshipOriginRecorded : Prop
  parentGuardianRelationshipAuthenticityAssessed : Prop
  incomeCalculationSubjectIdentity : Nat
  assetCalculationSubjectIdentity : Nat
  childMeansTakenIntoAccount : Prop
  parentOrGuardianMeansTakenIntoAccount : Prop
  parentOrGuardianExceedsMeansTest : Prop
  parentOrGuardianCanAffordRepresentation : Prop
  parentOrGuardianFailsRefusesOrNeglects : Prop
  legalAidMayBeProvidedUnderRegulation22_4c : Prop
  legalAidGrantedUnderRegulation22_4c : Prop
  recoveryProceedingsInstituted : Prop
  recoveryProceedingIdentity : Option Nat

def Regulation35ChildMeansTestDecisionCompliant
    (decision : Regulation35ChildMeansTestDecision) : Prop :=
  0 < decision.caseIdentity ∧
  0 < decision.applicantIdentity ∧
  decision.childIdentity = decision.applicantIdentity ∧
  0 < decision.meansTestAssessmentIdentity ∧
  0 < decision.meansConsideredSubjectIdentity ∧
  decision.incomeCalculationSubjectIdentity =
    decision.meansConsideredSubjectIdentity ∧
  decision.assetCalculationSubjectIdentity =
    decision.meansConsideredSubjectIdentity ∧
  (match decision.basis with
   | .childOwnMeans =>
       decision.meansConsideredSubjectIdentity = decision.childIdentity ∧
       decision.childNotAssistedByParentOrGuardian ∧
       ¬ decision.childAssistedByParentOrGuardian ∧
       decision.parentOrGuardianIdentity = none ∧
       decision.childMeansTakenIntoAccount ∧
       ¬ decision.parentOrGuardianMeansTakenIntoAccount ∧
       ¬ decision.legalAidMayBeProvidedUnderRegulation22_4c
   | .parentOrGuardianMeans =>
       decision.meansConsideredSubjectIdentity =
         decision.parentOrGuardianIdentity.getD 0 ∧
       decision.childAssistedByParentOrGuardian ∧
       ¬ decision.childNotAssistedByParentOrGuardian ∧
       decision.parentGuardianRelationshipRecorded ∧
       (∃ relationshipEvidenceIdentity,
         decision.parentGuardianRelationshipEvidenceIdentity =
           some relationshipEvidenceIdentity ∧
         0 < relationshipEvidenceIdentity) ∧
       decision.parentGuardianRelationshipSourceLocator ≠ "" ∧
       decision.parentGuardianRelationshipOriginRecorded ∧
       decision.parentGuardianRelationshipAuthenticityAssessed ∧
       (∃ parentIdentity, decision.parentOrGuardianIdentity = some parentIdentity ∧
         0 < parentIdentity) ∧
       decision.parentOrGuardianMeansTakenIntoAccount ∧
       ¬ decision.legalAidMayBeProvidedUnderRegulation22_4c
   | .parentOrGuardianAbleButFails =>
       decision.meansConsideredSubjectIdentity =
         decision.parentOrGuardianIdentity.getD 0 ∧
       decision.childAssistedByParentOrGuardian ∧
       ¬ decision.childNotAssistedByParentOrGuardian ∧
       decision.parentGuardianRelationshipRecorded ∧
       (∃ relationshipEvidenceIdentity,
         decision.parentGuardianRelationshipEvidenceIdentity =
           some relationshipEvidenceIdentity ∧
         0 < relationshipEvidenceIdentity) ∧
       decision.parentGuardianRelationshipSourceLocator ≠ "" ∧
       decision.parentGuardianRelationshipOriginRecorded ∧
       decision.parentGuardianRelationshipAuthenticityAssessed ∧
       (∃ parentIdentity, decision.parentOrGuardianIdentity = some parentIdentity ∧
         0 < parentIdentity) ∧
       decision.parentOrGuardianMeansTakenIntoAccount ∧
       decision.parentOrGuardianExceedsMeansTest ∧
       decision.parentOrGuardianCanAffordRepresentation ∧
       decision.parentOrGuardianFailsRefusesOrNeglects ∧
       ¬ decision.meansTestPassed ∧
       decision.legalAidMayBeProvidedUnderRegulation22_4c) ∧
  (decision.legalAidGrantedUnderRegulation22_4c →
    (decision.basis = .parentOrGuardianAbleButFails ∧
     decision.legalAidMayBeProvidedUnderRegulation22_4c)) ∧
  (decision.recoveryProceedingsInstituted →
    (decision.legalAidGrantedUnderRegulation22_4c ∧
     decision.basis = .parentOrGuardianAbleButFails ∧
     decision.legalAidMayBeProvidedUnderRegulation22_4c ∧
     (∃ recoveryIdentity,
       decision.recoveryProceedingIdentity = some recoveryIdentity ∧
       0 < recoveryIdentity))) ∧
  (¬ decision.recoveryProceedingsInstituted →
    decision.recoveryProceedingIdentity = none)

def Regulation35ChildMeansTestDecisionLinked
    (scope : Regulation35CaseScope)
    (application : Regulation35LegalAidApplication)
    (policy : Regulation35LegalAidGeneralPolicy)
    (assessment : Regulation35MeansTestAssessment)
    (schedule : Regulation35MeansTestSchedule)
    (scheduleSource : Regulation35MeansTestScheduleSourceEvidence)
    (decision : Regulation35ChildMeansTestDecision)
    (source : Regulation35ImportedRuleSourceEvidence) : Prop :=
  Regulation35LegalAidApplicationLinked scope application ∧
  application.proceedingIsCivilMatter ∧
  Regulation35ChildMeansTestAssessmentEvidenceLinked scope application
    policy assessment schedule scheduleSource ∧
  (decision.meansTestPassed ↔
    Regulation35MeansTestWithinLimits assessment schedule) ∧
  Regulation35ImportedRuleSourceEvidenceCompliant source ∧
  Regulation35ChildMeansTestDecisionCompliant decision ∧
  decision.caseIdentity = application.caseIdentity ∧
  decision.applicantIdentity = application.applicantIdentity ∧
  decision.meansTestAssessmentIdentity = assessment.assessmentIdentity ∧
  (∃ child, child ∈ scope.persons ∧
    child.personIdentity = decision.childIdentity ∧ child.isChild)

/-- Legal Aid Regulation 23(5) is a separate domestic-violence child
ground. The grant remains permissive, but if this ground is relied upon the
child's best interests must require the aid and substantial injustice must
otherwise result. -/
structure Regulation35ChildDomesticViolenceAidGround where
  caseIdentity : Nat
  applicantIdentity : Nat
  childIdentity : Nat
  domesticViolenceMatter : Prop
  applicationConsidered : Prop
  bestInterestsAssessmentRecorded : Prop
  bestInterestsAssessmentIdentity : Option Nat
  bestInterestsAssessmentChildIdentity : Nat
  bestInterestsAssessmentSourceLocator : String
  bestInterestsAssessmentOriginRecorded : Prop
  bestInterestsAssessmentAuthenticityAssessed : Prop
  requiredToProtectBestInterests : Prop
  substantialInjusticeAssessmentRecorded : Prop
  substantialInjusticeAssessmentIdentity : Option Nat
  substantialInjusticeAssessmentChildIdentity : Nat
  substantialInjusticeAssessmentSourceLocator : String
  substantialInjusticeAssessmentOriginRecorded : Prop
  substantialInjusticeAssessmentAuthenticityAssessed : Prop
  substantialInjusticeWouldOtherwiseResult : Prop
  legalAidGrantedUnderRegulation23_5 : Prop

def Regulation35ChildDomesticViolenceAidGroundCompliant
    (ground : Regulation35ChildDomesticViolenceAidGround) : Prop :=
  0 < ground.caseIdentity ∧
  0 < ground.applicantIdentity ∧
  ground.childIdentity = ground.applicantIdentity ∧
  ground.domesticViolenceMatter ∧
  (ground.applicationConsidered →
    (ground.bestInterestsAssessmentRecorded ∧
     (∃ bestInterestsIdentity,
       ground.bestInterestsAssessmentIdentity = some bestInterestsIdentity ∧
       0 < bestInterestsIdentity) ∧
     ground.bestInterestsAssessmentChildIdentity = ground.childIdentity ∧
     ground.bestInterestsAssessmentSourceLocator ≠ "" ∧
     ground.bestInterestsAssessmentOriginRecorded ∧
     ground.bestInterestsAssessmentAuthenticityAssessed ∧
     ground.substantialInjusticeAssessmentRecorded ∧
     (∃ injusticeIdentity,
       ground.substantialInjusticeAssessmentIdentity = some injusticeIdentity ∧
       0 < injusticeIdentity) ∧
     ground.substantialInjusticeAssessmentChildIdentity = ground.childIdentity ∧
     ground.substantialInjusticeAssessmentSourceLocator ≠ "" ∧
     ground.substantialInjusticeAssessmentOriginRecorded ∧
     ground.substantialInjusticeAssessmentAuthenticityAssessed)) ∧
  (ground.legalAidGrantedUnderRegulation23_5 →
    (ground.applicationConsidered ∧
     ground.requiredToProtectBestInterests ∧
     ground.substantialInjusticeWouldOtherwiseResult))

def Regulation35ChildDomesticViolenceAidGroundLinked
    (scope : Regulation35CaseScope)
    (application : Regulation35LegalAidApplication)
    (ground : Regulation35ChildDomesticViolenceAidGround)
    (source : Regulation35ImportedRuleSourceEvidence) : Prop :=
  Regulation35LegalAidApplicationLinked scope application ∧
  application.proceedingIsCivilMatter ∧
  Regulation35ImportedRuleSourceEvidenceCompliant source ∧
  Regulation35ChildDomesticViolenceAidGroundCompliant ground ∧
  ground.caseIdentity = application.caseIdentity ∧
  ground.applicantIdentity = application.applicantIdentity ∧
  (∃ child, child ∈ scope.persons ∧
    child.personIdentity = ground.childIdentity ∧ child.isChild)

/-- Legal Aid Regulation 22(1)–(3) distinguishes a child bringing civil
proceedings from a child who is the respondent/defendant. For the former,
the listed child-impact factors are considered and merits/prospects must be
considered. For the latter, merits are irrelevant. The model does not turn
the listed factors into a mechanical score. -/
inductive Regulation35ChildCivilPosition where
  | bringingProceedings
  | respondentOrDefendant
  deriving DecidableEq, Repr

structure Regulation35ChildCivilMeritsDecision where
  caseIdentity : Nat
  applicantIdentity : Nat
  childIdentity : Nat
  position : Regulation35ChildCivilPosition
  applicationConsidered : Prop
  seriousnessAndRightsRiskConsidered : Prop
  complexityOfLawAndProcedureConsidered : Prop
  childOrParentGuardianFinancialSituationConsidered : Prop
  childProspectsConsideredUnderRegulation22_1 : Prop
  childMaySufferSubstantialInjustice : Prop
  meritsConsideredUnderRegulation22_3 : Prop
  prospectsConsideredUnderRegulation22_3 : Prop
  meritsUsedAsGrantCondition : Prop
  legalAidGrantedUnderRegulation22 : Prop

def Regulation35ChildCivilMeritsDecisionCompliant
    (decision : Regulation35ChildCivilMeritsDecision) : Prop :=
  0 < decision.caseIdentity ∧
  0 < decision.applicantIdentity ∧
  decision.childIdentity = decision.applicantIdentity ∧
  (match decision.position with
   | .bringingProceedings =>
       (decision.applicationConsidered →
         (decision.seriousnessAndRightsRiskConsidered ∧
          decision.complexityOfLawAndProcedureConsidered ∧
          decision.childOrParentGuardianFinancialSituationConsidered ∧
          decision.childProspectsConsideredUnderRegulation22_1 ∧
          decision.meritsConsideredUnderRegulation22_3 ∧
          decision.prospectsConsideredUnderRegulation22_3)) ∧
       (decision.legalAidGrantedUnderRegulation22 →
         (decision.applicationConsidered ∧
          decision.childMaySufferSubstantialInjustice ∧
          decision.meritsConsideredUnderRegulation22_3 ∧
          decision.prospectsConsideredUnderRegulation22_3))
   | .respondentOrDefendant =>
       ¬ decision.meritsUsedAsGrantCondition ∧
       (decision.legalAidGrantedUnderRegulation22 →
         decision.applicationConsidered))

def Regulation35ChildCivilMeritsDecisionLinked
    (scope : Regulation35CaseScope)
    (application : Regulation35LegalAidApplication)
    (decision : Regulation35ChildCivilMeritsDecision)
    (source : Regulation35ImportedRuleSourceEvidence) : Prop :=
  Regulation35LegalAidApplicationLinked scope application ∧
  application.proceedingIsCivilMatter ∧
  Regulation35ImportedRuleSourceEvidenceCompliant source ∧
  Regulation35ChildCivilMeritsDecisionCompliant decision ∧
  decision.caseIdentity = application.caseIdentity ∧
  decision.applicantIdentity = application.applicantIdentity ∧
  (∃ child, child ∈ scope.persons ∧
    child.personIdentity = decision.childIdentity ∧ child.isChild)

/-- Regulation 34(1), read with Legal Aid Manual Version 7 §§3.5.1–3.5.4,
provides two internal appeal tiers for a civil refusal: Head of Office to
Provincial Executive, then Provincial Executive to Chief Legal Executive.
The Manual requires notice of the appeal right and refusal reasons, written
grounds, and forwarding of the application papers and refusal authority's
comments. -/
inductive Regulation35LegalAidAppealTier where
  | first
  | second
  deriving DecidableEq, Repr

inductive Regulation35LegalAidAppealAuthority where
  | provincialExecutive
  | chiefLegalExecutive
  deriving DecidableEq, Repr

structure Regulation35LegalAidManualSourceEvidence where
  manualVersionIdentity : Nat
  versionNumber : Nat
  gazetteIdentity : Nat
  gazetteNumber : Nat
  gazettePublicationDate : String
  effectiveFrom : String
  sectionLocator : String
  sourceLocator : String
  sourceOriginRecorded : Prop
  authenticityAssessed : Prop

def Regulation35LegalAidManualSourceEvidenceCompliant
    (source : Regulation35LegalAidManualSourceEvidence) : Prop :=
  0 < source.manualVersionIdentity ∧
  source.versionNumber = 7 ∧
  0 < source.gazetteIdentity ∧
  source.gazetteNumber = 48429 ∧
  source.gazettePublicationDate = "2023-04-14" ∧
  source.effectiveFrom = "2023-06-14" ∧
  source.sectionLocator = "Legal Aid Manual Version 7, §§3.5.1–3.5.4" ∧
  source.sourceLocator ≠ "" ∧
  source.sourceOriginRecorded ∧
  source.authenticityAssessed

structure Regulation35LegalAidRefusalAppeal where
  caseIdentity : Nat
  applicantIdentity : Nat
  applicationRefused : Prop
  refusalDecisionIdentity : Nat
  tier : Regulation35LegalAidAppealTier
  appealAuthority : Regulation35LegalAidAppealAuthority
  applicantInformedOfAppealRight : Prop
  refusalReasonsCommunicated : Prop
  appealLodged : Prop
  appealIdentity : Option Nat
  writtenGroundsSubmitted : Prop
  writtenGroundsEvidenceIdentity : Option Nat
  applicationDocumentsForwarded : Prop
  applicationDocumentsBundleIdentity : Option Nat
  refusalAuthorityCommentsForwarded : Prop
  refusalAuthorityCommentsBundleIdentity : Option Nat
  appealDecisionRecorded : Prop
  appealDecisionIdentity : Option Nat
  appealGranted : Prop
  previousAppealDecisionIdentity : Option Nat
  previousAppealDecisionRefused : Prop
  internalRemediesExhausted : Prop
  furtherInternalAppealAvailable : Prop
  externalJudicialReliefMayBeSought : Prop

def Regulation35LegalAidRefusalAppealCompliant
    (appeal : Regulation35LegalAidRefusalAppeal) : Prop :=
  0 < appeal.caseIdentity ∧
  0 < appeal.applicantIdentity ∧
  appeal.applicationRefused ∧
  0 < appeal.refusalDecisionIdentity ∧
  appeal.applicantInformedOfAppealRight ∧
  appeal.refusalReasonsCommunicated ∧
  (match appeal.tier with
   | .first =>
       appeal.appealAuthority = .provincialExecutive ∧
       appeal.previousAppealDecisionIdentity = none ∧
       ¬ appeal.previousAppealDecisionRefused ∧
       ¬ appeal.internalRemediesExhausted ∧
       (appeal.appealDecisionRecorded ∧ ¬ appeal.appealGranted →
         appeal.furtherInternalAppealAvailable)
   | .second =>
       appeal.appealAuthority = .chiefLegalExecutive ∧
       (∃ previousIdentity,
         appeal.previousAppealDecisionIdentity = some previousIdentity ∧
         0 < previousIdentity) ∧
       appeal.previousAppealDecisionRefused ∧
       ¬ appeal.furtherInternalAppealAvailable ∧
       (appeal.appealDecisionRecorded ∧ ¬ appeal.appealGranted →
         (appeal.internalRemediesExhausted ∧
          appeal.externalJudicialReliefMayBeSought)) ∧
       (appeal.appealDecisionRecorded ∧ appeal.appealGranted →
         ¬ appeal.internalRemediesExhausted)) ∧
  (appeal.appealLodged →
    (∃ appealIdentity,
      appeal.appealIdentity = some appealIdentity ∧
      0 < appealIdentity) ∧
    appeal.writtenGroundsSubmitted ∧
    (∃ groundsIdentity,
      appeal.writtenGroundsEvidenceIdentity = some groundsIdentity ∧
      0 < groundsIdentity) ∧
    appeal.applicationDocumentsForwarded ∧
    (∃ documentsIdentity,
      appeal.applicationDocumentsBundleIdentity = some documentsIdentity ∧
      0 < documentsIdentity) ∧
    appeal.refusalAuthorityCommentsForwarded ∧
    (∃ commentsIdentity,
      appeal.refusalAuthorityCommentsBundleIdentity = some commentsIdentity ∧
      0 < commentsIdentity)) ∧
  (¬ appeal.appealLodged →
    (appeal.appealIdentity = none ∧
     ¬ appeal.writtenGroundsSubmitted ∧
     appeal.writtenGroundsEvidenceIdentity = none ∧
     ¬ appeal.applicationDocumentsForwarded ∧
     appeal.applicationDocumentsBundleIdentity = none ∧
     ¬ appeal.refusalAuthorityCommentsForwarded ∧
     appeal.refusalAuthorityCommentsBundleIdentity = none ∧
     ¬ appeal.appealDecisionRecorded ∧
     appeal.appealDecisionIdentity = none ∧
     ¬ appeal.appealGranted)) ∧
  (appeal.appealDecisionRecorded →
    (appeal.appealLodged ∧
     (∃ decisionIdentity,
       appeal.appealDecisionIdentity = some decisionIdentity ∧
       0 < decisionIdentity))) ∧
  (¬ appeal.appealDecisionRecorded →
    (appeal.appealDecisionIdentity = none ∧ ¬ appeal.appealGranted))

def Regulation35LegalAidRefusalAppealLinked
    (scope : Regulation35CaseScope)
    (application : Regulation35LegalAidApplication)
    (appeal : Regulation35LegalAidRefusalAppeal)
    (manualSource : Regulation35LegalAidManualSourceEvidence) : Prop :=
  Regulation35LegalAidApplicationLinked scope application ∧
  application.proceedingIsCivilMatter ∧
  Regulation35LegalAidRefusalAppealCompliant appeal ∧
  Regulation35LegalAidManualSourceEvidenceCompliant manualSource ∧
  appeal.caseIdentity = application.caseIdentity ∧
  appeal.applicantIdentity = application.applicantIdentity

/-- Regulation 36 repeals R.1311/1999 while preserving prior acts that could
have been done under a corresponding provision of the new regulations. -/
structure Regulation36Transitional where
  priorRegulationsR1311Repealed : Prop
  priorActCouldHaveBeenDoneUnderCorrespondingNewProvision : Prop
  priorActTreatedAsDoneUnderNewProvision : Prop

def Regulation36Compliant (t : Regulation36Transitional) : Prop :=
  t.priorRegulationsR1311Repealed ∧
  (t.priorActCouldHaveBeenDoneUnderCorrespondingNewProvision →
    t.priorActTreatedAsDoneUnderNewProvision)

/-- Event-level transitional treatment for an act performed under the
repealed 1999 regulations. The identity of the prior act and the corresponding
new provision is explicit; preservation applies only where the act could
have been done under that corresponding provision. -/
structure Regulation36TransitionalActLink where
  priorActIdentity : Nat
  repealedProvisionIdentity : Nat
  correspondingNewProvisionIdentity : Option Nat
  actDoneUnderRepealedProvision : Prop
  correspondingProvisionExists : Prop
  actCouldHaveBeenDoneUnderNewProvision : Prop
  treatedAsDoneUnderNewProvision : Prop

def Regulation36CorrespondenceCompliant
    (a : Regulation36TransitionalActLink) : Prop :=
  (a.actCouldHaveBeenDoneUnderNewProvision →
    (a.correspondingProvisionExists ∧
     (match a.correspondingNewProvisionIdentity with
      | some provision => 0 < provision
      | none => False) ∧
     a.treatedAsDoneUnderNewProvision)) ∧
  (¬ a.actCouldHaveBeenDoneUnderNewProvision →
    (¬ a.correspondingProvisionExists ∧
     a.correspondingNewProvisionIdentity = none ∧
     ¬ a.treatedAsDoneUnderNewProvision))

def Regulation36TransitionalActLinkedCompliant
    (t : Regulation36Transitional) (a : Regulation36TransitionalActLink) : Prop :=
  Regulation36Compliant t ∧
  (a.actDoneUnderRepealedProvision →
    (0 < a.priorActIdentity ∧
     0 < a.repealedProvisionIdentity ∧
     a.actCouldHaveBeenDoneUnderNewProvision =
       t.priorActCouldHaveBeenDoneUnderCorrespondingNewProvision ∧
     a.treatedAsDoneUnderNewProvision =
       t.priorActTreatedAsDoneUnderNewProvision ∧
     Regulation36CorrespondenceCompliant a))

/-- Documentary trace for the Regulation 36 correspondence assessment.
It records the prior act, the repealed and replacement instruments, and the
assessment artefact that supports the supplied correspondence classification.
The truth of the legal comparison remains an externally reviewable judgement. -/
structure Regulation36CorrespondenceSourceEvidence where
  priorActIdentity : Nat
  priorActIdentityInEvidenceDocument : Nat
  priorActIdentityInAssessment : Nat
  priorActEvidenceDocumentIdentity : Nat
  priorActEvidenceArtifactIdentity : Nat
  priorActEvidenceOriginRecorded : Prop
  priorActEvidenceAuthenticityAssessed : Prop
  repealedInstrumentDocumentIdentity : Nat
  repealedInstrumentArtifactIdentity : Nat
  repealedInstrumentSourceLocator : String
  repealedInstrumentOriginRecorded : Prop
  repealedInstrumentAuthenticityAssessed : Prop
  repealedProvisionIdentity : Nat
  repealedProvisionIdentityInInstrument : Nat
  newInstrumentDocumentIdentity : Nat
  newInstrumentArtifactIdentity : Nat
  newInstrumentSourceLocator : String
  newInstrumentOriginRecorded : Prop
  newInstrumentAuthenticityAssessed : Prop
  correspondingNewProvisionIdentity : Option Nat
  correspondingNewProvisionIdentityInInstrument : Option Nat
  assessmentDocumentIdentity : Nat
  assessmentArtifactIdentity : Nat
  assessmentSourceLocator : String
  assessmentOriginRecorded : Prop
  assessmentAuthenticityAssessed : Prop
  comparisonReasonRecorded : Prop
  assessmentConclusionMatchesClassification : Prop

def Regulation36CorrespondenceSourceEvidenceLinked
    (act : Regulation36TransitionalActLink)
    (source : Regulation36CorrespondenceSourceEvidence) : Prop :=
  act.actDoneUnderRepealedProvision ∧
  Regulation36TransitionalActLinkedCompliant
    { priorRegulationsR1311Repealed := True
      priorActCouldHaveBeenDoneUnderCorrespondingNewProvision :=
        act.actCouldHaveBeenDoneUnderNewProvision
      priorActTreatedAsDoneUnderNewProvision :=
        act.treatedAsDoneUnderNewProvision } act ∧
  source.priorActIdentity = act.priorActIdentity ∧
  source.priorActIdentityInEvidenceDocument = act.priorActIdentity ∧
  source.priorActIdentityInAssessment = act.priorActIdentity ∧
  0 < source.priorActEvidenceDocumentIdentity ∧
  0 < source.priorActEvidenceArtifactIdentity ∧
  source.priorActEvidenceOriginRecorded ∧
  source.priorActEvidenceAuthenticityAssessed ∧
  0 < source.repealedInstrumentDocumentIdentity ∧
  0 < source.repealedInstrumentArtifactIdentity ∧
  source.repealedInstrumentSourceLocator ≠ "" ∧
  source.repealedInstrumentOriginRecorded ∧
  source.repealedInstrumentAuthenticityAssessed ∧
  source.repealedProvisionIdentity = act.repealedProvisionIdentity ∧
  source.repealedProvisionIdentityInInstrument = act.repealedProvisionIdentity ∧
  0 < source.newInstrumentDocumentIdentity ∧
  0 < source.newInstrumentArtifactIdentity ∧
  source.newInstrumentSourceLocator ≠ "" ∧
  source.newInstrumentOriginRecorded ∧
  source.newInstrumentAuthenticityAssessed ∧
  source.correspondingNewProvisionIdentity =
    act.correspondingNewProvisionIdentity ∧
  source.correspondingNewProvisionIdentityInInstrument =
    act.correspondingNewProvisionIdentity ∧
  0 < source.assessmentDocumentIdentity ∧
  0 < source.assessmentArtifactIdentity ∧
  source.assessmentSourceLocator ≠ "" ∧
  source.assessmentOriginRecorded ∧
  source.assessmentAuthenticityAssessed ∧
  source.comparisonReasonRecorded ∧
  source.assessmentConclusionMatchesClassification



/-- Regulation 37 commenced the 2022 Regulations on Gazette publication,
14 April 2023. -/
def Regulation37CommencementDate : String := "2023-04-14"

/-- Regulation 37 ties commencement to the Gazette publication date. -/
structure Regulation37CommencementEvent where
  instrumentIdentity : Nat
  instrumentTitle : String
  gazettePublicationDate : String
  commencementDate : String
  commencementOccursUponPublication : Prop

def Regulation37CommencementCompliant
    (e : Regulation37CommencementEvent) : Prop :=
  0 < e.instrumentIdentity ∧
  e.instrumentTitle = "Domestic Violence Regulations, 2022" ∧
  e.gazettePublicationDate = Regulation37CommencementDate ∧
  e.commencementDate = e.gazettePublicationDate ∧
  e.commencementOccursUponPublication

/-- Source provenance for Regulation 37's commencement event. The Gazette
instrument and its publication record are distinct from the event being
modelled; the source assertions remain reviewable inputs. -/
structure Regulation37CommencementSourceEvidence where
  instrumentDocumentIdentity : Nat
  instrumentArtifactIdentity : Nat
  instrumentIdentityInCommencementEntry : Nat
  instrumentTitleInSource : String
  commencementDateInInstrument : String
  gazetteNumber : String
  regulationNoticeNumber : String
  gazettePublicationDate : String
  officialSourceLocator : String
  sourceOriginRecorded : Prop
  authenticityAssessed : Prop
  commencementEntryRecorded : Prop

def Regulation37CommencementSourceEvidenceLinked
    (event : Regulation37CommencementEvent)
    (source : Regulation37CommencementSourceEvidence) : Prop :=
  Regulation37CommencementCompliant event ∧
  0 < source.instrumentDocumentIdentity ∧
  0 < source.instrumentArtifactIdentity ∧
  source.instrumentIdentityInCommencementEntry = event.instrumentIdentity ∧
  source.instrumentTitleInSource = event.instrumentTitle ∧
  source.commencementDateInInstrument = event.commencementDate ∧
  source.gazetteNumber = "48428" ∧
  source.regulationNoticeNumber = "R.3289" ∧
  source.gazettePublicationDate = event.gazettePublicationDate ∧
  source.officialSourceLocator ≠ "" ∧
  source.sourceOriginRecorded ∧
  source.authenticityAssessed ∧
  source.commencementEntryRecorded





/-! ## Regulation 32: common service, filing, electronic proof and substituted service -/

inductive Regulation32ServiceActor
  | clerkOfCourt
  | sheriff
  | peaceOfficer
  | sapsMember
  | otherActorAuthorisedByActOrRegulations
  deriving DecidableEq, Repr

def IsRegulation32HandServiceActor (actor : Regulation32ServiceActor) : Prop :=
  actor = .clerkOfCourt ∨ actor = .sheriff ∨ actor = .peaceOfficer

/-- Regulation 32(7) names a distinct return-filer set: clerk, SAPS member,
or sheriff. This is not the Regulation 32(1) special hand-service set. -/
@[simp] def IsRegulation32ReturnFiler (actor : Regulation32ServiceActor) : Prop :=
  actor = .clerkOfCourt ∨ actor = .sapsMember ∨ actor = .sheriff

inductive Regulation32FilingChannel
  | handDelivery
  | emailOrFacsimile
  | onlinePortal
  deriving DecidableEq, Repr

structure Regulation32ServiceAuthority where
  serviceMode : RegulationServiceMode
  specialHandServiceDocument : Prop
  actor : Regulation32ServiceActor
  otherwiseSpecifiedByActOrRegulations : Prop
  clerkServesByCertifiedCopyOrElectronicService : Prop
  certifiedCopyHandedToPersonServed : Prop
  documentForwardedRatherThanServed : Prop
  forwardedElectronicallyOrCertifiedCopyByHand : Prop
  resistanceEncounteredOrReasonablyAnticipated : Prop
  serverIsNotSapsMember : Prop
  policeAssistanceRequested : Prop
  partyRequiringServiceBearsServiceCosts : Prop

def Regulation32AuthorityCompliant (a : Regulation32ServiceAuthority) : Prop :=
  (a.specialHandServiceDocument ∧ a.serviceMode = .inPerson →
    IsRegulation32HandServiceActor a.actor) ∧
  (¬ (a.specialHandServiceDocument ∧ a.serviceMode = .inPerson) ∧
    ¬ a.otherwiseSpecifiedByActOrRegulations →
      a.actor = .clerkOfCourt) ∧
  (a.serviceMode = .inPerson →
    a.certifiedCopyHandedToPersonServed) ∧
  (a.actor = .clerkOfCourt →
    a.clerkServesByCertifiedCopyOrElectronicService) ∧
  (a.documentForwardedRatherThanServed →
    a.forwardedElectronicallyOrCertifiedCopyByHand) ∧
  (a.policeAssistanceRequested →
    (a.resistanceEncounteredOrReasonablyAnticipated ∧
     a.serverIsNotSapsMember)) ∧
  a.partyRequiringServiceBearsServiceCosts

structure Regulation32ServiceReturn where
  serviceOccurred : Prop
  returnFiler : Regulation32ServiceActor
  returnOfServiceFiledByHandOrElectronically : Prop
  serviceDateAndTimeRecorded : Prop
  emailPhysicalAddressOrSocialMediaDestinationRecorded : Prop
  serviceWasByHand : Prop
  fullNamesAndAgeOfPersonServedRecorded : Prop
  personServedWasNotIntendedRecipient : Prop
  relationshipToIntendedRecipientRecorded : Prop
  nonServiceOccurred : Prop
  returnOfNonServiceStatesReason : Prop
  returnOfNonServiceStatesAttemptsMade : Prop
  returnFiledAsSoonAsPossible : Prop
  returnFiledWithin24HoursOfServiceOrAttempt : Prop

def Regulation32ReturnCompliant (r : Regulation32ServiceReturn) : Prop :=
  (r.serviceOccurred →
    (IsRegulation32ReturnFiler r.returnFiler ∧
     r.returnOfServiceFiledByHandOrElectronically ∧
     r.serviceDateAndTimeRecorded ∧
     r.emailPhysicalAddressOrSocialMediaDestinationRecorded ∧
     (r.serviceWasByHand →
       (r.fullNamesAndAgeOfPersonServedRecorded ∧
        (r.personServedWasNotIntendedRecipient →
          r.relationshipToIntendedRecipientRecorded))))) ∧
  (r.nonServiceOccurred →
    (r.returnOfServiceFiledByHandOrElectronically ∧
     r.returnOfNonServiceStatesReason ∧
     r.returnOfNonServiceStatesAttemptsMade)) ∧
  (r.serviceOccurred ∨ r.nonServiceOccurred →
    (r.returnFiledAsSoonAsPossible ∧
     r.returnFiledWithin24HoursOfServiceOrAttempt))

structure Regulation32ElectronicProof where
  electronicTransmissionUsed : Prop
  transmissionPermittedSubjectToSection13_1b : Prop
  faxOrOtherElectronicMediumUsed : Prop
  transmittedDocumentHasSameForceAsOriginal : Prop
  deliveryReportScreenshotOrFaxReportObtained : Prop
  returnOfServiceCompleted : Prop
  proofOfDeliveryAttachedToReturn : Prop
  electronicFilingUsed : Prop
  proofOfFilingKept : Prop
  deliveryReportAndReturnKeptAsProof : Prop
  documentServedElectronically : Prop
  electronicDocumentRegardedAsOriginalWithoutCertification : Prop

def Regulation32ElectronicCompliant (e : Regulation32ElectronicProof) : Prop :=
  (e.electronicTransmissionUsed →
    (e.transmissionPermittedSubjectToSection13_1b ∧
     e.faxOrOtherElectronicMediumUsed ∧
     e.transmittedDocumentHasSameForceAsOriginal ∧
     e.deliveryReportScreenshotOrFaxReportObtained ∧
     e.returnOfServiceCompleted ∧
     e.proofOfDeliveryAttachedToReturn)) ∧
  (e.electronicFilingUsed → e.proofOfFilingKept) ∧
  ((e.electronicTransmissionUsed ∨ e.electronicFilingUsed) →
    e.deliveryReportAndReturnKeptAsProof) ∧
  (e.documentServedElectronically →
    e.electronicDocumentRegardedAsOriginalWithoutCertification)

structure Regulation32NonServiceAndAlternative where
  handServiceRequired : Prop
  respondentCannotBeLocatedOrMovedToOtherServiceArea : Prop
  returnOfNonServiceStatesCannotLocateOrMoved : Prop
  clerkContactsPersonRequiringServiceForNewDetails : Prop
  newDetailsObtained : Prop
  clerkAmendsAddressOrDetails : Prop
  clerkSignsNextToAmendment : Prop
  clerkSendsDocumentToCorrectPoliceOrSheriffArea : Prop
  personCannotBeServedByAnyPermittedMeans : Prop
  clerkImmediatelyNotifiesPersonRequiringServiceForSubstitutedService : Prop
  alternativeServiceRequested : Prop
  requestCorrespondsSubstantiallyWithForm41 : Prop
  proposedServiceLikelihoodAssessment : LikelihoodAssessment
  courtAuthorisesAlternativeService : Prop
  courtOrderCorrespondsSubstantiallyWithForm42 : Prop

def Regulation32NonServiceCompliant (n : Regulation32NonServiceAndAlternative) : Prop :=
  (n.handServiceRequired ∧
    n.respondentCannotBeLocatedOrMovedToOtherServiceArea →
      (n.returnOfNonServiceStatesCannotLocateOrMoved ∧
       n.clerkContactsPersonRequiringServiceForNewDetails ∧
       (n.newDetailsObtained →
         (n.clerkAmendsAddressOrDetails ∧
          n.clerkSignsNextToAmendment ∧
          n.clerkSendsDocumentToCorrectPoliceOrSheriffArea)))) ∧
  (n.personCannotBeServedByAnyPermittedMeans →
    n.clerkImmediatelyNotifiesPersonRequiringServiceForSubstitutedService) ∧
  (n.alternativeServiceRequested →
    (n.requestCorrespondsSubstantiallyWithForm41 ∧
     n.proposedServiceLikelihoodAssessment.ServiceRequesterDetermined)) ∧
  (n.courtAuthorisesAlternativeService →
    n.courtOrderCorrespondsSubstantiallyWithForm42)

structure Regulation32AmendedDocument where
  amendedDocumentExists : Prop
  amendedDocumentListedInRegulation9 : Prop
  listedDocumentCapturedInIntegratedRepository : Prop
  amendedDocumentCaptured : Prop
  icmsInformationUpdated : Prop
  repositoryInformationUpdated : Prop

def Regulation32AmendedDocumentCompliant (a : Regulation32AmendedDocument) : Prop :=
  (a.amendedDocumentExists →
    (a.amendedDocumentCaptured ∧
     a.icmsInformationUpdated ∧
     a.repositoryInformationUpdated)) ∧
  (a.amendedDocumentExists ∧ a.amendedDocumentListedInRegulation9 →
    a.listedDocumentCapturedInIntegratedRepository)

def Regulation32Compliant
    (authority : Regulation32ServiceAuthority)
    (returns : Regulation32ServiceReturn)
    (electronic : Regulation32ElectronicProof)
    (nonService : Regulation32NonServiceAndAlternative)
    (amended : Regulation32AmendedDocument) : Prop :=
  Regulation32AuthorityCompliant authority ∧
  Regulation32ReturnCompliant returns ∧
  Regulation32ElectronicCompliant electronic ∧
  Regulation32NonServiceCompliant nonService ∧
  Regulation32AmendedDocumentCompliant amended

/-! ## Regulation 29: Form 37 final-order notification (uses Regulation 32 service semantics) -/

inductive Regulation29RespondentAreaBasis
  | residence
  | study
  | business
  | employment
  deriving DecidableEq, Repr

/-- The Form 37 information fields and its final-order reference. -/
structure Regulation29Form37Content where
  identifiesCourtDistrictAndSittingPlace : Prop
  identifiesApplicationCaseNumber : Prop
  identifiesComplainant : Prop
  identifiesRespondent : Prop
  identifiesStationCommanderAndPoliceStation : Prop
  stationCommanderEmailAvailable : Prop
  recordsStationCommanderEmailWhenAvailable : Prop
  stationCommanderFacsimileAvailable : Prop
  recordsStationCommanderFacsimileWhenAvailable : Prop
  stationCommanderPhoneAvailable : Prop
  recordsStationCommanderPhoneWhenAvailable : Prop
  identifiesNationalCommissioner : Prop
  nationalCommissionerEmailAvailable : Prop
  recordsNationalCommissionerEmailWhenAvailable : Prop
  nationalCommissionerFacsimileAvailable : Prop
  recordsNationalCommissionerFacsimileWhenAvailable : Prop
  nationalCommissionerPhoneAvailable : Prop
  recordsNationalCommissionerPhoneWhenAvailable : Prop
  statesFinalOrderWasGranted : Prop
  statesFinalOrderIssueDateAndCourt : Prop
  drawsAttentionToSection9_4 : Prop
  completedAndSignedByClerk : Prop
  clerkDateRecorded : Prop

def Regulation29Form37ContentComplete (f : Regulation29Form37Content) : Prop :=
  f.identifiesCourtDistrictAndSittingPlace ∧
  f.identifiesApplicationCaseNumber ∧
  f.identifiesComplainant ∧
  f.identifiesRespondent ∧
  f.identifiesStationCommanderAndPoliceStation ∧
  (f.stationCommanderEmailAvailable →
    f.recordsStationCommanderEmailWhenAvailable) ∧
  (f.stationCommanderFacsimileAvailable →
    f.recordsStationCommanderFacsimileWhenAvailable) ∧
  (f.stationCommanderPhoneAvailable →
    f.recordsStationCommanderPhoneWhenAvailable) ∧
  f.identifiesNationalCommissioner ∧
  (f.nationalCommissionerEmailAvailable →
    f.recordsNationalCommissionerEmailWhenAvailable) ∧
  (f.nationalCommissionerFacsimileAvailable →
    f.recordsNationalCommissionerFacsimileWhenAvailable) ∧
  (f.nationalCommissionerPhoneAvailable →
    f.recordsNationalCommissionerPhoneWhenAvailable) ∧
  f.statesFinalOrderWasGranted ∧
  f.statesFinalOrderIssueDateAndCourt ∧
  f.drawsAttentionToSection9_4 ∧
  f.completedAndSignedByClerk ∧
  f.clerkDateRecorded

/-- Regulation 32 service as incorporated by Regulation 29(2). The clerk
must serve each recipient; hand service requires a certified copy, while
electronic service is an independent permitted mode. The service return
must satisfy the common Regulation 32 return requirements. -/
structure Regulation29RecipientService where
  serviceEventIdentity : Nat
  recipientIdentity : Nat
  notificationDocumentIdentity : Nat
  notificationArtifactIdentity : Nat
  returnRecordIdentity : Nat
  returnServiceTimeMinutes : Nat
  serviceMode : RegulationServiceMode
  effectedByClerkOfCourt : Prop
  certifiedCopyHandedIfInPerson : Prop
  serviceTimeMinutes : Nat
  returnOfService : Regulation32ServiceReturn

def Regulation29RecipientServiceCompliant
    (s : Regulation29RecipientService) : Prop :=
  0 < s.serviceEventIdentity ∧
  0 < s.recipientIdentity ∧
  0 < s.notificationDocumentIdentity ∧
  0 < s.notificationArtifactIdentity ∧
  0 < s.returnRecordIdentity ∧
  s.returnServiceTimeMinutes = s.serviceTimeMinutes ∧
  s.effectedByClerkOfCourt ∧
  (s.serviceMode = .inPerson → s.certifiedCopyHandedIfInPerson) ∧
  s.returnOfService.serviceOccurred ∧
  (s.serviceMode = .inPerson → s.returnOfService.serviceWasByHand) ∧
  (s.serviceMode = .electronic → ¬ s.returnOfService.serviceWasByHand) ∧
  Regulation32ReturnCompliant s.returnOfService

/-- Regulation 29(1)–(3): notice to the area-relevant station commander and
the National Commissioner; service on both under Regulation 32; then
capture of Form 37 and both service returns on ICMS. -/
structure Regulation29IdentityLink where
  caseIdentity : Nat
  caseIdentityInForm37 : Nat
  complainantIdentity : Nat
  complainantIdentityInForm37 : Nat
  respondentIdentity : Nat
  respondentIdentityInForm37 : Nat
  respondentIdentityInFinalOrder : Nat
  finalOrderIdentity : Nat
  finalOrderIdentityInForm37 : Nat
  finalOrderIdentityInStationNotification : Nat
  finalOrderIdentityInCommissionerNotification : Nat
  stationCommanderIdentity : Nat
  stationCommanderIdentityInForm37 : Nat
  stationCommanderIdentityInService : Nat
  policeStationIdentity : Nat
  policeStationIdentityInForm37 : Nat
  respondentAreaIdentity : Nat
  respondentAreaIdentityUsedForStationSelection : Nat
  nationalCommissionerIdentity : Nat
  nationalCommissionerIdentityInForm37 : Nat
  nationalCommissionerIdentityInService : Nat
  clerkIdentity : Nat
  clerkIdentityInForm37 : Nat
  clerkIdentityInStationService : Nat
  clerkIdentityInCommissionerService : Nat
  form37Identity : Nat
  form37IdentityInStationService : Nat
  form37IdentityInCommissionerService : Nat

def Regulation29IdentityLinked (i : Regulation29IdentityLink) : Prop :=
  0 < i.caseIdentity ∧
  0 < i.complainantIdentity ∧
  0 < i.respondentIdentity ∧
  0 < i.finalOrderIdentity ∧
  0 < i.stationCommanderIdentity ∧
  0 < i.policeStationIdentity ∧
  0 < i.respondentAreaIdentity ∧
  0 < i.nationalCommissionerIdentity ∧
  0 < i.clerkIdentity ∧
  0 < i.form37Identity ∧
  i.caseIdentity = i.caseIdentityInForm37 ∧
  i.complainantIdentity = i.complainantIdentityInForm37 ∧
  i.respondentIdentity = i.respondentIdentityInForm37 ∧
  i.respondentIdentity = i.respondentIdentityInFinalOrder ∧
  i.finalOrderIdentity = i.finalOrderIdentityInForm37 ∧
  i.finalOrderIdentity = i.finalOrderIdentityInStationNotification ∧
  i.finalOrderIdentity = i.finalOrderIdentityInCommissionerNotification ∧
  i.stationCommanderIdentity = i.stationCommanderIdentityInForm37 ∧
  i.stationCommanderIdentity = i.stationCommanderIdentityInService ∧
  i.policeStationIdentity = i.policeStationIdentityInForm37 ∧
  i.respondentAreaIdentity = i.respondentAreaIdentityUsedForStationSelection ∧
  i.nationalCommissionerIdentity = i.nationalCommissionerIdentityInForm37 ∧
  i.nationalCommissionerIdentity = i.nationalCommissionerIdentityInService ∧
  i.clerkIdentity = i.clerkIdentityInForm37 ∧
  i.clerkIdentity = i.clerkIdentityInStationService ∧
  i.clerkIdentity = i.clerkIdentityInCommissionerService ∧
  i.form37Identity = i.form37IdentityInStationService ∧
  i.form37Identity = i.form37IdentityInCommissionerService

structure Regulation29FinalOrderNotification where
  identity : Regulation29IdentityLink
  form37 : Regulation29Form37Content
  form37CorrespondsSubstantially : Prop
  respondentAreaBasis : Regulation29RespondentAreaBasis
  stationServesSelectedRespondentArea : Prop
  nationalCommissionerIsCorrectRecipient : Prop
  notificationAsSoonAsReasonablyPossible : Prop
  protectionOrderIssueTimeMinutes : Nat
  notificationTimeMinutes : Nat
  stationCommanderService : Regulation29RecipientService
  nationalCommissionerService : Regulation29RecipientService
  bothServicesCompletedBeforeCapture : Prop
  formAndBothReturnsCapturedOnICMS : Prop

/-- Regulation 29(1)'s 24-hour outer limit is represented at minute
resolution. The separate "as soon as reasonably possible" obligation
remains an independent predicate in Regulation29Compliant. -/
def Regulation29Within24Hours (n : Regulation29FinalOrderNotification) : Prop :=
  n.protectionOrderIssueTimeMinutes ≤ n.notificationTimeMinutes ∧
  n.notificationTimeMinutes ≤ n.protectionOrderIssueTimeMinutes + 1440

def Regulation29Compliant (n : Regulation29FinalOrderNotification) : Prop :=
  Regulation29IdentityLinked n.identity ∧
  Regulation29Form37ContentComplete n.form37 ∧
  n.form37CorrespondsSubstantially ∧
  n.stationServesSelectedRespondentArea ∧
  n.nationalCommissionerIsCorrectRecipient ∧
  n.notificationAsSoonAsReasonablyPossible ∧
  Regulation29Within24Hours n ∧
  Regulation29RecipientServiceCompliant n.stationCommanderService ∧
  Regulation29RecipientServiceCompliant n.nationalCommissionerService ∧
  n.bothServicesCompletedBeforeCapture ∧
  n.formAndBothReturnsCapturedOnICMS



/-- Documentary provenance for Regulation 29's Form 37 notification to
the area-relevant station commander and National Commissioner, the two
separate Regulation 32 service returns, and the subsequent ICMS capture. -/
structure Regulation29NotificationSourceEvidence where
  form37DocumentIdentity : Nat
  form37DocumentIdentityInCourtRecord : Nat
  form37ArtifactIdentity : Nat
  form37ArtifactIdentityInCourtRecord : Nat
  finalOrderDocumentIdentity : Nat
  finalOrderDocumentIdentityInCourtRecord : Nat
  finalOrderArtifactIdentity : Nat
  finalOrderArtifactIdentityInCourtRecord : Nat
  stationNotificationArtifactIdentity : Nat
  stationNotificationArtifactIdentityInServicePacket : Nat
  commissionerNotificationArtifactIdentity : Nat
  commissionerNotificationArtifactIdentityInServicePacket : Nat
  stationReturnArtifactIdentity : Nat
  stationReturnArtifactIdentityInICMS : Nat
  commissionerReturnArtifactIdentity : Nat
  commissionerReturnArtifactIdentityInICMS : Nat
  stationReturnRecordIdentity : Nat
  stationReturnRecordIdentityInICMSCapture : Nat
  commissionerReturnRecordIdentity : Nat
  commissionerReturnRecordIdentityInICMSCapture : Nat
  icmsCaptureRecordIdentity : Nat
  icmsCaptureArtifactIdentity : Nat
  icmsCaptureArtifactIdentityInRecord : Nat
  caseIdentity : Nat
  caseIdentityInForm37 : Nat
  caseIdentityInStationService : Nat
  caseIdentityInCommissionerService : Nat
  complainantIdentity : Nat
  complainantIdentityInForm37 : Nat
  respondentIdentity : Nat
  respondentIdentityInForm37 : Nat
  respondentIdentityInFinalOrder : Nat
  finalOrderIdentity : Nat
  finalOrderIdentityInForm37 : Nat
  finalOrderIdentityInStationService : Nat
  finalOrderIdentityInCommissionerService : Nat
  stationCommanderIdentity : Nat
  stationCommanderIdentityInForm37 : Nat
  stationCommanderIdentityInService : Nat
  policeStationIdentity : Nat
  policeStationIdentityInForm37 : Nat
  respondentAreaIdentity : Nat
  respondentAreaIdentityInStationSelection : Nat
  nationalCommissionerIdentity : Nat
  nationalCommissionerIdentityInForm37 : Nat
  nationalCommissionerIdentityInService : Nat
  clerkIdentity : Nat
  clerkIdentityInForm37 : Nat
  clerkIdentityInStationService : Nat
  clerkIdentityInCommissionerService : Nat
  form37Identity : Nat
  form37IdentityInStationService : Nat
  form37IdentityInCommissionerService : Nat
  protectionOrderIssueTimeMinutes : Nat
  notificationTimeMinutes : Nat
  stationServiceTimeMinutes : Nat
  commissionerServiceTimeMinutes : Nat
  icmsCaptureTimeMinutes : Nat
  form37SourceOriginRecorded : Prop
  form37AuthenticityAssessmentRecorded : Prop
  finalOrderSourceOriginRecorded : Prop
  finalOrderAuthenticityAssessmentRecorded : Prop
  stationNotificationSourceOriginRecorded : Prop
  stationNotificationAuthenticityAssessmentRecorded : Prop
  commissionerNotificationSourceOriginRecorded : Prop
  commissionerNotificationAuthenticityAssessmentRecorded : Prop
  stationReturnSourceOriginRecorded : Prop
  stationReturnAuthenticityAssessmentRecorded : Prop
  commissionerReturnSourceOriginRecorded : Prop
  commissionerReturnAuthenticityAssessmentRecorded : Prop
  icmsCaptureSourceOriginRecorded : Prop
  form37ArtifactMatchesCourtRecord : Prop
  finalOrderArtifactMatchesCourtRecord : Prop
  stationReturnMatchesServiceAndICMS : Prop
  commissionerReturnMatchesServiceAndICMS : Prop

def Regulation29NotificationSourceEvidenceLinked
    (join : Regulation29FinalOrderNotification)
    (source : Regulation29NotificationSourceEvidence) : Prop :=
  Regulation29Compliant join ∧
  join.stationCommanderService.recipientIdentity =
    join.identity.stationCommanderIdentity ∧
  join.nationalCommissionerService.recipientIdentity =
    join.identity.nationalCommissionerIdentity ∧
  join.stationCommanderService.serviceEventIdentity ≠
    join.nationalCommissionerService.serviceEventIdentity ∧
  join.stationCommanderService.notificationDocumentIdentity =
    source.form37DocumentIdentity ∧
  join.nationalCommissionerService.notificationDocumentIdentity =
    source.form37DocumentIdentity ∧
  join.stationCommanderService.notificationArtifactIdentity =
    source.stationNotificationArtifactIdentity ∧
  join.nationalCommissionerService.notificationArtifactIdentity =
    source.commissionerNotificationArtifactIdentity ∧
  join.stationCommanderService.returnRecordIdentity =
    source.stationReturnRecordIdentity ∧
  join.nationalCommissionerService.returnRecordIdentity =
    source.commissionerReturnRecordIdentity ∧
  0 < source.form37DocumentIdentity ∧
  source.form37DocumentIdentity = source.form37DocumentIdentityInCourtRecord ∧
  0 < source.form37ArtifactIdentity ∧
  source.form37ArtifactIdentity = source.form37ArtifactIdentityInCourtRecord ∧
  0 < source.finalOrderDocumentIdentity ∧
  source.finalOrderDocumentIdentity = source.finalOrderDocumentIdentityInCourtRecord ∧
  0 < source.finalOrderArtifactIdentity ∧
  source.finalOrderArtifactIdentity = source.finalOrderArtifactIdentityInCourtRecord ∧
  0 < source.stationNotificationArtifactIdentity ∧
  source.stationNotificationArtifactIdentity =
    source.stationNotificationArtifactIdentityInServicePacket ∧
  0 < source.commissionerNotificationArtifactIdentity ∧
  source.commissionerNotificationArtifactIdentity =
    source.commissionerNotificationArtifactIdentityInServicePacket ∧
  0 < source.stationReturnArtifactIdentity ∧
  source.stationReturnArtifactIdentity = source.stationReturnArtifactIdentityInICMS ∧
  0 < source.commissionerReturnArtifactIdentity ∧
  source.commissionerReturnArtifactIdentity =
    source.commissionerReturnArtifactIdentityInICMS ∧
  0 < source.stationReturnRecordIdentity ∧
  source.stationReturnRecordIdentity =
    source.stationReturnRecordIdentityInICMSCapture ∧
  0 < source.commissionerReturnRecordIdentity ∧
  source.commissionerReturnRecordIdentity =
    source.commissionerReturnRecordIdentityInICMSCapture ∧
  source.stationReturnRecordIdentity ≠ source.commissionerReturnRecordIdentity ∧
  0 < source.icmsCaptureRecordIdentity ∧
  0 < source.icmsCaptureArtifactIdentity ∧
  source.icmsCaptureArtifactIdentity =
    source.icmsCaptureArtifactIdentityInRecord ∧
  source.caseIdentity = join.identity.caseIdentity ∧
  source.caseIdentity = source.caseIdentityInForm37 ∧
  source.caseIdentity = source.caseIdentityInStationService ∧
  source.caseIdentity = source.caseIdentityInCommissionerService ∧
  source.complainantIdentity = join.identity.complainantIdentity ∧
  source.complainantIdentity = source.complainantIdentityInForm37 ∧
  source.respondentIdentity = join.identity.respondentIdentity ∧
  source.respondentIdentity = source.respondentIdentityInForm37 ∧
  source.respondentIdentity = source.respondentIdentityInFinalOrder ∧
  source.finalOrderIdentity = join.identity.finalOrderIdentity ∧
  source.finalOrderIdentity = source.finalOrderIdentityInForm37 ∧
  source.finalOrderIdentity = source.finalOrderIdentityInStationService ∧
  source.finalOrderIdentity = source.finalOrderIdentityInCommissionerService ∧
  source.stationCommanderIdentity = join.identity.stationCommanderIdentity ∧
  source.stationCommanderIdentity = source.stationCommanderIdentityInForm37 ∧
  source.stationCommanderIdentity = source.stationCommanderIdentityInService ∧
  source.policeStationIdentity = join.identity.policeStationIdentity ∧
  source.policeStationIdentity = source.policeStationIdentityInForm37 ∧
  source.respondentAreaIdentity = join.identity.respondentAreaIdentity ∧
  source.respondentAreaIdentity = source.respondentAreaIdentityInStationSelection ∧
  source.nationalCommissionerIdentity = join.identity.nationalCommissionerIdentity ∧
  source.nationalCommissionerIdentity = source.nationalCommissionerIdentityInForm37 ∧
  source.nationalCommissionerIdentity = source.nationalCommissionerIdentityInService ∧
  source.clerkIdentity = join.identity.clerkIdentity ∧
  source.clerkIdentity = source.clerkIdentityInForm37 ∧
  source.clerkIdentity = source.clerkIdentityInStationService ∧
  source.clerkIdentity = source.clerkIdentityInCommissionerService ∧
  source.form37Identity = join.identity.form37Identity ∧
  source.form37Identity = source.form37IdentityInStationService ∧
  source.form37Identity = source.form37IdentityInCommissionerService ∧
  source.protectionOrderIssueTimeMinutes = join.protectionOrderIssueTimeMinutes ∧
  source.notificationTimeMinutes = join.notificationTimeMinutes ∧
  source.protectionOrderIssueTimeMinutes ≤ source.notificationTimeMinutes ∧
  source.notificationTimeMinutes ≤ source.stationServiceTimeMinutes ∧
  source.notificationTimeMinutes ≤ source.commissionerServiceTimeMinutes ∧
  source.stationServiceTimeMinutes =
    join.stationCommanderService.serviceTimeMinutes ∧
  source.commissionerServiceTimeMinutes =
    join.nationalCommissionerService.serviceTimeMinutes ∧
  source.stationServiceTimeMinutes ≤ source.icmsCaptureTimeMinutes ∧
  source.commissionerServiceTimeMinutes ≤ source.icmsCaptureTimeMinutes ∧
  source.form37SourceOriginRecorded ∧
  source.form37AuthenticityAssessmentRecorded ∧
  source.finalOrderSourceOriginRecorded ∧
  source.finalOrderAuthenticityAssessmentRecorded ∧
  source.stationNotificationSourceOriginRecorded ∧
  source.stationNotificationAuthenticityAssessmentRecorded ∧
  source.commissionerNotificationSourceOriginRecorded ∧
  source.commissionerNotificationAuthenticityAssessmentRecorded ∧
  source.stationReturnSourceOriginRecorded ∧
  source.stationReturnAuthenticityAssessmentRecorded ∧
  source.commissionerReturnSourceOriginRecorded ∧
  source.commissionerReturnAuthenticityAssessmentRecorded ∧
  source.icmsCaptureSourceOriginRecorded ∧
  source.form37ArtifactMatchesCourtRecord ∧
  source.finalOrderArtifactMatchesCourtRecord ∧
  source.stationReturnMatchesServiceAndICMS ∧
  source.commissionerReturnMatchesServiceAndICMS

/-- Regulation 23 respondent service is a hand-service event under
Regulation 32(1) or (2)(a)(i). Regulation 23(3)(a) expressly says the
*original* final order is served. The generic Regulation 32 certified-copy
predicate is deliberately not imposed here: the original/certified-copy
wording tension is preserved for source/legal review. -/
structure Regulation23RespondentServiceIdentityLink where
  serviceEventIdentity : Nat
  returnEventIdentity : Nat
  finalOrderIdentityInOrder : Nat
  finalOrderIdentityInServiceEvent : Nat
  caseReferenceInOrder : String
  caseReferenceInReturn : String
  respondentIdentityInOrder : Nat
  intendedRespondentIdentityInReturn : Nat
  actualPersonServedIdentity : Nat

structure Regulation23RespondentTo32ServiceJoin where
  finalOrder : Regulation23FinalProtectionOrder
  respondentWasPresentAtCourt : Prop
  authority : Regulation32ServiceAuthority
  serviceReturn : Regulation32ServiceReturn
  electronicProof : Regulation32ElectronicProof
  nonServiceAndAlternative : Regulation32NonServiceAndAlternative
  amendedDocument : Regulation32AmendedDocument
  identityLink : Regulation23RespondentServiceIdentityLink

def Regulation23RespondentServiceIdentityLinked
    (j : Regulation23RespondentTo32ServiceJoin) : Prop :=
  let l := j.identityLink
  l.finalOrderIdentityInOrder = l.finalOrderIdentityInServiceEvent ∧
  l.caseReferenceInOrder = l.caseReferenceInReturn ∧
  l.respondentIdentityInOrder = l.intendedRespondentIdentityInReturn ∧
  (j.serviceReturn.personServedWasNotIntendedRecipient →
    (l.actualPersonServedIdentity ≠ l.respondentIdentityInOrder ∧
     j.serviceReturn.relationshipToIntendedRecipientRecorded)) ∧
  (¬ j.serviceReturn.personServedWasNotIntendedRecipient →
    l.actualPersonServedIdentity = l.respondentIdentityInOrder) ∧
  l.serviceEventIdentity = l.returnEventIdentity

def Regulation23RespondentTo32ServiceJoinCompliant
    (j : Regulation23RespondentTo32ServiceJoin) : Prop :=
  Regulation23OrderAndRouteCompliant j.finalOrder ∧
  j.finalOrder.originalFinalOrderServedOnRespondent ∧
  j.authority.serviceMode = .inPerson ∧
  (j.authority.specialHandServiceDocument ↔
    ¬ j.respondentWasPresentAtCourt) ∧
  (j.respondentWasPresentAtCourt →
    j.authority.actor = .clerkOfCourt) ∧
  (¬ j.respondentWasPresentAtCourt →
    IsRegulation32HandServiceActor j.authority.actor) ∧
  j.authority.partyRequiringServiceBearsServiceCosts ∧
  Regulation32ReturnCompliant j.serviceReturn ∧
  j.serviceReturn.serviceOccurred ∧
  ¬ j.serviceReturn.nonServiceOccurred ∧
  j.serviceReturn.serviceWasByHand ∧
  ¬ j.electronicProof.electronicTransmissionUsed ∧
  Regulation32ElectronicCompliant j.electronicProof ∧
  Regulation32NonServiceCompliant j.nonServiceAndAlternative ∧
  Regulation32AmendedDocumentCompliant j.amendedDocument ∧
  Regulation23RespondentServiceIdentityLinked j

/-- Regulation 23(3)(b) requires the certified final-order copy and original
warrant to be served together on the complainant. This is a separate service
event and recipient from the respondent's original-order service. -/
structure Regulation23ComplainantServiceIdentityLink where
  serviceEventIdentity : Nat
  returnEventIdentity : Nat
  finalOrderIdentityInOrder : Nat
  finalOrderIdentityInServiceBundle : Nat
  warrantIdentityInWarrantRecord : Nat
  warrantIdentityInServiceBundle : Nat
  caseReferenceInOrder : String
  caseReferenceInReturn : String
  complainantIdentityInOrder : Nat
  complainantIdentityInServiceBundle : Nat
  complainantIdentityInReturn : Nat
  actualPersonServedIdentity : Nat

structure Regulation23ComplainantTo32ServiceJoin where
  finalOrder : Regulation23FinalProtectionOrder
  authority : Regulation32ServiceAuthority
  serviceReturn : Regulation32ServiceReturn
  electronicProof : Regulation32ElectronicProof
  nonServiceAndAlternative : Regulation32NonServiceAndAlternative
  amendedDocument : Regulation32AmendedDocument
  identityLink : Regulation23ComplainantServiceIdentityLink

def Regulation23ComplainantServiceIdentityLinked
    (j : Regulation23ComplainantTo32ServiceJoin) : Prop :=
  let l := j.identityLink
  l.finalOrderIdentityInOrder = l.finalOrderIdentityInServiceBundle ∧
  l.warrantIdentityInWarrantRecord = l.warrantIdentityInServiceBundle ∧
  l.caseReferenceInOrder = l.caseReferenceInReturn ∧
  l.complainantIdentityInOrder = l.complainantIdentityInServiceBundle ∧
  l.complainantIdentityInOrder = l.complainantIdentityInReturn ∧
  l.actualPersonServedIdentity = l.complainantIdentityInOrder ∧
  ¬ j.serviceReturn.personServedWasNotIntendedRecipient ∧
  l.serviceEventIdentity = l.returnEventIdentity

def Regulation23ComplainantTo32ServiceJoinCompliant
    (j : Regulation23ComplainantTo32ServiceJoin) : Prop :=
  Regulation23OrderAndRouteCompliant j.finalOrder ∧
  j.finalOrder.certifiedFinalOrderCopyServedOnComplainant ∧
  j.finalOrder.originalWarrantServedOnComplainant ∧
  j.authority.serviceMode = .inPerson ∧
  j.authority.actor = .clerkOfCourt ∧
  j.authority.certifiedCopyHandedToPersonServed ∧
  j.authority.partyRequiringServiceBearsServiceCosts ∧
  Regulation32Compliant j.authority j.serviceReturn j.electronicProof
    j.nonServiceAndAlternative j.amendedDocument ∧
  j.serviceReturn.serviceOccurred ∧
  ¬ j.serviceReturn.nonServiceOccurred ∧
  j.serviceReturn.serviceWasByHand ∧
  ¬ j.electronicProof.electronicTransmissionUsed ∧
  Regulation23ComplainantServiceIdentityLinked j

/-- The two Regulation 23 service bundles must concern the same final order
and case, while retaining distinct respondent and complainant recipients. -/
def Regulation23To32ServiceBundleCompliant
    (respondent : Regulation23RespondentTo32ServiceJoin)
    (complainant : Regulation23ComplainantTo32ServiceJoin) : Prop :=
  Regulation23RespondentTo32ServiceJoinCompliant respondent ∧
  Regulation23ComplainantTo32ServiceJoinCompliant complainant ∧
  respondent.identityLink.finalOrderIdentityInOrder =
    complainant.identityLink.finalOrderIdentityInOrder ∧
  respondent.identityLink.caseReferenceInOrder =
    complainant.identityLink.caseReferenceInOrder

/-- Source evidence for the final Form 29/Form 30 order. The form identity
is conditional on the statutory route: Form 29 for an interim-order route
and Form 30 for the no-interim-order / CPA s 60(12) route. -/
structure Regulation23FinalOrderSourceEvidence where
  sourceDocumentIdentity : Nat
  sourceDocumentIdentityInCourtRecord : Nat
  sourceArtifactIdentity : Nat
  sourceArtifactIdentityInCourtRecord : Nat
  finalOrderIdentity : Nat
  finalOrderIdentityInCourtRecord : Nat
  form29Identity : Option Nat
  form30Identity : Option Nat
  caseReference : String
  caseReferenceInCourtRecord : String
  issuingCourtIdentity : Nat
  issuingCourtIdentityInCourtRecord : Nat
  issuingJudicialOfficerIdentity : Nat
  issuingJudicialOfficerIdentityInCourtRecord : Nat
  sourceOriginRecorded : Prop
  authenticityAssessmentRecorded : Prop
  artifactMatchesCourtRecord : Prop
  issuanceRecordMatchesCourtRecord : Prop

def Regulation23FinalOrderSourceEvidenceLinked
    (order : Regulation23FinalProtectionOrder)
    (source : Regulation23FinalOrderSourceEvidence) : Prop :=
  Regulation23OrderAndRouteCompliant order ∧
  0 < source.sourceDocumentIdentity ∧
  source.sourceDocumentIdentity = source.sourceDocumentIdentityInCourtRecord ∧
  0 < source.sourceArtifactIdentity ∧
  source.sourceArtifactIdentity = source.sourceArtifactIdentityInCourtRecord ∧
  0 < source.finalOrderIdentity ∧
  source.finalOrderIdentity = source.finalOrderIdentityInCourtRecord ∧
  (order.finalOrderForm29CorrespondsSubstantially →
    (∃ formIdentity, source.form29Identity = some formIdentity ∧ 0 < formIdentity)) ∧
  (¬ order.finalOrderForm29CorrespondsSubstantially →
    source.form29Identity = none) ∧
  (order.finalOrderForm30CorrespondsSubstantially →
    (∃ formIdentity, source.form30Identity = some formIdentity ∧ 0 < formIdentity)) ∧
  (¬ order.finalOrderForm30CorrespondsSubstantially →
    source.form30Identity = none) ∧
  source.caseReference = source.caseReferenceInCourtRecord ∧
  0 < source.issuingCourtIdentity ∧
  source.issuingCourtIdentity = source.issuingCourtIdentityInCourtRecord ∧
  0 < source.issuingJudicialOfficerIdentity ∧
  source.issuingJudicialOfficerIdentity =
    source.issuingJudicialOfficerIdentityInCourtRecord ∧
  source.sourceOriginRecorded ∧
  source.authenticityAssessmentRecorded ∧
  source.artifactMatchesCourtRecord ∧
  source.issuanceRecordMatchesCourtRecord

/-- Source evidence for the original warrant served with the certified
final-order copy on the complainant. The warrant remains a distinct
instrument from the final order. -/
structure Regulation23WarrantSourceEvidence where
  sourceDocumentIdentity : Nat
  sourceDocumentIdentityInCourtRecord : Nat
  sourceArtifactIdentity : Nat
  sourceArtifactIdentityInCourtRecord : Nat
  warrantIdentity : Nat
  warrantIdentityInCourtRecord : Nat
  warrantIdentityInServiceBundle : Nat
  finalOrderIdentity : Nat
  finalOrderIdentityInServiceBundle : Nat
  caseReference : String
  caseReferenceInCourtRecord : String
  complainantIdentity : Nat
  complainantIdentityInServiceBundle : Nat
  issuingCourtIdentity : Nat
  issuingCourtIdentityInCourtRecord : Nat
  issuingJudicialOfficerIdentity : Nat
  issuingJudicialOfficerIdentityInCourtRecord : Nat
  sourceOriginRecorded : Prop
  authenticityAssessmentRecorded : Prop
  artifactMatchesCourtRecord : Prop
  issuanceRecordMatchesCourtRecord : Prop

def Regulation23WarrantSourceEvidenceLinked
    (join : Regulation23ComplainantTo32ServiceJoin)
    (source : Regulation23WarrantSourceEvidence) : Prop :=
  Regulation23ComplainantTo32ServiceJoinCompliant join ∧
  0 < source.sourceDocumentIdentity ∧
  source.sourceDocumentIdentity = source.sourceDocumentIdentityInCourtRecord ∧
  0 < source.sourceArtifactIdentity ∧
  source.sourceArtifactIdentity = source.sourceArtifactIdentityInCourtRecord ∧
  0 < source.warrantIdentity ∧
  source.warrantIdentity = source.warrantIdentityInCourtRecord ∧
  source.warrantIdentity = join.identityLink.warrantIdentityInWarrantRecord ∧
  source.warrantIdentity = source.warrantIdentityInServiceBundle ∧
  source.finalOrderIdentity = join.identityLink.finalOrderIdentityInOrder ∧
  source.finalOrderIdentity = source.finalOrderIdentityInServiceBundle ∧
  source.caseReference = join.identityLink.caseReferenceInOrder ∧
  source.caseReference = source.caseReferenceInCourtRecord ∧
  source.complainantIdentity = join.identityLink.complainantIdentityInOrder ∧
  source.complainantIdentity = source.complainantIdentityInServiceBundle ∧
  0 < source.issuingCourtIdentity ∧
  source.issuingCourtIdentity = source.issuingCourtIdentityInCourtRecord ∧
  0 < source.issuingJudicialOfficerIdentity ∧
  source.issuingJudicialOfficerIdentity =
    source.issuingJudicialOfficerIdentityInCourtRecord ∧
  source.sourceOriginRecorded ∧
  source.authenticityAssessmentRecorded ∧
  source.artifactMatchesCourtRecord ∧
  source.issuanceRecordMatchesCourtRecord

/-- Source evidence for a Regulation 23 hand-service return. The return
is tied to one recipient and service event; respondent and complainant
service events are never collapsed into a single event. -/
structure Regulation23ServiceReturnSourceEvidence where
  sourceDocumentIdentity : Nat
  sourceDocumentIdentityInCourtRecord : Nat
  sourceArtifactIdentity : Nat
  sourceArtifactIdentityInRepository : Nat
  serviceEventIdentity : Nat
  serviceEventIdentityInReturn : Nat
  caseReference : String
  caseReferenceInReturn : String
  intendedRecipientIdentity : Nat
  intendedRecipientIdentityInReturn : Nat
  actualPersonServedIdentity : Nat
  actualPersonServedIdentityInReturn : Nat
  sourceOriginRecorded : Prop
  authenticityAssessmentRecorded : Prop
  artifactMatchesCourtRecord : Prop
  returnMatchesServiceRecord : Prop

def Regulation23ServiceReturnSourceEvidenceLinked
    (source : Regulation23ServiceReturnSourceEvidence)
    (serviceEventIdentity : Nat)
    (caseReference : String)
    (intendedRecipientIdentity actualPersonServedIdentity : Nat) : Prop :=
  0 < source.sourceDocumentIdentity ∧
  source.sourceDocumentIdentity = source.sourceDocumentIdentityInCourtRecord ∧
  0 < source.sourceArtifactIdentity ∧
  source.sourceArtifactIdentity = source.sourceArtifactIdentityInRepository ∧
  source.serviceEventIdentity = serviceEventIdentity ∧
  source.serviceEventIdentity = source.serviceEventIdentityInReturn ∧
  source.caseReference = caseReference ∧
  source.caseReference = source.caseReferenceInReturn ∧
  source.intendedRecipientIdentity = intendedRecipientIdentity ∧
  source.intendedRecipientIdentity =
    source.intendedRecipientIdentityInReturn ∧
  source.actualPersonServedIdentity = actualPersonServedIdentity ∧
  source.actualPersonServedIdentity =
    source.actualPersonServedIdentityInReturn ∧
  source.sourceOriginRecorded ∧
  source.authenticityAssessmentRecorded ∧
  source.artifactMatchesCourtRecord ∧
  source.returnMatchesServiceRecord

def Regulation23RespondentServiceSourceProvenanceLinked
    (join : Regulation23RespondentTo32ServiceJoin)
    (orderSource : Regulation23FinalOrderSourceEvidence)
    (returnSource : Regulation23ServiceReturnSourceEvidence) : Prop :=
  Regulation23RespondentTo32ServiceJoinCompliant join ∧
  Regulation23FinalOrderSourceEvidenceLinked join.finalOrder orderSource ∧
  orderSource.finalOrderIdentity =
    join.identityLink.finalOrderIdentityInOrder ∧
  orderSource.caseReference = join.identityLink.caseReferenceInOrder ∧
  Regulation23ServiceReturnSourceEvidenceLinked returnSource
    join.identityLink.serviceEventIdentity
    join.identityLink.caseReferenceInOrder
    join.identityLink.respondentIdentityInOrder
    join.identityLink.actualPersonServedIdentity

def Regulation23ComplainantServiceSourceProvenanceLinked
    (join : Regulation23ComplainantTo32ServiceJoin)
    (orderSource : Regulation23FinalOrderSourceEvidence)
    (warrantSource : Regulation23WarrantSourceEvidence)
    (returnSource : Regulation23ServiceReturnSourceEvidence) : Prop :=
  Regulation23ComplainantTo32ServiceJoinCompliant join ∧
  Regulation23FinalOrderSourceEvidenceLinked join.finalOrder orderSource ∧
  orderSource.finalOrderIdentity =
    join.identityLink.finalOrderIdentityInOrder ∧
  orderSource.caseReference = join.identityLink.caseReferenceInOrder ∧
  Regulation23WarrantSourceEvidenceLinked join warrantSource ∧
  Regulation23ServiceReturnSourceEvidenceLinked returnSource
    join.identityLink.serviceEventIdentity
    join.identityLink.caseReferenceInOrder
    join.identityLink.complainantIdentityInOrder
    join.identityLink.actualPersonServedIdentity

theorem regulation23_respondent_service_preserves_final_order_identity
    (j : Regulation23RespondentTo32ServiceJoin)
    (h : Regulation23RespondentTo32ServiceJoinCompliant j) :
    j.identityLink.finalOrderIdentityInOrder =
      j.identityLink.finalOrderIdentityInServiceEvent := by
  rcases h with ⟨_, _, _, _, _, _, _, _, _, _, _, _, _, _, _, hIdentity⟩
  exact hIdentity.1

theorem regulation23_complainant_service_preserves_warrant_identity
    (j : Regulation23ComplainantTo32ServiceJoin)
    (h : Regulation23ComplainantTo32ServiceJoinCompliant j) :
    j.identityLink.warrantIdentityInWarrantRecord =
      j.identityLink.warrantIdentityInServiceBundle := by
  rcases h with ⟨_, _, _, _, _, _, _, _, _, _, _, _, hIdentity⟩
  exact hIdentity.2.1

/-- The two kinds of Regulation 23 service bundle that may enter the
Regulation 32 alternative-service route. -/
inductive Regulation23ServiceBundleKind
  | respondentOriginalFinalOrder
  | complainantCertifiedOrderAndWarrant
  deriving DecidableEq, Repr

structure Regulation23AlternativeServiceIdentityLink where
  serviceEventIdentity : Nat
  returnEventIdentity : Nat
  form40DocumentIdentity : Nat
  form40ArtifactIdentity : Nat
  finalOrderIdentityInOrder : Nat
  finalOrderIdentityInAlternativeRequest : Nat
  warrantIdentityInWarrantRecord : Option Nat
  warrantIdentityInAlternativeRequest : Option Nat
  caseReferenceInOrder : String
  caseReferenceInReturn : String
  intendedRecipientIdentityInOrder : Nat
  intendedRecipientIdentityInReturn : Nat
  intendedRecipientIdentityInForm41 : Nat
  serviceRequesterIdentityInRecord : Nat
  serviceRequesterIdentityInNotification : Nat
  serviceRequesterIdentityInForm41 : Nat
  alternativeRequestIdentity : Nat
  alternativeRequestIdentityInForm41 : Nat
  alternativeOrderIdentity : Nat
  alternativeOrderIdentityInForm42 : Nat

/-- One concrete unsuccessful attempt in the initial Regulation 23
hand-service event. -/
structure Regulation23InitialNonServiceAttemptEvidence where
  attemptIdentity : Nat
  serviceEventIdentity : Nat
  documentIdentity : Nat
  intendedRecipientIdentity : Nat
  attemptedAtMinutes : Nat
  attemptDescriptionRecorded : Prop
  outcomeOrReasonRecorded : Prop

/-- The failed initial hand-service attempt for a Regulation 23
alternative-service request. This local event record avoids treating the
later Form 40 implementation as an implicit dependency of Regulation 23. -/
structure Regulation23InitialForm40EventEvidence where
  serviceEventIdentity : Nat
  returnEventIdentity : Nat
  documentIdentity : Nat
  intendedRecipientIdentity : Nat
  serverIdentity : Nat
  serverActor : Regulation32ServiceActor
  returnFiler : Regulation32ServiceActor
  authorityActor : Regulation32ServiceActor
  serviceMode : RegulationServiceMode
  specialHandServiceDocument : Prop
  handServiceDeclared : Prop
  nonServiceDeclared : Prop
  nonServiceReasonRecorded : Prop
  nonServiceAttemptsRecorded : Prop
  nonServiceAttempts : List Regulation23InitialNonServiceAttemptEvidence

def Regulation23InitialForm40EventEvidenceCompliant
    (e : Regulation23InitialForm40EventEvidence)
    (authority : Regulation32ServiceAuthority)
    (identity : Regulation23AlternativeServiceIdentityLink) : Prop :=
  0 < e.serviceEventIdentity ∧
  e.serviceEventIdentity = e.returnEventIdentity ∧
  e.serviceEventIdentity = identity.serviceEventIdentity ∧
  0 < e.documentIdentity ∧
  e.documentIdentity = identity.finalOrderIdentityInOrder ∧
  0 < e.intendedRecipientIdentity ∧
  e.intendedRecipientIdentity = identity.intendedRecipientIdentityInOrder ∧
  0 < e.serverIdentity ∧
  e.serverActor = e.returnFiler ∧
  e.serverActor = e.authorityActor ∧
  e.authorityActor = authority.actor ∧
  e.serviceMode = .inPerson ∧
  e.serviceMode = authority.serviceMode ∧
  e.specialHandServiceDocument = authority.specialHandServiceDocument ∧
  e.handServiceDeclared ∧
  e.nonServiceDeclared ∧
  e.nonServiceReasonRecorded ∧
  e.nonServiceAttemptsRecorded ∧
  e.nonServiceAttempts ≠ [] ∧
  (∀ attempt ∈ e.nonServiceAttempts,
    0 < attempt.attemptIdentity ∧
    attempt.serviceEventIdentity = e.serviceEventIdentity ∧
    attempt.documentIdentity = e.documentIdentity ∧
    attempt.intendedRecipientIdentity = e.intendedRecipientIdentity ∧
    attempt.attemptDescriptionRecorded ∧
    attempt.outcomeOrReasonRecorded)

structure Regulation23AlternativeServiceJoin where
  finalOrder : Regulation23FinalProtectionOrder
  bundleKind : Regulation23ServiceBundleKind
  respondentWasPresentAtCourt : Prop
  initialServiceAuthority : Regulation32ServiceAuthority
  initialServiceEvent : Regulation23InitialForm40EventEvidence
  nonServiceReturn : Regulation32ServiceReturn
  nonServiceAndAlternative : Regulation32NonServiceAndAlternative
  identityLink : Regulation23AlternativeServiceIdentityLink

def Regulation23AlternativeServiceIdentityLinked
    (j : Regulation23AlternativeServiceJoin) : Prop :=
  let l := j.identityLink
  0 < l.form40DocumentIdentity ∧
  0 < l.form40ArtifactIdentity ∧
  l.finalOrderIdentityInOrder = l.finalOrderIdentityInAlternativeRequest ∧
  (match j.bundleKind with
   | .respondentOriginalFinalOrder =>
       l.warrantIdentityInWarrantRecord = none ∧
       l.warrantIdentityInAlternativeRequest = none
   | .complainantCertifiedOrderAndWarrant =>
       (∃ warrant, l.warrantIdentityInWarrantRecord = some warrant ∧
         0 < warrant ∧
         l.warrantIdentityInAlternativeRequest = some warrant)) ∧
  l.caseReferenceInOrder = l.caseReferenceInReturn ∧
  l.intendedRecipientIdentityInOrder = l.intendedRecipientIdentityInReturn ∧
  l.intendedRecipientIdentityInOrder = l.intendedRecipientIdentityInForm41 ∧
  l.serviceRequesterIdentityInRecord =
    l.serviceRequesterIdentityInNotification ∧
  l.serviceRequesterIdentityInRecord = l.serviceRequesterIdentityInForm41 ∧
  l.alternativeRequestIdentity = l.alternativeRequestIdentityInForm41 ∧
  l.alternativeOrderIdentity = l.alternativeOrderIdentityInForm42 ∧
  l.serviceEventIdentity = l.returnEventIdentity

def Regulation23AlternativeServiceJoinCompliant
    (j : Regulation23AlternativeServiceJoin) : Prop :=
  Regulation23OrderAndRouteCompliant j.finalOrder ∧
  j.initialServiceAuthority.serviceMode = .inPerson ∧
  (match j.bundleKind with
   | .respondentOriginalFinalOrder =>
       (j.initialServiceAuthority.specialHandServiceDocument ↔
         ¬ j.respondentWasPresentAtCourt) ∧
       (j.respondentWasPresentAtCourt →
         j.initialServiceAuthority.actor = .clerkOfCourt) ∧
       (¬ j.respondentWasPresentAtCourt →
         IsRegulation32HandServiceActor j.initialServiceAuthority.actor)
   | .complainantCertifiedOrderAndWarrant =>
       (¬ j.initialServiceAuthority.specialHandServiceDocument ∧
        j.initialServiceAuthority.actor = .clerkOfCourt)) ∧
  j.initialServiceAuthority.partyRequiringServiceBearsServiceCosts ∧
  Regulation23InitialForm40EventEvidenceCompliant
    j.initialServiceEvent j.initialServiceAuthority j.identityLink ∧
  Regulation32ReturnCompliant j.nonServiceReturn ∧
  ¬ j.nonServiceReturn.serviceOccurred ∧
  j.nonServiceReturn.nonServiceOccurred ∧
  j.nonServiceReturn.serviceWasByHand ∧
  j.nonServiceAndAlternative.personCannotBeServedByAnyPermittedMeans ∧
  j.nonServiceAndAlternative.clerkImmediatelyNotifiesPersonRequiringServiceForSubstitutedService ∧
  j.nonServiceAndAlternative.alternativeServiceRequested ∧
  j.nonServiceAndAlternative.requestCorrespondsSubstantiallyWithForm41 ∧
  j.nonServiceAndAlternative.proposedServiceLikelihoodAssessment.ServiceRequesterDetermined ∧
  j.nonServiceAndAlternative.courtAuthorisesAlternativeService ∧
  j.nonServiceAndAlternative.courtOrderCorrespondsSubstantiallyWithForm42 ∧
  Regulation32NonServiceCompliant j.nonServiceAndAlternative ∧
  Regulation23AlternativeServiceIdentityLinked j

/-- Documentary provenance for the Regulation 23 non-service and
alternative-service chain. The Form 40 return, Form 41 request, Form 42
order and immediate requester notification remain distinct artifacts.
The warrant is conditional: present for the complainant order-and-warrant
bundle, absent for the respondent original-order bundle. -/
structure Regulation23AlternativeServiceSourceEvidence where
  form40DocumentIdentity : Nat
  form40DocumentIdentityInCourtRecord : Nat
  form40ArtifactIdentity : Nat
  form40ArtifactIdentityInCourtRecord : Nat
  form41DocumentIdentity : Nat
  form41DocumentIdentityInCourtRecord : Nat
  form41ArtifactIdentity : Nat
  form41ArtifactIdentityInCourtRecord : Nat
  form42DocumentIdentity : Nat
  form42DocumentIdentityInCourtRecord : Nat
  form42ArtifactIdentity : Nat
  form42ArtifactIdentityInCourtRecord : Nat
  requesterNotificationDocumentIdentity : Nat
  requesterNotificationDocumentIdentityInRecord : Nat
  requesterNotificationArtifactIdentity : Nat
  requesterNotificationArtifactIdentityInRecord : Nat
  finalOrderIdentity : Nat
  caseReference : String
  intendedRecipientIdentity : Nat
  serviceRequesterIdentity : Nat
  alternativeRequestIdentity : Nat
  alternativeOrderIdentity : Nat
  serviceEventIdentity : Nat
  warrantIdentity : Option Nat
  warrantSourceDocumentIdentity : Option Nat
  warrantSourceDocumentIdentityInCourtRecord : Option Nat
  warrantSourceArtifactIdentity : Option Nat
  warrantSourceArtifactIdentityInCourtRecord : Option Nat
  warrantSourceOriginRecorded : Prop
  warrantAuthenticityAssessmentRecorded : Prop
  warrantArtifactMatchesCourtRecord : Prop
  form40SourceOriginRecorded : Prop
  form40AuthenticityAssessmentRecorded : Prop
  form41SourceOriginRecorded : Prop
  form41AuthenticityAssessmentRecorded : Prop
  form42SourceOriginRecorded : Prop
  form42AuthenticityAssessmentRecorded : Prop
  requesterNotificationSourceOriginRecorded : Prop
  requesterNotificationAuthenticityAssessmentRecorded : Prop
  form40ArtifactMatchesCourtRecord : Prop
  form41ArtifactMatchesCourtRecord : Prop
  form42ArtifactMatchesCourtRecord : Prop
  requesterNotificationArtifactMatchesRecord : Prop

def Regulation23AlternativeServiceSourceEvidenceLinked
    (join : Regulation23AlternativeServiceJoin)
    (source : Regulation23AlternativeServiceSourceEvidence) : Prop :=
  Regulation23AlternativeServiceJoinCompliant join ∧
  0 < source.form40DocumentIdentity ∧
  source.form40DocumentIdentity = source.form40DocumentIdentityInCourtRecord ∧
  source.form40DocumentIdentity = join.identityLink.form40DocumentIdentity ∧
  0 < source.form40ArtifactIdentity ∧
  source.form40ArtifactIdentity = source.form40ArtifactIdentityInCourtRecord ∧
  source.form40ArtifactIdentity = join.identityLink.form40ArtifactIdentity ∧
  0 < source.form41DocumentIdentity ∧
  source.form41DocumentIdentity = source.form41DocumentIdentityInCourtRecord ∧
  0 < source.form41ArtifactIdentity ∧
  source.form41ArtifactIdentity = source.form41ArtifactIdentityInCourtRecord ∧
  0 < source.form42DocumentIdentity ∧
  source.form42DocumentIdentity = source.form42DocumentIdentityInCourtRecord ∧
  0 < source.form42ArtifactIdentity ∧
  source.form42ArtifactIdentity = source.form42ArtifactIdentityInCourtRecord ∧
  0 < source.requesterNotificationDocumentIdentity ∧
  source.requesterNotificationDocumentIdentity =
    source.requesterNotificationDocumentIdentityInRecord ∧
  0 < source.requesterNotificationArtifactIdentity ∧
  source.requesterNotificationArtifactIdentity =
    source.requesterNotificationArtifactIdentityInRecord ∧
  0 < source.finalOrderIdentity ∧
  source.finalOrderIdentity = join.identityLink.finalOrderIdentityInOrder ∧
  source.caseReference ≠ "" ∧
  source.caseReference = join.identityLink.caseReferenceInOrder ∧
  source.caseReference = join.identityLink.caseReferenceInReturn ∧
  0 < source.intendedRecipientIdentity ∧
  source.intendedRecipientIdentity =
    join.identityLink.intendedRecipientIdentityInOrder ∧
  source.intendedRecipientIdentity =
    join.identityLink.intendedRecipientIdentityInReturn ∧
  source.intendedRecipientIdentity =
    join.identityLink.intendedRecipientIdentityInForm41 ∧
  0 < source.serviceRequesterIdentity ∧
  source.serviceRequesterIdentity =
    join.identityLink.serviceRequesterIdentityInRecord ∧
  source.serviceRequesterIdentity =
    join.identityLink.serviceRequesterIdentityInNotification ∧
  source.serviceRequesterIdentity =
    join.identityLink.serviceRequesterIdentityInForm41 ∧
  0 < source.alternativeRequestIdentity ∧
  source.alternativeRequestIdentity =
    join.identityLink.alternativeRequestIdentity ∧
  source.alternativeRequestIdentity =
    join.identityLink.alternativeRequestIdentityInForm41 ∧
  0 < source.alternativeOrderIdentity ∧
  source.alternativeOrderIdentity =
    join.identityLink.alternativeOrderIdentity ∧
  source.alternativeOrderIdentity =
    join.identityLink.alternativeOrderIdentityInForm42 ∧
  0 < source.serviceEventIdentity ∧
  source.serviceEventIdentity = join.identityLink.serviceEventIdentity ∧
  source.warrantIdentity = join.identityLink.warrantIdentityInWarrantRecord ∧
  source.warrantIdentity = join.identityLink.warrantIdentityInAlternativeRequest ∧
  (match source.warrantIdentity, source.warrantSourceDocumentIdentity,
      source.warrantSourceDocumentIdentityInCourtRecord,
      source.warrantSourceArtifactIdentity,
      source.warrantSourceArtifactIdentityInCourtRecord with
   | none, none, none, none, none =>
       ¬ source.warrantSourceOriginRecorded ∧
       ¬ source.warrantAuthenticityAssessmentRecorded ∧
       ¬ source.warrantArtifactMatchesCourtRecord
   | some warrant, some document, some documentInRecord,
       some artifact, some artifactInRecord =>
       0 < warrant ∧
       0 < document ∧ document = documentInRecord ∧
       0 < artifact ∧ artifact = artifactInRecord ∧
       source.warrantSourceOriginRecorded ∧
       source.warrantAuthenticityAssessmentRecorded ∧
       source.warrantArtifactMatchesCourtRecord
   | _, _, _, _, _ => False) ∧
  source.form40SourceOriginRecorded ∧
  source.form40AuthenticityAssessmentRecorded ∧
  source.form41SourceOriginRecorded ∧
  source.form41AuthenticityAssessmentRecorded ∧
  source.form42SourceOriginRecorded ∧
  source.form42AuthenticityAssessmentRecorded ∧
  source.requesterNotificationSourceOriginRecorded ∧
  source.requesterNotificationAuthenticityAssessmentRecorded ∧
  source.form40ArtifactMatchesCourtRecord ∧
  source.form41ArtifactMatchesCourtRecord ∧
  source.form42ArtifactMatchesCourtRecord ∧
  source.requesterNotificationArtifactMatchesRecord

/-- Cross-regulation continuity between Regulation 23(3)(b)'s
complainant service bundle and Regulation 25's same warrant/order issue,
repository capture and police-station submission. The source records are
kept separate but must identify the same order, warrant, complainant and
case reference. -/
structure Regulation23To25WarrantContinuity where
  complainantService : Regulation23ComplainantTo32ServiceJoin
  regulation23WarrantSource : Regulation23WarrantSourceEvidence
  warrantIssue : Regulation25WarrantJoin
  regulation25WarrantSource : Regulation25WarrantSourceEvidence

def Regulation23To25WarrantContinuityCompliant
    (j : Regulation23To25WarrantContinuity) : Prop :=
  Regulation23ComplainantTo32ServiceJoinCompliant j.complainantService ∧
  Regulation23WarrantSourceEvidenceLinked
    j.complainantService j.regulation23WarrantSource ∧
  Regulation25WarrantSourceEvidenceLinked
    j.warrantIssue j.regulation25WarrantSource ∧
  j.complainantService.identityLink.finalOrderIdentityInOrder =
    j.warrantIssue.identityLink.protectionOrderIdentity ∧
  j.complainantService.identityLink.warrantIdentityInWarrantRecord =
    j.warrantIssue.identityLink.warrantIdentity ∧
  j.complainantService.identityLink.complainantIdentityInOrder =
    j.warrantIssue.identityLink.complainantIdentityInOrder ∧
  j.complainantService.identityLink.caseReferenceInOrder =
    j.warrantIssue.identityLink.caseReference ∧
  j.warrantIssue.identityLink.caseReference =
    j.regulation25WarrantSource.caseReference

/-- A Regulation 24 party-specific service event. Form 31 is present
when the interim order is extended or discharged; Form 32 is present only
when the return date is extended. -/
inductive Regulation24ServiceRecipient
  | complainant
  | respondent
  deriving DecidableEq, Repr

structure Regulation24PartyServiceIdentityLink where
  serviceEventIdentity : Nat
  returnEventIdentity : Nat
  caseReferenceInNotice : String
  caseReferenceInReturn : String
  interimOrderIdentityInNotice : Nat
  interimOrderIdentityInServiceRecord : Nat
  form31IdentityInNotice : Option Nat
  form31IdentityInServiceRecord : Option Nat
  form32IdentityInNotice : Option Nat
  form32IdentityInServiceRecord : Option Nat
  partyIdentityInNotice : Nat
  partyIdentityInServiceRecord : Nat
  partyIdentityInReturn : Nat
  actualPersonServedIdentity : Nat

structure Regulation24PartyServiceJoin where
  notice : Regulation24ExtendedDateNotice
  recipient : Regulation24ServiceRecipient
  authority : Regulation32ServiceAuthority
  serviceReturn : Regulation32ServiceReturn
  electronicProof : Regulation32ElectronicProof
  nonServiceAndAlternative : Regulation32NonServiceAndAlternative
  amendedDocument : Regulation32AmendedDocument
  identityLink : Regulation24PartyServiceIdentityLink

def Regulation24PartyServiceIdentityLinked
    (j : Regulation24PartyServiceJoin) : Prop :=
  let l := j.identityLink
  l.caseReferenceInNotice = l.caseReferenceInReturn ∧
  l.interimOrderIdentityInNotice = l.interimOrderIdentityInServiceRecord ∧
  (j.notice.interimOrderExtendedOrDischarged →
    (l.form31IdentityInNotice.isSome ∧
     l.form31IdentityInNotice = l.form31IdentityInServiceRecord)) ∧
  (¬ j.notice.interimOrderExtendedOrDischarged →
    (l.form31IdentityInNotice = none ∧
     l.form31IdentityInServiceRecord = none)) ∧
  (j.notice.interimOrderExtended →
    (l.form32IdentityInNotice.isSome ∧
     l.form32IdentityInNotice = l.form32IdentityInServiceRecord)) ∧
  (¬ j.notice.interimOrderExtended →
    (l.form32IdentityInNotice = none ∧
     l.form32IdentityInServiceRecord = none)) ∧
  l.partyIdentityInNotice = l.partyIdentityInServiceRecord ∧
  l.partyIdentityInNotice = l.partyIdentityInReturn ∧
  (j.serviceReturn.personServedWasNotIntendedRecipient →
    (l.actualPersonServedIdentity ≠ l.partyIdentityInNotice ∧
     j.serviceReturn.relationshipToIntendedRecipientRecorded)) ∧
  (¬ j.serviceReturn.personServedWasNotIntendedRecipient →
    l.actualPersonServedIdentity = l.partyIdentityInNotice) ∧
  l.serviceEventIdentity = l.returnEventIdentity

def Regulation24PartyServiceJoinCompliant
    (j : Regulation24PartyServiceJoin) : Prop :=
  Regulation24Compliant j.notice ∧
  Regulation24FormsRequired j.notice ∧
  j.authority.actor = .clerkOfCourt ∧
  Regulation32Compliant j.authority j.serviceReturn j.electronicProof
    j.nonServiceAndAlternative j.amendedDocument ∧
  j.serviceReturn.serviceOccurred ∧
  ¬ j.serviceReturn.nonServiceOccurred ∧
  Regulation24PartyServiceIdentityLinked j

/-- Source evidence for a successful Regulation 24 party-specific service
event. Form 31/Form 32 are independently identified in the notice and
service record; absent forms remain explicit none values. -/
structure Regulation24PartyServiceSourceEvidence where
  noticeDocumentIdentity : Nat
  noticeDocumentIdentityInCourtRecord : Nat
  noticeArtifactIdentity : Nat
  noticeArtifactIdentityInRepository : Nat
  interimOrderIdentity : Nat
  interimOrderIdentityInNotice : Nat
  form31Identity : Option Nat
  form31IdentityInNotice : Option Nat
  form31IdentityInServiceRecord : Option Nat
  form32Identity : Option Nat
  form32IdentityInNotice : Option Nat
  form32IdentityInServiceRecord : Option Nat
  serviceReturnDocumentIdentity : Nat
  serviceReturnDocumentIdentityInCourtRecord : Nat
  serviceReturnArtifactIdentity : Nat
  serviceReturnArtifactIdentityInRepository : Nat
  serviceEventIdentity : Nat
  serviceEventIdentityInReturn : Nat
  caseReference : String
  caseReferenceInReturn : String
  partyIdentity : Nat
  partyIdentityInNotice : Nat
  partyIdentityInServiceRecord : Nat
  partyIdentityInReturn : Nat
  actualPersonServedIdentity : Nat
  actualPersonServedIdentityInReturn : Nat
  noticeSourceOriginRecorded : Prop
  noticeAuthenticityAssessmentRecorded : Prop
  returnSourceOriginRecorded : Prop
  returnAuthenticityAssessmentRecorded : Prop
  noticeArtifactMatchesCourtRecord : Prop
  returnArtifactMatchesCourtRecord : Prop

def Regulation24PartyServiceSourceEvidenceLinked
    (join : Regulation24PartyServiceJoin)
    (source : Regulation24PartyServiceSourceEvidence) : Prop :=
  Regulation24PartyServiceJoinCompliant join ∧
  0 < source.noticeDocumentIdentity ∧
  source.noticeDocumentIdentity =
    source.noticeDocumentIdentityInCourtRecord ∧
  0 < source.noticeArtifactIdentity ∧
  source.noticeArtifactIdentity = source.noticeArtifactIdentityInRepository ∧
  source.interimOrderIdentity =
    join.identityLink.interimOrderIdentityInNotice ∧
  source.interimOrderIdentity = source.interimOrderIdentityInNotice ∧
  source.form31Identity = join.identityLink.form31IdentityInNotice ∧
  source.form31Identity = source.form31IdentityInNotice ∧
  source.form31Identity = source.form31IdentityInServiceRecord ∧
  source.form32Identity = join.identityLink.form32IdentityInNotice ∧
  source.form32Identity = source.form32IdentityInNotice ∧
  source.form32Identity = source.form32IdentityInServiceRecord ∧
  0 < source.serviceReturnDocumentIdentity ∧
  source.serviceReturnDocumentIdentity =
    source.serviceReturnDocumentIdentityInCourtRecord ∧
  0 < source.serviceReturnArtifactIdentity ∧
  source.serviceReturnArtifactIdentity =
    source.serviceReturnArtifactIdentityInRepository ∧
  0 < source.interimOrderIdentity ∧
  0 < source.partyIdentity ∧
  0 < source.actualPersonServedIdentity ∧
  0 < source.serviceEventIdentity ∧
  source.caseReference ≠ "" ∧
  (source.form31Identity.isSome → ∃ formId, source.form31Identity = some formId ∧ 0 < formId) ∧
  (source.form32Identity.isSome → ∃ formId, source.form32Identity = some formId ∧ 0 < formId) ∧
  source.serviceEventIdentity = join.identityLink.serviceEventIdentity ∧
  source.serviceEventIdentity = source.serviceEventIdentityInReturn ∧
  source.caseReference = join.identityLink.caseReferenceInNotice ∧
  source.caseReference = source.caseReferenceInReturn ∧
  source.partyIdentity = join.identityLink.partyIdentityInNotice ∧
  source.partyIdentity = source.partyIdentityInNotice ∧
  source.partyIdentity = source.partyIdentityInServiceRecord ∧
  source.partyIdentity = source.partyIdentityInReturn ∧
  source.actualPersonServedIdentity =
    join.identityLink.actualPersonServedIdentity ∧
  source.actualPersonServedIdentity =
    source.actualPersonServedIdentityInReturn ∧
  source.noticeSourceOriginRecorded ∧
  source.noticeAuthenticityAssessmentRecorded ∧
  source.returnSourceOriginRecorded ∧
  source.returnAuthenticityAssessmentRecorded ∧
  source.noticeArtifactMatchesCourtRecord ∧
  source.returnArtifactMatchesCourtRecord

/-- The complainant and respondent receive separate Regulation 24
service events and returns, even though both notices concern the same
interim order and applicable Form 31/Form 32 instruments. -/
def Regulation24BothPartiesServiceBundleCompliant
    (respondent complainant : Regulation24PartyServiceJoin) : Prop :=
  Regulation24PartyServiceJoinCompliant respondent ∧
  Regulation24PartyServiceJoinCompliant complainant ∧
  respondent.recipient = .respondent ∧
  complainant.recipient = .complainant ∧
  respondent.identityLink.serviceEventIdentity ≠
    complainant.identityLink.serviceEventIdentity ∧
  respondent.identityLink.returnEventIdentity ≠
    complainant.identityLink.returnEventIdentity ∧
  respondent.identityLink.caseReferenceInNotice =
    complainant.identityLink.caseReferenceInNotice ∧
  respondent.identityLink.interimOrderIdentityInNotice =
    complainant.identityLink.interimOrderIdentityInNotice ∧
  respondent.identityLink.form31IdentityInNotice =
    complainant.identityLink.form31IdentityInNotice ∧
  respondent.identityLink.form32IdentityInNotice =
    complainant.identityLink.form32IdentityInNotice ∧
  respondent.identityLink.partyIdentityInNotice ≠
    complainant.identityLink.partyIdentityInNotice

structure Regulation24AlternativeServiceIdentityLink where
  serviceEventIdentity : Nat
  returnEventIdentity : Nat
  caseReferenceInNotice : String
  caseReferenceInReturn : String
  interimOrderIdentityInNotice : Nat
  interimOrderIdentityInServiceRecord : Nat
  form31IdentityInNotice : Option Nat
  form31IdentityInServiceRecord : Option Nat
  form32IdentityInNotice : Option Nat
  form32IdentityInServiceRecord : Option Nat
  partyIdentityInNotice : Nat
  partyIdentityInNonServiceReturn : Nat
  partyIdentityInForm41 : Nat
  serviceRequesterIdentityInNotice : Nat
  serviceRequesterIdentityInNotification : Nat
  serviceRequesterIdentityInForm41 : Nat
  alternativeRequestIdentity : Nat
  alternativeRequestIdentityInForm41 : Nat
  alternativeOrderIdentity : Nat
  alternativeOrderIdentityInForm42 : Nat

structure Regulation24AlternativeServiceJoin where
  notice : Regulation24ExtendedDateNotice
  recipient : Regulation24ServiceRecipient
  authority : Regulation32ServiceAuthority
  nonServiceReturn : Regulation32ServiceReturn
  electronicProof : Regulation32ElectronicProof
  nonServiceAndAlternative : Regulation32NonServiceAndAlternative
  amendedDocument : Regulation32AmendedDocument
  identityLink : Regulation24AlternativeServiceIdentityLink

def Regulation24AlternativeServiceIdentityLinked
    (j : Regulation24AlternativeServiceJoin) : Prop :=
  let l := j.identityLink
  l.caseReferenceInNotice = l.caseReferenceInReturn ∧
  l.interimOrderIdentityInNotice = l.interimOrderIdentityInServiceRecord ∧
  (j.notice.interimOrderExtendedOrDischarged →
    (l.form31IdentityInNotice.isSome ∧
     l.form31IdentityInNotice = l.form31IdentityInServiceRecord)) ∧
  (¬ j.notice.interimOrderExtendedOrDischarged →
    (l.form31IdentityInNotice = none ∧
     l.form31IdentityInServiceRecord = none)) ∧
  (j.notice.interimOrderExtended →
    (l.form32IdentityInNotice.isSome ∧
     l.form32IdentityInNotice = l.form32IdentityInServiceRecord)) ∧
  (¬ j.notice.interimOrderExtended →
    (l.form32IdentityInNotice = none ∧
     l.form32IdentityInServiceRecord = none)) ∧
  l.partyIdentityInNotice = l.partyIdentityInNonServiceReturn ∧
  l.partyIdentityInNotice = l.partyIdentityInForm41 ∧
  l.serviceRequesterIdentityInNotice =
    l.serviceRequesterIdentityInNotification ∧
  l.serviceRequesterIdentityInNotice = l.serviceRequesterIdentityInForm41 ∧
  l.alternativeRequestIdentity = l.alternativeRequestIdentityInForm41 ∧
  l.alternativeOrderIdentity = l.alternativeOrderIdentityInForm42 ∧
  l.serviceEventIdentity = l.returnEventIdentity

def Regulation24AlternativeServiceJoinCompliant
    (j : Regulation24AlternativeServiceJoin) : Prop :=
  Regulation24Compliant j.notice ∧
  Regulation24FormsRequired j.notice ∧
  j.notice.clerkUnableToServeOneOrBothParties ∧
  j.authority.actor = .clerkOfCourt ∧
  Regulation32Compliant j.authority j.nonServiceReturn j.electronicProof
    j.nonServiceAndAlternative j.amendedDocument ∧
  ¬ j.nonServiceReturn.serviceOccurred ∧
  j.nonServiceReturn.nonServiceOccurred ∧
  j.nonServiceAndAlternative.personCannotBeServedByAnyPermittedMeans ∧
  j.nonServiceAndAlternative.clerkImmediatelyNotifiesPersonRequiringServiceForSubstitutedService ∧
  j.nonServiceAndAlternative.alternativeServiceRequested ∧
  j.nonServiceAndAlternative.requestCorrespondsSubstantiallyWithForm41 ∧
  j.nonServiceAndAlternative.proposedServiceLikelihoodAssessment.ServiceRequesterDetermined ∧
  j.nonServiceAndAlternative.courtAuthorisesAlternativeService ∧
  j.nonServiceAndAlternative.courtOrderCorrespondsSubstantiallyWithForm42 ∧
  Regulation24AlternativeServiceIdentityLinked j

def Regulation24AlternativeServiceSourceEvidenceLinked
    (join : Regulation24AlternativeServiceJoin)
    (source : Regulation24AlternativeServiceSourceEvidence) : Prop :=
  Regulation24AlternativeServiceJoinCompliant join ∧
  0 < source.form40DocumentIdentity ∧
  source.form40DocumentIdentity = source.form40DocumentIdentityInRecord ∧
  0 < source.form40ArtifactIdentity ∧
  source.form40ArtifactIdentity = source.form40ArtifactIdentityInICMSCapture ∧
  source.form40ArtifactIdentity = source.form40ArtifactIdentityInRepository ∧
  0 < source.form41DocumentIdentity ∧
  source.form41DocumentIdentity = source.form41DocumentIdentityInRecord ∧
  0 < source.form41ArtifactIdentity ∧
  source.form41ArtifactIdentity = source.form41ArtifactIdentityInICMSCapture ∧
  source.form41ArtifactIdentity = source.form41ArtifactIdentityInRepository ∧
  0 < source.form42DocumentIdentity ∧
  source.form42DocumentIdentity = source.form42DocumentIdentityInCourtRecord ∧
  0 < source.form42ArtifactIdentity ∧
  source.form42ArtifactIdentity = source.form42ArtifactIdentityInCourtRecord ∧
  0 < source.requesterNotificationDocumentIdentity ∧
  source.requesterNotificationDocumentIdentity =
    source.requesterNotificationDocumentIdentityInRecord ∧
  0 < source.requesterNotificationArtifactIdentity ∧
  source.requesterNotificationArtifactIdentity =
    source.requesterNotificationArtifactIdentityInRecord ∧
  0 < source.nonServiceEventIdentity ∧
  0 < source.interimOrderIdentity ∧
  0 < source.partyIdentity ∧
  0 < source.serviceRequesterIdentity ∧
  0 < source.alternativeRequestIdentity ∧
  0 < source.alternativeOrderIdentity ∧
  source.caseReference ≠ "" ∧
  source.nonServiceEventIdentity =
    join.identityLink.serviceEventIdentity ∧
  source.nonServiceEventIdentity = source.nonServiceEventIdentityInReturn ∧
  source.caseReference = join.identityLink.caseReferenceInNotice ∧
  source.caseReference = source.caseReferenceInReturn ∧
  source.interimOrderIdentity =
    join.identityLink.interimOrderIdentityInNotice ∧
  source.interimOrderIdentity = source.interimOrderIdentityInForm41 ∧
  source.partyIdentity = join.identityLink.partyIdentityInNotice ∧
  source.partyIdentity = source.partyIdentityInForm40 ∧
  source.partyIdentity = source.partyIdentityInForm41 ∧
  source.serviceRequesterIdentity =
    join.identityLink.serviceRequesterIdentityInNotice ∧
  source.serviceRequesterIdentity =
    source.serviceRequesterIdentityInNotification ∧
  source.serviceRequesterIdentity = source.serviceRequesterIdentityInForm41 ∧
  source.alternativeRequestIdentity =
    join.identityLink.alternativeRequestIdentity ∧
  source.alternativeRequestIdentity = source.alternativeRequestIdentityInForm41 ∧
  source.alternativeOrderIdentity =
    join.identityLink.alternativeOrderIdentity ∧
  source.alternativeOrderIdentity = source.alternativeOrderIdentityInForm42 ∧
  source.form40SourceOriginRecorded ∧
  source.form40AuthenticityAssessmentRecorded ∧
  source.form41SourceOriginRecorded ∧
  source.form41AuthenticityAssessmentRecorded ∧
  source.form42SourceOriginRecorded ∧
  source.form42AuthenticityAssessmentRecorded ∧
  source.requesterNotificationSourceOriginRecorded ∧
  source.requesterNotificationAuthenticityAssessmentRecorded ∧
  source.form40ArtifactMatchesCaptureAndRepository ∧
  source.form41ArtifactMatchesCaptureAndRepository ∧
  source.form42ArtifactMatchesCourtRecord ∧
  source.requesterNotificationArtifactMatchesRecord


/-- Regulation 24(4)–(5) timing is modelled separately from the
party-specific alternative-service request.

Subregulation (4) requires Forms 40 and 41 where the clerk cannot serve one
or both parties. Subregulation (5) states that, after service under (3) has
been effected, those forms must be captured on ICMS and the relevant
information recorded in the repository. This preserves the textual trigger:
a partial-service case can satisfy (3) for one party while (4) is engaged
for the other; a total non-service case does not satisfy the express
subregulation (5) timing condition. No converse is inferred. -/
structure Regulation24Subreg45CaptureTiming where
  clerkUnableToServeOneOrBothParties : Prop
  serviceEffectedUnderSubreg3 : Prop
  form40CompletedUnderSubreg4 : Prop
  form41CompletedUnderSubreg4 : Prop
  form40CapturedOnICMS : Prop
  form41CapturedOnICMS : Prop
  form40RelevantInformationRecordedInRepository : Prop
  form41RelevantInformationRecordedInRepository : Prop

def Regulation24Subreg45CaptureTimingCompliant
    (t : Regulation24Subreg45CaptureTiming) : Prop :=
  (t.clerkUnableToServeOneOrBothParties →
    (t.form40CompletedUnderSubreg4 ∧ t.form41CompletedUnderSubreg4)) ∧
  (t.clerkUnableToServeOneOrBothParties ∧
    t.serviceEffectedUnderSubreg3 →
    (t.form40CapturedOnICMS ∧
     t.form41CapturedOnICMS ∧
     t.form40RelevantInformationRecordedInRepository ∧
     t.form41RelevantInformationRecordedInRepository))

/-- Where the clerk could not serve one or both parties and
service under subregulation (3) has nevertheless been effected for the
other party, the subregulation (5) capture and repository duties follow.
Full service, with no Form 40/41 non-service workflow, does not fabricate
those documents or impose their capture. -/
theorem regulation24_subreg5_capture_follows_partial_service
    (t : Regulation24Subreg45CaptureTiming)
    (h : Regulation24Subreg45CaptureTimingCompliant t)
    (hUnable : t.clerkUnableToServeOneOrBothParties)
    (hService : t.serviceEffectedUnderSubreg3) :
    t.form40CapturedOnICMS ∧ t.form41CapturedOnICMS ∧
      t.form40RelevantInformationRecordedInRepository ∧
      t.form41RelevantInformationRecordedInRepository :=
  h.2 ⟨hUnable, hService⟩

/-- Optional documentary source packet composed with the distinct
Regulation 24(4)–(5) timing rule. A source packet is mandatory when service
under subregulation (3) activates the capture duty. Where that trigger has
not occurred, the model permits either an existing source packet or its
absence; it does not infer that capture is forbidden. -/
def Regulation24AlternativeServiceTimingAndSourceLinked
    (join : Regulation24AlternativeServiceJoin)
    (timing : Regulation24Subreg45CaptureTiming)
    (source : Option Regulation24AlternativeServiceSourceEvidence) : Prop :=
  Regulation24Subreg45CaptureTimingCompliant timing ∧
  timing.clerkUnableToServeOneOrBothParties =
    join.notice.clerkUnableToServeOneOrBothParties ∧
  ((timing.clerkUnableToServeOneOrBothParties ∧
    timing.serviceEffectedUnderSubreg3) → source.isSome) ∧
  (∀ evidence, source = some evidence →
    Regulation24AlternativeServiceSourceEvidenceLinked join evidence)

theorem regulation24_subreg5_partial_service_requires_source_packet
    (join : Regulation24AlternativeServiceJoin)
    (timing : Regulation24Subreg45CaptureTiming)
    (source : Option Regulation24AlternativeServiceSourceEvidence)
    (h : Regulation24AlternativeServiceTimingAndSourceLinked
      join timing source)
    (hUnable : timing.clerkUnableToServeOneOrBothParties)
    (hService : timing.serviceEffectedUnderSubreg3) :
    source.isSome :=
  h.2.2.1 ⟨hUnable, hService⟩

/-- Full partial-service composition for Regulation 24(3)–(5).
Where the clerk cannot serve one party but has effected service on the
other, the successful party-specific service join and its source record
must identify the same case and interim order, and a different party from
the one in the alternative-service join. The non-service branch and the
successful-service branch therefore cannot silently describe the same
party. -/
def Regulation24PartialServiceAndAlternativeSourceLinked
    (alternativeJoin : Regulation24AlternativeServiceJoin)
    (serviceJoin : Option Regulation24PartyServiceJoin)
    (serviceSource : Option Regulation24PartyServiceSourceEvidence)
    (timing : Regulation24Subreg45CaptureTiming)
    (alternativeSource : Option Regulation24AlternativeServiceSourceEvidence) :
    Prop :=
  Regulation24AlternativeServiceTimingAndSourceLinked
    alternativeJoin timing alternativeSource ∧
  ((timing.serviceEffectedUnderSubreg3 → serviceJoin.isSome) ∧
   (serviceJoin.isSome → timing.serviceEffectedUnderSubreg3) ∧
   (timing.serviceEffectedUnderSubreg3 → serviceSource.isSome)) ∧
  (∀ successfulService, serviceJoin = some successfulService →
    Regulation24PartyServiceJoinCompliant successfulService ∧
    successfulService.serviceReturn.serviceOccurred ∧
    ¬ successfulService.serviceReturn.nonServiceOccurred ∧
    successfulService.identityLink.caseReferenceInNotice =
      alternativeJoin.identityLink.caseReferenceInNotice ∧
    successfulService.identityLink.interimOrderIdentityInNotice =
      alternativeJoin.identityLink.interimOrderIdentityInNotice ∧
    successfulService.identityLink.partyIdentityInNotice ≠
      alternativeJoin.identityLink.partyIdentityInNotice ∧
    successfulService.recipient ≠ alternativeJoin.recipient) ∧
  (∀ evidence, serviceSource = some evidence →
    ∃ successfulService, serviceJoin = some successfulService ∧
      Regulation24PartyServiceSourceEvidenceLinked successfulService evidence)

/-- Identity continuity across Regulation 11's service bundle and the
common Regulation 32 return/proof records. The intended respondent remains
the same person across the interim order, application, supporting affidavit
and return; a different person may be the actual recipient only where the
return records that distinction. -/
structure Regulation11To32ServiceIdentityLink where
  serviceEventIdentity : Nat
  interimOrderServiceEventIdentity : Nat
  applicationServiceEventIdentity : Nat
  supportingAffidavitServiceEventIdentity : Nat
  serviceReturnEventIdentity : Nat
  electronicProofServiceEventIdentity : Option Nat
  intendedRespondentIdentityInOrder : Nat
  intendedRespondentIdentityInApplication : Nat
  intendedRespondentIdentityInSupportingAffidavit : Nat
  intendedRespondentIdentityInReturn : Nat
  actualPersonServedIdentity : Nat

structure Regulation11To32ServiceJoin where
  interimOrderService : Regulation11InterimOrderService
  authority : Regulation32ServiceAuthority
  serviceReturn : Regulation32ServiceReturn
  electronicProof : Regulation32ElectronicProof
  nonServiceAndAlternative : Regulation32NonServiceAndAlternative
  amendedDocument : Regulation32AmendedDocument
  identityLink : Regulation11To32ServiceIdentityLink

def Regulation11To32ServiceIdentityLinked
    (j : Regulation11To32ServiceJoin) : Prop :=
  let l := j.identityLink
  l.intendedRespondentIdentityInOrder =
    l.intendedRespondentIdentityInApplication ∧
  l.intendedRespondentIdentityInOrder =
    l.intendedRespondentIdentityInSupportingAffidavit ∧
  l.intendedRespondentIdentityInOrder =
    l.intendedRespondentIdentityInReturn ∧
  (j.serviceReturn.personServedWasNotIntendedRecipient →
    l.actualPersonServedIdentity ≠ l.intendedRespondentIdentityInOrder) ∧
  (¬ j.serviceReturn.personServedWasNotIntendedRecipient →
    l.actualPersonServedIdentity = l.intendedRespondentIdentityInOrder) ∧
  l.interimOrderServiceEventIdentity = l.serviceEventIdentity ∧
  l.applicationServiceEventIdentity = l.serviceEventIdentity ∧
  l.supportingAffidavitServiceEventIdentity = l.serviceEventIdentity ∧
  l.serviceReturnEventIdentity = l.serviceEventIdentity ∧
  ((j.electronicProof.electronicTransmissionUsed ∨
    j.electronicProof.electronicFilingUsed) →
      l.electronicProofServiceEventIdentity = some l.serviceEventIdentity) ∧
  (¬ (j.electronicProof.electronicTransmissionUsed ∨
      j.electronicProof.electronicFilingUsed) →
        l.electronicProofServiceEventIdentity = none)

def Regulation11To32ServiceJoinCompliant
    (j : Regulation11To32ServiceJoin) : Prop :=
  Regulation11Compliant j.interimOrderService ∧
  Regulation32Compliant j.authority j.serviceReturn j.electronicProof
    j.nonServiceAndAlternative j.amendedDocument ∧
  j.interimOrderService.serviceMode = j.authority.serviceMode ∧
  j.serviceReturn.serviceOccurred ∧
  ¬ j.serviceReturn.nonServiceOccurred ∧
  (j.interimOrderService.serviceMode = .inPerson →
    (j.serviceReturn.serviceWasByHand ∧
     ¬ j.electronicProof.documentServedElectronically)) ∧
  (j.interimOrderService.serviceMode = .electronic →
    (¬ j.serviceReturn.serviceWasByHand ∧
     j.electronicProof.electronicTransmissionUsed ∧
     j.electronicProof.documentServedElectronically)) ∧
  Regulation11To32ServiceIdentityLinked j

theorem regulation11_to_regulation32_preserves_respondent_identity
    (j : Regulation11To32ServiceJoin)
    (h : Regulation11To32ServiceJoinCompliant j) :
    j.identityLink.intendedRespondentIdentityInOrder =
      j.identityLink.intendedRespondentIdentityInReturn := by
  rcases h with ⟨_, _, _, _, _, _, _, hIdentity⟩
  exact hIdentity.2.2.1

/-- Regulation 12's show-cause notice, application and supporting affidavits
must be served on the respondent under Regulation 32. The clerk's three
complainant notifications arise only when no interim order was issued. -/
structure Regulation12To32IdentityLink where
  serviceEventIdentity : Nat
  noticeServiceEventIdentity : Nat
  applicationServiceEventIdentity : Nat
  supportingAffidavitServiceEventIdentity : Nat
  serviceReturnEventIdentity : Nat
  electronicProofServiceEventIdentity : Option Nat
  caseReferenceInNotice : String
  caseReferenceInApplication : String
  caseReferenceInSupportingAffidavit : String
  caseReferenceInReturn : String
  intendedRespondentIdentityInNotice : Nat
  intendedRespondentIdentityInApplication : Nat
  intendedRespondentIdentityInSupportingAffidavit : Nat
  intendedRespondentIdentityInReturn : Nat
  actualPersonServedIdentity : Nat
  complainantIdentityInNotice : Nat
  complainantIdentityInNotification : Nat
  returnDateInNotice : Nat
  returnDateInComplainantNotification : Nat

structure Regulation12To32ServiceJoin where
  showCauseNotice : Regulation12ShowCauseNotice
  serviceMode : RegulationServiceMode
  authority : Regulation32ServiceAuthority
  serviceReturn : Regulation32ServiceReturn
  electronicProof : Regulation32ElectronicProof
  nonServiceAndAlternative : Regulation32NonServiceAndAlternative
  amendedDocument : Regulation32AmendedDocument
  identityLink : Regulation12To32IdentityLink

def Regulation12To32IdentityLinked (j : Regulation12To32ServiceJoin) : Prop :=
  let l := j.identityLink
  l.caseReferenceInNotice = l.caseReferenceInApplication ∧
  l.caseReferenceInNotice = l.caseReferenceInSupportingAffidavit ∧
  l.caseReferenceInNotice = l.caseReferenceInReturn ∧
  l.intendedRespondentIdentityInNotice =
    l.intendedRespondentIdentityInApplication ∧
  l.intendedRespondentIdentityInNotice =
    l.intendedRespondentIdentityInSupportingAffidavit ∧
  l.intendedRespondentIdentityInNotice =
    l.intendedRespondentIdentityInReturn ∧
  (j.serviceReturn.personServedWasNotIntendedRecipient →
    l.actualPersonServedIdentity ≠ l.intendedRespondentIdentityInNotice) ∧
  (¬ j.serviceReturn.personServedWasNotIntendedRecipient →
    l.actualPersonServedIdentity = l.intendedRespondentIdentityInNotice) ∧
  l.complainantIdentityInNotice = l.complainantIdentityInNotification ∧
  l.returnDateInNotice = l.returnDateInComplainantNotification ∧
  l.noticeServiceEventIdentity = l.serviceEventIdentity ∧
  l.applicationServiceEventIdentity = l.serviceEventIdentity ∧
  l.supportingAffidavitServiceEventIdentity = l.serviceEventIdentity ∧
  l.serviceReturnEventIdentity = l.serviceEventIdentity ∧
  ((j.electronicProof.electronicTransmissionUsed ∨
    j.electronicProof.electronicFilingUsed) →
      l.electronicProofServiceEventIdentity = some l.serviceEventIdentity) ∧
  (¬ (j.electronicProof.electronicTransmissionUsed ∨
      j.electronicProof.electronicFilingUsed) →
        l.electronicProofServiceEventIdentity = none)

def Regulation12To32ServiceJoinCompliant
    (j : Regulation12To32ServiceJoin) : Prop :=
  Regulation12Compliant j.showCauseNotice ∧
  Regulation32Compliant j.authority j.serviceReturn j.electronicProof
    j.nonServiceAndAlternative j.amendedDocument ∧
  j.showCauseNotice.serviceCompliesWithRegulation32 ∧
  j.serviceMode = j.authority.serviceMode ∧
  (j.serviceMode = .electronic → j.authority.actor = .clerkOfCourt) ∧
  j.serviceReturn.serviceOccurred ∧
  ¬ j.serviceReturn.nonServiceOccurred ∧
  (j.serviceMode = .inPerson →
    (j.authority.specialHandServiceDocument ∧
     j.serviceReturn.serviceWasByHand ∧
     ¬ j.electronicProof.documentServedElectronically)) ∧
  (j.serviceMode = .electronic →
    (¬ j.serviceReturn.serviceWasByHand ∧
     j.electronicProof.electronicTransmissionUsed ∧
     j.electronicProof.documentServedElectronically)) ∧
  Regulation12To32IdentityLinked j

theorem regulation12_to_regulation32_preserves_respondent_identity
    (j : Regulation12To32ServiceJoin)
    (h : Regulation12To32ServiceJoinCompliant j) :
    j.identityLink.intendedRespondentIdentityInNotice =
      j.identityLink.intendedRespondentIdentityInReturn := by
  rcases h with ⟨_, _, _, _, _, _, _, _, _, hIdentity⟩
  exact hIdentity.2.2.2.2.2.1

theorem regulation12_to_regulation32_preserves_hearing_date
    (j : Regulation12To32ServiceJoin)
    (h : Regulation12To32ServiceJoinCompliant j) :
    j.identityLink.returnDateInNotice =
      j.identityLink.returnDateInComplainantNotification := by
  rcases h with ⟨_, _, _, _, _, _, _, _, _, hIdentity⟩
  exact hIdentity.2.2.2.2.2.2.2.2.2.1

/-- Regulation 13 is a separate service event: the complainant receives a
certified copy of the interim order and the original warrant of arrest. -/
structure Regulation13To32IdentityLink where
  serviceEventIdentity : Nat
  interimOrderServiceEventIdentity : Nat
  warrantServiceEventIdentity : Nat
  serviceReturnEventIdentity : Nat
  electronicProofServiceEventIdentity : Option Nat
  caseReferenceInInterimOrder : String
  caseReferenceInWarrant : String
  caseReferenceInReturn : String
  interimOrderIdentity : Nat
  warrantRelatedOrderIdentity : Nat
  complainantIdentityInInterimOrder : Nat
  complainantIdentityInWarrant : Nat
  intendedComplainantIdentityInReturn : Nat
  actualPersonServedIdentity : Nat

structure Regulation13To32ServiceJoin where
  complainantService : Regulation13ComplainantService
  serviceMode : RegulationServiceMode
  authority : Regulation32ServiceAuthority
  serviceReturn : Regulation32ServiceReturn
  electronicProof : Regulation32ElectronicProof
  nonServiceAndAlternative : Regulation32NonServiceAndAlternative
  amendedDocument : Regulation32AmendedDocument
  identityLink : Regulation13To32IdentityLink

def Regulation13To32IdentityLinked (j : Regulation13To32ServiceJoin) : Prop :=
  let l := j.identityLink
  l.caseReferenceInInterimOrder = l.caseReferenceInWarrant ∧
  l.caseReferenceInInterimOrder = l.caseReferenceInReturn ∧
  l.interimOrderIdentity = l.warrantRelatedOrderIdentity ∧
  l.complainantIdentityInInterimOrder = l.complainantIdentityInWarrant ∧
  l.complainantIdentityInInterimOrder =
    l.intendedComplainantIdentityInReturn ∧
  (j.serviceReturn.personServedWasNotIntendedRecipient →
    l.actualPersonServedIdentity ≠ l.intendedComplainantIdentityInReturn) ∧
  (¬ j.serviceReturn.personServedWasNotIntendedRecipient →
    l.actualPersonServedIdentity = l.intendedComplainantIdentityInReturn) ∧
  l.interimOrderServiceEventIdentity = l.serviceEventIdentity ∧
  l.warrantServiceEventIdentity = l.serviceEventIdentity ∧
  l.serviceReturnEventIdentity = l.serviceEventIdentity ∧
  ((j.electronicProof.electronicTransmissionUsed ∨
    j.electronicProof.electronicFilingUsed) →
      l.electronicProofServiceEventIdentity = some l.serviceEventIdentity) ∧
  (¬ (j.electronicProof.electronicTransmissionUsed ∨
      j.electronicProof.electronicFilingUsed) →
        l.electronicProofServiceEventIdentity = none)

def Regulation13To32ServiceJoinCompliant
    (j : Regulation13To32ServiceJoin) : Prop :=
  Regulation13Compliant j.complainantService ∧
  Regulation32Compliant j.authority j.serviceReturn j.electronicProof
    j.nonServiceAndAlternative j.amendedDocument ∧
  j.authority.serviceMode = j.serviceMode ∧
  (j.serviceMode = .electronic → j.authority.actor = .clerkOfCourt) ∧
  j.serviceReturn.serviceOccurred ∧
  ¬ j.serviceReturn.nonServiceOccurred ∧
  (j.serviceMode = .inPerson →
    (j.authority.specialHandServiceDocument ∧
     j.serviceReturn.serviceWasByHand ∧
     ¬ j.electronicProof.documentServedElectronically)) ∧
  (j.serviceMode = .electronic →
    (¬ j.serviceReturn.serviceWasByHand ∧
     j.electronicProof.electronicTransmissionUsed ∧
     j.electronicProof.documentServedElectronically)) ∧
  Regulation13To32IdentityLinked j

theorem regulation13_to_regulation32_preserves_complainant_identity
    (j : Regulation13To32ServiceJoin)
    (h : Regulation13To32ServiceJoinCompliant j) :
    j.identityLink.complainantIdentityInInterimOrder =
      j.identityLink.intendedComplainantIdentityInReturn := by
  rcases h with ⟨_, _, _, _, _, _, _, _, hIdentity⟩
  exact hIdentity.2.2.2.2.1

/-- Regulation 14's subpoena is served by the clerk under the general
Regulation 32(2)(a) rule. Regulation 14(3)(a) specifically requires the
original subpoena to be served and, for hand service, a copy to be given;
the generic certified-copy handover predicate is therefore not substituted
for Regulation 14's more specific original-plus-copy requirement. -/
structure Regulation14To32IdentityLink where
  serviceEventIdentity : Nat
  subpoenaServiceEventIdentity : Nat
  serviceReturnEventIdentity : Nat
  electronicProofServiceEventIdentity : Option Nat
  caseReferenceInSubpoena : String
  caseReferenceInReturn : String
  caseReferenceInCapture : String
  subpoenaIdentity : Nat
  duplicateSubpoenaIdentityInReturn : Nat
  subpoenaIdentityInCapture : Nat
  intendedPersonIdentityInSubpoena : Nat
  intendedPersonIdentityInReturn : Nat
  actualPersonServedIdentity : Nat

structure Regulation14To32ServiceJoin where
  subpoena : Regulation14Subpoena
  authority : Regulation32ServiceAuthority
  serviceReturn : Regulation32ServiceReturn
  electronicProof : Regulation32ElectronicProof
  nonServiceAndAlternative : Regulation32NonServiceAndAlternative
  amendedDocument : Regulation32AmendedDocument
  identityLink : Regulation14To32IdentityLink

def Regulation14To32AuthorityCompliant
    (a : Regulation32ServiceAuthority) : Prop :=
  a.actor = .clerkOfCourt ∧
  a.partyRequiringServiceBearsServiceCosts ∧
  ¬ a.specialHandServiceDocument ∧
  (a.serviceMode = .electronic →
    a.clerkServesByCertifiedCopyOrElectronicService)

def Regulation14To32IdentityLinked (j : Regulation14To32ServiceJoin) : Prop :=
  let l := j.identityLink
  l.caseReferenceInSubpoena = l.caseReferenceInReturn ∧
  l.caseReferenceInSubpoena = l.caseReferenceInCapture ∧
  l.subpoenaIdentity = l.duplicateSubpoenaIdentityInReturn ∧
  l.subpoenaIdentity = l.subpoenaIdentityInCapture ∧
  l.intendedPersonIdentityInSubpoena =
    l.intendedPersonIdentityInReturn ∧
  (j.serviceReturn.personServedWasNotIntendedRecipient →
    l.actualPersonServedIdentity ≠ l.intendedPersonIdentityInSubpoena) ∧
  (¬ j.serviceReturn.personServedWasNotIntendedRecipient →
    l.actualPersonServedIdentity = l.intendedPersonIdentityInSubpoena) ∧
  (j.subpoena.serviceMode = .electronic →
    ¬ j.serviceReturn.personServedWasNotIntendedRecipient) ∧
  l.subpoenaServiceEventIdentity = l.serviceEventIdentity ∧
  l.serviceReturnEventIdentity = l.serviceEventIdentity ∧
  ((j.electronicProof.electronicTransmissionUsed ∨
    j.electronicProof.electronicFilingUsed) →
      l.electronicProofServiceEventIdentity = some l.serviceEventIdentity) ∧
  (¬ (j.electronicProof.electronicTransmissionUsed ∨
      j.electronicProof.electronicFilingUsed) →
        l.electronicProofServiceEventIdentity = none)

def Regulation14To32ServiceJoinCompliant
    (j : Regulation14To32ServiceJoin) : Prop :=
  Regulation14Compliant j.subpoena ∧
  Regulation14To32AuthorityCompliant j.authority ∧
  Regulation32ReturnCompliant j.serviceReturn ∧
  Regulation32ElectronicCompliant j.electronicProof ∧
  Regulation32NonServiceCompliant j.nonServiceAndAlternative ∧
  Regulation32AmendedDocumentCompliant j.amendedDocument ∧
  j.subpoena.serviceMode = j.authority.serviceMode ∧
  j.serviceReturn.serviceOccurred ∧
  ¬ j.serviceReturn.nonServiceOccurred ∧
  (j.subpoena.serviceMode = .inPerson →
    (j.subpoena.copyGivenIfServedByHand ∧
     j.serviceReturn.serviceWasByHand ∧
     ¬ j.electronicProof.documentServedElectronically)) ∧
  (j.subpoena.serviceMode = .electronic →
    (¬ j.serviceReturn.serviceWasByHand ∧
     j.electronicProof.electronicTransmissionUsed ∧
     j.electronicProof.documentServedElectronically)) ∧
  Regulation14To32IdentityLinked j

theorem regulation14_to_regulation32_preserves_affected_person_identity
    (j : Regulation14To32ServiceJoin)
    (h : Regulation14To32ServiceJoinCompliant j) :
    j.identityLink.intendedPersonIdentityInSubpoena =
      j.identityLink.intendedPersonIdentityInReturn := by
  rcases h with ⟨_, _, _, _, _, _, _, _, _, _, _, hIdentity⟩
  exact hIdentity.2.2.2.2.1

theorem regulation14_to_regulation32_requires_clerk_service
    (j : Regulation14To32ServiceJoin)
    (h : Regulation14To32ServiceJoinCompliant j) :
    j.authority.actor = .clerkOfCourt := by
  exact h.2.1.1

/-- Regulation 15(2) direction service: the clerk serves Form 16 on the
identified electronic communications service provider; the form and return
are captured on ICMS. -/
structure Regulation15DirectionTo32IdentityLink where
  serviceEventIdentity : Nat
  directionServiceEventIdentity : Nat
  serviceReturnEventIdentity : Nat
  electronicProofServiceEventIdentity : Option Nat
  caseReferenceInDirection : String
  caseReferenceInReturn : String
  caseReferenceInCapture : String
  directionIdentity : Nat
  directionIdentityInReturn : Nat
  directionIdentityInCapture : Nat
  providerIdentityInDirection : Nat
  intendedProviderIdentityInReturn : Nat
  actualPersonServedIdentity : Nat

structure Regulation15DirectionTo32ServiceJoin where
  direction : Regulation15ProviderDirection
  serviceMode : RegulationServiceMode
  authority : Regulation32ServiceAuthority
  serviceReturn : Regulation32ServiceReturn
  electronicProof : Regulation32ElectronicProof
  nonServiceAndAlternative : Regulation32NonServiceAndAlternative
  amendedDocument : Regulation32AmendedDocument
  identityLink : Regulation15DirectionTo32IdentityLink

def Regulation15DirectionTo32IdentityLinked
    (j : Regulation15DirectionTo32ServiceJoin) : Prop :=
  let l := j.identityLink
  l.caseReferenceInDirection = l.caseReferenceInReturn ∧
  l.caseReferenceInDirection = l.caseReferenceInCapture ∧
  l.directionIdentity = l.directionIdentityInReturn ∧
  l.directionIdentity = l.directionIdentityInCapture ∧
  l.providerIdentityInDirection = l.intendedProviderIdentityInReturn ∧
  (j.serviceReturn.personServedWasNotIntendedRecipient →
    l.actualPersonServedIdentity ≠ l.providerIdentityInDirection) ∧
  (¬ j.serviceReturn.personServedWasNotIntendedRecipient →
    l.actualPersonServedIdentity = l.providerIdentityInDirection) ∧
  (j.serviceMode = .electronic →
    ¬ j.serviceReturn.personServedWasNotIntendedRecipient) ∧
  l.directionServiceEventIdentity = l.serviceEventIdentity ∧
  l.serviceReturnEventIdentity = l.serviceEventIdentity ∧
  ((j.electronicProof.electronicTransmissionUsed ∨
    j.electronicProof.electronicFilingUsed) →
      l.electronicProofServiceEventIdentity = some l.serviceEventIdentity) ∧
  (¬ (j.electronicProof.electronicTransmissionUsed ∨
      j.electronicProof.electronicFilingUsed) →
        l.electronicProofServiceEventIdentity = none)

def Regulation15DirectionTo32ServiceJoinCompliant
    (j : Regulation15DirectionTo32ServiceJoin) : Prop :=
  j.direction.directionCorrespondsSubstantiallyWithForm16 ∧
  j.direction.directionServedOnProviderByHandOrElectronically ∧
  j.direction.directionAndReturnCapturedOnICMS ∧
  Regulation32Compliant j.authority j.serviceReturn j.electronicProof
    j.nonServiceAndAlternative j.amendedDocument ∧
  j.authority.actor = .clerkOfCourt ∧
  j.authority.serviceMode = j.serviceMode ∧
  j.serviceReturn.serviceOccurred ∧
  ¬ j.serviceReturn.nonServiceOccurred ∧
  (j.serviceMode = .inPerson →
    (j.authority.certifiedCopyHandedToPersonServed ∧
     j.serviceReturn.serviceWasByHand ∧
     ¬ j.electronicProof.documentServedElectronically)) ∧
  (j.serviceMode = .electronic →
    (¬ j.serviceReturn.serviceWasByHand ∧
     j.electronicProof.electronicTransmissionUsed ∧
     j.electronicProof.documentServedElectronically)) ∧
  Regulation15DirectionTo32IdentityLinked j

/-- Regulation 15(4)(b) is a second service event with a different statutory
recipient: the person liable to pay the ECSP tariff, not the provider. -/
structure Regulation15TariffOrderTo32IdentityLink where
  serviceEventIdentity : Nat
  tariffOrderServiceEventIdentity : Nat
  serviceReturnEventIdentity : Nat
  electronicProofServiceEventIdentity : Option Nat
  caseReferenceInTariffOrder : String
  caseReferenceInReturn : String
  tariffOrderIdentity : Nat
  tariffOrderIdentityInReturn : Nat
  liablePersonIdentityInTariffOrder : Nat
  intendedLiablePersonIdentityInReturn : Nat
  actualPersonServedIdentity : Nat

structure Regulation15TariffOrderTo32ServiceJoin where
  direction : Regulation15ProviderDirection
  serviceMode : RegulationServiceMode
  authority : Regulation32ServiceAuthority
  serviceReturn : Regulation32ServiceReturn
  electronicProof : Regulation32ElectronicProof
  nonServiceAndAlternative : Regulation32NonServiceAndAlternative
  amendedDocument : Regulation32AmendedDocument
  identityLink : Regulation15TariffOrderTo32IdentityLink

def Regulation15TariffOrderTo32IdentityLinked
    (j : Regulation15TariffOrderTo32ServiceJoin) : Prop :=
  let l := j.identityLink
  l.caseReferenceInTariffOrder = l.caseReferenceInReturn ∧
  l.tariffOrderIdentity = l.tariffOrderIdentityInReturn ∧
  l.liablePersonIdentityInTariffOrder =
    l.intendedLiablePersonIdentityInReturn ∧
  (j.serviceReturn.personServedWasNotIntendedRecipient →
    l.actualPersonServedIdentity ≠ l.liablePersonIdentityInTariffOrder) ∧
  (¬ j.serviceReturn.personServedWasNotIntendedRecipient →
    l.actualPersonServedIdentity = l.liablePersonIdentityInTariffOrder) ∧
  (j.serviceMode = .electronic →
    ¬ j.serviceReturn.personServedWasNotIntendedRecipient) ∧
  l.tariffOrderServiceEventIdentity = l.serviceEventIdentity ∧
  l.serviceReturnEventIdentity = l.serviceEventIdentity ∧
  ((j.electronicProof.electronicTransmissionUsed ∨
    j.electronicProof.electronicFilingUsed) →
      l.electronicProofServiceEventIdentity = some l.serviceEventIdentity) ∧
  (¬ (j.electronicProof.electronicTransmissionUsed ∨
      j.electronicProof.electronicFilingUsed) →
        l.electronicProofServiceEventIdentity = none)

def Regulation15TariffOrderTo32ServiceJoinCompliant
    (j : Regulation15TariffOrderTo32ServiceJoin) : Prop :=
  j.direction.tariffOrderMade ∧
  j.direction.tariffOrderCorrespondsSubstantiallyWithForm17 ∧
  j.direction.tariffOrderServedOnPersonLiableToPay ∧
  Regulation32Compliant j.authority j.serviceReturn j.electronicProof
    j.nonServiceAndAlternative j.amendedDocument ∧
  j.authority.actor = .clerkOfCourt ∧
  j.authority.serviceMode = j.serviceMode ∧
  j.serviceReturn.serviceOccurred ∧
  ¬ j.serviceReturn.nonServiceOccurred ∧
  (j.serviceMode = .inPerson →
    (j.authority.certifiedCopyHandedToPersonServed ∧
     j.serviceReturn.serviceWasByHand ∧
     ¬ j.electronicProof.documentServedElectronically)) ∧
  (j.serviceMode = .electronic →
    (¬ j.serviceReturn.serviceWasByHand ∧
     j.electronicProof.electronicTransmissionUsed ∧
     j.electronicProof.documentServedElectronically)) ∧
  Regulation15TariffOrderTo32IdentityLinked j


/-- Regulation 18: the court-identified clerk serves the Form 20 request
on the ECSP; the provider's Form 21 affidavit then returns to the clerk. -/
structure Regulation18To32IdentityLink where
  serviceEventIdentity : Nat
  requestServiceEventIdentity : Nat
  serviceReturnEventIdentity : Nat
  electronicProofServiceEventIdentity : Option Nat
  courtIdentifiedClerkIdentity : Nat
  serviceActorIdentity : Nat
  caseReferenceInRequest : String
  caseReferenceInApplication : String
  caseReferenceInReturn : String
  caseReferenceInICMSRepositoryCapture : String
  caseReferenceInProviderAffidavit : String
  caseReferenceInAffidavitCapture : String
  caseReferenceInCourtSubmission : String
  requestIdentity : Nat
  applicationIdentityInRequest : Nat
  directionIdentityInRequest : Nat
  requestIdentityInReturn : Nat
  requestIdentityInCapture : Nat
  requestIdentityInProviderAffidavit : Nat
  providerIdentityInRequest : Nat
  intendedProviderIdentityInReturn : Nat
  providerIdentityInAffidavit : Nat
  actualPersonServedIdentity : Nat
  providerAffidavitIdentity : Nat
  providerAffidavitIdentityInCapture : Nat
  providerAffidavitIdentityInCourtSubmission : Nat
  providerAffidavitDeponentIdentity : Nat
  providerAffidavitDeponentIdentityInCapture : Nat
  providerAffidavitDeponentIdentityInCourtSubmission : Nat

structure Regulation18To32ServiceJoin where
  application : Regulation17FilingJoin
  additionalEvidence : Regulation18AdditionalEvidence
  serviceMode : RegulationServiceMode
  providerAffidavitChannel : RegulationECSPSubmissionChannel
  authority : Regulation32ServiceAuthority
  serviceReturn : Regulation32ServiceReturn
  electronicProof : Regulation32ElectronicProof
  nonServiceAndAlternative : Regulation32NonServiceAndAlternative
  amendedDocument : Regulation32AmendedDocument
  identityLink : Regulation18To32IdentityLink

def Regulation18To32IdentityLinked (j : Regulation18To32ServiceJoin) : Prop :=
  let l := j.identityLink
  l.courtIdentifiedClerkIdentity = l.serviceActorIdentity ∧
  Regulation17FilingJoinCompliant j.application ∧
  l.caseReferenceInRequest = l.caseReferenceInApplication ∧
  l.caseReferenceInRequest = j.application.identityLink.caseReferenceInApplication ∧
  l.applicationIdentityInRequest = j.application.identityLink.applicationIdentity ∧
  l.directionIdentityInRequest = j.application.identityLink.directionIdentity ∧
  j.additionalEvidence.form20Content.requestIdentity = l.requestIdentity ∧
  j.additionalEvidence.form20Content.applicationIdentity = l.applicationIdentityInRequest ∧
  j.additionalEvidence.form20Content.directionIdentity = l.directionIdentityInRequest ∧
  j.additionalEvidence.form20Content.providerIdentity = l.providerIdentityInRequest ∧
  j.additionalEvidence.form20Content.directedClerkIdentity = l.courtIdentifiedClerkIdentity ∧
  j.additionalEvidence.form21Content.requestIdentity = l.requestIdentity ∧
  j.additionalEvidence.form21Content.applicationIdentity = l.applicationIdentityInRequest ∧
  j.additionalEvidence.form21Content.directionIdentity = l.directionIdentityInRequest ∧
  j.additionalEvidence.form21Content.providerIdentity = l.providerIdentityInRequest ∧
  j.additionalEvidence.form21Content.clerkIdentity = l.courtIdentifiedClerkIdentity ∧
  j.additionalEvidence.form21Content.affidavitIdentity = l.providerAffidavitIdentity ∧
  j.additionalEvidence.form21Content.deponentIdentity = l.providerAffidavitDeponentIdentity ∧
  j.additionalEvidence.requestRelief = j.application.requestedRelief ∧
  j.additionalEvidence.form20Content.cancellationGround =
    j.application.form19Content.cancellationGround ∧
  l.caseReferenceInRequest = l.caseReferenceInReturn ∧
  l.caseReferenceInRequest = l.caseReferenceInICMSRepositoryCapture ∧
  l.caseReferenceInRequest = l.caseReferenceInProviderAffidavit ∧
  l.caseReferenceInRequest = l.caseReferenceInAffidavitCapture ∧
  l.caseReferenceInRequest = l.caseReferenceInCourtSubmission ∧
  l.requestIdentity = l.requestIdentityInReturn ∧
  l.requestIdentity = l.requestIdentityInCapture ∧
  l.requestIdentity = l.requestIdentityInProviderAffidavit ∧
  l.providerIdentityInRequest = l.intendedProviderIdentityInReturn ∧
  l.providerIdentityInRequest = l.providerIdentityInAffidavit ∧
  (j.serviceReturn.personServedWasNotIntendedRecipient →
    l.actualPersonServedIdentity ≠ l.providerIdentityInRequest) ∧
  (¬ j.serviceReturn.personServedWasNotIntendedRecipient →
    l.actualPersonServedIdentity = l.providerIdentityInRequest) ∧
  (j.serviceMode = .electronic →
    ¬ j.serviceReturn.personServedWasNotIntendedRecipient) ∧
  l.requestServiceEventIdentity = l.serviceEventIdentity ∧
  l.serviceReturnEventIdentity = l.serviceEventIdentity ∧
  l.providerAffidavitIdentity = l.providerAffidavitIdentityInCapture ∧
  l.providerAffidavitIdentity = l.providerAffidavitIdentityInCourtSubmission ∧
  ((j.electronicProof.electronicTransmissionUsed ∨
    j.electronicProof.electronicFilingUsed) →
      l.electronicProofServiceEventIdentity = some l.serviceEventIdentity) ∧
  (¬ (j.electronicProof.electronicTransmissionUsed ∨
      j.electronicProof.electronicFilingUsed) →
        l.electronicProofServiceEventIdentity = none)

def Regulation18To32ServiceJoinCompliant
    (j : Regulation18To32ServiceJoin) : Prop :=
  Regulation18Compliant j.additionalEvidence ∧
  Regulation32Compliant j.authority j.serviceReturn j.electronicProof
    j.nonServiceAndAlternative j.amendedDocument ∧
  j.authority.actor = .clerkOfCourt ∧
  j.authority.serviceMode = j.serviceMode ∧
  j.serviceReturn.serviceOccurred ∧
  ¬ j.serviceReturn.nonServiceOccurred ∧
  (j.serviceMode = .inPerson →
    (j.authority.certifiedCopyHandedToPersonServed ∧
     j.serviceReturn.serviceWasByHand ∧
     ¬ j.electronicProof.documentServedElectronically)) ∧
  (j.serviceMode = .electronic →
    (¬ j.serviceReturn.serviceWasByHand ∧
     j.electronicProof.electronicTransmissionUsed ∧
     j.electronicProof.documentServedElectronically)) ∧
  Regulation18To32IdentityLinked j

/-- Regulation 19: the court-identified clerk serves Form 22 on the ECSP;
the form and return are captured on ICMS and in the repository. -/
structure Regulation19To32IdentityLink where
  serviceEventIdentity : Nat
  outcomeServiceEventIdentity : Nat
  serviceReturnEventIdentity : Nat
  electronicProofServiceEventIdentity : Option Nat
  courtIdentifiedClerkIdentity : Nat
  serviceActorIdentity : Nat
  caseReferenceInOutcome : String
  caseReferenceInApplication : String
  caseReferenceInReturn : String
  caseReferenceInCapture : String
  outcomeIdentity : Nat
  outcomeIdentityInReturn : Nat
  outcomeIdentityInCapture : Nat
  applicationIdentityInOutcome : Nat
  directionIdentityInOutcome : Nat
  providerIdentityInOutcome : Nat
  intendedProviderIdentityInReturn : Nat
  actualPersonServedIdentity : Nat

structure Regulation19To32ServiceJoin where
  application : Regulation17FilingJoin
  outcome : Regulation19ProviderOutcome
  serviceMode : RegulationServiceMode
  authority : Regulation32ServiceAuthority
  serviceReturn : Regulation32ServiceReturn
  electronicProof : Regulation32ElectronicProof
  nonServiceAndAlternative : Regulation32NonServiceAndAlternative
  amendedDocument : Regulation32AmendedDocument
  identityLink : Regulation19To32IdentityLink

def Regulation19To32IdentityLinked (j : Regulation19To32ServiceJoin) : Prop :=
  let l := j.identityLink
  l.courtIdentifiedClerkIdentity = l.serviceActorIdentity ∧
  Regulation17FilingJoinCompliant j.application ∧
  l.caseReferenceInOutcome = l.caseReferenceInApplication ∧
  l.caseReferenceInOutcome = l.caseReferenceInReturn ∧
  l.caseReferenceInOutcome = l.caseReferenceInCapture ∧
  l.applicationIdentityInOutcome = j.application.identityLink.applicationIdentity ∧
  l.directionIdentityInOutcome = j.application.identityLink.directionIdentity ∧
  l.providerIdentityInOutcome = j.application.identityLink.providerIdentityInApplication ∧
  j.outcome.form22Content.outcomeIdentity = l.outcomeIdentity ∧
  j.outcome.form22Content.applicationIdentity = l.applicationIdentityInOutcome ∧
  j.outcome.form22Content.directionIdentity = l.directionIdentityInOutcome ∧
  j.outcome.form22Content.providerIdentity = l.providerIdentityInOutcome ∧
  j.outcome.form22Content.cancellationGround =
    j.application.form19Content.cancellationGround ∧
  j.outcome.form22Content.courtIdentifiedClerkIdentity = l.courtIdentifiedClerkIdentity ∧
  j.outcome.form22Content.clerkIdentity = l.courtIdentifiedClerkIdentity ∧
  l.caseReferenceInApplication = j.application.identityLink.caseReferenceInApplication ∧
  j.outcome.requestedRelief = j.application.requestedRelief ∧
  l.outcomeIdentity = l.outcomeIdentityInReturn ∧
  l.outcomeIdentity = l.outcomeIdentityInCapture ∧
  l.providerIdentityInOutcome = l.intendedProviderIdentityInReturn ∧
  (j.serviceReturn.personServedWasNotIntendedRecipient →
    l.actualPersonServedIdentity ≠ l.providerIdentityInOutcome) ∧
  (¬ j.serviceReturn.personServedWasNotIntendedRecipient →
    l.actualPersonServedIdentity = l.providerIdentityInOutcome) ∧
  (j.serviceMode = .electronic →
    ¬ j.serviceReturn.personServedWasNotIntendedRecipient) ∧
  l.outcomeServiceEventIdentity = l.serviceEventIdentity ∧
  l.serviceReturnEventIdentity = l.serviceEventIdentity ∧
  ((j.electronicProof.electronicTransmissionUsed ∨
    j.electronicProof.electronicFilingUsed) →
      l.electronicProofServiceEventIdentity = some l.serviceEventIdentity) ∧
  (¬ (j.electronicProof.electronicTransmissionUsed ∨
      j.electronicProof.electronicFilingUsed) →
        l.electronicProofServiceEventIdentity = none)

def Regulation19To32ServiceJoinCompliant
    (j : Regulation19To32ServiceJoin) : Prop :=
  Regulation19Compliant j.outcome ∧
  Regulation32Compliant j.authority j.serviceReturn j.electronicProof
    j.nonServiceAndAlternative j.amendedDocument ∧
  j.authority.actor = .clerkOfCourt ∧
  j.authority.serviceMode = j.serviceMode ∧
  j.serviceReturn.serviceOccurred ∧
  ¬ j.serviceReturn.nonServiceOccurred ∧
  (j.serviceMode = .inPerson →
    (j.authority.certifiedCopyHandedToPersonServed ∧
     j.serviceReturn.serviceWasByHand ∧
     ¬ j.electronicProof.documentServedElectronically)) ∧
  (j.serviceMode = .electronic →
    (¬ j.serviceReturn.serviceWasByHand ∧
     j.electronicProof.electronicTransmissionUsed ∧
     j.electronicProof.documentServedElectronically)) ∧
  Regulation19To32IdentityLinked j


/-! ## Regulation 20 — urgent removal-order service and provider challenge -/

/-- Regulation 20(2): Form 23 is served electronically by the clerk
identified by the court, immediately and within one hour of the order. -/
structure Regulation20RemovalOrderIdentityLink where
  serviceEventIdentity : Nat
  orderServiceEventIdentity : Nat
  serviceReturnEventIdentity : Nat
  electronicProofServiceEventIdentity : Option Nat
  courtIdentifiedClerkIdentity : Nat
  serviceActorIdentity : Nat
  caseReferenceInOrder : String
  caseReferenceInReturn : String
  caseReferenceInCapture : String
  removalOrderIdentity : Nat
  removalOrderIdentityInReturn : Nat
  removalOrderIdentityInCapture : Nat
  communicationIdentityInOrder : Nat
  communicationIdentityInReturn : Nat
  communicationIdentityInCapture : Nat
  orderArtifactIdentityInOrder : Nat
  orderArtifactIdentityInReturn : Nat
  orderArtifactIdentityInCapture : Nat
  removalTermsIdentityInOrder : Nat
  removalTermsIdentityInReturn : Nat
  removalTermsIdentityInCapture : Nat
  providerIdentityInOrder : Nat
  intendedProviderIdentityInReturn : Nat
  actualPersonServedIdentity : Nat

structure Regulation20RemovalOrderTo32ServiceJoin where
  removalOrder : Regulation20RemovalAndChallenge
  hoursFromOrderToService : Nat
  authority : Regulation32ServiceAuthority
  serviceReturn : Regulation32ServiceReturn
  electronicProof : Regulation32ElectronicProof
  nonServiceAndAlternative : Regulation32NonServiceAndAlternative
  amendedDocument : Regulation32AmendedDocument
  identityLink : Regulation20RemovalOrderIdentityLink

def Regulation20RemovalOrderIdentityLinked
    (j : Regulation20RemovalOrderTo32ServiceJoin) : Prop :=
  let l := j.identityLink
  l.courtIdentifiedClerkIdentity = l.serviceActorIdentity ∧
  l.caseReferenceInOrder = l.caseReferenceInReturn ∧
  l.caseReferenceInOrder = l.caseReferenceInCapture ∧
  l.removalOrderIdentity = l.removalOrderIdentityInReturn ∧
  l.removalOrderIdentity = l.removalOrderIdentityInCapture ∧
  l.communicationIdentityInOrder = l.communicationIdentityInReturn ∧
  l.communicationIdentityInOrder = l.communicationIdentityInCapture ∧
  l.orderArtifactIdentityInOrder = l.orderArtifactIdentityInReturn ∧
  l.orderArtifactIdentityInOrder = l.orderArtifactIdentityInCapture ∧
  l.removalTermsIdentityInOrder = l.removalTermsIdentityInReturn ∧
  l.removalTermsIdentityInOrder = l.removalTermsIdentityInCapture ∧
  l.providerIdentityInOrder = l.intendedProviderIdentityInReturn ∧
  l.providerIdentityInOrder = l.actualPersonServedIdentity ∧
  l.orderServiceEventIdentity = l.serviceEventIdentity ∧
  l.serviceReturnEventIdentity = l.serviceEventIdentity ∧
  l.electronicProofServiceEventIdentity = some l.serviceEventIdentity

def Regulation20RemovalOrderTo32ServiceJoinCompliant
    (j : Regulation20RemovalOrderTo32ServiceJoin) : Prop :=
  Regulation20Compliant j.removalOrder ∧
  Regulation32Compliant j.authority j.serviceReturn j.electronicProof
    j.nonServiceAndAlternative j.amendedDocument ∧
  j.removalOrder.clerkServesProviderElectronically ∧
  j.removalOrder.serviceImmediate ∧
  j.removalOrder.serviceNoLaterThanOneHourAfterOrder ∧
  j.hoursFromOrderToService ≤ 1 ∧
  j.authority.actor = .clerkOfCourt ∧
  j.authority.serviceMode = .electronic ∧
  j.serviceReturn.serviceOccurred ∧
  ¬ j.serviceReturn.nonServiceOccurred ∧
  ¬ j.serviceReturn.serviceWasByHand ∧
  j.electronicProof.electronicTransmissionUsed ∧
  j.electronicProof.documentServedElectronically ∧
  Regulation20RemovalOrderIdentityLinked j

/-- Regulation 20(3): Form 24 is a provider application/affidavit served
on the clerk by hand or electronically within 14 days after Form 23 service.
It is a filing to the court, not service on the provider under Regulation 32. -/
structure Regulation20ChallengeFilingIdentityLink where
  caseReferenceInRemovalOrder : String
  caseReferenceInChallenge : String
  caseReferenceInAffidavit : String
  providerIdentityInRemovalOrder : Nat
  providerIdentityInChallenge : Nat
  providerIdentityInAffidavit : Nat
  removalOrderIdentity : Nat
  removalOrderIdentityInChallenge : Nat
  removalOrderServiceEventIdentity : Nat
  removalOrderServiceEventIdentityInChallenge : Nat
  challengeIdentity : Nat
  challengeIdentityInCourtFile : Nat
  challengeIdentityInAffidavit : Nat
  challengeAffidavitIdentity : Nat
  challengeAffidavitIdentityInAffidavit : Nat
  challengeAffidavitIdentityInCourtFile : Nat
  challengeAffidavitDeponentIdentity : Nat
  challengeAffidavitDeponentIdentityInAffidavit : Nat
  challengeAffidavitDeponentIdentityInCourtFile : Nat
  challengeArtifactIdentityInCourtFile : Nat
  challengeArtifactIdentityInCapture : Nat
  challengeAffidavitArtifactIdentityInCourtFile : Nat
  challengeAffidavitArtifactIdentityInCapture : Nat

structure Regulation20ChallengeFilingJoin where
  removalOrder : Regulation20RemovalAndChallenge
  daysFromRemovalOrderService : Nat
  channel : RegulationECSPSubmissionChannel
  identityLink : Regulation20ChallengeFilingIdentityLink

def Regulation20ChallengeFilingIdentityLinked
    (j : Regulation20ChallengeFilingJoin) : Prop :=
  let l := j.identityLink
  l.caseReferenceInRemovalOrder = l.caseReferenceInChallenge ∧
  l.caseReferenceInRemovalOrder = l.caseReferenceInAffidavit ∧
  l.providerIdentityInRemovalOrder = l.providerIdentityInChallenge ∧
  l.providerIdentityInRemovalOrder = l.providerIdentityInAffidavit ∧
  l.removalOrderIdentity = l.removalOrderIdentityInChallenge ∧
  l.removalOrderServiceEventIdentity =
    l.removalOrderServiceEventIdentityInChallenge ∧
  l.challengeIdentity = l.challengeIdentityInCourtFile ∧
  l.challengeIdentity = l.challengeIdentityInAffidavit ∧
  l.challengeAffidavitIdentity = l.challengeAffidavitIdentityInAffidavit ∧
  l.challengeAffidavitIdentity = l.challengeAffidavitIdentityInCourtFile ∧
  l.challengeAffidavitDeponentIdentity = l.challengeAffidavitDeponentIdentityInAffidavit ∧
  l.challengeAffidavitDeponentIdentity = l.challengeAffidavitDeponentIdentityInCourtFile

def Regulation20ChallengeFilingJoinCompliant
    (j : Regulation20ChallengeFilingJoin) : Prop :=
  Regulation20Compliant j.removalOrder ∧
  j.removalOrder.providerChallengeMade ∧
  j.removalOrder.providerChallengeAffidavitCorrespondsWithForm24 ∧
  j.removalOrder.providerChallengeWithin14DaysAfterService ∧
  j.daysFromRemovalOrderService ≤ 14 ∧
  j.removalOrder.providerChallengeServedOnClerkByHandOrElectronically ∧
  Regulation20ChallengeFilingIdentityLinked j


/-- Documentary provenance for the Form 24 challenge and its supporting
affidavit. Challenge identity and affidavit identity are separate: the
challenge form must not be treated as the affidavit artifact. -/
structure Regulation20ChallengeFilingSourceEvidence where
  challengeSourceDocumentIdentity : Nat
  challengeSourceDocumentIdentityInCourtFile : Nat
  challengeArtifactIdentity : Nat
  challengeArtifactIdentityInCourtFile : Nat
  challengeArtifactIdentityInCapture : Nat
  challengeIdentity : Nat
  challengeIdentityInCourtFile : Nat
  challengeAffidavitSourceDocumentIdentity : Nat
  challengeAffidavitSourceDocumentIdentityInCourtFile : Nat
  challengeAffidavitArtifactIdentity : Nat
  challengeAffidavitArtifactIdentityInCourtFile : Nat
  challengeAffidavitArtifactIdentityInCapture : Nat
  challengeAffidavitIdentity : Nat
  challengeAffidavitIdentityInCourtFile : Nat
  removalOrderIdentity : Nat
  removalOrderServiceEventIdentity : Nat
  providerIdentity : Nat
  caseReference : String
  deponentIdentity : Nat
  challengeSourceOriginRecorded : Prop
  challengeAuthenticityAssessmentRecorded : Prop
  challengeArtifactMatchesCourtFile : Prop
  challengeAffidavitSourceOriginRecorded : Prop
  challengeAffidavitAuthenticityAssessmentRecorded : Prop
  challengeAffidavitArtifactMatchesCourtFile : Prop

/-- Both Form 24 instruments must have their own source-document and
artifact continuity, and must resolve to the same order, originating service
event, provider, case, challenge and affidavit deponent. -/
def Regulation20ChallengeFilingSourceEvidenceLinked
    (join : Regulation20ChallengeFilingJoin)
    (source : Regulation20ChallengeFilingSourceEvidence) : Prop :=
  Regulation20ChallengeFilingJoinCompliant join ∧
  0 < source.challengeSourceDocumentIdentity ∧
  source.challengeSourceDocumentIdentity =
    source.challengeSourceDocumentIdentityInCourtFile ∧
  0 < source.challengeArtifactIdentity ∧
  source.challengeArtifactIdentity = source.challengeArtifactIdentityInCourtFile ∧
  source.challengeArtifactIdentity = source.challengeArtifactIdentityInCapture ∧
  0 < source.challengeIdentity ∧
  source.challengeIdentity = join.identityLink.challengeIdentity ∧
  source.challengeIdentity = source.challengeIdentityInCourtFile ∧
  source.challengeArtifactIdentity = join.identityLink.challengeArtifactIdentityInCourtFile ∧
  source.challengeArtifactIdentity = join.identityLink.challengeArtifactIdentityInCapture ∧
  0 < source.challengeAffidavitSourceDocumentIdentity ∧
  source.challengeAffidavitSourceDocumentIdentity =
    source.challengeAffidavitSourceDocumentIdentityInCourtFile ∧
  0 < source.challengeAffidavitArtifactIdentity ∧
  source.challengeAffidavitArtifactIdentity =
    source.challengeAffidavitArtifactIdentityInCourtFile ∧
  source.challengeAffidavitArtifactIdentity =
    source.challengeAffidavitArtifactIdentityInCapture ∧
  0 < source.challengeAffidavitIdentity ∧
  source.challengeAffidavitIdentity =
    join.identityLink.challengeAffidavitIdentity ∧
  source.challengeAffidavitIdentity =
    source.challengeAffidavitIdentityInCourtFile ∧
  source.challengeAffidavitArtifactIdentity =
    join.identityLink.challengeAffidavitArtifactIdentityInCourtFile ∧
  source.challengeAffidavitArtifactIdentity =
    join.identityLink.challengeAffidavitArtifactIdentityInCapture ∧
  0 < source.removalOrderIdentity ∧
  source.removalOrderIdentity = join.identityLink.removalOrderIdentity ∧
  0 < source.removalOrderServiceEventIdentity ∧
  source.removalOrderServiceEventIdentity =
    join.identityLink.removalOrderServiceEventIdentity ∧
  0 < source.providerIdentity ∧
  source.providerIdentity = join.identityLink.providerIdentityInChallenge ∧
  source.caseReference ≠ "" ∧
  source.caseReference = join.identityLink.caseReferenceInChallenge ∧
  0 < source.deponentIdentity ∧
  source.deponentIdentity =
    join.identityLink.challengeAffidavitDeponentIdentity ∧
  source.challengeSourceOriginRecorded ∧
  source.challengeAuthenticityAssessmentRecorded ∧
  source.challengeArtifactMatchesCourtFile ∧
  source.challengeAffidavitSourceOriginRecorded ∧
  source.challengeAffidavitAuthenticityAssessmentRecorded ∧
  source.challengeAffidavitArtifactMatchesCourtFile

/-- Form 25/26 details are separate from the service and filing mechanics.
Unlike Form 20/21, the Form 25/26 forms are not marked confidential in the
prescribed annexure; no confidentiality condition is imported here. -/
structure Regulation20AdditionalEvidenceDetails where
  requestCorrespondsWithForm25 : Prop
  requestIdentifiesApplicationAndDirection : Prop
  requestIdentifiesProviderAndCourtContactChannels : Prop
  requestStatesAdditionalEvidenceSought : Prop
  requestSpecifiesAffidavitFilingDeadline : Prop
  requestIdentifiesCourtDirectedClerkAndServiceAddress : Prop
  providerAffidavitCorrespondsWithForm26 : Prop
  providerAffidavitIdentifiesApplicationAndDirection : Prop
  providerAffidavitIdentifiesClerkAndProviderDeponent : Prop
  providerAffidavitRespondsToRequestedEvidence : Prop
  providerAffidavitProperlySwornOrAffirmed : Prop
  providerAffidavitSubmittedBySpecifiedDeadline : Prop

def Regulation20AdditionalEvidenceDetailsCompliant
    (d : Regulation20AdditionalEvidenceDetails) : Prop :=
  d.requestCorrespondsWithForm25 ∧
  d.requestIdentifiesApplicationAndDirection ∧
  d.requestIdentifiesProviderAndCourtContactChannels ∧
  d.requestStatesAdditionalEvidenceSought ∧
  d.requestSpecifiesAffidavitFilingDeadline ∧
  d.requestIdentifiesCourtDirectedClerkAndServiceAddress ∧
  d.providerAffidavitCorrespondsWithForm26 ∧
  d.providerAffidavitIdentifiesApplicationAndDirection ∧
  d.providerAffidavitIdentifiesClerkAndProviderDeponent ∧
  d.providerAffidavitRespondsToRequestedEvidence ∧
  d.providerAffidavitProperlySwornOrAffirmed ∧
  d.providerAffidavitSubmittedBySpecifiedDeadline

structure Regulation20AdditionalEvidenceIdentityLink where
  serviceEventIdentity : Nat
  requestServiceEventIdentity : Nat
  serviceReturnEventIdentity : Nat
  electronicProofServiceEventIdentity : Option Nat
  courtIdentifiedClerkIdentity : Nat
  serviceActorIdentity : Nat
  caseReferenceInRemovalOrder : String
  caseReferenceInChallenge : String
  caseReferenceInRequest : String
  caseReferenceInReturn : String
  caseReferenceInCapture : String
  caseReferenceInProviderAffidavit : String
  caseReferenceInAffidavitCapture : String
  caseReferenceInCourtSubmission : String
  removalOrderIdentity : Nat
  removalOrderIdentityInChallenge : Nat
  removalOrderIdentityInRequest : Nat
  challengeIdentity : Nat
  challengeIdentityInRequest : Nat
  challengeIdentityInAffidavit : Nat
  requestIdentity : Nat
  requestIdentityInReturn : Nat
  requestIdentityInCapture : Nat
  requestIdentityInAffidavit : Nat
  requestArtifactIdentityInReturn : Nat
  requestArtifactIdentityInCapture : Nat
  providerAffidavitArtifactIdentityInCapture : Nat
  providerAffidavitArtifactIdentityInCourtSubmission : Nat
  providerIdentityInChallenge : Nat
  providerIdentityInRequest : Nat
  intendedProviderIdentityInReturn : Nat
  providerIdentityInAffidavit : Nat
  actualPersonServedIdentity : Nat
  providerAffidavitIdentity : Nat
  providerAffidavitIdentityInCapture : Nat
  providerAffidavitIdentityInCourtSubmission : Nat
  providerAffidavitDeponentIdentity : Nat
  providerAffidavitDeponentIdentityInCapture : Nat
  providerAffidavitDeponentIdentityInCourtSubmission : Nat

structure Regulation20AdditionalEvidenceTo32ServiceJoin where
  removalChallenge : Regulation20RemovalAndChallenge
  details : Regulation20AdditionalEvidenceDetails
  serviceMode : RegulationServiceMode
  providerAffidavitChannel : RegulationECSPSubmissionChannel
  authority : Regulation32ServiceAuthority
  serviceReturn : Regulation32ServiceReturn
  electronicProof : Regulation32ElectronicProof
  nonServiceAndAlternative : Regulation32NonServiceAndAlternative
  amendedDocument : Regulation32AmendedDocument
  identityLink : Regulation20AdditionalEvidenceIdentityLink

def Regulation20AdditionalEvidenceIdentityLinked
    (j : Regulation20AdditionalEvidenceTo32ServiceJoin) : Prop :=
  let l := j.identityLink
  l.courtIdentifiedClerkIdentity = l.serviceActorIdentity ∧
  l.caseReferenceInRemovalOrder = l.caseReferenceInChallenge ∧
  l.caseReferenceInRemovalOrder = l.caseReferenceInRequest ∧
  l.caseReferenceInRemovalOrder = l.caseReferenceInReturn ∧
  l.caseReferenceInRemovalOrder = l.caseReferenceInCapture ∧
  l.caseReferenceInRemovalOrder = l.caseReferenceInProviderAffidavit ∧
  l.caseReferenceInRemovalOrder = l.caseReferenceInAffidavitCapture ∧
  l.caseReferenceInRemovalOrder = l.caseReferenceInCourtSubmission ∧
  l.removalOrderIdentity = l.removalOrderIdentityInChallenge ∧
  l.removalOrderIdentity = l.removalOrderIdentityInRequest ∧
  l.challengeIdentity = l.challengeIdentityInRequest ∧
  l.challengeIdentity = l.challengeIdentityInAffidavit ∧
  l.requestIdentity = l.requestIdentityInReturn ∧
  l.requestIdentity = l.requestIdentityInCapture ∧
  l.requestIdentity = l.requestIdentityInAffidavit ∧
  l.providerIdentityInChallenge = l.providerIdentityInRequest ∧
  l.providerIdentityInChallenge = l.intendedProviderIdentityInReturn ∧
  l.providerIdentityInChallenge = l.providerIdentityInAffidavit ∧
  l.providerIdentityInChallenge = l.actualPersonServedIdentity ∧
  l.providerAffidavitIdentity = l.providerAffidavitIdentityInCapture ∧
  l.providerAffidavitIdentity = l.providerAffidavitIdentityInCourtSubmission ∧
  l.providerAffidavitDeponentIdentity = l.providerAffidavitDeponentIdentityInCapture ∧
  l.providerAffidavitDeponentIdentity = l.providerAffidavitDeponentIdentityInCourtSubmission ∧
  l.requestServiceEventIdentity = l.serviceEventIdentity ∧
  l.serviceReturnEventIdentity = l.serviceEventIdentity ∧
  ((j.electronicProof.electronicTransmissionUsed ∨
    j.electronicProof.electronicFilingUsed) →
      l.electronicProofServiceEventIdentity = some l.serviceEventIdentity) ∧
  (¬ (j.electronicProof.electronicTransmissionUsed ∨
      j.electronicProof.electronicFilingUsed) →
        l.electronicProofServiceEventIdentity = none)

def Regulation20AdditionalEvidenceTo32ServiceJoinCompliant
    (j : Regulation20AdditionalEvidenceTo32ServiceJoin) : Prop :=
  Regulation20Compliant j.removalChallenge ∧
  j.removalChallenge.courtRequestsAdditionalEvidence ∧
  j.removalChallenge.additionalEvidenceRequestServedOnProviderByHandOrElectronically ∧
  j.removalChallenge.providerAdditionalEvidenceAffidavitCorrespondsWithForm26 ∧
  j.removalChallenge.providerAdditionalEvidenceSubmittedByHandOrElectronically ∧
  Regulation20AdditionalEvidenceDetailsCompliant j.details ∧
  Regulation32Compliant j.authority j.serviceReturn j.electronicProof
    j.nonServiceAndAlternative j.amendedDocument ∧
  j.authority.actor = .clerkOfCourt ∧
  j.authority.serviceMode = j.serviceMode ∧
  j.serviceReturn.serviceOccurred ∧
  ¬ j.serviceReturn.nonServiceOccurred ∧
  (j.serviceMode = .inPerson →
    (j.authority.certifiedCopyHandedToPersonServed ∧
     j.serviceReturn.serviceWasByHand ∧
     ¬ j.electronicProof.documentServedElectronically)) ∧
  (j.serviceMode = .electronic →
    (¬ j.serviceReturn.serviceWasByHand ∧
     j.electronicProof.electronicTransmissionUsed ∧
     j.electronicProof.documentServedElectronically)) ∧
  Regulation20AdditionalEvidenceIdentityLinked j

/-- Documentary provenance for the Form 25 request and Form 26
additional-evidence affidavit. The request and affidavit are separate
instruments with separate source documents and artifacts; their common
order/challenge/provider context does not collapse their identities. -/
structure Regulation20AdditionalEvidenceSourceEvidence where
  requestSourceDocumentIdentity : Nat
  requestSourceDocumentIdentityInCourtRecord : Nat
  requestArtifactIdentity : Nat
  requestArtifactIdentityInServiceReturn : Nat
  requestArtifactIdentityInCapture : Nat
  requestIdentity : Nat
  requestIdentityInCourtRecord : Nat
  providerAffidavitSourceDocumentIdentity : Nat
  providerAffidavitSourceDocumentIdentityInCourtRecord : Nat
  providerAffidavitArtifactIdentity : Nat
  providerAffidavitArtifactIdentityInCapture : Nat
  providerAffidavitArtifactIdentityInCourtSubmission : Nat
  providerAffidavitIdentity : Nat
  providerAffidavitIdentityInCourtRecord : Nat
  removalOrderIdentity : Nat
  challengeIdentity : Nat
  serviceEventIdentity : Nat
  providerIdentity : Nat
  deponentIdentity : Nat
  requestSourceOriginRecorded : Prop
  requestAuthenticityAssessmentRecorded : Prop
  requestArtifactMatchesCourtRecord : Prop
  providerAffidavitSourceOriginRecorded : Prop
  providerAffidavitAuthenticityAssessmentRecorded : Prop
  providerAffidavitArtifactMatchesCourtRecord : Prop

/-- The Form 25 and Form 26 source records must each be identifiable and
correspond to their court/service copies, while both remain joined to the
same Form 23 order, Form 24 challenge, provider and Form 32 service event. -/
def Regulation20AdditionalEvidenceSourceEvidenceLinked
    (join : Regulation20AdditionalEvidenceTo32ServiceJoin)
    (source : Regulation20AdditionalEvidenceSourceEvidence) : Prop :=
  Regulation20AdditionalEvidenceTo32ServiceJoinCompliant join ∧
  0 < source.requestSourceDocumentIdentity ∧
  source.requestSourceDocumentIdentity =
    source.requestSourceDocumentIdentityInCourtRecord ∧
  0 < source.requestArtifactIdentity ∧
  source.requestArtifactIdentity = source.requestArtifactIdentityInServiceReturn ∧
  source.requestArtifactIdentity = source.requestArtifactIdentityInCapture ∧
  source.requestArtifactIdentity = join.identityLink.requestArtifactIdentityInReturn ∧
  source.requestArtifactIdentity = join.identityLink.requestArtifactIdentityInCapture ∧
  0 < source.requestIdentity ∧
  source.requestIdentity = source.requestIdentityInCourtRecord ∧
  0 < source.providerAffidavitSourceDocumentIdentity ∧
  source.providerAffidavitSourceDocumentIdentity =
    source.providerAffidavitSourceDocumentIdentityInCourtRecord ∧
  0 < source.providerAffidavitArtifactIdentity ∧
  source.providerAffidavitArtifactIdentity =
    source.providerAffidavitArtifactIdentityInCapture ∧
  source.providerAffidavitArtifactIdentity =
    source.providerAffidavitArtifactIdentityInCourtSubmission ∧
  source.providerAffidavitArtifactIdentity =
    join.identityLink.providerAffidavitArtifactIdentityInCapture ∧
  source.providerAffidavitArtifactIdentity =
    join.identityLink.providerAffidavitArtifactIdentityInCourtSubmission ∧
  0 < source.providerAffidavitIdentity ∧
  source.providerAffidavitIdentity =
    source.providerAffidavitIdentityInCourtRecord ∧
  source.requestIdentity = join.identityLink.requestIdentity ∧
  0 < source.providerAffidavitIdentity ∧
  source.providerAffidavitIdentity =
    join.identityLink.providerAffidavitIdentity ∧
  0 < source.removalOrderIdentity ∧
  source.removalOrderIdentity = join.identityLink.removalOrderIdentity ∧
  0 < source.challengeIdentity ∧
  source.challengeIdentity = join.identityLink.challengeIdentity ∧
  0 < source.serviceEventIdentity ∧
  source.serviceEventIdentity = join.identityLink.serviceEventIdentity ∧
  0 < source.providerIdentity ∧
  source.providerIdentity = join.identityLink.providerIdentityInChallenge ∧
  0 < source.deponentIdentity ∧
  source.deponentIdentity =
    join.identityLink.providerAffidavitDeponentIdentity ∧
  source.requestSourceOriginRecorded ∧
  source.requestAuthenticityAssessmentRecorded ∧
  source.requestArtifactMatchesCourtRecord ∧
  source.providerAffidavitSourceOriginRecorded ∧
  source.providerAffidavitAuthenticityAssessmentRecorded ∧
  source.providerAffidavitArtifactMatchesCourtRecord

structure Regulation20VariationOrderIdentityLink where
  serviceEventIdentity : Nat
  variationOrderServiceEventIdentity : Nat
  serviceReturnEventIdentity : Nat
  electronicProofServiceEventIdentity : Option Nat
  courtIdentifiedClerkIdentity : Nat
  serviceActorIdentity : Nat
  caseReferenceInChallenge : String
  caseReferenceInVariationOrder : String
  caseReferenceInReturn : String
  caseReferenceInCapture : String
  removalOrderIdentityInChallenge : Nat
  removalOrderIdentityInVariationOrder : Nat
  challengeIdentity : Nat
  challengeIdentityInVariationOrder : Nat
  variationOrderIdentity : Nat
  operativeRemovalTermsIdentity : Nat
  operativeRemovalTermsIdentityInReturn : Nat
  operativeRemovalTermsIdentityInCapture : Nat
  communicationIdentityInVariationOrder : Nat
  communicationIdentityInReturn : Nat
  communicationIdentityInCapture : Nat
  variationArtifactIdentityInOrder : Nat
  variationArtifactIdentityInReturn : Nat
  variationArtifactIdentityInCapture : Nat
  variationOrderIdentityInReturn : Nat
  variationOrderIdentityInCapture : Nat
  providerIdentityInChallenge : Nat
  providerIdentityInVariationOrder : Nat
  intendedProviderIdentityInReturn : Nat
  actualPersonServedIdentity : Nat

structure Regulation20VariationOrderTo32ServiceJoin where
  removalChallenge : Regulation20RemovalAndChallenge
  serviceMode : RegulationServiceMode
  authority : Regulation32ServiceAuthority
  serviceReturn : Regulation32ServiceReturn
  electronicProof : Regulation32ElectronicProof
  nonServiceAndAlternative : Regulation32NonServiceAndAlternative
  amendedDocument : Regulation32AmendedDocument
  identityLink : Regulation20VariationOrderIdentityLink

def Regulation20VariationOrderIdentityLinked
    (j : Regulation20VariationOrderTo32ServiceJoin) : Prop :=
  let l := j.identityLink
  l.courtIdentifiedClerkIdentity = l.serviceActorIdentity ∧
  l.caseReferenceInChallenge = l.caseReferenceInVariationOrder ∧
  l.caseReferenceInChallenge = l.caseReferenceInReturn ∧
  l.caseReferenceInChallenge = l.caseReferenceInCapture ∧
  l.removalOrderIdentityInChallenge = l.removalOrderIdentityInVariationOrder ∧
  l.challengeIdentity = l.challengeIdentityInVariationOrder ∧
  l.communicationIdentityInVariationOrder = l.communicationIdentityInReturn ∧
  l.communicationIdentityInVariationOrder = l.communicationIdentityInCapture ∧
  l.variationArtifactIdentityInOrder = l.variationArtifactIdentityInReturn ∧
  l.variationArtifactIdentityInOrder = l.variationArtifactIdentityInCapture ∧
  l.operativeRemovalTermsIdentity = l.operativeRemovalTermsIdentityInReturn ∧
  l.operativeRemovalTermsIdentity = l.operativeRemovalTermsIdentityInCapture ∧
  l.variationOrderIdentity = l.variationOrderIdentityInReturn ∧
  l.variationOrderIdentity = l.variationOrderIdentityInCapture ∧
  l.providerIdentityInChallenge = l.providerIdentityInVariationOrder ∧
  l.providerIdentityInChallenge = l.intendedProviderIdentityInReturn ∧
  l.providerIdentityInChallenge = l.actualPersonServedIdentity ∧
  l.variationOrderServiceEventIdentity = l.serviceEventIdentity ∧
  l.serviceReturnEventIdentity = l.serviceEventIdentity ∧
  ((j.electronicProof.electronicTransmissionUsed ∨
    j.electronicProof.electronicFilingUsed) →
      l.electronicProofServiceEventIdentity = some l.serviceEventIdentity) ∧
  (¬ (j.electronicProof.electronicTransmissionUsed ∨
      j.electronicProof.electronicFilingUsed) →
        l.electronicProofServiceEventIdentity = none)

def Regulation20VariationOrderTo32ServiceJoinCompliant
    (j : Regulation20VariationOrderTo32ServiceJoin) : Prop :=
  Regulation20Compliant j.removalChallenge ∧
  j.removalChallenge.providerChallengeMade ∧
  j.removalChallenge.goodCauseAssessment.CourtDetermined ∧
  j.removalChallenge.variationOrSetAsideOrderCorrespondsWithForm27 ∧
  j.removalChallenge.clerkServesVariationOrSetAsideOrderOnProvider ∧
  Regulation32Compliant j.authority j.serviceReturn j.electronicProof
    j.nonServiceAndAlternative j.amendedDocument ∧
  j.authority.actor = .clerkOfCourt ∧
  j.authority.serviceMode = j.serviceMode ∧
  j.serviceReturn.serviceOccurred ∧
  ¬ j.serviceReturn.nonServiceOccurred ∧
  (j.serviceMode = .inPerson →
    (j.authority.certifiedCopyHandedToPersonServed ∧
     j.serviceReturn.serviceWasByHand ∧
     ¬ j.electronicProof.documentServedElectronically)) ∧
  (j.serviceMode = .electronic →
    (¬ j.serviceReturn.serviceWasByHand ∧
     j.electronicProof.electronicTransmissionUsed ∧
     j.electronicProof.documentServedElectronically)) ∧
  Regulation20VariationOrderIdentityLinked j

/-- Cross-module s 5B(11)(c) lifecycle. The Act-side issuance and
variation records are joined to the existing Regulation 20/Form 23, Form 24
and Form 27/Regulation 32 records. The Form 24 filing carries the exact Form
23 service-event identity from which its fourteen-day period runs. -/
structure Section5BRemovalOrderRegulation20LifecycleLink where
  actIssuanceEvent : Section5BRemovalOrderIssuanceEvent
  actCommandEvent : Section5BRemovalCommandEventIdentityLink
  form23Service : Regulation20RemovalOrderTo32ServiceJoin
  form24Challenge : Option Regulation20ChallengeFilingJoin
  form27VariationService : Option Regulation20VariationOrderTo32ServiceJoin

def Section5BRemovalOrderRegulation20LifecycleLinked
    (link : Section5BRemovalOrderRegulation20LifecycleLink) : Prop :=
  Section5BRemovalOrderIssuanceEventLinked link.actIssuanceEvent ∧
  Section5BRemovalCommandEventIdentityLinked link.actCommandEvent ∧
  link.actCommandEvent.issuanceEvent = link.actIssuanceEvent ∧
  Regulation20RemovalOrderTo32ServiceJoinCompliant link.form23Service ∧
  link.form23Service.identityLink.removalOrderIdentity =
    link.actIssuanceEvent.orderIdentity ∧
  link.form23Service.identityLink.providerIdentityInOrder =
    link.actIssuanceEvent.hostingOrDisclosureProviderIdentity ∧
  link.form23Service.identityLink.actualPersonServedIdentity =
    link.actIssuanceEvent.removalOrderRecipientIdentity ∧
  link.form23Service.identityLink.communicationIdentityInOrder =
    link.actIssuanceEvent.communicationIdentity ∧
  link.form23Service.identityLink.removalTermsIdentityInOrder =
    link.actIssuanceEvent.removalTermsIdentity ∧
  (match link.form24Challenge with
    | none =>
        link.form27VariationService = none ∧
        ¬ link.form23Service.removalOrder.providerChallengeMade ∧
        link.actCommandEvent.assessment.commandSource =
          .originalOrderUnder5B6a ∧
        link.actCommandEvent.variationEvent = none
    | some challenge =>
        Regulation20ChallengeFilingJoinCompliant challenge ∧
        challenge.removalOrder = link.form23Service.removalOrder ∧
        challenge.identityLink.removalOrderServiceEventIdentity =
          link.form23Service.identityLink.serviceEventIdentity ∧
        challenge.identityLink.removalOrderIdentity =
          link.actIssuanceEvent.orderIdentity ∧
        challenge.identityLink.providerIdentityInRemovalOrder =
          link.actIssuanceEvent.hostingOrDisclosureProviderIdentity ∧
        challenge.identityLink.caseReferenceInRemovalOrder =
          link.form23Service.identityLink.caseReferenceInOrder ∧
        (match link.actCommandEvent.assessment.commandSource with
          | .originalOrderUnder5B6a =>
              link.form27VariationService = none ∧
              link.actCommandEvent.variationEvent = none
          | .variationOrderUnder5B6d =>
              ∃ variation, ∃ form27,
                link.actCommandEvent.variationEvent = some variation ∧
                link.form27VariationService = some form27 ∧
                Regulation20VariationOrderTo32ServiceJoinCompliant form27 ∧
                form27.removalChallenge = challenge.removalOrder ∧
                form27.identityLink.removalOrderIdentityInChallenge =
                  link.actIssuanceEvent.orderIdentity ∧
                form27.identityLink.challengeIdentity =
                  challenge.identityLink.challengeIdentity ∧
                form27.identityLink.variationOrderIdentity =
                  variation.variationOrderIdentity ∧
                form27.identityLink.communicationIdentityInVariationOrder =
                  link.actIssuanceEvent.communicationIdentity ∧
                form27.identityLink.operativeRemovalTermsIdentity =
                  variation.operativeRemovalTermsIdentity ∧
                form27.identityLink.providerIdentityInChallenge =
                  link.actIssuanceEvent.hostingOrDisclosureProviderIdentity ∧
                form27.identityLink.caseReferenceInChallenge =
                  challenge.identityLink.caseReferenceInChallenge ∧
                variation.originalOrderIdentity =
                  link.actIssuanceEvent.orderIdentity ∧
                variation.originalRemovalTermsIdentity =
                  link.actIssuanceEvent.removalTermsIdentity ∧
                variation.operativeRemovalTermsIdentity =
                  link.actCommandEvent.assessedRemovalTermsIdentity))

/-- Documentary source evidence for a court-issued removal order or
variation instrument. The parent reference is absent for an original order
and identifies the original order for a variation. Authenticity assessment
is an explicit external evidence input; these identity fields do not prove
that the court or judicial officer actually issued the instrument. -/
structure Regulation20CourtInstrumentSourceEvidence where
  sourceDocumentIdentity : Nat
  sourceDocumentIdentityInCourtRecord : Nat
  sourceArtifactIdentity : Nat
  sourceArtifactIdentityInCourtRecord : Nat
  instrumentIdentity : Nat
  instrumentIdentityInCourtRecord : Nat
  parentInstrumentIdentity : Option Nat
  parentInstrumentIdentityInCourtRecord : Option Nat
  communicationIdentity : Nat
  communicationIdentityInCourtRecord : Nat
  removalTermsIdentity : Nat
  removalTermsIdentityInCourtRecord : Nat
  issuingCourtIdentity : Nat
  issuingCourtIdentityInCourtRecord : Nat
  issuingJudicialOfficerIdentity : Nat
  issuingJudicialOfficerIdentityInCourtRecord : Nat
  sourceOriginRecorded : Prop
  authenticityAssessmentRecorded : Prop
  sourceArtifactMatchesCourtRecord : Prop
  issuanceRecordMatchesCourtRecord : Prop

def Regulation20CourtInstrumentSourceEvidenceLinked
    (source : Regulation20CourtInstrumentSourceEvidence) : Prop :=
  0 < source.sourceDocumentIdentity ∧
  0 < source.sourceArtifactIdentity ∧
  0 < source.instrumentIdentity ∧
  0 < source.issuingCourtIdentity ∧
  0 < source.issuingJudicialOfficerIdentity ∧
  source.sourceDocumentIdentity = source.sourceDocumentIdentityInCourtRecord ∧
  source.sourceArtifactIdentity = source.sourceArtifactIdentityInCourtRecord ∧
  source.instrumentIdentity = source.instrumentIdentityInCourtRecord ∧
  source.parentInstrumentIdentity = source.parentInstrumentIdentityInCourtRecord ∧
  source.communicationIdentity = source.communicationIdentityInCourtRecord ∧
  source.removalTermsIdentity = source.removalTermsIdentityInCourtRecord ∧
  source.issuingCourtIdentity = source.issuingCourtIdentityInCourtRecord ∧
  source.issuingJudicialOfficerIdentity =
    source.issuingJudicialOfficerIdentityInCourtRecord ∧
  source.sourceOriginRecorded ∧
  source.authenticityAssessmentRecorded ∧
  source.sourceArtifactMatchesCourtRecord ∧
  source.issuanceRecordMatchesCourtRecord

/-- Stronger provenance wrapper for the accepted Act/Regulation 20
lifecycle. It binds the source original-order artifact to Form 23 and the
Act issuance event, and, where a variation exists, binds its source artifact
to Form 27, the same parent order and the operative terms. -/
structure Section5BRemovalOrderRegulation20SourceProvenanceLink where
  lifecycle : Section5BRemovalOrderRegulation20LifecycleLink
  originalOrderSource : Regulation20CourtInstrumentSourceEvidence
  variationOrderSource : Option Regulation20CourtInstrumentSourceEvidence

def Section5BRemovalOrderRegulation20SourceProvenanceLinked
    (link : Section5BRemovalOrderRegulation20SourceProvenanceLink) : Prop :=
  Section5BRemovalOrderRegulation20LifecycleLinked link.lifecycle ∧
  Regulation20CourtInstrumentSourceEvidenceLinked link.originalOrderSource ∧
  link.originalOrderSource.parentInstrumentIdentity = none ∧
  link.originalOrderSource.sourceArtifactIdentity =
    link.lifecycle.form23Service.identityLink.orderArtifactIdentityInOrder ∧
  link.originalOrderSource.instrumentIdentity =
    link.lifecycle.actIssuanceEvent.orderIdentity ∧
  link.originalOrderSource.communicationIdentity =
    link.lifecycle.actIssuanceEvent.communicationIdentity ∧
  link.originalOrderSource.removalTermsIdentity =
    link.lifecycle.actIssuanceEvent.removalTermsIdentity ∧
  (match link.lifecycle.form27VariationService with
    | none => link.variationOrderSource = none
    | some form27 =>
        ∃ source,
          link.variationOrderSource = some source ∧
          Regulation20CourtInstrumentSourceEvidenceLinked source ∧
          source.parentInstrumentIdentity =
            some link.lifecycle.actIssuanceEvent.orderIdentity ∧
          source.sourceArtifactIdentity =
            form27.identityLink.variationArtifactIdentityInOrder ∧
          source.instrumentIdentity =
            form27.identityLink.variationOrderIdentity ∧
          source.communicationIdentity =
            form27.identityLink.communicationIdentityInVariationOrder ∧
          source.removalTermsIdentity =
            form27.identityLink.operativeRemovalTermsIdentity ∧
          source.issuingCourtIdentity =
            link.originalOrderSource.issuingCourtIdentity)

theorem section5b_removal_order_source_provenance_preserves_lifecycle
    (link : Section5BRemovalOrderRegulation20SourceProvenanceLink)
    (h : Section5BRemovalOrderRegulation20SourceProvenanceLinked link) :
    Section5BRemovalOrderRegulation20LifecycleLinked link.lifecycle :=
  h.1

/-- The composite lifecycle projects the s 17(3) removal-failure offence
only when the Act event, actual Form 23 service, Form 24 challenge and (if
varied) Form 27 instrument/service all retain their common identities. -/
def section5BRemovalOrderRegulation20Section17OffenceFacts
    (link : Section5BRemovalOrderRegulation20LifecycleLink) :
    Section17ECSPOffenceFacts :=
  { actor := link.actCommandEvent.assessment.actor
    failure := .failureToComplyWithRemovalOrDisablingOrder
    requiredInformationNotProvidedWithinFiveDaysOrExtension := False
    materiallyFalseStatementInSpecifiedAffidavit := False
    removalOrDisablingOrderNotCompliedWith :=
      Section5BRemovalOrderRegulation20LifecycleLinked link
    respondentNotNotifiedWithin48Hours := False }

theorem section5b_removal_order_regulation20_projects_to_section17
    (link : Section5BRemovalOrderRegulation20LifecycleLink) :
    Section17ECSPOffenceCommitted
      (section5BRemovalOrderRegulation20Section17OffenceFacts link) ↔
        Section5BRemovalOrderRegulation20LifecycleLinked link := by
  rfl


/-! ## Regulations 21–22 — ECSP list governance and State tariff refund -/

inductive Regulation21ListDistributionMode
  | email
  | byHand
  deriving DecidableEq, Repr

structure Regulation21ProviderListIdentityLink where
  providerIdentity : Nat
  providerIdentityInChangeNotice : Nat
  changedParticularsIdentity : Nat
  changedParticularsIdentityInNotice : Nat
  listIdentity : Nat
  listIdentityOnDepartmentWebsite : Nat
  listIdentityDeliveredToJustice : Nat
  listVersionIdentity : Nat
  listVersionOnDepartmentWebsite : Nat
  listVersionDeliveredToJustice : Nat
  communicationsDGIdentity : Nat
  changeNoticeRecipientDGIdentity : Nat
  justiceDGRecipientIdentity : Nat
  justiceDGTargetIdentity : Nat
  amendmentIdentity : Nat
  amendmentIdentityInPublishedList : Nat

structure Regulation21ProviderListJoin where
  providerList : Regulation21ProviderList
  /-- The same provider-list duty under Act s 5B(8), whose content and
  court-availability requirements are specified by the Act rather than
  duplicated as regulation-only assertions. -/
  actProviderList : Section5BProviderListFacts
  distributionMode : Regulation21ListDistributionMode
  identityLink : Regulation21ProviderListIdentityLink

def Regulation21ProviderListIdentityLinked
    (j : Regulation21ProviderListJoin) : Prop :=
  let l := j.identityLink
  (j.providerList.providerParticularsChanged →
    (l.providerIdentity = l.providerIdentityInChangeNotice ∧
     l.changedParticularsIdentity = l.changedParticularsIdentityInNotice ∧
     l.amendmentIdentity = l.amendmentIdentityInPublishedList)) ∧
  l.listIdentity = l.listIdentityOnDepartmentWebsite ∧
  l.listIdentity = l.listIdentityDeliveredToJustice ∧
  l.listVersionIdentity = l.listVersionOnDepartmentWebsite ∧
  l.listVersionIdentity = l.listVersionDeliveredToJustice ∧
  l.communicationsDGIdentity = l.changeNoticeRecipientDGIdentity ∧
  l.justiceDGRecipientIdentity = l.justiceDGTargetIdentity

def Regulation21ProviderListJoinCompliant
    (j : Regulation21ProviderListJoin) : Prop :=
  Regulation21Compliant j.providerList ∧
  Section5BProviderListCompliant j.actProviderList ∧
  Regulation21ProviderListIdentityLinked j


inductive Regulation22RefundDecision
  | refundToComplainant
  | refundToRepresentative
  | refundToRespondent
  | noRefundToState
  deriving DecidableEq, Repr

/-- Form 28 links the refund order to the prior State payment, the same
matter and the eligible recipient. Amounts are represented in cents to
avoid floating-point currency semantics. -/
structure Regulation22RefundOrderDetails where
  orderCorrespondsSubstantiallyWithForm28 : Prop
  courtAndDateRecorded : Prop
  statePaymentOrderDateRecorded : Prop
  stateWasOrderedToPay : Prop
  stateCostsWerePaid : Prop
  caseReferenceInOrder : String
  caseReferenceInStatePayment : String
  applicationIdentityInOrder : Nat
  applicationIdentityInStatePayment : Nat
  statePaymentIdentity : Nat
  statePaymentIdentityInOrder : Nat
  statePaymentOrderIdentity : Nat
  statePaymentOrderIdentityInRefundOrder : Nat
  providerIdentityInStatePayment : Nat
  providerIdentityInPaymentRecord : Nat
  statePaidAmountCents : Nat
  refundAmountCents : Nat
  refundDecision : Regulation22RefundDecision
  refundRecipientIdentityInOrder : Nat
  complainantIdentityInMatter : Nat
  representativeIdentityInMatter : Nat
  respondentIdentityInMatter : Nat

def Regulation22RefundOrderDetailsCompliant
    (d : Regulation22RefundOrderDetails) : Prop :=
  d.orderCorrespondsSubstantiallyWithForm28 ∧
  d.courtAndDateRecorded ∧
  d.statePaymentOrderDateRecorded ∧
  d.stateWasOrderedToPay ∧
  d.stateCostsWerePaid ∧
  d.caseReferenceInOrder = d.caseReferenceInStatePayment ∧
  d.applicationIdentityInOrder = d.applicationIdentityInStatePayment ∧
  d.statePaymentIdentity = d.statePaymentIdentityInOrder ∧
  d.statePaymentOrderIdentity = d.statePaymentOrderIdentityInRefundOrder ∧
  d.providerIdentityInStatePayment = d.providerIdentityInPaymentRecord ∧
  (match d.refundDecision with
   | .noRefundToState => d.refundAmountCents = 0
   | .refundToComplainant =>
       d.refundAmountCents = d.statePaidAmountCents ∧
       d.refundRecipientIdentityInOrder = d.complainantIdentityInMatter
   | .refundToRepresentative =>
       d.refundAmountCents = d.statePaidAmountCents ∧
       d.refundRecipientIdentityInOrder = d.representativeIdentityInMatter
   | .refundToRespondent =>
       d.refundAmountCents = d.statePaidAmountCents ∧
       d.refundRecipientIdentityInOrder = d.respondentIdentityInMatter)


structure Regulation22RefundOrderJoin where
  refund : Regulation22StateTariffRefund
  details : Regulation22RefundOrderDetails

def Regulation22RefundOrderJoinCompliant
    (j : Regulation22RefundOrderJoin) : Prop :=
  Regulation22Compliant j.refund ∧
  (j.refund.refundOrderMade →
    Regulation22RefundOrderDetailsCompliant j.details)



/-- Source provenance for Form 28, the State payment order and the actual
State payment to the provider. A later refund transaction/receipt is
optional evidence: a refund order is not itself proof that repayment has
already occurred. -/
structure Regulation22RefundOrderSourceEvidence where
  form28DocumentIdentity : Nat
  form28DocumentIdentityInCourtRecord : Nat
  form28ArtifactIdentity : Nat
  form28ArtifactIdentityInCourtRecord : Nat
  form28Identity : Nat
  form28IdentityInDocument : Nat
  form28IdentityInArtifact : Nat
  form28IdentityInCourtRecord : Nat
  statePaymentOrderDocumentIdentity : Nat
  statePaymentOrderDocumentIdentityInCourtRecord : Nat
  statePaymentOrderArtifactIdentity : Nat
  statePaymentOrderArtifactIdentityInCourtRecord : Nat
  statePaymentOrderIdentityInDocument : Nat
  statePaymentOrderIdentityInArtifact : Nat
  statePaymentDocumentIdentity : Nat
  statePaymentDocumentIdentityInPaymentRecord : Nat
  statePaymentArtifactIdentity : Nat
  statePaymentArtifactIdentityInPaymentRecord : Nat
  statePaymentIdentityInDocument : Nat
  statePaymentIdentityInArtifact : Nat
  statePaymentRecordIdentity : Nat
  caseReferenceInOrder : String
  caseReferenceInStatePayment : String
  applicationIdentityInOrder : Nat
  applicationIdentityInStatePayment : Nat
  statePaymentIdentity : Nat
  statePaymentIdentityInOrder : Nat
  statePaymentIdentityInPaymentRecord : Nat
  statePaymentOrderIdentity : Nat
  statePaymentOrderIdentityInRefundOrder : Nat
  providerIdentityInStatePayment : Nat
  providerIdentityInPaymentRecord : Nat
  statePaidAmountCents : Nat
  statePaidAmountCentsInPaymentRecord : Nat
  refundAmountCents : Nat
  refundAmountCentsInOrder : Nat
  refundDecision : Regulation22RefundDecision
  refundDecisionInOrder : Regulation22RefundDecision
  refundRecipientIdentityInOrder : Nat
  refundPaymentObserved : Prop
  refundPaymentRecordIdentity : Option Nat
  refundPaymentArtifactIdentity : Option Nat
  refundPaymentTransactionIdentity : Option Nat
  refundPaymentAmountCents : Option Nat
  refundPaymentRecipientIdentity : Option Nat
  orderSourceOriginRecorded : Prop
  orderAuthenticityAssessmentRecorded : Prop
  statePaymentOrderSourceOriginRecorded : Prop
  statePaymentOrderAuthenticityAssessmentRecorded : Prop
  statePaymentSourceOriginRecorded : Prop
  statePaymentAuthenticityAssessmentRecorded : Prop
  refundPaymentSourceOriginRecorded : Prop
  refundPaymentAuthenticityAssessmentRecorded : Prop
  form28ArtifactMatchesCourtRecord : Prop
  statePaymentOrderArtifactMatchesCourtRecord : Prop
  statePaymentArtifactMatchesPaymentRecord : Prop
  refundPaymentMatchesOrderAndRecipient : Prop

def Regulation22RefundOrderSourceEvidenceLinked
    (join : Regulation22RefundOrderJoin)
    (source : Option Regulation22RefundOrderSourceEvidence) : Prop :=
  Regulation22RefundOrderJoinCompliant join ∧
  (join.refund.refundOrderMade →
    ∃ evidence, source = some evidence ∧
      (0 < evidence.form28DocumentIdentity ∧
  evidence.form28DocumentIdentity = evidence.form28DocumentIdentityInCourtRecord ∧
  0 < evidence.form28ArtifactIdentity ∧
  evidence.form28ArtifactIdentity = evidence.form28ArtifactIdentityInCourtRecord ∧
  0 < evidence.form28Identity ∧
  evidence.form28Identity = evidence.form28IdentityInDocument ∧
  evidence.form28Identity = evidence.form28IdentityInArtifact ∧
  evidence.form28Identity = evidence.form28IdentityInCourtRecord ∧
  0 < evidence.statePaymentOrderDocumentIdentity ∧
  evidence.statePaymentOrderDocumentIdentity =
    evidence.statePaymentOrderDocumentIdentityInCourtRecord ∧
  0 < evidence.statePaymentOrderArtifactIdentity ∧
  evidence.statePaymentOrderArtifactIdentity =
    evidence.statePaymentOrderArtifactIdentityInCourtRecord ∧
  evidence.statePaymentOrderIdentityInDocument = join.details.statePaymentOrderIdentity ∧
  evidence.statePaymentOrderIdentityInArtifact = join.details.statePaymentOrderIdentity ∧
  0 < evidence.statePaymentDocumentIdentity ∧
  evidence.statePaymentDocumentIdentity = evidence.statePaymentDocumentIdentityInPaymentRecord ∧
  0 < evidence.statePaymentArtifactIdentity ∧
  evidence.statePaymentArtifactIdentity = evidence.statePaymentArtifactIdentityInPaymentRecord ∧
  evidence.statePaymentIdentityInDocument = join.details.statePaymentIdentity ∧
  evidence.statePaymentIdentityInArtifact = join.details.statePaymentIdentity ∧
  0 < evidence.statePaymentRecordIdentity ∧
  evidence.caseReferenceInOrder = join.details.caseReferenceInOrder ∧
  evidence.caseReferenceInStatePayment = join.details.caseReferenceInStatePayment ∧
  evidence.applicationIdentityInOrder = join.details.applicationIdentityInOrder ∧
  evidence.applicationIdentityInStatePayment = join.details.applicationIdentityInStatePayment ∧
  evidence.statePaymentIdentity = join.details.statePaymentIdentity ∧
  evidence.statePaymentIdentityInOrder = join.details.statePaymentIdentityInOrder ∧
  evidence.statePaymentIdentityInPaymentRecord = join.details.statePaymentIdentity ∧
  evidence.statePaymentOrderIdentity = join.details.statePaymentOrderIdentity ∧
  evidence.statePaymentOrderIdentityInRefundOrder =
    join.details.statePaymentOrderIdentityInRefundOrder ∧
  evidence.providerIdentityInStatePayment = join.details.providerIdentityInStatePayment ∧
  evidence.providerIdentityInPaymentRecord = join.details.providerIdentityInPaymentRecord ∧
  evidence.statePaidAmountCents = join.details.statePaidAmountCents ∧
  evidence.statePaidAmountCentsInPaymentRecord = join.details.statePaidAmountCents ∧
  evidence.refundAmountCents = join.details.refundAmountCents ∧
  evidence.refundAmountCentsInOrder = join.details.refundAmountCents ∧
  evidence.refundDecision = join.details.refundDecision ∧
  evidence.refundDecisionInOrder = join.details.refundDecision ∧
  evidence.refundRecipientIdentityInOrder = join.details.refundRecipientIdentityInOrder ∧
  evidence.orderSourceOriginRecorded ∧
  evidence.orderAuthenticityAssessmentRecorded ∧
  evidence.statePaymentOrderSourceOriginRecorded ∧
  evidence.statePaymentOrderAuthenticityAssessmentRecorded ∧
  evidence.statePaymentSourceOriginRecorded ∧
  evidence.statePaymentAuthenticityAssessmentRecorded ∧
  evidence.form28ArtifactMatchesCourtRecord ∧
  evidence.statePaymentOrderArtifactMatchesCourtRecord ∧
  evidence.statePaymentArtifactMatchesPaymentRecord ∧
  (join.details.refundDecision = .noRefundToState →
    ¬ evidence.refundPaymentObserved) ∧
  (evidence.refundPaymentObserved →
    (evidence.refundPaymentRecordIdentity.isSome ∧
     evidence.refundPaymentArtifactIdentity.isSome ∧
     evidence.refundPaymentTransactionIdentity.isSome ∧
     evidence.refundPaymentAmountCents = some join.details.refundAmountCents ∧
     evidence.refundPaymentRecipientIdentity =
       some join.details.refundRecipientIdentityInOrder ∧
     evidence.refundPaymentSourceOriginRecorded ∧
     evidence.refundPaymentAuthenticityAssessmentRecorded ∧
     evidence.refundPaymentMatchesOrderAndRecipient)) ∧
  (¬ evidence.refundPaymentObserved →
    (evidence.refundPaymentRecordIdentity.isNone ∧
     evidence.refundPaymentArtifactIdentity.isNone ∧
     evidence.refundPaymentTransactionIdentity.isNone ∧
     evidence.refundPaymentAmountCents.isNone ∧
     evidence.refundPaymentRecipientIdentity.isNone ∧
     ¬ evidence.refundPaymentSourceOriginRecorded ∧
     ¬ evidence.refundPaymentAuthenticityAssessmentRecorded ∧
     ¬ evidence.refundPaymentMatchesOrderAndRecipient)))) ∧
  (¬ join.refund.refundOrderMade → source = none)

theorem regulation32_return_deadline_is_24_hours
    (r : Regulation32ServiceReturn)
    (h : Regulation32ReturnCompliant r)
    (hServiceOrAttempt : r.serviceOccurred ∨ r.nonServiceOccurred) :
    r.returnFiledWithin24HoursOfServiceOrAttempt :=
  (h.2.2 hServiceOrAttempt).2

theorem regulation32_electronic_service_is_original
    (e : Regulation32ElectronicProof)
    (h : Regulation32ElectronicCompliant e)
    (hElectronic : e.documentServedElectronically) :
    e.electronicDocumentRegardedAsOriginalWithoutCertification :=
  h.2.2.2 hElectronic

theorem regulation9_requires_case_or_unique_reference
    (c : Regulation9Capture)
    (h : Regulation9Compliant c) :
    c.uploadedUnderCaseOrUniqueReference := h.2.2.2.1

theorem regulation4_rejects_portal_submission
    (r : Regulation4FunctionaryReport)
    (hTrigger : Regulation4ReportingTrigger r)
    (hCompliant : Regulation4Compliant r)
    (hPortal : r.channel = .onlinePortal) : False := by
  have hNotPortal := (hCompliant hTrigger).2.2.2.2.2
  exact hNotPortal hPortal

theorem regulation5_requires_prompt_affidavit
    (r : Regulation5AdultReport)
    (hTrigger : Regulation5ReportingTrigger r)
    (hCompliant : Regulation5Compliant r) :
    r.submittedAsSoonAsPossible ∧ r.affidavitPrepared ∧
      r.affidavitCorrespondsSubstantiallyWithForm3 ∧
      r.affidavitSignedByAdultReporter := by
  have h := hCompliant hTrigger
  exact ⟨h.1, h.2.1, h.2.2.1, h.2.2.2.1⟩

theorem regulation7_representative_requires_material_interest_and_capacity
    (a : Regulation7Application)
    (h : Regulation7Compliant a)
    (hRepresentative : a.madeByRepresentative) :
    a.representativeStatesMaterialInterestGrounds ∧
      a.representativeStatesOccupationAndCapacity := by
  have hRep := h.2.2.2.2.2.2.2
  have hFields := hRep hRepresentative
  exact ⟨hFields.1, hFields.2.1⟩

/-- Documentary evidence for a specific provider-list version, its
publication snapshot, conditional provider-change notice, and distribution
to the Justice Director-General. The sender and recipient offices remain
separate identities. -/
structure Regulation21ProviderListSourceEvidence where
  listDocumentIdentity : Nat
  listArtifactIdentity : Nat
  listVersionIdentity : Nat
  listSourceOriginRecorded : Prop
  listAuthenticityAssessmentRecorded : Prop
  websiteIdentity : Nat
  websiteOwnerCommunicationsDGIdentity : Nat
  publishingCommunicationsDGIdentity : Nat
  publicationCaptureIdentity : Nat
  publicationCaptureWebsiteIdentity : Nat
  publicationCaptureIdentityInRepository : Nat
  listArtifactIdentityInPublicationCapture : Nat
  distributionRecordIdentity : Nat
  distributionArtifactIdentity : Nat
  distributionArtifactIdentityInRepository : Nat
  distributionListVersionIdentity : Nat
  distributionListIdentity : Nat
  publishedAmendmentIdentity : Nat
  distributionSenderIdentity : Nat
  distributionRecipientJusticeDGIdentity : Nat
  distributionChannel : Regulation21ListDistributionMode
  emailArtifactIdentity : Option Nat
  handDeliveryAcknowledgementIdentity : Option Nat
  providerChangeNoticeIdentity : Option Nat
  providerChangeNoticeArtifactIdentity : Option Nat
  providerChangeNoticeProviderIdentity : Option Nat
  providerChangeNoticeRecipientDGIdentity : Option Nat
  changedParticularsIdentity : Option Nat
  providerChangeNoticeRecordedInWriting : Prop
  publicationSourceOriginRecorded : Prop
  publicationAuthenticityAssessmentRecorded : Prop
  distributionSourceOriginRecorded : Prop
  distributionAuthenticityAssessmentRecorded : Prop
  changeNoticeSourceOriginRecorded : Prop
  changeNoticeAuthenticityAssessmentRecorded : Prop
  publicationArtifactMatchesWebsiteCapture : Prop
  distributionArtifactMatchesRepositoryRecord : Prop
  listContentMatchesActProviderFacts : Prop
  changeNoticeArtifactMatchesRecord : Prop

def Regulation21ProviderListSourceEvidenceLinked
    (join : Regulation21ProviderListJoin)
    (source : Regulation21ProviderListSourceEvidence) : Prop :=
  Regulation21ProviderListJoinCompliant join ∧
  0 < source.listDocumentIdentity ∧
  0 < source.listArtifactIdentity ∧
  0 < source.listVersionIdentity ∧
  0 < source.websiteIdentity ∧
  0 < source.websiteOwnerCommunicationsDGIdentity ∧
  source.websiteOwnerCommunicationsDGIdentity =
    source.publishingCommunicationsDGIdentity ∧
  0 < source.publishingCommunicationsDGIdentity ∧
  source.listDocumentIdentity = join.identityLink.listIdentity ∧
  source.listVersionIdentity = join.identityLink.listVersionIdentity ∧
  source.listSourceOriginRecorded ∧
  source.listAuthenticityAssessmentRecorded ∧
  source.publishingCommunicationsDGIdentity =
    join.identityLink.communicationsDGIdentity ∧
  source.distributionRecipientJusticeDGIdentity =
    join.identityLink.justiceDGRecipientIdentity ∧
  0 < source.publicationCaptureIdentity ∧
  source.publicationCaptureWebsiteIdentity = source.websiteIdentity ∧
  source.publicationCaptureIdentity =
    source.publicationCaptureIdentityInRepository ∧
  source.listArtifactIdentity =
    source.listArtifactIdentityInPublicationCapture ∧
  source.publicationArtifactMatchesWebsiteCapture ∧
  0 < source.distributionRecordIdentity ∧
  0 < source.distributionArtifactIdentity ∧
  source.distributionArtifactIdentity =
    source.distributionArtifactIdentityInRepository ∧
  source.distributionListVersionIdentity = source.listVersionIdentity ∧
  source.distributionListIdentity =
    join.identityLink.listIdentityDeliveredToJustice ∧
  source.publishedAmendmentIdentity =
    join.identityLink.amendmentIdentity ∧
  source.publishedAmendmentIdentity =
    join.identityLink.amendmentIdentityInPublishedList ∧
  source.listContentMatchesActProviderFacts ∧
  (match source.distributionChannel with
   | .email =>
       source.emailArtifactIdentity = some source.distributionArtifactIdentity ∧
       source.handDeliveryAcknowledgementIdentity.isNone
   | .byHand =>
       source.handDeliveryAcknowledgementIdentity = some source.distributionArtifactIdentity ∧
       source.emailArtifactIdentity.isNone) ∧
  source.distributionSenderIdentity =
    source.publishingCommunicationsDGIdentity ∧
  source.distributionChannel = join.distributionMode ∧
  0 < source.distributionRecipientJusticeDGIdentity ∧
  source.publicationSourceOriginRecorded ∧
  source.publicationAuthenticityAssessmentRecorded ∧
  source.distributionSourceOriginRecorded ∧
  source.distributionAuthenticityAssessmentRecorded ∧
  source.distributionArtifactMatchesRepositoryRecord ∧
  (join.providerList.providerParticularsChanged →
    ∃ notice artifact provider,
      source.providerChangeNoticeIdentity = some notice ∧
      notice = join.identityLink.changedParticularsIdentityInNotice ∧
      source.providerChangeNoticeArtifactIdentity = some artifact ∧
      source.providerChangeNoticeProviderIdentity = some provider ∧
      source.providerChangeNoticeRecipientDGIdentity =
        some join.identityLink.changeNoticeRecipientDGIdentity ∧
      source.changedParticularsIdentity =
        some join.identityLink.changedParticularsIdentity ∧
      provider = join.identityLink.providerIdentity ∧
      0 < notice ∧ 0 < artifact ∧ 0 < provider ∧
      source.providerChangeNoticeRecordedInWriting ∧
      source.changeNoticeSourceOriginRecorded ∧
      source.changeNoticeAuthenticityAssessmentRecorded ∧
      source.changeNoticeArtifactMatchesRecord) ∧
  (¬ join.providerList.providerParticularsChanged →
    source.providerChangeNoticeIdentity = none ∧
    source.providerChangeNoticeArtifactIdentity = none ∧
    source.providerChangeNoticeProviderIdentity = none ∧
    source.providerChangeNoticeRecipientDGIdentity = none ∧
    source.changedParticularsIdentity = none)



/-! ## Regulation 32 — Form 40 prescribed return fields

The shared Regulation 32 return predicate above captures the general statutory
minimum. Form 40 additionally records the service actor, the document and
reference, the destination/recipient, the applicable hand/electronic/non-service
declaration, and the actor's execution particulars. These fields are conditional
on the declaration actually made; this avoids demanding an electronic report
for hand service or a hand recipient for a non-service return. -/

structure Regulation32Form40 where
  applicationNumber : Nat
  directionNumberRecorded : Prop
  handServiceDeclared : Prop
  electronicSendingDeclared : Prop
  nonServiceDeclared : Prop
  dateAndTimeRecorded : Prop
  physicalServiceAddressRecorded : Prop
  faxOrEmailDestinationRecorded : Prop
  socialMediaDestinationRecorded : Prop
  addressedPersonOrOrganisationRecorded : Prop
  serverFullNameRecorded : Prop
  serverIdentity : Nat
  serverIdentityNumberRecorded : Prop
  serverDesignationRecorded : Prop
  serverEmployerRecorded : Prop
  serverEmployerAddressRecorded : Prop
  handDocumentDescriptionRecorded : Prop
  handDocumentReferenceRecorded : Prop
  handDocumentDateRecorded : Prop
  handRecipientNameRecorded : Prop
  handRecipientAddressRecorded : Prop
  handRecipientAgeRecorded : Prop
  actualRecipientIsIntendedRecipient : Prop
  handRecipientRelationshipRecorded : Prop
  respondentRefusalOccurred : Prop
  refusalDispositionRecorded : Prop
  electronicDocumentDescriptionRecorded : Prop
  electronicDocumentReferenceRecorded : Prop
  electronicDocumentDateRecorded : Prop
  transmissionVerificationAttached : Prop
  nonServiceReasonRecorded : Prop
  nonServiceAttemptsRecorded : Prop
  declarationDateRecorded : Prop
  serverSignatureRecorded : Prop
  executionDesignationRecorded : Prop
  forceOrPersalNumberRecorded : Prop

def Regulation32Form40Compliant (f : Regulation32Form40) : Prop :=
  0 < f.applicationNumber ∧
  f.directionNumberRecorded ∧
  (f.handServiceDeclared ∨ f.electronicSendingDeclared ∨
    f.nonServiceDeclared) ∧
  f.serverFullNameRecorded ∧
  0 < f.serverIdentity ∧
  f.serverIdentityNumberRecorded ∧
  f.serverDesignationRecorded ∧
  f.serverEmployerRecorded ∧
  f.serverEmployerAddressRecorded ∧
  f.declarationDateRecorded ∧
  f.serverSignatureRecorded ∧
  f.executionDesignationRecorded ∧
  f.forceOrPersalNumberRecorded ∧
  (f.handServiceDeclared →
    (f.dateAndTimeRecorded ∧
     f.physicalServiceAddressRecorded ∧
     f.addressedPersonOrOrganisationRecorded ∧
     f.handDocumentDescriptionRecorded ∧
     f.handDocumentReferenceRecorded ∧
     f.handDocumentDateRecorded ∧
     f.handRecipientNameRecorded ∧
     f.handRecipientAddressRecorded ∧
     f.handRecipientAgeRecorded ∧
     (¬ f.actualRecipientIsIntendedRecipient →
       f.handRecipientRelationshipRecorded) ∧
     (f.respondentRefusalOccurred → f.refusalDispositionRecorded))) ∧
  (f.electronicSendingDeclared →
    (f.dateAndTimeRecorded ∧
     (f.faxOrEmailDestinationRecorded ∨ f.socialMediaDestinationRecorded) ∧
     f.addressedPersonOrOrganisationRecorded ∧
     f.electronicDocumentDescriptionRecorded ∧
     f.electronicDocumentReferenceRecorded ∧
     f.electronicDocumentDateRecorded ∧
     f.transmissionVerificationAttached)) ∧
  (f.nonServiceDeclared →
    (f.nonServiceReasonRecorded ∧ f.nonServiceAttemptsRecorded))

/-- One concrete attempt recorded in support of a Regulation 32(8)
non-service return. These identifiers join the attempt to the same document,
intended recipient and service event; they are internal evidence keys, not
additional prescribed Form 40 fields. -/
structure Regulation32NonServiceAttemptEvidence where
  attemptIdentity : Nat
  serviceEventIdentity : Nat
  documentIdentity : Nat
  intendedRecipientIdentity : Nat
  attemptedAtMinutes : Nat
  attemptDescriptionRecorded : Prop
  outcomeOrReasonRecorded : Prop

/-- A Form 40 is tied to the same service event and document as the underlying
statutory service record. The numeric tokens are internal identity keys, not
statutory form fields. -/
structure Regulation32Form40EventLink where
  serviceEventIdentity : Nat
  serviceOrAttemptTimeMinutes : Nat
  nonServiceAttempts : List Regulation32NonServiceAttemptEvidence
  returnEventIdentity : Nat
  returnFiler : Regulation32ServiceActor
  returnFilerIdentity : Nat
  documentIdentity : Nat
  returnDocumentIdentity : Nat
  intendedRecipientIdentity : Nat
  returnIntendedRecipientIdentity : Nat
  actualRecipientIdentity : Option Nat
  form : Regulation32Form40

def Regulation32Form40EventLinkedCompliant
    (j : Regulation32Form40EventLink) : Prop :=
  Regulation32Form40Compliant j.form ∧
  0 < j.serviceEventIdentity ∧
  IsRegulation32ReturnFiler j.returnFiler ∧
  0 < j.returnFilerIdentity ∧
  j.returnFilerIdentity = j.form.serverIdentity ∧
  j.serviceEventIdentity = j.returnEventIdentity ∧
  0 < j.documentIdentity ∧
  j.documentIdentity = j.returnDocumentIdentity ∧
  0 < j.intendedRecipientIdentity ∧
  j.intendedRecipientIdentity = j.returnIntendedRecipientIdentity ∧
  (j.form.nonServiceDeclared → j.nonServiceAttempts ≠ []) ∧
  (∀ attempt ∈ j.nonServiceAttempts,
    0 < attempt.attemptIdentity ∧
    attempt.serviceEventIdentity = j.serviceEventIdentity ∧
    attempt.documentIdentity = j.documentIdentity ∧
    attempt.intendedRecipientIdentity = j.intendedRecipientIdentity ∧
    attempt.attemptDescriptionRecorded ∧
    attempt.outcomeOrReasonRecorded) ∧
  (j.form.handServiceDeclared →
    match j.actualRecipientIdentity with
    | some actualRecipient => 0 < actualRecipient
    | none => False)


/-- Bind the Regulation 32(1) authority decision to the actual Form 40
service packet. The authority actor, server identity, document and intended
recipient cannot be supplied by a parallel or unrelated record. -/
structure Regulation32ServiceAuthorityEventLink where
  serviceEventIdentity : Nat
  documentIdentity : Nat
  intendedRecipientIdentity : Nat
  serverIdentity : Nat
  serverActor : Regulation32ServiceActor
  authority : Regulation32ServiceAuthority
  form40Event : Regulation32Form40EventLink

def Regulation32ServiceAuthorityEventLinkedCompliant
    (j : Regulation32ServiceAuthorityEventLink) : Prop :=
  Regulation32AuthorityCompliant j.authority ∧
  Regulation32Form40EventLinkedCompliant j.form40Event ∧
  0 < j.serviceEventIdentity ∧
  j.serviceEventIdentity = j.form40Event.serviceEventIdentity ∧
  0 < j.documentIdentity ∧
  j.documentIdentity = j.form40Event.documentIdentity ∧
  0 < j.intendedRecipientIdentity ∧
  j.intendedRecipientIdentity = j.form40Event.intendedRecipientIdentity ∧
  0 < j.serverIdentity ∧
  j.serverIdentity = j.form40Event.form.serverIdentity ∧
  j.authority.actor = j.serverActor

/-- Regulation 32(2)(b) has two forwarding routes. They are represented
as alternatives rather than a generic “forwarded” Boolean. -/
inductive Regulation32ForwardingMethod where
  | electronicTransmission
  | certifiedCopyHandDelivery
  deriving DecidableEq, Repr

structure Regulation32ForwardingEvent where
  forwardingEventIdentity : Nat
  serviceEventIdentity : Nat
  documentIdentity : Nat
  intendedRecipientIdentity : Nat
  method : Regulation32ForwardingMethod
  forwardedDocumentIdentity : Nat
  forwardedRecipientIdentity : Nat
  transmissionArtifactIdentity : Option Nat
  certifiedCopyArtifactIdentity : Option Nat
  forwardingCompleted : Prop

def Regulation32ForwardingEventCompliant
    (f : Regulation32ForwardingEvent) : Prop :=
  0 < f.forwardingEventIdentity ∧
  0 < f.serviceEventIdentity ∧
  0 < f.documentIdentity ∧
  0 < f.intendedRecipientIdentity ∧
  f.forwardedDocumentIdentity = f.documentIdentity ∧
  f.forwardedRecipientIdentity = f.intendedRecipientIdentity ∧
  f.forwardingCompleted ∧
  (match f.method with
   | .electronicTransmission =>
       (match f.transmissionArtifactIdentity with
        | some artifact => 0 < artifact
        | none => False) ∧
       f.certifiedCopyArtifactIdentity = none
   | .certifiedCopyHandDelivery =>
       f.transmissionArtifactIdentity = none ∧
       (match f.certifiedCopyArtifactIdentity with
        | some artifact => 0 < artifact
        | none => False))

/-- Event-level evidence that the certified copy required for hand service
is the copy of the same document and was handed to the actual person recorded
in the originating Form 40 event. -/
structure Regulation32CertifiedCopyHandoverEvent where
  serviceEventIdentity : Nat
  documentIdentity : Nat
  certifiedCopyArtifactIdentity : Nat
  certifiedCopyDocumentIdentity : Nat
  actualRecipientIdentity : Nat
  handoverRecipientIdentity : Nat
  certifiedCopyHandedToActualRecipient : Prop
  form40Event : Regulation32Form40EventLink

def Regulation32CertifiedCopyHandoverCompliant
    (e : Regulation32CertifiedCopyHandoverEvent) : Prop :=
  Regulation32Form40EventLinkedCompliant e.form40Event ∧
  e.form40Event.form.handServiceDeclared ∧
  0 < e.serviceEventIdentity ∧
  e.serviceEventIdentity = e.form40Event.serviceEventIdentity ∧
  0 < e.documentIdentity ∧
  e.documentIdentity = e.form40Event.documentIdentity ∧
  0 < e.certifiedCopyArtifactIdentity ∧
  e.certifiedCopyDocumentIdentity = e.documentIdentity ∧
  0 < e.actualRecipientIdentity ∧
  (match e.form40Event.actualRecipientIdentity with
   | some recipient => e.actualRecipientIdentity = recipient
   | none => False) ∧
  e.handoverRecipientIdentity = e.actualRecipientIdentity ∧
  e.certifiedCopyHandedToActualRecipient

/-! ## Regulation 32 — Forms 41 and 42

Form 41 is a request, not an order: its requester capacity, target person,
proposed method and reasons for likely success remain explicit. Form 42 records
the court's distinct grant/refusal outcome and, only on a grant, the method
actually authorised. -/

inductive Regulation32RequesterCapacity where
  | complainant
  | personActingForComplainant
  | respondent
  | clerk
  deriving DecidableEq, Repr

structure Regulation32Form41 where
  applicationNumber : Nat
  courtDistrictRecorded : Prop
  courtPlaceRecorded : Prop
  applicantNameRecorded : Prop
  applicantIdentityRecorded : Prop
  applicantIdentity : Nat
  respondentNameRecorded : Prop
  respondentIdentityRecorded : Prop
  respondentIdentity : Nat
  requesterIdentity : Nat
  requesterCapacity : Regulation32RequesterCapacity
  personToBeServedIdentity : Nat
  proposedMannerIdentity : Option Nat
  likelySuccessReasonsRecorded : Prop
  courtDeterminedMannerRequested : Prop
  placeAndDateRecorded : Prop
  requesterSignatureRecorded : Prop

def Regulation32Form41Compliant (f : Regulation32Form41) : Prop :=
  0 < f.applicationNumber ∧
  f.courtDistrictRecorded ∧
  f.courtPlaceRecorded ∧
  f.applicantNameRecorded ∧
  f.applicantIdentityRecorded ∧
  0 < f.applicantIdentity ∧
  f.respondentNameRecorded ∧
  f.respondentIdentityRecorded ∧
  0 < f.respondentIdentity ∧
  0 < f.requesterIdentity ∧
  (match f.requesterCapacity with
   | .complainant => f.requesterIdentity = f.applicantIdentity
   | .personActingForComplainant => f.requesterIdentity ≠ f.applicantIdentity
   | .respondent => f.requesterIdentity = f.respondentIdentity
   | .clerk => True) ∧
  0 < f.personToBeServedIdentity ∧
  (match f.proposedMannerIdentity with
   | some manner => 0 < manner ∧ f.likelySuccessReasonsRecorded
   | none => f.courtDeterminedMannerRequested) ∧
  f.placeAndDateRecorded ∧
  f.requesterSignatureRecorded

structure Regulation32Form41EventLink where
  failedServiceEventIdentity : Nat
  form40Return : Regulation32Form40EventLink
  formApplicationNumber : Nat
  underlyingApplicationNumber : Nat
  intendedRecipientIdentity : Nat
  formPersonToBeServedIdentity : Nat
  form : Regulation32Form41

def Regulation32Form41EventLinkedCompliant
    (j : Regulation32Form41EventLink) : Prop :=
  Regulation32Form41Compliant j.form ∧
  Regulation32Form40EventLinkedCompliant j.form40Return ∧
  0 < j.failedServiceEventIdentity ∧
  j.form40Return.serviceEventIdentity = j.failedServiceEventIdentity ∧
  j.form40Return.intendedRecipientIdentity = j.intendedRecipientIdentity ∧
  j.formApplicationNumber = j.underlyingApplicationNumber ∧
  j.form.applicationNumber = j.underlyingApplicationNumber ∧
  0 < j.intendedRecipientIdentity ∧
  j.formPersonToBeServedIdentity = j.intendedRecipientIdentity ∧
  j.form.personToBeServedIdentity = j.intendedRecipientIdentity

inductive Regulation32AlternativeServiceOutcome where
  | refused
  | authorised
  deriving DecidableEq, Repr

structure Regulation32Form42 where
  applicationNumber : Nat
  courtDistrictRecorded : Prop
  courtPlaceRecorded : Prop
  applicantNameRecorded : Prop
  applicantIdentityRecorded : Prop
  applicantIdentity : Nat
  respondentNameRecorded : Prop
  respondentIdentityRecorded : Prop
  respondentIdentity : Nat
  prescribedServiceCannotBeEffectedFinding : Prop
  necessityOrExpediencyFinding : Prop
  outcome : Regulation32AlternativeServiceOutcome
  authorisedMannerIdentity : Option Nat
  magistrateSignatureRecorded : Prop
  orderDateRecorded : Prop

def Regulation32Form42Compliant (f : Regulation32Form42) : Prop :=
  0 < f.applicationNumber ∧
  f.courtDistrictRecorded ∧
  f.courtPlaceRecorded ∧
  f.applicantNameRecorded ∧
  f.applicantIdentityRecorded ∧
  0 < f.applicantIdentity ∧
  f.respondentNameRecorded ∧
  f.respondentIdentityRecorded ∧
  0 < f.respondentIdentity ∧
  f.prescribedServiceCannotBeEffectedFinding ∧
  f.necessityOrExpediencyFinding ∧
  f.magistrateSignatureRecorded ∧
  f.orderDateRecorded ∧
  (match f.outcome, f.authorisedMannerIdentity with
   | .authorised, some manner => 0 < manner
   | .refused, none => True
   | _, _ => False)

structure Regulation32Form42OrderLink where
  originatingServiceEventIdentity : Nat
  originatingApplicationNumber : Nat
  requestApplicationNumber : Nat
  orderApplicationNumber : Nat
  intendedRecipientIdentity : Nat
  requestTargetIdentity : Nat
  orderRespondentIdentity : Nat
  request : Regulation32Form41
  requestEvent : Regulation32Form41EventLink
  order : Regulation32Form42

def Regulation32Form42OrderLinkedCompliant
    (j : Regulation32Form42OrderLink) : Prop :=
  Regulation32Form41Compliant j.request ∧
  Regulation32Form41EventLinkedCompliant j.requestEvent ∧
  j.requestEvent.form = j.request ∧
  Regulation32Form42Compliant j.order ∧
  0 < j.originatingServiceEventIdentity ∧
  j.requestEvent.failedServiceEventIdentity = j.originatingServiceEventIdentity ∧
  j.requestEvent.intendedRecipientIdentity = j.intendedRecipientIdentity ∧
  j.originatingApplicationNumber = j.requestApplicationNumber ∧
  j.originatingApplicationNumber = j.orderApplicationNumber ∧
  j.request.applicationNumber = j.requestApplicationNumber ∧
  j.order.applicationNumber = j.orderApplicationNumber ∧
  j.request.applicantIdentity = j.order.applicantIdentity ∧
  j.request.respondentIdentity = j.order.respondentIdentity ∧
  0 < j.intendedRecipientIdentity ∧
  j.requestTargetIdentity = j.intendedRecipientIdentity ∧
  j.orderRespondentIdentity = j.intendedRecipientIdentity ∧
  j.order.respondentIdentity = j.orderRespondentIdentity


/-! ## Regulation 32 — filing-channel and retained-evidence refinement

Regulation 32(10) names hand filing, email/fax and the online portal as
distinct channels. The earlier shared return predicate grouped these as
hand/electronic; this record preserves the statutory distinction and binds
filing proof to the event and recipient. The filing deadline uses
minute-resolution serials, with the originating service/attempt timestamp taken
from the identity-linked Form 40 event rather than independently supplied by the filing. -/

structure Regulation32ReturnFiling where
  channel : Regulation32FilingChannel
  serviceOrAttemptTimeMinutes : Nat
  filingTimeMinutes : Nat
  filedAsSoonAsPossible : Prop
  senderIdentity : Nat
  clerkRecipientIdentity : Nat
  destinationRecorded : Prop
  electronicDeliveryConfirmationObtained : Prop
  returnCompleted : Prop
  proofOfFilingKept : Prop
  filingProofArtifactIdentity : Option Nat
  deliveryReportKept : Prop
  deliveryReportArtifactIdentity : Option Nat
  returnKept : Prop
  retainedReturnArtifactIdentity : Option Nat

def Regulation32ReturnFilingCompliant (f : Regulation32ReturnFiling) : Prop :=
  f.serviceOrAttemptTimeMinutes ≤ f.filingTimeMinutes ∧
  f.filingTimeMinutes ≤ f.serviceOrAttemptTimeMinutes + 1440 ∧
  f.filedAsSoonAsPossible ∧
  0 < f.senderIdentity ∧
  0 < f.clerkRecipientIdentity ∧
  f.returnCompleted ∧
  f.returnKept ∧
  (match f.retainedReturnArtifactIdentity with
   | some artifact => 0 < artifact
   | none => False) ∧
  (match f.channel with
   | .handDelivery => True
   | .emailOrFacsimile =>
       f.destinationRecorded ∧
       f.electronicDeliveryConfirmationObtained ∧
       f.proofOfFilingKept ∧
       (match f.filingProofArtifactIdentity with
        | some artifact => 0 < artifact
        | none => False) ∧
       f.deliveryReportKept ∧
       (match f.deliveryReportArtifactIdentity with
        | some artifact => 0 < artifact
        | none => False)
   | .onlinePortal =>
       f.destinationRecorded ∧
       f.electronicDeliveryConfirmationObtained ∧
       f.proofOfFilingKept ∧
       (match f.filingProofArtifactIdentity with
        | some artifact => 0 < artifact
        | none => False) ∧
       f.deliveryReportKept ∧
       (match f.deliveryReportArtifactIdentity with
        | some artifact => 0 < artifact
        | none => False))

structure Regulation32ReturnFilingEventLink where
  serviceEventIdentity : Nat
  returnEventIdentity : Nat
  filingEventIdentity : Nat
  filingServiceEventIdentity : Nat
  filingReturnIdentity : Nat
  returnFilerIdentity : Nat
  clerkRecipientIdentity : Nat
  filingProofSourceEventIdentity : Nat
  deliveryReportSourceEventIdentity : Nat
  retainedReturnSourceEventIdentity : Nat
  returnRecord : Regulation32Form40EventLink
  filing : Regulation32ReturnFiling

def Regulation32ReturnFilingEventLinkedCompliant
    (j : Regulation32ReturnFilingEventLink) : Prop :=
  Regulation32ReturnFilingCompliant j.filing ∧
  0 < j.serviceEventIdentity ∧
  0 < j.returnEventIdentity ∧
  0 < j.filingEventIdentity ∧
  j.serviceEventIdentity = j.filingServiceEventIdentity ∧
  j.serviceEventIdentity = j.returnRecord.serviceEventIdentity ∧
  j.filing.serviceOrAttemptTimeMinutes =
    j.returnRecord.serviceOrAttemptTimeMinutes ∧
  j.returnEventIdentity = j.filingReturnIdentity ∧
  j.returnEventIdentity = j.returnRecord.returnEventIdentity ∧
  0 < j.returnFilerIdentity ∧
  j.returnFilerIdentity = j.returnRecord.returnFilerIdentity ∧
  j.returnFilerIdentity = j.filing.senderIdentity ∧
  0 < j.clerkRecipientIdentity ∧
  j.clerkRecipientIdentity = j.filing.clerkRecipientIdentity ∧
  j.retainedReturnSourceEventIdentity = j.returnEventIdentity ∧
  Regulation32Form40EventLinkedCompliant j.returnRecord ∧
  (match j.filing.channel with
   | .handDelivery => True
   | .emailOrFacsimile =>
       j.filingProofSourceEventIdentity = j.filingEventIdentity ∧
       j.deliveryReportSourceEventIdentity = j.serviceEventIdentity
   | .onlinePortal =>
       j.filingProofSourceEventIdentity = j.filingEventIdentity ∧
       j.deliveryReportSourceEventIdentity = j.serviceEventIdentity)


/-! ## Regulation 32(3)–(4) — police assistance and service-cost allocation

The authority predicate above captures the statutory conditions for requesting
police assistance and the general cost-bearing rule. These event-linked records
make the requesting server, police recipient and cost-bearing party explicit. -/

structure Regulation32PoliceAssistanceEvent where
  serviceEventIdentity : Nat
  serverIdentity : Nat
  form40Event : Regulation32Form40EventLink
  serverActor : Regulation32ServiceActor
  serverIsSapsMember : Prop
  resistanceEncounteredOrReasonablyAnticipated : Prop
  policeAssistanceRequested : Prop
  policeAssistanceRequestIdentity : Option Nat
  requestedPoliceMemberIdentity : Option Nat
  policeAssistanceRendered : Prop
  renderingPoliceMemberIdentity : Option Nat

def Regulation32PoliceAssistanceCompliant
    (a : Regulation32PoliceAssistanceEvent) : Prop :=
  Regulation32Form40EventLinkedCompliant a.form40Event ∧
  0 < a.serviceEventIdentity ∧
  a.serviceEventIdentity = a.form40Event.serviceEventIdentity ∧
  0 < a.serverIdentity ∧
  a.serverIdentity = a.form40Event.form.serverIdentity ∧
  (a.serverIsSapsMember ↔ a.serverActor = .sapsMember) ∧
  (a.policeAssistanceRequested →
    (IsRegulation32HandServiceActor a.serverActor ∧
     ¬ a.serverIsSapsMember ∧
     a.resistanceEncounteredOrReasonablyAnticipated ∧
     (match a.policeAssistanceRequestIdentity with
      | some request => 0 < request
      | none => False) ∧
     (match a.requestedPoliceMemberIdentity with
      | some member => 0 < member
      | none => False))) ∧
  (a.policeAssistanceRendered →
    (a.policeAssistanceRequested ∧
     a.policeAssistanceRequestIdentity.isSome = true ∧
     a.requestedPoliceMemberIdentity.isSome = true ∧
     a.renderingPoliceMemberIdentity = a.requestedPoliceMemberIdentity)) ∧
  (¬ a.policeAssistanceRendered →
    a.renderingPoliceMemberIdentity = none)

structure Regulation32ServiceCostAllocation where
  serviceEventIdentity : Nat
  partyRequiringServiceIdentity : Nat
  serviceCostIncurred : Prop
  costBearerIdentity : Option Nat
  serviceCostBorneByRequiringParty : Prop

def Regulation32ServiceCostAllocationCompliant
    (c : Regulation32ServiceCostAllocation) : Prop :=
  0 < c.serviceEventIdentity ∧
  0 < c.partyRequiringServiceIdentity ∧
  (c.serviceCostIncurred →
    (c.serviceCostBorneByRequiringParty ∧
     c.costBearerIdentity = some c.partyRequiringServiceIdentity)) ∧
  (¬ c.serviceCostIncurred → c.costBearerIdentity = none)


/-- Tie the Regulation 32(4) cost allocation to the same service
packet and identify the party requiring that service. The model does not
presume whether that party is complainant or respondent. -/
structure Regulation32ServiceCostEventLink where
  serviceEventIdentity : Nat
  documentIdentity : Nat
  intendedRecipientIdentity : Nat
  partyRequiringServiceIdentity : Nat
  allocation : Regulation32ServiceCostAllocation
  form40Event : Regulation32Form40EventLink

def Regulation32ServiceCostEventLinkedCompliant
    (j : Regulation32ServiceCostEventLink) : Prop :=
  Regulation32ServiceCostAllocationCompliant j.allocation ∧
  Regulation32Form40EventLinkedCompliant j.form40Event ∧
  0 < j.serviceEventIdentity ∧
  j.serviceEventIdentity = j.form40Event.serviceEventIdentity ∧
  j.allocation.serviceEventIdentity = j.serviceEventIdentity ∧
  0 < j.documentIdentity ∧
  j.documentIdentity = j.form40Event.documentIdentity ∧
  0 < j.intendedRecipientIdentity ∧
  j.intendedRecipientIdentity = j.form40Event.intendedRecipientIdentity ∧
  0 < j.partyRequiringServiceIdentity ∧
  j.allocation.partyRequiringServiceIdentity =
    j.partyRequiringServiceIdentity

/-! ## Regulation 32(13)–(14) — non-service re-routing and notice identity

The rerouting destination is the police station or sheriff serving the
respondent's new area; it is not an arbitrary delivery endpoint. -/

inductive Regulation32ServiceAreaDestination where
  | policeStation
  | sheriff
  deriving DecidableEq, Repr

/-- This record refines the existing workflow predicates with the clerk, return,
requesting party, amended document and destination-area identities. It keeps
the re-routing branch distinct from the immediate substituted-service notice
branch. -/

structure Regulation32NonServiceRoutingEvent where
  serviceEventIdentity : Nat
  returnEventIdentity : Nat
  form40Event : Regulation32Form40EventLink
  returnServiceEventIdentity : Nat
  clerkIdentity : Nat
  personRequiringServiceIdentity : Nat
  failedHandServiceActor : Regulation32ServiceActor
  handServiceRequired : Prop
  respondentCannotBeLocatedOrMovedToOtherServiceArea : Prop
  returnRecordsCannotLocateOrMoved : Prop
  returnReceivedByClerk : Prop
  clerkContactsPersonRequiringServiceForNewDetails : Prop
  newDetailsObtained : Prop
  newServiceAreaIdentity : Option Nat
  newServiceAreaDestination : Option Regulation32ServiceAreaDestination
  amendedDocumentIdentity : Option Nat
  clerkSignsNextToAmendment : Prop
  clerkSendsDocumentToCorrectArea : Prop
  personCannotBeServedByAnyPermittedMeans : Prop
  clerkImmediatelyNotifiesPersonRequiringService : Prop
  notificationOccursAfterReturnReceipt : Prop
  notificationRecipientIdentity : Nat

def Regulation32NonServiceRoutingCompliant
    (n : Regulation32NonServiceRoutingEvent) : Prop :=
  n.form40Event.form.nonServiceDeclared ∧
  n.form40Event.returnFiler = n.failedHandServiceActor ∧
  0 < n.serviceEventIdentity ∧
  n.serviceEventIdentity = n.form40Event.serviceEventIdentity ∧
  0 < n.returnEventIdentity ∧
  n.returnEventIdentity = n.form40Event.returnEventIdentity ∧
  n.returnServiceEventIdentity = n.serviceEventIdentity ∧
  0 < n.clerkIdentity ∧
  0 < n.personRequiringServiceIdentity ∧
  Regulation32Form40EventLinkedCompliant n.form40Event ∧
  (n.handServiceRequired ∧
    n.respondentCannotBeLocatedOrMovedToOtherServiceArea →
      ((n.failedHandServiceActor = .sapsMember ∨
        n.failedHandServiceActor = .sheriff) ∧
       n.returnRecordsCannotLocateOrMoved ∧
       n.returnReceivedByClerk ∧
       n.clerkContactsPersonRequiringServiceForNewDetails ∧
       (n.newDetailsObtained →
         ((match n.newServiceAreaIdentity with
           | some area => 0 < area
           | none => False) ∧
          n.newServiceAreaDestination.isSome = true ∧
          (match n.amendedDocumentIdentity with
           | some document => 0 < document
           | none => False) ∧
          n.clerkSignsNextToAmendment ∧
          n.clerkSendsDocumentToCorrectArea)))) ∧
  (n.personCannotBeServedByAnyPermittedMeans →
    (n.returnReceivedByClerk ∧
     n.clerkImmediatelyNotifiesPersonRequiringService ∧
     n.notificationOccursAfterReturnReceipt ∧
     n.notificationRecipientIdentity = n.personRequiringServiceIdentity))


/-! ## Regulation 32(15) — alternative-service request trigger

A Form 41 request is available after the clerk's Regulation 32(14) notice
that service by the permitted means has failed. The request remains distinct
from the court's Form 42 decision. -/

structure Regulation32AlternativeServiceRequestTrigger where
  routing : Regulation32NonServiceRoutingEvent
  requestEvent : Regulation32Form41EventLink

def Regulation32AlternativeServiceRequestTriggerCompliant
    (j : Regulation32AlternativeServiceRequestTrigger) : Prop :=
  Regulation32NonServiceRoutingCompliant j.routing ∧
  j.routing.personCannotBeServedByAnyPermittedMeans ∧
  Regulation32Form41EventLinkedCompliant j.requestEvent ∧
  j.requestEvent.form40Return = j.routing.form40Event ∧
  j.requestEvent.failedServiceEventIdentity = j.routing.serviceEventIdentity ∧
  j.requestEvent.intendedRecipientIdentity =
    j.routing.form40Event.intendedRecipientIdentity

/-! ## Regulation 32(15)–(16) — alternative-service court decision workflow

This join carries the Form 41 request, triggered by the Regulation 32(14)
non-service branch, through to the corresponding Form 42 court decision.
It preserves both authorised and refused outcomes; it does not replace the
court's discretion or merits assessment. -/

structure Regulation32AlternativeServiceDecisionWorkflow where
  requestTrigger : Regulation32AlternativeServiceRequestTrigger
  courtDecision : Regulation32Form42OrderLink

def Regulation32AlternativeServiceDecisionWorkflowCompliant
    (w : Regulation32AlternativeServiceDecisionWorkflow) : Prop :=
  Regulation32AlternativeServiceRequestTriggerCompliant w.requestTrigger ∧
  Regulation32Form42OrderLinkedCompliant w.courtDecision ∧
  w.courtDecision.requestEvent = w.requestTrigger.requestEvent ∧
  w.courtDecision.originatingServiceEventIdentity =
    w.requestTrigger.routing.serviceEventIdentity ∧
  w.courtDecision.intendedRecipientIdentity =
    w.requestTrigger.routing.form40Event.intendedRecipientIdentity

/-! ## Regulation 32(17) — amended-document capture and system-record join

Regulation 32(17)(b) applies to every amended document: capture the amendment,
update ICMS and update the relevant integrated-repository information.
Subregulation (17)(a) adds the specific repository-capture requirement where
the amended document is listed in regulation 9(1). -/

structure Regulation32AmendedDocumentEvent where
  serviceEventIdentity : Nat
  amendedDocumentIdentity : Nat
  amendedDocumentExists : Prop
  amendedDocumentListedInRegulation9 : Prop
  amendedDocumentCaptured : Prop
  icmsInformationUpdated : Prop
  repositoryInformationUpdated : Prop
  listedDocumentCapturedInIntegratedRepository : Prop

def Regulation32AmendedDocumentEventCompliant
    (a : Regulation32AmendedDocumentEvent) : Prop :=
  (a.amendedDocumentExists →
    (0 < a.serviceEventIdentity ∧
     0 < a.amendedDocumentIdentity ∧
     a.amendedDocumentCaptured ∧
     a.icmsInformationUpdated ∧
     a.repositoryInformationUpdated)) ∧
  (a.amendedDocumentExists ∧ a.amendedDocumentListedInRegulation9 →
    a.listedDocumentCapturedInIntegratedRepository)


/-! ## Regulation 32(5)–(6), (11) and (18) — electronic service event

This event-level record binds the statutory electronic-service conditions to
the exact sender, document, intended recipient, destination and retained proof.
It supplements, rather than replaces, the shared electronic-proof predicate
and the Form 40 return. -/

inductive Regulation32ElectronicMedium where
  | facsimile
  | email
  | otherElectronicMedium
  deriving DecidableEq, Repr

structure Regulation32ElectronicServiceEvent where
  serviceEventIdentity : Nat
  senderIdentity : Nat
  documentIdentity : Nat
  intendedRecipientIdentity : Nat
  destinationIdentity : Nat
  medium : Regulation32ElectronicMedium
  transmissionPermittedSubjectToSection13_1b : Prop
  documentTransmitted : Prop
  receivedOrPrintedDocumentHasForceOfOriginal : Prop
  deliveryEvidenceIdentity : Option Nat
  deliveryEvidenceServiceEventIdentity : Nat
  deliveryEvidenceDocumentIdentity : Nat
  deliveryEvidenceDestinationIdentity : Nat
  deliveryEvidenceRecipientIdentity : Nat
  returnOfServiceIdentity : Option Nat
  returnServiceEventIdentity : Nat
  proofAttachedToReturn : Prop
  proofAttachedToReturnIdentity : Option Nat
  electronicallyServedDocumentRegardedAsOriginalWithoutCertification : Prop

def Regulation32ElectronicServiceEventCompliant
    (e : Regulation32ElectronicServiceEvent) : Prop :=
  0 < e.serviceEventIdentity ∧
  0 < e.senderIdentity ∧
  0 < e.documentIdentity ∧
  0 < e.intendedRecipientIdentity ∧
  0 < e.destinationIdentity ∧
  e.transmissionPermittedSubjectToSection13_1b ∧
  e.documentTransmitted ∧
  e.receivedOrPrintedDocumentHasForceOfOriginal ∧
  e.deliveryEvidenceIdentity.isSome = true ∧
  e.deliveryEvidenceServiceEventIdentity = e.serviceEventIdentity ∧
  e.deliveryEvidenceDocumentIdentity = e.documentIdentity ∧
  e.deliveryEvidenceDestinationIdentity = e.destinationIdentity ∧
  e.deliveryEvidenceRecipientIdentity = e.intendedRecipientIdentity ∧
  e.returnOfServiceIdentity.isSome = true ∧
  e.returnServiceEventIdentity = e.serviceEventIdentity ∧
  e.proofAttachedToReturn ∧
  e.proofAttachedToReturnIdentity = e.returnOfServiceIdentity ∧
  e.electronicallyServedDocumentRegardedAsOriginalWithoutCertification


/-- Join the electronic transmission proof to the actual Form 40
electronic return. This prevents a delivery report or return from a parallel
document, recipient, sender or service event being reused. -/
structure Regulation32ElectronicServiceReturnJoin where
  electronicService : Regulation32ElectronicServiceEvent
  form40Return : Regulation32Form40EventLink

def Regulation32ElectronicServiceReturnJoinCompliant
    (j : Regulation32ElectronicServiceReturnJoin) : Prop :=
  Regulation32ElectronicServiceEventCompliant j.electronicService ∧
  Regulation32Form40EventLinkedCompliant j.form40Return ∧
  j.form40Return.form.electronicSendingDeclared ∧
  j.electronicService.serviceEventIdentity =
    j.form40Return.serviceEventIdentity ∧
  j.electronicService.senderIdentity =
    j.form40Return.form.serverIdentity ∧
  j.electronicService.documentIdentity =
    j.form40Return.documentIdentity ∧
  j.electronicService.intendedRecipientIdentity =
    j.form40Return.intendedRecipientIdentity ∧
  j.electronicService.returnOfServiceIdentity =
    some j.form40Return.returnEventIdentity ∧
  j.electronicService.returnServiceEventIdentity =
    j.form40Return.serviceEventIdentity ∧
  j.form40Return.form.transmissionVerificationAttached




/-! Regulation 32(13)(c) × 32(17): the amended routing document is the
same document captured and updated in the case systems. -/

structure Regulation32NonServiceAmendmentCaptureJoin where
  routing : Regulation32NonServiceRoutingEvent
  amendmentCapture : Regulation32AmendedDocumentEvent

def Regulation32NonServiceAmendmentCaptureJoinCompliant
    (j : Regulation32NonServiceAmendmentCaptureJoin) : Prop :=
  Regulation32NonServiceRoutingCompliant j.routing ∧
  Regulation32AmendedDocumentEventCompliant j.amendmentCapture ∧
  j.routing.serviceEventIdentity = j.amendmentCapture.serviceEventIdentity ∧
  j.routing.amendedDocumentIdentity = some j.amendmentCapture.amendedDocumentIdentity


end DomesticViolenceAct
