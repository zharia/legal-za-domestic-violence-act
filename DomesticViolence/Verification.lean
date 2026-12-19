import DomesticViolence
import DomesticViolence.ClerkDirectives

namespace DomesticViolenceAct

/-- Regression: all sixteen statutory violence forms are represented. -/
example : violenceForms.length = 16 := violenceForms_count

/-- Regression: the order-term vocabulary remains enumerated and finite. -/
example : orderTerms.length = 15 := orderTerms_count

/-- Regression: inserted section 6A is mapped to the repository domain. -/
example : domainForInsertedLabel "6A" = some .integratedRepository := by decide

/-- Regression: the source's section 6A commencement caveat is preserved. -/
example : SourceSection6AStatus = .awaitingProclamation := rfl

/-- Regression: order effectiveness requires both issuance and respondent service. -/
example (o : ProtectionOrder) (h : o.effective) :
    o.issued ∧ o.respondentServed := order_effect_requires_issue_and_service o h

/-- Regression: an appeal is not itself a stay of execution. -/
example (a : AppealState) (hAppeal : a.appealNoted)
    (hNoStayOrder : ¬ a.executionSuspendedBySeparateCourtOrder) :
    ¬ AppealAloneSuspendsExecution a :=
  no_automatic_appeal_stay a hAppeal hNoStayOrder

/-- Whole-Act inventory: every principal and inserted component plus Schedule. -/
example : allActComponents.length = 35 := all_act_components_count

/-- Every component has a subsection register, including unnumbered provisions. -/
example : subsectionCoverage.length = 35 := by decide

/-- The statutory rule catalogue is substantive, not an empty section index. -/
example : wholeActRules.length > 80 := whole_act_rule_catalogue_nonempty

/-- The four Schedule amendments are represented independently. -/
example : scheduleAmendments.length = 4 := schedule_amendments_count

/-- The source's external-law dependencies are enumerated. -/
example : externalStatuteDependencies.length > 20 := by decide

/-- Section 3A safeguards are conjunctive. -/
example (e : EvidenceEntryAssessment) (h : EvidenceEntryCompliant e) :
    e.reportedPhysicalViolenceOffence ∧ e.reasonableSuspicionAssessment.Determined ∧
    e.reasonableSuspicionAssessment.decisionMaker = .sapsMember ∧
    e.audibleDemandMade ∧ e.purposeAnnounced ∧
    e.forceNecessityAssessment.Determined ∧
    e.forceNecessityAssessment.decisionMaker = .sapsMember := h

/-- Section 2A functionary and section 2B adult reports have separate triggers. -/
example (r : FunctionaryReportAssessment) (h : FunctionaryReportCompliant r) :
    r.reporterIsFunctionary ∧
    r.obtainedInCourseOfDuties ∧
    r.informationEvaluated ∧
    r.reasonableGroundsBeliefOrSuspicion.FunctionaryDetermined ∧
    r.reportCompletedWithoutDelay ∧
    r.prescribedFormUsed ∧ r.reasonsRecorded ∧
    r.submittedInPrescribedManner ∧ r.riskAssessmentConducted :=
  section2a_compliance_requires_all_mandatory_steps r h

/-- Section 2A: functionary reporting requires evaluation, reasonable grounds,
a prompt prescribed report, reasons, submission and risk assessment. -/
example (f : Section2AReportFacts) (h : Section2ACompliant f) :
    f.reporterIsFunctionary ∧ f.informationEvaluated ∧
    f.reasonableGroundsBeliefOrSuspicion.FunctionaryDetermined ∧ f.reportCompletedWithoutDelay ∧
    f.prescribedFormUsed ∧ f.reasonsRecorded ∧
    f.submittedInPrescribedManner ∧ f.riskAssessmentConducted := by
  exact ⟨h.1,h.2.2.1,h.2.2.2.1,h.2.2.2.2.1,h.2.2.2.2.2.1,
    h.2.2.2.2.2.2.1,h.2.2.2.2.2.2.2.1,h.2.2.2.2.2.2.2.2⟩

/-- Section 2B: adult reporting is a residual route, separate from s 2A. -/
example (f : Section2BReportFacts) (h : Section2BCompliant f) :
    f.notSection2AFunctionaryCircumstances ∧ f.reporterIsAdult :=
  section2b_compliance_requires_residual_adult_route f h

/-- Section 2B's prescribed form, reasons and submission are independently
required by the reporting procedure. -/
example (f : Section2BReportFacts) (h : Section2BCompliant f) :
    f.prescribedFormUsed ∧ f.reasonsRecorded ∧ f.submittedInPrescribedManner :=
  section2b_compliance_requires_form_reasons_and_submission f h

/-- Section 2B's unqualified knowledge alternative does not acquire a
reasonable-grounds condition from the adjacent belief/suspicion alternatives. -/
example :
    Section2BReportingEpistemicTrigger
      { notSection2AFunctionaryCircumstances := True
        reporterIsAdult := True
        protectedClass := .child
        knows := True
        reasonableGroundsAssessment := {
          basis := {
            evidenceSourceIdentified := False
            factsAvailableAtDecision := False
            relevantFactorsConsidered := False
            reasonsRecorded := False }
          decisionMaker := .adultReporter
          beliefOnReasonableGrounds := False
          suspicionOnReasonableGrounds := False }
        reportMadeAsSoonAsPossible := True
        prescribedFormUsed := True
        reasonsRecorded := True
        recipient := .socialWorker
        submittedInPrescribedManner := True } := by
  exact Or.inl True.intro

/-- Belief and suspicion alternatives require their own reasonable-grounds
inputs; absent knowledge, neither is inferred. -/
example :
    ¬ Section2BReportingEpistemicTrigger
      { notSection2AFunctionaryCircumstances := True
        reporterIsAdult := True
        protectedClass := .olderPerson
        knows := False
        reasonableGroundsAssessment := {
          basis := {
            evidenceSourceIdentified := False
            factsAvailableAtDecision := False
            relevantFactorsConsidered := False
            reasonsRecorded := False }
          decisionMaker := .adultReporter
          beliefOnReasonableGrounds := False
          suspicionOnReasonableGrounds := False }
        reportMadeAsSoonAsPossible := False
        prescribedFormUsed := False
        reasonsRecorded := False
        recipient := .sapsMember
        submittedInPrescribedManner := False } := by
  simp [Section2BReportingEpistemicTrigger,
    ReasonableGroundsAssessment.AdultReporterDetermined]


/-- Section 2A reasonable grounds must be assessed by the functionary,
not supplied by an unrelated actor. -/
example :
    ¬ ReasonableGroundsAssessment.FunctionaryDetermined
      { basis := {
          evidenceSourceIdentified := True
          factsAvailableAtDecision := True
          relevantFactorsConsidered := True
          reasonsRecorded := True }
        decisionMaker := .adultReporter
        beliefOnReasonableGrounds := True
        suspicionOnReasonableGrounds := False } := by
  simp [ReasonableGroundsAssessment.FunctionaryDetermined]

/-- Section 2B belief/suspicion thresholds must be attributed to the adult
reporter; a functionary's assessment cannot satisfy the residual route. -/
example :
    ¬ Section2BReportingEpistemicTrigger
      { notSection2AFunctionaryCircumstances := True
        reporterIsAdult := True
        protectedClass := .child
        knows := False
        reasonableGroundsAssessment := {
          basis := {
            evidenceSourceIdentified := True
            factsAvailableAtDecision := True
            relevantFactorsConsidered := True
            reasonsRecorded := True }
          decisionMaker := .functionary
          beliefOnReasonableGrounds := False
          suspicionOnReasonableGrounds := True }
        reportMadeAsSoonAsPossible := False
        prescribedFormUsed := False
        reasonsRecorded := False
        recipient := .socialWorker
        submittedInPrescribedManner := False } := by
  simp [Section2BReportingEpistemicTrigger,
    ReasonableGroundsAssessment.AdultReporterDetermined]

/-- Either belief or suspicion on reasonable grounds can independently
satisfy the reporter-attributed threshold. -/
example :
    ReasonableGroundsAssessment.FunctionaryDetermined
      { basis := {
          evidenceSourceIdentified := False
          factsAvailableAtDecision := False
          relevantFactorsConsidered := False
          reasonsRecorded := False }
        decisionMaker := .functionary
        beliefOnReasonableGrounds := False
        suspicionOnReasonableGrounds := True } := by
  simp [ReasonableGroundsAssessment.FunctionaryDetermined]


/-- The residual adult route accepts a belief or suspicion only when the
adult reporter is the decision-maker. -/
example :
    ReasonableGroundsAssessment.AdultReporterDetermined
      { basis := {
          evidenceSourceIdentified := False
          factsAvailableAtDecision := False
          relevantFactorsConsidered := False
          reasonsRecorded := False }
        decisionMaker := .adultReporter
        beliefOnReasonableGrounds := True
        suspicionOnReasonableGrounds := False } := by
  simp [ReasonableGroundsAssessment.AdultReporterDetermined]

/-- The section 2B offence is confined to failure to report when the statutory
adult-reporting trigger applies; a criminal finding is not inferred. -/
example (f : Section2BReportFacts) (h : Section2BFailureOffence f) :
    f.notSection2AFunctionaryCircumstances ∧ f.reporterIsAdult ∧
    Section2BReportingEpistemicTrigger f ∧
    ¬ f.reportMadeAsSoonAsPossible :=
  section2b_failure_offence_requires_trigger_and_omission f h

/-- Section 3(1): discretionary arrest requires attendance at the incident
scene, reasonable suspicion, and an offence under any law. -/
example (f : Section3ArrestFacts) (h : Section3MayArrest f) :
    f.attendsSceneOfDomesticViolence ∧
      f.reasonableSuspicionAssessment.decisionMaker = .peaceOfficer ∧
      f.reasonableSuspicionAssessment.reasonableSuspicionFound ∧
      f.offenceUnderAnyLaw := by
  exact ⟨h.2.1,h.2.2.1,h.2.2.2.1,h.2.2.2.2⟩

/-- Section 3(2): mandatory arrest has the distinct reasonable-belief and
violence-element threshold. -/
example (f : Section3ArrestFacts) (h : Section3MustArrest f) :
    f.reasonableGroundsBeliefAssessment.decisionMaker = .peaceOfficer ∧
      f.reasonableGroundsBeliefAssessment.reasonableBeliefFound ∧
      f.offenceContainsElementOfViolenceAgainstComplainant :=
  section3_mandatory_arrest_requires_violence_offence f h


/-- Section 3(1): reasonable suspicion is the attending peace officer's
assessment, not a reporter's or another actor's conclusion. -/
example :
    ¬ Section3MayArrest
      { peaceOfficer := True
        attendsSceneOfDomesticViolence := True
        respondentAtScene := False
        reasonableSuspicionAssessment := {
          basis := {
            evidenceSourceIdentified := True
            factsAvailableAtDecision := True
            relevantFactorsConsidered := True
            reasonsRecorded := True }
          decisionMaker := .adultReporter
          reasonableSuspicionFound := True }
        reasonableGroundsBeliefAssessment := {
          basis := {
            evidenceSourceIdentified := False
            factsAvailableAtDecision := False
            relevantFactorsConsidered := False
            reasonsRecorded := False }
          decisionMaker := .peaceOfficer
          reasonableBeliefFound := False }
        offenceUnderAnyLaw := True
        offenceContainsElementOfViolenceAgainstComplainant := False } := by
  simp [Section3MayArrest]

/-- Section 3(2): the mandatory reasonable-belief assessment must also be
made by the attending peace officer. -/
example :
    ¬ Section3MustArrest
      { peaceOfficer := True
        attendsSceneOfDomesticViolence := True
        respondentAtScene := True
        reasonableSuspicionAssessment := {
          basis := {
            evidenceSourceIdentified := False
            factsAvailableAtDecision := False
            relevantFactorsConsidered := False
            reasonsRecorded := False }
          decisionMaker := .peaceOfficer
          reasonableSuspicionFound := False }
        reasonableGroundsBeliefAssessment := {
          basis := {
            evidenceSourceIdentified := True
            factsAvailableAtDecision := True
            relevantFactorsConsidered := True
            reasonsRecorded := True }
          decisionMaker := .adultReporter
          reasonableBeliefFound := True }
        offenceUnderAnyLaw := True
        offenceContainsElementOfViolenceAgainstComplainant := True } := by
  simp [Section3MustArrest]

/-- A non-SAPS peace officer's section 3(3) medical-arrangement duty is
triggered by necessity, not made unconditional. -/
example (f : Section3AssistanceFacts) (h : Section3AssistanceCompliant f)
    (necessary : f.medicalAttentionNecessary) :
    f.medicalArrangementsMade :=
  section3_non_saps_medical_duty_is_conditional f h necessary

/-- Section 3A is limited to the physical-violence offence report and the
reasonable suspicion of an information-holder in a private residence. -/
example (f : Section3AEntryFacts) (h : Section3AMayEnter f) :
    f.reportReceived ∧ f.allegedOffenceContainsPhysicalViolenceElement ∧
    (f.reasonableSuspicionAssessment.Determined ∧
      f.reasonableSuspicionAssessment.decisionMaker = .sapsMember) :=
  ⟨h.2.1,h.2.2.1,⟨h.2.2.2.2.1,h.2.2.2.2.2.1⟩⟩

/-- Section 3A requires an audible demand and notice of purpose. -/
example (f : Section3AEntryFacts) (h : Section3AEntryProcedureCompliant f) :
    f.audibleDemandForAdmission ∧ f.purposeOfEntryNotified := ⟨h.1,h.2.1⟩

/-- Force following refusal is constrained by reasonable necessity. -/
example (f : Section3AEntryFacts) (h : Section3AEntryProcedureCompliant f)
    (refused : f.occupierRefusedAdmission) (used : f.forceUsed) :
    (f.forceNecessityAssessment.Determined ∧
      f.forceNecessityAssessment.decisionMaker = .sapsMember) :=
  section3a_force_is_limited_by_necessity f h refused used

/-- Jurisdiction uses any one of the three statutory connecting factors. -/
example (j : JurisdictionAssessment) (h : CourtHasSection12Jurisdiction j) :
    j.complainantConnection ∨ j.respondentConnection ∨ j.causeOfActionConnection := h

/-- The Act's delegated regulations are part of the formalisation scope. -/
example : regulationRegister.length = 37 := regulation_register_count

/-- Original regulation forms plus the separately numbered 2025 Form 6A. -/
example : prescribedForms.length = 43 := prescribed_forms_count

/-- The 2025 amendment protects the complainant's personal particulars from service. -/
example (f : Form6InformationHandling) (h : Form6HandlingCompliant f) :
    ¬ f.form6AServedOnRespondent := form6a_must_not_be_served f h

/-- Electronic oath administration follows document signature. -/
example (s : ElectronicOathSequence) (h : ElectronicOathCompliant s) :
    s.documentSignedFirst := electronic_oath_requires_prior_signature s h

/-- The preamble's interpretive principles are explicitly represented. -/
example : preamblePrinciples.length = 5 := preamble_principles_count

/-- Every distinct statutory penalty band has a typed ceiling profile. -/
example : penaltyProfiles.length = 9 := penalty_profiles_count

/-- Section 19A's 12-month deadline is represented in calendar months. -/
example (d : ParliamentaryInstrumentDeadline)
    (h : InstrumentSubmittedWithinTwelveMonths d) :
    d.monthsFromAssent ≤ 12 := parliamentary_submission_twelve_month_limit d h

/-- Dangerous-object forfeiture remains a judicial discretion on statutory grounds. -/
example (d : DangerousObjectDisposition) (h : CourtMayOrderForfeiture d) :
    BelowGazettedWeaponValueThreshold d ∨
    d.noReturnOrderedWithinTwelveMonths ∨
    d.forfeitureNecessaryForSafety := forfeiture_requires_one_statutory_ground d h

/-- Regression: the 2023 gazetted value is R200. -/
example : weaponForfeitureValueThresholdRand = 200 :=
  r3283_weapon_value_threshold_is_200_rand


/-- Representative applications require an eligible applicant and written
consent or one of the exact statutory exceptions. -/
example (f : RepresentativeApplicationFacts)
    (h : RepresentativeApplicationPermitted f) :
    f.applicantIsFunctionary ∨
      ∃ a, f.applicantMaterialInterestAssessment = some a ∧ a.Determined :=
  representative_application_requires_eligible_applicant f h

example (f : RepresentativeApplicationFacts)
    (h : RepresentativeApplicationPermitted f) :
    f.writtenConsentOfComplainant ∨
      (f.complainantIsChild ∧
        ∃ a, f.childBestInterestsAssessment = some a ∧ a.Determined) ∨
      ∃ a, f.inabilityToConsentJudicialOpinion = some a ∧ a.Determined :=
  representative_application_requires_consent_or_statutory_exception f h

/-! ## Evidence-backed open-textured standards -/

example :
    RepresentativeApplicationPermitted
      { applicantIsFunctionary := False
        applicantMaterialInterestAssessment := some
          { basis :=
              { evidenceSourceIdentified := True
                factsAvailableAtDecision := True
                relevantFactorsConsidered := True
                reasonsRecorded := True }
            assessedBy := .applicant
            interestRelatesToComplainantWellbeing := True
            assessmentConcludesMaterialInterest := True }
        writtenConsentOfComplainant := True
        complainantIsChild := False
        childBestInterestsAssessment := none
        inabilityToConsentJudicialOpinion := none } := by
  simp [RepresentativeApplicationPermitted, MaterialInterestAssessment.Determined]

example :
    RepresentativeApplicationPermitted
      { applicantIsFunctionary := True
        applicantMaterialInterestAssessment := none
        writtenConsentOfComplainant := False
        complainantIsChild := True
        childBestInterestsAssessment := some
          { basis :=
              { evidenceSourceIdentified := True
                factsAvailableAtDecision := True
                relevantFactorsConsidered := True
                reasonsRecorded := False }
            decisionMaker := .court
            courtDeterminesBestInterests := True }
        inabilityToConsentJudicialOpinion := none } := by
  simp [RepresentativeApplicationPermitted, BestInterestsAssessment.Determined]

example :
    RepresentativeApplicationPermitted
      { applicantIsFunctionary := True
        applicantMaterialInterestAssessment := none
        writtenConsentOfComplainant := False
        complainantIsChild := False
        childBestInterestsAssessment := none
        inabilityToConsentJudicialOpinion := some
          { basis :=
              { evidenceSourceIdentified := True
                factsAvailableAtDecision := True
                relevantFactorsConsidered := True
                reasonsRecorded := True }
            decisionMaker := .court
            courtIsOfOpinionUnableToConsent := True } } := by
  simp [RepresentativeApplicationPermitted, JudicialOpinionAssessment.Determined]

example :
    ¬ MaterialInterestAssessment.Valid
      { basis :=
          { evidenceSourceIdentified := False
            factsAvailableAtDecision := True
            relevantFactorsConsidered := True
            reasonsRecorded := False }
        assessedBy := .applicant
        interestRelatesToComplainantWellbeing := True
        assessmentConcludesMaterialInterest := True } := by
  simp [MaterialInterestAssessment.Valid, MaterialInterestAssessment.Determined,
    OpenTexturedEvidenceBasis.Supported]

example :
    ¬ BestInterestsAssessment.Valid
      { basis :=
          { evidenceSourceIdentified := True
            factsAvailableAtDecision := True
            relevantFactorsConsidered := True
            reasonsRecorded := True }
        decisionMaker := .applicant
        courtDeterminesBestInterests := True } := by
  simp [BestInterestsAssessment.Valid, BestInterestsAssessment.Determined,
    OpenTexturedEvidenceBasis.Supported]

example :
    ¬ JudicialOpinionAssessment.Valid
      { basis :=
          { evidenceSourceIdentified := True
            factsAvailableAtDecision := True
            relevantFactorsConsidered := True
            reasonsRecorded := True }
        decisionMaker := .applicant
        courtIsOfOpinionUnableToConsent := True } := by
  simp [JudicialOpinionAssessment.Valid, JudicialOpinionAssessment.Determined,
    OpenTexturedEvidenceBasis.Supported]

example :
    ¬ ReasonablenessAssessment.Valid
      { basis :=
          { evidenceSourceIdentified := False
            factsAvailableAtDecision := True
            relevantFactorsConsidered := True
            reasonsRecorded := False }
        decisionMaker := .sapsMember
        reasonablyPossible := False } := by
  simp [ReasonablenessAssessment.Valid, ReasonablenessAssessment.Determined,
    OpenTexturedEvidenceBasis.Supported]

/-- A close relationship must be assessed by the court and share a residence. -/
example (e : DomesticRelationshipEvidence)
    (h : DomesticRelationshipEstablished e)
    (hr : e.route = .closeRelationshipAndSharedResidence) :
    e.courtConsidersCloseRelationship ∧ e.sharedOrFormerlySharedResidence :=
  close_relationship_route_requires_court_assessment_and_shared_residence e h hr


/-- Section 18B has nine mandatory subject clusters including disciplinary safeguards. -/
example : section18BRequiredSubjects.length = 9 := section18b_subjects_count

/-- Section 18B directives cannot take effect without prior parliamentary submission. -/
example (f : Section18BIssuanceFacts) (h : Section18BIssuanceValid f) :
    f.submittedToParliamentBeforeTakingEffect :=
  valid_section18b_issuance_requires_prior_parliamentary_submission f h


/-- An advanced electronic signature qualifies only when it satisfies the
incorporated ECT Act definition. -/
example (s : RegulatorySignature)
    (h : QualifiesAsSignUnderRegulation1 s)
    (hk : s.kind = .advancedElectronicSignatureUnderECTA) :
    s.advancedSignatureMeetsECTADefinition :=
  advanced_signature_requires_ecta_definition s h hk


/-- R.7372 requires a signature to be affixed or appended; a detached
mark alone does not satisfy the regulatory definition. -/
example (s : RegulatorySignature)
    (hNoAffixing : ¬ s.affixedOrAppended) :
    ¬ QualifiesAsSignUnderRegulation1 s := by
  intro h
  exact hNoAffixing h.1

/-- Every Form 6A field is classified as office-use-only and not for
service on the respondent. -/
example :
    form6AFields.all (fun f =>
      decide (f.privacy = .officeUseOnlyNotForRespondentService)) = true := by
  decide

example : Form6AField.representativeSurname.applicability =
    .representativeApplication := rfl

example : Form6AField.writtenConsentAttached.applicability =
    .writtenConsentObtained := rfl

example : Form6AField.consentExceptionUnconscious.applicability =
    .consentExceptionApplies := rfl

example : Form6AField.witnessNameAndContactDetails.applicability =
    .witnessesAvailable := rfl

example : Form6AField.complainantIdentityNumberOrDateOfBirth.dataType =
    .identityNumberOrDateOfBirth := rfl

example : Form6AField.complainantHomeOrTemporaryAddress.dataType =
    .postalAddress := rfl

example : Form6AField.writtenConsentAttached.dataType =
    .attachment := rfl

example : Form6AField.affectedPersonNameAgeAndRelationship.dataType =
    .personAgeRelationshipRow := rfl

example : Form6AField.witnessNameAndContactDetails.dataType =
    .witnessContactRow := rfl

example : Form6AField.deponentSignatureThumbprintOrMarkWitnessed.dataType =
    .signatureThumbprintOrMark := rfl

/-- Form 6A's current field inventory is explicit and finite. -/
example : form6AFields.length = 53 := form6a_field_inventory_count

example : Form6AField.representativeSurname.group =
    .representativeParticulars := rfl

example : Form6AField.writtenConsentAttached.group =
    .consentAndCapacityDeclaration := rfl

example : Form6AField.complainantOrRepresentativeSignature.group =
    .executionAndCommissioning := rfl


/-- Section 17(1)(d) requires a qualifying affidavit or application
declaration, wilfulness and materiality. -/
example (f : FalseStatementOffenceFacts)
    (h : FalseStatementOffenceConstituted f) :
    (f.affidavitUnderSection8_4_a ∨
      f.declarationRelatingToApplicationUnderAct) ∧
    f.statementMadeWilfully ∧ f.statementFalseInMaterialRespect := h

example (f : FalseStatementOffenceFacts)
    (h : ¬ f.statementMadeWilfully) :
    ¬ FalseStatementOffenceConstituted f :=
  innocent_false_statement_is_not_this_offence f h

example (f : FalseStatementOffenceFacts)
    (h : ¬ f.statementFalseInMaterialRespect) :
    ¬ FalseStatementOffenceConstituted f :=
  immaterial_false_statement_is_not_this_offence f h


/-- Section 19A's operative dates are explicit calendar dates, not
a 365-day approximation. -/
example : section19ASubmissionDeadline = ⟨2023, 1, 25⟩ := rfl

example : section19AFailureReportDeadline = ⟨2023, 2, 28⟩ := rfl

/-- Late submission and subsequent issue/making may preserve the instrument's
validity but do not establish that the original twelve-month deadline was met. -/
example (f : Section19AComplianceFacts)
    (h : LateInstrumentValidlyCompleted f) :
    f.laterSubmittedToParliament ∧ f.laterIssuedOrMade := h

example (f : Section19AComplianceFacts)
    (hLate : f.laterSubmittedToParliament)
    (hNotTimely : ¬ f.submittedToParliamentWithinTwelveMonths) :
    f.laterSubmittedToParliament ∧
      ¬ f.submittedToParliamentWithinTwelveMonths :=
  ⟨hLate, hNotTimely⟩

example : Form6AField.consentExceptionUnconscious.group =
    .consentAndCapacityDeclaration := rfl

example : Form6AField.deponentObjectionToOathAnswer.group =
    .executionAndCommissioning := rfl

example : Form6AField.witnessNameAndContactDetails.multiplicity =
    .fixedRowsTwo := rfl


example : form6AFields.all (fun f =>
    decide (f.group = .complainantParticulars ∨
      f.group = .representativeParticulars ∨
      f.group = .consentAndCapacityDeclaration ∨
      f.group = .affectedPersons ∨
      f.group = .witnesses ∨
      f.group = .executionAndCommissioning)) = true :=
  form6a_inventory_fields_have_classified_group


example : Section19AInstrument.section18ADirectives.responsibleOffice =
    .directorGeneralJustice := section19a_18a_responsibility

example : Section19AInstrument.section18BDirectives.responsibleOffice =
    .fiveDepartmentDirectorsGeneral := section19a_18b_responsibility

example : Section19AInstrument.implementationRegulations.responsibleOffice =
    .ministerResponsibleForJustice := section19a_regulation_responsibility


example : section18BRequiredCabinetPortfolios.length = 7 :=
  section18b_required_cabinet_portfolios_count

example (f : Section18BIssuanceFacts) (h : Section18BIssuanceValid f) :
    Section18BCabinetConsultationComplete f :=
  section18b_valid_issuance_includes_all_cabinet_consultations f h

example (f : Section18BIssuanceFacts) (h : Section18BIssuanceValid f) :
    f.directorGeneralJusticeConsulted ∧
    f.nationalDirectorPublicProsecutionsConsulted ∧
    f.nationalCommissionerSAPSConsulted := by
  exact ⟨section18b_valid_issuance_includes_justice_dg_consultation f h,
    section18b_valid_issuance_includes_ndpp_consultation f h,
    section18b_valid_issuance_includes_saps_commissioner_consultation f h⟩


example : section18PrincipalActCommencementDate = ⟨1999, 12, 15⟩ ∧
    section18FirstSubmissionDeadline = ⟨2000, 6, 15⟩ :=
  section18_first_submission_dates

example (f : Section18ReportingFacts)
    (h : Section18FirstSubmissionsCompliant f) :
    f.initialNdppPolicyAndDirectivesSubmittedBy15June2000 ∧
      f.initialSapsInstructionsSubmittedBy15June2000 :=
  section18_first_submissions_require_both_policy_and_saps_instructions f h

example (f : Section18ReportingFacts)
    (h : Section18SixMonthlyReportingCompliant f) :
    f.secretariatReportsSubmittedEverySixMonths ∧
      f.sapsReportsSubmittedEverySixMonths :=
  section18_reporting_requires_six_monthly_secretariat_and_saps_reports f h


example (coverage : Section18BDirectiveCoverage)
    (h : Section18BSubjectCoverageComplete coverage)
    (subject : Section18BSubject)
    (hRequired : subject ∈ section18BRequiredSubjects) :
    subject ∈ coverage.subjectsIncluded :=
  complete_section18b_coverage_includes_each_required_subject
    coverage h subject hRequired


example (issuance : Section18BIssuanceFacts)
    (coverage : Section18BDirectiveCoverage)
    (h : Section18BDirectiveSetCompliant issuance coverage) :
    Section18BIssuanceValid issuance :=
  compliant_section18b_directive_set_has_valid_issuance issuance coverage h

example (issuance : Section18BIssuanceFacts)
    (coverage : Section18BDirectiveCoverage)
    (h : Section18BDirectiveSetCompliant issuance coverage) :
    Section18BSubjectCoverageComplete coverage :=
  compliant_section18b_directive_set_covers_all_required_subjects issuance coverage h


/-- Proclamation 199 of 2024 is represented as an effective-dated transfer
of executive responsibility, not as an amendment to statutory duties. -/
example : ministerialResponsibilityHistory.length = 2 :=
  ministerial_responsibility_history_has_two_intervals

example :
    ministerialResponsibilityHistory[1]?.map
      MinisterialResponsibilityInterval.minister =
        some .justiceAndConstitutionalDevelopment :=
  post_2024_responsible_minister_is_justice_constitutional_development


/-- Current Justice forms index: public-facing and court-issued forms are
separate classes; Form 6A is office-use-only. -/
example : publicFacingFormLabels.length = 19 := by decide
example : courtOfficialFormLabels.length = 23 := by decide
example : formPublicationClass "Form 6A" =
    some .officeUseOnlyAttachment := by decide
example : prescribedForms.all
    (fun f => (formPublicationClass f.label).isSome) = true := by decide

/-- Proclamation 199 of 2024 transfer is effective from 19 June 2024,
the date the President assumed office, not its Gazette publication date. -/
example : ministerialTransferEffectiveDate = ⟨2024,6,19⟩ := rfl
example : ministerResponsibleOn ⟨2024,6,18⟩ =
    .justiceAndCorrectionalServices := by decide
example : ministerResponsibleOn ⟨2024,6,19⟩ =
    .justiceAndConstitutionalDevelopment := by decide
example : ministerResponsibleOn ⟨2026,12,19⟩ =
    .justiceAndConstitutionalDevelopment := by decide



/-- R.3364 metadata and the 21-topic contents index agree. -/
example : nationalInstruction7Topics.length = 21 :=
  national_instruction_7_topics_count
example : revisedNationalInstruction7.numberedTopics =
    nationalInstruction7Topics.length :=
  national_instruction_7_metadata_matches_topic_index


/-- Section 18(1): a protected prosecution refusal requires valid DPP
authorisation or a written DPP designation for a senior member. -/
example (p : Section18ProtectedProsecution)
    (hAction : Section18ActionProhibited p .refuseToInstituteProsecution)
    (a : Option Section18Authorisation)
    (hPermitted : Section18DecisionPermitted p
      .refuseToInstituteProsecution a) :
    ∃ auth, a = some auth ∧ auth.Valid :=
  protected_refusal_requires_authorisation p hAction a hPermitted

/-- Section 18(1): withdrawal of a charge is subject to the same gate. -/
example (p : Section18ProtectedProsecution)
    (hAction : Section18ActionProhibited p .withdrawCharge)
    (a : Option Section18Authorisation)
    (hPermitted : Section18DecisionPermitted p .withdrawCharge a) :
    ∃ auth, a = some auth ∧ auth.Valid :=
  protected_withdrawal_requires_authorisation p hAction a hPermitted

/-- Continuing a prosecution is not the refusal/withdrawal prohibited action. -/
example (p : Section18ProtectedProsecution) :
    ¬ Section18ActionProhibited p .continueProsecution :=
  no_section18_gate_for_continuation p


/-- The section 17(1)(a) limb is independently protected without importing
the aggravating alternatives that qualify the other-offence limb. -/
def section18TestAggravatingNone : Section18AggravatingFacts :=
  ⟨False, False, False⟩

def section18TestS17Offence : Section18ProtectedProsecution :=
  ⟨.contraventionOfSection17_1_a, False, section18TestAggravatingNone⟩

example : section18TestS17Offence.Qualifies := by
  simp [Section18ProtectedProsecution.Qualifies, section18TestS17Offence]

/-- An unrelated offence without a domestic-relationship nexus is not
brought within section 18(1) merely by an aggravating fact. -/
def section18TestUnrelatedOffence : Section18ProtectedProsecution :=
  ⟨.otherOffenceAgainstPersonInDomesticRelationship, False,
    ⟨True, False, False⟩⟩

example : ¬ section18TestUnrelatedOffence.Qualifies := by
  simp [Section18ProtectedProsecution.Qualifies,
    section18TestUnrelatedOffence]

/-- An offence against a person in a domestic relationship qualifies where
the complainant or related person is threatened with a weapon. -/
def section18TestWeaponThreat : Section18ProtectedProsecution :=
  ⟨.otherOffenceAgainstPersonInDomesticRelationship, True,
    ⟨False, False, True⟩⟩

example : section18TestWeaponThreat.Qualifies := by
  simp [Section18ProtectedProsecution.Qualifies,
    section18TestWeaponThreat]


/-- Section 18(2): the NDPP's directive duty requires both consultation
stages and issuance covering offences arising from domestic violence. -/
example (f : Section18PolicyDirectiveFacts)
    (h : Section18PolicyDirectiveDutySatisfied f) :
    f.ministerConsulted ∧ f.directorsOfPublicProsecutionsConsulted :=
  section18_2_requires_both_consultation_stages f h

example (f : Section18PolicyDirectiveFacts)
    (h : Section18PolicyDirectiveDutySatisfied f) :
    f.ndppDeterminesProsecutionPolicy ∧ f.policyDirectivesIssued :=
  section18_2_requires_policy_and_directives f h

example (f : Section18PolicyDirectiveFacts)
    (h : Section18PolicyDirectiveDutySatisfied f) :
    f.directivesAddressAnyOffenceArisingFromDomesticViolenceIncident :=
  section18_2_directives_cover_domestic_violence_offences f h


/-- Section 4(1): an application is ex parte and follows the prescribed
form and manner before a court with jurisdiction. -/
example (f : Section4ApplicationFacts)
    (h : Section4ApplicationPermitted f) :
    f.exParte ∧ f.prescribedForm ∧ f.prescribedManner :=
  section4_application_requires_ex_parte_and_prescribed_process f h

/-- Section 4(2): both available relief and the criminal-complaint right
must be explained to the unrepresented applicant. -/
example (f : Section4ClerkInformationFacts)
    (hUnrepresented : f.complainantOrRepresentativeUnrepresented)
    (h : Section4ClerkInformationDuty f) :
    f.reliefExplained ∧ f.criminalComplaintRightExplained :=
  section4_unrepresented_applicant_receives_both_explanations
    f hUnrepresented h

/-- Section 4(5): urgent after-hours consideration depends on information
in the application supporting the statutory reasonable belief. -/
example (f : Section4UrgentConsiderationFacts)
    (h : Section4UrgentConsiderationGateway f) :
    f.informationContainedInApplication ∧
      f.reasonableBeliefOfHarmIfNotImmediate.Determined ∧
      f.reasonableBeliefOfHarmIfNotImmediate.decisionMaker = .court := by
  exact section4_urgent_consideration_requires_application_information f h

/-- Section 4(6): supporting affidavits are permitted, not a universal
mandatory precondition to lodging an application. -/
example (f : Section4SupportingAffidavitFacts)
    (h : Section4SupportingAffidavitPermitted f) :
    f.personHasKnowledgeOfMatter ∧ f.affidavitAccompaniesApplication := h

/-- Section 4(7): the clerk's immediate submission duty covers the
application and supporting affidavits on the ordinary filing route. -/
example (f : Section4ImmediateSubmissionFacts)
    (hOrdinary : f.ordinarySection4Lodgement)
    (h : Section4ImmediateSubmissionCompliant f) :
    f.applicationSubmittedToCourt ∧ f.supportingAffidavitsSubmitted :=
  section4_clerk_must_immediately_submit_application_and_affidavits
    f hOrdinary h


/-- Section 4A: eligibility requires a shared joint residence and preserves
the statutory filing-window distinction. -/
example (f : Section4AApplicationFacts)
    (h : Section4AApplicationPermitted f) :
    f.complainantAndRespondentShareJointResidence :=
  section4a_application_requires_joint_residence f h

/-- Section 4A(1): the selected timing window must satisfy its distinct
statutory condition. -/
example (f : Section4AApplicationFacts)
    (h : Section4AApplicationPermitted f) :
    Section4AWindowPermitted f := h.2.1

/-- Section 4A(6): both sworn residence and personal-safety grounds are
necessary before the court's discretionary notice-issuing power arises. -/
example (f : Section4ANoticeIssuanceFacts)
    (h : Section4ANoticeIssuanceGateway f) :
    f.reasonableGroundsJointResidence.CourtDetermined ∧
      f.reasonableGroundsToSuspectPersonalSafetyThreat.CourtDetermined :=
  section4a_notice_requires_both_safety_and_residence_grounds f h


/-- Section 4A(6): the court must itself reach both statutory grounds;
a complainant's or applicant's assertion cannot supply the court's finding. -/
example :
    ¬ Section4ANoticeIssuanceGateway
      { informationOnOathOrAffirmation := True
        reasonableGroundsJointResidence := {
          basis := {
            evidenceSourceIdentified := True
            factsAvailableAtDecision := True
            relevantFactorsConsidered := True
            reasonsRecorded := True }
          decisionMaker := .applicant
          reasonableBeliefFound := True }
        reasonableGroundsToSuspectPersonalSafetyThreat := {
          basis := {
            evidenceSourceIdentified := True
            factsAvailableAtDecision := True
            relevantFactorsConsidered := True
            reasonsRecorded := True }
          decisionMaker := .court
          reasonableSuspicionFound := True } } := by
  simp [Section4ANoticeIssuanceGateway,
    ReasonableBeliefAssessment.CourtDetermined,
    ReasonableSuspicionAssessment.CourtDetermined]

/-- Section 4A(6): a police officer's suspicion cannot replace the court's
reasonable-grounds suspicion finding for the notice gateway. -/
example :
    ¬ Section4ANoticeIssuanceGateway
      { informationOnOathOrAffirmation := True
        reasonableGroundsJointResidence := {
          basis := {
            evidenceSourceIdentified := True
            factsAvailableAtDecision := True
            relevantFactorsConsidered := True
            reasonsRecorded := True }
          decisionMaker := .court
          reasonableBeliefFound := True }
        reasonableGroundsToSuspectPersonalSafetyThreat := {
          basis := {
            evidenceSourceIdentified := True
            factsAvailableAtDecision := True
            relevantFactorsConsidered := True
            reasonsRecorded := True }
          decisionMaker := .peaceOfficer
          reasonableSuspicionFound := True } } := by
  simp [Section4ANoticeIssuanceGateway,
    ReasonableBeliefAssessment.CourtDetermined,
    ReasonableSuspicionAssessment.CourtDetermined]

/-- Section 4A(7)(c): where the member is prevented from seeing the
complainant, entry to communicate privately is required. -/
example (f : Section4AMonitoringTerms)
    (hEntryOrdered : f.entryActionIncludedInNotice)
    (hPrevented : f.memberPreventedFromSeeingComplainant)
    (h : Section4AMonitoringTermsCompliant f) :
    f.entryToSeeAndCommunicatePrivately :=
  section4a_entry_and_force_are_conditioned_on_prevention
    f hEntryOrdered hPrevented h

/-- Section 4A(7)(c): force actually used to overcome resistance must stay
within what is reasonably necessary; force is not modelled as mandatory. -/
example (f : Section4AMonitoringTerms)
    (hForceUsed : f.forceUsedToOvercomeResistance)
    (h : Section4AMonitoringTermsCompliant f) :
    f.entryActionIncludedInNotice ∧
      f.memberPreventedFromSeeingComplainant ∧
      f.forceWithinReasonableNecessity :=
  section4a_force_must_be_reasonably_necessary f hForceUsed h

/-- Section 4A(8): the confidential annexure is not served on the respondent. -/
example (f : Section4ANoticeServiceFacts)
    (h : Section4ANoticeServiceCompliant f) :
    ¬ f.annexureDisclosedToRespondent :=
  section4a_annexure_must_remain_withheld_from_respondent f h

/-- Section 4A(12): national instructions require consultation with the
Director-General and issuance by the National Commissioner. -/
example (f : Section4ANationalInstructionFacts)
    (h : Section4ANationalInstructionDuty f) :
    f.directorGeneralConsulted ∧ f.necessaryInstructionsIssued :=
  section4a_national_instruction_requires_consultation_and_issuance f h


/-- Section 5(1A)(a): a Family Advocate welfare investigation is
discretionary and requires circumstances permitting it and an affected child. -/
example (f : Section5FamilyAdvocateInvestigationFacts)
    (hOrder : f.courtOrdersWelfareInvestigation)
    (h : Section5FamilyAdvocateInvestigationPermitted f) :
    f.circumstancesPermit ∧ f.childAffectedByProceedings ∧
      f.MediationInCertainDivorceMattersActAppliedWithContextualChanges :=
  h hOrder

/-- Section 5(1A)(b): a designated social-worker investigation requires
circumstances permitting it and a child appearing in need of care/protection. -/
example (f : Section5DesignatedSocialWorkerInvestigationFacts)
    (hOrder : f.courtOrdersSocialWorkerInvestigation)
    (h : Section5DesignatedSocialWorkerInvestigationPermitted f) :
    f.circumstancesPermit ∧ f.childInvolvedOrAffectedByProceedings ∧
      f.childAppearsInNeedOfCareAndProtection ∧
      f.ChildrensActAppliedWithContextualChanges :=
  h hOrder

/-- Section 5(2): interim relief requires all three statutory findings. -/
example (f : Section5InterimThresholdFacts)
    (h : Section5InterimOrderMustIssue f) :
    f.primaFacieEvidenceRespondentCommittedOrIsCommittingDomesticViolence ∧
      f.complainantSuffersOrMaySufferHarmAsResult ∧
      f.orderImmediatelyNecessaryToProtectAgainstHarm :=
  section5_interim_order_requires_all_three_findings f h

/-- Section 5(5): the ordinary return date cannot be less than ten days
after service. -/
example (f : Section5ReturnDateFacts)
    (h : ¬ f.respondentAnticipatesDate)
    (hc : Section5ReturnDateCompliant f) :
    10 ≤ f.daysAfterService :=
  section5_ordinary_return_date_minimum f h hc

/-- Section 5(5): anticipation requires at least 24 hours' written notice
to both the complainant and the court. -/
example (f : Section5ReturnDateFacts)
    (h : f.respondentAnticipatesDate)
    (hc : Section5ReturnDateCompliant f) :
    24 ≤ f.writtenNoticeHours ∧ f.noticeGivenToComplainant ∧
      f.noticeGivenToCourt :=
  section5_anticipated_return_date_requires_notice f h hc

/-- Section 5(6): issuance alone does not make the interim order effective. -/
example (f : Section5EffectivenessFacts)
    (h : Section5InterimOrderEffective f) :
    f.interimOrderIssued ∧ f.existenceAndContentServedOnRespondent := h

/-- Section 5(9): an interim order remains in force unless set aside by a
competent court. -/
example (f : Section5ContinuingForce)
    (h : Section5OrderRemainsInForce f) :
    f.interimOrderIssuedUnderSection5 ∧ ¬ f.setAsideByCompetentCourt := h

/-- Section 5A: the subpoena route requires essentiality to a just decision. -/
example (f : Section5ASubpoenaFacts)
    (h : Section5ASubpoenaPermitted f) :
    f.appearsEssentialToJustDecision := h.2.1

/-- Section 5A: the offence predicate requires a subpoena/warning and a
failure to comply with the specified attendance/production duty. -/
example (f : Section5AWitnessDutyFacts)
    (h : Section5AWitnessOffence f) :
    f.subpoenaedOrWarnedToRemain ∧
      f.failsToAttendOrRemainOrProduceAsRequired := h


/-- Section 6(1): proper service and prima facie evidence are both
necessary on the post-interim non-appearance route. -/
example (f : Section6NoAppearanceAfterInterim)
    (h : Section6FinalOrderMustIssueAfterInterimNonAppearance f) :
    f.properServiceEffected ∧
      f.applicationContainsPrimaFacieEvidenceOfDomesticViolence :=
  ⟨h.2.1, h.2.2⟩

/-- Section 6(1A): the no-interim route requires a hearing and a
balance-of-probabilities finding after evidence is considered. -/
example (f : Section6NoAppearanceWithoutInterim)
    (h : Section6FinalOrderMustIssueWithoutInterimNonAppearance f) :
    f.hearingHeld ∧ f.balanceOfProbabilitiesDomesticViolenceFinding :=
  ⟨h.2.2.1, h.2.2.2.2.2⟩

/-- Section 6(2): a factual dispute plus a party's adjournment application
requires both adjournment and extension of the interim order. -/
example (f : Section6OpposedHearing)
    (h : Section6OpposedHearingCompliant f)
    (hOpposes : f.respondentAppearsToOppose)
    (hDispute : f.disputeOfFactExists)
    (hApplication : f.partyAppliesForAdjournment) :
    f.proceedingsAdjourned ∧ f.interimOrderExtended := by
  have hResult := h hOpposes
  have hDisputeAndApplication : f.disputeOfFactExists ∧
      f.partyAppliesForAdjournment := ⟨hDispute, hApplication⟩
  exact hResult.2.2 hDisputeAndApplication

/-- Section 6(4): after hearing, a balance-of-probabilities finding is
required for the mandatory final-order route. -/
example (f : Section6FinalFinding)
    (h : Section6FinalOrderMustIssueAfterHearing f) :
    f.balanceOfProbabilitiesDomesticViolenceFinding := h.2

/-- Section 6(7): a final order is effective only after service of its
existence and content. -/
example (f : Section6FinalOrderStatus)
    (h : Section6FinalOrderEffective f) :
    f.finalOrderIssued ∧ f.existenceAndContentServedOnRespondent := h

/-- Section 6(7): noting an appeal does not itself suspend execution. -/
example (f : Section6FinalOrderStatus)
    (hAppeal : f.appealNoted)
    (hNoStay : ¬ f.separateSuspensionOrder) :
    ¬ Section6AppealDoesNotAutomaticallySuspend f :=
  section6_appeal_alone_is_not_a_stay f hAppeal hNoStay


/-- Section 7(1)(c): a shared-residence exclusion is available only if
the court finds it to be in the complainant's best interests. -/
example (f : Section7ProhibitionFacts)
    (hShared : f.prohibition = .enteringSharedResidence)
    (h : Section7ProhibitionPermitted f) :
    f.bestInterestsOfComplainant :=
  section7_sharedResidenceExclusionRequiresBestInterests f
    (Or.inl hShared) h

/-- Section 7(4A): failure to attend the substance-abuse enquiry requires
a warrant on prosecutor request; execution triggers production before court. -/
example (f : Section7SubstanceAbuseWarrantFacts)
    (h : Section7SubstanceAbuseWarrantDuty f)
    (hFailure : f.appearanceOrderIssued ∧ f.personFailsToAppear ∧
      f.prosecutorRequestsWarrant) :
    f.courtIssuesWarrant :=
  h.1 hFailure

example (f : Section7SubstanceAbuseWarrantFacts)
    (h : Section7SubstanceAbuseWarrantDuty f)
    (hExecuted : f.warrantExecuted) :
    f.personBroughtBeforeCourt ∧
      f.SubstanceAbuseActSection35Applied :=
  h.2 hExecuted

/-- Section 7(5): child address disclosure is prohibited pending a
children's court inquiry. -/
example (f : Section7AddressProtectionFacts)
    (h : Section7AddressProtectionCompliant f)
    (hChild : f.complainantOrRelatedPersonIsChild)
    (hNoInquiry : ¬ f.childrensCourtInquiryHeld) :
    ¬ f.childPhysicalHomeOrWorkAddressDisclosed := by
  exact (h.2.2 hChild).resolve_left hNoInquiry

/-- Section 8(1): an issued interim/final order requires a prescribed
arrest-warrant authorisation, suspended subject to compliance. -/
example (f : Section8WarrantIssueFacts)
    (hIssued : f.section5_2OrSection6ProtectionOrderIssued)
    (h : Section8WarrantIssueDuty f) :
    f.warrantIssueAuthorisedInPrescribedForm ∧
      f.executionSuspendedSubjectToCompliance :=
  h hIssued

/-- Section 8(4)-(5): the assessment records all four statutory risk
factors before the arrest/notice decision. -/
example (f : Section8BreachAssessmentFacts)
    (h : Section8BreachResponseCompliant f)
    (hPresented : f.warrantAndPrescribedBreachAffidavitPresented) :
    f.riskToSafetyHealthWellbeingOrPropertyConsidered ∧
      f.seriousnessOfAllegedBreachConsidered ∧
      f.timeSinceAllegedBreachConsidered ∧
      f.priorHarmInDomesticRelationshipConsidered :=
  ⟨(h hPresented).2.1, (h hPresented).2.2.1,
    (h hPresented).2.2.2.1, (h hPresented).2.2.2.2.1⟩

/-- Section 9(1): either statutory seizure ground, with evidence before
the court, triggers the mandatory SAPS seizure order. -/
example (f : Section9SeizureGrounds)
    (hGround : f.evidenceBeforeCourt ∧
      (f.respondentThreatenedOrExpressedIntentToKillOrInjure ∨
        f.possessionNotInBestInterestsDueToMentalStateOrViolenceOrIntoxicants))
    (h : Section9SeizureDuty f) :
    f.courtOrdersSAPSSeizure ∧
      f.seizureOrderedRegardlessOfEmploymentPossessionRequirements :=
  h hGround

/-- Section 9(3): forfeiture is discretionary, but any order must rest on
an eligible non-firearm weapon and at least one statutory ground. -/
example (f : Section9ForfeitureFacts)
    (h : Section9ForfeitureOrderLawful f)
    (hOrder : f.courtOrdersForfeitureToState) :
    f.weaponIsOtherWeapon ∧
      (f.valueBelowGazettedThreshold ∨ f.noReturnOrderWithin12Months ∨
        f.forfeitureInInterestOfSafety) :=
  h hOrder


/-- Section 10(1): an opposition notice must be within ten days and set
out its grounds and facts. -/
example (f : Section10OppositionFacts)
    (hOpposes : f.opposingPartyOpposes)
    (h : Section10OppositionCompliant f) :
    f.applicationNoticeServed ∧ 10 ≥ f.daysFromService ∧
      f.writtenNoticeOfOpposition ∧ f.groundsAndFactsSetOut :=
  h hOpposes

/-- Section 10(2): a complainant's variation application must be free and
voluntary before the court may grant it. -/
example (f : Section10MeritsFacts)
    (hGrant : f.courtGrantsVariationOrSetAside)
    (h : Section10OrderPermitted f) :
    f.materialChangeSinceOriginalOrder ∧ f.goodCauseAssessment.CourtDetermined ∧
      f.properServiceOnRespondent ∧
      (f.applicantIsComplainant →
        f.complainantApplicationFreeAndVoluntary) :=
  h hGrant


/-- Section 10(2): a party's assertion of good cause cannot replace the
court's own good-cause determination. -/
example :
    ¬ Section10OrderPermitted
      { materialChangeSinceOriginalOrder := True
        goodCauseAssessment := {
          basis := {
            evidenceSourceIdentified := True
            factsAvailableAtDecision := True
            relevantFactorsConsidered := True
            reasonsRecorded := True }
          decisionMaker := .applicant
          goodCauseFound := True }
        properServiceOnRespondent := True
        applicantIsComplainant := False
        complainantApplicationFreeAndVoluntary := False
        courtGrantsVariationOrSetAside := True } := by
  simp [Section10OrderPermitted, GoodCauseAssessment.CourtDetermined]

/-- Good cause is not established merely by a non-court actor's view. -/
example :
    ¬ GoodCauseAssessment.CourtDetermined
      { basis := {
          evidenceSourceIdentified := True
          factsAvailableAtDecision := True
          relevantFactorsConsidered := True
          reasonsRecorded := True }
        decisionMaker := .applicant
        goodCauseFound := True } := by
  simp [GoodCauseAssessment.CourtDetermined]

/-- Section 11(2): publication that may identify a party is prohibited. -/
example (f : Section11PublicationFacts)
    (hIdentity : f.publicationMayIdentifyParty)
    (hPublished : f.publicationOccurs) :
    Section11PublicationProhibited f :=
  Or.inl ⟨hIdentity, hPublished⟩

/-- Section 13: service is by an authorised actor, immediately and in the
prescribed manner; service place is enumerated in the service record. -/
example (f : Section13ServiceFacts)
    (h : Section13ServiceCompliant f) :
    f.serviceImmediate ∧ f.prescribedManner := h

/-- Section 14: any party has an entitlement to legal representation; the
model does not turn that entitlement into a duty to retain counsel. -/
example (f : Section14RepresentationFacts)
    (hParty : f.partyToProceedings) :
    Section14RepresentationEntitlement f := hParty


/-- Section 15(1): a court's finding of frivolous conduct independently
supports the discretionary costs gateway. -/
example :
    Section15DiscretionaryCostsPermitted
      { costsOrderedAgainstParty := True
        conductAssessment := {
          basis := {
            evidenceSourceIdentified := False
            factsAvailableAtDecision := False
            relevantFactorsConsidered := False
            reasonsRecorded := False }
          decisionMaker := .court
          frivolousConductDetermined := True
          vexatiousConductDetermined := False
          unreasonableConductDetermined := False } } := by
  simp [Section15DiscretionaryCostsPermitted,
    Section15ConductAssessment.Determined]

/-- Section 15(1): vexatious conduct is an independent alternative. -/
example :
    Section15DiscretionaryCostsPermitted
      { costsOrderedAgainstParty := True
        conductAssessment := {
          basis := {
            evidenceSourceIdentified := False
            factsAvailableAtDecision := False
            relevantFactorsConsidered := False
            reasonsRecorded := False }
          decisionMaker := .court
          frivolousConductDetermined := False
          vexatiousConductDetermined := True
          unreasonableConductDetermined := False } } := by
  simp [Section15DiscretionaryCostsPermitted,
    Section15ConductAssessment.Determined]

/-- Section 15(1): unreasonable conduct is an independent alternative. -/
example :
    Section15DiscretionaryCostsPermitted
      { costsOrderedAgainstParty := True
        conductAssessment := {
          basis := {
            evidenceSourceIdentified := False
            factsAvailableAtDecision := False
            relevantFactorsConsidered := False
            reasonsRecorded := False }
          decisionMaker := .court
          frivolousConductDetermined := False
          vexatiousConductDetermined := False
          unreasonableConductDetermined := True } } := by
  simp [Section15DiscretionaryCostsPermitted,
    Section15ConductAssessment.Determined]

/-- Section 15(1): the conduct conclusion must be judicial; a party's
own characterisation cannot satisfy the court's statutory satisfaction. -/
example :
    ¬ Section15DiscretionaryCostsPermitted
      { costsOrderedAgainstParty := True
        conductAssessment := {
          basis := {
            evidenceSourceIdentified := True
            factsAvailableAtDecision := True
            relevantFactorsConsidered := True
            reasonsRecorded := True }
          decisionMaker := .applicant
          frivolousConductDetermined := True
          vexatiousConductDetermined := False
          unreasonableConductDetermined := False } } := by
  simp [Section15DiscretionaryCostsPermitted,
    Section15ConductAssessment.Determined]

/-- Evidence-record sufficiency is audited separately and is not silently
added to section 15(1)'s statutory permission condition. -/
example :
    Section15DiscretionaryCostsPermitted
      { costsOrderedAgainstParty := True
        conductAssessment := {
          basis := {
            evidenceSourceIdentified := False
            factsAvailableAtDecision := False
            relevantFactorsConsidered := False
            reasonsRecorded := False }
          decisionMaker := .court
          frivolousConductDetermined := True
          vexatiousConductDetermined := False
          unreasonableConductDetermined := False } } := by
  simp [Section15DiscretionaryCostsPermitted,
    Section15ConductAssessment.Determined]

/-- Section 15(2): final-order issuance triggers the mandatory respondent
costs order across each statutory cost category. -/
example (f : Section15MandatoryFinalOrderCosts)
    (hFinal : f.finalProtectionOrderIssued)
    (h : Section15MandatoryCostsDuty f) :
    f.costsOrderAgainstRespondent ∧
      f.processAndDocumentServiceCostsIncluded ∧
      f.section5B_1_bInformationCostsIncluded ∧
      f.section5B_6ReferencedCostsIncluded ∧
      f.section5B_7ReferencedCostsIncluded :=
  h hFinal

/-- Section 16: appeal/review remains an explicit external statutory
procedure interface. -/
example (f : Section16AppealReviewFacts)
    (hAppeal : f.appealOrReviewProceeding)
    (h : Section16ExternalProcedureInterface f) :
    f.magistratesCourtsActProcedureApplied ∧
      (f.proceedingBeforeSuperiorCourt →
        f.superiorCourtsActProcedureApplied) :=
  h hAppeal


/-- Section 17(1)(d): either the specified affidavit or a declaration
relating to any Act application, plus material falsity and wilfulness. -/
example (f : Section17FalseStatementFacts)
    (h : Section17FalseStatementOffenceCommitted f) :
    (f.affidavitUnderSection8_4_a ∨
      f.declarationRelatingToAnyApplicationUnderAct) ∧
      f.falseInMaterialRespect ∧ f.madeWilfully := h

/-- Section 17(4): the reporting offence requires an operative section 2B
trigger as well as omission of the report. -/
example (f : Section17AdultReportingOffenceFacts)
    (h : Section17AdultReportingOffenceCommitted f) :
    f.section2BTriggerApplies ∧ f.reportOmitted := h

/-- Section 19(2)(c): regulations cannot create this offence unless they
expressly provide for it. -/
example (f : Section19RegulationOffenceFacts)
    (h : Section19RegulationOffenceCommitted f) :
    f.regulationExpresslyCreatesOffence ∧
      f.personContravenesProvisionOrFailsToComply := h

/-- Section 19(2): finance consultation is conditional on potential State
expenditure, while prior parliamentary submission is always required. -/
example (f : Section19RegulationMakingFacts)
    (hMade : f.regulationMade)
    (h : Section19RegulationMakingCompliant f) :
    f.submittedToParliamentBeforeGazettePublication ∧
      (f.mayResultInStateExpenditure →
        f.financeCabinetMemberConsulted) :=
  h hMade

/-- Section 21(2): legacy applications/proceedings/interdicts are preserved
as proceedings under the Domestic Violence Act. -/
example (f : Section21SavingsFacts)
    (hLegacy : f.applicationUnderPreventionOfFamilyViolenceAct)
    (h : Section21SavingsApplies f) :
    f.treatedAsUnderDomesticViolenceAct :=
  h (Or.inl hLegacy)

/-- Section 17 penalty ceilings remain maxima and preserve the first versus
subsequent conviction distinction for section 17(1)(a). -/
example :
    (Section17_1_aPenalty .firstConviction).imprisonmentMonths = 60 ∧
      (Section17_1_aPenalty .secondOrSubsequentConviction).imprisonmentMonths = 120 := by
  decide


/-- Section 5B(1): a provider disclosure direction requires a section 4
application and necessity to determine whether respondent disclosed the
communication used in the domestic-violence act. -/
example (f : Section5BDirectionGateway)
    (h : Section5BDirectionPermitted f) :
    f.section4ApplicationMade ∧
      f.electronicCommunicationUsedToCommitDomesticViolence ∧
      f.necessaryToDetermineWhetherRespondentDisclosedCommunication ∧
      f.providerBelievedAbleToFurnishParticulars := h

/-- Section 5B(3): the default provider response period is five ordinary
court days. -/
example (f : Section5BResponseTiming)
    (h : Section5BDefaultResponseInTime f) :
    f.ordinaryCourtDaysFromService ≤ 5 := h

/-- Section 5B(3): extension is a further five ordinary court days and
requires an affidavit plus inability to provide timeously. -/
example (f : Section5BResponseTiming)
    (h : Section5BExtensionPermitted f)
    (hExtension : f.extensionGranted) :
    f.affidavitForExtensionOrCancellation ∧
      f.cannotProvideTimeously ∧ f.furtherOrdinaryCourtDays = 5 :=
  h hExtension

/-- Section 5B(7): the respondent notification deadline is 48 hours and
the prescribed information must be included. -/
example (f : Section5BRespondentNotification)
    (h : Section5BRespondentNotificationCompliant f) :
    f.respondentNotifiedAtHour ≤
      f.informationFurnishedToCourtAtHour + 48 ∧
      f.electronicCommunicationUsed ∧
      f.informationProvidedToCourtDisclosed ∧
      f.directionReferenceNumberIncluded ∧ f.issuingCourtAddressIncluded := h

/-- Section 5B(8): provider list governance includes maintaining the list,
its required contact/role details and prompt updates to courts. -/
example (f : Section5BProviderListFacts)
    (h : Section5BProviderListCompliant f) :
    f.directorGeneralCompilesAndMaintainsList ∧
      f.providerNameAndPhysicalPostalAddressesRecorded ∧
      f.emailAddressRecorded ∧ f.telephoneAndFacsimileRecorded ∧
      f.responsiblePersonsRecorded ∧
      f.providerNotifiesChangesWithoutUndueDelay ∧
      f.directorGeneralMakesListAvailableToAllCourtsWithoutUndueDelay := h

/-- Section 5C(1): relevant prior-order inquiry precedes interim/final issue. -/
example (f : Section5CExistingOrderInquiry)
    (hBefore : f.beforeInterimOrFinalOrder)
    (h : Section5CExistingOrderInquiryDuty f) :
    f.courtEstablishesWhetherRelevantPriorOrderExists :=
  h hBefore

/-- Section 5C(2): same-party pending applications must be dealt with
together and adjourned for a section 6 hearing. -/
example (f : Section5CPendingApplications)
    (hPending : f.anotherSection5_1ApplicationPendingBetweenSameParties)
    (h : Section5CPendingApplicationsDuty f) :
    f.bothApplicationsDealtWithTogether ∧
      f.matterAdjournedForSection6Hearing ∧
      f.directionsForPartyNotificationAndDocumentService :=
  h hPending

/-- Section 5C(3): urgent override of an existing order is limited and
preserves the complainant's opportunity to seek amendment/variation/set-aside. -/
example (f : Section5CExistingOrdersFacts)
    (hExisting : f.existingOrdersInPlace)
    (hNewOrder : f.newProtectionOrderOrSection7ConditionIssued)
    (h : Section5CExistingOrdersCompliant f)
    (hOverride : f.reliefIssuedNotwithstandingOtherOrder) :
    f.urgentReliefNecessary ∧ f.limitedPeriodDeterminedByCourt ∧
      f.opportunityToApplyToAmendVaryOrSetAsideOtherOrder := by
  have hCompliant := h hExisting
  have hForNewOrder := hCompliant.2 hNewOrder
  exact hForNewOrder.1 hOverride


/-- Section 6A is separately uncommenced; repository implementation duties
are not treated as operative before a commencement proclamation. -/
example (f : Section6AImplementationFacts) :
    Section6AImplementationCompliant
      .awaitingPresidentialProclamation f :=
  section6a_not_commenced_does_not_activate_implementation_duties f

/-- Section 6A(1): once commenced, repository development, establishment
and maintenance are all required. -/
example (f : Section6AImplementationFacts)
    (h : Section6AImplementationCompliant .commenced f) :
    Section6ARepositoryDutySatisfied f.repositoryDuty :=
  section6a_commenced_requires_repository_establishment f h

/-- Section 6A(2): an administrator appointment/designation must meet the
fit-and-proper standard and all four statutory assessment criteria. -/
example (f : Section6AAdministratorAppointmentFacts)
    (hAppointed : f.appointedOrDesignated)
    (h : Section6AAdministratorAppointmentCompliant f) :
    f.fitAndProper ∧ f.relevantExpertiseConsidered ∧
      f.experienceConsidered ∧ f.conscientiousnessConsidered ∧
      f.integrityConsidered :=
  h hAppointed

/-- Section 6A(3): directives require consultation with both the repository
administrator and Information Regulator and coverage of all ten subjects. -/
example (f : Section6ADirectiveIssuanceFacts)
    (h : Section6ADirectivesCompliant f) :
    f.directorGeneralConsultedAdministrator ∧
      f.directorGeneralConsultedInformationRegulator ∧
      f.directivesIssued ∧ Section6ADirectiveCoverageComplete f := h


/-- National Instruction topic 6: station-commanders maintain a support
directory with service, availability, fee and contact information. -/
example (f : NIStationCommanderSupportDirectory)
    (h : NIStationCommanderSupportDirectoryCompliant f) :
    f.liaisesWithSocialDevelopmentAndCommunityPoliceForum ∧
      f.identifiesRelevantLocalSupportOrganisations ∧
      f.servicesAndAfterHoursAvailabilityRecorded ∧
      f.feeStatusAndContactParticularsRecorded ∧
      f.directoryCompiledAndKeptAvailableAtStation := h

/-- National Instruction topics 7–9: complaints are taken seriously and
complainants are not turned away. -/
example (f : NIComplaintReceptionFacts)
    (h : NIComplaintReceptionCompliant f) :
    f.reportTreatedSeriously ∧ f.noComplainantTurnedAway := by
  exact ⟨h.2.1, h.2.2.1⟩


/-- Topic 8(6): every received incident is treated seriously, not turned
away, and actioned under paragraph 8. -/
example :
    NIComplaintReceptionCompliant
      { reportReceivedByCSCOrMember := True
        reportTreatedSeriously := True
        noComplainantTurnedAway := True
        actionTakenUnderParagraph8 := True } ∧
    ¬ NIComplaintReceptionCompliant
      { reportReceivedByCSCOrMember := True
        reportTreatedSeriously := True
        noComplainantTurnedAway := True
        actionTakenUnderParagraph8 := False } := by
  constructor <;> simp [NIComplaintReceptionCompliant]

/-- A criminal-charge/docket obligation is deliberately not folded into
this reception predicate; it is modelled separately under topic 11. -/
example :
    NIComplaintReceptionCompliant
      { reportReceivedByCSCOrMember := True
        reportTreatedSeriously := True
        noComplainantTurnedAway := True
        actionTakenUnderParagraph8 := True } := by
  simp [NIComplaintReceptionCompliant]

/-- National Instruction topic 15(1): service and reporting of safety
monitoring notices preserve the 24-hour and 48-hour periods. -/
example (f : NISafetyMonitoringExecutionFacts)
    (h : NISafetyMonitoringExecutionCompliant f)
    (hNotice : f.noticeReceivedForService) :
    f.noticeServedWithin24Hours ∧
      f.expiryReportSubmittedWithin48Hours :=
  ⟨(h hNotice).1, (h hNotice).2.2.2.2.2⟩

/-- National Instruction topic 15(3): an intoxicated respondent who cannot
receive a notice must be arrested, not given the notice fallback. -/
example (f : NIBreachResponseFacts)
    (h : NIBreachResponseCompliant f)
    (hIntoxicated : f.respondentTooIntoxicatedToReceiveNotice) :
    f.respondentArrested ∧ ¬ f.noticeFallbackUsed :=
  h.2.2.2.2 hIntoxicated

/-- National Instruction topic 16(3): every attended complainant
response is documented on SAPS 508(a), regardless of criminal offence. -/
example (f : NIIncidentRecordFacts)
    (hAttended : f.memberAttendedToIncident)
    (h : NIIncidentRecordCompliant f) :
    f.incidentRecordedOnSAPS508a ∧
      f.recordedRegardlessOfCriminalOffence :=
  (h.1 hAttended)

/-! ## National Instruction topic 16 register and transfer regressions -/

/-- An incident not reported to a police station and not attended by a member
does not trigger either the register or SAPS 508(a) duty. -/
example :
    NIDomesticViolenceRegisterCompliant
      { incidentReportedToPoliceStation := False
        stationCommanderEnsuresAccurateRegister := False
        reportedIncidentEnteredInSAPS508b := False
        complainantAttendedTo := False
        SAPS508aCompleted := False
        attendedIncidentEnteredInSAPS508b := False
        attendedEntryAllColumnsCompleted := False
        protectionOrderReceivedAtStation := False
        newEntryForProtectionOrder := False
        protectionOrderEntryAllColumnsCompleted := False
        contraventionReported := False
        newEntryForContravention := False
        contraventionEntryAllColumnsCompleted := False } := by
  simp [NIDomesticViolenceRegisterCompliant]

/-- A reported incident requires a SAPS 508(b) entry and station-commander
accuracy control; a complainant attended to also requires a complete fresh
entry and SAPS 508(a). -/
example :
    NIDomesticViolenceRegisterCompliant
      { incidentReportedToPoliceStation := True
        stationCommanderEnsuresAccurateRegister := True
        reportedIncidentEnteredInSAPS508b := True
        complainantAttendedTo := True
        SAPS508aCompleted := True
        attendedIncidentEnteredInSAPS508b := True
        attendedEntryAllColumnsCompleted := True
        protectionOrderReceivedAtStation := True
        newEntryForProtectionOrder := True
        protectionOrderEntryAllColumnsCompleted := True
        contraventionReported := True
        newEntryForContravention := True
        contraventionEntryAllColumnsCompleted := True } := by
  simp [NIDomesticViolenceRegisterCompliant]

/-- A contravention or protection-order receipt creates a new complete
register entry even where a prior entry already exists. -/
example :
    ¬ NIDomesticViolenceRegisterCompliant
      { incidentReportedToPoliceStation := False
        stationCommanderEnsuresAccurateRegister := False
        reportedIncidentEnteredInSAPS508b := False
        complainantAttendedTo := False
        SAPS508aCompleted := False
        attendedIncidentEnteredInSAPS508b := False
        attendedEntryAllColumnsCompleted := False
        protectionOrderReceivedAtStation := True
        newEntryForProtectionOrder := False
        protectionOrderEntryAllColumnsCompleted := False
        contraventionReported := True
        newEntryForContravention := False
        contraventionEntryAllColumnsCompleted := False } := by
  simp [NIDomesticViolenceRegisterCompliant]

/-- Topic 16(4): where a member attends the scene but lays no charge and
makes no arrest, the reasons are recorded in both official records. -/
example :
    NIIncidentRecordCompliant
      { memberAttendedToIncident := True
        incidentRecordedOnSAPS508a := True
        recordedRegardlessOfCriminalOffence := True
        memberAttendedScene := True
        noChargesLaid := True
        noArrestsMade := True
        reasonsForNoChargeOrArrestRecordedInPocketBook := True
        reasonsForNoChargeOrArrestRecordedInOccurrenceBook := True } := by
  simp [NIIncidentRecordCompliant]

/-- Topic 16(4) negative: recording reasons in only one book is insufficient. -/
example :
    ¬ NIIncidentRecordCompliant
      { memberAttendedToIncident := True
        incidentRecordedOnSAPS508a := True
        recordedRegardlessOfCriminalOffence := True
        memberAttendedScene := True
        noChargesLaid := True
        noArrestsMade := True
        reasonsForNoChargeOrArrestRecordedInPocketBook := True
        reasonsForNoChargeOrArrestRecordedInOccurrenceBook := False } := by
  simp [NIIncidentRecordCompliant]

/-- Topic 16(9)–(10): existing records are inspected under the applicable
prescripts, and disposal follows the approved authorisation. -/
example :
    NIIncidentRecordGovernanceCompliant
      { domesticViolenceRecordsExist := True
        recordsInspected := True
        inspectionPrescriptsFollowed := True
        recordsDisposed := True
        approvedDisposalAuthorisationFollowed := True } ∧
    ¬ NIIncidentRecordGovernanceCompliant
      { domesticViolenceRecordsExist := True
        recordsInspected := True
        inspectionPrescriptsFollowed := False
        recordsDisposed := True
        approvedDisposalAuthorisationFollowed := False } := by
  constructor <;> simp [NIIncidentRecordGovernanceCompliant]

/-- Municipal-police first reporting requires the member to obtain the
municipal SAPS 508(a), enter the source serial in Column 6 in red, and open
a CAS docket when the complainant arrives to lay the related charge. -/
example :
    NIMunicipalPoliceIncidentTransferCompliant
      { complainantArrivesToLayCharge := True
        chargeResultsFromDomesticViolenceIncident := True
        incidentFirstReportedToMunicipalPoliceService := True
        complainantHasMunicipalSAPS508aCopy := False
        memberRequestsCopyFromComplainant := True
        memberContactsMunicipalOfficeForCopy := True
        municipalSAPS508aCopyObtained := True
        redInkRegisterEntryMade := True
        municipalRegisterMonthlySerialRecordedInColumn6 := True
        docketOpenedAndRegisteredOnCAS := True } := by
  simp [NIMunicipalPoliceIncidentTransferCompliant]

/-- Missing the municipal-office retrieval step when the complainant has no
copy defeats the transfer procedure. -/
example :
    ¬ NIMunicipalPoliceIncidentTransferCompliant
      { complainantArrivesToLayCharge := True
        chargeResultsFromDomesticViolenceIncident := True
        incidentFirstReportedToMunicipalPoliceService := True
        complainantHasMunicipalSAPS508aCopy := False
        memberRequestsCopyFromComplainant := True
        memberContactsMunicipalOfficeForCopy := False
        municipalSAPS508aCopyObtained := False
        redInkRegisterEntryMade := True
        municipalRegisterMonthlySerialRecordedInColumn6 := True
        docketOpenedAndRegisteredOnCAS := True } := by
  simp [NIMunicipalPoliceIncidentTransferCompliant]

/-- The court-document route requires forwarding to the complainant's
chosen CSC, process-register entry before filing, and the separate accessible
file with case number. -/
example :
    NIProtectionOrderRecordControlCompliant
      { certifiedProtectionOrderAndWarrantReceivedByClerk := True
        forwardedToCSCOfComplainantChoice := True
        protectionOrderOrMonitoringNoticeReceivedAtStation := True
        SAPS264ProcessRegisterEntryMade := True
        entryMadeBeforeFiling := True
        StandingOrderGeneral307ProcedureFollowed := True
        protectionOrderMonitoringNoticeAndWarrantCopyReceived := True
        separateFile39_4_3_1Opened := True
        fileCaseNumberAllocated := True
        fileAccessibleAfterHours := True
        RegistrationAndRecordControlProcedureFollowed := True } := by
  simp [NIProtectionOrderRecordControlCompliant]

/-- National Instruction topics 17–18: the reporting chain preserves its
third, seventh and tenth working-day deadlines. -/
example (f : NIMisconductReportingFacts)
    (h : NIMisconductReportingCompliant f) :
    f.monthlyStationReturnSubmittedByThirdWorkingDay ∧
      f.districtConsolidatedReturnBySeventhWorkingDay ∧
      f.provincialConsolidatedReturnByTenthWorkingDay :=
  ⟨h.1, h.2.1, h.2.2.1⟩

/-- National Instruction topic 20: member-involved incidents retain the
same treatment as incidents involving members of the public. -/
example (f : NIMemberInvolvedIncidentFacts)
    (hParty : f.memberIsPartyToIncident)
    (h : NIMemberInvolvedIncidentCompliant f) :
    f.treatedAsAnyOtherMemberOfPublic :=
  (h hParty).1


/-- Forms 1, 2, 3, 4 and 6 have separate structured field inventories
derived from their current official PDFs. -/
example : form1ContentInventory.length = 10 := form1_content_inventory_count
example : form2Fields.length = 12 := form2_field_inventory_count
example : form3Fields.length = 11 := form3_field_inventory_count
example : form4Fields.length = 12 := form4_field_inventory_count
example : form6Fields.length = 23 := form6_field_inventory_count

/-- Form 6A remains a separately classified office-use-only attachment,
not part of the respondent-service Form 6 body. -/
example : Form6AAttachmentIsSeparateOfficeUseOnly :=
  ⟨form6a_field_inventory_count, form6a_is_office_use_only_attachment⟩

/-- Forms 11, 18 and 19 have independent typed field inventories for
SAPS safety-monitoring reports and ECSP disclosure/extension workflows. -/
example : form11Fields.length = 7 := form11_field_inventory_count
example : form18Fields.length = 7 := form18_field_inventory_count
example : form19Fields.length = 6 := form19_field_inventory_count


/-- Schedule/CPA s 40(1)(q): all three elements of the substituted
domestic-violence arrest ground are cumulative. -/
example (f : ScheduleCPASection40Facts)
    (h : ScheduleCPASection40Ground f) :
    f.reasonableSuspicionAssessment.Determined ∧
      f.reasonableSuspicionAssessment.decisionMaker = .peaceOfficer ∧
      f.actContemplatedInSection1OfDomesticViolenceAct ∧
      f.actConstitutesOffenceUnderAnyLaw :=
  schedule_cpa40_requires_all_three_elements f h

/-- Schedule/PHA s 1(2): a DVA harassment applicant is not prevented from
also seeking PHA relief. -/
example (f : SchedulePHASection1Facts)
    (hDVA : f.mayApplyForHarassmentReliefUnderDVA)
    (h : SchedulePHAConcurrentApplicationPermitted f) :
    f.mayApplyForReliefUnderPHA :=
  schedule_pha_concurrent_application_is_permitted f hDVA h

/-- Schedule/PHA s 10(5)(a): other available remedies alone cannot justify
refusal where the statutory non-possession/non-application condition holds. -/
example (f : SchedulePHASection10Facts)
    (hCondition :
      f.notInPossessionOfDVAHarassmentOrder ∨
        f.notInProcessOfApplyingForDVAHarassmentOrder)
    (hOther : f.otherLegalRemedyAvailable)
    (h : SchedulePHARefusalProhibited f) :
    ¬ f.reliefRefusedSolelyBecauseOtherRemedy :=
  h ⟨hCondition, hOther⟩

/-- Schedule/Superior Courts Act s 47(1): a DVA application is excepted
from the summons/notice restriction, while subpoena consent remains distinct. -/
example (f : ScheduleSuperiorCourtsActSection47Facts)
    (h : ScheduleSuperiorCourtsActProceedingPermitted f) :
    (f.civilSummonsOrNoticeOfMotionAgainstJudge →
      f.proceedingIsDomesticViolenceActApplication) ∧
    (f.subpoenaInCivilProceedingsServedOnJudge →
      f.requiredHeadOfCourtOrChiefJusticeConsentObtained) := h



/-- A health-care professional is not a functionary under the DVA merely
because they belong to a National Health Act category: the DG Health
section 18B designation is a separate statutory condition. -/
example (f : FunctionaryQualification)
    (h : IsFunctionary f)
    (health : f.healthCarePersonnelUnderNationalHealthAct)
    (no_other_routes :
      ¬ f.registeredMedicalPractitioner ∧ ¬ f.qualifiesAsSocialWorker ∧
      ¬ f.educator ∧ ¬ f.careGiver ∧
      ¬ (f.employedByPublicHealthEstablishment ∧
        f.publicHealthOfficialCategoryDesignatedByDGHealthUnder18B) ∧
      ¬ f.otherPersonInGazettedMinisterialClassOrCategoryUnder2A1 ∧
      ¬ f.otherPersonEmployedByGazettedMinisterialClassOrCategoryOfEntitiesUnder2A1) :
    f.healthCarePersonnelUnderNationalHealthAct ∧
      f.healthCarePersonnelCategoryDesignatedByDGHealthUnder18B :=
  functionary_health_care_personnel_requires_both_conditions f h health no_other_routes

/-- A public-health-establishment employee is not enough: their category
must also have been designated by the DG Health under section 18B. -/
example (f : FunctionaryQualification)
    (h : IsFunctionary f)
    (employed : f.employedByPublicHealthEstablishment)
    (no_other_routes :
      ¬ f.registeredMedicalPractitioner ∧ ¬ f.qualifiesAsSocialWorker ∧
      ¬ f.educator ∧ ¬ f.careGiver ∧
      ¬ (f.healthCarePersonnelUnderNationalHealthAct ∧
        f.healthCarePersonnelCategoryDesignatedByDGHealthUnder18B) ∧
      ¬ f.otherPersonInGazettedMinisterialClassOrCategoryUnder2A1 ∧
      ¬ f.otherPersonEmployedByGazettedMinisterialClassOrCategoryOfEntitiesUnder2A1) :
    f.employedByPublicHealthEstablishment ∧
      f.publicHealthOfficialCategoryDesignatedByDGHealthUnder18B := by
  rcases h with hp | hs | he | hc | hh | ho | hm | hm2
  · exact False.elim (no_other_routes.1 hp)
  · exact False.elim (no_other_routes.2.1 hs)
  · exact False.elim (no_other_routes.2.2.1 he)
  · exact False.elim (no_other_routes.2.2.2.1 hc)
  · exact False.elim (no_other_routes.2.2.2.2.1 ⟨hh.1, hh.2⟩)
  · exact ⟨employed, ho.2⟩
  · exact False.elim (no_other_routes.2.2.2.2.2.1 hm)
  · exact False.elim (no_other_routes.2.2.2.2.2.2 hm2)



/-! ## R.5966 current Form 6 field-level traceability regressions -/

/-- Every detailed Form 6 field group maps to a Gazette page and one of the
twelve prescribed sections. -/
example :
    form6CurrentFieldInventory.all
      (fun f => f.printedPages ≠ [] ∧
        f.printedPages.all (fun p => 25 ≤ p ∧ p ≤ 31)) ∧
    form6CurrentFieldInventory.all
      (fun f => form6CurrentSections.contains f.section) :=
  ⟨form6_every_field_has_a_source_page,
    form6_every_field_has_a_section_locator⟩

/-- Form 6's "if applicable" representative block is not made mandatory
for a complainant applying personally. -/
example :
    form6RepresentativeConditionalFields.length = 4 ∧
    form6RepresentativeConditionalFields.all
      (fun f => f.section = .applicantOnBehalf) :=
  form6_representative_fields_are_conditional

/-- Respondent particulars remain qualified by availability; the model
does not invent a duty to supply unknown details. -/
example :
    form6RespondentAvailabilityQualifiedFields.length = 11 ∧
    form6RespondentAvailabilityQualifiedFields.all
      (fun f => f.section = .respondent) :=
  form6_respondent_particulars_availability_qualified

/-- Applicant-selected relief is not treated as a factual finding or
as an order already made by the court. -/
example :
    form6RequestedReliefFields.length = 18 ∧
    form6RequestedReliefFields.all
      (fun f => f.section = .requestedProtectionTerms ∨
        f.section = .additionalConditions) :=
  form6_requested_relief_not_findings


/-! ## R.5966 Form 6A page and privacy regressions -/

/-- Every Form 6A field is tied to its printed Gazette page(s) and remains
classified as office-use-only, not for respondent service. -/
example :
    form6AFields.all
      (fun f => f.printedPages ≠ [] ∧
        f.printedPages.all (fun p => 31 ≤ p ∧ p ≤ 34)) ∧
    form6AFields.all
      (fun f => f.privacy = .officeUseOnlyNotForRespondentService) :=
  ⟨form6a_every_field_has_a_source_page,
    form6a_all_field_locators_remain_office_only⟩


/-! ## Form 6 explicit completion qualifier regressions -/

/-- The prescribed form's express qualifiers are represented, while
unqualified fields are not automatically declared mandatory or optional. -/
example :
    form6RepresentativeConditionalFields.all
      (fun f => f.completionQualifier = .ifApplicable) ∧
    form6RespondentAvailabilityQualifiedFields.all
      (fun f => f.completionQualifier = .ifKnownOrAvailable) :=
  ⟨form6_representative_qualifier_is_explicit,
    form6_respondent_qualifier_is_explicit⟩

/-- Urgency fields, selected relief, repeatable content and the fixed
annexure index retain distinct completion semantics. -/
example :
    (form6UrgencyContextFields.length = 2 ∧
      form6UrgencyContextFields.all
        (fun f => f.completionQualifier = .urgencyContext) = true) ∧
    form6RequestedReliefFields.all
      (fun f => f.completionQualifier = .applicantSelectionWhereNecessary) = true ∧
    (Form6CurrentField.annexureIndexAtoE.completionQualifier =
        .fixedAnnexureIndex ∧
      Form6CurrentField.recentIncidentDetailsGroup.completionQualifier =
        .repeatableContent ∧
      Form6CurrentField.personalPropertyDescriptionGroundsAndLocation.completionQualifier =
        .repeatableContent) :=
  ⟨form6_urgency_is_context_not_general_requiredness,
    form6_requested_relief_is_applicant_selection,
    form6_annexure_and_repeatability_qualifiers⟩


/-- The visual Form 6A layout uses open-entry cells for gender, race,
marital status, AV preference and oath answers. The consent route is a
separate choice, not a generic yes/no field. -/
example :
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
    Form6AField.writtenConsentObtained.dataType = .consentPathChoice :=
  form6a_open_entry_fields_are_not_controlled_choices


/-- The prescribed Form 6A image has three explicit consent-exception
checkboxes; no field is rendered as a generic yes/no control. -/
example :
    [Form6AField.consentExceptionChildCannotBringApplication,
      .consentExceptionPersonWithMentalDisability,
      .consentExceptionUnconscious].all
        (fun f => f.dataType = .controlledChoice) = true ∧
    form6AFields.all (fun f => f.dataType ≠ .yesNoChoice) = true :=
  form6a_controlled_choice_inventory_is_limited_to_consent_exceptions


/-! ## National Instruction V04.00 topics 1–5 front-matter regressions -/

/-- The five front-matter topics are classified by legal function; the
explanatory background and purpose are not fabricated as separate duties. -/
example :
    NationalInstructionFrontMatterTopic.background.disposition =
      .contextualStatement ∧
    NationalInstructionFrontMatterTopic.purpose.disposition =
      .interpretivePurpose ∧
    NationalInstructionFrontMatterTopic.scope.disposition =
      .operativeScope ∧
    NationalInstructionFrontMatterTopic.regulatoryFramework.disposition =
      .crossInstrumentReference ∧
    NationalInstructionFrontMatterTopic.definitions.disposition =
      .semanticDefinitions := by decide

/-- Topics 1–5 now have their source page map, all fifteen framework
references and all twenty-three definition entries. -/
example :
    nationalInstructionFrameworkReferences.length = 15 ∧
    nationalInstructionDefinitionTerms.length = 23 ∧
    nationalInstructionDefinitionTerms.all
      (fun t => t.printedPages ≠ [] ∧
        t.printedPages.all (fun p => 4 ≤ p ∧ p ≤ 15)) = true :=
  ⟨by decide, national_instruction_definition_count,
    national_instruction_all_definitions_have_page_locators⟩

/-- Topic 3 expressly includes reservists within the instruction's scope. -/
example (a : NationalInstructionScopeAssessment)
    (h : NationalInstructionApplies a) :
    a.personIsSAPSMemberOrReservist :=
  national_instruction_scope_requires_saps_member_or_reservist a h

/-- The CSC commander definition has two alternative routes. -/
example (a : NICommunityServiceCentreCommanderAssessment)
    (h : NIIsCommunityServiceCentreCommander a) :
    a.memberInCommandDuringShift ∨ a.performingCSCCommanderFunctions := h

/-- The residual-object weapon definition requires both likely serious
injury capability and use in committing an assault. -/
example :
    ¬ NIWeaponDefinitionQualifies
      { weaponClass := .otherObjectLikelyToCauseGrievousBodilyHarmOrDangerousWound
        isDefinedInFirearmsControlActWhereApplicable := False
        likelyToInflictGrievousBodilyHarmOrDangerousWound := True
        usedToCommitAssault := False } := by
  simp [NIWeaponDefinitionQualifies]


/-- The source/topic register no longer misclassifies topics 1–5 as
mere source-index entries: their front matter and definition crosswalk
has a typed module and source-page regressions. -/
example :
    (nationalInstruction7TopicEntries.take 5).all
      (fun topic => topic.coverage = .frontMatterAndDefinitionCrosswalk) = true :=
  national_instruction_topics_one_to_five_front_matter_covered


/-! ## National Instruction topics 9–10 scene safety and arrest regressions -/

/-- Topic 9's Form 1 step is conditional on reasonable possibility; the
remaining scene attendance and assistance duties are preserved. -/
example :
    NIMemberSceneAttendanceCompliant
      { memberAttendsScene := True
        dangerAssessmentMade := True
        reasonableStepsToSecureScene := True
        reasonableStepsToProtectComplainant := True
        sceneSecured := True
        reasonableAssistanceRendered := True
        form1ReasonablyPossible := False
        form1HandedAndExplained := False
        shelterAssistanceOrArrangements := True
        medicalTreatmentAssistanceOrArrangements := True
        incidentInvestigated := True
        allAvailableEvidenceForAnyOffenceGathered := True } := by
  simp [NIMemberSceneAttendanceCompliant]

/-- Topic 10(1)(a)'s "should not go alone" language is a qualified
recommendation, not an unconditional requirement. -/
example :
    NIShouldNotAttendAloneWhenReasonablyPossible
      { reasonablyPossibleToHaveSecondMember := False
        anotherMemberAttends := False } := by
  simp [NIShouldNotAttendAloneWhenReasonablyPossible]

/-- Topic 10(1)(c): an outside-building danger assessment branches between
the paragraph 9(2) steps and necessary safety action. -/
example :
    NISceneSafetyAssessmentCompliant
      { memberArrivedAtScene := True
        complainantLocationSearchAttempted := True
        dangerAssessmentMade := True
        complainantOutsideBuilding := True
        outsideComplainantInterviewed := True
        immediateDangerOutside := True
        paragraph9_2StepsFollowedWhereNoImmediateDanger := False
        necessarySafetyStepsTakenWhereDanger := True
        complainantInsideBuilding := False
        insideOffenceSuspicionAssessmentCompleted := False
        insideAssessmentDecisionMaker := .sapsMember
        reasonableGroundsToSuspectOffenceFound := False
        complainantOrWitnessStatementObtained := False
        docketOpened := False
        paragraph10_3ActionTaken := False } := by
  simp [NISceneSafetyAssessmentCompliant]

/-- Topic 10(2)(c): if no person is believed to be in danger after entry,
the member withdraws and records reasons in SAPS 206. -/
example :
    NIPrivatePremisesEntryRecordCompliant
      { entryOccurred := True
        observationsAndInjuriesRecorded := True
        informationConveyedToMemberRecorded := True
        PersonsInterrogatedParticularsRecorded := True
        noReasonableGroundsToBelieveAnyoneInDanger := True
        memberWithdraws := True
        reasonsForWithdrawalRecorded := True
        anyPersonInDanger := False
        paragraph10_3ActionTaken := False } := by
  simp [NIPrivatePremisesEntryRecordCompliant]

/-- Topic 10(2)(a)–(b): the no-warrant entry route requires both the
reported violent-offence information and a SAPS-member suspicion that an
information-holder is in the private residence. -/
example :
    NIPrivatePremisesEntryCompliant
      { informationOfViolentOffenceAgainstComplainant := True
        reasonableSuspicionAssessment := {
          basis := {
            evidenceSourceIdentified := True
            factsAvailableAtDecision := True
            relevantFactorsConsidered := True
            reasonsRecorded := True }
          decisionMaker := .sapsMember
          reasonableSuspicionFound := True }
        personWhoMayFurnishInformationInPrivateResidence := True
        entryWithoutWarrantUnderParagraph10_2 := True
        entryForInterrogationAndStatementOnly := True
        audibleDemandForAdmission := True
        purposeOfEntryAnnounced := True
        occupierRefusesAdmission := True
        forceUsed := True
        forceNecessityAssessment := {
          basis := {
            evidenceSourceIdentified := True
            factsAvailableAtDecision := True
            relevantFactorsConsidered := True
            reasonsRecorded := True }
          decisionMaker := .sapsMember
          necessityDetermined := True } } := by
  simp [NIPrivatePremisesEntryCompliant, NIParagraph10_2EntryPowerAvailable,
    ReasonableSuspicionAssessment.SAPSMemberDetermined,
    NecessityAssessment.Determined]

/-- The paragraph 10(2) power is permissive: a qualifying assessment does
not itself compel entry. -/
example :
    NIPrivatePremisesEntryCompliant
      { informationOfViolentOffenceAgainstComplainant := True
        reasonableSuspicionAssessment := {
          basis := {
            evidenceSourceIdentified := True
            factsAvailableAtDecision := True
            relevantFactorsConsidered := True
            reasonsRecorded := True }
          decisionMaker := .sapsMember
          reasonableSuspicionFound := True }
        personWhoMayFurnishInformationInPrivateResidence := True
        entryWithoutWarrantUnderParagraph10_2 := False
        entryForInterrogationAndStatementOnly := False
        audibleDemandForAdmission := False
        purposeOfEntryAnnounced := False
        occupierRefusesAdmission := False
        forceUsed := False
        forceNecessityAssessment := {
          basis := {
            evidenceSourceIdentified := False
            factsAvailableAtDecision := False
            relevantFactorsConsidered := False
            reasonsRecorded := False }
          decisionMaker := .sapsMember
          necessityDetermined := False } } := by
  simp [NIPrivatePremisesEntryCompliant, NIParagraph10_2EntryPowerAvailable,
    ReasonableSuspicionAssessment.SAPSMemberDetermined,
    NecessityAssessment.Determined]

/-- A suspicion attributed to a non-SAPS actor cannot support this
Instruction's paragraph 10(2) entry route. -/
example :
    ¬ NIPrivatePremisesEntryCompliant
      { informationOfViolentOffenceAgainstComplainant := True
        reasonableSuspicionAssessment := {
          basis := {
            evidenceSourceIdentified := True
            factsAvailableAtDecision := True
            relevantFactorsConsidered := True
            reasonsRecorded := True }
          decisionMaker := .adultReporter
          reasonableSuspicionFound := True }
        personWhoMayFurnishInformationInPrivateResidence := True
        entryWithoutWarrantUnderParagraph10_2 := True
        entryForInterrogationAndStatementOnly := True
        audibleDemandForAdmission := True
        purposeOfEntryAnnounced := True
        occupierRefusesAdmission := False
        forceUsed := False
        forceNecessityAssessment := {
          basis := {
            evidenceSourceIdentified := False
            factsAvailableAtDecision := False
            relevantFactorsConsidered := False
            reasonsRecorded := False }
          decisionMaker := .sapsMember
          necessityDetermined := False } } := by
  simp [NIPrivatePremisesEntryCompliant, NIParagraph10_2EntryPowerAvailable,
    ReasonableSuspicionAssessment.SAPSMemberDetermined,
    NecessityAssessment.Determined]

/-- Force is not authorised merely because entry is refused: the force
assessment must be determined by the SAPS member and find necessity. -/
example :
    ¬ NIPrivatePremisesEntryCompliant
      { informationOfViolentOffenceAgainstComplainant := True
        reasonableSuspicionAssessment := {
          basis := {
            evidenceSourceIdentified := True
            factsAvailableAtDecision := True
            relevantFactorsConsidered := True
            reasonsRecorded := True }
          decisionMaker := .sapsMember
          reasonableSuspicionFound := True }
        personWhoMayFurnishInformationInPrivateResidence := True
        entryWithoutWarrantUnderParagraph10_2 := True
        entryForInterrogationAndStatementOnly := True
        audibleDemandForAdmission := True
        purposeOfEntryAnnounced := True
        occupierRefusesAdmission := True
        forceUsed := True
        forceNecessityAssessment := {
          basis := {
            evidenceSourceIdentified := True
            factsAvailableAtDecision := True
            relevantFactorsConsidered := True
            reasonsRecorded := True }
          decisionMaker := .sapsMember
          necessityDetermined := False } } := by
  simp [NIPrivatePremisesEntryCompliant, NIParagraph10_2EntryPowerAvailable,
    ReasonableSuspicionAssessment.SAPSMemberDetermined,
    NecessityAssessment.Determined]

/-- Topic 10(3)(c): where the instruction's SAPS-member suspicion threshold
is met for multiple respondents, all must be arrested. -/
example :
    NIArrestAtSceneCompliant
      { personIsOrWasInDomesticRelationship := True
        offenceAgainstComplainant := True
        respondentAtScene := True
        reasonableSuspicionAssessment := {
          basis := {
            evidenceSourceIdentified := True
            factsAvailableAtDecision := True
            relevantFactorsConsidered := True
            reasonsRecorded := True }
          decisionMaker := .sapsMember
          reasonableSuspicionFound := True }
        offenceContainsElementOfViolence := True
        moreThanOneRespondentSuspected := True
        respondentArrestedWithoutWarrant := True
        allSuspectedRespondentsArrested := True
        sceneSecured := True
        separationNecessary := True
        complainantAndRespondentSeparated := True } := by
  simp [NIArrestAtSceneCompliant, NIParagraph10_3cMandatoryArrestRequired,
    NIParagraph10_3bDiscretionaryArrestAvailable,
    ReasonableSuspicionAssessment.SAPSMemberDetermined]

/-- A mandatory multiple-respondent case is not compliant if one of the
suspected respondents is left unarrested. -/
example :
    ¬ NIArrestAtSceneCompliant
      { personIsOrWasInDomesticRelationship := True
        offenceAgainstComplainant := True
        respondentAtScene := True
        reasonableSuspicionAssessment := {
          basis := {
            evidenceSourceIdentified := True
            factsAvailableAtDecision := True
            relevantFactorsConsidered := True
            reasonsRecorded := True }
          decisionMaker := .sapsMember
          reasonableSuspicionFound := True }
        offenceContainsElementOfViolence := True
        moreThanOneRespondentSuspected := True
        respondentArrestedWithoutWarrant := True
        allSuspectedRespondentsArrested := False
        sceneSecured := True
        separationNecessary := True
        complainantAndRespondentSeparated := True } := by
  simp [NIArrestAtSceneCompliant, NIParagraph10_3cMandatoryArrestRequired,
    NIParagraph10_3bDiscretionaryArrestAvailable,
    ReasonableSuspicionAssessment.SAPSMemberDetermined]

/-- The mandatory-arrest route cannot be triggered by violence
unconnected to the complainant; respondent status and the offence-against-
complainant condition are cumulative gateways. -/
example :
    ¬ NIArrestAtSceneCompliant
      { personIsOrWasInDomesticRelationship := True
        offenceAgainstComplainant := False
        respondentAtScene := True
        reasonableSuspicionAssessment := {
          basis := {
            evidenceSourceIdentified := True
            factsAvailableAtDecision := True
            relevantFactorsConsidered := True
            reasonsRecorded := True }
          decisionMaker := .sapsMember
          reasonableSuspicionFound := True }
        offenceContainsElementOfViolence := True
        moreThanOneRespondentSuspected := False
        respondentArrestedWithoutWarrant := True
        allSuspectedRespondentsArrested := False
        sceneSecured := True
        separationNecessary := False
        complainantAndRespondentSeparated := False } := by
  simp [NIArrestAtSceneCompliant, NIParagraph10_3cMandatoryArrestRequired,
    NIParagraph10_3bDiscretionaryArrestAvailable,
    ReasonableSuspicionAssessment.SAPSMemberDetermined]

/-- Topic 10(4): seizure without a warrant requires a SAPS-member reason
to believe and one of the two prescribed grounds. -/
example :
    NIIncidentWeaponSeizureCompliant
      { decisionMaker := .sapsMember
        memberHasReasonToBelieve := True
        threatOrIntentionToKillOrInjureWithWeapon := True
        personPossessesFirearm := False
        possessionNotInPersonOrOthersInterest := False
        physicalOrMentalCondition := False
        inclinationToViolence := False
        dependenceOnIntoxicatingLiquorOrNarcoticDrug := False
        searchWithoutWarrant := False
        seizureWithoutWarrant := True
        seizureForFirearmsControlAct102Purposes := True
        armOrAmmunitionSeized := True
        firearmSeized := False
        firearmLicenceChecked := False
        firearmUnlicensed := False
        relevantChargeRecorded := False } := by
  simp [NIIncidentWeaponSeizureCompliant, NIWeaponSeizurePowerAvailable]

/-- A warrantless search may be undertaken under the power without
inventing a duty to seize a weapon where none is seized. -/
example :
    NIIncidentWeaponSeizureCompliant
      { decisionMaker := .sapsMember
        memberHasReasonToBelieve := True
        threatOrIntentionToKillOrInjureWithWeapon := True
        personPossessesFirearm := False
        possessionNotInPersonOrOthersInterest := False
        physicalOrMentalCondition := False
        inclinationToViolence := False
        dependenceOnIntoxicatingLiquorOrNarcoticDrug := False
        searchWithoutWarrant := True
        seizureWithoutWarrant := False
        seizureForFirearmsControlAct102Purposes := True
        armOrAmmunitionSeized := False
        firearmSeized := False
        firearmLicenceChecked := False
        firearmUnlicensed := False
        relevantChargeRecorded := False } := by
  simp [NIIncidentWeaponSeizureCompliant, NIWeaponSeizurePowerAvailable]

/-- An unlicensed firearm seized under the topic 10(4) power must lead to
the relevant charge being recorded in the docket. -/
example :
    ¬ NIIncidentWeaponSeizureCompliant
      { decisionMaker := .sapsMember
        memberHasReasonToBelieve := True
        threatOrIntentionToKillOrInjureWithWeapon := True
        personPossessesFirearm := True
        possessionNotInPersonOrOthersInterest := True
        physicalOrMentalCondition := True
        inclinationToViolence := False
        dependenceOnIntoxicatingLiquorOrNarcoticDrug := False
        searchWithoutWarrant := False
        seizureWithoutWarrant := True
        seizureForFirearmsControlAct102Purposes := True
        armOrAmmunitionSeized := True
        firearmSeized := True
        firearmLicenceChecked := True
        firearmUnlicensed := True
        relevantChargeRecorded := False } := by
  simp [NIIncidentWeaponSeizureCompliant, NIWeaponSeizurePowerAvailable]


/-- Topics 9–10 are now marked as expanded operational clusters in the
21-topic register; they are still not represented as fully closed topics. -/
example :
    (nationalInstruction7TopicEntries.filter
      (fun topic => topic.number = 9 ∨ topic.number = 10 ∨
        topic.number = 11 ∨ topic.number = 12 ∨ topic.number = 13 ∨
        topic.number = 14 ∨ topic.number = 15 ∨ topic.number = 16 ∨
        topic.number = 19 ∨ topic.number = 21)).all
      (fun topic => topic.coverage = .expandedOperationalClusters) = true :=
  national_instruction_topics_nine_through_sixteen_nineteen_and_twentyone_expanded


/-! ## National Instruction topic 14 Form 1 language and acknowledgement regressions -/

/-- Official-language route: where the member can speak the language, the
translated Form 1 is handed over and explained. -/
example :
    NIForm1LanguageCompliant
      { form1ReasonablyPossibleToProvide := True
        form1HandedToComplainant := True
        complainantLanguageAscertained := True
        memberCanExplainOfficialLanguage := True
        interpreterAvailable := False
        memberCanCommunicateNonOfficialLanguage := False
        communicatorAvailable := False
        route := .officialLanguageMemberSpeaks
        officialLanguageTranslationUsed := True
        form1HandedInChosenOfficialLanguage := True
        contentsExplainedByMember := True
        interpreterRequestedToExplain := False
        interpreterExplainedContents := False
        reasonableStepsToFindInterpreter := False
        interpreterFound := False
        contentsConveyedByMemberInNonOfficialLanguage := False
        communicatorRequestedToConvey := False
        communicatorConveyedContents := False
        reasonableStepsToFindCommunicator := False
        communicatorFound := False } := by
  simp [NIForm1LanguageCompliant, NIForm1LanguageRouteCompliant]

/-- Official-language route: when the member cannot speak the language,
a person found after reasonable steps is requested to explain the notice. -/
example :
    NIForm1LanguageCompliant
      { form1ReasonablyPossibleToProvide := True
        form1HandedToComplainant := True
        complainantLanguageAscertained := True
        memberCanExplainOfficialLanguage := False
        interpreterAvailable := False
        memberCanCommunicateNonOfficialLanguage := False
        communicatorAvailable := False
        route := .officialLanguageInterpreterFoundAfterSearch
        officialLanguageTranslationUsed := True
        form1HandedInChosenOfficialLanguage := False
        contentsExplainedByMember := False
        interpreterRequestedToExplain := True
        interpreterExplainedContents := True
        reasonableStepsToFindInterpreter := True
        interpreterFound := True
        contentsConveyedByMemberInNonOfficialLanguage := False
        communicatorRequestedToConvey := False
        communicatorConveyedContents := False
        reasonableStepsToFindCommunicator := False
        communicatorFound := False } := by
  simp [NIForm1LanguageCompliant, NIForm1LanguageRouteCompliant]

/-- Where no official-language interpreter is found, the route is still
compliant only after all reasonable steps to find one. -/
example :
    NIForm1LanguageCompliant
      { form1ReasonablyPossibleToProvide := True
        form1HandedToComplainant := True
        complainantLanguageAscertained := True
        memberCanExplainOfficialLanguage := False
        interpreterAvailable := False
        memberCanCommunicateNonOfficialLanguage := False
        communicatorAvailable := False
        route := .officialLanguageNoInterpreterFound
        officialLanguageTranslationUsed := True
        form1HandedInChosenOfficialLanguage := False
        contentsExplainedByMember := False
        interpreterRequestedToExplain := False
        interpreterExplainedContents := False
        reasonableStepsToFindInterpreter := True
        interpreterFound := False
        contentsConveyedByMemberInNonOfficialLanguage := False
        communicatorRequestedToConvey := False
        communicatorConveyedContents := False
        reasonableStepsToFindCommunicator := False
        communicatorFound := False } := by
  simp [NIForm1LanguageCompliant, NIForm1LanguageRouteCompliant]

/-- A non-official language can be handled by direct communication without
inventing an official-language translation requirement. -/
example :
    NIForm1LanguageCompliant
      { form1ReasonablyPossibleToProvide := True
        form1HandedToComplainant := True
        complainantLanguageAscertained := True
        memberCanExplainOfficialLanguage := False
        interpreterAvailable := False
        memberCanCommunicateNonOfficialLanguage := True
        communicatorAvailable := False
        route := .nonOfficialLanguageMemberCommunicates
        officialLanguageTranslationUsed := False
        form1HandedInChosenOfficialLanguage := False
        contentsExplainedByMember := False
        interpreterRequestedToExplain := False
        interpreterExplainedContents := False
        reasonableStepsToFindInterpreter := False
        interpreterFound := False
        contentsConveyedByMemberInNonOfficialLanguage := True
        communicatorRequestedToConvey := False
        communicatorConveyedContents := False
        reasonableStepsToFindCommunicator := False
        communicatorFound := False } := by
  simp [NIForm1LanguageCompliant, NIForm1LanguageRouteCompliant]


/-- If an official-language interpreter is already available and the
member cannot explain the notice, the interpreter is requested to do so. -/
example :
    NIForm1LanguageCompliant
      { form1ReasonablyPossibleToProvide := True
        form1HandedToComplainant := True
        complainantLanguageAscertained := True
        memberCanExplainOfficialLanguage := False
        interpreterAvailable := True
        memberCanCommunicateNonOfficialLanguage := False
        communicatorAvailable := False
        route := .officialLanguageInterpreterAvailable
        officialLanguageTranslationUsed := True
        form1HandedInChosenOfficialLanguage := False
        contentsExplainedByMember := False
        interpreterRequestedToExplain := True
        interpreterExplainedContents := True
        reasonableStepsToFindInterpreter := False
        interpreterFound := False
        contentsConveyedByMemberInNonOfficialLanguage := False
        communicatorRequestedToConvey := False
        communicatorConveyedContents := False
        reasonableStepsToFindCommunicator := False
        communicatorFound := False } := by
  simp [NIForm1LanguageCompliant, NIForm1LanguageRouteCompliant]

/-- A non-official-language communicator is requested when available and
the member cannot communicate directly in that language. -/
example :
    NIForm1LanguageCompliant
      { form1ReasonablyPossibleToProvide := True
        form1HandedToComplainant := True
        complainantLanguageAscertained := True
        memberCanExplainOfficialLanguage := False
        interpreterAvailable := False
        memberCanCommunicateNonOfficialLanguage := False
        communicatorAvailable := True
        route := .nonOfficialLanguageCommunicatorAvailable
        officialLanguageTranslationUsed := False
        form1HandedInChosenOfficialLanguage := False
        contentsExplainedByMember := False
        interpreterRequestedToExplain := False
        interpreterExplainedContents := False
        reasonableStepsToFindInterpreter := False
        interpreterFound := False
        contentsConveyedByMemberInNonOfficialLanguage := False
        communicatorRequestedToConvey := True
        communicatorConveyedContents := True
        reasonableStepsToFindCommunicator := False
        communicatorFound := False } := by
  simp [NIForm1LanguageCompliant, NIForm1LanguageRouteCompliant]


/-- Non-official-language route: where no communicator is initially
available, reasonable steps that find one trigger the same conveyance route. -/
example :
    NIForm1LanguageCompliant
      { form1ReasonablyPossibleToProvide := True
        form1HandedToComplainant := True
        complainantLanguageAscertained := True
        memberCanExplainOfficialLanguage := False
        interpreterAvailable := False
        memberCanCommunicateNonOfficialLanguage := False
        communicatorAvailable := False
        route := .nonOfficialLanguageCommunicatorFoundAfterSearch
        officialLanguageTranslationUsed := False
        form1HandedInChosenOfficialLanguage := False
        contentsExplainedByMember := False
        interpreterRequestedToExplain := False
        interpreterExplainedContents := False
        reasonableStepsToFindInterpreter := False
        interpreterFound := False
        contentsConveyedByMemberInNonOfficialLanguage := False
        communicatorRequestedToConvey := True
        communicatorConveyedContents := True
        reasonableStepsToFindCommunicator := True
        communicatorFound := True } := by
  simp [NIForm1LanguageCompliant, NIForm1LanguageRouteCompliant]

/-- Non-official-language route: where no communicator is found, the
member must nevertheless take all reasonable steps to locate one. -/
example :
    NIForm1LanguageCompliant
      { form1ReasonablyPossibleToProvide := True
        form1HandedToComplainant := True
        complainantLanguageAscertained := True
        memberCanExplainOfficialLanguage := False
        interpreterAvailable := False
        memberCanCommunicateNonOfficialLanguage := False
        communicatorAvailable := False
        route := .nonOfficialLanguageNoCommunicatorFound
        officialLanguageTranslationUsed := False
        form1HandedInChosenOfficialLanguage := False
        contentsExplainedByMember := False
        interpreterRequestedToExplain := False
        interpreterExplainedContents := False
        reasonableStepsToFindInterpreter := False
        interpreterFound := False
        contentsConveyedByMemberInNonOfficialLanguage := False
        communicatorRequestedToConvey := False
        communicatorConveyedContents := False
        reasonableStepsToFindCommunicator := True
        communicatorFound := False } := by
  simp [NIForm1LanguageCompliant, NIForm1LanguageRouteCompliant]

/-- Topic 14(1): where it is not reasonably possible to hand over Form 1,
the conditional handover/explanation duty does not become an absolute duty. -/
example :
    NIForm1LanguageCompliant
      { form1ReasonablyPossibleToProvide := False
        form1HandedToComplainant := False
        complainantLanguageAscertained := False
        memberCanExplainOfficialLanguage := False
        interpreterAvailable := False
        memberCanCommunicateNonOfficialLanguage := False
        communicatorAvailable := False
        route := .officialLanguageNoInterpreterFound
        officialLanguageTranslationUsed := False
        form1HandedInChosenOfficialLanguage := False
        contentsExplainedByMember := False
        interpreterRequestedToExplain := False
        interpreterExplainedContents := False
        reasonableStepsToFindInterpreter := False
        interpreterFound := False
        contentsConveyedByMemberInNonOfficialLanguage := False
        communicatorRequestedToConvey := False
        communicatorConveyedContents := False
        reasonableStepsToFindCommunicator := False
        communicatorFound := False } := by
  simp [NIForm1LanguageCompliant]

/-- Topic 14(1): if handing over Form 1 is reasonably possible, failure to
hand it over defeats the conditional duty even if the language is known. -/
example :
    ¬ NIForm1LanguageCompliant
      { form1ReasonablyPossibleToProvide := True
        form1HandedToComplainant := False
        complainantLanguageAscertained := True
        memberCanExplainOfficialLanguage := True
        interpreterAvailable := False
        memberCanCommunicateNonOfficialLanguage := False
        communicatorAvailable := False
        route := .officialLanguageMemberSpeaks
        officialLanguageTranslationUsed := True
        form1HandedInChosenOfficialLanguage := True
        contentsExplainedByMember := True
        interpreterRequestedToExplain := False
        interpreterExplainedContents := False
        reasonableStepsToFindInterpreter := False
        interpreterFound := False
        contentsConveyedByMemberInNonOfficialLanguage := False
        communicatorRequestedToConvey := False
        communicatorConveyedContents := False
        reasonableStepsToFindCommunicator := False
        communicatorFound := False } := by
  simp [NIForm1LanguageCompliant, NIForm1LanguageRouteCompliant]

/-- Topic 14(5): the signature/witness sequence is conditional on language
search steps under paragraph 14(4)(c), not an unconditional signature field. -/
example :
    NIForm1AcknowledgementCompliant
      { recordingPlace := .otherLocation
        caseDocketOpened := False
        languageSearchStepsTaken := False
        recordedInOccurrenceBook := False
        occurrenceBookIncludesCASNumber := False
        recordedInPocketBook := False
        complainantAskedToSign := False
        complainantSigned := False
        complainantRefusedOrUnableToSign := False
        thirdPersonWitnessedExplanation := False
        thirdPersonAskedToSign := False
        thirdPersonSigned := False
        personActingOnBehalf := False
        sameProcedureAppliedToRepresentative := False } := by
  simp [NIForm1AcknowledgementCompliant]

/-- Topic 14(4)(c)–(6): a CSC language-search record carries the CAS number
where a docket is opened; refusal to sign invokes the witness certification. -/
example :
    NIForm1AcknowledgementCompliant
      { recordingPlace := .communityServiceCentre
        caseDocketOpened := True
        languageSearchStepsTaken := True
        recordedInOccurrenceBook := True
        occurrenceBookIncludesCASNumber := True
        recordedInPocketBook := False
        complainantAskedToSign := True
        complainantSigned := False
        complainantRefusedOrUnableToSign := True
        thirdPersonWitnessedExplanation := True
        thirdPersonAskedToSign := True
        thirdPersonSigned := True
        personActingOnBehalf := False
        sameProcedureAppliedToRepresentative := False } := by
  simp [NIForm1AcknowledgementCompliant]

/-- A third person who did not witness the explanation cannot certify the
complainant's refusal or inability to sign. -/
example :
    ¬ NIForm1AcknowledgementCompliant
      { recordingPlace := .otherLocation
        caseDocketOpened := False
        languageSearchStepsTaken := True
        recordedInOccurrenceBook := False
        occurrenceBookIncludesCASNumber := False
        recordedInPocketBook := True
        complainantAskedToSign := True
        complainantSigned := False
        complainantRefusedOrUnableToSign := True
        thirdPersonWitnessedExplanation := False
        thirdPersonAskedToSign := True
        thirdPersonSigned := True
        personActingOnBehalf := False
        sameProcedureAppliedToRepresentative := False } := by
  simp [NIForm1AcknowledgementCompliant]

/-- A person acting for the complainant receives the same Form 1 procedure. -/
example :
    NIForm1AcknowledgementCompliant
      { recordingPlace := .otherLocation
        caseDocketOpened := False
        languageSearchStepsTaken := False
        recordedInOccurrenceBook := False
        occurrenceBookIncludesCASNumber := False
        recordedInPocketBook := False
        complainantAskedToSign := False
        complainantSigned := False
        complainantRefusedOrUnableToSign := False
        thirdPersonWitnessedExplanation := False
        thirdPersonAskedToSign := False
        thirdPersonSigned := False
        personActingOnBehalf := True
        sameProcedureAppliedToRepresentative := True } := by
  simp [NIForm1AcknowledgementCompliant]


/-! ## National Instruction topics 12–13 shelter and medical assistance regressions -/

/-- Topic 12: baseline shelter assistance and local provider particulars
are required; requested contact/transport and police-vehicle constraints
remain conditional. -/
example :
    NIShelterAssistanceCompliant
      { stationOrdersCompliedWith := True
        shelterAssistanceRenderedOrArranged := True
        suitableShelterProviderParticularsGiven := True
        complainantRequestedOrganisationContact := False
        reasonablyPossibleToContactOrganisation := False
        organisationContactedOnComplainantBehalf := False
        complainantRequestedTransportAssistance := False
        transportArrangementsAssistanceProvided := False
        policeVehicleUsedForShelterTransport := False
        policeVehicleAvailable := False
        noOtherMeansOfTransport := False
        policeVehicleUsedOnlyAsLastResort := False
        complainantInformedOfOwnRisk := False } := by
  simp [NIShelterAssistanceCompliant]

/-- Topic 12: police-vehicle shelter transport is valid only as a last
resort, where the vehicle is available and no other transport exists,
with the complainant informed of the risk. -/
example :
    NIShelterAssistanceCompliant
      { stationOrdersCompliedWith := True
        shelterAssistanceRenderedOrArranged := True
        suitableShelterProviderParticularsGiven := True
        complainantRequestedOrganisationContact := True
        reasonablyPossibleToContactOrganisation := True
        organisationContactedOnComplainantBehalf := True
        complainantRequestedTransportAssistance := True
        transportArrangementsAssistanceProvided := True
        policeVehicleUsedForShelterTransport := True
        policeVehicleAvailable := True
        noOtherMeansOfTransport := True
        policeVehicleUsedOnlyAsLastResort := True
        complainantInformedOfOwnRisk := True } := by
  simp [NIShelterAssistanceCompliant]

/-- Topic 12 negative: using a police vehicle when other transport exists
does not satisfy the last-resort condition. -/
example :
    ¬ NIShelterAssistanceCompliant
      { stationOrdersCompliedWith := True
        shelterAssistanceRenderedOrArranged := True
        suitableShelterProviderParticularsGiven := True
        complainantRequestedOrganisationContact := False
        reasonablyPossibleToContactOrganisation := False
        organisationContactedOnComplainantBehalf := False
        complainantRequestedTransportAssistance := True
        transportArrangementsAssistanceProvided := True
        policeVehicleUsedForShelterTransport := True
        policeVehicleAvailable := True
        noOtherMeansOfTransport := False
        policeVehicleUsedOnlyAsLastResort := False
        complainantInformedOfOwnRisk := False } := by
  simp [NIShelterAssistanceCompliant]

/-- Topic 13: the member asks about treatment; if none is required and
no criminal charge is laid, the conditional medical/form duties do not fire. -/
example :
    NIMedicalTreatmentAssistanceCompliant
      { stationOrdersCompliedWith := True
        memberAskedWhetherTreatmentRequired := True
        medicalTreatmentRequired := False
        treatmentAssistanceOrArrangementsProvided := False
        criminalChargeLaid := False
        J88IssuedForRegisteredPractitionerCompletion := False
        SAPS308IssuedForRegisteredPractitionerCompletion := False
        transportToRegisteredPractitionerPossible := False
        transportAvailable := False
        transportArranged := False
        policeVehicleUsedForMedicalTransport := False
        noOtherMeansOfTransport := False
        policeVehicleUsedOnlyAsLastResort := False
        complainantInformedOfOwnRisk := False } := by
  simp [NIMedicalTreatmentAssistanceCompliant]

/-- Topic 13: charge laid triggers both J88 and SAPS 308; available and
possible transport to a registered practitioner must be arranged. -/
example :
    NIMedicalTreatmentAssistanceCompliant
      { stationOrdersCompliedWith := True
        memberAskedWhetherTreatmentRequired := True
        medicalTreatmentRequired := True
        treatmentAssistanceOrArrangementsProvided := True
        criminalChargeLaid := True
        J88IssuedForRegisteredPractitionerCompletion := True
        SAPS308IssuedForRegisteredPractitionerCompletion := True
        transportToRegisteredPractitionerPossible := True
        transportAvailable := True
        transportArranged := True
        policeVehicleUsedForMedicalTransport := False
        noOtherMeansOfTransport := False
        policeVehicleUsedOnlyAsLastResort := False
        complainantInformedOfOwnRisk := False } := by
  simp [NIMedicalTreatmentAssistanceCompliant]

/-- Topic 13 negative: police-vehicle medical transport is not compliant
where other transport is available. -/
example :
    ¬ NIMedicalTreatmentAssistanceCompliant
      { stationOrdersCompliedWith := True
        memberAskedWhetherTreatmentRequired := True
        medicalTreatmentRequired := True
        treatmentAssistanceOrArrangementsProvided := True
        criminalChargeLaid := False
        J88IssuedForRegisteredPractitionerCompletion := False
        SAPS308IssuedForRegisteredPractitionerCompletion := False
        transportToRegisteredPractitionerPossible := False
        transportAvailable := True
        transportArranged := False
        policeVehicleUsedForMedicalTransport := True
        noOtherMeansOfTransport := False
        policeVehicleUsedOnlyAsLastResort := False
        complainantInformedOfOwnRisk := False } := by
  simp [NIMedicalTreatmentAssistanceCompliant]

/-- Topics 11–13: at a CSC, the Occurrence Book record includes a CAS number
when a case docket is opened and medical-assistance entries describe injuries. -/
example :
    NIAssistanceRecordingCompliant
      { place := .communityServiceCentre
        caseDocketOpened := True
        assistanceRendered := True
        medicalAssistanceRecord := True
        occurrenceBookEntryMade := True
        occurrenceBookIncludesCASNumber := True
        occurrenceBookIncludesObservedInjuries := True
        pocketBookEntryMade := False
        pocketBookIncludesObservedInjuries := False } := by
  simp [NIAssistanceRecordingCompliant]

/-- Topics 11–13: outside the CSC, medical-assistance entries belong in
the member's Pocket Book and include observed injuries. -/
example :
    NIAssistanceRecordingCompliant
      { place := .otherLocation
        caseDocketOpened := False
        assistanceRendered := True
        medicalAssistanceRecord := True
        occurrenceBookEntryMade := False
        occurrenceBookIncludesCASNumber := False
        occurrenceBookIncludesObservedInjuries := False
        pocketBookEntryMade := True
        pocketBookIncludesObservedInjuries := True } := by
  simp [NIAssistanceRecordingCompliant]


/-! ## National Instruction topic 11 general assistance regressions -/

/-- Topic 11: a laid criminal charge requires a docket registered for
investigation; counselling/conciliation cannot replace that step. -/
example :
    NIGeneralAssistanceCompliant
      { assistanceReasonablyRequired := True
        assistanceRendered := True
        assistanceRequiredByStationOrders := False
        stationOrderAssistanceRendered := False
        criminalChargeLaidByComplainant := True
        docketOpenedAndRegisteredForInvestigation := True
        complainantDivertedToCounsellingOrConciliationInsteadOfDocket := False
        familyOrFriendContactedForSupport := False
        familyOrFriendContactReasonable := False
        memberAttendedToComplainant := True
        nationalInstruction2Of2012VictimEmpowermentProcedureFollowed := True } := by
  simp [NIGeneralAssistanceCompliant]

/-- Topic 11 negative: directing the complainant to counselling instead of
opening a docket after a charge is laid is non-compliant. -/
example :
    ¬ NIGeneralAssistanceCompliant
      { assistanceReasonablyRequired := True
        assistanceRendered := True
        assistanceRequiredByStationOrders := False
        stationOrderAssistanceRendered := False
        criminalChargeLaidByComplainant := True
        docketOpenedAndRegisteredForInvestigation := False
        complainantDivertedToCounsellingOrConciliationInsteadOfDocket := True
        familyOrFriendContactedForSupport := False
        familyOrFriendContactReasonable := False
        memberAttendedToComplainant := True
        nationalInstruction2Of2012VictimEmpowermentProcedureFollowed := True } := by
  simp [NIGeneralAssistanceCompliant]

/-- Topic 11: family/friend support contact is optional, but when used the
Instruction's reasonableness qualification is preserved. -/
example :
    ¬ NIGeneralAssistanceCompliant
      { assistanceReasonablyRequired := False
        assistanceRendered := False
        assistanceRequiredByStationOrders := False
        stationOrderAssistanceRendered := False
        criminalChargeLaidByComplainant := False
        docketOpenedAndRegisteredForInvestigation := False
        complainantDivertedToCounsellingOrConciliationInsteadOfDocket := False
        familyOrFriendContactedForSupport := True
        familyOrFriendContactReasonable := False
        memberAttendedToComplainant := True
        nationalInstruction2Of2012VictimEmpowermentProcedureFollowed := True } := by
  simp [NIGeneralAssistanceCompliant]


/-- NI 2/2012 is incorporated for a member who attends to the complainant;
it is not imposed by paragraph 11(5) on a member who has not attended. -/
example :
    NIGeneralAssistanceCompliant
      { assistanceReasonablyRequired := False
        assistanceRendered := False
        assistanceRequiredByStationOrders := False
        stationOrderAssistanceRendered := False
        criminalChargeLaidByComplainant := False
        docketOpenedAndRegisteredForInvestigation := False
        complainantDivertedToCounsellingOrConciliationInsteadOfDocket := False
        familyOrFriendContactedForSupport := False
        familyOrFriendContactReasonable := False
        memberAttendedToComplainant := False
        nationalInstruction2Of2012VictimEmpowermentProcedureFollowed := False } := by
  simp [NIGeneralAssistanceCompliant]

/-- Station-order assistance is a distinct mandatory route; a member cannot
omit it merely because no additional general assistance was assessed. -/
example :
    ¬ NIGeneralAssistanceCompliant
      { assistanceReasonablyRequired := False
        assistanceRendered := False
        assistanceRequiredByStationOrders := True
        stationOrderAssistanceRendered := False
        criminalChargeLaidByComplainant := False
        docketOpenedAndRegisteredForInvestigation := False
        complainantDivertedToCounsellingOrConciliationInsteadOfDocket := False
        familyOrFriendContactedForSupport := False
        familyOrFriendContactReasonable := False
        memberAttendedToComplainant := True
        nationalInstruction2Of2012VictimEmpowermentProcedureFollowed := True } := by
  simp [NIGeneralAssistanceCompliant]

/-- Topic 11(4): a CSC assistance record must carry the CAS number when a
docket has been opened. -/
example :
    ¬ NIAssistanceRecordingCompliant
      { place := .communityServiceCentre
        caseDocketOpened := True
        assistanceRendered := True
        medicalAssistanceRecord := False
        occurrenceBookEntryMade := True
        occurrenceBookIncludesCASNumber := False
        occurrenceBookIncludesObservedInjuries := False
        pocketBookEntryMade := False
        pocketBookIncludesObservedInjuries := False } := by
  simp [NIAssistanceRecordingCompliant]

/-- Topic 13(3): observed injuries must be recorded with the medical
assistance entry, irrespective of whether it is made at the CSC or elsewhere. -/
example :
    ¬ NIAssistanceRecordingCompliant
      { place := .otherLocation
        caseDocketOpened := False
        assistanceRendered := True
        medicalAssistanceRecord := True
        occurrenceBookEntryMade := False
        occurrenceBookIncludesCASNumber := False
        occurrenceBookIncludesObservedInjuries := False
        pocketBookEntryMade := True
        pocketBookIncludesObservedInjuries := False } := by
  simp [NIAssistanceRecordingCompliant]

/-! ## National Instruction topics 17–18 misconduct and reporting regressions -/

example :
    (NIMisconductTopicPage 17 = [48,49,50]) ∧
    (NIMisconductTopicPage 18 = [50,51,52]) ∧
    NIMisconductReturnRecipients.length = 3 ∧
    NIMisconductOutcomeCodes.length = 7 := by decide

/-- Initial allegation and outcome reports use separate forms and separate
48-hour awareness clocks, but the same three prescribed recipients. -/
example :
    NI508eInitialReportCompliant
      { commanderAwareOfMisconductAllegation := True,
        SAPS508eCompleted := True,
        completedWithin48HoursOfAwareness := True,
        sentToProvincialHeadVisiblePolicing := True,
        sentToProvincialHeadDisciplineManagement := True,
        sentToRelevantDistrictCommissioner := True } ∧
    NI508fOutcomeReportCompliant
      { commanderAwareOfDisciplinaryOutcome := True,
        SAPS508fCompleted := True,
        completedWithin48HoursOfAwareness := True,
        sentToProvincialHeadVisiblePolicing := True,
        sentToProvincialHeadDisciplineManagement := True,
        sentToRelevantDistrictCommissioner := True } := by
  exact ⟨by simp [NI508eInitialReportCompliant],
    by simp [NI508fOutcomeReportCompliant]⟩

/-- Missing any prescribed recipient defeats the corresponding report
obligation; completing the initial report does not satisfy the outcome
report requirement. -/
example :
    ¬ NI508eInitialReportCompliant
      { commanderAwareOfMisconductAllegation := True,
        SAPS508eCompleted := True,
        completedWithin48HoursOfAwareness := True,
        sentToProvincialHeadVisiblePolicing := True,
        sentToProvincialHeadDisciplineManagement := True,
        sentToRelevantDistrictCommissioner := False } ∧
    ¬ NI508fOutcomeReportCompliant
      { commanderAwareOfDisciplinaryOutcome := True,
        SAPS508fCompleted := True,
        completedWithin48HoursOfAwareness := True,
        sentToProvincialHeadVisiblePolicing := True,
        sentToProvincialHeadDisciplineManagement := False,
        sentToRelevantDistrictCommissioner := True } := by
  constructor <;> simp [NI508eInitialReportCompliant, NI508fOutcomeReportCompliant]

/-- A continuing disciplinary matter retains its original monthly serial. -/
example :
    NIContinuingMisconductCaseCompliant
      { disciplinaryProceedingsStillIncomplete := True,
        includedInFollowingMonthReturn := True,
        originalMonthlySerialRetained := True } ∧
    ¬ NIContinuingMisconductCaseCompliant
      { disciplinaryProceedingsStillIncomplete := True,
        includedInFollowingMonthReturn := True,
        originalMonthlySerialRetained := False } := by
  constructor <;> simp [NIContinuingMisconductCaseCompliant]

/-- The three-stage monthly return preserves the third/seventh/tenth
working-day deadlines and both provincial reporting destinations. -/
example :
    NI508MonthlyReturnCompliant
      { previousMonthMisconductAllegations := True,
        stationReturnWithSupportingDocumentsBeforeThirdWorkingDay := True,
        submittedToDistrictCommissioner := True,
        districtConsolidatedReturnBeforeSeventhWorkingDay := True,
        districtReturnSubmittedToProvincialCommissioner := True,
        provincialConsolidatedReturnBeforeTenthWorkingDay := True,
        provincialReturnSubmittedToProvincialSecretariat := True,
        provincialReturnSubmittedToDivisionalCommissionerForParliament := True } ∧
    ¬ NI508MonthlyReturnCompliant
      { previousMonthMisconductAllegations := True,
        stationReturnWithSupportingDocumentsBeforeThirdWorkingDay := True,
        submittedToDistrictCommissioner := True,
        districtConsolidatedReturnBeforeSeventhWorkingDay := True,
        districtReturnSubmittedToProvincialCommissioner := True,
        provincialConsolidatedReturnBeforeTenthWorkingDay := True,
        provincialReturnSubmittedToProvincialSecretariat := True,
        provincialReturnSubmittedToDivisionalCommissionerForParliament := False } := by
  constructor <;> simp [NI508MonthlyReturnCompliant]



/-! ## National Instruction topic 15(1) monitoring assignment and interaction regressions -/

/-- Topic 15(1): a court-directed monitoring assignment includes immediate
member assignment, directed contact/visit intervals, danger response,
respondent service without the Annexure, full authority explanation,
complainant notification and the timed service return. -/
example :
    NISafetyMonitoringAssignmentCompliant
      { noticeReceivedByStationCommander := True
        memberAssignedImmediately := True
        monitoringPeriodSpecified := True
        regularElectronicContactOrdered := True
        contactIntervalsFollowed := True
        regularJointResidenceVisitsOrdered := True
        visitsAndPrivateCommunicationFollowed := True
        memberContactsComplainantAsSoonAsPossible := True
        initialContactDetailsRecorded := True
        complainantIndicatesDanger := True
        memberRespondsOrDispatchesImmediately := True
        anyPersonInDangerAtScene := True
        paragraph10_3ActionTaken := True
        respondentServed := True
        respondentServedWithin24Hours := True
        respondentCopyExcludesAnnexure := True
        serviceByHandOrElectronically := True
        explanationModeAppropriate := True
        respondentInformedOfContactAndVisitAuthority := True
        respondentInformedOfEntryAndMinimumForceAuthority := True
        respondentInformedOfRecordingAndActionDuties := True
        respondentInformedOfCourtReportingDuty := True
        complainantContactedImmediatelyAfterService := True
        unableToServeWithin24Hours := False
        complainantContactedForWhereaboutsAssistance := False
        whereaboutsResponseRecordedInPocketBook := False
        complainantContactedInPersonForWhereabouts := False
        complainantAskedToSignWhereaboutsEntry := False
        unableDespiteComplainantAssistance := False
        nonServiceReturnFiledWithin12HoursOfInability := False
        nonServiceReasonsRecorded := False
        locatingStepsAndOutcomeRecorded := False
        serviceReturnFiledWithin12Hours := True
        actionsRecordedInPocketBookOrOccurrenceBook := True
        complainantPresentDuringAssistance := True
        complainantAskedToSignActionEntry := True } := by
  simp [NISafetyMonitoringAssignmentCompliant]

/-- Topic 15(1): where service remains impossible despite the complainant's
assistance, a non-service return and Pocket Book locating record are required. -/
example :
    NISafetyMonitoringAssignmentCompliant
      { noticeReceivedByStationCommander := True
        memberAssignedImmediately := True
        monitoringPeriodSpecified := True
        regularElectronicContactOrdered := False
        contactIntervalsFollowed := False
        regularJointResidenceVisitsOrdered := False
        visitsAndPrivateCommunicationFollowed := False
        memberContactsComplainantAsSoonAsPossible := True
        initialContactDetailsRecorded := True
        complainantIndicatesDanger := False
        memberRespondsOrDispatchesImmediately := False
        anyPersonInDangerAtScene := False
        paragraph10_3ActionTaken := False
        respondentServed := False
        respondentServedWithin24Hours := False
        respondentCopyExcludesAnnexure := False
        serviceByHandOrElectronically := False
        explanationModeAppropriate := False
        respondentInformedOfContactAndVisitAuthority := False
        respondentInformedOfEntryAndMinimumForceAuthority := False
        respondentInformedOfRecordingAndActionDuties := False
        respondentInformedOfCourtReportingDuty := False
        complainantContactedImmediatelyAfterService := False
        unableToServeWithin24Hours := True
        complainantContactedForWhereaboutsAssistance := True
        whereaboutsResponseRecordedInPocketBook := True
        complainantContactedInPersonForWhereabouts := True
        complainantAskedToSignWhereaboutsEntry := True
        unableDespiteComplainantAssistance := True
        nonServiceReturnFiledWithin12HoursOfInability := True
        nonServiceReasonsRecorded := True
        locatingStepsAndOutcomeRecorded := True
        serviceReturnFiledWithin12Hours := False
        actionsRecordedInPocketBookOrOccurrenceBook := True
        complainantPresentDuringAssistance := True
        complainantAskedToSignActionEntry := True } := by
  simp [NISafetyMonitoringAssignmentCompliant]

/-- Topic 15(1)(f)–(h): every interaction records the required enquiries,
responses and time; email and visit records use their respective books. -/
example :
    NISafetyMonitoringInteractionCompliant
      { interactionOccurred := True
        harmOrThreatToComplainantOrRelatedPersonEnquired := True
        propertyDamageOrThreatEnquired := True
        animalHarmOrThreatEnquired := True
        responsesRecorded := True
        interactionDateAndTimeRecorded := True
        medicalAssistanceRequired := True
        paragraph13MedicalProcedureFollowed := True
        shelterReferralRequired := True
        paragraph12ShelterProcedureFollowed := True
        respondentConductConstitutesOffence := True
        complainantAdvisedOfRightToCriminalComplaint := True
        contactByEmail := True
        occurrenceBookEntryMade := True
        visitToJointResidence := True
        pocketBookEntryMade := True
        observationsAndComplainantCommunicationRecorded := True
        complainantAskedToSignAfterVisit := True } := by
  simp [NISafetyMonitoringInteractionCompliant]

/-- Topic 15(1): the expiry report is a single Form 11, filed within 48
hours, with the monthly 39/4/2/3 file and proof of receipt. -/
example :
    NISafetyMonitoringFileControlCompliant
      { monitoringPeriodExpired := True
        singleForm11Completed := True
        form11SubmittedWithin48Hours := True
        monthlySeparateFileOpened := True
        monthlyFileReferenceCorrect := True
        allMonthlyNoticesFiled := True
        proofOfClerkReceiptFiled := True } := by
  simp [NISafetyMonitoringFileControlCompliant]

/-- Topic 15(1) negative: expiry without a Form 11 report is non-compliant. -/
example :
    ¬ NISafetyMonitoringFileControlCompliant
      { monitoringPeriodExpired := True
        singleForm11Completed := False
        form11SubmittedWithin48Hours := False
        monthlySeparateFileOpened := True
        monthlyFileReferenceCorrect := True
        allMonthlyNoticesFiled := True
        proofOfClerkReceiptFiled := True } := by
  simp [NISafetyMonitoringFileControlCompliant]


/-- Topic 17 exemption is an exceptional, documented route with distinct
commander, district and provincial stages; a missed 30-day step fails. -/
example :
    NIExemptionApplicationCompliant
      { commanderOfDefaultingMember := True,
        commanderConsidersNoDisciplineShouldBeInstituted := True,
        exemptionApplicationSentToCivilianSecretariat := True,
        fullReportWithReasonsAttached := True,
        occurrenceBookEntryAttachedWhereApplicable := True,
        pocketBookEntryAttachedWhereApplicable := True,
        arrestWarrantAttachedWhereApplicable := True,
        investigatingOfficerStatementAttachedWhereDocketOpened := True,
        complainantStatementAttachedWhereApplicable := True,
        applicationForwardedToDistrictWithin30DaysOfComplaint := True,
        districtCommissionerAgreesNoDiscipline := True,
        districtSubmissionToProvincialCommissionerWithin14Days := True,
        provincialCommissionerAgreesNoDiscipline := True,
        provincialCommissionerImmediatelySubmitsToProvincialSecretariat := True,
        noSecretariatResponseWithin30Days := True,
        provincialOfficeInformedCommissionerOfSecretariatStatus := True } ∧
    ¬ NIExemptionApplicationCompliant
      { commanderOfDefaultingMember := True,
        commanderConsidersNoDisciplineShouldBeInstituted := True,
        exemptionApplicationSentToCivilianSecretariat := True,
        fullReportWithReasonsAttached := True,
        occurrenceBookEntryAttachedWhereApplicable := True,
        pocketBookEntryAttachedWhereApplicable := True,
        arrestWarrantAttachedWhereApplicable := True,
        investigatingOfficerStatementAttachedWhereDocketOpened := True,
        complainantStatementAttachedWhereApplicable := True,
        applicationForwardedToDistrictWithin30DaysOfComplaint := False,
        districtCommissionerAgreesNoDiscipline := False,
        districtSubmissionToProvincialCommissionerWithin14Days := False,
        provincialCommissionerAgreesNoDiscipline := False,
        provincialCommissionerImmediatelySubmitsToProvincialSecretariat := False,
        noSecretariatResponseWithin30Days := False,
        provincialOfficeInformedCommissionerOfSecretariatStatus := False } := by
  constructor <;> simp [NIExemptionApplicationCompliant]

/-- Provincial oversight preserves conditional forum attendance: designation
creates the attendance duty, not a free-standing requirement where nobody
has been designated. -/
example :
    NIProvincialDisciplineOversightCompliant
      { disciplinaryProceedingsUnderActSection18_4 := True,
        monthlyProgressReportToDistrictByStationOrUnitCommander := True,
        monthlyProvincialCommissionerImplementationReport := True,
        provincialCommissionerDesignatedForumMembers := True,
        designatedMembersAttendProvincialComplianceForum := True } ∧
    ¬ NIProvincialDisciplineOversightCompliant
      { disciplinaryProceedingsUnderActSection18_4 := True,
        monthlyProgressReportToDistrictByStationOrUnitCommander := True,
        monthlyProvincialCommissionerImplementationReport := True,
        provincialCommissionerDesignatedForumMembers := True,
        designatedMembersAttendProvincialComplianceForum := False } := by
  constructor <;> simp [NIProvincialDisciplineOversightCompliant]



/-! ## National Instruction topic 15(2) court-ordered weapon seizure regressions -/

/-- Topic 15(2): a court-ordered weapon seizure is handed into station
custody, tagged, retained for the court's period and handled under the
cross-referenced exhibit procedures; the final-order fitness inquiry is
separately completed. -/
example :
    NICourtOrderedWeaponSeizureCompliant
      { courtOrdersSeizure := True
        weaponInRespondentPossessionOrControl := True
        weaponSeized := True
        weaponCategory := .initiationFirearmAsPrinted
        handedInAtPoliceStation := True
        SAPS13TagAttached := True
        retainedForCourtDeterminedPeriod := True
        FCASection102Or103ProcedureFollowed := True
        NationalInstruction8Of2017ProcedureFollowed := True
        StandingOrderGeneral336Followed := True
        weaponDisposedOf := True
        disposalAuthorisedByCourtOrder := True
        weaponReturned := True
        courtOrderAuthorisesReturn := True
        respondentIsWeaponOwner := False
        returnedToRespondent := False
        returnedToOwner := True
        returnConditionsSetByCourt := True
        finalProtectionOrderIssued := True
        clerkNotifiedStationCommanderAndDivisionalCommissioner := True
        stationCommanderDeterminedFirearmAuthorisations := True
        stationCommanderInstitutedSection102FitnessInquiry := True
        fitnessDecisionCommunicatedToDivisionalCommissioner := True } := by
  simp [NICourtOrderedWeaponSeizureCompliant,
    NIParagraph15_2RequiresFCA102or103]

/-- Topic 15(2) negative: every seized weapon must receive a SAPS 13 tag
and remain in custody for the court-determined period. -/
example :
    ¬ NICourtOrderedWeaponSeizureCompliant
      { courtOrdersSeizure := True
        weaponInRespondentPossessionOrControl := True
        weaponSeized := True
        weaponCategory := .otherWeapon
        handedInAtPoliceStation := True
        SAPS13TagAttached := False
        retainedForCourtDeterminedPeriod := True
        FCASection102Or103ProcedureFollowed := False
        NationalInstruction8Of2017ProcedureFollowed := True
        StandingOrderGeneral336Followed := True
        weaponDisposedOf := False
        disposalAuthorisedByCourtOrder := False
        weaponReturned := False
        courtOrderAuthorisesReturn := False
        respondentIsWeaponOwner := True
        returnedToRespondent := False
        returnedToOwner := False
        returnConditionsSetByCourt := False
        finalProtectionOrderIssued := False
        clerkNotifiedStationCommanderAndDivisionalCommissioner := False
        stationCommanderDeterminedFirearmAuthorisations := False
        stationCommanderInstitutedSection102FitnessInquiry := False
        fitnessDecisionCommunicatedToDivisionalCommissioner := False } := by
  simp [NICourtOrderedWeaponSeizureCompliant,
    NIParagraph15_2RequiresFCA102or103]

/-- Topic 15(2) negative: a listed FCA weapon category triggers the s 102
or s 103 process; an unimplemented category route is not accepted. -/
example :
    ¬ NICourtOrderedWeaponSeizureCompliant
      { courtOrdersSeizure := True
        weaponInRespondentPossessionOrControl := True
        weaponSeized := True
        weaponCategory := .initiationFirearmAsPrinted
        handedInAtPoliceStation := True
        SAPS13TagAttached := True
        retainedForCourtDeterminedPeriod := True
        FCASection102Or103ProcedureFollowed := False
        NationalInstruction8Of2017ProcedureFollowed := True
        StandingOrderGeneral336Followed := True
        weaponDisposedOf := False
        disposalAuthorisedByCourtOrder := False
        weaponReturned := False
        courtOrderAuthorisesReturn := False
        respondentIsWeaponOwner := True
        returnedToRespondent := False
        returnedToOwner := False
        returnConditionsSetByCourt := False
        finalProtectionOrderIssued := False
        clerkNotifiedStationCommanderAndDivisionalCommissioner := False
        stationCommanderDeterminedFirearmAuthorisations := False
        stationCommanderInstitutedSection102FitnessInquiry := False
        fitnessDecisionCommunicatedToDivisionalCommissioner := False } := by
  simp [NICourtOrderedWeaponSeizureCompliant,
    NIParagraph15_2RequiresFCA102or103]

/-- Topic 15(2): when the respondent is not the owner, return must be to
the owner and only under a court order and court-set conditions. -/
example :
    ¬ NICourtOrderedWeaponSeizureCompliant
      { courtOrdersSeizure := False
        weaponInRespondentPossessionOrControl := False
        weaponSeized := False
        weaponCategory := .otherWeapon
        handedInAtPoliceStation := False
        SAPS13TagAttached := False
        retainedForCourtDeterminedPeriod := False
        FCASection102Or103ProcedureFollowed := False
        NationalInstruction8Of2017ProcedureFollowed := False
        StandingOrderGeneral336Followed := False
        weaponDisposedOf := False
        disposalAuthorisedByCourtOrder := False
        weaponReturned := True
        courtOrderAuthorisesReturn := True
        respondentIsWeaponOwner := False
        returnedToRespondent := True
        returnedToOwner := False
        returnConditionsSetByCourt := True
        finalProtectionOrderIssued := False
        clerkNotifiedStationCommanderAndDivisionalCommissioner := False
        stationCommanderDeterminedFirearmAuthorisations := False
        stationCommanderInstitutedSection102FitnessInquiry := False
        fitnessDecisionCommunicatedToDivisionalCommissioner := False } := by
  simp [NICourtOrderedWeaponSeizureCompliant,
    NIParagraph15_2RequiresFCA102or103]


/-! ## National Instruction topic 15(5) property-collection regressions -/

/-- Accompaniment is restricted to the place and property in the order,
requires safety measures, and a reasonable alternative time where no other
peace officer is available for immediate attendance. -/
example :
    NIPropertyCollectionAssistanceCompliant
      { courtOrderDirectsPeaceOfficerAccompaniment := True,
        memberApproachedForAccompaniment := True,
        collectionPlaceSpecifiedInProtectionOrder := True,
        propertySpecifiedInProtectionOrder := True,
        memberAccompaniesComplainant := True,
        reasonableSafetyStepsTakenDuringCollection := True,
        memberInvolvedInOwnershipDispute := False,
        privateDwellingToBeEntered := True,
        audibleDemandForAdmissionMade := True,
        occupantInformedOfPurposeOfEntry := True,
        respondentRefusesConsentAfterDemand := False,
        memberCannotAccompanyImmediately := True,
        noOtherPeaceOfficerAvailable := True,
        reasonableAlternativeTimeArranged := True } ∧
    ¬ NIPropertyCollectionAssistanceCompliant
      { courtOrderDirectsPeaceOfficerAccompaniment := True,
        memberApproachedForAccompaniment := True,
        collectionPlaceSpecifiedInProtectionOrder := True,
        propertySpecifiedInProtectionOrder := True,
        memberAccompaniesComplainant := True,
        reasonableSafetyStepsTakenDuringCollection := True,
        memberInvolvedInOwnershipDispute := False,
        privateDwellingToBeEntered := True,
        audibleDemandForAdmissionMade := True,
        occupantInformedOfPurposeOfEntry := True,
        respondentRefusesConsentAfterDemand := False,
        memberCannotAccompanyImmediately := True,
        noOtherPeaceOfficerAvailable := True,
        reasonableAlternativeTimeArranged := False } := by
  constructor <;> simp [NIPropertyCollectionAssistanceCompliant]

/-- The force provision is conditional: no forced entry power without
audible demand, notice of purpose and refusal; force used must be necessary. -/
example :
    NIPropertyCollectionForceAuthorised
      { audibleDemandForAdmissionMade := True,
        occupantInformedOfPurposeOfEntry := True,
        respondentRefusesConsentAfterDemand := True,
        refusalConstitutesContemptOfCourt := True,
        memberElectsToUseForce := True,
        memberElectsToArrestRespondent := True,
        forceReasonablyNecessaryToOvercomeResistance := True,
        doorOrWindowBrokenOnlyIfReasonablyNecessary := True } ∧
    ¬ NIPropertyCollectionForceAuthorised
      { audibleDemandForAdmissionMade := False,
        occupantInformedOfPurposeOfEntry := True,
        respondentRefusesConsentAfterDemand := True,
        refusalConstitutesContemptOfCourt := True,
        memberElectsToUseForce := True,
        memberElectsToArrestRespondent := True,
        forceReasonablyNecessaryToOvercomeResistance := True,
        doorOrWindowBrokenOnlyIfReasonablyNecessary := True } := by
  constructor <;> simp [NIPropertyCollectionForceAuthorised]



/-- A member must not become an arbiter of ownership in the collection
process; safety assistance and ownership adjudication are distinct. -/
example :
    ¬ NIPropertyCollectionAssistanceCompliant
      { courtOrderDirectsPeaceOfficerAccompaniment := True,
        memberApproachedForAccompaniment := True,
        collectionPlaceSpecifiedInProtectionOrder := True,
        propertySpecifiedInProtectionOrder := True,
        memberAccompaniesComplainant := True,
        reasonableSafetyStepsTakenDuringCollection := True,
        memberInvolvedInOwnershipDispute := True,
        privateDwellingToBeEntered := False,
        audibleDemandForAdmissionMade := False,
        occupantInformedOfPurposeOfEntry := False,
        respondentRefusesConsentAfterDemand := False,
        memberCannotAccompanyImmediately := False,
        noOtherPeaceOfficerAvailable := False,
        reasonableAlternativeTimeArranged := False } := by
  simp [NIPropertyCollectionAssistanceCompliant]

/-- The arrest power requires the refusal/contempt branch; it is not
triggered merely by a request for accompaniment. -/
example :
    NIPropertyCollectionArrestAuthorised
      { audibleDemandForAdmissionMade := True,
        occupantInformedOfPurposeOfEntry := True,
        respondentRefusesConsentAfterDemand := True,
        refusalConstitutesContemptOfCourt := True,
        memberElectsToUseForce := False,
        memberElectsToArrestRespondent := True,
        forceReasonablyNecessaryToOvercomeResistance := False,
        doorOrWindowBrokenOnlyIfReasonablyNecessary := False } ∧
    ¬ NIPropertyCollectionArrestAuthorised
      { audibleDemandForAdmissionMade := True,
        occupantInformedOfPurposeOfEntry := True,
        respondentRefusesConsentAfterDemand := False,
        refusalConstitutesContemptOfCourt := False,
        memberElectsToUseForce := False,
        memberElectsToArrestRespondent := True,
        forceReasonablyNecessaryToOvercomeResistance := False,
        doorOrWindowBrokenOnlyIfReasonablyNecessary := False } := by
  constructor <;> simp [NIPropertyCollectionArrestAuthorised]



/-! ## National Instruction topic 16 register and file-control regressions -/

/-- Topic 16(1), (8): an attended complainant gets a fresh, complete 508(b)
entry even where a prior entry exists; order receipt and breach each get
their own complete entry, and safety notices enter SAPS 264 before filing. -/
example :
    NIIncidentRegisterEntryCompliant
      { incidentReportedToPoliceStation := True
        stationCommanderEnsuresRegisterAccuracy := True
        SAPS508bEntryMade := True
        complainantAttendedTo := True
        SAPS508aCompleted := True
        priorEntryExists := True
        newSAPS508bEntryMadeForAttendance := True
        allColumnsCompletedForAttendance := True
        protectionOrderReceived := True
        newSAPS508bEntryMadeForProtectionOrder := True
        allColumnsCompletedForProtectionOrder := True
        breachReported := True
        newSAPS508bEntryMadeForBreach := True
        allColumnsCompletedForBreach := True
        safetyMonitoringNoticeReceived := True
        SAPS264ProcessRegisterEntryMadeBeforeFiling := True
        StandingOrderGeneral307ProcedureFollowed := True } := by
  simp [NIIncidentRegisterEntryCompliant]

/-- Topic 16 negative: an earlier entry does not excuse a new SAPS 508(b)
entry when a complainant is attended to. -/
example :
    ¬ NIIncidentRegisterEntryCompliant
      { incidentReportedToPoliceStation := True
        stationCommanderEnsuresRegisterAccuracy := True
        SAPS508bEntryMade := True
        complainantAttendedTo := True
        SAPS508aCompleted := True
        priorEntryExists := True
        newSAPS508bEntryMadeForAttendance := False
        allColumnsCompletedForAttendance := True
        protectionOrderReceived := False
        newSAPS508bEntryMadeForProtectionOrder := False
        allColumnsCompletedForProtectionOrder := False
        breachReported := False
        newSAPS508bEntryMadeForBreach := False
        allColumnsCompletedForBreach := False
        safetyMonitoringNoticeReceived := False
        SAPS264ProcessRegisterEntryMadeBeforeFiling := False
        StandingOrderGeneral307ProcedureFollowed := False } := by
  simp [NIIncidentRegisterEntryCompliant]

/-- Topic 16(2): a municipal-police incident copy is requested and obtained;
the transfer is recorded in red ink with the municipal serial and CAS docket. -/
example :
    NIMunicipalPoliceIncidentTransferCompliant
      { complainantLaysChargeAfterMunicipalPoliceReport := True
        copyRequestedFromComplainant := True
        municipalSAPS508aCopyAvailable := True
        copyObtained := True
        municipalOfficeContactedForCopy := False
        incidentEnteredInRedInk := True
        municipalMonthlySerialRecordedInColumn6 := True
        docketOpenedAndRegisteredOnCAS := True } := by
  simp [NIMunicipalPoliceIncidentTransferCompliant]

/-- Topic 16(2) alternative: if the complainant has no municipal SAPS 508(a)
copy, the member contacts the municipal office to obtain it. -/
example :
    NIMunicipalPoliceIncidentTransferCompliant
      { complainantLaysChargeAfterMunicipalPoliceReport := True
        copyRequestedFromComplainant := True
        municipalSAPS508aCopyAvailable := False
        copyObtained := False
        municipalOfficeContactedForCopy := True
        incidentEnteredInRedInk := True
        municipalMonthlySerialRecordedInColumn6 := True
        docketOpenedAndRegisteredOnCAS := True } := by
  simp [NIMunicipalPoliceIncidentTransferCompliant]

/-- Topic 16(3)–(10): monthly incident files, no-charge/no-arrest reasons,
separate protection-order files, SAPS 264/SAPS 5 controls, inspections and
approved disposal are all represented. -/
example :
    NIIncidentFileControlCompliant
      { incidentDocumentedOnSAPS508a := True
        monthlyIncidentFileOpened := True
        monthlyIncidentFileReferenceCorrect := True
        monthRecordedInFileReference := True
        allMonthlySAPS508aFormsFiled := True
        noChargeOrArrestAfterSceneAttendance := True
        reasonsRecordedInPocketBook := True
        reasonsRecordedInOccurrenceBook := True
        protectionOrderOrNoticeOrWarrantReceived := True
        protectionOrderOrSafetyMonitoringNoticeReceived := True
        protectionOrderReceivedForService := True
        separateProtectionOrderFileOpened := True
        protectionOrderFileReferenceCorrect := True
        caseNumberAllocatedToProtectionOrderFile := True
        protectionOrderFileAccessibleAfterHours := True
        SAPS264ProcessRegisterEntryMadeBeforeFiling := True
        SAPS5DiaryCopyAttachedToProtectionOrdersReceivedForService := True
        serviceStepsRecordedAndInspected := True
        recordInspectionsPerformedUnderApplicablePrescripts := True
        filesDisposed := False
        disposalAuthorisedByApprovedSchedule := False } := by
  simp [NIIncidentFileControlCompliant]

/-- Topic 16 negative: a file disposal without the approved disposal
authorisation is not compliant. -/
example :
    ¬ NIIncidentFileControlCompliant
      { incidentDocumentedOnSAPS508a := False
        monthlyIncidentFileOpened := False
        monthlyIncidentFileReferenceCorrect := False
        monthRecordedInFileReference := False
        allMonthlySAPS508aFormsFiled := False
        noChargeOrArrestAfterSceneAttendance := False
        reasonsRecordedInPocketBook := False
        reasonsRecordedInOccurrenceBook := False
        protectionOrderOrNoticeOrWarrantReceived := False
        protectionOrderOrSafetyMonitoringNoticeReceived := False
        protectionOrderReceivedForService := False
        separateProtectionOrderFileOpened := False
        protectionOrderFileReferenceCorrect := False
        caseNumberAllocatedToProtectionOrderFile := False
        protectionOrderFileAccessibleAfterHours := False
        SAPS264ProcessRegisterEntryMadeBeforeFiling := False
        SAPS5DiaryCopyAttachedToProtectionOrdersReceivedForService := False
        serviceStepsRecordedAndInspected := False
        recordInspectionsPerformedUnderApplicablePrescripts := True
        filesDisposed := True
        disposalAuthorisedByApprovedSchedule := False } := by
  simp [NIIncidentFileControlCompliant]


/-- Even after a proper audible demand, force is not authorised if the
respondent has not refused consent. -/
example :
    ¬ NIPropertyCollectionForceAuthorised
      { audibleDemandForAdmissionMade := True,
        occupantInformedOfPurposeOfEntry := True,
        respondentRefusesConsentAfterDemand := False,
        refusalConstitutesContemptOfCourt := False,
        memberElectsToUseForce := True,
        memberElectsToArrestRespondent := False,
        forceReasonablyNecessaryToOvercomeResistance := True,
        doorOrWindowBrokenOnlyIfReasonablyNecessary := True } := by
  simp [NIPropertyCollectionForceAuthorised]



/-! ## National Instruction topic 16 clerk-copy and inspection regressions -/

/-- The clerk's certified-copy forwarding duty is tied to the complainant's
chosen CSC and applies to protection orders and warrants. -/
example :
    NIClerkCertifiedCopyDistributionCompliant
      { certifiedProtectionOrderIssued := True,
        certifiedWarrantOfArrestIssued := False,
        complainantChoiceOfCommunityServiceCentreKnown := True,
        certifiedCopiesForwardedToChosenCommunityServiceCentre := True } ∧
    ¬ NIClerkCertifiedCopyDistributionCompliant
      { certifiedProtectionOrderIssued := True,
        certifiedWarrantOfArrestIssued := True,
        complainantChoiceOfCommunityServiceCentreKnown := True,
        certifiedCopiesForwardedToChosenCommunityServiceCentre := False } := by
  constructor <;> simp [NIClerkCertifiedCopyDistributionCompliant]

/-- First-level, second-level and provincial inspections retain their
separate source-prescribed instruments. -/
example :
    NIIncidentRecordInspectionCompliant
      { domesticViolenceRecordsExist := True,
        firstLevelInspectionConducted := True,
        StandingOrderGeneral301Followed := True,
        StandingOrderGeneral256Followed := True,
        secondLevelInspectionConducted := True,
        NationalInstruction2Of2015Followed := True,
        NationalInstruction13Of2016Followed := True,
        provincialInspectionConducted := True,
        StandingOrderGeneral225Followed := True } ∧
    ¬ NIIncidentRecordInspectionCompliant
      { domesticViolenceRecordsExist := True,
        firstLevelInspectionConducted := True,
        StandingOrderGeneral301Followed := True,
        StandingOrderGeneral256Followed := True,
        secondLevelInspectionConducted := True,
        NationalInstruction2Of2015Followed := False,
        NationalInstruction13Of2016Followed := True,
        provincialInspectionConducted := True,
        StandingOrderGeneral225Followed := True } := by
  constructor <;> simp [NIIncidentRecordInspectionCompliant]



/-! ## National Instruction topic 19 complete monthly incident-return regressions -/

/-- Topic 19: a station return contains all fourteen prescribed count
categories, supporting documents and the third/seventh/tenth working-day
station/district/provincial consolidation chain. Zero is a reported count. -/
example :
    NIIncidentMonthlyReturnCompliant
      { domesticViolenceIncidentsReported := some 0
        municipalPoliceReferrals := some 0
        membersTrainedInDomesticViolenceHandling := some 0
        docketsOpenedAndRegisteredOnCAS := some 0
        armsAndDangerousWeaponsSeizedAndKeptInSAPS13Store := some 0
        section102FitnessInquiriesAndStatus := some { inquiryCount := 0, inquiryStatuses := [] }
        section103UnfitDeclarations := some 0
        finalProtectionOrdersServed := some 0
        interimProtectionOrdersServed := some 0
        membersAllegedAsPerpetrators := some 0
        membersAllegedNonCompliance := some 0
        incidentsWithMemberAsComplainant := some 0
        membersKilledByDomesticRelationshipPartner := some 0
        membersSuspectedOfKillingDomesticRelationshipPartner := some 0
        stationReturnSubmittedBeforeThirdWorkingDay := True
        supportingDocumentsIncluded := True
        districtReturnConsolidatesAllStations := True
        districtReturnSubmittedBeforeSeventhWorkingDay := True
        provincialReturnConsolidatesAllAreas := True
        provincialReturnSubmittedBeforeTenthWorkingDay := True } := by
  simp [NIIncidentMonthlyReturnCompliant,
    NIIncidentMonthlyReturnHasAllCategories]

/-- Topic 19 negative: a category omitted from the monthly return is not
silently treated as a zero count. -/
example :
    ¬ NIIncidentMonthlyReturnCompliant
      { domesticViolenceIncidentsReported := some 0
        municipalPoliceReferrals := some 0
        membersTrainedInDomesticViolenceHandling := some 0
        docketsOpenedAndRegisteredOnCAS := some 0
        armsAndDangerousWeaponsSeizedAndKeptInSAPS13Store := some 0
        section102FitnessInquiriesAndStatus := some { inquiryCount := 0, inquiryStatuses := [] }
        section103UnfitDeclarations := some 0
        finalProtectionOrdersServed := some 0
        interimProtectionOrdersServed := some 0
        membersAllegedAsPerpetrators := some 0
        membersAllegedNonCompliance := some 0
        incidentsWithMemberAsComplainant := some 0
        membersKilledByDomesticRelationshipPartner := some 0
        membersSuspectedOfKillingDomesticRelationshipPartner := none
        stationReturnSubmittedBeforeThirdWorkingDay := True
        supportingDocumentsIncluded := True
        districtReturnConsolidatesAllStations := True
        districtReturnSubmittedBeforeSeventhWorkingDay := True
        provincialReturnConsolidatesAllAreas := True
        provincialReturnSubmittedBeforeTenthWorkingDay := True } := by
  simp [NIIncidentMonthlyReturnCompliant,
    NIIncidentMonthlyReturnHasAllCategories]

/-- Topic 19 negative: a complete station return is insufficient if the
district or provincial consolidation deadline is missed. -/
example :
    ¬ NIIncidentMonthlyReturnCompliant
      { domesticViolenceIncidentsReported := some 1
        municipalPoliceReferrals := some 0
        membersTrainedInDomesticViolenceHandling := some 1
        docketsOpenedAndRegisteredOnCAS := some 1
        armsAndDangerousWeaponsSeizedAndKeptInSAPS13Store := some 0
        section102FitnessInquiriesAndStatus := some { inquiryCount := 0, inquiryStatuses := [] }
        section103UnfitDeclarations := some 0
        finalProtectionOrdersServed := some 1
        interimProtectionOrdersServed := some 1
        membersAllegedAsPerpetrators := some 0
        membersAllegedNonCompliance := some 0
        incidentsWithMemberAsComplainant := some 0
        membersKilledByDomesticRelationshipPartner := some 0
        membersSuspectedOfKillingDomesticRelationshipPartner := some 0
        stationReturnSubmittedBeforeThirdWorkingDay := True
        supportingDocumentsIncluded := True
        districtReturnConsolidatesAllStations := True
        districtReturnSubmittedBeforeSeventhWorkingDay := False
        provincialReturnConsolidatesAllAreas := True
        provincialReturnSubmittedBeforeTenthWorkingDay := True } := by
  simp [NIIncidentMonthlyReturnCompliant,
    NIIncidentMonthlyReturnHasAllCategories]


/-! ## National Instruction topic 15(3) warrant breach and 15(4) service regressions -/

/-- A member's own suspicion of harm on receipt of the warrant and affidavit
triggers immediate arrest; electronic documents do not require certification. -/
example :
    NIWarrantBreachExecutionCompliant
      { complainantHandsWarrantAndAffidavitToMember := True,
        documentsInElectronicForm := True,
        certificationRequired := False,
        memberSuspicionAssessment := {
          basis := {
            evidenceSourceIdentified := False,
            factsAvailableAtDecision := False,
            relevantFactorsConsidered := False,
            reasonsRecorded := False },
          decisionMaker := .sapsMember,
          reasonableSuspicionFound := True },
        respondentArrestedImmediatelyOnWarrant := True,
        memberConsidersGroundsInsufficientForArrest := False,
        harmAssessment := {
          riskToSafetyHealthWellbeingOrPropertyConsidered := True,
          seriousnessOfAllegedBreachConsidered := True,
          timeSinceAllegedBreachConsidered := True,
          priorHarmInDomesticRelationshipConsidered := True,
          respondentTooIntoxicatedToReceiveNotice := False,
          respondentArrested := True,
          noticeFallbackUsed := false },
        form36NoticeHandedImmediately := False,
        firstCourtDayInsertedAsAppearanceDate := False,
        form36CertificateCompleted := False,
        contraventionDocketOpened := False,
        duplicateOriginalNoticeIncludedInDocket := False,
        docketTakenToCourtOnFirstCourtDay := False,
        complainantInformedOfRightToLaySimultaneousCharge := True,
        complainantToldHowToLayCharge := True,
        simultaneousChargeApplicable := True } ∧
    ¬ NIWarrantBreachExecutionCompliant
      { complainantHandsWarrantAndAffidavitToMember := True,
        documentsInElectronicForm := True,
        certificationRequired := False,
        memberSuspicionAssessment := {
          basis := {
            evidenceSourceIdentified := False,
            factsAvailableAtDecision := False,
            relevantFactorsConsidered := False,
            reasonsRecorded := False },
          decisionMaker := .sapsMember,
          reasonableSuspicionFound := True },
        respondentArrestedImmediatelyOnWarrant := False,
        memberConsidersGroundsInsufficientForArrest := False,
        harmAssessment := {
          riskToSafetyHealthWellbeingOrPropertyConsidered := True,
          seriousnessOfAllegedBreachConsidered := True,
          timeSinceAllegedBreachConsidered := True,
          priorHarmInDomesticRelationshipConsidered := True,
          respondentTooIntoxicatedToReceiveNotice := False,
          respondentArrested := True,
          noticeFallbackUsed := false },
        form36NoticeHandedImmediately := False,
        firstCourtDayInsertedAsAppearanceDate := False,
        form36CertificateCompleted := False,
        contraventionDocketOpened := False,
        duplicateOriginalNoticeIncludedInDocket := False,
        docketTakenToCourtOnFirstCourtDay := False,
        complainantInformedOfRightToLaySimultaneousCharge := True,
        complainantToldHowToLayCharge := True,
        simultaneousChargeApplicable := True } := by
  constructor <;> simp [NIWarrantBreachExecutionCompliant, NIBreachResponseCompliant,
    ReasonableSuspicionAssessment.SAPSMemberDetermined]

/-- Where the member considers arrest grounds insufficient, the Form 36
route requires immediate notice, first-court-day particulars and docket
delivery; intoxication that prevents handover instead requires arrest. -/
example :
    NIWarrantBreachExecutionCompliant
      { complainantHandsWarrantAndAffidavitToMember := True,
        documentsInElectronicForm := False,
        certificationRequired := False,
        memberSuspicionAssessment := {
          basis := {
            evidenceSourceIdentified := False,
            factsAvailableAtDecision := False,
            relevantFactorsConsidered := False,
            reasonsRecorded := False },
          decisionMaker := .sapsMember,
          reasonableSuspicionFound := False },
        respondentArrestedImmediatelyOnWarrant := False,
        memberConsidersGroundsInsufficientForArrest := True,
        harmAssessment := {
          riskToSafetyHealthWellbeingOrPropertyConsidered := True,
          seriousnessOfAllegedBreachConsidered := True,
          timeSinceAllegedBreachConsidered := True,
          priorHarmInDomesticRelationshipConsidered := True,
          respondentTooIntoxicatedToReceiveNotice := False,
          respondentArrested := False,
          noticeFallbackUsed := true },
        form36NoticeHandedImmediately := True,
        firstCourtDayInsertedAsAppearanceDate := True,
        form36CertificateCompleted := True,
        contraventionDocketOpened := True,
        duplicateOriginalNoticeIncludedInDocket := True,
        docketTakenToCourtOnFirstCourtDay := True,
        complainantInformedOfRightToLaySimultaneousCharge := False,
        complainantToldHowToLayCharge := False,
        simultaneousChargeApplicable := False } ∧
    NIWarrantBreachExecutionCompliant
      { complainantHandsWarrantAndAffidavitToMember := True,
        documentsInElectronicForm := False,
        certificationRequired := False,
        memberSuspicionAssessment := {
          basis := {
            evidenceSourceIdentified := False,
            factsAvailableAtDecision := False,
            relevantFactorsConsidered := False,
            reasonsRecorded := False },
          decisionMaker := .sapsMember,
          reasonableSuspicionFound := False },
        respondentArrestedImmediatelyOnWarrant := True,
        memberConsidersGroundsInsufficientForArrest := True,
        harmAssessment := {
          riskToSafetyHealthWellbeingOrPropertyConsidered := True,
          seriousnessOfAllegedBreachConsidered := True,
          timeSinceAllegedBreachConsidered := True,
          priorHarmInDomesticRelationshipConsidered := True,
          respondentTooIntoxicatedToReceiveNotice := True,
          respondentArrested := True,
          noticeFallbackUsed := false },
        form36NoticeHandedImmediately := False,
        firstCourtDayInsertedAsAppearanceDate := False,
        form36CertificateCompleted := False,
        contraventionDocketOpened := False,
        duplicateOriginalNoticeIncludedInDocket := False,
        docketTakenToCourtOnFirstCourtDay := False,
        complainantInformedOfRightToLaySimultaneousCharge := False,
        complainantToldHowToLayCharge := False,
        simultaneousChargeApplicable := False } := by
  constructor <;> simp [NIWarrantBreachExecutionCompliant, NIBreachResponseCompliant,
    ReasonableSuspicionAssessment.SAPSMemberDetermined]

/-- Shared-residence interim orders require personal service and the
application/evidence bundle; Form 40 and the SAPS 5/Pocket/Occurrence
Book records remain separate controls. -/
example :
    NIProtectionOrderServiceCompliant
      { courtOrderedMemberToServe := True,
        complainantAndRespondentShareResidence := True,
        interimProtectionOrderToServe := True,
        finalProtectionOrderToServe := False,
        servedPersonallyOnRespondent := True,
        servedByHandOrElectronicallyOnRespondent := False,
        interimApplicationAffidavitAndEvidenceIncluded := True,
        serviceAsSoonAsPossible := True,
        serviceAsSoonAsReasonablyPossible := False,
        interimServedWithin24Hours := True,
        finalServedWithin48Hours := False,
        serviceOrAttemptOccurred := True,
        form40ReturnCompleted := True,
        form40FiledWithClerkWithin24Hours := True,
        complainantCopyAndOriginalWarrantRequired := True,
        complainantCopyAndWarrantServedByHand := True,
        complainantCopyAndWarrantServedByHandOrElectronically := False,
        electronicServiceUsed := False,
        deliveryReportOrScreenshotObtained := False,
        electronicProofAttachedToReturn := False,
        electronicProofFiledWithReturn := False,
        unableToServeByHandAfterReasonableSteps := False,
        returnOfNonServiceFiledWithClerk := False,
        locatingStepsRecordedInPocketBook := False,
        SAPS5DiaryCopyAttached := True,
        serviceStepsRecordedInSAPS5 := True,
        SAPS5Inspected := True,
        PocketBookEntryMade := True,
        OccurrenceBookEntryMade := True } ∧
    ¬ NIProtectionOrderServiceCompliant
      { courtOrderedMemberToServe := True,
        complainantAndRespondentShareResidence := True,
        interimProtectionOrderToServe := True,
        finalProtectionOrderToServe := False,
        servedPersonallyOnRespondent := False,
        servedByHandOrElectronicallyOnRespondent := True,
        interimApplicationAffidavitAndEvidenceIncluded := True,
        serviceAsSoonAsPossible := True,
        serviceAsSoonAsReasonablyPossible := False,
        interimServedWithin24Hours := True,
        finalServedWithin48Hours := False,
        serviceOrAttemptOccurred := True,
        form40ReturnCompleted := True,
        form40FiledWithClerkWithin24Hours := True,
        complainantCopyAndOriginalWarrantRequired := True,
        complainantCopyAndWarrantServedByHand := True,
        complainantCopyAndWarrantServedByHandOrElectronically := False,
        electronicServiceUsed := True,
        deliveryReportOrScreenshotObtained := True,
        electronicProofAttachedToReturn := True,
        electronicProofFiledWithReturn := True,
        unableToServeByHandAfterReasonableSteps := False,
        returnOfNonServiceFiledWithClerk := False,
        locatingStepsRecordedInPocketBook := False,
        SAPS5DiaryCopyAttached := True,
        serviceStepsRecordedInSAPS5 := True,
        SAPS5Inspected := True,
        PocketBookEntryMade := True,
        OccurrenceBookEntryMade := True } := by
  constructor <;> simp [NIProtectionOrderServiceCompliant]

/-- Non-shared final-order electronic service uses the 48-hour route,
delivery evidence and the non-shared complainant-copy route. -/
example :
    NIProtectionOrderServiceCompliant
      { courtOrderedMemberToServe := True,
        complainantAndRespondentShareResidence := False,
        interimProtectionOrderToServe := False,
        finalProtectionOrderToServe := True,
        servedPersonallyOnRespondent := False,
        servedByHandOrElectronicallyOnRespondent := True,
        interimApplicationAffidavitAndEvidenceIncluded := False,
        serviceAsSoonAsPossible := False,
        serviceAsSoonAsReasonablyPossible := True,
        interimServedWithin24Hours := False,
        finalServedWithin48Hours := True,
        serviceOrAttemptOccurred := True,
        form40ReturnCompleted := True,
        form40FiledWithClerkWithin24Hours := True,
        complainantCopyAndOriginalWarrantRequired := True,
        complainantCopyAndWarrantServedByHand := False,
        complainantCopyAndWarrantServedByHandOrElectronically := True,
        electronicServiceUsed := True,
        deliveryReportOrScreenshotObtained := True,
        electronicProofAttachedToReturn := True,
        electronicProofFiledWithReturn := True,
        unableToServeByHandAfterReasonableSteps := False,
        returnOfNonServiceFiledWithClerk := False,
        locatingStepsRecordedInPocketBook := False,
        SAPS5DiaryCopyAttached := True,
        serviceStepsRecordedInSAPS5 := True,
        SAPS5Inspected := True,
        PocketBookEntryMade := True,
        OccurrenceBookEntryMade := True } := by
  simp [NIProtectionOrderServiceCompliant]



/-! ## National Instruction topic 20 member-involved incident regressions -/

/-- SAPS 508(c) uses two separate 48-hour clocks and four distinct
recipients; missing any recipient defeats the reporting duty. -/
example :
    NI508cMemberRespondentReportingCompliant
      { anotherMemberAllegedRespondent := True,
        attendingMemberPocketBookEntryMade := True,
        attendingMemberReportedToCommander := True,
        attendingMemberCommanderInformed := True,
        SAPS508cCompleted := True,
        SAPS508cForwardedToRespondentMemberCommander := True,
        SAPS508cForwardedWithin48HoursOfBeingInformed := True,
        respondentMemberCommanderReceived508c := True,
        copiesForwardedWithin48HoursOfReceipt := True,
        copyToProvincialHeadVisiblePolicing := True,
        copyToProvincialHeadDisciplineManagement := True,
        copyToProvincialHeadHealthAndWellness := True,
        copyToRelevantDistrictCommissioner := True } ∧
    ¬ NI508cMemberRespondentReportingCompliant
      { anotherMemberAllegedRespondent := True,
        attendingMemberPocketBookEntryMade := True,
        attendingMemberReportedToCommander := True,
        attendingMemberCommanderInformed := True,
        SAPS508cCompleted := True,
        SAPS508cForwardedToRespondentMemberCommander := True,
        SAPS508cForwardedWithin48HoursOfBeingInformed := True,
        respondentMemberCommanderReceived508c := True,
        copiesForwardedWithin48HoursOfReceipt := True,
        copyToProvincialHeadVisiblePolicing := True,
        copyToProvincialHeadDisciplineManagement := True,
        copyToProvincialHeadHealthAndWellness := False,
        copyToRelevantDistrictCommissioner := True } := by
  constructor <;> simp [NI508cMemberRespondentReportingCompliant]

/-- A member subject to a protection order or domestic-violence charge
must report it and trigger command review; a statutory firearm
disqualification prevents issue. -/
example :
    NIMemberRespondentFirearmControlCompliant
      { protectionOrderIssuedAgainstMember := True,
        domesticViolenceChargeLaidAgainstMember := False,
        memberReportedToCommander := True,
        copyOfOrderOrChargeDetailsProvided := True,
        commanderConsideredPlacementAwayFromDVComplainants := True,
        commanderInvestigatedOfficialFirearmAuthorisation := True,
        decisionAndMotivationRecorded := True,
        decisionReportedToDistrictCommissioner := True,
        decisionReportedToProvincialCommissioner := True,
        NI4Of2016FirearmPermitProcedureFollowed := True,
        NI3Of2019FirearmFitnessProcedureFollowed := True,
        memberDisqualifiedUnderFCASection9_2_d_to_pOr102Or103 := True,
        firearmIssuedToMember := False } ∧
    ¬ NIMemberRespondentFirearmControlCompliant
      { protectionOrderIssuedAgainstMember := True,
        domesticViolenceChargeLaidAgainstMember := False,
        memberReportedToCommander := True,
        copyOfOrderOrChargeDetailsProvided := True,
        commanderConsideredPlacementAwayFromDVComplainants := True,
        commanderInvestigatedOfficialFirearmAuthorisation := True,
        decisionAndMotivationRecorded := True,
        decisionReportedToDistrictCommissioner := True,
        decisionReportedToProvincialCommissioner := True,
        NI4Of2016FirearmPermitProcedureFollowed := True,
        NI3Of2019FirearmFitnessProcedureFollowed := True,
        memberDisqualifiedUnderFCASection9_2_d_to_pOr102Or103 := True,
        firearmIssuedToMember := True } := by
  constructor <;> simp [NIMemberRespondentFirearmControlCompliant]

/-- A sworn unfitness statement or commander's own awareness triggers
precautionary removal of official and private firearms pending inquiry. -/
example :
    NICommanderPrecautionaryFirearmDispossessionCompliant
      { swornStatementAllegesMemberUnfitUnderFCASection102_1 := True,
        commanderOtherwiseAwareMemberUnfit := False,
        officialFirearmTakenFromMember := True,
        privateFirearmsTakenFromMember := True,
        dispossessionPendingSection102Inquiry := True } ∧
    ¬ NICommanderPrecautionaryFirearmDispossessionCompliant
      { swornStatementAllegesMemberUnfitUnderFCASection102_1 := True,
        commanderOtherwiseAwareMemberUnfit := False,
        officialFirearmTakenFromMember := True,
        privateFirearmsTakenFromMember := False,
        dispossessionPendingSection102Inquiry := True } := by
  constructor <;> simp [NICommanderPrecautionaryFirearmDispossessionCompliant]

/-- A member complainant follows SAPS 508(d) reporting and receives
available support information; member-incident forms remain confidential. -/
example :
    NI508dMemberComplainantReportingCompliant
      { complainantIsSAPSMember := True,
        SAPS508dCompleted := True,
        sentToProvincialHeadVisiblePolicing := True,
        sentToProvincialHeadDisciplineManagement := True,
        sentToRelevantDistrictCommissioner := True } ∧
    NIMemberComplainantSupportAndConfidentialityCompliant
      { memberIsComplainant := True,
        commanderInformedMemberOfAvailableSupportServices := True,
        commanderEncouragedSupportServiceUse := True,
        SAPS508cOr508dCompleted := True,
        SAPS508cOr508dTreatedConfidentially := True } := by
  constructor <;> simp [NI508dMemberComplainantReportingCompliant,
    NIMemberComplainantSupportAndConfidentialityCompliant]



/-! ## National Instruction topic 21 implementation oversight regressions -/

/-- Topic 21(1): identified member contravention requires disciplinary
steps and, where applicable, criminal charges. -/
example :
    NIProvincialImplementationOversightCompliant
      { provincialCommissionerMonitorsCompliance := True
        memberContraventionIdentified := True
        commanderInstitutedDisciplinarySteps := True
        criminalChargeApplicable := True
        criminalChargeInstituted := True } := by
  simp [NIProvincialImplementationOversightCompliant]

/-- Topic 21(1) negative: monitoring without the required disciplinary
steps after a contravention is not compliant. -/
example :
    ¬ NIProvincialImplementationOversightCompliant
      { provincialCommissionerMonitorsCompliance := True
        memberContraventionIdentified := True
        commanderInstitutedDisciplinarySteps := False
        criminalChargeApplicable := True
        criminalChargeInstituted := True } := by
  simp [NIProvincialImplementationOversightCompliant]

/-- Topic 21(2): because SOP/monitoring/evaluation are permissive powers,
not exercising them is not itself a breach. -/
example :
    NIDivisionalCommissionerImplementationActionWithinAuthority
      { SOPIssued := False
        SOPIssuedByDivisionalCommissioner := False
        SOPRelatesToAnAspectOfInstruction := False
        monitoringMeasuresDeveloped := False
        monitoringMeasuresDevelopedByDivisionalCommissioner := False
        evaluationMeasuresImplemented := False
        evaluationMeasuresImplementedByDivisionalCommissioner := False } := by
  simp [NIDivisionalCommissionerImplementationActionWithinAuthority]

/-- Topic 21(2) negative: an SOP under this clause must be issued by the
Divisional Commissioner and relate to an aspect of the Instruction. -/
example :
    ¬ NIDivisionalCommissionerImplementationActionWithinAuthority
      { SOPIssued := True
        SOPIssuedByDivisionalCommissioner := False
        SOPRelatesToAnAspectOfInstruction := True
        monitoringMeasuresDeveloped := False
        monitoringMeasuresDevelopedByDivisionalCommissioner := False
        evaluationMeasuresImplemented := False
        evaluationMeasuresImplementedByDivisionalCommissioner := False } := by
  simp [NIDivisionalCommissionerImplementationActionWithinAuthority]


/-- Topic 19 negative: the section 102 inquiry count and the listed
individual inquiry statuses must agree; a count alone is insufficient. -/
example :
    ¬ NIIncidentMonthlyReturnCompliant
      { domesticViolenceIncidentsReported := some 0
        municipalPoliceReferrals := some 0
        membersTrainedInDomesticViolenceHandling := some 0
        docketsOpenedAndRegisteredOnCAS := some 0
        armsAndDangerousWeaponsSeizedAndKeptInSAPS13Store := some 0
        section102FitnessInquiriesAndStatus := some {
          inquiryCount := 2
          inquiryStatuses := ["pending"] }
        section103UnfitDeclarations := some 0
        finalProtectionOrdersServed := some 0
        interimProtectionOrdersServed := some 0
        membersAllegedAsPerpetrators := some 0
        membersAllegedNonCompliance := some 0
        incidentsWithMemberAsComplainant := some 0
        membersKilledByDomesticRelationshipPartner := some 0
        membersSuspectedOfKillingDomesticRelationshipPartner := some 0
        stationReturnSubmittedBeforeThirdWorkingDay := True
        supportingDocumentsIncluded := True
        districtReturnConsolidatesAllStations := True
        districtReturnSubmittedBeforeSeventhWorkingDay := True
        provincialReturnConsolidatesAllAreas := True
        provincialReturnSubmittedBeforeTenthWorkingDay := True } := by
  simp [NIIncidentMonthlyReturnCompliant,
    NIIncidentMonthlyReturnHasAllCategories]


/-! ## National Instruction topics 6–8 station-readiness and intake regressions -/

/-- The station support directory includes service details, availability,
fees, contacts and medical resources, and is refreshed at least every six
months. -/
example :
    NIStationSupportDirectoryCompliant
      { liaisedWithDepartmentOfSocialDevelopment := True,
        liaisedWithCommunityPoliceForum := True,
        liaisedWithOtherRelevantLocalInstitutions := True,
        willingAndAbleSupportOrganisationsIdentified := True,
        servicesRenderedByEachOrganisationRecorded := True,
        afterHoursWeekendHolidayAvailabilityRecorded := True,
        freeOrFeeBasisRecorded := True,
        organisationContactParticularsRecorded := True,
        hospitalsAmbulanceServicesAndMedicalPractitionersIncluded := True,
        directoryCompiled := True,
        originalDirectoryKeptByStationCommander := True,
        directoryUpdatedAtLeastEverySixMonths := True } ∧
    ¬ NIStationSupportDirectoryCompliant
      { liaisedWithDepartmentOfSocialDevelopment := True,
        liaisedWithCommunityPoliceForum := True,
        liaisedWithOtherRelevantLocalInstitutions := True,
        willingAndAbleSupportOrganisationsIdentified := True,
        servicesRenderedByEachOrganisationRecorded := True,
        afterHoursWeekendHolidayAvailabilityRecorded := False,
        freeOrFeeBasisRecorded := True,
        organisationContactParticularsRecorded := True,
        hospitalsAmbulanceServicesAndMedicalPractitionersIncluded := True,
        directoryCompiled := True,
        originalDirectoryKeptByStationCommander := True,
        directoryUpdatedAtLeastEverySixMonths := True } := by
  constructor <;> simp [NIStationSupportDirectoryCompliant]

/-- Station orders, CSC copies and attending-vehicle forms are independent
readiness controls; radio distribution is conditional on a shared unit. -/
example :
    NIStationDocumentAvailabilityCompliant
      { ActAvailableInCSC := True,
        RegulationsAvailableInCSC := True,
        NationalInstructionAvailableInCSC := True,
        StationOrdersAvailableInCSC := True,
        SupportDirectoryAvailableInCSC := True,
        SupportDirectoryAvailableInEveryAttendingPoliceVehicle := True,
        Form1AvailableInEveryAttendingPoliceVehicle := True,
        SAPS508aAvailableInEveryAttendingPoliceVehicle := True } ∧
    NIStationOrdersCompliant
      { stationOrdersIssued := True,
        complainantMustBeInformedOfListedServices := True,
        methodOfInformingComplainantSpecified := True,
        assistanceStepsOnRequestSpecified := True,
        medicalTreatmentAccessStepsSpecified := True,
        stationSpecificSpecialNeedsInstructionsIncluded := True } ∧
    ¬ NIStationOrdersCompliant
      { stationOrdersIssued := False,
        complainantMustBeInformedOfListedServices := True,
        methodOfInformingComplainantSpecified := True,
        assistanceStepsOnRequestSpecified := True,
        medicalTreatmentAccessStepsSpecified := True,
        stationSpecificSpecialNeedsInstructionsIncluded := True } ∧
    NIRadioControlDirectoryDistributionCompliant
      { multiStationRadioControlAreaExists := False,
        originalDirectorySentToRadioControlCommander := False,
        stationOrdersSentToRadioControlCommander := False,
        updatedDirectorySentWhenChanged := False,
        amendedStationOrdersSentWhenChanged := False } ∧
    ¬ NIRadioControlDirectoryDistributionCompliant
      { multiStationRadioControlAreaExists := True,
        originalDirectorySentToRadioControlCommander := True,
        stationOrdersSentToRadioControlCommander := True,
        updatedDirectorySentWhenChanged := False,
        amendedStationOrdersSentWhenChanged := True } := by
  constructor
  · simp [NIStationDocumentAvailabilityCompliant]
  constructor
  · simp [NIStationOrdersCompliant]
  constructor
  · simp [NIStationOrdersCompliant]
  constructor
  · simp [NIRadioControlDirectoryDistributionCompliant]
  · simp [NIRadioControlDirectoryDistributionCompliant]

/-- Third-party intake requires an endeavour to obtain sufficient information,
dispatch without unreasonable delay and crew briefing; an in-person complainant at the CSC
uses the separate paragraph 9(2)(a)–(d) route. -/
example :
    NIComplaintIntakeDispatchCompliant
      { telephoneReportByComplainantOrOtherPerson := True,
        inPersonReportByOtherThanComplainantAtCSC := False,
        reasonableEndeavourToObtainSufficientIncidentInformation := True,
        vehicleDispatchedWithoutUnreasonableDelay := True,
        appropriateRadioControlUnitOrStationUsed := True,
        crewInformedOfViolenceOrThreat := True,
        crewInformedOfComplainantIdentity := True,
        crewInformedWhetherRespondentHasFirearm := True,
        complainantReportsInPersonAtCSC := True,
        paragraph9_2_a_to_dStepsTaken := True,
        reportMadeToMember := True,
        personTreatedProfessionally := True,
        personReassuredReportTakenSeriouslyAndInvestigated := True,
        personTurnedAway := False,
        actionTakenUnderParagraph8 := True } ∧
    ¬ NIComplaintIntakeDispatchCompliant
      { telephoneReportByComplainantOrOtherPerson := True,
        inPersonReportByOtherThanComplainantAtCSC := False,
        reasonableEndeavourToObtainSufficientIncidentInformation := True,
        vehicleDispatchedWithoutUnreasonableDelay := True,
        appropriateRadioControlUnitOrStationUsed := True,
        crewInformedOfViolenceOrThreat := True,
        crewInformedOfComplainantIdentity := True,
        crewInformedWhetherRespondentHasFirearm := False,
        complainantReportsInPersonAtCSC := True,
        paragraph9_2_a_to_dStepsTaken := True,
        reportMadeToMember := True,
        personTreatedProfessionally := True,
        personReassuredReportTakenSeriouslyAndInvestigated := True,
        personTurnedAway := False,
        actionTakenUnderParagraph8 := True } := by
  constructor <;> simp [NIComplaintIntakeDispatchCompliant]

/-- Adult reporter identity is protected; member training remains an
independent station-level obligation. -/
example :
    NIAdultReporterConfidentialityCompliant
      { adultReportMade := True,
        reporterIdentityKeptConfidential := True } ∧
    ¬ NIAdultReporterConfidentialityCompliant
      { adultReportMade := True,
        reporterIdentityKeptConfidential := False } ∧
    NIStationDomesticViolenceTrainingCompliant
      { membersUndergoRegularDomesticViolenceTraining := True } := by
  constructor
  · simp [NIAdultReporterConfidentialityCompliant]
  constructor
  · simp [NIAdultReporterConfidentialityCompliant]
  · simp [NIStationDomesticViolenceTrainingCompliant]



/-! ## National Instruction topics 8(4)–(5) statutory Form 2/Form 3 crosswalk regressions -/

/-- The Instruction's Form 2 is an implementation layer over the
authoritative section 2A functionary-report model. -/
example :
    NISection2AForm2ImplementationCompliant
      { statutoryReport := {
          protectedClass := .child
          reporterIsFunctionary := True
          obtainedInCourseOfDuties := True
          informationEvaluated := True
          reasonableGroundsBeliefOrSuspicion := {
            basis := {
              evidenceSourceIdentified := True
              factsAvailableAtDecision := True
              relevantFactorsConsidered := True
              reasonsRecorded := True }
            decisionMaker := .functionary
            beliefOnReasonableGrounds := True
            suspicionOnReasonableGrounds := False }
          reportCompletedWithoutDelay := True
          prescribedFormUsed := True
          reasonsRecorded := True
          recipient := .socialWorker
          submittedInPrescribedManner := True
          riskAssessmentConducted := True }
        Form2Completed := True
        submissionRoute := NIReportingSubmissionRoute.handToSocialWorker } := by
  simp [NISection2AForm2ImplementationCompliant, Section2ACompliant,
    ReasonableGroundsAssessment.FunctionaryDetermined]

/-- A statutory section 2A report does not satisfy the Instruction if
the prescribed Form 2 implementation step is omitted. -/
example :
    ¬ NISection2AForm2ImplementationCompliant
      { statutoryReport := {
          protectedClass := .personWithDisability
          reporterIsFunctionary := True
          obtainedInCourseOfDuties := True
          informationEvaluated := True
          reasonableGroundsBeliefOrSuspicion := {
            basis := {
              evidenceSourceIdentified := True
              factsAvailableAtDecision := True
              relevantFactorsConsidered := True
              reasonsRecorded := True }
            decisionMaker := .functionary
            beliefOnReasonableGrounds := True
            suspicionOnReasonableGrounds := False }
          reportCompletedWithoutDelay := True
          prescribedFormUsed := True
          reasonsRecorded := True
          recipient := .sapsMember
          submittedInPrescribedManner := True
          riskAssessmentConducted := True }
        Form2Completed := False
        submissionRoute := NIReportingSubmissionRoute.electronicallyToPoliceOfficial } := by
  simp [NISection2AForm2ImplementationCompliant, Section2ACompliant,
    ReasonableGroundsAssessment.FunctionaryDetermined]

/-- The Instruction's adult Form 3 route reuses section 2B's residual
adult-report trigger and adds affidavit completion/confidentiality. -/
example :
    NISection2BForm3ImplementationCompliant
      { statutoryReport := {
          notSection2AFunctionaryCircumstances := True
          reporterIsAdult := True
          protectedClass := .olderPerson
          knows := False
          reasonableGroundsAssessment := {
            basis := {
              evidenceSourceIdentified := True
              factsAvailableAtDecision := True
              relevantFactorsConsidered := True
              reasonsRecorded := True }
            decisionMaker := .adultReporter
            beliefOnReasonableGrounds := False
            suspicionOnReasonableGrounds := True }
          reportMadeAsSoonAsPossible := True
          prescribedFormUsed := True
          reasonsRecorded := True
          recipient := .sapsMember
          submittedInPrescribedManner := True }
        Form3AffidavitCompleted := True
        submissionRoute := NIReportingSubmissionRoute.handToPoliceOfficial
        adultReporterIdentityKeptConfidential := True } := by
  simp [NISection2BForm3ImplementationCompliant, Section2BCompliant,
    Section2BReportingEpistemicTrigger,
    ReasonableGroundsAssessment.AdultReporterDetermined]

/-- An otherwise compliant Form 3 report fails the Instruction's
confidentiality safeguard if the adult reporter's identity is disclosed. -/
example :
    ¬ NISection2BForm3ImplementationCompliant
      { statutoryReport := {
          notSection2AFunctionaryCircumstances := True
          reporterIsAdult := True
          protectedClass := .child
          knows := True
          reasonableGroundsAssessment := {
            basis := {
              evidenceSourceIdentified := True
              factsAvailableAtDecision := True
              relevantFactorsConsidered := True
              reasonsRecorded := True }
            decisionMaker := .adultReporter
            beliefOnReasonableGrounds := False
            suspicionOnReasonableGrounds := False }
          reportMadeAsSoonAsPossible := True
          prescribedFormUsed := True
          reasonsRecorded := True
          recipient := .socialWorker
          submittedInPrescribedManner := True }
        Form3AffidavitCompleted := True
        submissionRoute := NIReportingSubmissionRoute.electronicallyToSocialWorker
        adultReporterIdentityKeptConfidential := False } := by
  simp [NISection2BForm3ImplementationCompliant, Section2BCompliant,
    Section2BReportingEpistemicTrigger,
    ReasonableGroundsAssessment.AdultReporterDetermined]


/-! ## Form 6A respondent-service information-flow boundary regressions -/

/-- A compliant Form 6A office-use record may contain the prescribed field
inventory, but a respondent-facing bundle may contain no Form 6A fields. -/
example :
    Form6AInformationBundle.Compliant
      { destination := .officeUseRecord, fields := form6AFields } ∧
    Form6AInformationBundle.Compliant
      { destination := .respondentServiceBundle, fields := [] } :=
  ⟨form6a_fields_permitted_in_office_use_record,
    empty_form6a_respondent_bundle_is_compliant⟩

/-- Any compliant bundle explicitly destined for respondent service has
an empty Form 6A field list. -/
example (bundle : Form6AInformationBundle)
    (h : Form6AInformationBundle.Compliant bundle)
    (destination : bundle.destination = .respondentServiceBundle) :
    bundle.fields = [] :=
  compliant_respondent_bundle_contains_no_form6a_fields bundle h destination

/-- A single Form 6A field in the respondent-facing bundle is invalid. -/
example (field : Form6AField) :
    ¬ Form6AInformationBundle.Compliant
      { destination := .respondentServiceBundle, fields := [field] } :=
  nonempty_form6a_respondent_bundle_is_noncompliant field



/-! ## National Instruction topics 1–5 definition refinements -/

/-- A care-giver must be older than 18 and meet either statutory care
relationship limb; exactly 18 is insufficient. -/
example (a : NICareGiverDefinitionAssessment)
    (h : NICareGiverDefinitionQualifies a) :
    18 < a.ageInYears ∧
      (a.responsibleForDailyNeeds ∨ a.inSubstantialContact) :=
  ⟨ni_care_giver_requires_age_over_18 a h,
    ni_care_giver_requires_daily_responsibility_or_substantial_contact a h⟩

/-- The NI educator definition is tied to its eight expressly listed
institution categories and its teaching/professional-service alternatives. -/
example :
    [NIEducationalInstitution.publicSchool,
      .independentSchool, .publicCollege, .privateCollege,
      .publicFurtherEducationAndTrainingInstitution,
      .privateFurtherEducationAndTrainingInstitution,
      .publicHigherEducationInstitution,
      .privateHigherEducationInstitution].length = 8 :=
  ni_educator_institution_inventory_complete


/-- The NI's special therapy and educational-psychology inclusion is
restricted to public and independent schools; it is not a free-standing
educator route at a college or university. -/
example (a : NIEducatorDefinitionAssessment)
    (notSchool : a.institution.isSchool = false)
    (noGeneralRoute :
      ¬ (a.teachesEducatesOrTrains ∨
        a.providesProfessionalEducationalServices)) :
    ¬ NIEducatorDefinitionQualifies a :=
  ni_educator_special_service_only_outside_school_does_not_qualify a
    notSchool noGeneralRoute


/-- NI topic 5(a) is extensionally identical to the Act's canonical
care-giver predicate, while topic 5(f) reuses the Act disability domain. -/
example (a : NICareGiverDefinitionAssessment) :
    NICareGiverDefinitionQualifies a ↔
      IsCareGiver a.ageInYears a.responsibleForDailyNeeds
        a.inSubstantialContact :=
  ni_care_giver_definition_matches_act_predicate a

example :
    [DisabilityDomain.physical, .sensory, .communication,
      .intellectual, .mental, .psychological].length = 6 :=
  ni_disability_domain_inventory_has_six_categories


/-- The National Instruction topic 5 definition inventory contains each
term exactly once, and no two terms collapse onto the same semantic anchor. -/
example :
    nationalInstructionDefinitionTerms.Nodup ∧
    (nationalInstructionDefinitionTerms.map
      NationalInstructionDefinitionTerm.semanticAnchor).Nodup :=
  ⟨national_instruction_definition_terms_are_unique,
    national_instruction_definition_semantic_anchors_are_unique⟩


/-- Positive witness: a 19-year-old with daily-needs responsibility is
a care-giver for a child under the Instruction's definition. -/
example :
    NICareGiverDefinitionQualifies
      { ageInYears := 19, recipientCategory := .child,
        responsibleForDailyNeeds := True, inSubstantialContact := False } :=
  ⟨by decide, Or.inl True.intro⟩

/-- An educator appointed exclusively for extracurricular duties
remains within the express definition when the activity and institution
criteria are met. -/
example :
    NIEducatorDefinitionQualifies
      { institution := .publicSchool,
        teachesEducatesOrTrains := True,
        providesProfessionalEducationalServices := False,
        providesProfessionalTherapy := False,
        providesEducationalPsychologicalServices := False,
        appointedExclusivelyForExtracurricularDuties := True } :=
  Or.inl True.intro

/-- Positive witness: professional therapy at an independent school is
within the Instruction's educator definition even without the general
teaching/training route. -/
example :
    NIEducatorDefinitionQualifies
      { institution := .independentSchool,
        teachesEducatesOrTrains := False,
        providesProfessionalEducationalServices := False,
        providesProfessionalTherapy := True,
        providesEducationalPsychologicalServices := False,
        appointedExclusivelyForExtracurricularDuties := True } :=
  Or.inr (Or.inr ⟨rfl, Or.inl True.intro⟩)


/-- Regression: topic 1 background is recorded as context, not a member-duty predicate. -/
example (f : NIBackgroundFacts) :
    NIBackgroundStatementsRecorded f ↔
      (f.domesticViolenceIsSeriousSocialEvil ∧
       f.highIncidenceWithinSouthAfricanSociety ∧
       f.victimsAmongMostVulnerableMembers ∧
       f.multipleFormsOfDomesticViolence ∧
       f.actsOccurAcrossWideRangeOfDomesticRelationships ∧
       f.ActAffordsMaximumProtectionFromAbuse ∧
       f.ActMeasuresEnsureOrgansOfStateGiveFullEffect ∧
       f.ActConfersPowersOnReceivingMember ∧
       f.ActImposesObligationsOnReceivingMember) := Iff.rfl

/-- Regression: topic 2 purpose requires both clear response direction and
an Act-compliance objective when a member responds to a complaint. -/
example (f : NIPurposeAssessment)
    (h : NIPurposeConsistent f)
    (responds : f.memberRespondsToComplaintOfDomesticViolence) :
    f.clearDirectionProvidedOnResponse ∧
      f.responseDirectionAimsAtComplianceWithActObligations :=
  ni_purpose_requires_direction_and_act_compliance f h responds

/-- Regression: the 15 topic-4 references contain no duplicate entries. -/
example : nationalInstructionFrameworkReferences.Nodup :=
  ni_framework_references_are_unique

end DomesticViolenceAct


namespace DomesticViolenceAct

/-! ## Section 18A / R.3282 directive regressions -/

example : r3282DirectiveNumbers.length = 9 := r3282_directive_count

/-- R.3282 is not treated as effective merely because it was gazetted:
the prior parliamentary-submission condition is necessary. -/
example (s : R3282InstrumentStatus)
    (h : ¬ s.submittedToParliamentBeforeEffect) :
    ¬ R3282MayTakeEffect s :=
  gazette_publication_alone_does_not_establish_effect s h

/-- Where issuer, Gazette publication and prior parliamentary submission
are all evidenced, the model's section 18A effect gate is satisfied. -/
example (s : R3282InstrumentStatus)
    (hIssuer : s.issuedByDirectorGeneralJustice)
    (hGazette : s.publishedInGazette48419)
    (hParliament : s.submittedToParliamentBeforeEffect) :
    R3282MayTakeEffect s :=
  ⟨hIssuer, hGazette, hParliament⟩

/-- The two electronic receipt channels retain their distinct required steps. -/
example (f : R3282ElectronicReceipt)
    (h : R3282ElectronicReceiptSatisfied f)
    (hPlatform : f.lodgedOnElectronicPlatform) :
    f.platformFileNumberAllocated ∧
      f.platformApplicationAndAttachmentsSubmittedToMagistrate :=
  h.1 hPlatform

example (f : R3282ElectronicReceipt)
    (h : R3282ElectronicReceiptSatisfied f)
    (hOffPlatform : f.lodgedElectronicallyOffPlatform) :
    f.offPlatformFileOpenedAndNumberAllocated ∧
      f.offPlatformReceiptAcknowledged ∧
      f.offPlatformApplicantNotifiedElectronicallyOfFileNumber ∧
      f.offPlatformFileHandedToMagistrate :=
  h.2 hOffPlatform

/-- Form 6 completion assistance is conditional on inability to complete it. -/
example (f : R3282ApplicationAssistance)
    (h : R3282ApplicationAssistanceSatisfied f)
    (hUnable : f.unableToCompleteForm6) :
    f.clerkCompletesForm6ForApplicant :=
  h.1 hUnable

/-- A foreseeable delay beyond the clerk's control triggers an approach
to the magistrate for directions. -/
example (f : R3282ServiceAndForwarding)
    (h : R3282ServiceAndForwardingSatisfied f)
    (hDelay : f.foreseeableUncontrollableDelay) :
    f.magistrateDirectionsSought :=
  h.2.2.1 hDelay

/-- Directive 9 treats non-compliance as misconduct and applies the public
service disciplinary framework for each specified role. -/
example (f : R3282DisciplinaryFacts)
    (h : R3282DisciplinaryConsequence f)
    (hFailure : f.failedToComplyWithDirective) :
    f.misconductConstituted ∧
      f.publicServiceRegulationsAndResolution2Applied :=
  h hFailure


/-- The statutory operational acceptance model retains each mandatory
service/content cluster and the disciplinary safeguard. -/
example (f : Section18BOperationalContent)
    (h : Section18BOperationalContentComplete f) :
    Section18BVulnerableServicesComplete f.vulnerableServices := h.1

example (f : Section18BOperationalContent)
    (h : Section18BOperationalContentComplete f) :
    Section18BAdultServicesComplete f.adultServices := h.2.1

example (f : Section18BOperationalContent)
    (h : Section18BOperationalContentComplete f) :
    Section18BSceneAssistanceComplete f.sceneAssistance := h.2.2.1

example (f : Section18BOperationalContent)
    (h : Section18BOperationalContentComplete f) :
    Section18BPublicEducationComplete f.publicEducation := h.2.2.2.1

example (f : Section18BOperationalContent)
    (h : Section18BOperationalContentComplete f) :
    Section18BShelterGovernanceComplete f.shelterGovernance := h.2.2.2.2.1

example (f : Section18BOperationalContent)
    (h : Section18BOperationalContentComplete f) :
    Section18BRiskAssessmentComplete f.riskAssessment := h.2.2.2.2.2.1

example (f : Section18BOperationalContent)
    (h : Section18BOperationalContentComplete f) :
    Section18BDisciplineComplete f.discipline := h.2.2.2.2.2.2

end DomesticViolenceAct


namespace DomesticViolenceAct

/-! ## Section 18B lifecycle and enacted-text regressions -/

/-- The five issuing offices are independently represented; no single joint
Gazette notice is assumed by the model. -/
example : section18BJointIssuingDepartments.length = 5 := section18b_five_departments

example (e : Section18BInstrumentEvidence)
    (h : Section18BInstrumentLifecycleEstablished e) :
    e.healthDirectorGeneralIssued ∧ e.socialDevelopmentDirectorGeneralIssued ∧
      e.basicEducationDirectorGeneralIssued ∧
      e.higherEducationAndTrainingDirectorGeneralIssued ∧
      e.communicationsAndDigitalTechnologiesDirectorGeneralIssued :=
  section18b_lifecycle_requires_all_five_dgs e h

example (e : Section18BInstrumentEvidence)
    (h : ¬ e.submittedToParliamentBeforeTakingEffect) :
    ¬ Section18BInstrumentLifecycleEstablished e :=
  section18b_gazette_alone_does_not_establish_lifecycle e h

example (f : Section18BVulnerablePersonServices)
    (h : Section18BVulnerableServicesComplete f) :
    f.servicesForChildComplainantSpecified ∧
      f.servicesForComplainantWithDisabilitySpecified ∧
      f.servicesForOlderComplainantSpecified ∧
      f.protectiveMannerForThoseComplainantsSpecified :=
  h

example (f : Section18BPublicEducation)
    (h : Section18BPublicEducationComplete f) :
    f.provisionsOfActExplained ∧ f.relevantFunctionaryObligationsExplained ∧
      f.sapsObligationsIncluded ∧
      f.institutionsForComplaintsAgainstFunctionariesIdentified ∧
      f.institutionsForComplaintsAgainstSapsMembersIdentified ∧
      f.institutionsForComplaintsAgainstPeaceOfficersIdentified :=
  h

end DomesticViolenceAct


namespace DomesticViolenceAct

/-! ## Section 19A reporting regressions -/

/-- The reporting office inventory and deadline gates are source-derived. -/

example : section19ADirectiveReportingOffices.length = 6 :=
  section19a_six_directive_reporting_offices

example : section19AReportingOffices.length = 7 :=
  section19a_seven_reporting_offices_including_minister

example : section19AFailureReportDeadline = ⟨2023,2,28⟩ :=
  section19a_reporting_dates_are_28_february_2023

/-- A missed 12-month submission deadline triggers the initial report of
failure and reasons; later issuance does not remove that duty. -/
example (f : Section19AFailureReportFacts)
    (h : Section19AInitialFailureReportCompliant f)
    (missed : f.failedToSubmitWithinTwelveMonths)
    (later : f.instrumentLaterSubmitted) :
    f.reportOfFailureAndReasonsSubmittedBy28February2023 ∧
      f.instrumentLaterSubmitted :=
  section19a_late_issuance_does_not_cure_initial_reporting_failure f h missed later

/-- Continuing reports are due only at intervals Parliament has determined;
the model does not invent a quarterly or annual interval. -/
example (f : Section19AFailureReportFacts)
    (h : Section19AContinuingReportsCompliant f)
    (missed : f.failedToSubmitWithinTwelveMonths)
    (parliamentDeterminedInterval : f.laterReportIntervalsDeterminedByParliament) :
    f.reportsAtEachParliamentDeterminedIntervalSubmitted :=
  section19a_continuing_reports_follow_parliament_intervals
    f h missed parliamentDeterminedInterval

/-- The Ministerial regulation-reporting branch is conditional on the
regulations being necessary or required for proper implementation. -/
example (f : Section19ARegulationScopeFacts)
    (h : Section19ARegulationDutySatisfied f)
    (scope : f.regulationNecessaryOrRequiredForImplementation) :
    f.submittedToParliamentWithinTwelveMonths ∨
      f.failureAndReasonsReportedByDeadline :=
  section19a_regulation_reporting_is_scope_conditioned f h scope

end DomesticViolenceAct


namespace DomesticViolenceAct

/-! ## Section 18(2) Part 28 evidence-boundary regressions -/

example (e : Section18PolicyInstrumentEvidence)
    (h : Section18PolicyInstrumentFullyVerified e) :
    e.fullPolicyDirectiveTextObtained :=
  section18_full_verification_requires_actual_directive_text e h

example (e : Section18PolicyInstrumentEvidence)
    (h : Section18PolicyInstrumentFullyVerified e) :
    e.officialParliamentaryTablingRecordObtained :=
  section18_full_verification_requires_official_tabling_record e h

example (e : Section18PolicyInstrumentEvidence)
    (h : Section18PolicyInstrumentFullyVerified e) :
    e.ministerConsultationVerified ∧
      e.directorsOfPublicProsecutionsConsultationVerified :=
  section18_full_verification_requires_consultation e h

/-- A public confirmation of tabling is not silently promoted to proof that
the complete directive text and consultation record have been obtained. -/
example (e : Section18PolicyInstrumentEvidence)
    (noTextLocated : ¬ e.fullPolicyDirectiveTextObtained) :
    ¬ Section18PolicyInstrumentFullyVerified e := by
  intro verified
  exact noTextLocated
    (section18_full_verification_requires_actual_directive_text e verified)

end DomesticViolenceAct


namespace DomesticViolenceAct


/-! ## Section 5B provider challenge good-cause attribution -/

/-- A provider's variation/set-aside order requires the court's own
good-cause determination and notification of the outcome. -/
example :
    Section5BRemovalChallengeCompliant
      { providerAppliesToVaryOrSetAside := True
        removalOrderServedOnProvider := True
        daysFromService := 10
        prescribedAffidavitFiled := True
        courtConsidersAsSoonAsReasonablyPossible := True
        courtRequestsAdditionalAffidavit := False
        additionalAffidavitReceived := False
        additionalAffidavitFormsPartOfRecord := False
        goodCauseAssessment := {
          basis := {
            evidenceSourceIdentified := False
            factsAvailableAtDecision := False
            relevantFactorsConsidered := False
            reasonsRecorded := False }
          decisionMaker := .court
          goodCauseFound := True }
        courtVariesOrSetsAside := True
        providerInformedOfOutcome := True } := by
  simp [Section5BRemovalChallengeCompliant,
    GoodCauseAssessment.CourtDetermined]

/-- A provider's assertion of good cause cannot substitute for the
court's determination under section 5B(6). -/
example :
    ¬ Section5BRemovalChallengeCompliant
      { providerAppliesToVaryOrSetAside := True
        removalOrderServedOnProvider := True
        daysFromService := 10
        prescribedAffidavitFiled := True
        courtConsidersAsSoonAsReasonablyPossible := True
        courtRequestsAdditionalAffidavit := False
        additionalAffidavitReceived := False
        additionalAffidavitFormsPartOfRecord := False
        goodCauseAssessment := {
          basis := {
            evidenceSourceIdentified := True
            factsAvailableAtDecision := True
            relevantFactorsConsidered := True
            reasonsRecorded := True }
          decisionMaker := .applicant
          goodCauseFound := True }
        courtVariesOrSetsAside := True
        providerInformedOfOutcome := True } := by
  simp [Section5BRemovalChallengeCompliant,
    GoodCauseAssessment.CourtDetermined]

/-! ## National Instruction V04.00 discrepancy regressions -/

example : niParagraph8_5bStatedPenaltyMonths = 60 := rfl
example : actSection17_4MaximumPenaltyMonths = 3 := rfl
example : niParagraph8_5bStatedPenaltyMonths ≠ actSection17_4MaximumPenaltyMonths := by decide

example (f : NIMandatoryArrestThresholdFacts)
    (ni : NIParagraph10_3cThreshold f)
    (notAct : ¬ ActSection3_2Threshold f) :
    NIParagraph10_3cThreshold f ∧ ¬ ActSection3_2Threshold f :=
  ni_threshold_can_be_satisfied_without_act_threshold f ni notAct


/-- NI paragraph 10(3)(c) attributes its reasonable-suspicion formulation
to the SAPS member; it is not satisfied by an unrelated peace officer. -/
example :
    NIParagraph10_3cThreshold
      { instructionSuspicionAssessment := {
          basis := {
            evidenceSourceIdentified := False
            factsAvailableAtDecision := False
            relevantFactorsConsidered := False
            reasonsRecorded := False }
          decisionMaker := .sapsMember
          reasonableSuspicionFound := True }
        actBeliefAssessment := {
          basis := {
            evidenceSourceIdentified := False
            factsAvailableAtDecision := False
            relevantFactorsConsidered := False
            reasonsRecorded := False }
          decisionMaker := .peaceOfficer
          reasonableBeliefFound := False } } := by
  simp [NIParagraph10_3cThreshold,
    ReasonableSuspicionAssessment.SAPSMemberDetermined]

/-- The Act's section 3(2) reasonable-grounds belief is separately
attributed to the peace officer, not the SAPS member under the Instruction. -/
example :
    ¬ ActSection3_2Threshold
      { instructionSuspicionAssessment := {
          basis := {
            evidenceSourceIdentified := False
            factsAvailableAtDecision := False
            relevantFactorsConsidered := False
            reasonsRecorded := False }
          decisionMaker := .sapsMember
          reasonableSuspicionFound := True }
        actBeliefAssessment := {
          basis := {
            evidenceSourceIdentified := False
            factsAvailableAtDecision := False
            relevantFactorsConsidered := False
            reasonsRecorded := False }
          decisionMaker := .sapsMember
          reasonableBeliefFound := True } } := by
  simp [ActSection3_2Threshold,
    ReasonableBeliefAssessment.PeaceOfficerDetermined]

example : nationalInstructionV04Source.pageCount = 57 := by decide
example : nationalInstructionV04Source.numberedTopics = 21 := by decide

end DomesticViolenceAct


namespace DomesticViolenceAct

/-! ## R.3281 and R.3283 source/version regressions -/

example : ecspTariffSchedule.length = 3 :=
  r3281_schedule_has_three_distinct_events

example :
    ecspTariffSchedule.all
      (fun entry => entry.amountRand == 150 && entry.includesVAT) = true :=
  r3281_all_entries_are_150_rand_including_vat

example :
    ecspTariffSchedule.all
      (fun entry => entry.initialPayer == .complainantInitially) = true :=
  r3281_all_entries_initially_charge_complainant

example (f : ECSPCostAllocationFacts)
    (h : ECSPStateCostAllocationValid f)
    (inquiry : f.complainantMeansAndCircumstancesInquiredInto)
    (statePayment : f.courtOrdersStatePaymentWithinAvailableResources) :
    f.courtDirectsWhoMustRefundStatePaidCosts :=
  ecsp_state_refund_direction_follows_state_payment f h inquiry statePayment

example :
    r3283WeaponValueDetermination.amountRand = 200 ∧
      r3283WeaponValueDetermination.effectiveFrom = ⟨2023,4,14⟩ :=
  r3283_determination_value_and_effective_date

end DomesticViolenceAct


namespace DomesticViolenceAct

/-! ## Delegated instrument register regressions -/

example : dvaDelegatedInstrumentRegister.length = 12 :=
  dva_delegated_register_has_twelve_entries

example :
    ∃ entry ∈ dvaDelegatedInstrumentRegister,
      entry.instrument = .section6ADatabaseDirectives :=
  dva_delegated_register_records_uncommenced_6a

end DomesticViolenceAct


namespace DomesticViolenceAct

/-! ## Prescribed form inventory regressions -/

example : prescribedForms1To42.length = 42 :=
  prescribed_form_inventory_has_42_numbered_forms

example :
    prescribedForms1To42.map PrescribedFormRegisterEntry.number =
      (List.range 42).map (fun n => n + 1) :=
  prescribed_form_numbers_are_contiguous


example :
    ∃ form ∈ prescribedForms1To42,
      form.number = 6 ∧ form.source = .amendmentR5966Replacement :=
  form6_uses_2025_replacement

example :
    prescribedForm6A.officeUseOnly = true ∧
      prescribedForm6A.mustNotBeServedOnRespondent = true :=
  form6a_is_distinct_office_use_and_not_served

end DomesticViolenceAct


namespace DomesticViolenceAct

/-! ## R.3289 regulation inventory regressions -/

example : r3289RegulationRegister.length = 37 :=
  r3289_has_37_regulations

example :
    r3289RegulationRegister.map RegulationRegisterEntry.number =
      (List.range 37).map (fun n => n + 1) :=
  r3289_regulation_numbers_are_contiguous

example :
    (r3289RegulationRegister[21]?).map RegulationRegisterEntry.number = some 22 ∧
    (r3289RegulationRegister[31]?).map RegulationRegisterEntry.number = some 32 ∧
    (r3289RegulationRegister[34]?).map RegulationRegisterEntry.number = some 35 :=
  r3289_special_finance_and_legal_aid_consultation_regulations

end DomesticViolenceAct


namespace DomesticViolenceAct

/-! ## R.5966 amendment overlay regression -/

example :
    amendment2025.noticeNumber = "R.5966" ∧
    amendment2025.affectedRegulation = 7 ∧
    amendment2025.replacedForm = "Form 6 Part 1" ∧
    amendment2025.addedForm = "Form 6A" ∧
    amendment2025.effectiveDate = "7 March 2025" :=
  r5966_amends_regulation7_and_form6

example (f : Form6InformationHandling)
    (h : Form6HandlingCompliant f) :
    ¬ f.form6AServedOnRespondent :=
  form6a_must_not_be_served f h

end DomesticViolenceAct


namespace DomesticViolenceAct

/-! ## Primary Act amendment chronology regressions -/

example : dvaEnactmentChronology.length = 8 :=
  dva_amendment_chronology_has_eight_events

example :
    ∃ event ∈ dvaEnactmentChronology,
      event.assentDate = some ⟨2022,1,25⟩ ∧
      event.publicationDate = ⟨2022,1,28⟩ ∧
      event.commencementDate = some ⟨2022,1,28⟩ ∧
      event.targets = [.section19A] :=
  dva_amendment_2021_s19a_commenced_on_publication

example :
    ∃ event ∈ dvaEnactmentChronology,
      event.commencementMode = .proclamationOutstanding ∧
      event.commencementDate = none ∧
      event.targets = [.section6A] :=
  dva_amendment_2021_s6a_remains_proclamation_gated

example :
    ∃ event ∈ dvaEnactmentChronology,
      event.commencementDate = some ⟨2024,4,3⟩ ∧
      event.targets = [.section17_1_d] :=
  judicial_matters_2024_amends_false_declaration_offence

example :
    ∃ event ∈ dvaEnactmentChronology,
      event.gazette = "GG 31579" ∧
      event.publicationDate = ⟨2008,11,5⟩ ∧
      event.commencementDate = some ⟨2010,8,9⟩ ∧
      event.targets = [.section1CourtDefinition] :=
  regional_courts_act_2008_publication_and_commencement

example :
    ∃ event ∈ dvaEnactmentChronology,
      event.commencementDate = some ⟨2023,4,14⟩ ∧
      event.targets = [.provisionLevel2021AmendmentTargets] :=
  dva_amendment_general_commencement_targets_are_mapped

end DomesticViolenceAct


namespace DomesticViolenceAct

/-! ## Exact Gazette heading transcription regressions -/

example :
    ∃ form ∈ prescribedForms1To42,
      form.number = 13 ∧
      form.title =
        "Notice to respondent to show cause (submit reasons) why protection order should not be issued" :=
  prescribed_form_13_exact_title

example :
    ∃ form ∈ prescribedForms1To42,
      form.number = 25 ∧
      form.title =
        "Request for additional evidence from electronic communications service provider regarding application to set aside or amend court order" :=
  prescribed_form_25_exact_title

example :
    ∃ form ∈ prescribedForms1To42,
      form.number = 37 ∧
      form.title =
        "Information to station commander and National Commissioner of South African Police Service of final protection order" :=
  prescribed_form_37_exact_title

example :
    ∃ form ∈ prescribedForms1To42,
      form.number = 31 ∧
      form.title =
        "Court order for the extension or discharge of interim protection order" :=
  prescribed_form_31_exact_title

example :
    ∃ entry ∈ r3289RegulationRegister,
      entry.number = 19 ∧
      entry.title =
        "Form and manner of informing electronic communications service provider of outcome of application" := by
  decide

example :
    ∃ entry ∈ r3289RegulationRegister,
      entry.number = 22 ∧
      entry.title =
        "Refund of tariff paid to electronic communications service provider by State" := by
  decide

end DomesticViolenceAct


namespace DomesticViolenceAct

/-! ## Current Form 6 (R.5966) field-level regressions -/

example : form6CurrentSections.length = 12 :=
  form6_current_section_count

example : form6CurrentFieldInventory.length > 60 :=
  form6_current_field_inventory_exceeds_sixty

example :
    form6RepeatedFieldGroups.length = 2 ∧
    form6RepeatedFieldGroups[0]? ≠ form6RepeatedFieldGroups[1]? :=
  form6_repeated_groups_are_distinct

example : form6AnnexureLabels.length = 5 :=
  form6_annexure_index_has_five_slots

end DomesticViolenceAct


namespace DomesticViolenceAct

/-! ## National Instruction V04.00 page-located topic coverage -/

example : nationalInstruction7TopicEntries.length = 21 :=
  national_instruction_topic_entries_count

example :
    nationalInstruction7TopicEntries.map NationalInstructionTopicEntry.title =
      nationalInstruction7Topics :=
  national_instruction_topic_entries_match_contents_titles

example :
    nationalInstruction7TopicEntries.map NationalInstructionTopicEntry.number =
      (List.range 21).map (fun n => n + 1) :=
  national_instruction_topic_numbers_contiguous

example :
    nationalInstruction7TopicEntries.all
      (fun topic => decide (topic.firstPage ≤ topic.lastPage ∧
        topic.lastPage ≤ revisedNationalInstruction7.pageCount)) = true :=
  national_instruction_topic_pages_within_source

end DomesticViolenceAct


namespace DomesticViolenceAct

/-! ## National Instruction versus Act threshold counterexample -/


/-- NI paragraph 10(2) requires the member's own information-holder
suspicion assessment. -/
example :
    ¬ NIParagraph10_2EntryThreshold
      { reportedOffenceContainsElementOfViolence := True
        reportedOffenceContainsElementOfPhysicalViolence := True
        informationHolderSuspicionAssessment := {
          basis := {
            evidenceSourceIdentified := True
            factsAvailableAtDecision := True
            relevantFactorsConsidered := True
            reasonsRecorded := True }
          decisionMaker := .peaceOfficer
          reasonableSuspicionFound := True } } := by
  simp [NIParagraph10_2EntryThreshold,
    ReasonableSuspicionAssessment.SAPSMemberDetermined]

example (f : NIEntryThresholdFacts)
    (ni : NIParagraph10_2EntryThreshold f)
    (notAct : ¬ ActSection3AEntryThreshold f) :
    NIParagraph10_2EntryThreshold f ∧ ¬ ActSection3AEntryThreshold f :=
  ni_entry_threshold_can_be_satisfied_without_act_threshold f ni notAct

end DomesticViolenceAct


namespace DomesticViolenceAct

/-! ## Section 18(5) periodic report content and historical evidence gates -/

example (f : Section18PeriodicReportFacts)
    (h : Section18PeriodicReportCompliant f)
    (ha : f.authority = .secretariat) :
    f.content.matterCountsAndParticulars ∧
      f.content.recommendationsOnMatters :=
  section18_secretariat_periodic_report_content f h ha

example (f : Section18PeriodicReportFacts)
    (h : Section18PeriodicReportCompliant f)
    (ha : f.authority = .nationalCommissioner) :
    f.content.complaintsAgainstMembersCountsAndParticulars ∧
      f.content.disciplinaryProceedingsAndDecisions ∧
      f.content.stepsOnSecretariatRecommendations :=
  section18_national_commissioner_periodic_report_content f h ha

example (f : Section18PeriodicReportFacts)
    (h : Section18PeriodicReportCompliant f) :
    f.reportingIntervalIsSixMonths ∧ f.submittedToParliament :=
  ⟨section18_periodic_report_requires_six_month_interval f h,
    section18_periodic_report_requires_parliamentary_submission f h⟩

example (e : Section18InitialSubmissionEvidence)
    (h : Section18InitialSubmissionsFullyVerified e) :
    e.ndppFirstParliamentarySubmissionRecordObtained ∧
      e.sapsFirstParliamentarySubmissionRecordObtained :=
  ⟨section18_initial_submission_verification_requires_ndpp_record e h,
    section18_initial_submission_verification_requires_saps_record e h⟩

example (e : Section18InitialSubmissionEvidence)
    (h : Section18InitialSubmissionsFullyVerified e) :
    e.ndppFirstSubmissionBy15June2000Verified ∧
      e.sapsFirstSubmissionBy15June2000Verified :=
  section18_initial_submissions_met_historical_deadline e h

end DomesticViolenceAct


namespace DomesticViolenceAct

/-! ## R.7372 parliamentary tabling and section 19A evidence -/

example :
    dvaLegalDateBefore r7372ParliamentarySubmissionDate
      r7372GazettePublicationDate :=
  r7372_parliamentary_submission_precedes_gazette_publication

example :
    dvaLegalDateBefore r7372Section19ADeadlineAsLegalDate
      r7372ParliamentarySubmissionDate :=
  r7372_submission_is_after_section19a_deadline

example :
    dvaLegalDateBefore r7372Section19ADeadlineAsLegalDate
      r3289GazettePublicationDate :=
  r3289_gazette_publication_follows_section19a_twelve_month_date

example :
    r7372Section19ADeadlineAsLegalDate = ⟨2023,1,25⟩ :=
  r7372_section19a_deadline_is_25_january_2023

example (e : Section19ARegulationsReportingEvidence)
    (h : Section19ARegulationsReportingEvidenceComplete e) :
    e.correctedAtcEntryIdentifiesR7372 ∧
      e.initialNecessaryRegulationsSubmissionDateVerified ∧
      e.ministerFailureReportBy28February2023Obtained :=
  ⟨r7372_corrected_atc_record_is_required e h,
    r7372_initial_regulations_submission_date_is_required e h,
    r7372_section19a_failure_report_is_separate e h⟩

end DomesticViolenceAct


namespace DomesticViolenceAct

/-! ## Section 6A source-effect classification and commencement gate -/

example :
    wholeActRules.any (fun rule =>
      rule.anchor == "s 6A(1)" &&
      rule.effect == .repositoryEstablishmentAndGovernance) = true := by decide

example :
    section6AStatusFromEvidence none =
      .awaitingPresidentialProclamation :=
  section6a_no_proclamation_evidence_means_not_commenced

example (e : Section6AProclamationEvidence) :
    section6AStatusFromEvidence (some e) = .commenced :=
  section6a_proclamation_evidence_changes_status e

end DomesticViolenceAct


namespace DomesticViolenceAct

/-! ## Section 1(1)(f): close relationship is evaluative, not cumulative -/

example :
    let assessment : CloseRelationshipJudicialAssessment :=
      { evidence := ⟨False, False, False, False, False⟩
        trustCriterionConsidered := True
        dependenceAndCommitmentCriterionConsidered := True
        durationCriterionConsidered := True
        contactFrequencyCriterionConsidered := True
        intimacyCriterionConsidered := True
        courtDeterminesRelationshipClose := True }
    assessment.Valid := by
  simp [CloseRelationshipJudicialAssessment.Valid]

example (r : CloseRelationshipDomesticRoute) (h : r.Qualifies) :
    r.sharedOrFormerSharedResidence :=
  close_relationship_route_requires_shared_residence r h

end DomesticViolenceAct


namespace DomesticViolenceAct

example :
    let relationship : DomesticRelationship :=
      { complainant := 1
        respondent := 2
        basis := .closeRelationshipAndSharedResidence }
    let route : CloseRelationshipDomesticRoute :=
      { complainant := 1
        respondent := 2
        assessment :=
          { evidence := ⟨False, False, False, False, False⟩
            trustCriterionConsidered := True
            dependenceAndCommitmentCriterionConsidered := True
            durationCriterionConsidered := True
            contactFrequencyCriterionConsidered := True
            intimacyCriterionConsidered := True
            courtDeterminesRelationshipClose := True }
        sharedOrFormerSharedResidence := True }
    DomesticRelationshipCloseBasisSupported relationship route := by
  simp [DomesticRelationshipCloseBasisSupported,
    CloseRelationshipDomesticRoute.Qualifies,
    CloseRelationshipJudicialAssessment.Valid]

example (relationship : DomesticRelationship)
    (route : CloseRelationshipDomesticRoute)
    (hDifferentRespondent : route.respondent ≠ relationship.respondent) :
    ¬ DomesticRelationshipCloseBasisSupported relationship route := by
  intro h
  exact hDifferentRespondent h.2.2.1

end DomesticViolenceAct


namespace DomesticViolenceAct

/-! ## Section 2: assistance is unconditional; notice/explanation are conditional -/

example :
    let assessment : Section2AssistanceAssessment :=
      { responseTimingSatisfied := True
        assistanceRequiredByCircumstancesRendered := True
        shelterArrangedIfRequired := True
        medicalTreatmentArrangedIfRequired := True
        noticeReasonablenessAssessment :=
          { basis := { evidenceSourceIdentified := True
                       factsAvailableAtDecision := True
                       relevantFactorsConsidered := True
                       reasonsRecorded := False }
            decisionMaker := .sapsMember
            reasonablyPossible := False }
        noticeHandedToComplainant := False
        noticeInChosenOfficialLanguage := False
        explanationReasonablenessAssessment :=
          { basis := { evidenceSourceIdentified := True
                       factsAvailableAtDecision := True
                       relevantFactorsConsidered := True
                       reasonsRecorded := False }
            decisionMaker := .sapsMember
            reasonablyPossible := False }
        noticeContentExplained := False
        remediesExplained := False
        criminalComplaintRightApplicable := True
        criminalComplaintRightExplained := False }
    assessment.Compliant := by
  simp [Section2AssistanceAssessment.Compliant, ReasonablenessAssessment.Determined]

example :
    ¬ (Section2AssistanceAssessment.EvidenceBacked
      { responseTimingSatisfied := True
        assistanceRequiredByCircumstancesRendered := True
        shelterArrangedIfRequired := True
        medicalTreatmentArrangedIfRequired := True
        noticeReasonablenessAssessment :=
          { basis :=
              { evidenceSourceIdentified := False
                factsAvailableAtDecision := True
                relevantFactorsConsidered := False
                reasonsRecorded := False }
            decisionMaker := .sapsMember
            reasonablyPossible := False }
        noticeHandedToComplainant := False
        noticeInChosenOfficialLanguage := False
        explanationReasonablenessAssessment :=
          { basis :=
              { evidenceSourceIdentified := False
                factsAvailableAtDecision := True
                relevantFactorsConsidered := False
                reasonsRecorded := False }
            decisionMaker := .sapsMember
            reasonablyPossible := False }
        noticeContentExplained := False
        remediesExplained := False
        criminalComplaintRightApplicable := True
        criminalComplaintRightExplained := False }) := by
  simp [Section2AssistanceAssessment.EvidenceBacked,
    ReasonablenessAssessment.Valid, ReasonablenessAssessment.Determined,
    OpenTexturedEvidenceBasis.Supported]

example (a : Section2AssistanceAssessment)
    (hPossible : a.noticeReasonablenessAssessment.reasonablyPossible)
    (hNotHanded : ¬ a.noticeHandedToComplainant) :
    ¬ a.Compliant := by
  intro h
  exact hNotHanded
    (section2_notice_conditionally_requires_preferred_language a h hPossible).1

example (a : Section2AssistanceAssessment)
    (hPossible : a.explanationReasonablenessAssessment.reasonablyPossible)
    (hNotExplained : ¬ a.remediesExplained) :
    ¬ a.Compliant := by
  intro h
  exact hNotExplained
    (section2_explanation_conditionally_covers_remedies_and_complaint_right
      a h hPossible).2.1

end DomesticViolenceAct


namespace DomesticViolenceAct

/-! ## Section 1 complainant, respondent and third-party actor boundaries -/

example :
    let relationship : DomesticRelationship :=
      { complainant := 1, respondent := 2, basis := .marriage }
    let childAssessment : ComplainantDefinitionAssessment :=
      { person := 3
        principalComplainant := 1
        principalRelationship := relationship
        principalSubjectedOrAllegedlySubjected := True
        personIsChildInCareOfPrincipal := True }
    childAssessment.Qualifies := by
  simp [ComplainantDefinitionAssessment.Qualifies]

example :
    let relationship : DomesticRelationship :=
      { complainant := 1, respondent := 2, basis := .marriage }
    let respondentAssessment : RespondentDefinitionAssessment :=
      { person := 2
        relationship := relationship
        committedOrAllegedlyCommittedAct := False
        usedOrAllegedlyUsedThirdPartyActor := True }
    respondentAssessment.Qualifies := by
  simp [RespondentDefinitionAssessment.Qualifies]

example (a : ThirdPartyActorDefinitionAssessment)
    (hDomestic : a.isOrWasInDomesticRelationshipWithComplainant) :
    ¬ a.Qualifies := by
  intro h
  exact h.1 hDomestic

end DomesticViolenceAct


namespace DomesticViolenceAct

/-! ## Section 1(2)(c): third-party attribution alternatives -/

example :
    let attribution : ThirdPartyAttribution :=
      { respondent := 1
        actor := 3
        actorIsOrWasInDomesticRelationshipWithComplainant := False
        conspiredWithRespondent := False
        procuredByRespondent := True
        usedByRespondent := False
        committedOrAllegedlyCommitted := True
        aidedOrAllegedlyAided := False }
    RespondentAttributed attribution := by
  simp [RespondentAttributed]

example :
    let attribution : ThirdPartyAttribution :=
      { respondent := 1
        actor := 3
        actorIsOrWasInDomesticRelationshipWithComplainant := False
        conspiredWithRespondent := True
        procuredByRespondent := False
        usedByRespondent := False
        committedOrAllegedlyCommitted := False
        aidedOrAllegedlyAided := True }
    RespondentAttributed attribution := by
  simp [RespondentAttributed]

example (a : ThirdPartyAttribution)
    (hDomestic : a.actorIsOrWasInDomesticRelationshipWithComplainant) :
    ¬ RespondentAttributed a := by
  intro h
  exact h.1 hDomestic

end DomesticViolenceAct


namespace DomesticViolenceAct

/-! ## Section 1 child and care-giver age boundaries -/

example : ¬ IsChildByAge 18 :=
  child_definition_excludes_eighteen_year_old

example : IsChildByAge 17 :=
  child_definition_includes_seventeen_year_old

example :
    let caregiver : CareGiverDefinitionAssessment :=
      { ageInYears := 19
        recipientIsChildPersonWithDisabilityOrOlderPerson := True
        takesResponsibilityForDailyNeeds := False
        inSubstantialContactWithRecipient := True }
    caregiver.Qualifies := by
  simp [CareGiverDefinitionAssessment.Qualifies]

example (a : CareGiverDefinitionAssessment)
    (hAge : a.ageInYears = 18) :
    ¬ a.Qualifies := by
  intro h
  have hStrict : 18 < a.ageInYears := h.1
  omega

end DomesticViolenceAct


namespace DomesticViolenceAct

/-! ## Section 1 disability definition: enumerated impairments and limitation -/

example : dvaDisabilityImpairmentKinds.length = 6 :=
  dva_disability_impairment_kind_count

example :
    let assessment : DisabilityDefinitionAssessment :=
      { impairment := .sensory
        limitationSeverity := .moderate
        limitationOfFunctioningOrDailyActivities := True
        limitationResultsFromImpairment := True }
    assessment.Qualifies := by
  simp [DisabilityDefinitionAssessment.Qualifies]

example (a : DisabilityDefinitionAssessment)
    (hNoDailyLimitation : ¬ a.limitationOfFunctioningOrDailyActivities) :
    ¬ a.Qualifies := by
  intro h
  exact hNoDailyLimitation h.1

end DomesticViolenceAct


namespace DomesticViolenceAct

/-! ## Older Persons Act dependency and uncommenced 2025 amendment -/

example :
    olderPersonAgeDetermination .male 65 = some true :=
  older_person_male_threshold_is_65

example :
    olderPersonAgeDetermination .female 60 = some true :=
  older_person_female_threshold_is_60

example :
    olderPersonAgeDetermination .notSpecifiedByCurrentDefinition 70 = none :=
  older_person_unaddressed_category_remains_undetermined


/-! ## Section 1: educator and electronic communications definitions -/

example :
    IsDvaEducatorActivity
      { teachesEducatesOrTrains := False
        providesProfessionalEducationalServices := False
        providesProfessionalTherapy := True
        providesEducationalPsychologicalServices := False } :=
  Or.inr (Or.inr (Or.inl True.intro))

example :
    let educator : EducatorQualification :=
      { institution := .publicOrPrivateHigherEducationInstitutionUnderHEA
        activity :=
          { teachesEducatesOrTrains := False
            providesProfessionalEducationalServices := False
            providesProfessionalTherapy := False
            providesEducationalPsychologicalServices := True }
        exclusivelyExtracurricularAppointment := True }
    IsDvaEducator educator := by
  simp [IsDvaEducator, IsDvaEducatorActivity]

example :
    IsDvaElectronicCommunicationsNetwork
      { isEcaElectronicCommunicationsNetwork := False
        isComputerSystem := True } :=
  Or.inr True.intro

example :
    IsDvaElectronicCommunicationsService
      { whollyOrMainlyConveysElectronicCommunication := True
        conveysOverDvaElectronicCommunicationsNetwork := True
        isBroadcastingService := False } := by
  simp [IsDvaElectronicCommunicationsService]

example (s : ElectronicServiceQualification)
    (hBroadcast : s.isBroadcastingService) :
    ¬ IsDvaElectronicCommunicationsService s := by
  intro h
  exact h.2.2 hBroadcast

example :
    IsDvaElectronicCommunicationsServiceProvider
      { personhood := .person
        licensedUnderEcaChapter3 := False
        exemptedFromEcaChapter3Licensing := True
        providesDvaElectronicCommunicationsService := True } := by
  simp [IsDvaElectronicCommunicationsServiceProvider]

example (p : ElectronicCommunicationsProviderQualification)
    (hNoLicenceOrExemption :
      ¬ p.licensedUnderEcaChapter3 ∧
      ¬ p.exemptedFromEcaChapter3Licensing) :
    ¬ IsDvaElectronicCommunicationsServiceProvider p := by
  intro h
  rcases h.1 with hLicensed | hExempted
  · exact hNoLicenceOrExemption.1 hLicensed
  · exact hNoLicenceOrExemption.2 hExempted

example :
    IsDvaNonElectronicCommunication .nonElectronicCommunication := by
  rfl

example :
    ¬ IsDvaNonElectronicCommunication .electronicCommunication := by
  simp [IsDvaNonElectronicCommunication]



/-! ## Section 1: incorporated institutional and repository definitions -/

example :
    IsDvaCourt
      { isMagistratesCourt := True
        isForDistrict := True
        contemplatedByMagistratesCourtsAct := True } := by
  simp [IsDvaCourt]

example (c : CourtQualification)
    (hNotDistrict : ¬ c.isForDistrict) : ¬ IsDvaCourt c := by
  intro h
  exact hNotDistrict h.2.1

example :
    IsDvaClerkOfCourt
      { appointedUnderMagistratesCourtsActSection13 := False
        isAssistantClerkSoAppointed := True } :=
  Or.inr True.intro

example :
    IsDvaSheriff
      { appointedUnderSheriffsActSection2 := False
        actingSheriffAppointedUnderSection5 := True } :=
  Or.inr True.intro

example :
    IsDvaSocialWorker
      { registeredUnderSocialServiceProfessionsActSection17 := True } :=
  True.intro

example :
    IsDvaPeaceOfficer
      { qualifiesAsPeaceOfficerUnderCriminalProcedureActSection1 := True } :=
  True.intro

example :
    IsDvaSAPSMember
      { qualifiesAsMemberUnderSAPSActSection1 := True } :=
  True.intro

example :
    IsDvaCapture
      { document := 42
        integratedRepositoryEstablishedUnder6A := True
        prescribedMannerUnder6A3i := True
        prescribedFormatUnder6A3i := True
        documentStoredInRepository := True } := by
  simp [IsDvaCapture]

example (c : CaptureQualification)
    (hNoFormat : ¬ c.prescribedFormatUnder6A3i) :
    ¬ IsDvaCapture c := by
  intro h
  exact hNoFormat h.2.2.1

example :
    IsDvaIntegratedElectronicRepository
      { establishedUnderSection6A := True
        forDomesticViolenceProtectionOrders := True } := by
  simp [IsDvaIntegratedElectronicRepository]

example :
    IsDvaPrescribed { providedForBySection19Regulation := True } :=
  True.intro

example :
    IsDvaProtectionOrder
      { issuedUnderSection5 := True
        issuedUnderSection6 := False
        interimProtectionOrder := True
        termUsedInSection6 := False } := by
  simp [IsDvaProtectionOrder]

example :
    ¬ IsDvaProtectionOrder
      { issuedUnderSection5 := True
        issuedUnderSection6 := False
        interimProtectionOrder := True
        termUsedInSection6 := True } := by
  simp [IsDvaProtectionOrder]



/-! ## Section 1: electronic disclosure and emergency monetary relief -/

example :
    IsDvaElectronicDisclosure
      { act := .sendToOtherRecipient
        isElectronicCommunication := True
        madeByMeansOfElectronicCommunicationsService := True
        storedContentOnElectronicCommunicationsNetwork := False
        storedContentCanBeViewedCopiedOrDownloaded := False } := by
  simp [IsDvaElectronicDisclosure]

example :
    IsDvaElectronicDisclosure
      { act := .storeOnAccessibleNetwork
        isElectronicCommunication := True
        madeByMeansOfElectronicCommunicationsService := True
        storedContentOnElectronicCommunicationsNetwork := True
        storedContentCanBeViewedCopiedOrDownloaded := True } := by
  simp [IsDvaElectronicDisclosure]

example (d : ElectronicDisclosureFacts)
    (hUnavailable : ¬ d.storedContentCanBeViewedCopiedOrDownloaded)
    (hStore : d.act = .storeOnAccessibleNetwork) :
    ¬ IsDvaElectronicDisclosure d := by
  intro h
  simp [IsDvaElectronicDisclosure, hStore] at h
  exact hUnavailable h.2.2.2

example :
    QualifiesAsEmergencyMonetaryRelief
      (.compensation
        { lossKind := .relocationOrAccommodationExpenses
          lossSufferedBeforeOrAtProtectionOrderIssue := True
          lossResultedFromDomesticViolence := True }) := by
  simp [QualifiesAsEmergencyMonetaryRelief,
    QualifiesAsEmergencyCompensation]

example (f : EmergencyCompensationFacts)
    (hNotCausedByDomesticViolence : ¬ f.lossResultedFromDomesticViolence) :
    ¬ QualifiesAsEmergencyCompensation f := by
  intro h
  exact hNotCausedByDomesticViolence h.2

example :
    QualifiesAsEmergencyMonetaryRelief
      (.maintenance
        { beneficiary := .olderPerson
          beneficiaryInComplainantCare := True
          respondentHasDutyOfCare := True
          maintenanceProceedingsUnderMaintenanceActPendingFinalisation := True }) := by
  simp [QualifiesAsEmergencyMonetaryRelief,
    QualifiesAsEmergencyMaintenance]

example (f : EmergencyMaintenanceFacts)
    (hNoDuty : ¬ f.respondentHasDutyOfCare) :
    ¬ QualifiesAsEmergencyMaintenance f := by
  intro h
  exact hNoDuty h.2.1



/-! ## Section 1: electronic communication, non-electronic communication and medical practitioner -/

example :
    IsDvaElectronicCommunication
      { payload := .simulatedOrManipulatedImage
        disclosedByMeansOfDvaElectronicCommunicationsService := True } :=
  True.intro

example :
    IsDvaCommunication
      { content := .audioRecording
        usedToImpartInformationOrIdeas := True
        isElectronicCommunication := False } := by
  simp [IsDvaCommunication]

example (c : CommunicationQualification)
    (hElectronic : c.isElectronicCommunication) :
    ¬ IsDvaCommunication c := by
  intro h
  exact h.2 hElectronic

example :
    IsDvaMedicalPractitioner
      { registeredUnderHealthProfessionsAct := True } :=
  True.intro

example (m : MedicalPractitionerQualification)
    (hNotRegistered : ¬ m.registeredUnderHealthProfessionsAct) :
    ¬ IsDvaMedicalPractitioner m :=
  hNotRegistered



/-! ## Section 1: National Health Act personnel and public-health establishment gates -/

example :
    IsDvaHealthCarePersonnel
      { qualifiesUnderNationalHealthActSection1 := True
        categoryDesignatedByDGHealthUnder18B := True } := by
  simp [IsDvaHealthCarePersonnel]

example (h : HealthCarePersonnelQualification)
    (hNoDesignation : ¬ h.categoryDesignatedByDGHealthUnder18B) :
    ¬ IsDvaHealthCarePersonnel h := by
  intro qualifies
  exact hNoDesignation qualifies.2

example :
    IsDvaPublicHealthOfficial
      { employedByPublicHealthEstablishment := True
        employerQualifiesAsPublicHealthEstablishmentUnderNationalHealthActSection1 := True
        categoryDesignatedByDGHealthUnder18B := True } := by
  simp [IsDvaPublicHealthOfficial]

example (p : PublicHealthOfficialQualification)
    (hNoEstablishment : ¬ p.employerQualifiesAsPublicHealthEstablishmentUnderNationalHealthActSection1) :
    ¬ IsDvaPublicHealthOfficial p := by
  intro qualifies
  exact hNoEstablishment qualifies.2.1

example (p : PublicHealthOfficialQualification)
    (hNoDesignation : ¬ p.categoryDesignatedByDGHealthUnder18B) :
    ¬ IsDvaPublicHealthOfficial p := by
  intro qualifies
  exact hNoDesignation qualifies.2.2



/-! ## R.3289 regulations 2–8: source-specific procedural constraints -/

example :
    Regulation2Compliant
      { correspondsSubstantiallyWithForm1 := True } :=
  True.intro

example :
    Regulation3Compliant
      { reasonablyPossibleToPerformRegulation3 := False
        explainsShelterAndMedicalAssistance := False
        explainsProtectionOrderRightEvenWithoutCriminalComplaint := False
        explainsSafetyMonitoringNoticeOption := False
        explainsCriminalComplaintRight := False
        explainsPurposeOfNotice := False
        handsNoticeToComplainant := False
        readsNoticeToComplainant := False
        directsComplainantToWebsiteForNotice := False
        asksWhetherContentsUnderstood := False
        asksWhetherFurtherInformationRequired := False
        complainantRequestsFurtherExplanation := False
        explainsUnunderstoodNoticePartOnRequest := False
        explainsRemediesAndComplaintRightOnRequest := False
        informsClerkCanAnswerRemainingQuestions := False
        informsOfOnlineApplicationOptionAndAccess := False } := by
  simp [Regulation3Compliant]

example :
    Regulation4Compliant
      { reasonableGroundsAssessment := {
          basis := {
            evidenceSourceIdentified := False
            factsAvailableAtDecision := False
            relevantFactorsConsidered := False
            reasonsRecorded := False }
          decisionMaker := .functionary
          beliefOnReasonableGrounds := False
          suspicionOnReasonableGrounds := True }
        reportPrepared := True
        reportCorrespondsSubstantiallyWithForm2 := True
        reportSignedByFunctionary := True
        recipient := .socialWorker
        channel := .electronically } := by
  simp [Regulation4Compliant]

example :
    Regulation5Compliant
      { reporterIsAdult := True
        knows := True
        reasonableGroundsAssessment := {
          basis := {
            evidenceSourceIdentified := False
            factsAvailableAtDecision := False
            relevantFactorsConsidered := False
            reasonsRecorded := False }
          decisionMaker := .adultReporter
          beliefOnReasonableGrounds := False
          suspicionOnReasonableGrounds := False }
        submittedAsSoonAsPossible := True
        affidavitPrepared := True
        affidavitCorrespondsSubstantiallyWithForm3 := True
        affidavitSignedByAdultReporter := True
        recipient := .sapsMember
        channel := .byHand } := by
  simp [Regulation5Compliant, Regulation5ReportingTrigger,
    ReasonableGroundsAssessment.AdultReporterDetermined]

example :
    ¬ Regulation5Compliant
      { reporterIsAdult := True
        knows := True
        reasonableGroundsAssessment := {
          basis := {
            evidenceSourceIdentified := False
            factsAvailableAtDecision := False
            relevantFactorsConsidered := False
            reasonsRecorded := False }
          decisionMaker := .adultReporter
          beliefOnReasonableGrounds := False
          suspicionOnReasonableGrounds := False }
        submittedAsSoonAsPossible := False
        affidavitPrepared := True
        affidavitCorrespondsSubstantiallyWithForm3 := True
        affidavitSignedByAdultReporter := True
        recipient := .sapsMember
        channel := .byHand } := by
  simp [Regulation5Compliant, Regulation5ReportingTrigger,
    ReasonableGroundsAssessment.AdultReporterDetermined]


/-- Regulation 4 cannot be triggered by an adult reporter's assessment;
the functionary's own reasonable-grounds determination is required. -/
example :
    ¬ Regulation4ReportingTrigger
      { reasonableGroundsAssessment := {
          basis := {
            evidenceSourceIdentified := True
            factsAvailableAtDecision := True
            relevantFactorsConsidered := True
            reasonsRecorded := True }
          decisionMaker := .adultReporter
          beliefOnReasonableGrounds := True
          suspicionOnReasonableGrounds := False }
        reportPrepared := True
        reportCorrespondsSubstantiallyWithForm2 := True
        reportSignedByFunctionary := True
        recipient := .socialWorker
        channel := .byHand } := by
  simp [Regulation4ReportingTrigger,
    ReasonableGroundsAssessment.FunctionaryDetermined]

/-- Regulation 5 preserves knowledge as a separate trigger even where
there is no reasonable-grounds belief or suspicion. -/
example :
    Regulation5ReportingTrigger
      { reporterIsAdult := True
        knows := True
        reasonableGroundsAssessment := {
          basis := {
            evidenceSourceIdentified := False
            factsAvailableAtDecision := False
            relevantFactorsConsidered := False
            reasonsRecorded := False }
          decisionMaker := .adultReporter
          beliefOnReasonableGrounds := False
          suspicionOnReasonableGrounds := False }
        submittedAsSoonAsPossible := False
        affidavitPrepared := False
        affidavitCorrespondsSubstantiallyWithForm3 := False
        affidavitSignedByAdultReporter := False
        recipient := .sapsMember
        channel := .byHand } := by
  simp [Regulation5ReportingTrigger,
    ReasonableGroundsAssessment.AdultReporterDetermined]

/-- Regulation 5 cannot be triggered by a functionary's assessment when
the adult reporter has neither knowledge nor their own reasonable grounds. -/
example :
    ¬ Regulation5ReportingTrigger
      { reporterIsAdult := True
        knows := False
        reasonableGroundsAssessment := {
          basis := {
            evidenceSourceIdentified := True
            factsAvailableAtDecision := True
            relevantFactorsConsidered := True
            reasonsRecorded := True }
          decisionMaker := .functionary
          beliefOnReasonableGrounds := False
          suspicionOnReasonableGrounds := True }
        submittedAsSoonAsPossible := False
        affidavitPrepared := False
        affidavitCorrespondsSubstantiallyWithForm3 := False
        affidavitSignedByAdultReporter := False
        recipient := .sapsMember
        channel := .byHand } := by
  simp [Regulation5ReportingTrigger,
    ReasonableGroundsAssessment.AdultReporterDetermined]

example :
    Regulation6Compliant
      { listCorrespondsSubstantiallyWithForm4 := True
        listPublishedOnHealthJusticeAndSocialDevelopmentWebsites := True
        listGivenByHandOrElectronically := True
        recipientOrRepresentativeDirectedToAccessLocation := True
        reasonablyPossibleToProvideChosenOfficialLanguage := False
        listProvidedInChosenOfficialLanguage := False
        noticeCorrespondsSubstantiallyWithForm5 := True
        listAndNoticeAccessibleOnJusticeWebsite := True
        relevantDepartmentWebsiteAddressIncluded := True } := by
  simp [Regulation6Compliant]

example :
    ¬ Regulation7Compliant
      { formCorrespondsSubstantiallyWithForm6 := True
        channel := .onlinePortal
        affidavitStatesUnderlyingFacts := True
        affidavitStatesNatureOfOrder := True
        affidavitStatesPoliceStationForLikelyBreachReport := True
        affidavitStatesPreferredOrAttendableCourt := True
        madeByRepresentative := True
        representativeStatesMaterialInterestGrounds := True
        representativeStatesOccupationAndCapacity := True
        statutoryConsentExceptionApplies := False
        proofOfWrittenConsentIncluded := False
        consentFormCorrespondsSubstantiallyWithForm7 := True
        supportingAffidavitSubmitted := False } := by
  simp [Regulation7Compliant]

example :
    Regulation7Compliant
      { formCorrespondsSubstantiallyWithForm6 := True
        channel := .onlinePortal
        affidavitStatesUnderlyingFacts := True
        affidavitStatesNatureOfOrder := True
        affidavitStatesPoliceStationForLikelyBreachReport := True
        affidavitStatesPreferredOrAttendableCourt := True
        madeByRepresentative := True
        representativeStatesMaterialInterestGrounds := True
        representativeStatesOccupationAndCapacity := True
        statutoryConsentExceptionApplies := True
        proofOfWrittenConsentIncluded := False
        consentFormCorrespondsSubstantiallyWithForm7 := False
        supportingAffidavitSubmitted := False } := by
  simp [Regulation7Compliant]

example :
    Regulation8Compliant
      { complainantNotRepresented := True
        beforeApplication := True
        noticeCorrespondsSubstantiallyWithForm8 := True
        writtenNoticeHandedToComplainant := True
        noticeInChosenOfficialLanguage := True
        complainantUnableToRead := False
        noticeReadIfUnableToRead := False
        asksWhetherNoticeUnderstood := True
        asksWhetherFurtherInformationRequired := True
        furtherExplanationRequested := False
        furtherExplanationProvided := False
        informsWrittenConfirmationRequired := True
        confirmationScannedAndCapturedOnICMS := True
        confirmationFiledInCourtFile := True
        form8AvailableOnPortalInAllOfficialLanguages := True
        onlinePortalUsed := False
        portalUserConfirmsNoticeReadAndUnderstood := False
        applicantIsSection4_3Representative := False } := by
  simp [Regulation8Compliant]

example :
    ¬ Regulation8Compliant
      { complainantNotRepresented := True
        beforeApplication := True
        noticeCorrespondsSubstantiallyWithForm8 := True
        writtenNoticeHandedToComplainant := True
        noticeInChosenOfficialLanguage := True
        complainantUnableToRead := False
        noticeReadIfUnableToRead := False
        asksWhetherNoticeUnderstood := True
        asksWhetherFurtherInformationRequired := True
        furtherExplanationRequested := False
        furtherExplanationProvided := False
        informsWrittenConfirmationRequired := True
        confirmationScannedAndCapturedOnICMS := True
        confirmationFiledInCourtFile := True
        form8AvailableOnPortalInAllOfficialLanguages := True
        onlinePortalUsed := True
        portalUserConfirmsNoticeReadAndUnderstood := False
        applicantIsSection4_3Representative := False } := by
  simp [Regulation8Compliant]



/-! ## R.3289 regulations 9–10: repository document classes and service branches -/

example : regulation9DocumentKinds.length = 19 := by
  decide

example (kind : Regulation9DocumentKind) :
    kind ∈ regulation9DocumentKinds :=
  every_regulation9_document_kind_is_registered kind

example :
    Regulation9Compliant
      { documentKind := .applicationAndSupportingAffidavit
        scannedOrConvertedToRepositoryCompatibleFormat := True
        uploadedUnderCaseOrUniqueReference := True
        partyNamesCaptured := True
        partyIdentityNumbersCaptured := True
        partyDatesOfBirthCaptured := True
        legalPractitionerParticularsCaptured := True
        returnDateCapturedWhenApplicable := True
        uploadedAsSoonAsPossibleAfterSubmissionOrFiling := True } := by
  simp [Regulation9Compliant]

example :
    Regulation10Compliant
      { applicationCorrespondsSubstantiallyWithForm9 := True
        issuedNoticeCorrespondsSubstantiallyWithForm10 := True
        clerkNotifiesComplainantWithinTwoHoursAfterDecision := True
        clerkServesStationCommanderImmediately := True
        stationCommanderAssignsSapsMemberImmediately := True
        memberAttemptsServiceWithin24Hours := True
        respondentCopyExcludesAnnexure := True
        respondentWasServed := True
        memberContactsComplainantImmediatelyAfterService := True
        memberContactsComplainantForRespondentWhereaboutsIfUnserved := False
        returnOfServiceSubmittedAsSoonAsReasonablyPossible := True
        returnOfServiceSubmittedWithin12HoursAfterService := True
        returnOfNonServiceFiledWithin12HoursOfInability := False
        returnOfNonServiceStatesReason := False
        clerkNotifiesComplainantImmediatelyOfServiceOrNonService := True
        clerkUploadsNoticeAndReturnInformationToRepository := True
        reportCorrespondsSubstantiallyWithForm11 := True
        reportRecordsContactTimeAndMethod := True
        reportRecordsInjuryOrThreat := True
        reportRecordsPropertyDamageOrThreat := True
        reportRecordsAnimalHarmOrThreat := True
        reportRecordsMedicalAndShelterReferrals := True } := by
  simp [Regulation10Compliant]

example :
    Regulation10Compliant
      { applicationCorrespondsSubstantiallyWithForm9 := True
        issuedNoticeCorrespondsSubstantiallyWithForm10 := True
        clerkNotifiesComplainantWithinTwoHoursAfterDecision := True
        clerkServesStationCommanderImmediately := True
        stationCommanderAssignsSapsMemberImmediately := True
        memberAttemptsServiceWithin24Hours := True
        respondentCopyExcludesAnnexure := True
        respondentWasServed := False
        memberContactsComplainantImmediatelyAfterService := False
        memberContactsComplainantForRespondentWhereaboutsIfUnserved := True
        returnOfServiceSubmittedAsSoonAsReasonablyPossible := False
        returnOfServiceSubmittedWithin12HoursAfterService := False
        returnOfNonServiceFiledWithin12HoursOfInability := True
        returnOfNonServiceStatesReason := True
        clerkNotifiesComplainantImmediatelyOfServiceOrNonService := True
        clerkUploadsNoticeAndReturnInformationToRepository := True
        reportCorrespondsSubstantiallyWithForm11 := True
        reportRecordsContactTimeAndMethod := True
        reportRecordsInjuryOrThreat := True
        reportRecordsPropertyDamageOrThreat := True
        reportRecordsAnimalHarmOrThreat := True
        reportRecordsMedicalAndShelterReferrals := True } := by
  simp [Regulation10Compliant]



/-! ## R.3289 regulations 11–13: interim order and notice service -/

example :
    Regulation11Compliant
      { orderCorrespondsSubstantiallyWithForm12 := True
        serviceMode := .inPerson
        certifiedOrderApplicationAndSupportingAffidavitServed := True
        serviceAsSoonAsPossible := True
        servedWithin24HoursIfInPerson := True
        serviceCompliesWithRegulation32 := True
        complainantNotifiedImmediatelyOfIssue := True
        complainantNoticeChannel := .telephonic } := by
  simp [Regulation11Compliant]

example (s : Regulation11InterimOrderService)
    (h : Regulation11Compliant s)
    (hInPerson : s.serviceMode = .inPerson) :
    s.servedWithin24HoursIfInPerson :=
  regulation11_personal_service_has_24_hour_limit s h hInPerson

example :
    Regulation11Compliant
      { orderCorrespondsSubstantiallyWithForm12 := True
        serviceMode := .electronic
        certifiedOrderApplicationAndSupportingAffidavitServed := True
        serviceAsSoonAsPossible := True
        servedWithin24HoursIfInPerson := False
        serviceCompliesWithRegulation32 := True
        complainantNotifiedImmediatelyOfIssue := True
        complainantNoticeChannel := .electronic } := by
  simp [Regulation11Compliant]

example :
    Regulation12Compliant
      { noticeCorrespondsSubstantiallyWithForm13 := True
        noticeApplicationAndSupportingAffidavitsServed := True
        serviceCompliesWithRegulation32 := True
        interimProtectionOrderWasNotIssued := True
        complainantNotifiedNoInterimOrder := True
        complainantNotifiedNoticeToShowCauseIssued := True
        complainantNotifiedHearingDate := True
        complainantNoticeChannel := .written } := by
  simp [Regulation12Compliant]

example (n : Regulation12ShowCauseNotice)
    (h : Regulation12Compliant n)
    (hNoInterim : n.interimProtectionOrderWasNotIssued) :
    n.complainantNotifiedNoInterimOrder ∧
      n.complainantNotifiedNoticeToShowCauseIssued ∧
      n.complainantNotifiedHearingDate :=
  regulation12_no_interim_order_requires_three_notices n h hNoInterim

example :
    Regulation13Compliant
      { certifiedInterimOrderCopyServed := True
        originalWarrantServed := True
        serviceCompliesWithRegulation32 := True } := by
  simp [Regulation13Compliant]

example :
    ¬ Regulation13Compliant
      { certifiedInterimOrderCopyServed := True
        originalWarrantServed := False
        serviceCompliesWithRegulation32 := True } := by
  simp [Regulation13Compliant]



/-! ## R.3289 regulation 14: subpoena branches and procedural safeguards -/

example :
    Regulation14Compliant
      { purpose := .witnessAppearance
        form14Or15CorrespondsSubstantially := True
        appearanceDateAndTimeIncluded := True
        physicalCourtAddressAndCourtroomIncluded := True
        audiovisualTestimonySuitable := False
        audiovisualContactIncludedWhenSuitable := False
        consequencesOfNonComplianceIncluded := True
        serviceMode := .electronic
        copyGivenIfServedByHand := False
        purposeExplainedToPersonServed := True
        consequencesExplainedToPersonServed := True
        rightToObjectExplainedForProductionSubpoena := False
        returnOfServiceAndDuplicateSubmittedToClerk := True
        returnAndDuplicateCapturedOnICMSAndRepository := True
        servedAtLeast10DaysBeforeHearing := True
        productionChannel := .byHand
        producedBeforeNoonDayBeforeHearing := False
        objectionRaised := False
        objectionWrittenBeforeNoonDayBeforeHearing := False
        objectionNotifiedToClerkInPersonOrElectronically := False
        objectionGroundsStated := False
        objectorAttendsHearingToRaiseObjection := False
        audiovisualTestimonyUsed := False
        audiovisualLinkSentBeforeHearing := False
        witnessFailsToAttendAudiovisualHearing := False
        proofOfLinkAndAnyResponseSubmittedToCourt := False
        witnessUnableToConnect := False
        inabilityReportedToClerkForAssistance := False } := by
  simp [Regulation14Compliant]

example :
    Regulation14Compliant
      { purpose := .produceBookDocumentOrObject
        form14Or15CorrespondsSubstantially := True
        appearanceDateAndTimeIncluded := True
        physicalCourtAddressAndCourtroomIncluded := True
        audiovisualTestimonySuitable := True
        audiovisualContactIncludedWhenSuitable := True
        consequencesOfNonComplianceIncluded := True
        serviceMode := .inPerson
        copyGivenIfServedByHand := True
        purposeExplainedToPersonServed := True
        consequencesExplainedToPersonServed := True
        rightToObjectExplainedForProductionSubpoena := True
        returnOfServiceAndDuplicateSubmittedToClerk := True
        returnAndDuplicateCapturedOnICMSAndRepository := True
        servedAtLeast10DaysBeforeHearing := True
        productionChannel := .electronicallyWhenPractical
        producedBeforeNoonDayBeforeHearing := True
        objectionRaised := False
        objectionWrittenBeforeNoonDayBeforeHearing := False
        objectionNotifiedToClerkInPersonOrElectronically := False
        objectionGroundsStated := False
        objectorAttendsHearingToRaiseObjection := False
        audiovisualTestimonyUsed := True
        audiovisualLinkSentBeforeHearing := True
        witnessFailsToAttendAudiovisualHearing := False
        proofOfLinkAndAnyResponseSubmittedToCourt := False
        witnessUnableToConnect := False
        inabilityReportedToClerkForAssistance := False } := by
  simp [Regulation14Compliant]

example :
    ¬ Regulation14Compliant
      { purpose := .witnessAppearance
        form14Or15CorrespondsSubstantially := True
        appearanceDateAndTimeIncluded := True
        physicalCourtAddressAndCourtroomIncluded := True
        audiovisualTestimonySuitable := False
        audiovisualContactIncludedWhenSuitable := False
        consequencesOfNonComplianceIncluded := True
        serviceMode := .electronic
        copyGivenIfServedByHand := False
        purposeExplainedToPersonServed := True
        consequencesExplainedToPersonServed := True
        rightToObjectExplainedForProductionSubpoena := False
        returnOfServiceAndDuplicateSubmittedToClerk := True
        returnAndDuplicateCapturedOnICMSAndRepository := True
        servedAtLeast10DaysBeforeHearing := False
        productionChannel := .byHand
        producedBeforeNoonDayBeforeHearing := False
        objectionRaised := False
        objectionWrittenBeforeNoonDayBeforeHearing := False
        objectionNotifiedToClerkInPersonOrElectronically := False
        objectionGroundsStated := False
        objectorAttendsHearingToRaiseObjection := False
        audiovisualTestimonyUsed := False
        audiovisualLinkSentBeforeHearing := False
        witnessFailsToAttendAudiovisualHearing := False
        proofOfLinkAndAnyResponseSubmittedToCourt := False
        witnessUnableToConnect := False
        inabilityReportedToClerkForAssistance := False } := by
  simp [Regulation14Compliant]



/-! ## R.3289 regulations 15–22: ECSP directions, affidavits, challenge and tariff -/

example :
    Regulation15Compliant
      { directionCorrespondsSubstantiallyWithForm16 := True
        directionServedOnProviderByHandOrElectronically := True
        directionAndReturnCapturedOnICMS := True
        tariffOrderMade := False
        tariffOrderCorrespondsSubstantiallyWithForm17 := False
        tariffOrderServedOnPersonLiableToPay := False } := by
  simp [Regulation15Compliant]

example :
    Regulation15Compliant
      { directionCorrespondsSubstantiallyWithForm16 := True
        directionServedOnProviderByHandOrElectronically := True
        directionAndReturnCapturedOnICMS := True
        tariffOrderMade := True
        tariffOrderCorrespondsSubstantiallyWithForm17 := True
        tariffOrderServedOnPersonLiableToPay := True } := by
  simp [Regulation15Compliant]

example :
    Regulation16Compliant
      { affidavitCorrespondsSubstantiallyWithForm18 := True
        affidavitSentToClerkByHandOrElectronically := True
        clerkUploadsAndCapturesAffidavitOnICMS := True
        clerkSubmitsAffidavitToCourt := True } := by
  simp [Regulation16Compliant]

example :
    Regulation17Compliant
      { affidavitCorrespondsSubstantiallyWithForm19 := True
        applicationFiledWithClerkByHandOrElectronically := True
        clerkCapturesApplicationOnICMS := True
        clerkSubmitsApplicationToCourt := True } := by
  simp [Regulation17Compliant]

example :
    Regulation18Compliant
      { requestCorrespondsSubstantiallyWithForm20 := True
        requestServedOnProviderByHandOrElectronically := True
        requestAndReturnCapturedOnICMSAndRepository := True
        providerAffidavitCorrespondsSubstantiallyWithForm21 := True
        providerAffidavitSubmittedToClerkByHandOrElectronically := True
        clerkCapturesAdditionalEvidenceOnICMS := True
        clerkSubmitsAdditionalEvidenceToCourt := True } := by
  simp [Regulation18Compliant]

example :
    Regulation19Compliant
      { outcomeCorrespondsSubstantiallyWithForm22 := True
        outcomeServedOnProviderByHandOrElectronically := True
        outcomeAndReturnCapturedOnICMSAndRepository := True } := by
  simp [Regulation19Compliant]

example :
    Regulation20Compliant
      { removalOrderCorrespondsSubstantiallyWithForm23 := True
        clerkServesProviderElectronically := True
        serviceImmediate := True
        serviceNoLaterThanOneHourAfterOrder := True
        providerChallengeMade := False
        providerChallengeAffidavitCorrespondsWithForm24 := False
        providerChallengeWithin14DaysAfterService := False
        providerChallengeServedOnClerkByHandOrElectronically := False
        courtRequestsAdditionalEvidence := False
        additionalEvidenceRequestCorrespondsWithForm25 := False
        additionalEvidenceRequestServedOnProviderByHandOrElectronically := False
        providerAdditionalEvidenceAffidavitCorrespondsWithForm26 := False
        providerAdditionalEvidenceSubmittedByHandOrElectronically := False
        goodCauseAssessment := {
          basis := {
            evidenceSourceIdentified := False
            factsAvailableAtDecision := False
            relevantFactorsConsidered := False
            reasonsRecorded := False }
          decisionMaker := .court
          goodCauseFound := False }
        variationOrSetAsideOrderCorrespondsWithForm27 := False
        clerkServesVariationOrSetAsideOrderOnProvider := False } := by
  simp [Regulation20Compliant, GoodCauseAssessment.CourtDetermined]


/-- Regulation 20: the court's good-cause assessment activates the
variation/set-aside order and provider-service requirements. -/
example :
    Regulation20Compliant
      { removalOrderCorrespondsSubstantiallyWithForm23 := True
        clerkServesProviderElectronically := True
        serviceImmediate := True
        serviceNoLaterThanOneHourAfterOrder := True
        providerChallengeMade := False
        providerChallengeAffidavitCorrespondsWithForm24 := False
        providerChallengeWithin14DaysAfterService := False
        providerChallengeServedOnClerkByHandOrElectronically := False
        courtRequestsAdditionalEvidence := False
        additionalEvidenceRequestCorrespondsWithForm25 := False
        additionalEvidenceRequestServedOnProviderByHandOrElectronically := False
        providerAdditionalEvidenceAffidavitCorrespondsWithForm26 := False
        providerAdditionalEvidenceSubmittedByHandOrElectronically := False
        goodCauseAssessment := {
          basis := {
            evidenceSourceIdentified := False
            factsAvailableAtDecision := False
            relevantFactorsConsidered := False
            reasonsRecorded := False }
          decisionMaker := .court
          goodCauseFound := True }
        variationOrSetAsideOrderCorrespondsWithForm27 := True
        clerkServesVariationOrSetAsideOrderOnProvider := True } := by
  simp [Regulation20Compliant, GoodCauseAssessment.CourtDetermined]

example (r : Regulation20RemovalAndChallenge)
    (h : Regulation20Compliant r)
    (hChallenge : r.providerChallengeMade) :
    r.providerChallengeWithin14DaysAfterService :=
  regulation20_challenge_has_14_day_limit r h hChallenge

example :
    Regulation21Compliant
      { providerParticularsChanged := False
        providerNotifiesCommunicationsDGInWritingOfChangedParticulars := False
        providerListAvailableOnCommunicationsDepartmentInternalWebsite := True
        communicationsDGEmailsOrHandDeliversListToJusticeDG := True } := by
  simp [Regulation21Compliant]

example :
    Regulation21Compliant
      { providerParticularsChanged := True
        providerNotifiesCommunicationsDGInWritingOfChangedParticulars := True
        providerListAvailableOnCommunicationsDepartmentInternalWebsite := True
        communicationsDGEmailsOrHandDeliversListToJusticeDG := True } := by
  simp [Regulation21Compliant]

example :
    Regulation22Compliant
      { refundOrderMade := False
        refundOrderCorrespondsSubstantiallyWithForm28 := False } := by
  simp [Regulation22Compliant]

example :
    ¬ Regulation22Compliant
      { refundOrderMade := True
        refundOrderCorrespondsSubstantiallyWithForm28 := False } := by
  simp [Regulation22Compliant]



/-! ## R.3289 regulations 23–31 and 33–37 -/

example :
    Regulation23Compliant
      { interimOrderWasIssued := True
        issuedUnderCriminalProcedureActSection60_12 := False
        finalOrderForm29CorrespondsSubstantially := True
        finalOrderForm30CorrespondsSubstantially := False
        criminalCourtRecordSubmittedToProtectionOrderClerk := False
        originalFinalOrderServedOnRespondent := True
        certifiedFinalOrderCopyServedOnComplainant := True
        originalWarrantServedOnComplainant := True } := by
  simp [Regulation23Compliant]

example :
    Regulation23Compliant
      { interimOrderWasIssued := False
        issuedUnderCriminalProcedureActSection60_12 := True
        finalOrderForm29CorrespondsSubstantially := False
        finalOrderForm30CorrespondsSubstantially := True
        criminalCourtRecordSubmittedToProtectionOrderClerk := True
        originalFinalOrderServedOnRespondent := True
        certifiedFinalOrderCopyServedOnComplainant := True
        originalWarrantServedOnComplainant := True } := by
  simp [Regulation23Compliant]

example :
    Regulation24Compliant
      { interimOrderExtendedOrDischarged := True
        orderOrDischargeCorrespondsSubstantiallyWithForm31 := True
        interimOrderExtended := True
        extendedDateNoticeCorrespondsSubstantiallyWithForm32 := True
        formsServedOnComplainantAndRespondentByHandOrElectronically := True
        clerkUnableToServeOneOrBothParties := False
        form40NonServiceReturnCompleted := False
        form41AlternativeServiceRequestCompleted := False
        clerkApproachesCourtForAlternativeService := False
        forms40And41CapturedOnICMSAndRepositoryAfterService := False } := by
  simp [Regulation24Compliant]

example :
    Regulation25Compliant
      { warrantCorrespondsSubstantiallyWithForm33 := True
        capturedOnICMSOnDayOfIssue := True
        uploadedToRepositoryWithRelevantInformation := True
        certifiedWarrantAndProtectionOrderSentToChosenPoliceStation := True } := by
  simp [Regulation25Compliant]

example :
    Regulation26Compliant
      { affidavitCorrespondsSubstantiallyWithForm34 := True
        affidavitStatesWarrantRequiredForComplainantProtection := True
        affidavitStatesExistingWarrantExecutedCancelledLostOrDestroyed := True
        affidavitSubmittedByHandOrElectronically := True
        warrantCapturedOnDayOfIssue := True
        warrantAndRelevantInformationUploadedToRepository := True
        certifiedWarrantAndProtectionOrderSentToChosenPoliceStation := True
        complainantNotifiedElectronicallyOfSubmission := True } := by
  simp [Regulation26Compliant]

example :
    Regulation27Compliant
      { affidavitCorrespondsSubstantiallyWithForm35 := True
        identifiesContravenedProhibitionConditionObligationOrOrder := True
        statesMannerOrExtentOfContravention := True
        affidavitHandedToPoliceWithOrderAndOriginalWarrant := True
        orderAndWarrantAreElectronic := True
        electronicCopiesNeedNotBeCertified := True } := by
  simp [Regulation27Compliant]

example :
    Regulation28Compliant
      { noticeCorrespondsSubstantiallyWithForm36 := True
        noticeCapturedOnICMS := True
        sapsMemberFilesCopyInDocketForProsecutorByHearingDate := True
        sapsMemberSendsCopyToProtectionOrderClerk := True
        respondentFailsToAppearOrRemain := False
        failureConstitutesOffence := False
        courtSatisfiedDuplicateNoticeProvesFailure := False
        courtIssuesWarrantForArrest := False } := by
  simp [Regulation28Compliant]

example :
    Regulation28Compliant
      { noticeCorrespondsSubstantiallyWithForm36 := True
        noticeCapturedOnICMS := True
        sapsMemberFilesCopyInDocketForProsecutorByHearingDate := True
        sapsMemberSendsCopyToProtectionOrderClerk := True
        respondentFailsToAppearOrRemain := True
        failureConstitutesOffence := True
        courtSatisfiedDuplicateNoticeProvesFailure := True
        courtIssuesWarrantForArrest := True } := by
  simp [Regulation28Compliant]

example :
    Regulation29Compliant
      { form37CorrespondsSubstantially := True
        stationCommanderAreaMatchesRespondentResidenceStudyBusinessOrEmployment := True
        nationalCommissionerNotified := True
        notificationWithin24HoursOfIssue := True
        servedInRegulation32Manner := True
        formAndReturnCapturedOnICMS := True } := by
  simp [Regulation29Compliant]

example :
    Regulation30Compliant
      { applicationCorrespondsSubstantiallyWithForm38 := True
        submittedToClerkByHandOrElectronically := True } := by
  simp [Regulation30Compliant]

example :
    Regulation31Compliant
      { noticeCorrespondsSubstantiallyWithForm39 := True
        clerkForwardsToComplainantByHandOrElectronically := True
        clerkForwardsToRespondentByHandOrElectronically := True } := by
  simp [Regulation31Compliant]

example :
    Regulation33Compliant
      { registerMaintainedByClerk := True
        allAppealAndReviewNoticesRecorded := True
        allOutcomesRecorded := True
        allRelatedCourtOrdersRecorded := True
        noticesAndOutcomesCapturedOnICMS := True
        noticesAndOutcomesUploadedToRepository := True } := by
  simp [Regulation33Compliant]

example :
    Regulation34Compliant
      { courtConsidersProofItRequires := False
        partyLacksMeansAtTimeServiceRequired := False
        financialAssistanceOrderMade := False
        courtOrdersStateToPayServiceCosts := False
        witnessAssistanceGovernedByMagistratesCourtsAct := True } := by
  simp [Regulation34Compliant]

example :
    Regulation34Compliant
      { courtConsidersProofItRequires := True
        partyLacksMeansAtTimeServiceRequired := True
        financialAssistanceOrderMade := True
        courtOrdersStateToPayServiceCosts := True
        witnessAssistanceGovernedByMagistratesCourtsAct := True } := by
  simp [Regulation34Compliant]

example :
    Regulation35Compliant
      { complainantCovered := True
        respondentCovered := True
        personWithDisabilityCovered := True
        olderPersonCovered := True
        childCovered := True
        legalAidRegulations2017ApplyInsofarRelevant := True } := by
  simp [Regulation35Compliant]

example :
    Regulation36Compliant
      { priorRegulationsR1311Repealed := True
        priorActCouldHaveBeenDoneUnderCorrespondingNewProvision := True
        priorActTreatedAsDoneUnderNewProvision := True } := by
  simp [Regulation36Compliant]

example : Regulation37CommencementDate = "2023-04-14" := rfl



/-! ## R.3289 regulation 32: service, returns, electronic proof and substituted service -/

example :
    Regulation32AuthorityCompliant
      { serviceMode := .inPerson
        specialHandServiceDocument := True
        actor := .sheriff
        otherwiseSpecifiedByActOrRegulations := False
        clerkServesByCertifiedCopyOrElectronicService := False
        certifiedCopyHandedToPersonServed := True
        documentForwardedRatherThanServed := False
        forwardedElectronicallyOrCertifiedCopyByHand := False
        resistanceEncounteredOrReasonablyAnticipated := True
        serverIsNotSapsMember := True
        policeAssistanceRequested := True
        partyRequiringServiceBearsServiceCosts := True } := by
  simp [Regulation32AuthorityCompliant, IsRegulation32HandServiceActor]

example :
    Regulation32AuthorityCompliant
      { serviceMode := .electronic
        specialHandServiceDocument := False
        actor := .clerkOfCourt
        otherwiseSpecifiedByActOrRegulations := False
        clerkServesByCertifiedCopyOrElectronicService := True
        certifiedCopyHandedToPersonServed := False
        documentForwardedRatherThanServed := True
        forwardedElectronicallyOrCertifiedCopyByHand := True
        resistanceEncounteredOrReasonablyAnticipated := False
        serverIsNotSapsMember := False
        policeAssistanceRequested := False
        partyRequiringServiceBearsServiceCosts := True } := by
  simp [Regulation32AuthorityCompliant, IsRegulation32HandServiceActor]

example :
    Regulation32ReturnCompliant
      { serviceOccurred := True
        returnOfServiceFiledByHandOrElectronically := True
        serviceDateAndTimeRecorded := True
        emailPhysicalAddressOrSocialMediaDestinationRecorded := True
        serviceWasByHand := True
        fullNamesAndAgeOfPersonServedRecorded := True
        personServedWasNotIntendedRecipient := True
        relationshipToIntendedRecipientRecorded := True
        nonServiceOccurred := False
        returnOfNonServiceStatesReason := False
        returnOfNonServiceStatesAttemptsMade := False
        returnFiledAsSoonAsPossible := True
        returnFiledWithin24HoursOfServiceOrAttempt := True } := by
  simp [Regulation32ReturnCompliant]

example :
    Regulation32ReturnCompliant
      { serviceOccurred := False
        returnOfServiceFiledByHandOrElectronically := True
        serviceDateAndTimeRecorded := False
        emailPhysicalAddressOrSocialMediaDestinationRecorded := False
        serviceWasByHand := False
        fullNamesAndAgeOfPersonServedRecorded := False
        personServedWasNotIntendedRecipient := False
        relationshipToIntendedRecipientRecorded := False
        nonServiceOccurred := True
        returnOfNonServiceStatesReason := True
        returnOfNonServiceStatesAttemptsMade := True
        returnFiledAsSoonAsPossible := True
        returnFiledWithin24HoursOfServiceOrAttempt := True } := by
  simp [Regulation32ReturnCompliant]

example :
    Regulation32ElectronicCompliant
      { electronicTransmissionUsed := True
        transmissionPermittedSubjectToSection13_1b := True
        faxOrOtherElectronicMediumUsed := True
        transmittedDocumentHasSameForceAsOriginal := True
        deliveryReportScreenshotOrFaxReportObtained := True
        returnOfServiceCompleted := True
        proofOfDeliveryAttachedToReturn := True
        electronicFilingUsed := True
        proofOfFilingKept := True
        deliveryReportAndReturnKeptAsProof := True
        documentServedElectronically := True
        electronicDocumentRegardedAsOriginalWithoutCertification := True } := by
  simp [Regulation32ElectronicCompliant]

example :
    Regulation32NonServiceCompliant
      { handServiceRequired := True
        respondentCannotBeLocatedOrMovedToOtherServiceArea := True
        returnOfNonServiceStatesCannotLocateOrMoved := True
        clerkContactsPersonRequiringServiceForNewDetails := True
        newDetailsObtained := True
        clerkAmendsAddressOrDetails := True
        clerkSignsNextToAmendment := True
        clerkSendsDocumentToCorrectPoliceOrSheriffArea := True
        personCannotBeServedByAnyPermittedMeans := False
        clerkImmediatelyNotifiesPersonRequiringServiceForSubstitutedService := False
        alternativeServiceRequested := True
        requestCorrespondsSubstantiallyWithForm41 := True
        proposedServiceLikelihoodAssessment := {
          basis := {
            evidenceSourceIdentified := True
            factsAvailableAtDecision := True
            relevantFactorsConsidered := True
            reasonsRecorded := True }
          decisionMaker := .serviceRequester
          harmOrEventLikely := True }
        courtAuthorisesAlternativeService := True
        courtOrderCorrespondsSubstantiallyWithForm42 := True } := by
  simp [Regulation32NonServiceCompliant,
    LikelihoodAssessment.ServiceRequesterDetermined]


/-- Regulation 32(15) requires the person seeking alternative service to
state their own belief that the proposed method will successfully effect service. -/
example :
    ¬ Regulation32NonServiceCompliant
      { handServiceRequired := False
        respondentCannotBeLocatedOrMovedToOtherServiceArea := False
        returnOfNonServiceStatesCannotLocateOrMoved := False
        clerkContactsPersonRequiringServiceForNewDetails := False
        newDetailsObtained := False
        clerkAmendsAddressOrDetails := False
        clerkSignsNextToAmendment := False
        clerkSendsDocumentToCorrectPoliceOrSheriffArea := False
        personCannotBeServedByAnyPermittedMeans := False
        clerkImmediatelyNotifiesPersonRequiringServiceForSubstitutedService := False
        alternativeServiceRequested := True
        requestCorrespondsSubstantiallyWithForm41 := True
        proposedServiceLikelihoodAssessment := {
          basis := {
            evidenceSourceIdentified := True
            factsAvailableAtDecision := True
            relevantFactorsConsidered := True
            reasonsRecorded := True }
          decisionMaker := .court
          harmOrEventLikely := True }
        courtAuthorisesAlternativeService := False
        courtOrderCorrespondsSubstantiallyWithForm42 := False } := by
  simp [Regulation32NonServiceCompliant,
    LikelihoodAssessment.ServiceRequesterDetermined]

/-- The service requester's conclusion alone must still be positive; actor identity
cannot substitute for the statutory likelihood assertion. -/
example :
    ¬ Regulation32NonServiceCompliant
      { handServiceRequired := False
        respondentCannotBeLocatedOrMovedToOtherServiceArea := False
        returnOfNonServiceStatesCannotLocateOrMoved := False
        clerkContactsPersonRequiringServiceForNewDetails := False
        newDetailsObtained := False
        clerkAmendsAddressOrDetails := False
        clerkSignsNextToAmendment := False
        clerkSendsDocumentToCorrectPoliceOrSheriffArea := False
        personCannotBeServedByAnyPermittedMeans := False
        clerkImmediatelyNotifiesPersonRequiringServiceForSubstitutedService := False
        alternativeServiceRequested := True
        requestCorrespondsSubstantiallyWithForm41 := True
        proposedServiceLikelihoodAssessment := {
          basis := {
            evidenceSourceIdentified := False
            factsAvailableAtDecision := False
            relevantFactorsConsidered := False
            reasonsRecorded := False }
          decisionMaker := .serviceRequester
          harmOrEventLikely := False }
        courtAuthorisesAlternativeService := False
        courtOrderCorrespondsSubstantiallyWithForm42 := False } := by
  simp [Regulation32NonServiceCompliant,
    LikelihoodAssessment.ServiceRequesterDetermined]

example :
    Regulation32AmendedDocumentCompliant
      { amendedDocumentExists := True
        amendedDocumentListedInRegulation9 := True
        listedDocumentCapturedInIntegratedRepository := True
        amendedDocumentCaptured := True
        icmsInformationUpdated := True
        repositoryInformationUpdated := True } := by
  simp [Regulation32AmendedDocumentCompliant]



/-! ## Form field inventories: Forms 5, 7–10 and 12–15 -/


/-! ## Section 1 related-person definition: family, household and close relationship -/

example (e : RelatedPersonDefinitionEvidence)
    (hFamily : e.familyMemberOfComplainant) :
    IsRelatedPersonByStatutoryDefinition e :=
  related_person_family_route_suffices e hFamily

example (e : RelatedPersonDefinitionEvidence)
    (hHousehold : e.memberOfComplainantHousehold) :
    IsRelatedPersonByStatutoryDefinition e :=
  related_person_household_route_suffices e hHousehold

example :
    IsRelatedPersonByStatutoryDefinition
      { complainant := 1
        person := 2
        familyMemberOfComplainant := False
        memberOfComplainantHousehold := False
        closeRelationshipAssessment := some
          { evidence :=
              { trustEvidence := False
                dependenceOrCommitmentEvidence := False
                durationEvidence := False
                contactFrequencyEvidence := False
                intimacyEvidence := False }
            trustCriterionConsidered := True
            dependenceAndCommitmentCriterionConsidered := True
            durationCriterionConsidered := True
            contactFrequencyCriterionConsidered := True
            intimacyCriterionConsidered := True
            courtDeterminesRelationshipClose := True } } := by
  simp [IsRelatedPersonByStatutoryDefinition,
    CloseRelationshipJudicialAssessment.Valid]

example :
    ¬ IsRelatedPersonByStatutoryDefinition
      { complainant := 1
        person := 2
        familyMemberOfComplainant := False
        memberOfComplainantHousehold := False
        closeRelationshipAssessment := none } := by
  simp [IsRelatedPersonByStatutoryDefinition]

example :
    ¬ IsRelatedPersonByStatutoryDefinition
      { complainant := 1
        person := 2
        familyMemberOfComplainant := False
        memberOfComplainantHousehold := False
        closeRelationshipAssessment := some
          { evidence :=
              { trustEvidence := False
                dependenceOrCommitmentEvidence := False
                durationEvidence := False
                contactFrequencyEvidence := False
                intimacyEvidence := False }
            trustCriterionConsidered := False
            dependenceAndCommitmentCriterionConsidered := True
            durationCriterionConsidered := True
            contactFrequencyCriterionConsidered := True
            intimacyCriterionConsidered := True
            courtDeterminesRelationshipClose := True } } := by
  simp [IsRelatedPersonByStatutoryDefinition,
    CloseRelationshipJudicialAssessment.Valid]

example (e : RelatedPersonDefinitionEvidence)
    (h : IsRelatedPersonByStatutoryDefinition e)
    (notFamily : ¬ e.familyMemberOfComplainant)
    (notHousehold : ¬ e.memberOfComplainantHousehold) :
    ∃ a, e.closeRelationshipAssessment = some a ∧ a.Valid :=
  related_person_close_route_requires_court_assessment e h notFamily notHousehold

example : form5ContentInventory.length = 12 := by decide
example : form7Fields.length = 8 := by decide
example : form8Sections.length = 17 := by decide
example : form9Fields.length = 13 := by decide
example : form10Fields.length = 14 := by decide
example : form12Fields.length = 16 := by decide
example : form13Fields.length = 7 := by decide
example : form14Fields.length = 10 := by decide
example : form15Fields.length = 10 := by decide

example :
    Form8ReceiptComplete
      { applicationNumberAndDate := True
        complainantOrRepresentativeIdentity := True
        noticeGivenInChosenOfficialLanguage := True
        noticeReadByOrToRecipient := True
        understandingChecked := True
        unclearPartsExplained := True
        recipientSignatureThumbprintOrMark := True
        clerkIdentitySignatureAndStamp := True } := by
  simp [Form8ReceiptComplete]



/-! ## Form field inventories: ECSP Forms 16, 17 and 20–28 -/

example : form16Fields.length = 10 := by decide
example : form17Fields.length = 5 := by decide
example : form20Fields.length = 6 := by decide
example : form21Fields.length = 9 := by decide
example : form22Fields.length = 6 := by decide
example : form23Fields.length = 5 := by decide
example : form24Fields.length = 6 := by decide
example : form25Fields.length = 4 := by decide
example : form26Fields.length = 6 := by decide
example : form27Fields.length = 5 := by decide
example : form28Fields.length = 5 := by decide



/-! ## Form field inventories: Forms 29–42 -/

example : form29Fields.length = 7 := by decide
example : form30Fields.length = 10 := by decide
example : form31Fields.length = 5 := by decide
example : form32Fields.length = 5 := by decide
example : form33Fields.length = 6 := by decide
example : form34Fields.length = 6 := by decide
example : form35Fields.length = 7 := by decide
example : form36Fields.length = 5 := by decide
example : form37Fields.length = 6 := by decide
example : form38Fields.length = 7 := by decide
example : form39Fields.length = 5 := by decide
example : form40Fields.length = 8 := by decide
example : form41Fields.length = 7 := by decide
example : form42Fields.length = 5 := by decide



/-! ## National Instruction V04.00 additional topic 6–21 operational controls -/

example :
    NIStationCommanderOperationalControlsCompliant
      { supportDirectoryReviewedAtLeastEverySixMonths := True
        directoryCopiesAvailableInCSCAndPatrolVehicles := True
        localStationOrdersIssued := True
        radioControlRoomGivenRelevantContactDetails := True
        membersReceiveRegularDomesticViolenceTraining := True } := by
  simp [NIStationCommanderOperationalControlsCompliant]

example :
    NIAssistanceDocumentationCompliant
      { shelterNeeded := True
        suitableShelterIdentified := True
        transportNeeded := True
        transportToShelterArranged := True
        medicalTreatmentNeeded := True
        medicalFacilityContactedOrReferralMade := True
        J88Relevant := True
        J88Requested := True
        SAPS308Relevant := True
        SAPS308Completed := True
        complainantInformedOfMedicalAndShelterOptions := True } := by
  simp [NIAssistanceDocumentationCompliant]

example :
    NISafetyMonitoringReturnCompliant
      { noticeReceivedForService := True
        complainantContactedAsSoonAsPossibleAfterAssignment := True
        respondentServed := True
        respondentServedWithin24Hours := True
        unableToServeWithin24Hours := False
        complainantContactedForWhereaboutsAssistance := False
        unableDespiteComplainantAssistance := False
        complainantContactedImmediatelyAfterService := True
        serviceReturnFiledWithin12Hours := True
        nonServiceReturnFiledWithin12HoursOfInability := False
        expiryReportFiledWithin48Hours := True } := by
  simp [NISafetyMonitoringReturnCompliant]

example :
    NISafetyMonitoringReturnCompliant
      { noticeReceivedForService := True
        complainantContactedAsSoonAsPossibleAfterAssignment := True
        respondentServed := False
        respondentServedWithin24Hours := False
        unableToServeWithin24Hours := True
        complainantContactedForWhereaboutsAssistance := True
        unableDespiteComplainantAssistance := True
        complainantContactedImmediatelyAfterService := False
        serviceReturnFiledWithin12Hours := False
        nonServiceReturnFiledWithin12HoursOfInability := True
        expiryReportFiledWithin48Hours := True } := by
  simp [NISafetyMonitoringReturnCompliant]

example :
    ¬ NISafetyMonitoringReturnCompliant
      { noticeReceivedForService := True
        complainantContactedAsSoonAsPossibleAfterAssignment := True
        respondentServed := False
        respondentServedWithin24Hours := False
        unableToServeWithin24Hours := True
        complainantContactedForWhereaboutsAssistance := False
        unableDespiteComplainantAssistance := True
        complainantContactedImmediatelyAfterService := False
        serviceReturnFiledWithin12Hours := False
        nonServiceReturnFiledWithin12HoursOfInability := True
        expiryReportFiledWithin48Hours := True } := by
  simp [NISafetyMonitoringReturnCompliant]

example :
    ¬ NISafetyMonitoringReturnCompliant
      { noticeReceivedForService := True
        complainantContactedAsSoonAsPossibleAfterAssignment := True
        respondentServed := True
        respondentServedWithin24Hours := True
        unableToServeWithin24Hours := False
        complainantContactedForWhereaboutsAssistance := False
        unableDespiteComplainantAssistance := False
        complainantContactedImmediatelyAfterService := False
        serviceReturnFiledWithin12Hours := True
        nonServiceReturnFiledWithin12HoursOfInability := False
        expiryReportFiledWithin48Hours := True } := by
  simp [NISafetyMonitoringReturnCompliant]

example :
    NIIncidentRecordControlsCompliant
      { incidentOccurred := True
        SAPS508aCompleted := True
        SAPS508bRequired := True
        SAPS508bCompleted := True
        domesticViolenceRegisterUpdated := True
        docketAndProcessFileControlMaintained := True } := by
  simp [NIIncidentRecordControlsCompliant]

example :
    NIIncidentMonthlyReportingCompliant
      { monthlyIncidentReturnSubmitted := True
        stationCountsAndParticularsIncluded := True
        districtConsolidationSubmitted := True
        provincialConsolidationSubmitted := True } := by
  simp [NIIncidentMonthlyReportingCompliant]

example :
    NIProvincialImplementationCompliant
      { provincialMonitoringConducted := True
        implementationProblemsEscalated := True
        nonComplianceFound := True
        nonComplianceAddressedThroughDisciplineOrCriminalProcess := True
        stationAndMemberImplementationConfirmed := True } := by
  simp [NIProvincialImplementationCompliant]



/-! ## National Instruction topic 7(2)–(3): endeavour is not guaranteed success -/

/-- A report can satisfy the instruction where the receiver makes the required
endeavour but cannot obtain every useful fact; that does not erase the
separate dispatch and crew-briefing duties. -/
example :
    NIComplaintIntakeDispatchCompliant
      { telephoneReportByComplainantOrOtherPerson := True
        inPersonReportByOtherThanComplainantAtCSC := False
        reasonableEndeavourToObtainSufficientIncidentInformation := True
        vehicleDispatchedWithoutUnreasonableDelay := True
        appropriateRadioControlUnitOrStationUsed := True
        crewInformedOfViolenceOrThreat := True
        crewInformedOfComplainantIdentity := True
        crewInformedWhetherRespondentHasFirearm := True
        complainantReportsInPersonAtCSC := False
        paragraph9_2_a_to_dStepsTaken := False
        reportMadeToMember := False
        personTreatedProfessionally := False
        personReassuredReportTakenSeriouslyAndInvestigated := False
        personTurnedAway := False
        actionTakenUnderParagraph8 := False } := by
  simp [NIComplaintIntakeDispatchCompliant]

/-- Dispatch cannot be treated as compliant if the receiving official makes
no endeavour to obtain the information needed for the response. -/
example :
    ¬ NIComplaintIntakeDispatchCompliant
      { telephoneReportByComplainantOrOtherPerson := True
        inPersonReportByOtherThanComplainantAtCSC := False
        reasonableEndeavourToObtainSufficientIncidentInformation := False
        vehicleDispatchedWithoutUnreasonableDelay := True
        appropriateRadioControlUnitOrStationUsed := True
        crewInformedOfViolenceOrThreat := True
        crewInformedOfComplainantIdentity := True
        crewInformedWhetherRespondentHasFirearm := True
        complainantReportsInPersonAtCSC := False
        paragraph9_2_a_to_dStepsTaken := False
        reportMadeToMember := False
        personTreatedProfessionally := False
        personReassuredReportTakenSeriouslyAndInvestigated := False
        personTurnedAway := False
        actionTakenUnderParagraph8 := False } := by
  simp [NIComplaintIntakeDispatchCompliant]


/-- The Form 2 and Form 3 record-level route guarantees are constructive,
not merely a count of the route constructors. -/
example (f : NISection2AForm2ImplementationFacts) :
    f.submissionRoute ∈ NIReportingSubmissionRoutes :=
  ni_form2_route_is_permitted f

example (f : NISection2BForm3ImplementationFacts) :
    f.submissionRoute ∈ NIReportingSubmissionRoutes :=
  ni_form3_route_is_permitted f

/-- Topic 8(4)–(5)(a): every allowed hand/electronic and social-worker/
police-official route is represented as a distinct typed case. -/
example :
    NIReportingSubmissionRoutes =
      [ NIReportingSubmissionRoute.handToSocialWorker, NIReportingSubmissionRoute.handToPoliceOfficial,
        NIReportingSubmissionRoute.electronicallyToSocialWorker, NIReportingSubmissionRoute.electronicallyToPoliceOfficial ] ∧
    NIReportingSubmissionRoutes.length = 4 := by
  constructor <;> rfl

end DomesticViolenceAct
