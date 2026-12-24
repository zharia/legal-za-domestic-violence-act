import DomesticViolence.WholeAct

/-!
# Domestic Violence Regulations, 2022 and 2025 amendment

Delegated instruments are included because section 1 of the Act defines
"this Act" to include the regulations. This module models the 37 regulations,
their forms, and the 7 March 2025 amendment to regulation 7 and Form 6.
The register is anchored to Government Gazette 48428 (14 April 2023) and
Government Gazette 52228 (7 March 2025).
-/

namespace DomesticViolenceAct

structure RegulationEntry where
  number : Nat
  title : String
  enablingSection : String
  operationalSubject : String
  deriving Repr

def regulationRegister : List RegulationEntry :=
  [ ⟨1,"Definitions and interpretation","s 19","Electronic service, ICMS, material interest, official languages, older-person age thresholds, online portal, social media, electronic documents and oaths"⟩,
    ⟨2,"Notice containing information","s 2(b)","Prescribed notice substantially corresponding with Form 1"⟩,
    ⟨3,"Explanation of notice","s 2(c)","SAPS explanation, handover, reading, rights clarification, referrals and online application information"⟩,
    ⟨4,"Submission of report and risk assessment by functionary","s 2A(2)(a)","Functionary report form and hand/electronic submission"⟩,
    ⟨5,"Reporting of knowledge, belief or suspicion","s 2B(2)(a)","Adult report affidavit and hand/electronic submission"⟩,
    ⟨6,"List of particulars and notice","s 3(3)(b)","Shelter/public-health list and peace-officer notice"⟩,
    ⟨7,"Manner of applying for protection order","s 4","Application form, supporting information, personal-information separation and Form 6A"⟩,
    ⟨8,"Clerk information to unrepresented applicant","s 4(2)","Information and assistance by clerk of court"⟩,
    ⟨9,"Repository capture","ss 4(7), 5(3)-(8), 6(6)","Applications, affidavits, orders, warrants, service returns and prescribed records"⟩,
    ⟨10,"Safety monitoring notice","s 4A","Application, notice, monitoring and prescribed service/capture"⟩,
    ⟨11,"Interim protection order and service","s 5(2)-(3)","Prescribed interim order and service package"⟩,
    ⟨12,"Notice to show cause and service","s 5(4)-(5)","Notice, application and supporting affidavit service"⟩,
    ⟨13,"Service of interim order and warrant on complainant","s 5(7)-(8)","Complainant copy, warrant, service return and police-station forwarding"⟩,
    ⟨14,"Subpoena of witness or production","s 5A","Subpoena form and prescribed manner"⟩,
    ⟨15,"Provider direction and service","s 5B(1)-(2)","Direction to ECSP and prescribed service"⟩,
    ⟨16,"Provider furnishing information","s 5B(1),(3)","Provider affidavit and information particulars"⟩,
    ⟨17,"Provider extension or cancellation","s 5B(3)","Application and affidavit for extension or cancellation"⟩,
    ⟨18,"Additional provider evidence","s 5B(4),(6)","Court request and provider affidavit"⟩,
    ⟨19,"Provider outcome notice","s 5B(4)(d)","Notification of outcome to provider"⟩,
    ⟨20,"Removal or disabling access","s 5B(6)","Removal order, provider affidavit and variation order"⟩,
    ⟨21,"Provider list and changes","s 5B(8)","Provider particulars, updates and availability to courts"⟩,
    ⟨22,"Refund of provider tariff","s 5B(10)","Refund where State-paid costs are recoverable"⟩,
    ⟨23,"Final protection order","s 6","Prescribed final-order forms for interim and no-interim routes"⟩,
    ⟨24,"Extended hearing date","s 6(2A)-(2B)","Notification of extended or new return date"⟩,
    ⟨25,"Warrant of arrest","s 8(1)","Prescribed warrant form"⟩,
    ⟨26,"Second or further warrant","s 8(3)","Affidavit for replacement warrant"⟩,
    ⟨27,"Affidavit regarding contravention","s 8(4)","Complainant affidavit alleging breach"⟩,
    ⟨28,"Notice to respondent to appear","s 8(4)(c)","Notice-to-appear form and service"⟩,
    ⟨29,"Final order firearm notification","s 9(4)","Station commander and National Commissioner notification"⟩,
    ⟨30,"Variation or setting aside","s 10","Application for variation or discharge"⟩,
    ⟨31,"Notice of variation or setting aside","s 10(3)","Notice to parties after variation or discharge"⟩,
    ⟨32,"Service and filing","ss 5B, 13, 15","Service fees, filing and prescribed alternative service routes"⟩,
    ⟨33,"Appeals and reviews","s 16","Appeal/review notices, court outcomes and repository capture"⟩,
    ⟨34,"Financial assistance","ss 13(2), 19(1)(b)","State payment of service costs for parties without means and witness assistance"⟩,
    ⟨35,"Granting of legal aid","s 19(1)(c)","Application of legal-aid regulations to specified parties"⟩,
    ⟨36,"Repeal and transitional provisions","s 21","Repeal of 1999 regulations and saving of prior acts"⟩,
    ⟨37,"Short title and commencement","s 19","Domestic Violence Regulations, 2022; commencement on Gazette publication"⟩ ]

theorem regulation_register_count : regulationRegister.length = 37 := by decide

structure PrescribedForm where
  label : String
  subject : String
  deriving Repr

def prescribedForms : List PrescribedForm :=
  [ ⟨"Form 1","Notice handed and explained to complainant by police official"⟩,
    ⟨"Form 2","Functionary report and risk assessment"⟩,
    ⟨"Form 3","Adult affidavit reporting knowledge, belief or suspicion"⟩,
    ⟨"Form 4","Accessible shelters and public health establishments list"⟩,
    ⟨"Form 5","Notice handed and explained by peace officer"⟩,
    ⟨"Form 6","Application for protection order"⟩,
    ⟨"Form 6A","Personal information for office use and not for service on respondent"⟩,
    ⟨"Form 7","Consent for another person to apply on behalf of complainant"⟩,
    ⟨"Form 8","Information notice to unrepresented complainant"⟩,
    ⟨"Form 9","Application for domestic violence safety monitoring notice"⟩,
    ⟨"Form 10","Domestic violence safety monitoring notice/order"⟩,
    ⟨"Form 11","SAPS report to court"⟩,
    ⟨"Form 12","Interim protection order"⟩,
    ⟨"Form 13","Notice to respondent to show cause"⟩,
    ⟨"Form 14","Subpoena for witness"⟩,
    ⟨"Form 15","Subpoena for book, document or object"⟩,
    ⟨"Form 16","ECSP direction to furnish information"⟩,
    ⟨"Form 17","Order regarding ECSP costs"⟩,
    ⟨"Form 18","ECSP affidavit furnishing information"⟩,
    ⟨"Form 19","ECSP extension or cancellation application"⟩,
    ⟨"Form 20","Court request for additional evidence on extension"⟩,
    ⟨"Form 21","ECSP affidavit furnishing additional extension evidence"⟩,
    ⟨"Form 22","Notice to ECSP of application outcome"⟩,
    ⟨"Form 23","Order to remove or disable access to electronic communication"⟩,
    ⟨"Form 24","ECSP application to set aside or amend removal order"⟩,
    ⟨"Form 25","Court request for additional evidence on removal-order challenge"⟩,
    ⟨"Form 26","ECSP affidavit furnishing additional evidence on removal-order challenge"⟩,
    ⟨"Form 27","Order setting aside or amending removal order"⟩,
    ⟨"Form 28","Order for refund of ECSP costs paid by State"⟩,
    ⟨"Form 29","Final protection order after interim order"⟩,
    ⟨"Form 30","Final protection order where no interim order issued"⟩,
    ⟨"Form 31","Order extending or discharging interim protection order"⟩,
    ⟨"Form 32","Notification of next hearing date"⟩,
    ⟨"Form 33","Warrant of arrest"⟩,
    ⟨"Form 34","Affidavit for second or further warrant"⟩,
    ⟨"Form 35","Affidavit regarding contravention of protection order"⟩,
    ⟨"Form 36","Notice to appear before court"⟩,
    ⟨"Form 37","Information to station commander and National Commissioner"⟩,
    ⟨"Form 38","Application for variation or setting aside"⟩,
    ⟨"Form 39","Notice of variation or setting aside"⟩,
    ⟨"Form 40","Return of service"⟩,
    ⟨"Form 41","Request for authorisation of alternative service"⟩,
    ⟨"Form 42","Court order authorising alternative service"⟩ ]

theorem prescribed_forms_count : prescribedForms.length = 43 := by decide


/-- Current Department of Justice index classification (checked 19 December
2026). These are availability/issuer classes, not field schemas or statutory
validity predicates. Form 6A is a separate office-use-only sheet attached to
the Form 6 application; it is not a public-facing application form. -/
inductive FormPublicationClass
  | publicFacing
  | courtOfficialIssued
  | officeUseOnlyAttachment
  deriving DecidableEq, Repr

def publicFacingFormLabels : List String :=
  ["Form 1","Form 2","Form 3","Form 4","Form 5","Form 6","Form 7",
   "Form 8","Form 9","Form 11","Form 18","Form 19","Form 21",
   "Form 24","Form 26","Form 34","Form 35","Form 38","Form 41"]

def courtOfficialFormLabels : List String :=
  ["Form 10","Form 12","Form 13","Form 14","Form 15","Form 16",
   "Form 17","Form 20","Form 22","Form 23","Form 25","Form 27",
   "Form 28","Form 29","Form 30","Form 31","Form 32","Form 33",
   "Form 36","Form 37","Form 39","Form 40","Form 42"]

def officeUseOnlyFormLabels : List String := ["Form 6A"]

def formPublicationClass (label : String) : Option FormPublicationClass :=
  if label ∈ publicFacingFormLabels then some .publicFacing
  else if label ∈ courtOfficialFormLabels then some .courtOfficialIssued
  else if label ∈ officeUseOnlyFormLabels then some .officeUseOnlyAttachment
  else none

theorem public_facing_form_index_count :
    publicFacingFormLabels.length = 19 := by decide

theorem court_official_form_index_count :
    courtOfficialFormLabels.length = 23 := by decide

theorem form6a_is_office_use_only_attachment :
    formPublicationClass "Form 6A" = some .officeUseOnlyAttachment := by decide

theorem every_prescribed_form_has_an_index_class :
    prescribedForms.all (fun f => (formPublicationClass f.label).isSome) = true := by
  decide

/-- Regulation 1(2) document-origin classes identified in the current
regulations. Their treatment as originals is an enumerated legal rule, not
a free-standing Boolean assertion. The source instrument must remain versioned. -/
inductive ElectronicDocumentOrigin
  | scannedFromOriginal | createdElectronically | uploadedToRepository
  | downloadedFromRepository | uploadedToPortal | downloadedFromPortal
  deriving DecidableEq, Repr

inductive IsOriginalUnderRegulation1 : ElectronicDocumentOrigin → Prop
  | scanned : IsOriginalUnderRegulation1 .scannedFromOriginal
  | created : IsOriginalUnderRegulation1 .createdElectronically
  | repositoryUpload : IsOriginalUnderRegulation1 .uploadedToRepository
  | repositoryDownload : IsOriginalUnderRegulation1 .downloadedFromRepository
  | portalUpload : IsOriginalUnderRegulation1 .uploadedToPortal
  | portalDownload : IsOriginalUnderRegulation1 .downloadedFromPortal

theorem every_listed_regulation1_origin_is_original
    (origin : ElectronicDocumentOrigin) :
    IsOriginalUnderRegulation1 origin := by
  cases origin with
  | scannedFromOriginal => exact .scanned
  | createdElectronically => exact .created
  | uploadedToRepository => exact .repositoryUpload
  | downloadedFromRepository => exact .repositoryDownload
  | uploadedToPortal => exact .portalUpload
  | downloadedFromPortal => exact .portalDownload

/-- R.7372 (GG 54519, 17 April 2026): the regulation's definition of
"sign" includes a mark intended as a signature and an advanced electronic
signature under the ECT Act. This classifies the legal form of a signature;
it does not prove identity, authority, integrity or authenticity. -/
inductive RegulatorySignatureKind
  | initialOrNameIntendedAsSignature
  | advancedElectronicSignatureUnderECTA
  deriving DecidableEq, Repr

structure RegulatorySignature where
  kind : RegulatorySignatureKind
  affixedOrAppended : Prop
  intendedAsSignature : Bool
  advancedSignatureMeetsECTADefinition : Prop

def QualifiesAsSignUnderRegulation1 (s : RegulatorySignature) : Prop :=
  s.affixedOrAppended ∧
    (match s.kind with
     | .initialOrNameIntendedAsSignature => s.intendedAsSignature = true
     | .advancedElectronicSignatureUnderECTA =>
         s.advancedSignatureMeetsECTADefinition)

theorem ordinary_mark_requires_signature_intention
    (s : RegulatorySignature)
    (h : QualifiesAsSignUnderRegulation1 s)
    (hk : s.kind = .initialOrNameIntendedAsSignature) :
    s.intendedAsSignature = true := by
  simp [QualifiesAsSignUnderRegulation1, hk] at h
  exact h.2

theorem advanced_signature_requires_ecta_definition
    (s : RegulatorySignature)
    (h : QualifiesAsSignUnderRegulation1 s)
    (hk : s.kind = .advancedElectronicSignatureUnderECTA) :
    s.advancedSignatureMeetsECTADefinition := by
  simp [QualifiesAsSignUnderRegulation1, hk] at h
  exact h.2

/-- A mark that is not intended to function as a signature does not qualify
under the initial/name limb, even if it visually resembles a signature. -/
theorem ordinary_mark_without_intention_is_not_a_sign
    (s : RegulatorySignature)
    (hk : s.kind = .initialOrNameIntendedAsSignature)
    (hf : s.intendedAsSignature = false) :
    ¬ QualifiesAsSignUnderRegulation1 s := by
  intro h
  have intended := ordinary_mark_requires_signature_intention s h hk
  rw [hf] at intended
  contradiction

/-- Regulation 1(3): electronic oath/affirmation is administered only after
the document has been signed, using audio-visual communication. -/
structure ElectronicOathSequence where
  documentSignedFirst : Prop
  audioVisualCommunication : Prop
  clerkAdministersOathOrAffirmation : Prop

def ElectronicOathCompliant (s : ElectronicOathSequence) : Prop :=
  s.documentSignedFirst ∧ s.audioVisualCommunication ∧
  s.clerkAdministersOathOrAffirmation

/-- Regulation 1 age thresholds for "older person". The Act imports this
concept from the Older Persons Act; the regulation supplies the age test. -/
inductive RegulatorySex | male | female
  deriving DecidableEq, Repr

def IsOlderPersonUnderRegulations (sex : RegulatorySex) (age : Nat) : Prop :=
  match sex with
  | .male => 65 ≤ age
  | .female => 60 ≤ age

/-- Regulation 1: electronic service channels are explicitly enumerated. -/
inductive ElectronicServiceChannel
  | facsimile | email | sms | mms | socialMedia
  | otherElectronicMedium
  deriving DecidableEq, Repr


/-! Regulation 1(1) defined terms. The Gazette's “including” language is
kept open where it is non-exhaustive; the official-language list is closed
because the regulation enumerates all eleven languages. -/

/-- Regulation 1(1): ICMS is the integrated case management system. -/
inductive RegulationDefinedSystem
  | integratedCaseManagementSystem
  deriving DecidableEq, Repr

def RegulationICMS : RegulationDefinedSystem :=
  .integratedCaseManagementSystem

/-- Regulation 1(1): the defined Act is Act 116 of 1998. -/
inductive RegulationDefinedAct
  | domesticViolenceAct116Of1998
  deriving DecidableEq, Repr

def RegulationTheAct : RegulationDefinedAct :=
  .domesticViolenceAct116Of1998


/-- Regulation 1(1) imports meanings assigned by the Act unless context
otherwise indicates. This models the default rule without suppressing
context-sensitive interpretation. -/
structure Regulation1ActDefinedTermUseFacts where
  actMeaningAssigned : Prop
  contextOtherwiseIndicates : Prop
  actMeaningApplied : Prop

def Regulation1ActDefinedTermUseCompliant
    (f : Regulation1ActDefinedTermUseFacts) : Prop :=
  ¬ f.actMeaningAssigned ∨ f.contextOtherwiseIndicates ∨ f.actMeaningApplied

theorem regulation1_act_meaning_applies_without_context_override
    (f : Regulation1ActDefinedTermUseFacts)
    (hAssigned : f.actMeaningAssigned)
    (h : Regulation1ActDefinedTermUseCompliant f)
    (hNoOverride : ¬ f.contextOtherwiseIndicates) :
    f.actMeaningApplied := by
  rcases h with hUnassigned | hOverride | hMeaning
  · exact False.elim (hUnassigned hAssigned)
  · exact False.elim (hNoOverride hOverride)
  · exact hMeaning

/-- Regulation 1(1): the prescribed official-language list. -/
inductive RegulationOfficialLanguage
  | sepedi | sesotho | setswana | siSwati | tshivenda | xitsonga
  | afrikaans | english | isiNdebele | isiXhosa | isiZulu
  deriving DecidableEq, Repr

def regulationOfficialLanguages : List RegulationOfficialLanguage :=
  [ .sepedi, .sesotho, .setswana, .siSwati, .tshivenda, .xitsonga,
    .afrikaans, .english, .isiNdebele, .isiXhosa, .isiZulu ]

theorem regulation_official_language_count :
    regulationOfficialLanguages.length = 11 := by decide

theorem every_regulation_official_language_is_listed
    (language : RegulationOfficialLanguage) :
    language ∈ regulationOfficialLanguages := by
  cases language <;> simp [regulationOfficialLanguages]

/-- Regulation 1(1): material interest includes an interest in any of the
six listed dimensions of a person's wellbeing. The “includes” wording is
not treated as a closed statutory definition. -/
inductive RegulationMaterialInterestDimension
  | economic | financial | physical | psychological | medical | emotional
  | other
  deriving DecidableEq, Repr

structure RegulationMaterialInterest where
  dimension : RegulationMaterialInterestDimension
  interestInWellbeing : Prop

def IsMaterialInterestUnderRegulation1
    (interest : RegulationMaterialInterest) : Prop :=
  interest.interestInWellbeing

/-- Regulation 1(1): online portal requires a web-based platform specially
designed as an entryway for a complainant or any other person to apply for
a DVA protection order and access related information and documents. -/
structure RegulationOnlinePortalFacts where
  webBasedPlatform : Prop
  speciallyDesignedForDVAAccess : Prop
  complainantOrAnyPersonCanEnter : Prop
  applicationForProtectionOrderAccessible : Prop
  relatedInformationAccessible : Prop
  relatedDocumentsAccessible : Prop

def RegulationOnlinePortalCompliant
    (portal : RegulationOnlinePortalFacts) : Prop :=
  portal.webBasedPlatform ∧ portal.speciallyDesignedForDVAAccess ∧
    portal.complainantOrAnyPersonCanEnter ∧
    portal.applicationForProtectionOrderAccessible ∧
    portal.relatedInformationAccessible ∧
    portal.relatedDocumentsAccessible

/-- Regulation 1(1): social media is an open class of internet-based
technology/tools/forms through which users create online communities to
share information, ideas, personal messages or other content. -/
structure RegulationSocialMediaFacts where
  internetBased : Prop
  onlineTechnologyToolOrForm : Prop
  usersCreateOnlineCommunities : Prop
  supportsSharingInformationIdeasMessagesOrOtherContent : Prop

def RegulationSocialMediaCompliant
    (platform : RegulationSocialMediaFacts) : Prop :=
  platform.internetBased ∧ platform.onlineTechnologyToolOrForm ∧
    platform.usersCreateOnlineCommunities ∧
    platform.supportsSharingInformationIdeasMessagesOrOtherContent

/-- The 2025 amendment separates sensitive applicant identity particulars
from the application served on the respondent. -/
structure Form6InformationHandling where
  personalParticularsRecordedOnForm6A : Prop
  form6AKeptForOfficeUse : Prop
  form6AServedOnRespondent : Prop

def Form6HandlingCompliant (f : Form6InformationHandling) : Prop :=
  f.personalParticularsRecordedOnForm6A ∧ f.form6AKeptForOfficeUse ∧
  ¬ f.form6AServedOnRespondent

theorem form6a_must_not_be_served
    (f : Form6InformationHandling) (h : Form6HandlingCompliant f) :
    ¬ f.form6AServedOnRespondent := h.2.2

theorem electronic_oath_requires_prior_signature
    (s : ElectronicOathSequence) (h : ElectronicOathCompliant s) :
    s.documentSignedFirst := h.1

/-- Versioned metadata for the 2025 form amendment; legal compliance is
proved against actual handling facts above, not by setting metadata fields
to True. -/
structure RegulationAmendment where
  noticeNumber : String
  gazetteNumber : String
  publicationDate : String
  effectiveDate : String
  affectedRegulation : Nat
  replacedForm : String
  addedForm : String
  deriving Repr

def amendment2025 : RegulationAmendment :=
  ⟨"R.5966","52228","7 March 2025","7 March 2025",7,"Form 6 Part 1","Form 6A"⟩

theorem r5966_amends_regulation7_and_form6 :
    amendment2025.noticeNumber = "R.5966" ∧
    amendment2025.affectedRegulation = 7 ∧
    amendment2025.replacedForm = "Form 6 Part 1" ∧
    amendment2025.addedForm = "Form 6A" ∧
    amendment2025.effectiveDate = "7 March 2025" := by decide

/-- R.7372 of 2026, GG 54519, inserts the definition of "sign" in
regulation 1(1). -/
def amendment2026Notice : String := "R.7372"
def amendment2026Gazette : String := "54519"
def amendment2026Date : String := "17 April 2026"

/-- Field inventory transcribed from the current official Form 6A (J480),
available from the Department of Justice forms page. This is a schema
inventory, not a claim that every field is a mandatory legal precondition. -/
inductive Form6AField
  | complainantSurname
  | complainantFullNames
  | complainantIdentityNumberOrDateOfBirth
  | complainantGender
  | complainantRace
  | complainantDisabilityType
  | complainantMaritalStatus
  | complainantHomeOrTemporaryAddress
  | complainantHomeContactTelephone
  | complainantCellNumberForProgressMessages
  | complainantEmail
  | complainantAudioVisualHearingPreference
  | complainantAudioVisualLinkContact
  | complainantOtherSocialMediaContact
  | complainantWorkAddress
  | complainantWorkTelephone
  | complainantRelationshipToRespondent
  | complainantOccupation
  | representativeSurname
  | representativeFullNames
  | representativeIdentityNumberOrDateOfBirth
  | representativeGender
  | representativeRace
  | representativeDisabilityType
  | representativeMaritalStatus
  | representativeEmail
  | representativeWorkAddress
  | representativeWorkTelephone
  | representativeOccupation
  | representativeReasonsForApplyingOnBehalf
  | writtenConsentObtained
  | writtenConsentAttached
  | consentExceptionChildCannotBringApplication
  | consentExceptionPersonWithMentalDisability
  | consentExceptionUnconscious
  | consentExceptionUnableToProvideConsentReason
  | affectedPersonNameAgeAndRelationship
  | mannerAffectedPersonsAreAffected
  | affectedPersonDisabilityDetails
  | witnessNameAndContactDetails
  | complainantOrRepresentativeSignature
  | dateOfSignature
  | deponentUnderstandsDeclarationAnswer
  | deponentObjectionToOathAnswer
  | deponentOathBindingOnConscienceAnswer
  | oathOrAffirmationPlace
  | oathOrAffirmationDate
  | deponentSignatureThumbprintOrMarkWitnessed
  | commissionerSignature
  | commissionerFullNames
  | commissionerDesignation
  | commissionerAreaForWhichAppointed
  | commissionerWorkAddress
  deriving DecidableEq, Repr

inductive Form6AFieldGroup
  | complainantParticulars
  | representativeParticulars
  | consentAndCapacityDeclaration
  | affectedPersons
  | witnesses
  | executionAndCommissioning
  deriving DecidableEq, Repr

inductive Form6AFieldMultiplicity
  | single
  | fixedRowsTwo
  | fixedRowsFour
  deriving DecidableEq, Repr

def Form6AField.group : Form6AField → Form6AFieldGroup
  | .complainantSurname | .complainantFullNames |
    .complainantIdentityNumberOrDateOfBirth | .complainantGender |
    .complainantRace | .complainantDisabilityType | .complainantMaritalStatus |
    .complainantHomeOrTemporaryAddress | .complainantHomeContactTelephone |
    .complainantCellNumberForProgressMessages | .complainantEmail |
    .complainantAudioVisualHearingPreference | .complainantAudioVisualLinkContact |
    .complainantOtherSocialMediaContact | .complainantWorkAddress |
    .complainantWorkTelephone | .complainantRelationshipToRespondent |
    .complainantOccupation => .complainantParticulars
  | .representativeSurname | .representativeFullNames |
    .representativeIdentityNumberOrDateOfBirth | .representativeGender |
    .representativeRace | .representativeDisabilityType |
    .representativeMaritalStatus | .representativeEmail |
    .representativeWorkAddress | .representativeWorkTelephone |
    .representativeOccupation | .representativeReasonsForApplyingOnBehalf =>
      .representativeParticulars
  | .writtenConsentObtained | .writtenConsentAttached |
    .consentExceptionChildCannotBringApplication |
    .consentExceptionPersonWithMentalDisability |
    .consentExceptionUnconscious |
    .consentExceptionUnableToProvideConsentReason =>
      .consentAndCapacityDeclaration
  | .affectedPersonNameAgeAndRelationship | .mannerAffectedPersonsAreAffected |
    .affectedPersonDisabilityDetails => .affectedPersons
  | .witnessNameAndContactDetails => .witnesses
  | .complainantOrRepresentativeSignature | .dateOfSignature |
    .deponentUnderstandsDeclarationAnswer | .deponentObjectionToOathAnswer |
    .deponentOathBindingOnConscienceAnswer | .oathOrAffirmationPlace |
    .oathOrAffirmationDate | .deponentSignatureThumbprintOrMarkWitnessed |
    .commissionerSignature | .commissionerFullNames | .commissionerDesignation |
    .commissionerAreaForWhichAppointed | .commissionerWorkAddress =>
      .executionAndCommissioning


inductive Form6AFieldApplicability
  | alwaysDisplayed
  | representativeApplication
  | writtenConsentObtained
  | consentExceptionApplies
  | affectedPersonsPresent
  | witnessesAvailable
  deriving DecidableEq, Repr

def Form6AField.applicability : Form6AField → Form6AFieldApplicability
  | .complainantSurname | .complainantFullNames |
    .complainantIdentityNumberOrDateOfBirth | .complainantGender |
    .complainantRace | .complainantDisabilityType | .complainantMaritalStatus |
    .complainantHomeOrTemporaryAddress | .complainantHomeContactTelephone |
    .complainantCellNumberForProgressMessages | .complainantEmail |
    .complainantAudioVisualHearingPreference | .complainantAudioVisualLinkContact |
    .complainantOtherSocialMediaContact | .complainantWorkAddress |
    .complainantWorkTelephone | .complainantRelationshipToRespondent |
    .complainantOccupation => .alwaysDisplayed
  | .representativeSurname | .representativeFullNames |
    .representativeIdentityNumberOrDateOfBirth | .representativeGender |
    .representativeRace | .representativeDisabilityType |
    .representativeMaritalStatus | .representativeEmail |
    .representativeWorkAddress | .representativeWorkTelephone |
    .representativeOccupation | .representativeReasonsForApplyingOnBehalf |
    .writtenConsentObtained => .representativeApplication
  | .writtenConsentAttached => .writtenConsentObtained
  | .consentExceptionChildCannotBringApplication |
    .consentExceptionPersonWithMentalDisability |
    .consentExceptionUnconscious |
    .consentExceptionUnableToProvideConsentReason => .consentExceptionApplies
  | .affectedPersonNameAgeAndRelationship |
    .mannerAffectedPersonsAreAffected |
    .affectedPersonDisabilityDetails => .affectedPersonsPresent
  | .witnessNameAndContactDetails => .witnessesAvailable
  | .complainantOrRepresentativeSignature | .dateOfSignature |
    .deponentUnderstandsDeclarationAnswer | .deponentObjectionToOathAnswer |
    .deponentOathBindingOnConscienceAnswer | .oathOrAffirmationPlace |
    .oathOrAffirmationDate | .deponentSignatureThumbprintOrMarkWitnessed |
    .commissionerSignature | .commissionerFullNames | .commissionerDesignation |
    .commissionerAreaForWhichAppointed | .commissionerWorkAddress =>
      .alwaysDisplayed


inductive Form6AFieldDataType
  | personName
  | identityNumberOrDateOfBirth
  | controlledChoice
  | consentPathChoice
  | freeText
  | postalAddress
  | telephoneNumber
  | emailAddress
  | contactDetails
  | socialMediaHandle
  | yesNoChoice
  | attachment
  | personAgeRelationshipRow
  | witnessContactRow
  | signatureThumbprintOrMark
  | date
  | oathOrAffirmationPlace
  | commissionerParticular
  deriving DecidableEq, Repr

def Form6AField.dataType : Form6AField → Form6AFieldDataType
  | .complainantSurname | .complainantFullNames |
    .representativeSurname | .representativeFullNames |
    .commissionerFullNames => .personName
  | .complainantIdentityNumberOrDateOfBirth |
    .representativeIdentityNumberOrDateOfBirth => .identityNumberOrDateOfBirth
  | .representativeGender | .representativeRace | .representativeMaritalStatus =>
      .freeText
  | .complainantDisabilityType | .complainantOccupation |
    .complainantRelationshipToRespondent | .representativeDisabilityType |
    .representativeOccupation | .representativeReasonsForApplyingOnBehalf |
    .consentExceptionUnableToProvideConsentReason |
    .mannerAffectedPersonsAreAffected | .affectedPersonDisabilityDetails |
    .commissionerDesignation | .commissionerAreaForWhichAppointed =>
      .freeText
  | .complainantHomeOrTemporaryAddress | .complainantWorkAddress |
    .representativeWorkAddress | .commissionerWorkAddress => .postalAddress
  | .complainantHomeContactTelephone | .complainantCellNumberForProgressMessages |
    .complainantWorkTelephone | .representativeWorkTelephone => .telephoneNumber
  | .complainantEmail | .representativeEmail => .emailAddress
  | .complainantAudioVisualLinkContact => .contactDetails
  | .complainantOtherSocialMediaContact => .socialMediaHandle
  | .consentExceptionChildCannotBringApplication |
    .consentExceptionPersonWithMentalDisability |
    .consentExceptionUnconscious => .controlledChoice
  | .writtenConsentObtained => .consentPathChoice
  | .complainantGender | .complainantRace | .complainantMaritalStatus |
    .complainantAudioVisualHearingPreference |
    .deponentUnderstandsDeclarationAnswer |
    .deponentObjectionToOathAnswer |
    .deponentOathBindingOnConscienceAnswer => .freeText
  | .writtenConsentAttached => .attachment
  | .affectedPersonNameAgeAndRelationship => .personAgeRelationshipRow
  | .witnessNameAndContactDetails => .witnessContactRow
  | .complainantOrRepresentativeSignature |
    .deponentSignatureThumbprintOrMarkWitnessed |
    .commissionerSignature => .signatureThumbprintOrMark
  | .dateOfSignature | .oathOrAffirmationDate => .date
  | .oathOrAffirmationPlace => .oathOrAffirmationPlace

inductive Form6AFieldPrivacy
  | officeUseOnlyNotForRespondentService
  deriving DecidableEq, Repr

def Form6AField.privacy (_ : Form6AField) : Form6AFieldPrivacy :=
  .officeUseOnlyNotForRespondentService

def Form6AField.multiplicity : Form6AField → Form6AFieldMultiplicity
  | .affectedPersonNameAgeAndRelationship
  | .mannerAffectedPersonsAreAffected
  | .affectedPersonDisabilityDetails => .fixedRowsFour
  | .witnessNameAndContactDetails => .fixedRowsTwo
  | _ => .single

/-- Printed Gazette page(s) containing each Form 6A field in R.5966,
GG 52228 (7 March 2025), pp. 31–34. This locator is not a requiredness
or disclosure permission. -/
def Form6AField.printedPages : Form6AField → List Nat
  | .complainantSurname => [31]
  | .complainantFullNames => [31]
  | .complainantIdentityNumberOrDateOfBirth => [32]
  | .complainantGender => [32]
  | .complainantRace => [32]
  | .complainantDisabilityType => [32]
  | .complainantMaritalStatus => [32]
  | .complainantHomeOrTemporaryAddress => [32]
  | .complainantHomeContactTelephone => [32]
  | .complainantCellNumberForProgressMessages => [32]
  | .complainantEmail => [32]
  | .complainantAudioVisualHearingPreference => [32]
  | .complainantAudioVisualLinkContact => [32]
  | .complainantOtherSocialMediaContact => [32]
  | .complainantWorkAddress => [32]
  | .complainantWorkTelephone => [32]
  | .complainantRelationshipToRespondent => [32]
  | .complainantOccupation => [32]
  | .representativeSurname => [32, 33]
  | .representativeFullNames => [32, 33]
  | .representativeIdentityNumberOrDateOfBirth => [32, 33]
  | .representativeGender => [32, 33]
  | .representativeRace => [32, 33]
  | .representativeDisabilityType => [32, 33]
  | .representativeMaritalStatus => [32, 33]
  | .representativeEmail => [32, 33]
  | .representativeWorkAddress => [32, 33]
  | .representativeWorkTelephone => [32, 33]
  | .representativeOccupation => [32, 33]
  | .representativeReasonsForApplyingOnBehalf => [32, 33]
  | .writtenConsentObtained => [32, 33]
  | .writtenConsentAttached => [32, 33]
  | .consentExceptionChildCannotBringApplication => [32, 33]
  | .consentExceptionPersonWithMentalDisability => [32, 33]
  | .consentExceptionUnconscious => [32, 33]
  | .consentExceptionUnableToProvideConsentReason => [32, 33]
  | .affectedPersonNameAgeAndRelationship => [33]
  | .mannerAffectedPersonsAreAffected => [33]
  | .affectedPersonDisabilityDetails => [33]
  | .witnessNameAndContactDetails => [33]
  | .complainantOrRepresentativeSignature => [33]
  | .dateOfSignature => [33]
  | .deponentUnderstandsDeclarationAnswer => [33, 34]
  | .deponentObjectionToOathAnswer => [33, 34]
  | .deponentOathBindingOnConscienceAnswer => [33, 34]
  | .oathOrAffirmationPlace => [33, 34]
  | .oathOrAffirmationDate => [33, 34]
  | .deponentSignatureThumbprintOrMarkWitnessed => [33, 34]
  | .commissionerSignature => [33, 34]
  | .commissionerFullNames => [33, 34]
  | .commissionerDesignation => [33, 34]
  | .commissionerAreaForWhichAppointed => [33, 34]
  | .commissionerWorkAddress => [33, 34]

def form6AFields : List Form6AField :=
  [ .complainantSurname, .complainantFullNames,
    .complainantIdentityNumberOrDateOfBirth, .complainantGender,
    .complainantRace, .complainantDisabilityType, .complainantMaritalStatus,
    .complainantHomeOrTemporaryAddress, .complainantHomeContactTelephone,
    .complainantCellNumberForProgressMessages, .complainantEmail,
    .complainantAudioVisualHearingPreference, .complainantAudioVisualLinkContact,
    .complainantOtherSocialMediaContact, .complainantWorkAddress,
    .complainantWorkTelephone, .complainantRelationshipToRespondent,
    .complainantOccupation, .representativeSurname, .representativeFullNames,
    .representativeIdentityNumberOrDateOfBirth, .representativeGender,
    .representativeRace, .representativeDisabilityType,
    .representativeMaritalStatus, .representativeEmail, .representativeWorkAddress,
    .representativeWorkTelephone, .representativeOccupation,
    .representativeReasonsForApplyingOnBehalf, .writtenConsentObtained,
    .writtenConsentAttached, .consentExceptionChildCannotBringApplication,
    .consentExceptionPersonWithMentalDisability, .consentExceptionUnconscious,
    .consentExceptionUnableToProvideConsentReason,
    .affectedPersonNameAgeAndRelationship, .mannerAffectedPersonsAreAffected,
    .affectedPersonDisabilityDetails, .witnessNameAndContactDetails,
    .complainantOrRepresentativeSignature, .dateOfSignature,
    .deponentUnderstandsDeclarationAnswer, .deponentObjectionToOathAnswer,
    .deponentOathBindingOnConscienceAnswer, .oathOrAffirmationPlace,
    .oathOrAffirmationDate, .deponentSignatureThumbprintOrMarkWitnessed,
    .commissionerSignature, .commissionerFullNames, .commissionerDesignation,
    .commissionerAreaForWhichAppointed, .commissionerWorkAddress ]

/-- Form 6A is an office-use-only information component. This destination
type makes the respondent-facing service bundle a distinct boundary rather
than relying only on a free-standing Boolean handling assertion. -/
inductive Form6AInformationDestination
  | officeUseRecord
  | respondentServiceBundle
  deriving DecidableEq, Repr

structure Form6AInformationBundle where
  destination : Form6AInformationDestination
  fields : List Form6AField

def Form6AInformationBundle.Compliant
    (bundle : Form6AInformationBundle) : Prop :=
  match bundle.destination with
  | .officeUseRecord => True
  | .respondentServiceBundle => bundle.fields = []

theorem compliant_respondent_bundle_contains_no_form6a_fields
    (bundle : Form6AInformationBundle)
    (h : Form6AInformationBundle.Compliant bundle)
    (destination : bundle.destination = .respondentServiceBundle) :
    bundle.fields = [] := by
  cases bundle with
  | mk dest fields =>
    cases dest with
    | officeUseRecord => cases destination
    | respondentServiceBundle =>
      change fields = []
      exact h

theorem form6a_fields_permitted_in_office_use_record :
    Form6AInformationBundle.Compliant
      { destination := .officeUseRecord, fields := form6AFields } := by
  simp [Form6AInformationBundle.Compliant]

theorem empty_form6a_respondent_bundle_is_compliant :
    Form6AInformationBundle.Compliant
      { destination := .respondentServiceBundle, fields := [] } := by
  rfl

theorem nonempty_form6a_respondent_bundle_is_noncompliant
    (field : Form6AField) :
    ¬ Form6AInformationBundle.Compliant
      { destination := .respondentServiceBundle, fields := [field] } := by
  simp [Form6AInformationBundle.Compliant]

theorem form6a_every_field_has_a_source_page :
    form6AFields.all
      (fun f => f.printedPages ≠ [] ∧
        f.printedPages.all (fun p => 31 ≤ p ∧ p ≤ 34)) := by decide

theorem form6a_all_field_locators_remain_office_only :
    form6AFields.all
      (fun f => f.privacy = .officeUseOnlyNotForRespondentService) := by decide

theorem form6a_controlled_choice_inventory_is_limited_to_consent_exceptions :
    [Form6AField.consentExceptionChildCannotBringApplication,
      .consentExceptionPersonWithMentalDisability,
      .consentExceptionUnconscious].all
        (fun f => f.dataType = .controlledChoice) = true ∧
    form6AFields.all (fun f => f.dataType ≠ .yesNoChoice) = true := by decide

theorem form6a_field_inventory_count : form6AFields.length = 53 := by decide

theorem form6a_inventory_fields_have_classified_group :
    form6AFields.all (fun f =>
      decide (f.group = .complainantParticulars ∨
        f.group = .representativeParticulars ∨
        f.group = .consentAndCapacityDeclaration ∨
        f.group = .affectedPersons ∨
        f.group = .witnesses ∨
        f.group = .executionAndCommissioning)) = true := by
  decide

/-- R.5966's blank gender/race/marital-status and audio-visual
preference cells are free-entry fields, not a closed list of prescribed
choices. The oath certificate expressly records the deponent's answers
on lines; they are not prescribed yes/no boxes. -/
theorem form6a_open_entry_fields_are_not_controlled_choices :
    Form6AField.complainantGender.dataType = .freeText ∧
    Form6AField.complainantRace.dataType = .freeText ∧
    Form6AField.complainantMaritalStatus.dataType = .freeText ∧
    Form6AField.representativeGender.dataType = .freeText ∧
    Form6AField.representativeRace.dataType = .freeText ∧
    Form6AField.representativeMaritalStatus.dataType = .freeText ∧
    Form6AField.complainantAudioVisualHearingPreference.dataType = .freeText ∧
    Form6AField.deponentUnderstandsDeclarationAnswer.dataType = .freeText ∧
    Form6AField.deponentObjectionToOathAnswer.dataType = .freeText ∧
    Form6AField.deponentOathBindingOnConscienceAnswer.dataType = .freeText ∧
    Form6AField.writtenConsentObtained.dataType = .consentPathChoice := by decide

theorem form6a_affected_person_fields_have_four_rows :
    Form6AField.affectedPersonNameAgeAndRelationship.multiplicity = .fixedRowsFour ∧
    Form6AField.mannerAffectedPersonsAreAffected.multiplicity = .fixedRowsFour ∧
    Form6AField.affectedPersonDisabilityDetails.multiplicity = .fixedRowsFour := by
  decide

theorem form6a_witness_field_has_two_rows :
    Form6AField.witnessNameAndContactDetails.multiplicity = .fixedRowsTwo := by
  decide

theorem regulations_2025_form_privacy_is_enforced
    (f : Form6InformationHandling) (h : Form6HandlingCompliant f) :
    ¬ f.form6AServedOnRespondent := h.2.2

end DomesticViolenceAct
