import DomesticViolence.Sanctions
import DomesticViolence.Definitions

namespace DomesticViolenceAct

/-- R.3281 (GG 48419, 14 April 2023): section 5B(9) compensation events. -/
inductive ECSPTariffEvent
  | informationToCourt
  | informationToRespondent
  | removeOrDisableAccess
  deriving DecidableEq, Repr

def ecspTariffEvents : List ECSPTariffEvent :=
  [.informationToCourt, .informationToRespondent, .removeOrDisableAccess]

def ecspTariffRand (_event : ECSPTariffEvent) : Nat := 150

def ecspTariffIncludesVAT : Bool := true

def ecspTariffEffectiveFrom : String := "14 April 2023"

theorem each_r3281_tariff_is_150_rand (event : ECSPTariffEvent) :
    ecspTariffRand event = 150 := rfl

/-- R.3283 (GG 48419, 14 April 2023): amount determined under s 9(3)(i). -/
theorem r3283_weapon_value_threshold_is_200_rand :
    weaponForfeitureValueThresholdRand = 200 := rfl

/-- Equality with the gazetted threshold is not a value below that threshold. -/
theorem value_equal_to_threshold_is_not_below :
    ¬ (weaponForfeitureValueThresholdRand <
      weaponForfeitureValueThresholdRand) := Nat.lt_irrefl _

/-- R.3282 duty clusters; details are separately modelled below. -/
inductive Section18ADirective
  | currentCopiesAndWorkingKnowledge
  | annualTraining
  | formsEquipmentAndAccess
  | interpreterAndIntermediary
  | afterHoursRosterAndAvailability
  | prescribedInformationNotice
  | applicationCompletionAssistance
  | readBackAcknowledgementAndCommissioning
  | confidentiality
  | serviceTimeframesAndDelayEscalation
  | nonComplianceAsMisconduct
  deriving DecidableEq, Repr

def section18ADirectives : List Section18ADirective :=
  [ .currentCopiesAndWorkingKnowledge
  , .annualTraining
  , .formsEquipmentAndAccess
  , .interpreterAndIntermediary
  , .afterHoursRosterAndAvailability
  , .prescribedInformationNotice
  , .applicationCompletionAssistance
  , .readBackAcknowledgementAndCommissioning
  , .confidentiality
  , .serviceTimeframesAndDelayEscalation
  , .nonComplianceAsMisconduct ]

theorem section18a_directive_clusters_count :
    section18ADirectives.length = 11 := by decide

structure CourtAdministrationTraining where
  updatedMaterialsAvailable : Prop
  workingKnowledgeEnsured : Prop
  annualTrainingAttended : Prop

def CourtAdministrationTraining.Compliant
    (t : CourtAdministrationTraining) : Prop :=
  t.updatedMaterialsAvailable ∧ t.workingKnowledgeEnsured ∧
  t.annualTrainingAttended

structure CourtManagerResources where
  formsAndNoticesAccessible : Prop
  copiesAvailableToApplicants : Prop
  onlineVirtualAfterHoursEquipmentProvided : Prop
  equipmentInWorkingOrder : Prop
  interpreterArrangedWhenNeeded : Prop
  intermediaryArrangedWhenNeeded : Prop

def CourtManagerResources.Compliant (r : CourtManagerResources) : Prop :=
  r.formsAndNoticesAccessible ∧ r.copiesAvailableToApplicants ∧
  r.onlineVirtualAfterHoursEquipmentProvided ∧ r.equipmentInWorkingOrder ∧
  r.interpreterArrangedWhenNeeded ∧ r.intermediaryArrangedWhenNeeded

structure AfterHoursRosterCompliance where
  monthlyRosterCompiled : Prop
  rosterSentToLocalStationCommanders : Prop
  rosterDisplayedAtCourt : Prop
  rosterPublishedOnDepartmentWebsite : Prop
  staffContactDetailsAndShiftsListed : Prop
  emergencyEscalationContactsListed : Prop
  onlinePortalInformationListed : Prop
  designatedStaffAvailable : Prop
  equipmentProvidedToOnDutyClerk : Prop
  urgentApplicationEscalatedToDesignatedMagistrate : Prop

def AfterHoursRosterCompliance.Compliant
    (r : AfterHoursRosterCompliance) : Prop :=
  r.monthlyRosterCompiled ∧ r.rosterSentToLocalStationCommanders ∧
  r.rosterDisplayedAtCourt ∧ r.rosterPublishedOnDepartmentWebsite ∧
  r.staffContactDetailsAndShiftsListed ∧ r.emergencyEscalationContactsListed ∧
  r.onlinePortalInformationListed ∧ r.designatedStaffAvailable ∧
  r.equipmentProvidedToOnDutyClerk ∧
  r.urgentApplicationEscalatedToDesignatedMagistrate

structure ClerkFormAssistance where
  applicantUnableToCompleteForm : Prop
  clerkCompletesForm : Prop
  formReadBackToApplicant : Prop
  applicantAcknowledgesCorrectness : Prop
  applicationCommissioned : Prop

def ClerkFormAssistance.Compliant
    (a : ClerkFormAssistance) : Prop :=
  a.applicantUnableToCompleteForm →
    (a.clerkCompletesForm ∧ a.formReadBackToApplicant ∧
      a.applicantAcknowledgesCorrectness ∧ a.applicationCommissioned)

structure ClerkConfidentiality where
  allProceedingDocumentsAndEvidenceKeptConfidential : Prop

def ClerkConfidentiality.Compliant (c : ClerkConfidentiality) : Prop :=
  c.allProceedingDocumentsAndEvidenceKeptConfidential

structure ClerkServiceDiscipline where
  statutoryTimeframesObserved : Prop
  noSpecifiedTimeframeMeansWithoutDelay : Prop
  foreseeableUncontrollableDelayReferredForDirections : Prop
  serviceByAuthorisedMethod : Prop

def ClerkServiceDiscipline.Compliant
    (s : ClerkServiceDiscipline) : Prop :=
  s.statutoryTimeframesObserved ∧ s.noSpecifiedTimeframeMeansWithoutDelay ∧
  s.foreseeableUncontrollableDelayReferredForDirections ∧
  s.serviceByAuthorisedMethod

/-- R.3364 publishes the revised SAPS National Instruction 7/1999. This
metadata deliberately does not pretend that all 57 pages have been encoded. -/
structure NationalInstructionRevision where
  notice : String
  gazette : String
  noticeDate : String
  version : String
  effectiveDate : String
  pageCount : Nat
  numberedTopics : Nat
  deriving Repr

def revisedNationalInstruction7 : NationalInstructionRevision :=
  ⟨"R.3364","48517","4 May 2023","V04.00","24 April 2023",57,21⟩

/-- All 21 numbered topics in the contents of the official V04.00 instruction.
This is a navigation index only; paragraph-level obligations remain separate. -/
def nationalInstruction7Topics : List String :=
  [ "Background"
  , "Purpose"
  , "Scope"
  , "Regulatory framework"
  , "Definitions"
  , "Responsibilities of station commander"
  , "Receiving complaints of domestic violence: Community Service Centre commander"
  , "Receiving a report of an incident of domestic violence at a police station"
  , "Responsibility of a member"
  , "Securing a scene of domestic violence"
  , "Duty to render general assistance to the complainant"
  , "Duty to assist the complainant to find suitable shelter"
  , "Duty to assist the complainant to obtain medical treatment"
  , "Provide complainant with Form J471 (Form 1) and explain its content"
  , "Specific powers and duties of members in terms of the Act"
  , "Keeping of records relating to incidents of domestic violence"
  , "Complaints regarding non-compliance by members and notification to the Civilian Secretariat"
  , "Record and reporting of complaints against members for failure to comply"
  , "Reporting on incidents of domestic violence"
  , "Incidents of domestic violence where a member is involved"
  , "Implementation"
  ]

theorem national_instruction_7_topics_count :
    nationalInstruction7Topics.length = 21 := by decide

theorem national_instruction_7_metadata_matches_topic_index :
    revisedNationalInstruction7.numberedTopics =
      nationalInstruction7Topics.length := by decide

/-- Topic-level page locators and coverage classification for the full
57-page V04.00 National Instruction. “Selected clusters” never means that
the entire topic has been formalised. -/
inductive NITopicCoverage
  | frontMatterAndDefinitionCrosswalk
  | sourceIndexOnly
  | selectedOperationalClusters
  | expandedOperationalClusters
  deriving DecidableEq, Repr

structure NationalInstructionTopicEntry where
  number : Nat
  title : String
  firstPage : Nat
  lastPage : Nat
  coverage : NITopicCoverage
  deriving Repr

def nationalInstruction7TopicEntries : List NationalInstructionTopicEntry :=
  [ ⟨1,"Background",2,2,.frontMatterAndDefinitionCrosswalk⟩
  , ⟨2,"Purpose",2,2,.frontMatterAndDefinitionCrosswalk⟩
  , ⟨3,"Scope",3,3,.frontMatterAndDefinitionCrosswalk⟩
  , ⟨4,"Regulatory framework",3,3,.frontMatterAndDefinitionCrosswalk⟩
  , ⟨5,"Definitions",4,15,.frontMatterAndDefinitionCrosswalk⟩
  , ⟨6,"Responsibilities of station commander",15,16,.expandedOperationalClusters⟩
  , ⟨7,"Receiving complaints of domestic violence: Community Service Centre commander",17,18,.expandedOperationalClusters⟩
  , ⟨8,"Receiving a report of an incident of domestic violence at a police station",19,20,.expandedOperationalClusters⟩
  , ⟨9,"Responsibility of a member",21,22,.expandedOperationalClusters⟩
  , ⟨10,"Securing a scene of domestic violence",22,26,.expandedOperationalClusters⟩
  , ⟨11,"Duty to render general assistance to the complainant",26,27,.expandedOperationalClusters⟩
  , ⟨12,"Duty to assist the complainant to find suitable shelter",27,28,.expandedOperationalClusters⟩
  , ⟨13,"Duty to assist the complainant to obtain medical treatment",29,30,.expandedOperationalClusters⟩
  , ⟨14,"Provide complainant with Form J471 (Form 1) and explain its content",30,33,.expandedOperationalClusters⟩
  , ⟨15,"Specific powers and duties of members in terms of the Act",33,44,.expandedOperationalClusters⟩
  , ⟨16,"Keeping of records relating to incidents of domestic violence",44,47,.expandedOperationalClusters⟩
  , ⟨17,"Complaints regarding non-compliance by members and notification to the Civilian Secretariat",48,50,.expandedOperationalClusters⟩
  , ⟨18,"Record and reporting of complaints against members for failure to comply",50,52,.expandedOperationalClusters⟩
  , ⟨19,"Reporting on incidents of domestic violence",52,53,.expandedOperationalClusters⟩
  , ⟨20,"Incidents of domestic violence where a member is involved",54,56,.expandedOperationalClusters⟩
  , ⟨21,"Implementation",57,57,.expandedOperationalClusters⟩
  ]

theorem national_instruction_topics_6_8_are_expanded :
    List.take 3 (List.drop 5
      (nationalInstruction7TopicEntries.map
        (fun entry => (entry.firstPage, entry.lastPage, entry.coverage))) ) =
      [(15,16,.expandedOperationalClusters),
       (17,18,.expandedOperationalClusters),
       (19,20,.expandedOperationalClusters)] := by decide

theorem national_instruction_topics_17_18_and_20_21_coverage :
    List.drop 16
      (nationalInstruction7TopicEntries.map
        (fun entry => (entry.firstPage, entry.lastPage, entry.coverage))) =
      [(48,50,.expandedOperationalClusters),
       (50,52,.expandedOperationalClusters),
       (52,53,.expandedOperationalClusters),
       (54,56,.expandedOperationalClusters),
       (57,57,.expandedOperationalClusters)] := by decide

theorem national_instruction_topic_entries_count :
    nationalInstruction7TopicEntries.length = 21 := by decide

theorem national_instruction_topic_entries_match_contents_titles :
    nationalInstruction7TopicEntries.map NationalInstructionTopicEntry.title =
      nationalInstruction7Topics := by decide

theorem national_instruction_topic_numbers_contiguous :
    nationalInstruction7TopicEntries.map NationalInstructionTopicEntry.number =
      (List.range 21).map (fun n => n + 1) := by decide

theorem national_instruction_topics_one_to_five_front_matter_covered :
    (nationalInstruction7TopicEntries.take 5).all
      (fun topic => topic.coverage = .frontMatterAndDefinitionCrosswalk) = true := by decide

theorem national_instruction_topics_nine_through_sixteen_nineteen_and_twentyone_expanded :
    (nationalInstruction7TopicEntries.filter
      (fun topic => topic.number = 9 ∨ topic.number = 10 ∨
        topic.number = 11 ∨ topic.number = 12 ∨ topic.number = 13 ∨
        topic.number = 14 ∨ topic.number = 15 ∨ topic.number = 16 ∨
        topic.number = 19 ∨ topic.number = 21)).all
      (fun topic => topic.coverage = .expandedOperationalClusters) = true := by decide

theorem national_instruction_topic_pages_within_source :
    nationalInstruction7TopicEntries.all
      (fun topic => decide (topic.firstPage ≤ topic.lastPage ∧
        topic.lastPage ≤ revisedNationalInstruction7.pageCount)) = true := by decide


/-- Selected operational duties in the revised National Instruction. This
remains an operational instruction interface, not an amendment to the Act. -/
structure SAPSIncidentResponse where
  sceneSafetyAssessed : Prop
  complainantLocatedAndSafetyChecked : Prop
  reasonableAssistanceRendered : Prop
  form1ProvidedAndExplainedWhereReasonablyPossible : Prop
  shelterAssistanceOrArrangementsMade : Prop
  medicalTreatmentAssistanceOrArrangementsMade : Prop
  availableEvidenceInvestigated : Prop

def SAPSIncidentResponse.Compliant (r : SAPSIncidentResponse) : Prop :=
  r.sceneSafetyAssessed ∧ r.complainantLocatedAndSafetyChecked ∧
  r.reasonableAssistanceRendered ∧
  r.form1ProvidedAndExplainedWhereReasonablyPossible ∧
  r.shelterAssistanceOrArrangementsMade ∧
  r.medicalTreatmentAssistanceOrArrangementsMade ∧
  r.availableEvidenceInvestigated

/-- Section 18(5)(a) and (b) were not amended by Act 14 of 2021.
"Commencement of this Act" therefore refers to the principal Act 116 of
1998, which commenced on 15 December 1999, not the later commencement of
the 2021 amending Act. The first-submission deadline was 15 June 2000.
The 2021 substitution of section 18(2) did not reset that historical
six-month deadline. -/
def section18PrincipalActCommencementDate : StatutoryCalendarDate :=
  ⟨1999, 12, 15⟩

def section18FirstSubmissionDeadline : StatutoryCalendarDate :=
  ⟨2000, 6, 15⟩

structure Section18ReportingFacts where
  initialNdppPolicyAndDirectivesSubmittedBy15June2000 : Prop
  initialSapsInstructionsSubmittedBy15June2000 : Prop
  secretariatReportsSubmittedEverySixMonths : Prop
  sapsReportsSubmittedEverySixMonths : Prop
  secretariatReportsIncludeMatterCountsAndParticulars : Prop
  secretariatReportsIncludeRecommendations : Prop
  sapsReportsIncludeComplaints : Prop
  sapsReportsIncludeDisciplinaryProceedingsAndOutcomes : Prop
  sapsReportsIncludeStepsOnSecretariatRecommendations : Prop

def Section18FirstSubmissionsCompliant (f : Section18ReportingFacts) : Prop :=
  f.initialNdppPolicyAndDirectivesSubmittedBy15June2000 ∧
  f.initialSapsInstructionsSubmittedBy15June2000

def Section18SixMonthlyReportingCompliant (f : Section18ReportingFacts) : Prop :=
  f.secretariatReportsSubmittedEverySixMonths ∧
  f.sapsReportsSubmittedEverySixMonths ∧
  f.secretariatReportsIncludeMatterCountsAndParticulars ∧
  f.secretariatReportsIncludeRecommendations ∧
  f.sapsReportsIncludeComplaints ∧
  f.sapsReportsIncludeDisciplinaryProceedingsAndOutcomes ∧
  f.sapsReportsIncludeStepsOnSecretariatRecommendations

theorem section18_first_submission_dates :
    section18PrincipalActCommencementDate = ⟨1999,12,15⟩ ∧
    section18FirstSubmissionDeadline = ⟨2000,6,15⟩ := by
  decide

theorem section18_first_submissions_require_both_policy_and_saps_instructions
    (f : Section18ReportingFacts)
    (h : Section18FirstSubmissionsCompliant f) :
    f.initialNdppPolicyAndDirectivesSubmittedBy15June2000 ∧
      f.initialSapsInstructionsSubmittedBy15June2000 := h

theorem section18_reporting_requires_six_monthly_secretariat_and_saps_reports
    (f : Section18ReportingFacts)
    (h : Section18SixMonthlyReportingCompliant f) :
    f.secretariatReportsSubmittedEverySixMonths ∧
      f.sapsReportsSubmittedEverySixMonths := ⟨h.1,h.2.1⟩

/-- Historical first-submission evidence for the unreset obligations in
section 18(5)(a) and (b). A later ministerial statement about a 2025
instrument is not a substitute for these original submission records. -/
structure Section18InitialSubmissionEvidence where
  firstNdppPolicyAndDirectivesTextObtained : Prop
  ndppIssueDateVerified : Prop
  ndppMinisterConsultationRecordObtained : Prop
  ndppDppConsultationRecordsObtained : Prop
  ndppFirstParliamentarySubmissionRecordObtained : Prop
  ndppFirstSubmissionDateVerified : Prop
  firstSapsNationalInstructionTextObtained : Prop
  sapsGazettePublicationVerified : Prop
  sapsFirstParliamentarySubmissionRecordObtained : Prop
  sapsFirstSubmissionDateVerified : Prop
  ndppFirstSubmissionBy15June2000Verified : Prop
  sapsFirstSubmissionBy15June2000Verified : Prop

def Section18InitialSubmissionsFullyVerified
    (e : Section18InitialSubmissionEvidence) : Prop :=
  e.firstNdppPolicyAndDirectivesTextObtained ∧
  e.ndppIssueDateVerified ∧
  e.ndppMinisterConsultationRecordObtained ∧
  e.ndppDppConsultationRecordsObtained ∧
  e.ndppFirstParliamentarySubmissionRecordObtained ∧
  e.ndppFirstSubmissionDateVerified ∧
  e.firstSapsNationalInstructionTextObtained ∧
  e.sapsGazettePublicationVerified ∧
  e.sapsFirstParliamentarySubmissionRecordObtained ∧
  e.sapsFirstSubmissionDateVerified ∧
  e.ndppFirstSubmissionBy15June2000Verified ∧
  e.sapsFirstSubmissionBy15June2000Verified

theorem section18_initial_submission_verification_requires_ndpp_record
    (e : Section18InitialSubmissionEvidence)
    (h : Section18InitialSubmissionsFullyVerified e) :
    e.ndppFirstParliamentarySubmissionRecordObtained := h.2.2.2.2.1

theorem section18_initial_submission_verification_requires_saps_record
    (e : Section18InitialSubmissionEvidence)
    (h : Section18InitialSubmissionsFullyVerified e) :
    e.sapsFirstParliamentarySubmissionRecordObtained := h.2.2.2.2.2.2.2.2.1

theorem section18_initial_submissions_met_historical_deadline
    (e : Section18InitialSubmissionEvidence)
    (h : Section18InitialSubmissionsFullyVerified e) :
    e.ndppFirstSubmissionBy15June2000Verified ∧
      e.sapsFirstSubmissionBy15June2000Verified := by
  rcases h with ⟨_,_,_,_,_,_,_,_,_,_,hNdpp,hSaps⟩
  exact ⟨hNdpp,hSaps⟩


inductive Section18ReportingAuthority
  | secretariat
  | nationalCommissioner
  deriving DecidableEq, Repr

structure Section18PeriodicReportContent where
  matterCountsAndParticulars : Prop
  recommendationsOnMatters : Prop
  complaintsAgainstMembersCountsAndParticulars : Prop
  disciplinaryProceedingsAndDecisions : Prop
  stepsOnSecretariatRecommendations : Prop

structure Section18PeriodicReportFacts where
  authority : Section18ReportingAuthority
  reportingIntervalIsSixMonths : Prop
  submittedToParliament : Prop
  content : Section18PeriodicReportContent

def Section18PeriodicReportCompliant
    (f : Section18PeriodicReportFacts) : Prop :=
  f.reportingIntervalIsSixMonths ∧
  f.submittedToParliament ∧
  match f.authority with
  | .secretariat =>
      f.content.matterCountsAndParticulars ∧
      f.content.recommendationsOnMatters
  | .nationalCommissioner =>
      f.content.complaintsAgainstMembersCountsAndParticulars ∧
      f.content.disciplinaryProceedingsAndDecisions ∧
      f.content.stepsOnSecretariatRecommendations

theorem section18_secretariat_periodic_report_content
    (f : Section18PeriodicReportFacts)
    (h : Section18PeriodicReportCompliant f)
    (ha : f.authority = .secretariat) :
    f.content.matterCountsAndParticulars ∧
      f.content.recommendationsOnMatters := by
  simpa [Section18PeriodicReportCompliant, ha] using h.2.2

theorem section18_national_commissioner_periodic_report_content
    (f : Section18PeriodicReportFacts)
    (h : Section18PeriodicReportCompliant f)
    (ha : f.authority = .nationalCommissioner) :
    f.content.complaintsAgainstMembersCountsAndParticulars ∧
      f.content.disciplinaryProceedingsAndDecisions ∧
      f.content.stepsOnSecretariatRecommendations := by
  simpa [Section18PeriodicReportCompliant, ha] using h.2.2

theorem section18_periodic_report_requires_six_month_interval
    (f : Section18PeriodicReportFacts)
    (h : Section18PeriodicReportCompliant f) :
    f.reportingIntervalIsSixMonths := h.1

theorem section18_periodic_report_requires_parliamentary_submission
    (f : Section18PeriodicReportFacts)
    (h : Section18PeriodicReportCompliant f) :
    f.submittedToParliament := h.2.1



/-- Section 18(4)(a)-(b): a member of SAPS who allegedly failed to comply
with the Act or National Instructions is the subject of the misconduct and
disciplinary route. A reported established failure triggers immediate
Secretariat notification; disciplinary proceedings are required unless the
Secretariat directs otherwise in the specific case. -/
structure Section18SAPSMemberMisconductFacts where
  memberIdentity : Option Nat
  memberAllegedlyFailedToComplyWithActOrNationalInstructions : Prop
  memberFailureReportedToSAPS : Prop
  memberFailureEstablished : Prop
  secretariatInformedImmediately : Prop
  secretariatDirectedOtherwiseInSpecificCase : Prop
  disciplinaryProceedingsInstituted : Prop

def Section18SAPSMemberMisconductCompliant
    (f : Section18SAPSMemberMisconductFacts) : Prop :=
  (f.memberFailureReportedToSAPS →
    (f.memberFailureEstablished ∧
      f.memberAllegedlyFailedToComplyWithActOrNationalInstructions ∧
      f.secretariatInformedImmediately)) ∧
  (f.memberAllegedlyFailedToComplyWithActOrNationalInstructions →
    (f.secretariatDirectedOtherwiseInSpecificCase ∨
      f.disciplinaryProceedingsInstituted))

structure Section18SAPSMemberMisconductDefinitionLink where
  qualification : SAPSMemberQualification
  qualificationIdentity : Nat
  facts : Section18SAPSMemberMisconductFacts

def Section18SAPSMemberMisconductDefinitionLinked
    (link : Section18SAPSMemberMisconductDefinitionLink) : Prop :=
  Section18SAPSMemberMisconductCompliant link.facts ∧
    ((link.facts.memberAllegedlyFailedToComplyWithActOrNationalInstructions ∨
        link.facts.memberFailureReportedToSAPS) →
      (link.facts.memberIdentity = some link.qualificationIdentity ∧
        IsDvaSAPSMember link.qualification))

theorem section18_saps_misconduct_requires_qualified_member
    (link : Section18SAPSMemberMisconductDefinitionLink)
    (h : Section18SAPSMemberMisconductDefinitionLinked link)
    (hSubject :
      link.facts.memberAllegedlyFailedToComplyWithActOrNationalInstructions ∨
        link.facts.memberFailureReportedToSAPS) :
    IsDvaSAPSMember link.qualification :=
  (h.2 hSubject).2

theorem section18_saps_misconduct_requires_same_member_identity
    (link : Section18SAPSMemberMisconductDefinitionLink)
    (h : Section18SAPSMemberMisconductDefinitionLinked link)
    (hSubject :
      link.facts.memberAllegedlyFailedToComplyWithActOrNationalInstructions ∨
        link.facts.memberFailureReportedToSAPS) :
    link.facts.memberIdentity = some link.qualificationIdentity :=
  (h.2 hSubject).1

/-- Cabinet portfolios which must be consulted under section 18B(1)(a). -/
inductive Section18BCabinetPortfolio
  | health
  | socialDevelopment
  | basicEducation
  | higherEducation
  | scienceAndInnovation
  | police
  | communicationsAndDigitalTechnologies
  deriving DecidableEq, Repr

def section18BRequiredCabinetPortfolios : List Section18BCabinetPortfolio :=
  [ .health, .socialDevelopment, .basicEducation, .higherEducation,
    .scienceAndInnovation, .police, .communicationsAndDigitalTechnologies ]

theorem section18b_required_cabinet_portfolios_count :
    section18BRequiredCabinetPortfolios.length = 7 := by decide

structure Section18BIssuanceFacts where
  healthDirectorGeneralParticipated : Prop
  socialDevelopmentDirectorGeneralParticipated : Prop
  basicEducationDirectorGeneralParticipated : Prop
  higherEducationDirectorGeneralParticipated : Prop
  communicationsDirectorGeneralParticipated : Prop
  cabinetMembersConsulted : List Section18BCabinetPortfolio
  directorGeneralJusticeConsulted : Prop
  nationalDirectorPublicProsecutionsConsulted : Prop
  nationalCommissionerSAPSConsulted : Prop
  directivesPublishedInGazette : Prop
  submittedToParliamentBeforeTakingEffect : Prop

def Section18BCabinetConsultationComplete
    (f : Section18BIssuanceFacts) : Prop :=
  section18BRequiredCabinetPortfolios.all
    (fun portfolio => decide (portfolio ∈ f.cabinetMembersConsulted)) = true

def Section18BIssuanceValid (f : Section18BIssuanceFacts) : Prop :=
  f.healthDirectorGeneralParticipated ∧
  f.socialDevelopmentDirectorGeneralParticipated ∧
  f.basicEducationDirectorGeneralParticipated ∧
  f.higherEducationDirectorGeneralParticipated ∧
  f.communicationsDirectorGeneralParticipated ∧
  Section18BCabinetConsultationComplete f ∧
  f.directorGeneralJusticeConsulted ∧
  f.nationalDirectorPublicProsecutionsConsulted ∧
  f.nationalCommissionerSAPSConsulted ∧
  f.directivesPublishedInGazette ∧
  f.submittedToParliamentBeforeTakingEffect

theorem section18b_valid_issuance_includes_all_cabinet_consultations
    (f : Section18BIssuanceFacts) (h : Section18BIssuanceValid f) :
    Section18BCabinetConsultationComplete f := by
  rcases h with ⟨_,_,_,_,_,hCabinet,_,_,_,_,_⟩
  exact hCabinet

theorem section18b_valid_issuance_includes_justice_dg_consultation
    (f : Section18BIssuanceFacts) (h : Section18BIssuanceValid f) :
    f.directorGeneralJusticeConsulted := by
  rcases h with ⟨_,_,_,_,_,_,hJustice,_,_,_,_⟩
  exact hJustice

theorem section18b_valid_issuance_includes_ndpp_consultation
    (f : Section18BIssuanceFacts) (h : Section18BIssuanceValid f) :
    f.nationalDirectorPublicProsecutionsConsulted := by
  rcases h with ⟨_,_,_,_,_,_,_,hNDPP,_,_,_⟩
  exact hNDPP

theorem section18b_valid_issuance_includes_saps_commissioner_consultation
    (f : Section18BIssuanceFacts) (h : Section18BIssuanceValid f) :
    f.nationalCommissionerSAPSConsulted := by
  rcases h with ⟨_,_,_,_,_,_,_,_,hSAPS,_,_⟩
  exact hSAPS

theorem valid_section18b_issuance_requires_gazette_publication
    (f : Section18BIssuanceFacts) (h : Section18BIssuanceValid f) :
    f.directivesPublishedInGazette := by
  rcases h with ⟨_,_,_,_,_,_,_,_,_,hGazette,_⟩
  exact hGazette

theorem valid_section18b_issuance_requires_prior_parliamentary_submission
    (f : Section18BIssuanceFacts) (h : Section18BIssuanceValid f) :
    f.submittedToParliamentBeforeTakingEffect := by
  rcases h with ⟨_,_,_,_,_,_,_,_,_,_,hParliament⟩
  exact hParliament

/-- Mandatory subject areas in section 18B(2), plus the disciplinary
safeguard in subsection (3). These are subject-matter requirements, not a
substitute for the actual Gazette directives. -/
inductive Section18BSubject
  | servicesForChildDisabledOrOlderComplainant
  | handlingVulnerableComplainantToPreventFurtherAbuse
  | servicesForAdultComplainant
  | policeAndPeaceOfficerSceneAssistance
  | publicEducationAndComplaintInstitutions
  | designationOfAccreditedShelters
  | minimumStandardsForAccreditedShelters
  | riskAssessmentAndReferralMethod
  | functionaryNonComplianceDisciplinarySteps
  deriving DecidableEq, Repr

def section18BRequiredSubjects : List Section18BSubject :=
  [ .servicesForChildDisabledOrOlderComplainant
  , .handlingVulnerableComplainantToPreventFurtherAbuse
  , .servicesForAdultComplainant
  , .policeAndPeaceOfficerSceneAssistance
  , .publicEducationAndComplaintInstitutions
  , .designationOfAccreditedShelters
  , .minimumStandardsForAccreditedShelters
  , .riskAssessmentAndReferralMethod
  , .functionaryNonComplianceDisciplinarySteps ]

theorem section18b_subjects_count :
    section18BRequiredSubjects.length = 9 := by decide

/-- Section 18B(3)'s disciplinary subject is specifically a functionary
who fails to comply with the Act or the directives, not an unspecified
class of disciplinary subjects. -/
theorem section18b_requires_functionary_noncompliance_subject :
    .functionaryNonComplianceDisciplinarySteps ∈ section18BRequiredSubjects := by
  simp [section18BRequiredSubjects]

/-- The actual directive text must cover every statutory subject area.
This is deliberately separate from the issuance/consultation conditions. -/
structure Section18BDirectiveCoverage where
  subjectsIncluded : List Section18BSubject

def Section18BSubjectCoverageComplete
    (coverage : Section18BDirectiveCoverage) : Prop :=
  ∀ subject, subject ∈ section18BRequiredSubjects →
    subject ∈ coverage.subjectsIncluded

def Section18BDirectiveSetCompliant
    (issuance : Section18BIssuanceFacts)
    (coverage : Section18BDirectiveCoverage) : Prop :=
  Section18BIssuanceValid issuance ∧
    Section18BSubjectCoverageComplete coverage

theorem compliant_section18b_directive_set_has_valid_issuance
    (issuance : Section18BIssuanceFacts)
    (coverage : Section18BDirectiveCoverage)
    (h : Section18BDirectiveSetCompliant issuance coverage) :
    Section18BIssuanceValid issuance := h.1

theorem compliant_section18b_directive_set_covers_all_required_subjects
    (issuance : Section18BIssuanceFacts)
    (coverage : Section18BDirectiveCoverage)
    (h : Section18BDirectiveSetCompliant issuance coverage) :
    Section18BSubjectCoverageComplete coverage := h.2

theorem complete_section18b_coverage_includes_each_required_subject
    (coverage : Section18BDirectiveCoverage)
    (h : Section18BSubjectCoverageComplete coverage)
    (subject : Section18BSubject)
    (hRequired : subject ∈ section18BRequiredSubjects) :
    subject ∈ coverage.subjectsIncluded :=
  h subject hRequired

theorem compliant_saps_response_preserves_each_required_step
    (r : SAPSIncidentResponse) (h : r.Compliant) :
    r.sceneSafetyAssessed ∧ r.complainantLocatedAndSafetyChecked ∧
    r.reasonableAssistanceRendered ∧
    r.form1ProvidedAndExplainedWhereReasonablyPossible ∧
    r.shelterAssistanceOrArrangementsMade ∧
    r.medicalTreatmentAssistanceOrArrangementsMade ∧
    r.availableEvidenceInvestigated := h



/-- Fully enumerated R.3281 tariff rows. The complainant is initially
liable under s 5B(10)(a); this is distinct from the court's later power to
order State payment after an inquiry and to direct refund of State-paid costs. -/
inductive ECSPTariffPayer
  | complainantInitially
  | stateIfCourtOrdersUnderSection5B10c
  deriving DecidableEq, Repr

structure ECSPTariffEntry where
  event : ECSPTariffEvent
  enablingParagraph : String
  amountRand : Nat
  includesVAT : Bool
  effectiveFrom : StatutoryCalendarDate
  initialPayer : ECSPTariffPayer
  deriving Repr

def ecspTariffSchedule : List ECSPTariffEntry :=
  [ ⟨.informationToCourt,"s 5B(1)(b)",150,true,⟨2023,4,14⟩,.complainantInitially⟩
  , ⟨.informationToRespondent,"s 5B(7)",150,true,⟨2023,4,14⟩,.complainantInitially⟩
  , ⟨.removeOrDisableAccess,"s 5B(6)(a)",150,true,⟨2023,4,14⟩,.complainantInitially⟩
  ]

theorem r3281_schedule_has_three_distinct_events :
    ecspTariffSchedule.length = 3 := by decide

theorem r3281_all_entries_are_150_rand_including_vat :
    ecspTariffSchedule.all
      (fun entry => entry.amountRand == 150 && entry.includesVAT) = true := by decide

theorem r3281_all_entries_initially_charge_complainant :
    ecspTariffSchedule.all
      (fun entry => entry.initialPayer == .complainantInitially) = true := by decide

/-- Section 5B(10)(b)–(d): State payment and refund are judicially
determined after an inquiry; neither is an automatic consequence of the
tariff schedule. -/
structure ECSPCostAllocationFacts where
  complainantMeansAndCircumstancesInquiredInto : Prop
  courtOrdersStatePaymentWithinAvailableResources : Prop
  courtDirectsWhoMustRefundStatePaidCosts : Prop

def ECSPStateCostAllocationValid
    (f : ECSPCostAllocationFacts) : Prop :=
  f.complainantMeansAndCircumstancesInquiredInto →
    (f.courtOrdersStatePaymentWithinAvailableResources →
      f.courtDirectsWhoMustRefundStatePaidCosts)

theorem ecsp_state_refund_direction_follows_state_payment
    (f : ECSPCostAllocationFacts)
    (h : ECSPStateCostAllocationValid f)
    (inquiry : f.complainantMeansAndCircumstancesInquiredInto)
    (statePayment : f.courtOrdersStatePaymentWithinAvailableResources) :
    f.courtDirectsWhoMustRefundStatePaidCosts :=
  h inquiry statePayment

/-- R.3283 is a dated ministerial determination, not a timeless literal.
The Gazette sets R200 from the commencement/effective date recorded here;
later supersession must be checked separately. -/
structure WeaponValueDetermination where
  amountRand : Nat
  effectiveFrom : StatutoryCalendarDate
  enablingParagraph : String
  deriving Repr

def r3283WeaponValueDetermination : WeaponValueDetermination :=
  ⟨200,⟨2023,4,14⟩,"s 9(3), proviso (i)"⟩

theorem r3283_determination_value_and_effective_date :
    r3283WeaponValueDetermination.amountRand = 200 ∧
    r3283WeaponValueDetermination.effectiveFrom = ⟨2023,4,14⟩ := by decide

/-- Section 5B(9): the reasonable compensation tariff notice must be
attributable to the section 1 Minister. The R.3281 schedule is kept as the
dated instrument payload; reasonableness remains an explicit assessment
rather than being inferred merely from the gazetted amounts. -/
structure Section5BMinisterialTariffDefinitionLink where
  qualification : MinisterQualification
  ministerIdentity : Nat
  noticeIssuerIdentity : Nat
  noticeDate : ResponsibilityDate
  ministerialPortfolio : DomesticViolenceActMinister
  noticePublishedInGazette : Prop
  tariffsAreReasonable : Prop
  schedule : List ECSPTariffEntry

def Section5BMinisterialTariffDefinitionLinked
    (link : Section5BMinisterialTariffDefinitionLink) : Prop :=
  IsDvaMinister link.qualification ∧
    link.ministerialPortfolio = ministerResponsibleOn link.noticeDate ∧
    link.ministerIdentity = link.noticeIssuerIdentity ∧
    link.noticePublishedInGazette ∧
    link.tariffsAreReasonable ∧
    link.schedule = ecspTariffSchedule

theorem section5b_tariff_notice_requires_statutory_minister
    (link : Section5BMinisterialTariffDefinitionLink)
    (h : Section5BMinisterialTariffDefinitionLinked link) :
    IsDvaMinister link.qualification :=
  h.1

theorem section5b_tariff_notice_requires_same_minister_identity
    (link : Section5BMinisterialTariffDefinitionLink)
    (h : Section5BMinisterialTariffDefinitionLinked link) :
    link.ministerIdentity = link.noticeIssuerIdentity :=
  h.2.2.1

/-- Section 9(3)(b)(i): the amount used for the low-value forfeiture ground
must be the amount determined by the section 1 Minister in the Gazette.
The court's strict-below assessment and independent forfeiture grounds remain
separate in Sanctions.lean. -/
structure Section9MinisterWeaponValueDefinitionLink where
  qualification : MinisterQualification
  ministerIdentity : Nat
  determinationIssuerIdentity : Nat
  determinationDate : ResponsibilityDate
  ministerialPortfolio : DomesticViolenceActMinister
  determinationPublishedInGazette : Prop
  determination : WeaponValueDetermination

def Section9MinisterWeaponValueDefinitionLinked
    (link : Section9MinisterWeaponValueDefinitionLink) : Prop :=
  IsDvaMinister link.qualification ∧
    link.ministerialPortfolio = ministerResponsibleOn link.determinationDate ∧
    link.ministerIdentity = link.determinationIssuerIdentity ∧
    link.determinationPublishedInGazette ∧
    link.determination = r3283WeaponValueDetermination

theorem section9_weapon_value_determination_requires_statutory_minister
    (link : Section9MinisterWeaponValueDefinitionLink)
    (h : Section9MinisterWeaponValueDefinitionLinked link) :
    IsDvaMinister link.qualification :=
  h.1

theorem section9_weapon_value_determination_requires_same_minister_identity
    (link : Section9MinisterWeaponValueDefinitionLink)
    (h : Section9MinisterWeaponValueDefinitionLinked link) :
    link.ministerIdentity = link.determinationIssuerIdentity :=
  h.2.2.1

/-- The section 19(1) regulation-making power is discretionary. This fact
record identifies the statutory matter and maker only when regulations are
actually made under that subsection; the linked predicate does not require
the Minister to exercise the power. The separate s 19(2) submission and
finance-consultation conditions are not collapsed into this actor link. -/
inductive Section19RegulationMatter
  | prescribedForm
  | stateFinancialAssistance
  | legalAid
  | otherMatterRequiredToBePrescribed
  | otherNecessaryOrExpedientMatter
  deriving DecidableEq, Repr

structure Section19MinisterialRegulationMakerFacts where
  regulationMadeUnderSection19_1 : Prop
  regulationMakerIdentity : Option Nat
  regulationDate : ResponsibilityDate
  ministerialPortfolio : DomesticViolenceActMinister
  matter : Section19RegulationMatter

structure Section19MinisterRegulationDefinitionLink where
  qualification : MinisterQualification
  qualificationIdentity : Nat
  facts : Section19MinisterialRegulationMakerFacts

def Section19MinisterRegulationDefinitionLinked
    (link : Section19MinisterRegulationDefinitionLink) : Prop :=
  link.facts.regulationMadeUnderSection19_1 →
    (link.facts.regulationMakerIdentity = some link.qualificationIdentity ∧
      IsDvaMinister link.qualification ∧
      link.facts.ministerialPortfolio =
        ministerResponsibleOn link.facts.regulationDate)

theorem section19_regulation_making_requires_statutory_minister
    (link : Section19MinisterRegulationDefinitionLink)
    (h : Section19MinisterRegulationDefinitionLinked link)
    (hMade : link.facts.regulationMadeUnderSection19_1) :
    IsDvaMinister link.qualification :=
  (h hMade).2.1

theorem section19_regulation_making_requires_same_minister_identity
    (link : Section19MinisterRegulationDefinitionLink)
    (h : Section19MinisterRegulationDefinitionLinked link)
    (hMade : link.facts.regulationMadeUnderSection19_1) :
    link.facts.regulationMakerIdentity = some link.qualificationIdentity :=
  (h hMade).1

end DomesticViolenceAct
