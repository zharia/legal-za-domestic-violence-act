import DomesticViolence
import DomesticViolence.ClerkDirectives
import DomesticViolence.Schedule

namespace DomesticViolenceAct

/-- Regression: all sixteen statutory violence forms are represented. -/
example : violenceForms.length = 16 := violenceForms_count

/-- Regression: the order-term vocabulary remains enumerated and finite. -/
example : orderTerms.length = 15 := orderTerms_count

/-- Regression: inserted section 6A is mapped to the repository domain. -/
example : domainForInsertedLabel "6A" = some .integratedRepository := by decide

/-- Regression: the source's section 6A commencement caveat is preserved. -/
example : SourceSection6AStatus = .awaitingProclamation := rfl

/-- Section 6A: a purported proclamation record without its Gazette source
cannot activate commencement. -/
example :
    section6AStatusFromEvidence
      (some
        { proclamationNoticeNumber := "R.999"
          governmentGazetteNumber := "GG 99999"
          gazettePublicationDate := "1 January 2030"
          expressSection6ACommencementDate := "1 January 2030"
          officialGazetteSource := "" }) =
      .awaitingPresidentialProclamation := by
  simp [section6AStatusFromEvidence, Section6AProclamationEvidenceComplete]

/-- Section 6A: an evidence record missing its express commencement date
cannot activate commencement even if its other locators are populated. -/
example :
    section6AStatusFromEvidence
      (some
        { proclamationNoticeNumber := "R.999"
          governmentGazetteNumber := "GG 99999"
          gazettePublicationDate := "1 January 2030"
          expressSection6ACommencementDate := ""
          officialGazetteSource := "https://www.gov.za/example.pdf" }) =
      .awaitingPresidentialProclamation := by
  simp [section6AStatusFromEvidence, Section6AProclamationEvidenceComplete]

/-- Regression: order effectiveness requires both issuance and respondent service. -/
example (o : ProtectionOrder) (h : o.effective) :
    o.issued ∧ o.respondentServed := order_effect_requires_issue_and_service o h

/-- Regression: an appeal is not itself a stay of execution. -/
example (a : AppealState) (hAppeal : a.appealNoted)
    (hNoStayOrder : ¬ a.executionSuspendedBySeparateCourtOrder) :
    ¬ AppealAloneSuspendsExecution a :=
  no_automatic_appeal_stay a hAppeal hNoStayOrder

/-- Preamble recognition clauses are separately represented. -/
example : preambleRecognitions.length = 6 :=
  preamble_recognition_inventory_count

/-- Preamble constitutional and international context are not conflated. -/
example : preambleConstitutionalRegards.length = 2 ∧
    preambleInternationalRegards.length = 4 := by
  exact ⟨preamble_constitutional_regard_inventory_count,
    preamble_international_regard_inventory_count⟩

/-- Preamble statutory purposes remain three distinct interpretive aims. -/
example : preamblePurposes.length = 3 ∧
    preamblePurposes.eraseDups.length = 3 := by
  exact ⟨preamble_purpose_inventory_count, preamble_purposes_are_distinct⟩

/-- Whole-Act inventory: every principal and inserted component plus Schedule. -/
example : allActComponents.length = 35 := all_act_components_count

/-- Every component has a subsection register, including unnumbered provisions. -/
example : subsectionCoverage.length = 35 := by decide

/-- The statutory rule catalogue is substantive, not an empty section index. -/
example : wholeActRules.length > 80 := whole_act_rule_catalogue_nonempty

/-- Section 21(1): the five and only five specified predecessor-Act
provisions are enumerated for repeal. -/
example : section21RepealedProvisions.length = 5 :=
  section21_repeal_inventory_is_exactly_five

/-- Section 21(2): the savings model retains all three distinct classes. -/
example : section21SavedMatterClasses.length = 3 := by decide

/-- Section 21(2): an application is deemed under the DVA only when it
originated under the predecessor Act and remained pending at commencement. -/
example (f : Section21TransitionSavingsFacts) (h : Section21TransitionSavingsRule f)
    (hClass : f.matter = .application)
    (hOrigin : f.madeInstitutedOrGrantedUnderPreventionFamilyViolenceAct)
    (hPending : f.pendingAtCommencementOfDomesticViolenceAct) :
    f.matter = .application ∧
      f.deemedMadeInstitutedOrGrantedUnderDomesticViolenceAct :=
  ⟨hClass, section21_savings_requires_predecessor_origin_and_pending_at_commencement
    f h hOrigin hPending⟩

/-- Section 21 savings does not deem unrelated predecessor matters. -/
example (f : Section21TransitionSavingsFacts)
    (h : ¬ f.madeInstitutedOrGrantedUnderPreventionFamilyViolenceAct) :
    Section21TransitionSavingsRule f :=
  section21_savings_does_not_deem_unrelated_matter f h

/-- Section 21 savings excludes predecessor-Act matters that were not
pending when the DVA commenced. -/
example (f : Section21TransitionSavingsFacts)
    (h : ¬ f.pendingAtCommencementOfDomesticViolenceAct) :
    Section21TransitionSavingsRule f :=
  section21_savings_does_not_deem_matter_not_pending_at_commencement f h

/-- Section 21(2): instituted proceedings are preserved only with both
predecessor-Act origin and pending status at commencement. -/
example (f : Section21TransitionSavingsFacts)
    (hClass : f.matter = .institutedProceedings)
    (hOrigin : f.madeInstitutedOrGrantedUnderPreventionFamilyViolenceAct)
    (hPending : f.pendingAtCommencementOfDomesticViolenceAct)
    (h : Section21TransitionSavingsRule f) :
    f.matter = .institutedProceedings ∧
      f.deemedMadeInstitutedOrGrantedUnderDomesticViolenceAct :=
  ⟨hClass, section21_savings_requires_predecessor_origin_and_pending_at_commencement
    f h hOrigin hPending⟩

/-- Section 21(2): a predecessor-Act interdict is separately preserved,
subject to the same commencement-pending condition. -/
example (f : Section21TransitionSavingsFacts)
    (hClass : f.matter = .grantedInterdict)
    (hOrigin : f.madeInstitutedOrGrantedUnderPreventionFamilyViolenceAct)
    (hPending : f.pendingAtCommencementOfDomesticViolenceAct)
    (h : Section21TransitionSavingsRule f) :
    f.matter = .grantedInterdict ∧
      f.deemedMadeInstitutedOrGrantedUnderDomesticViolenceAct :=
  ⟨hClass, section21_savings_requires_predecessor_origin_and_pending_at_commencement
    f h hOrigin hPending⟩

example : section21SavedMatterClasses.eraseDups.length = 3 :=
  section21_saved_matter_classes_are_distinct

example : section21RepealedProvisions.eraseDups.length = 5 :=
  section21_repealed_provisions_are_distinct

example : section22ShortTitle = "Domestic Violence Act, 1998" := rfl

/-- Section 22: commencement requires presidential proclamation,
publication in the Gazette and an identified commencement date. -/
example (f : Section22CommencementFacts)
    (h : Section22CommencementAuthorised f) :
    f.dateFixedByPresidentByProclamation ∧
      f.proclamationPublishedInGazette ∧
      f.commencementDateIdentified :=
  ⟨h.1,h.2.1,h.2.2⟩

/-- Section 22: Gazette publication without a presidential proclamation
cannot satisfy the complete commencement gateway. -/
example (f : Section22CommencementFacts)
    (h : ¬ f.dateFixedByPresidentByProclamation) :
    ¬ Section22CommencementAuthorised f :=
  section22_no_proclamation_no_authorised_commencement f h

/-- Section 22: a proclamation not published in the Gazette cannot
satisfy the commencement gateway. -/
example (f : Section22CommencementFacts)
    (hNoGazette : ¬ f.proclamationPublishedInGazette) :
    ¬ Section22CommencementAuthorised f := by
  intro h
  exact hNoGazette h.2.1

/-- Section 22: an unidentified commencement date cannot satisfy the
commencement gateway. -/
example (f : Section22CommencementFacts)
    (hNoDate : ¬ f.commencementDateIdentified) :
    ¬ Section22CommencementAuthorised f := by
  intro h
  exact hNoDate h.2.2

/-- Four enactments are affected through five separately identified
Schedule amendment provisions. -/
example : scheduleAmendments.length = 4 := schedule_amendments_count

example : allScheduleAmendmentTargets.length = 5 :=
  schedule_amendment_target_inventory_count

example : allScheduleAmendmentTargets.eraseDups.length = 5 :=
  schedule_amendment_targets_are_distinct

/-- The source's external-law dependencies are enumerated. -/
example : externalStatuteDependencies.length > 20 := by decide

/-- Whole-Act evidence-entry compliance reuses the operative section 3A
gateway and procedure, including the conditional force rule. -/
example (e : EvidenceEntryAssessment) (h : EvidenceEntryCompliant e) :
    e.sapsMember ∧ e.reportReceived ∧
    e.allegedOffenceContainsPhysicalViolenceElement ∧
    e.domesticViolenceIncident ∧
    e.personWhoMayFurnishInformationInPrivateResidence ∧
    e.reasonableSuspicionAssessment.Determined ∧
    e.reasonableSuspicionAssessment.decisionMaker = .sapsMember ∧
    e.warrantlessEntry ∧ e.purposeIsInterrogationAndStatement ∧
    e.audibleDemandForAdmission ∧ e.purposeOfEntryNotified := by
  rcases h with ⟨hEntry, hProcedure⟩
  rcases hEntry with
    ⟨member, report, offence, incident, personInResidence,
      suspicion, actor, warrantless, purpose⟩
  exact ⟨member, report, offence, incident, personInResidence,
    suspicion, actor, warrantless, purpose, hProcedure.1, hProcedure.2.1⟩

/-- A compliant entry without force does not require an artificial
necessity finding or an occupier-refusal/resistance event. -/
example :
    EvidenceEntryCompliant
      { sapsMember := True
        reportReceived := True
        allegedOffenceContainsPhysicalViolenceElement := True
        domesticViolenceIncident := True
        personWhoMayFurnishInformationInPrivateResidence := True
        reasonableSuspicionAssessment := {
          basis := {
            evidenceSourceIdentified := False
            factsAvailableAtDecision := False
            relevantFactorsConsidered := False
            reasonsRecorded := False }
          decisionMaker := .sapsMember
          reasonableSuspicionFound := True }
        warrantlessEntry := True
        purposeIsInterrogationAndStatement := True
        audibleDemandForAdmission := True
        purposeOfEntryNotified := True
        occupierRefusedAdmission := False
        resistanceAgainstEntry := False
        forceUsed := False
        forceNecessityAssessment := {
          basis := {
            evidenceSourceIdentified := False
            factsAvailableAtDecision := False
            relevantFactorsConsidered := False
            reasonsRecorded := False }
          decisionMaker := .applicant
          necessityDetermined := False } } := by
  simp [EvidenceEntryCompliant, Section3AMayEnter,
    Section3AEntryProcedureCompliant, ReasonableSuspicionAssessment.Determined]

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
        initialRecipient := .socialWorker
        submissionRecipient := .socialWorker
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
        initialRecipient := .southAfricanPoliceService
        submissionRecipient := .sapsMember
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
        initialRecipient := .socialWorker
        submissionRecipient := .socialWorker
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
        peaceOfficerIdentity := 1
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
        peaceOfficerIdentity := 1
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
    f.personWhoMayFurnishInformationInPrivateResidence ∧
    f.reasonableSuspicionAssessment.Determined ∧
    f.reasonableSuspicionAssessment.decisionMaker = .sapsMember :=
  ⟨h.2.1,h.2.2.1,h.2.2.2.2.1,h.2.2.2.2.2.1,h.2.2.2.2.2.2.1⟩

/-- Regression: the section 3A entry gateway cannot be satisfied
without the person-who-may-furnish-information being in a private residence. -/
example (f : Section3AEntryFacts)
    (notInResidence : ¬ f.personWhoMayFurnishInformationInPrivateResidence) :
    ¬ Section3AMayEnter f := by
  intro entered
  exact notInResidence
    (section3a_entry_requires_information_holder_in_private_residence f entered)

/-- Section 3A requires an audible demand and notice of purpose. -/
example (f : Section3AEntryFacts) (h : Section3AEntryProcedureCompliant f) :
    f.audibleDemandForAdmission ∧ f.purposeOfEntryNotified := ⟨h.1,h.2.1⟩

/-- Any force used under section 3A requires refusal of admission,
resistance against entry, and a member-determined necessity assessment. -/
example (f : Section3AEntryFacts) (h : Section3AEntryProcedureCompliant f)
    (used : f.forceUsed) :
    f.occupierRefusedAdmission ∧ f.resistanceAgainstEntry ∧
      f.forceNecessityAssessment.Determined ∧
      f.forceNecessityAssessment.decisionMaker = .sapsMember :=
  section3a_force_requires_refusal_and_resistance f h used

/-- Regression: force cannot be treated as section 3A-compliant where
admission was not refused. -/
example (f : Section3AEntryFacts) (h : Section3AEntryProcedureCompliant f)
    (used : f.forceUsed) (notRefused : ¬ f.occupierRefusedAdmission) : False :=
  notRefused (section3a_force_requires_refusal_and_resistance f h used).1

/-- Regression: force cannot be treated as section 3A-compliant where
there is no resistance against entry. -/
example (f : Section3AEntryFacts) (h : Section3AEntryProcedureCompliant f)
    (used : f.forceUsed) (noResistance : ¬ f.resistanceAgainstEntry) : False :=
  noResistance (section3a_force_requires_refusal_and_resistance f h used).2.1

/-- Once the refusal and resistance gateways are satisfied, force remains
subject to a necessity assessment by the SAPS member. -/
example (f : Section3AEntryFacts) (h : Section3AEntryProcedureCompliant f)
    (used : f.forceUsed) :
    f.forceNecessityAssessment.Determined ∧
      f.forceNecessityAssessment.decisionMaker = .sapsMember :=
  section3a_force_is_limited_by_necessity f h used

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
        assessmentMade := True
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

/-- Section 18B(3)'s required disciplinary subject explicitly concerns
functionaries who fail to comply with the Act or the directives. -/
example :
    .functionaryNonComplianceDisciplinarySteps ∈ section18BRequiredSubjects :=
  section18b_requires_functionary_noncompliance_subject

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


/-- Section 18(1): a DPP's own authorisation is linked to the
identity of the prosecutor taking the protected action. -/
def section18TestDPPAuthorisationIdentity : Section18AuthorisationIdentityLink :=
  { authorisation := {
      office := .directorOfPublicProsecutions
      generalOrSpecificCaseAuthority := True
      writtenDesignationByDPP := False }
    prosecutorIdentity := 181
    dppIdentity := 181
    designatedSeniorIdentity := 182
    designationDPPIdentity := 181
    designationSeniorIdentity := 182 }

example : Section18AuthorisationIdentityLinkedValid
    section18TestDPPAuthorisationIdentity := by
  simp [Section18AuthorisationIdentityLinkedValid,
    Section18Authorisation.Valid, section18TestDPPAuthorisationIdentity]

/-- Section 18(1): a designated senior member must be the same person
who takes the prosecutorial action, and the designation must be by the
same DPP whose authority is relied upon. -/
def section18TestSeniorAuthorisationIdentity : Section18AuthorisationIdentityLink :=
  { authorisation := {
      office := .seniorMemberDesignatedInWritingByDPP
      generalOrSpecificCaseAuthority := True
      writtenDesignationByDPP := True }
    prosecutorIdentity := 183
    dppIdentity := 181
    designatedSeniorIdentity := 183
    designationDPPIdentity := 181
    designationSeniorIdentity := 183 }

example : Section18AuthorisationIdentityLinkedValid
    section18TestSeniorAuthorisationIdentity := by
  simp [Section18AuthorisationIdentityLinkedValid,
    Section18Authorisation.Valid, section18TestSeniorAuthorisationIdentity]

def section18TestWrongDesignatedSenior : Section18AuthorisationIdentityLink :=
  { section18TestSeniorAuthorisationIdentity with designationSeniorIdentity := 184 }

example : ¬ Section18AuthorisationIdentityLinkedValid
    section18TestWrongDesignatedSenior := by
  simp [Section18AuthorisationIdentityLinkedValid,
    Section18Authorisation.Valid, section18TestWrongDesignatedSenior,
    section18TestSeniorAuthorisationIdentity]

def section18TestWrongDesignatingDPP : Section18AuthorisationIdentityLink :=
  { section18TestSeniorAuthorisationIdentity with designationDPPIdentity := 185 }

example : ¬ Section18AuthorisationIdentityLinkedValid
    section18TestWrongDesignatingDPP := by
  simp [Section18AuthorisationIdentityLinkedValid,
    Section18Authorisation.Valid, section18TestWrongDesignatingDPP,
    section18TestSeniorAuthorisationIdentity]

/-- The section 17(1)(a) limb is independently protected without importing
the aggravating alternatives that qualify the other-offence limb. -/
def section18TestAggravatingNone : Section18AggravatingFacts :=
  ⟨False, none, False, none, False, none, none⟩

def section18TestS17Offence : Section18ProtectedProsecution :=
  ⟨.contraventionOfSection17_1_a, 100, False, section18TestAggravatingNone⟩

example : section18TestS17Offence.Qualifies := by
  simp [Section18ProtectedProsecution.Qualifies, section18TestS17Offence]

/-- An unrelated offence without a domestic-relationship nexus is not
brought within section 18(1) merely by an aggravating fact. -/
def section18TestUnrelatedOffence : Section18ProtectedProsecution :=
  ⟨.otherOffenceAgainstPersonInDomesticRelationship, 100, False,
    ⟨True, none, False, none, False, none, none⟩⟩

example : ¬ section18TestUnrelatedOffence.Qualifies := by
  simp [Section18ProtectedProsecution.Qualifies,
    section18TestUnrelatedOffence]

/-- An offence against a person in a domestic relationship qualifies where
the complainant or related person is threatened with a weapon. -/
def section18TestWeaponThreat : Section18ProtectedProsecution :=
  ⟨.otherOffenceAgainstPersonInDomesticRelationship, 100, True,
    ⟨False, none, False, none, True, none, some {
      weaponClass := .airgun
      qualifiesUnderFirearmsControlActSection1 := True
      residualObjectLikelyToInflictGrievousBodilyHarmOrDangerousWoundIfUsedToCommitAssault := False }⟩⟩

example : section18TestWeaponThreat.Qualifies := by
  simp [Section18ProtectedProsecution.Qualifies,
    Section18ProtectedProsecution.RelatedPersonTargetsQualified,
    Section18AggravatingFacts.WeaponThreatDefinitionLinked,
    Section18AggravatingFacts.WeaponThreatEvidenceQualified,
    Section18AggravatingFacts.HasAggravatingFeature,
    IsDvaWeapon, section18TestWeaponThreat]

/-- Section 18(1)'s related-person injury branch requires the target to meet
the section 1 definition relative to the same complainant. -/
def section18TestRelatedPersonTarget : Section18ProtectedProsecution :=
  { offenceClass := .otherOffenceAgainstPersonInDomesticRelationship
    complainantIdentity := 100
    offenceAgainstPersonInDomesticRelationship := True
    aggravating := {
      grievousBodilyHarmInflictedOnComplainant := False
      grievousBodilyHarmInflictedOnRelatedPerson := some {
        complainant := 100
        person := 200
        familyMemberOfComplainant := True
        memberOfComplainantHousehold := False
        closeRelationshipAssessment := none }
      dangerousWoundInflictedOnComplainant := False
      dangerousWoundInflictedOnRelatedPerson := none
      complainantThreatenedWithWeapon := False
      relatedPersonThreatenedWithWeapon := none
      weaponThreatEvidence := none } }

/-- A family-member target qualifies as a related person relative to the
same complainant, without imposing a shared-residence condition. -/
example : section18TestRelatedPersonTarget.Qualifies := by
  simp [Section18ProtectedProsecution.Qualifies,
    Section18ProtectedProsecution.RelatedPersonTargetsQualified,
    Section18AggravatingFacts.WeaponThreatDefinitionLinked,
    Section18AggravatingFacts.WeaponThreatEvidenceQualified,
    Section18AggravatingFacts.HasAggravatingFeature,
    IsRelatedPersonByStatutoryDefinition,
    section18TestRelatedPersonTarget]

/-- The dangerous-wound route applies the same section 1 related-person
qualification as the grievous-bodily-harm route. -/
example :
    ({ section18TestRelatedPersonTarget with
        aggravating := {
          section18TestRelatedPersonTarget.aggravating with
          grievousBodilyHarmInflictedOnRelatedPerson := none
          dangerousWoundInflictedOnRelatedPerson := some {
            complainant := 100
            person := 200
            familyMemberOfComplainant := True
            memberOfComplainantHousehold := False
            closeRelationshipAssessment := none } } }).Qualifies := by
  simp [Section18ProtectedProsecution.Qualifies,
    Section18ProtectedProsecution.RelatedPersonTargetsQualified,
    Section18AggravatingFacts.WeaponThreatDefinitionLinked,
    Section18AggravatingFacts.WeaponThreatEvidenceQualified,
    Section18AggravatingFacts.HasAggravatingFeature,
    IsRelatedPersonByStatutoryDefinition,
    section18TestRelatedPersonTarget]

/-- The related-person weapon-threat route is subject to both the section 1
related-person definition and the separate section 1 weapon definition. -/
example :
    ({ section18TestRelatedPersonTarget with
        aggravating := {
          section18TestRelatedPersonTarget.aggravating with
          grievousBodilyHarmInflictedOnRelatedPerson := none
          relatedPersonThreatenedWithWeapon := some {
            complainant := 100
            person := 200
            familyMemberOfComplainant := True
            memberOfComplainantHousehold := False
            closeRelationshipAssessment := none }
          weaponThreatEvidence := some {
            weaponClass := .airgun
            qualifiesUnderFirearmsControlActSection1 := True
            residualObjectLikelyToInflictGrievousBodilyHarmOrDangerousWoundIfUsedToCommitAssault := False } } }).Qualifies := by
  simp [Section18ProtectedProsecution.Qualifies,
    Section18ProtectedProsecution.RelatedPersonTargetsQualified,
    Section18AggravatingFacts.WeaponThreatDefinitionLinked,
    Section18AggravatingFacts.WeaponThreatEvidenceQualified,
    Section18AggravatingFacts.HasAggravatingFeature,
    IsRelatedPersonByStatutoryDefinition,
    IsDvaWeapon,
    section18TestRelatedPersonTarget]

/-- A person who satisfies none of the section 1 related-person routes
cannot activate the section 18(1) aggravator. -/
example : ¬
    ({ section18TestRelatedPersonTarget with
        aggravating := {
          section18TestRelatedPersonTarget.aggravating with
          grievousBodilyHarmInflictedOnRelatedPerson := some {
            complainant := 100
            person := 200
            familyMemberOfComplainant := False
            memberOfComplainantHousehold := False
            closeRelationshipAssessment := none } } }).Qualifies := by
  simp [Section18ProtectedProsecution.Qualifies,
    Section18ProtectedProsecution.RelatedPersonTargetsQualified,
    Section18AggravatingFacts.WeaponThreatDefinitionLinked,
    Section18AggravatingFacts.WeaponThreatEvidenceQualified,
    Section18AggravatingFacts.HasAggravatingFeature,
    IsRelatedPersonByStatutoryDefinition,
    section18TestRelatedPersonTarget]

/-- The related-person definition must be relative to the prosecution's
complainant; a valid family relationship to a different complainant is not
substitutable. -/
example : ¬
    ({ section18TestRelatedPersonTarget with
        aggravating := {
          section18TestRelatedPersonTarget.aggravating with
          grievousBodilyHarmInflictedOnRelatedPerson := some {
            complainant := 101
            person := 200
            familyMemberOfComplainant := True
            memberOfComplainantHousehold := False
            closeRelationshipAssessment := none } } }).Qualifies := by
  simp [Section18ProtectedProsecution.Qualifies,
    Section18ProtectedProsecution.RelatedPersonTargetsQualified,
    Section18AggravatingFacts.WeaponThreatDefinitionLinked,
    Section18AggravatingFacts.WeaponThreatEvidenceQualified,
    Section18AggravatingFacts.HasAggravatingFeature,
    IsRelatedPersonByStatutoryDefinition,
    section18TestRelatedPersonTarget]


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


/-! ## Section 18(2) — section 1 Minister definition-use regressions -/

def section18TestMinisterConsultationLink :
    Section18MinisterConsultationDefinitionLink :=
  { qualification := {
      cabinetMemberResponsibleForAdministrationOfJustice := True }
    qualificationIdentity := 42
    facts := {
      ndppDeterminesProsecutionPolicy := True
      ministerConsulted := True
      ministerConsultationMinisterIdentity := 42
      directorsOfPublicProsecutionsConsulted := True
      policyDirectivesIssued := True
      directivesAddressAnyOffenceArisingFromDomesticViolenceIncident := True } }

/-- A compliant s 18(2) route joins the consultation to the defined Minister. -/
example : Section18MinisterConsultationDefinitionLinkedCompliant
    section18TestMinisterConsultationLink := by
  simp [Section18MinisterConsultationDefinitionLinkedCompliant,
    Section18PolicyDirectiveDutySatisfied, IsDvaMinister,
    section18TestMinisterConsultationLink]

example (link : Section18MinisterConsultationDefinitionLink)
    (h : Section18MinisterConsultationDefinitionLinkedCompliant link) :
    IsDvaMinister link.qualification :=
  section18_2_consultation_requires_statutory_minister link h

/-- A consultation attributed to an unqualified office-holder is rejected. -/
example : ¬ Section18MinisterConsultationDefinitionLinkedCompliant
    { section18TestMinisterConsultationLink with
      qualification := {
        cabinetMemberResponsibleForAdministrationOfJustice := False } } := by
  simp [Section18MinisterConsultationDefinitionLinkedCompliant,
    Section18PolicyDirectiveDutySatisfied, IsDvaMinister,
    section18TestMinisterConsultationLink]

/-- A different identity token cannot be substituted for the consulted Minister. -/
example : ¬ Section18MinisterConsultationDefinitionLinkedCompliant
    { section18TestMinisterConsultationLink with
      qualificationIdentity := 41 } := by
  simp [Section18MinisterConsultationDefinitionLinkedCompliant,
    Section18PolicyDirectiveDutySatisfied, IsDvaMinister,
    section18TestMinisterConsultationLink]

/-- The linked route does not excuse omission of the statutory consultation. -/
example : ¬ Section18MinisterConsultationDefinitionLinkedCompliant
    { section18TestMinisterConsultationLink with
      facts := { section18TestMinisterConsultationLink.facts with
        ministerConsulted := False } } := by
  simp [Section18MinisterConsultationDefinitionLinkedCompliant,
    Section18PolicyDirectiveDutySatisfied, IsDvaMinister,
    section18TestMinisterConsultationLink]


/- Section 18(2): the consultation record must cover every DPP in the
source-backed required set; no hard-coded number or officeholder list is used. -/

def section18TestCompleteDPPConsultationLink :
    Section18PolicyDirectiveCompleteConsultationLink :=
  { ministerLink := section18TestMinisterConsultationLink
    dppCoverage := {
      requiredDPPIdentities := [101,102,103]
      consultedDPPIdentities := [101,102,103]
      requiredDPPSetComplete := True } }

example : Section18PolicyDirectiveCompleteConsultationLinkedCompliant
    section18TestCompleteDPPConsultationLink := by
  simp [Section18PolicyDirectiveCompleteConsultationLinkedCompliant,
    Section18DPPConsultationCoverageComplete,
    Section18MinisterConsultationDefinitionLinkedCompliant,
    Section18PolicyDirectiveDutySatisfied, IsDvaMinister,
    section18TestCompleteDPPConsultationLink,
    section18TestMinisterConsultationLink]

def section18TestMissingOneDPPConsultation :
    Section18PolicyDirectiveCompleteConsultationLink :=
  { section18TestCompleteDPPConsultationLink with
    dppCoverage := {
      requiredDPPIdentities := [101,102,103]
      consultedDPPIdentities := [101,102]
      requiredDPPSetComplete := True } }

example : ¬ Section18PolicyDirectiveCompleteConsultationLinkedCompliant
    section18TestMissingOneDPPConsultation := by
  simp [Section18PolicyDirectiveCompleteConsultationLinkedCompliant,
    Section18DPPConsultationCoverageComplete,
    Section18MinisterConsultationDefinitionLinkedCompliant,
    Section18PolicyDirectiveDutySatisfied, IsDvaMinister,
    section18TestMissingOneDPPConsultation,
    section18TestCompleteDPPConsultationLink,
    section18TestMinisterConsultationLink]

def section18TestIncompleteDPPUniverse :
    Section18PolicyDirectiveCompleteConsultationLink :=
  { section18TestCompleteDPPConsultationLink with
    dppCoverage := {
      requiredDPPIdentities := [101,102,103]
      consultedDPPIdentities := [101,102,103]
      requiredDPPSetComplete := False } }

example : ¬ Section18PolicyDirectiveCompleteConsultationLinkedCompliant
    section18TestIncompleteDPPUniverse := by
  simp [Section18PolicyDirectiveCompleteConsultationLinkedCompliant,
    Section18DPPConsultationCoverageComplete,
    Section18MinisterConsultationDefinitionLinkedCompliant,
    Section18PolicyDirectiveDutySatisfied, IsDvaMinister,
    section18TestIncompleteDPPUniverse,
    section18TestCompleteDPPConsultationLink,
    section18TestMinisterConsultationLink]

example (link : Section18PolicyDirectiveCompleteConsultationLink)
    (h : Section18PolicyDirectiveCompleteConsultationLinkedCompliant link)
    (dppIdentity : Person)
    (hRequired : dppIdentity ∈ link.dppCoverage.requiredDPPIdentities) :
    dppIdentity ∈ link.dppCoverage.consultedDPPIdentities :=
  section18_2_requires_every_dpp_in_scope_to_be_consulted
    link h dppIdentity hRequired

/-- Section 4(1): an application is ex parte and follows the prescribed
form and manner before a court with jurisdiction. -/
example (f : Section4ApplicationFacts)
    (h : Section4ApplicationPermitted f) :
    f.exParte ∧ f.prescribedForm ∧ f.prescribedManner :=
  section4_application_requires_ex_parte_and_prescribed_process f h

/-- Section 4(1): a principal complainant who satisfies the section 1
definition may use the ordinary application route. -/
example :
    Section4ComplainantDefinitionLinkedCompliant {
      application := {
        applicantIsComplainant := True
        exParte := True
        prescribedForm := True
        prescribedManner := True
        courtHasJurisdiction := True }
      applicantIdentity := 1
      complainantAssessment := {
        person := 1
        personAgeInYears := 30
        principalComplainant := 1
        principalRelationship := {
          complainant := 1
          respondent := 2
          basis := .marriage }
        principalSubjectedOrAllegedlySubjected := True
        personIsChildInCareOfPrincipal := False } } := by
  simp [Section4ComplainantDefinitionLinkedCompliant,
    Section4ApplicationPermitted, ComplainantDefinitionAssessment.Qualifies, IsChild]

/-- Section 1's child-in-care extension permits the child to be the
identified complainant-applicant without requiring the child independently
to have been subjected to domestic violence. -/
example :
    Section4ComplainantDefinitionLinkedCompliant {
      application := {
        applicantIsComplainant := True
        exParte := True
        prescribedForm := True
        prescribedManner := True
        courtHasJurisdiction := True }
      applicantIdentity := 3
      complainantAssessment := {
        person := 3
        personAgeInYears := 17
        principalComplainant := 1
        principalRelationship := {
          complainant := 1
          respondent := 2
          basis := .marriage }
        principalSubjectedOrAllegedlySubjected := True
        personIsChildInCareOfPrincipal := True } } := by
  simp [Section4ComplainantDefinitionLinkedCompliant,
    Section4ApplicationPermitted, ComplainantDefinitionAssessment.Qualifies, IsChild]

/-- A different person's complainant assessment cannot qualify the
identified section 4(1) applicant. -/
example :
    ¬ Section4ComplainantDefinitionLinkedCompliant {
      application := {
        applicantIsComplainant := True
        exParte := True
        prescribedForm := True
        prescribedManner := True
        courtHasJurisdiction := True }
      applicantIdentity := 9
      complainantAssessment := {
        person := 1
        personAgeInYears := 30
        principalComplainant := 1
        principalRelationship := {
          complainant := 1
          respondent := 2
          basis := .marriage }
        principalSubjectedOrAllegedlySubjected := True
        personIsChildInCareOfPrincipal := False } } := by
  simp [Section4ComplainantDefinitionLinkedCompliant,
    Section4ApplicationPermitted, ComplainantDefinitionAssessment.Qualifies, IsChild]

/-- A person aged eighteen is not a "child" for the section 1
child-in-care extension, even where the care relationship exists. -/
example :
    ¬ Section4ComplainantDefinitionLinkedCompliant {
      application := {
        applicantIsComplainant := True
        exParte := True
        prescribedForm := True
        prescribedManner := True
        courtHasJurisdiction := True }
      applicantIdentity := 3
      complainantAssessment := {
        person := 3
        personAgeInYears := 18
        principalComplainant := 1
        principalRelationship := {
          complainant := 1
          respondent := 2
          basis := .marriage }
        principalSubjectedOrAllegedlySubjected := True
        personIsChildInCareOfPrincipal := True } } := by
  simp [Section4ComplainantDefinitionLinkedCompliant,
    Section4ApplicationPermitted, ComplainantDefinitionAssessment.Qualifies,
    IsChild]

/-- Section 4(4): a 17-year-old child may exercise the independent
application-capacity route personally. -/
example :
    Section4ChildApplicationCapacityAvailable {
      applicantIdentity := 7
      childIdentity := 7
      childAgeInYears := 17
      applicantActsOnBehalfOfChild := False } := by
  simp [Section4ChildApplicationCapacityAvailable, IsChild]

/-- Section 4(4): another person may apply on behalf of an identified child. -/
example :
    Section4ChildApplicationCapacityAvailable {
      applicantIdentity := 9
      childIdentity := 7
      childAgeInYears := 12
      applicantActsOnBehalfOfChild := True } := by
  simp [Section4ChildApplicationCapacityAvailable, IsChild]

/-- The independent child-application route does not extend to an adult
care-dependent or adult applicant merely by asserting representation. -/
example :
    ¬ Section4ChildApplicationCapacityAvailable {
      applicantIdentity := 9
      childIdentity := 7
      childAgeInYears := 18
      applicantActsOnBehalfOfChild := True } := by
  simp [Section4ChildApplicationCapacityAvailable, IsChild]

/-- An adult who is neither the child nor acting on the child's behalf
does not qualify under section 4(4). -/
example :
    ¬ Section4ChildApplicationCapacityAvailable {
      applicantIdentity := 9
      childIdentity := 7
      childAgeInYears := 12
      applicantActsOnBehalfOfChild := False } := by
  simp [Section4ChildApplicationCapacityAvailable, IsChild]

/-- A child-in-care route still depends on the principal complainant's
domestic-violence status; care alone is insufficient. -/
example :
    ¬ Section4ComplainantDefinitionLinkedCompliant {
      application := {
        applicantIsComplainant := True
        exParte := True
        prescribedForm := True
        prescribedManner := True
        courtHasJurisdiction := True }
      applicantIdentity := 3
      complainantAssessment := {
        person := 3
        personAgeInYears := 17
        principalComplainant := 1
        principalRelationship := {
          complainant := 1
          respondent := 2
          basis := .marriage }
        principalSubjectedOrAllegedlySubjected := False
        personIsChildInCareOfPrincipal := True } } := by
  simp [Section4ComplainantDefinitionLinkedCompliant,
    Section4ApplicationPermitted, ComplainantDefinitionAssessment.Qualifies, IsChild]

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
    Section4AWindowPermitted f := h.2.2.1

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
        swornInformationRecordId := 42
        jointResidenceAssessmentRecordId := 42
        personalSafetyAssessmentRecordId := 42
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
        swornInformationRecordId := 42
        jointResidenceAssessmentRecordId := 42
        personalSafetyAssessmentRecordId := 42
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



/- Section 4A joint-residence definition links: application and notice
must refer to a qualifying residence shared by the same parties. -/

example (application : Section4AApplicationFacts)
    (hApplication : Section4AApplicationPermitted application) :
    Section4AResidenceDefinitionLinkedCompliant
      { application := application
        residenceEvidence := some {
          id := 51, kind := .house, usedAsNaturalPersonResidence := True }
        relationEvidence := some {
          complainant := application.complainantIdentity, respondent := application.respondentIdentity, residenceId := 51,
          shared := True, complainantUsesResidence := True,
          complainantExclusivePart := False } } := by
  refine ⟨hApplication, ?_⟩
  exact ⟨
    { id := 51, kind := .house, usedAsNaturalPersonResidence := True },
    rfl, True.intro,
    { complainant := application.complainantIdentity,
      respondent := application.respondentIdentity, residenceId := 51,
      shared := True, complainantUsesResidence := True,
      complainantExclusivePart := False },
    rfl, rfl, rfl, rfl, True.intro⟩

example (application : Section4AApplicationFacts) :
    ¬ Section4AResidenceDefinitionLinkedCompliant
      { application := application
        residenceEvidence := some {
          id := 51, kind := .house, usedAsNaturalPersonResidence := True }
        relationEvidence := some {
          complainant := application.complainantIdentity, respondent := application.respondentIdentity, residenceId := 52,
          shared := True, complainantUsesResidence := True,
          complainantExclusivePart := False } } := by
  simp [Section4AResidenceDefinitionLinkedCompliant, IsDvaResidence]

example (notice : Section4ANoticeIssuanceFacts)
    (hNotice : Section4ANoticeIssuanceGateway notice) :
    Section4ANoticeResidenceDefinitionLinkedCompliant
      { notice := notice
        jointResidenceEvidenceRecordId := notice.swornInformationRecordId
        residenceEvidence := some {
          id := 61, kind := .room, usedAsNaturalPersonResidence := True }
        relationEvidence := some {
          complainant := notice.complainantIdentity, respondent := notice.respondentIdentity, residenceId := 61,
          shared := True, complainantUsesResidence := True,
          complainantExclusivePart := False } } := by
  refine ⟨hNotice, ?_, rfl, ?_⟩
  · exact hNotice.2.1.symm
  · exact ⟨
      { id := 61, kind := .room, usedAsNaturalPersonResidence := True },
      rfl, True.intro,
      { complainant := notice.complainantIdentity, respondent := notice.respondentIdentity, residenceId := 61,
        shared := True, complainantUsesResidence := True,
        complainantExclusivePart := False },
      rfl, rfl, rfl, rfl, True.intro⟩

/-- Section 4A(6): both court findings must be traceable to the same
information record given on oath or affirmation. -/
example :
    Section4ANoticeIssuanceGateway
      { informationOnOathOrAffirmation := True
        swornInformationRecordId := 42
        jointResidenceAssessmentRecordId := 42
        personalSafetyAssessmentRecordId := 42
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
          decisionMaker := .court
          reasonableSuspicionFound := True } } := by
  simp [Section4ANoticeIssuanceGateway,
    ReasonableBeliefAssessment.CourtDetermined,
    ReasonableSuspicionAssessment.CourtDetermined]

/-- Section 4A(6): a court finding tied to a different information record
cannot be used to satisfy the sworn-information gateway. -/
example :
    ¬ Section4ANoticeIssuanceGateway
      { informationOnOathOrAffirmation := True
        swornInformationRecordId := 42
        jointResidenceAssessmentRecordId := 41
        personalSafetyAssessmentRecordId := 42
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
          decisionMaker := .court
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
      f.resistanceAgainstEntry ∧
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
    f.nationalCommissionerConsultedJusticeDirectorGeneral ∧
      (f.nationalInstructionsNecessary →
        (f.nationalCommissionerIssuedNecessaryInstructions ∧
          f.consultationPrecedesIssuance)) :=
  section4a_national_instruction_requires_consultation_and_issuance f h


/-- Section 5(1A)(a): a Family Advocate welfare investigation is
discretionary and requires circumstances permitting it and an affected child. -/
example (f : Section5FamilyAdvocateInvestigationFacts)
    (hOrder : f.courtOrdersWelfareInvestigation)
    (h : Section5FamilyAdvocateInvestigationPermitted f) :
    f.circumstancesPermit ∧ f.childAffectedByProceedings ∧
      f.MediationInCertainDivorceMattersActAppliedWithContextualChanges :=
  h hOrder


/-! ## Section 5(1A)(b) — section 1 social-worker definition-use regressions -/

def section5TestDesignatedSocialWorkerLink :
    Section5DesignatedSocialWorkerDefinitionLink :=
  { qualification := {
      registeredUnderSocialServiceProfessionsActSection17 := True }
    qualificationIdentity := 51
    facts := {
      circumstancesPermit := True
      childInvolvedOrAffectedByProceedings := True
      childAppearsInNeedOfCareAndProtection := True
      courtOrdersSocialWorkerInvestigation := True
      designatedUnderChildrensActSection47 := True
      socialWorkerIdentity := 51
      ChildrensActAppliedWithContextualChanges := True } }

/-- The investigation route requires a registered social worker designated
under Children's Act s 47, with the same identity on the qualification. -/
example : Section5DesignatedSocialWorkerDefinitionLinkedPermitted
    section5TestDesignatedSocialWorkerLink := by
  simp [Section5DesignatedSocialWorkerDefinitionLinkedPermitted,
    Section5DesignatedSocialWorkerInvestigationPermitted,
    IsDvaSocialWorker, section5TestDesignatedSocialWorkerLink]

/-- Children's Act designation does not replace the DVA section 1
registration definition. -/
example : ¬ Section5DesignatedSocialWorkerDefinitionLinkedPermitted
    { section5TestDesignatedSocialWorkerLink with
      qualification := {
        registeredUnderSocialServiceProfessionsActSection17 := False } } := by
  simp [Section5DesignatedSocialWorkerDefinitionLinkedPermitted,
    Section5DesignatedSocialWorkerInvestigationPermitted,
    IsDvaSocialWorker, section5TestDesignatedSocialWorkerLink]

/-- Registration under the Social Service Professions Act does not replace
the separate Children's Act s 47 designation. -/
example : ¬ Section5DesignatedSocialWorkerDefinitionLinkedPermitted
    { section5TestDesignatedSocialWorkerLink with
      facts := { section5TestDesignatedSocialWorkerLink.facts with
        designatedUnderChildrensActSection47 := False } } := by
  simp [Section5DesignatedSocialWorkerDefinitionLinkedPermitted,
    Section5DesignatedSocialWorkerInvestigationPermitted,
    IsDvaSocialWorker, section5TestDesignatedSocialWorkerLink]

/-- A different registered social worker cannot be substituted for the
designated person selected for the investigation. -/
example : ¬ Section5DesignatedSocialWorkerDefinitionLinkedPermitted
    { section5TestDesignatedSocialWorkerLink with
      qualificationIdentity := 52 } := by
  simp [Section5DesignatedSocialWorkerDefinitionLinkedPermitted,
    Section5DesignatedSocialWorkerInvestigationPermitted,
    IsDvaSocialWorker, section5TestDesignatedSocialWorkerLink]

/-- No qualification or designation is required where the court does not
order the discretionary investigation. -/
example : Section5DesignatedSocialWorkerDefinitionLinkedPermitted
    { qualification := {
        registeredUnderSocialServiceProfessionsActSection17 := False }
      qualificationIdentity := 52
      facts := {
        circumstancesPermit := False
        childInvolvedOrAffectedByProceedings := False
        childAppearsInNeedOfCareAndProtection := False
        courtOrdersSocialWorkerInvestigation := False
        designatedUnderChildrensActSection47 := False
        socialWorkerIdentity := 51
        ChildrensActAppliedWithContextualChanges := False } } := by
  simp [Section5DesignatedSocialWorkerDefinitionLinkedPermitted,
    Section5DesignatedSocialWorkerInvestigationPermitted,
    IsDvaSocialWorker]
/-- Section 5(1A)(b): a designated social-worker investigation requires
circumstances permitting it and a child appearing in need of care/protection. -/
example (f : Section5DesignatedSocialWorkerInvestigationFacts)
    (hOrder : f.courtOrdersSocialWorkerInvestigation)
    (h : Section5DesignatedSocialWorkerInvestigationPermitted f) :
    f.circumstancesPermit ∧ f.childInvolvedOrAffectedByProceedings ∧
      f.childAppearsInNeedOfCareAndProtection ∧
      f.designatedUnderChildrensActSection47 ∧
      f.ChildrensActAppliedWithContextualChanges :=
  h hOrder

/-- Section 5(2): interim relief requires all three statutory findings. -/
example (f : Section5InterimThresholdFacts)
    (h : Section5InterimOrderMustIssue f) :
    f.primaFacieEvidenceRespondentCommittedOrIsCommittingDomesticViolence ∧
      f.complainantSuffersOrMaySufferHarmAsResult ∧
      f.orderImmediatelyNecessaryToProtectAgainstHarm :=
  section5_interim_order_requires_all_three_findings f h


/-! ## Section 1 “court” definition → section 5(1)–(2) judicial consumer -/

def section5QualifiedCourtLink : Section5CourtDefinitionLink :=
  { applicationCourtIdentity := 501
    decisionCourtIdentity := 501
    qualificationIdentity := 501
    courtQualification := {
      isMagistratesCourt := True
      isForDistrict := True
      contemplatedByMagistratesCourtsAct := True
      districtIdentity := 50 } }

example :
    Section5CourtDefinitionLinked section5QualifiedCourtLink := by
  simp [Section5CourtDefinitionLinked, section5QualifiedCourtLink,
    IsDvaCourt]

example (facts : Section5ConsiderationFacts)
    (h : Section5ConsiderationCompliant facts) :
    Section5CourtDefinitionLinkedConsiderationCompliant
      section5QualifiedCourtLink facts := by
  exact ⟨by simp [Section5CourtDefinitionLinked, section5QualifiedCourtLink,
    IsDvaCourt], h⟩

def section5NonMagistratesCourtLink : Section5CourtDefinitionLink :=
  { section5QualifiedCourtLink with
      courtQualification := {
        section5QualifiedCourtLink.courtQualification with
        isMagistratesCourt := False } }

example :
    ¬ Section5CourtDefinitionLinked section5NonMagistratesCourtLink := by
  simp [Section5CourtDefinitionLinked, section5NonMagistratesCourtLink,
    section5QualifiedCourtLink, IsDvaCourt]

def section5WrongDecisionCourtLink : Section5CourtDefinitionLink :=
  { section5QualifiedCourtLink with decisionCourtIdentity := 502 }

example :
    ¬ Section5CourtDefinitionLinked section5WrongDecisionCourtLink := by
  simp [Section5CourtDefinitionLinked, section5WrongDecisionCourtLink,
    section5QualifiedCourtLink, IsDvaCourt]

def section5CourtNotForDistrictLink : Section5CourtDefinitionLink :=
  { section5QualifiedCourtLink with
      courtQualification := {
        section5QualifiedCourtLink.courtQualification with
        isForDistrict := False } }

example :
    ¬ Section5CourtDefinitionLinked section5CourtNotForDistrictLink := by
  simp [Section5CourtDefinitionLinked, section5CourtNotForDistrictLink,
    section5QualifiedCourtLink, IsDvaCourt]

def section5CourtOutsideMagistratesCourtsActLink : Section5CourtDefinitionLink :=
  { section5QualifiedCourtLink with
      courtQualification := {
        section5QualifiedCourtLink.courtQualification with
        contemplatedByMagistratesCourtsAct := False } }

example :
    ¬ Section5CourtDefinitionLinked section5CourtOutsideMagistratesCourtsActLink := by
  simp [Section5CourtDefinitionLinked, section5CourtOutsideMagistratesCourtsActLink,
    section5QualifiedCourtLink, IsDvaCourt]

example (facts : Section5InterimThresholdFacts)
    (h : Section5InterimOrderMustIssue facts) :
    Section5CourtDefinitionLinkedInterimOrderMustIssue
      section5QualifiedCourtLink facts := by
  exact ⟨by simp [Section5CourtDefinitionLinked, section5QualifiedCourtLink, IsDvaCourt], h⟩

example (link : Section5CourtDefinitionLink)
    (facts : Section5InterimThresholdFacts)
    (h : Section5CourtDefinitionLinkedInterimOrderMustIssue link facts) :
    Section5InterimOrderMustIssue facts :=
  section5_linked_interim_order_preserves_all_three_findings
    link facts h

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
    f.proceedingsUnderThisAct ∧ f.subpoenaIssuedInPrescribedManner ∧
      f.personOrMaterialEvidence ∧ f.appearsEssentialToJustDecision ∧
      f.courtIssuesSubpoena := h

/-- Regression: section 5A(1) cannot authorise a subpoena outside
proceedings under the Domestic Violence Act. -/
example (f : Section5ASubpoenaFacts)
    (notDvaProceedings : ¬ f.proceedingsUnderThisAct) :
    ¬ Section5ASubpoenaPermitted f := by
  intro h
  exact notDvaProceedings h.1

/-- Regression: a section 5A(1) subpoena must follow the prescribed manner. -/
example (f : Section5ASubpoenaFacts)
    (notPrescribed : ¬ f.subpoenaIssuedInPrescribedManner) :
    ¬ Section5ASubpoenaPermitted f := by
  intro h
  exact notPrescribed h.2.1

/-- Section 5A(3): a failure cannot be an offence without a
subsection (1) subpoena or subsection (2) warning. -/
example (f : Section5AWitnessDutyFacts)
    (h : Section5AWitnessOffence f) :
    f.personSubpoenaedUnderSubsection1 ∨ f.personWarnedUnderSubsection2 :=
  section5a_witness_offence_requires_subpoena_or_warning f h

/-- Section 5A(3): the offence is limited to the four enumerated failures. -/
example (f : Section5AWitnessDutyFacts)
    (h : Section5AWitnessOffence f) :
    f.failsToAttendOrRemainAtProceedings ∨
      f.failsToAppearAtAdjournedProceedings ∨
      f.failsToRemainAtAdjournedProceedings ∨
      f.failsToProduceSpecifiedSubpoenaedMaterial :=
  section5a_witness_offence_requires_enumerated_failure f h

/-- Regression: a failure by an unbound attendee is not the s 5A(3) offence. -/
example (f : Section5AWitnessDutyFacts)
    (notBound : ¬ (f.personSubpoenaedUnderSubsection1 ∨
      f.personWarnedUnderSubsection2)) :
    ¬ Section5AWitnessOffence f := by
  intro h
  exact notBound h.1

/-- Regression: a subpoenaed or warned person who performs every listed
duty does not satisfy the s 5A(3) failure offence. -/
example (f : Section5AWitnessDutyFacts)
    (noFailure : ¬ (f.failsToAttendOrRemainAtProceedings ∨
      f.failsToAppearAtAdjournedProceedings ∨
      f.failsToRemainAtAdjournedProceedings ∨
      f.failsToProduceSpecifiedSubpoenaedMaterial)) :
    ¬ Section5AWitnessOffence f := by
  intro h
  exact noFailure h.2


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


/-- Section 6(6)(a): final-order forwarding is linked to the
qualified section 1 clerk identity. -/
example (link : Section6ClerkForwardingDefinitionLink)
    (h : Section6ClerkForwardingDefinitionLinkedCompliant link)
    (hIssued : link.administration.finalOrderIssued) :
    IsDvaClerkOfCourt link.qualification :=
  section6_clerk_forwarding_requires_qualified_clerk link h hIssued

/-- Section 6(6)(a): without a final order, the forwarding duty and its
clerk-qualification gate are inactive. -/
example :
    Section6ClerkForwardingDefinitionLinkedCompliant
      { qualification :=
          { appointedUnderMagistratesCourtsActSection13 := False
            isAssistantClerkSoAppointed := False }
        administration :=
          { finalOrderIssued := False
            originalOrderServedOnRespondentWithin48HoursOrAsSoonAsReasonablyPossible := False
            servedByClerkSheriffOrIdentifiedPeaceOfficer := False
            certifiedOrderAndOriginalWarrantServedOnComplainant := False
            orderAndWarrantForwardedImmediatelyToChosenPoliceStation := False
            finalOrderCaptured := False
            warrantCaptured := False
            respondentServiceReturnCaptured := False
            complainantServiceReturnsCaptured := False
            forwardingClerkIdentity := 2 }
        qualificationClerkIdentity := 1 } := by
  simp [Section6ClerkForwardingDefinitionLinkedCompliant,
    Section6FinalOrderAdministrationCompliant, IsDvaClerkOfCourt]

/-- Section 6(6)(a): after a final order issues, the same qualified clerk
must perform the immediate forwarding duty. -/
example (link : Section6ClerkForwardingDefinitionLink)
    (h : Section6ClerkForwardingDefinitionLinkedCompliant link)
    (hIssued : link.administration.finalOrderIssued) :
    link.qualificationClerkIdentity = link.administration.forwardingClerkIdentity ∧
      link.administration.orderAndWarrantForwardedImmediatelyToChosenPoliceStation :=
  section6_clerk_forwarding_is_linked_to_issued_final_order link h hIssued

/-- Section 6(6)(a): an unqualified person cannot satisfy the clerk link. -/
example (link : Section6ClerkForwardingDefinitionLink)
    (h : Section6ClerkForwardingDefinitionLinkedCompliant link)
    (hIssued : link.administration.finalOrderIssued)
    (hUnqualified : ¬ IsDvaClerkOfCourt link.qualification) : False :=
  hUnqualified ((h.2 hIssued).2.1)


/-! ## Section 6(2A)–(2B): clerk notification after non-appearance -/

/-- Section 6(2A)(a): if the respondent appeared but the complainant did
not, the complainant is notified; the respondent is not added to the notice. -/
example :
    Section6MandatoryExtensionNoticeCompliant
      { returnDateTrack := .interimOrderUnderSection5Subsection3
        complainantAppeared := False
        respondentAppeared := True
        interimOrderExtended := True
        returnDateExtended := True
        complainantNotifiedOfExtendedDate := True
        respondentNotifiedOfExtendedDate := False
        noticeInPrescribedFormAndManner := True
        notificationClerkIdentity := 0
      } := by
  simp [Section6MandatoryExtensionNoticeCompliant]

/-- Section 6(2A)(a): where both parties are absent, both must be notified. -/
example :
    Section6MandatoryExtensionNoticeCompliant
      { returnDateTrack := .interimOrderUnderSection5Subsection3
        complainantAppeared := False
        respondentAppeared := False
        interimOrderExtended := True
        returnDateExtended := True
        complainantNotifiedOfExtendedDate := True
        respondentNotifiedOfExtendedDate := True
        noticeInPrescribedFormAndManner := True
        notificationClerkIdentity := 0
      } := by
  simp [Section6MandatoryExtensionNoticeCompliant]

/-- Section 6(2A)(a): if both parties were absent, omitting respondent
notification is non-compliant. -/
example :
    ¬ Section6MandatoryExtensionNoticeCompliant
      { returnDateTrack := .interimOrderUnderSection5Subsection3
        complainantAppeared := False
        respondentAppeared := False
        interimOrderExtended := True
        returnDateExtended := True
        complainantNotifiedOfExtendedDate := True
        respondentNotifiedOfExtendedDate := False
        noticeInPrescribedFormAndManner := True
        notificationClerkIdentity := 0
      } := by
  simp [Section6MandatoryExtensionNoticeCompliant]

/-- Section 6(2A)(a): the mandatory extension/notification duties are not
activated when the complainant appears on the return date. -/
example :
    Section6MandatoryExtensionNoticeCompliant
      { returnDateTrack := .interimOrderUnderSection5Subsection3
        complainantAppeared := True
        respondentAppeared := False
        interimOrderExtended := False
        returnDateExtended := False
        complainantNotifiedOfExtendedDate := False
        respondentNotifiedOfExtendedDate := False
        noticeInPrescribedFormAndManner := False
        notificationClerkIdentity := 0
      } := by
  simp [Section6MandatoryExtensionNoticeCompliant]

/-- The section 6(2A) notice must be attributable to a qualified clerk
when the non-appearance trigger activates the duty. -/
example (link : Section6MandatoryExtensionClerkDefinitionLink)
    (h : Section6MandatoryExtensionClerkDefinitionLinkedCompliant link)
    (hTriggered : ¬ link.facts.complainantAppeared) :
    IsDvaClerkOfCourt link.qualification :=
  section6_mandatory_extension_notice_requires_qualified_clerk
    link h hTriggered

/-- Section 6(2B): a new oral-evidence date requires consideration of
previous evidence and prescribed notice to both parties. -/
example :
    Section6DiscretionaryNewDateNoticeCompliant
      { returnDateTrack := .noInterimOrderUnderSection5Subsection4
        complainantAppeared := False
        respondentAppeared := True
        disposition := some .newReturnDateForOralEvidence
        previouslyReceivedEvidenceConsidered := True
        complainantNotifiedOfNewDate := True
        respondentNotifiedOfNewDate := True
        noticeInPrescribedFormAndManner := True
        notificationClerkIdentity := 0
      } := by
  simp [Section6DiscretionaryNewDateNoticeCompliant]

/-- Section 6(2B): discharge after consideration does not create a
fictional new-date notification duty. -/
example :
    Section6DiscretionaryNewDateNoticeCompliant
      { returnDateTrack := .noInterimOrderUnderSection5Subsection4
        complainantAppeared := False
        respondentAppeared := False
        disposition := some .matterDischarged
        previouslyReceivedEvidenceConsidered := True
        complainantNotifiedOfNewDate := False
        respondentNotifiedOfNewDate := False
        noticeInPrescribedFormAndManner := False
        notificationClerkIdentity := 0
      } := by
  simp [Section6DiscretionaryNewDateNoticeCompliant]

/-- Section 6(2B): a new date without notification to both parties fails. -/
example :
    ¬ Section6DiscretionaryNewDateNoticeCompliant
      { returnDateTrack := .noInterimOrderUnderSection5Subsection4
        complainantAppeared := False
        respondentAppeared := False
        disposition := some .newReturnDateForOralEvidence
        previouslyReceivedEvidenceConsidered := True
        complainantNotifiedOfNewDate := True
        respondentNotifiedOfNewDate := False
        noticeInPrescribedFormAndManner := True
        notificationClerkIdentity := 0
      } := by
  simp [Section6DiscretionaryNewDateNoticeCompliant]

/-- Section 6(2B)(b): the new-date notice route retains the statutory
assistant-clerk alternative. -/
example :
    Section6DiscretionaryNewDateClerkDefinitionLinkedCompliant
      { qualification := {
          appointedUnderMagistratesCourtsActSection13 := False
          isAssistantClerkSoAppointed := True }
        facts := {
          returnDateTrack := .noInterimOrderUnderSection5Subsection4
          complainantAppeared := False
          respondentAppeared := False
          disposition := some .newReturnDateForOralEvidence
          previouslyReceivedEvidenceConsidered := True
          complainantNotifiedOfNewDate := True
          respondentNotifiedOfNewDate := True
          noticeInPrescribedFormAndManner := True
          notificationClerkIdentity := 7 }
        qualificationClerkIdentity := 7 } := by
  simp [Section6DiscretionaryNewDateClerkDefinitionLinkedCompliant,
    Section6DiscretionaryNewDateNoticeCompliant, IsDvaClerkOfCourt]

/-- A new-date notification cannot be attributed to an unqualified clerk. -/
example (link : Section6DiscretionaryNewDateClerkDefinitionLink)
    (h : Section6DiscretionaryNewDateClerkDefinitionLinkedCompliant link)
    (hNewDate :
      link.facts.disposition = some .newReturnDateForOralEvidence)
    (hUnqualified : ¬ IsDvaClerkOfCourt link.qualification) : False :=
  hUnqualified
    (section6_new_return_date_notice_requires_qualified_clerk link h hNewDate)



/-- Section 6(2A) cannot be used for the s 5(4) no-interim-order track,
even if all extension and notice actions are asserted. -/
example :
    ¬ Section6MandatoryExtensionNoticeCompliant
      { returnDateTrack := .noInterimOrderUnderSection5Subsection4
        complainantAppeared := False
        respondentAppeared := False
        interimOrderExtended := True
        returnDateExtended := True
        complainantNotifiedOfExtendedDate := True
        respondentNotifiedOfExtendedDate := True
        noticeInPrescribedFormAndManner := True
        notificationClerkIdentity := 0 } := by
  simp [Section6MandatoryExtensionNoticeCompliant]

/-- Section 6(2B) cannot be used for the s 5(3) interim-order track,
even if the discretionary outcome and both notices are asserted. -/
example :
    ¬ Section6DiscretionaryNewDateNoticeCompliant
      { returnDateTrack := .interimOrderUnderSection5Subsection3
        complainantAppeared := False
        respondentAppeared := False
        disposition := some .newReturnDateForOralEvidence
        previouslyReceivedEvidenceConsidered := True
        complainantNotifiedOfNewDate := True
        respondentNotifiedOfNewDate := True
        noticeInPrescribedFormAndManner := True
        notificationClerkIdentity := 0 } := by
  simp [Section6DiscretionaryNewDateNoticeCompliant]


/-! ## Section 7(2)(a)(ii) — section 1 peace-officer definition-use regressions -/

def section7TestPeaceOfficerAccompanimentLink :
    Section7PeaceOfficerDefinitionLink :=
  { qualification := {
      qualifiesAsPeaceOfficerUnderCriminalProcedureActSection1 := True }
    qualificationIdentity := 73
    facts := {
      courtImposesPeaceOfficerAccompanimentCondition := True
      reasonablyNecessaryForSafetyHealthOrWellbeing := True
      specifiedPlaceIdentified := True
      assistanceForPersonalPropertyCollectionArrangements := True
      peaceOfficerIdentity := 73 } }

/-- The court's optional accompaniment condition can be imposed with a
qualified peace officer and a matching identity. -/
example : Section7PeaceOfficerDefinitionLinkedCompliant
    section7TestPeaceOfficerAccompanimentLink := by
  simp [Section7PeaceOfficerDefinitionLinkedCompliant,
    Section7PeaceOfficerAccompanimentConditionPermitted,
    IsDvaPeaceOfficer, section7TestPeaceOfficerAccompanimentLink]

/-- An unqualified actor cannot be used for the accompaniment condition. -/
example : ¬ Section7PeaceOfficerDefinitionLinkedCompliant
    { section7TestPeaceOfficerAccompanimentLink with
      qualification := {
        qualifiesAsPeaceOfficerUnderCriminalProcedureActSection1 := False } } := by
  simp [Section7PeaceOfficerDefinitionLinkedCompliant,
    Section7PeaceOfficerAccompanimentConditionPermitted,
    IsDvaPeaceOfficer, section7TestPeaceOfficerAccompanimentLink]

/-- A different identity cannot be substituted for the peace officer named
by the order condition. -/
example : ¬ Section7PeaceOfficerDefinitionLinkedCompliant
    { section7TestPeaceOfficerAccompanimentLink with
      qualificationIdentity := 74 } := by
  simp [Section7PeaceOfficerDefinitionLinkedCompliant,
    Section7PeaceOfficerAccompanimentConditionPermitted,
    IsDvaPeaceOfficer, section7TestPeaceOfficerAccompanimentLink]

/-- If the court does not impose the discretionary condition, no peace-officer
qualification or collection details are forced by this subsection. -/
example : Section7PeaceOfficerDefinitionLinkedCompliant
    { qualification := {
        qualifiesAsPeaceOfficerUnderCriminalProcedureActSection1 := False }
      qualificationIdentity := 74
      facts := {
        courtImposesPeaceOfficerAccompanimentCondition := False
        reasonablyNecessaryForSafetyHealthOrWellbeing := False
        specifiedPlaceIdentified := False
        assistanceForPersonalPropertyCollectionArrangements := False
        peaceOfficerIdentity := 73 } } := by
  simp [Section7PeaceOfficerDefinitionLinkedCompliant,
    Section7PeaceOfficerAccompanimentConditionPermitted,
    IsDvaPeaceOfficer]

/-- An imposed accompaniment condition must identify the place and the
personal-property collection purpose. -/
example : ¬ Section7PeaceOfficerAccompanimentConditionPermitted
    { courtImposesPeaceOfficerAccompanimentCondition := True
      reasonablyNecessaryForSafetyHealthOrWellbeing := True
      specifiedPlaceIdentified := False
      assistanceForPersonalPropertyCollectionArrangements := True
      peaceOfficerIdentity := 73 } := by
  simp [Section7PeaceOfficerAccompanimentConditionPermitted]

/- Section 1 domestic-relationship paragraph (f): the close-relationship
route must be tied to a qualifying place and the same parties' shared or
formerly shared residence. -/

example :
    DomesticRelationshipResidenceDefinitionLinked
      { evidence := {
          complainantIdentity := 11
          respondentIdentity := 22
          route := .closeRelationshipAndSharedResidence
          marriedUnderLawCustomOrReligion := False
          cohabitedInNatureOfMarriage := False
          parentOrHadParentalResponsibility := False
          familyRelatedByConsanguinityAffinityOrAdoption := False
          engagementDatingCustomaryOrActualOrPerceivedIntimateRelationship := False
          courtConsidersCloseRelationship := True
          sharedOrFormerlySharedResidence := True }
        residenceEvidence := some {
          id := 71, kind := .caravan, usedAsNaturalPersonResidence := True }
        relationEvidence := some {
          complainant := 11, respondent := 22, residenceId := 71,
          shared := False, sharedOrFormerlyShared := True,
          complainantUsesResidence := True, complainantExclusivePart := False } } := by
  simp [DomesticRelationshipResidenceDefinitionLinked,
    DomesticRelationshipEstablished, IsDvaResidence]

example :
    ¬ DomesticRelationshipResidenceDefinitionLinked
      { evidence := {
          complainantIdentity := 11
          respondentIdentity := 22
          route := .closeRelationshipAndSharedResidence
          marriedUnderLawCustomOrReligion := False
          cohabitedInNatureOfMarriage := False
          parentOrHadParentalResponsibility := False
          familyRelatedByConsanguinityAffinityOrAdoption := False
          engagementDatingCustomaryOrActualOrPerceivedIntimateRelationship := False
          courtConsidersCloseRelationship := True
          sharedOrFormerlySharedResidence := True }
        residenceEvidence := none
        relationEvidence := none } := by
  simp [DomesticRelationshipResidenceDefinitionLinked,
    DomesticRelationshipEstablished, IsDvaResidence]

example :
    DomesticRelationshipResidenceDefinitionLinked
      { evidence := {
          complainantIdentity := 11
          respondentIdentity := 22
          route := .marriedUnderLawCustomOrReligion
          marriedUnderLawCustomOrReligion := True
          cohabitedInNatureOfMarriage := False
          parentOrHadParentalResponsibility := False
          familyRelatedByConsanguinityAffinityOrAdoption := False
          engagementDatingCustomaryOrActualOrPerceivedIntimateRelationship := False
          courtConsidersCloseRelationship := False
          sharedOrFormerlySharedResidence := False }
        residenceEvidence := none
        relationEvidence := none } := by
  simp [DomesticRelationshipResidenceDefinitionLinked,
    DomesticRelationshipEstablished]

/- Section 7(1)(c)-(e): each residence prohibition consumes the
section 1 natural-person-use definition and the relevant complainant/
respondent place relation. -/

example :
    Section7ResidenceDefinitionLinkedCompliant
      { facts := {
          complainantIdentity := 11
          respondentIdentity := 22
          prohibition := .enteringSharedResidence
          bestInterestsOfComplainant := True }
        residenceEvidence := some {
          id := 31, kind := .boat, usedAsNaturalPersonResidence := True }
        relationEvidence := some {
          complainant := 11, respondent := 22, residenceId := 31,
          shared := True, complainantUsesResidence := True,
          complainantExclusivePart := False } } := by
  simp [Section7ResidenceDefinitionLinkedCompliant,
    Section7SharedResidenceDefinitionLinked, IsDvaResidence,
    Section7ProhibitionPermitted]

example :
    ¬ Section7ResidenceDefinitionLinkedCompliant
      { facts := {
          complainantIdentity := 11
          respondentIdentity := 22
          prohibition := .enteringSharedResidence
          bestInterestsOfComplainant := True }
        residenceEvidence := none
        relationEvidence := some {
          complainant := 11, respondent := 22, residenceId := 31,
          shared := True, complainantUsesResidence := True,
          complainantExclusivePart := False } } := by
  simp [Section7ResidenceDefinitionLinkedCompliant,
    Section7SharedResidenceDefinitionLinked, IsDvaResidence,
    Section7ProhibitionPermitted]

example :
    ¬ Section7ResidenceDefinitionLinkedCompliant
      { facts := {
          complainantIdentity := 11
          respondentIdentity := 22
          prohibition := .enteringSpecifiedPartOfSharedResidence
          bestInterestsOfComplainant := True }
        residenceEvidence := some {
          id := 31, kind := .room, usedAsNaturalPersonResidence := True }
        relationEvidence := some {
          complainant := 11, respondent := 22, residenceId := 32,
          shared := True, complainantUsesResidence := True,
          complainantExclusivePart := True } } := by
  simp [Section7ResidenceDefinitionLinkedCompliant,
    Section7SharedResidenceDefinitionLinked, IsDvaResidence,
    Section7ProhibitionPermitted]

example :
    Section7ResidenceDefinitionLinkedCompliant
      { facts := {
          complainantIdentity := 11
          respondentIdentity := 22
          prohibition := .enteringComplainantResidence
          bestInterestsOfComplainant := False }
        residenceEvidence := some {
          id := 41, kind := .otherPlace, usedAsNaturalPersonResidence := True }
        relationEvidence := some {
          complainant := 11, respondent := 22, residenceId := 41,
          shared := False, complainantUsesResidence := True,
          complainantExclusivePart := False } } := by
  simp [Section7ResidenceDefinitionLinkedCompliant,
    Section7ComplainantResidenceDefinitionLinked, IsDvaResidence,
    Section7ProhibitionPermitted]

example :
    Section7ResidenceDefinitionLinkedCompliant
      { facts := {
          complainantIdentity := 11
          respondentIdentity := 22
          prohibition := .committingOrAttemptingDomesticViolence
          bestInterestsOfComplainant := False }
        residenceEvidence := none
        relationEvidence := none } := by
  simp [Section7ResidenceDefinitionLinkedCompliant,
    Section7ProhibitionPermitted]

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

/-! ## Section 1 clerk definition ↔ section 8(3) further warrant -/

/-- Once the statutory affidavit and existing-warrant trigger are present,
the further-warrant issuer must satisfy the section 1 clerk definition. -/
example (link : Section8ReplacementWarrantClerkDefinitionLink)
    (h : Section8ReplacementWarrantClerkDefinitionLinkedCompliant link)
    (hTrigger :
      link.facts.prescribedAffidavitFiled ∧
      link.facts.statesWarrantRequiredForProtection ∧
      (link.facts.existingWarrantExecutedAndCancelled ∨
        link.facts.existingWarrantLostOrDestroyed)) :
    IsDvaClerkOfCourt link.qualification :=
  section8_replacement_warrant_requires_statutory_clerk link h hTrigger

/-- An unappointed person cannot issue a further warrant when the s 8(3)
conditions are met, even if the fact record says the warrant was issued. -/
example :
    ¬ Section8ReplacementWarrantClerkDefinitionLinkedCompliant
      { qualification := {
          appointedUnderMagistratesCourtsActSection13 := False
          isAssistantClerkSoAppointed := False }
        facts := {
          prescribedAffidavitFiled := True
          statesWarrantRequiredForProtection := True
          existingWarrantExecutedAndCancelled := True
          existingWarrantLostOrDestroyed := False
          clerkIssuesFurtherWarrant := True
          issuerClerkIdentity := 7 }
        qualificationClerkIdentity := 7 } := by
  simp [Section8ReplacementWarrantClerkDefinitionLinkedCompliant,
    Section8ReplacementWarrantDuty, IsDvaClerkOfCourt]

/-- The appointed assistant-clerk alternative remains valid when the
existing warrant was lost or destroyed rather than executed and cancelled. -/
example :
    Section8ReplacementWarrantClerkDefinitionLinkedCompliant
      { qualification := {
          appointedUnderMagistratesCourtsActSection13 := False
          isAssistantClerkSoAppointed := True }
        facts := {
          prescribedAffidavitFiled := True
          statesWarrantRequiredForProtection := True
          existingWarrantExecutedAndCancelled := False
          existingWarrantLostOrDestroyed := True
          clerkIssuesFurtherWarrant := True
          issuerClerkIdentity := 7 }
        qualificationClerkIdentity := 7 } := by
  simp [Section8ReplacementWarrantClerkDefinitionLinkedCompliant,
    Section8ReplacementWarrantDuty, IsDvaClerkOfCourt]

/-- Without the prescribed affidavit trigger, s 8(3) imposes no further-
warrant duty and the clerk qualification gate is not activated. -/
example :
    Section8ReplacementWarrantClerkDefinitionLinkedCompliant
      { qualification := {
          appointedUnderMagistratesCourtsActSection13 := False
          isAssistantClerkSoAppointed := False }
        facts := {
          prescribedAffidavitFiled := False
          statesWarrantRequiredForProtection := True
          existingWarrantExecutedAndCancelled := True
          existingWarrantLostOrDestroyed := False
          clerkIssuesFurtherWarrant := False
          issuerClerkIdentity := 2 }
        qualificationClerkIdentity := 1 } := by
  simp [Section8ReplacementWarrantClerkDefinitionLinkedCompliant,
    Section8ReplacementWarrantDuty]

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

/-! ## Section 1 weapon definition ↔ section 9 paragraph (a)/(b) custody -/

/-- A paragraph (a) weapon is routed to the s 9(2) SAPS/FCA-record path. -/
def section9TestParagraphAWeaponLink : Section9WeaponDefinitionLink :=
  { definitionEvidence := {
      weaponClass := .airgun
      qualifiesUnderFirearmsControlActSection1 := True
      residualObjectLikelyToInflictGrievousBodilyHarmOrDangerousWoundIfUsedToCommitAssault := False }
    custodyFacts := {
      weaponClass := .firearmOrArmUnderFirearmsControlAct
      retainedBySAPS := True
      courtDirectsClerkToReferEvidenceRecordForSection102 := True
      clerkRefersEvidenceRecordToStationCommanderForSection102 := True
      evidenceRecordSentToNationalCommissioner := True
      distinctiveIdentificationMarkApplied := False
      custodyPeriodDeterminedByCourt := False
      returnOnlyByCourtOrder := False
      referralClerkIdentity := 17 }
    definitionWeaponIdentity := 7001
    custodyWeaponIdentity := 7001 }

/-- A paragraph (b) residual object is routed to the distinct s 9(3)
marked-custody and court-period path. -/
def section9TestParagraphBWeaponLink : Section9WeaponDefinitionLink :=
  { definitionEvidence := {
      weaponClass := .otherObjectLikelyToCauseGrievousBodilyHarmOrDangerousWound
      qualifiesUnderFirearmsControlActSection1 := False
      residualObjectLikelyToInflictGrievousBodilyHarmOrDangerousWoundIfUsedToCommitAssault := True }
    custodyFacts := {
      weaponClass := .otherWeapon
      retainedBySAPS := False
      courtDirectsClerkToReferEvidenceRecordForSection102 := False
      clerkRefersEvidenceRecordToStationCommanderForSection102 := False
      evidenceRecordSentToNationalCommissioner := False
      distinctiveIdentificationMarkApplied := True
      custodyPeriodDeterminedByCourt := True
      returnOnlyByCourtOrder := True
      referralClerkIdentity := 0 }
    definitionWeaponIdentity := 7002
    custodyWeaponIdentity := 7002 }

example : Section9WeaponDefinitionLinkedCompliant
    section9TestParagraphAWeaponLink := by
  simp [Section9WeaponDefinitionLinkedCompliant, Section9CustodyCompliant,
    IsDvaWeapon, Section9CustodyClassForWeapon,
    section9TestParagraphAWeaponLink]

example : Section9WeaponDefinitionLinkedCompliant
    section9TestParagraphBWeaponLink := by
  simp [Section9WeaponDefinitionLinkedCompliant, Section9CustodyCompliant,
    IsDvaWeapon, Section9CustodyClassForWeapon,
    section9TestParagraphBWeaponLink]

/-- All six incorporated FCA definition classes use the s 9(2) route. -/
example : Section9CustodyClassForWeapon .airgun =
    .firearmOrArmUnderFirearmsControlAct := rfl
example : Section9CustodyClassForWeapon .ammunition =
    .firearmOrArmUnderFirearmsControlAct := rfl
example : Section9CustodyClassForWeapon .imitationFirearm =
    .firearmOrArmUnderFirearmsControlAct := rfl
example : Section9CustodyClassForWeapon .muzzleLoadingFirearm =
    .firearmOrArmUnderFirearmsControlAct := rfl
example : Section9CustodyClassForWeapon .firearm =
    .firearmOrArmUnderFirearmsControlAct := rfl
example : Section9CustodyClassForWeapon .handgun =
    .firearmOrArmUnderFirearmsControlAct := rfl
example : Section9CustodyClassForWeapon
    .otherObjectLikelyToCauseGrievousBodilyHarmOrDangerousWound =
    .otherWeapon := rfl

/-- An item outside the applicable FCA definition cannot use the paragraph
(a) custody route merely because the custody record says so. -/
example :
    ¬ Section9WeaponDefinitionLinkedCompliant
      { section9TestParagraphAWeaponLink with
        definitionEvidence := {
          weaponClass := .airgun
          qualifiesUnderFirearmsControlActSection1 := False
          residualObjectLikelyToInflictGrievousBodilyHarmOrDangerousWoundIfUsedToCommitAssault := False } } := by
  simp [Section9WeaponDefinitionLinkedCompliant, IsDvaWeapon,
    section9TestParagraphAWeaponLink]

/-- The same weapon identity must underlie the definition and custody
records; a valid definition cannot be paired with another seized item. -/
example :
    ¬ Section9WeaponDefinitionLinkedCompliant
      { section9TestParagraphBWeaponLink with
        custodyWeaponIdentity := 7003 } := by
  simp [Section9WeaponDefinitionLinkedCompliant,
    section9TestParagraphBWeaponLink]

/-- A paragraph (b) residual object cannot be assigned the paragraph (a)
custody route. -/
example :
    ¬ Section9WeaponDefinitionLinkedCompliant
      { section9TestParagraphBWeaponLink with
        custodyFacts := { section9TestParagraphBWeaponLink.custodyFacts with
          weaponClass := .firearmOrArmUnderFirearmsControlAct } } := by
  simp [Section9WeaponDefinitionLinkedCompliant,
    Section9CustodyClassForWeapon, section9TestParagraphBWeaponLink]

/-! ## Section 1 clerk definition ↔ section 9 firearm administration -/

/-- The section 9(2) evidentiary-referral route is connected to the
appointed clerk/assistant-clerk qualification only for paragraph (a)
weapons. -/
example (link : Section9CustodyClerkDefinitionLink)
    (h : Section9CustodyClerkDefinitionLinkedCompliant link)
    (hWeapon :
      link.custody.weaponClass = .firearmOrArmUnderFirearmsControlAct) :
    IsDvaClerkOfCourt link.qualification :=
  section9_custody_clerk_route_requires_statutory_qualification
    link h hWeapon

/-- An unappointed person cannot satisfy the section 9(2) referral link
merely because the record says the clerk referred the evidence. -/
example :
    ¬ Section9CustodyClerkDefinitionLinkedCompliant
      { qualification := {
          appointedUnderMagistratesCourtsActSection13 := False
          isAssistantClerkSoAppointed := False }
        custody := {
          weaponClass := .firearmOrArmUnderFirearmsControlAct
          retainedBySAPS := True
          courtDirectsClerkToReferEvidenceRecordForSection102 := True
          clerkRefersEvidenceRecordToStationCommanderForSection102 := True
          evidenceRecordSentToNationalCommissioner := True
          distinctiveIdentificationMarkApplied := False
          custodyPeriodDeterminedByCourt := False
          returnOnlyByCourtOrder := False
          referralClerkIdentity := 7 }
        qualificationClerkIdentity := 7 } := by
  simp [Section9CustodyClerkDefinitionLinkedCompliant,
    Section9CustodyCompliant, IsDvaClerkOfCourt]

/-- The section 9(2) clerk link does not impose the paragraph (a) referral
qualification on the distinct other-weapon custody route. -/
example :
    Section9CustodyClerkDefinitionLinkedCompliant
      { qualification := {
          appointedUnderMagistratesCourtsActSection13 := False
          isAssistantClerkSoAppointed := False }
        custody := {
          weaponClass := .otherWeapon
          retainedBySAPS := False
          courtDirectsClerkToReferEvidenceRecordForSection102 := False
          clerkRefersEvidenceRecordToStationCommanderForSection102 := False
          evidenceRecordSentToNationalCommissioner := False
          distinctiveIdentificationMarkApplied := True
          custodyPeriodDeterminedByCourt := True
          returnOnlyByCourtOrder := True
          referralClerkIdentity := 2 }
        qualificationClerkIdentity := 1 } := by
  simp [Section9CustodyClerkDefinitionLinkedCompliant,
    Section9CustodyCompliant]

/-- An appointed assistant clerk remains within the s 1 definition for
the section 9(2) referral route. -/
example :
    Section9CustodyClerkDefinitionLinkedCompliant
      { qualification := {
          appointedUnderMagistratesCourtsActSection13 := False
          isAssistantClerkSoAppointed := True }
        custody := {
          weaponClass := .firearmOrArmUnderFirearmsControlAct
          retainedBySAPS := True
          courtDirectsClerkToReferEvidenceRecordForSection102 := True
          clerkRefersEvidenceRecordToStationCommanderForSection102 := True
          evidenceRecordSentToNationalCommissioner := True
          distinctiveIdentificationMarkApplied := False
          custodyPeriodDeterminedByCourt := False
          returnOnlyByCourtOrder := False
          referralClerkIdentity := 7 }
        qualificationClerkIdentity := 7 } := by
  simp [Section9CustodyClerkDefinitionLinkedCompliant,
    Section9CustodyCompliant, IsDvaClerkOfCourt]

/-- The section 9(4)(a) notice is connected to the statutory clerk
qualification, but only when a final protection order has issued. -/
example (link : Section9FinalOrderClerkDefinitionLink)
    (h : Section9FinalOrderClerkDefinitionLinkedCompliant link)
    (hFinal : link.review.finalProtectionOrderIssued) :
    IsDvaClerkOfCourt link.qualification :=
  section9_final_order_clerk_route_requires_statutory_qualification
    link h hFinal

/-- A final-order notice that omits the prescribed manner is not compliant,
even when the notifier is an appointed clerk. -/
example :
    ¬ Section9FinalOrderClerkDefinitionLinkedCompliant
      { qualification := {
          appointedUnderMagistratesCourtsActSection13 := True
          isAssistantClerkSoAppointed := False }
        review := {
          finalProtectionOrderIssued := True
          clerkInformsStationCommanderAndNationalCommissionerAsSoonAsReasonablyPossible := True
          clerkInformsStationCommanderAndNationalCommissionerInPrescribedManner := False
          stationCommanderDeterminesFirearmAuthorisation := True
          stationCommanderDeterminesFitnessUnderSection102 := True
          decisionSentToNationalCommissioner := True
          notifierClerkIdentity := 7 }
        qualificationClerkIdentity := 7 } := by
  simp [Section9FinalOrderClerkDefinitionLinkedCompliant,
    Section9FinalOrderFirearmReviewDuty]

/-- No final order means neither the s 9(4)(a) notification duty nor its
clerk-qualification gate is activated. -/
example :
    Section9FinalOrderClerkDefinitionLinkedCompliant
      { qualification := {
          appointedUnderMagistratesCourtsActSection13 := False
          isAssistantClerkSoAppointed := False }
        review := {
          finalProtectionOrderIssued := False
          clerkInformsStationCommanderAndNationalCommissionerAsSoonAsReasonablyPossible := False
          clerkInformsStationCommanderAndNationalCommissionerInPrescribedManner := False
          stationCommanderDeterminesFirearmAuthorisation := False
          stationCommanderDeterminesFitnessUnderSection102 := False
          decisionSentToNationalCommissioner := False
          notifierClerkIdentity := 2 }
        qualificationClerkIdentity := 1 } := by
  simp [Section9FinalOrderClerkDefinitionLinkedCompliant,
    Section9FinalOrderFirearmReviewDuty]

/-- Section 10(1)(b): opposition must be notified to both the court and
the other party within ten days, with grounds and facts. -/
example (f : Section10OppositionFacts)
    (hOpposes : f.opposingPartyOpposes)
    (h : Section10OppositionCompliant f) :
    f.applicationNoticeServed ∧ 10 ≥ f.daysFromService ∧
      f.writtenNoticeToCourt ∧ f.writtenNoticeToOtherParty ∧
      f.groundsAndFactsSetOut :=
  h hOpposes

/-- The express ten-day opposition procedure inserted by Act 14/2021
is not applied to conduct before its 14 April 2023 commencement. -/
example (f : Section10VersionedOppositionFacts)
    (hDate : f.conductDate = ⟨2023,4,13⟩) :
    Section10VersionedOppositionCompliant f :=
  section10_pre_act14_opposition_rule_not_backdated f hDate

/-- From 14 April 2023, opposition requires written notice to both the
court and the other party. -/
example (f : Section10VersionedOppositionFacts)
    (hDate : f.conductDate = ⟨2023,4,14⟩)
    (hOpposes : f.opposingPartyOpposes)
    (h : Section10VersionedOppositionCompliant f) :
    f.writtenNoticeToCourt ∧ f.writtenNoticeToOtherParty :=
  section10_act14_opposition_requires_both_destinations
    f hDate hOpposes h

/-- The amended opposition route cannot be compliant if notice to the
court is missing. -/
example (f : Section10VersionedOppositionFacts)
    (hDate : f.conductDate = ⟨2023,4,14⟩)
    (hOpposes : f.opposingPartyOpposes)
    (hNoCourt : ¬ f.writtenNoticeToCourt) :
    ¬ Section10VersionedOppositionCompliant f :=
  section10_act14_opposition_rejects_missing_court_notice
    f hDate hOpposes hNoCourt

/-- Section 10(1)(a): a complainant's application is linked to the
complainant/respondent identities and court on the same issued final order. -/
example :
    let order : ProtectionOrder := {
      id := 10
      kind := .final
      complainant := 1
      respondent := 2
      court := 3
      terms := []
      issued := True
      respondentServed := True }
    let link : Section10ApplicationOrderIdentityLink := {
      application := {
        applicant := .complainant
        prescribedManner := True
        writtenNoticeToOtherParty := True
        writtenNoticeToCourt := True }
      order := order
      applicantIdentity := 1
      otherPartyNoticeRecipient := some 2
      courtNoticeRecipient := some 3 }
    Section10ApplicationOrderIdentityLinkedCompliant link := by
  simp [Section10ApplicationOrderIdentityLinkedCompliant,
    Section10ApplicationCompliant, Section10ApplicantForOrder,
    Section10OtherPartyForApplicant]

/-- Section 10(1)(a): a respondent applicant is linked to the respondent
identity and the complainant is the other party receiving notice. -/
example :
    let order : ProtectionOrder := {
      id := 11
      kind := .final
      complainant := 1
      respondent := 2
      court := 3
      terms := []
      issued := True
      respondentServed := True }
    let link : Section10ApplicationOrderIdentityLink := {
      application := {
        applicant := .respondent
        prescribedManner := True
        writtenNoticeToOtherParty := True
        writtenNoticeToCourt := True }
      order := order
      applicantIdentity := 2
      otherPartyNoticeRecipient := some 1
      courtNoticeRecipient := some 3 }
    Section10ApplicationOrderIdentityLinkedCompliant link := by
  simp [Section10ApplicationOrderIdentityLinkedCompliant,
    Section10ApplicationCompliant, Section10ApplicantForOrder,
    Section10OtherPartyForApplicant]

/-- A notice sent to someone other than the other party to the final order
does not satisfy s 10(1)(a). -/
example :
    let order : ProtectionOrder := {
      id := 12
      kind := .final
      complainant := 1
      respondent := 2
      court := 3
      terms := []
      issued := True
      respondentServed := True }
    let link : Section10ApplicationOrderIdentityLink := {
      application := {
        applicant := .complainant
        prescribedManner := True
        writtenNoticeToOtherParty := True
        writtenNoticeToCourt := True }
      order := order
      applicantIdentity := 1
      otherPartyNoticeRecipient := some 99
      courtNoticeRecipient := some 3 }
    ¬ Section10ApplicationOrderIdentityLinkedCompliant link := by
  simp [Section10ApplicationOrderIdentityLinkedCompliant,
    Section10ApplicationCompliant, Section10ApplicantForOrder,
    Section10OtherPartyForApplicant]

/-- An interim order is not a section 6 final protection order target for
a section 10 variation/set-aside application. -/
example :
    let order : ProtectionOrder := {
      id := 13
      kind := .interim
      complainant := 1
      respondent := 2
      court := 3
      terms := []
      issued := True
      respondentServed := True }
    let link : Section10ApplicationOrderIdentityLink := {
      application := {
        applicant := .respondent
        prescribedManner := True
        writtenNoticeToOtherParty := True
        writtenNoticeToCourt := True }
      order := order
      applicantIdentity := 2
      otherPartyNoticeRecipient := some 1
      courtNoticeRecipient := some 3 }
    ¬ Section10ApplicationOrderIdentityLinkedCompliant link := by
  simp [Section10ApplicationOrderIdentityLinkedCompliant,
    Section10ApplicationCompliant, Section10ApplicantForOrder,
    Section10OtherPartyForApplicant]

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


/-- Historical s 10(2), immediately before the 2021 substitution:
good cause and the complainant voluntariness proviso applied; the later
material-change and proper-service conditions are not imported backwards. -/
example (f : Section10VersionedMeritsFacts)
    (hDate : f.conductDate = ⟨2023,4,13⟩)
    (hGoodCause : f.goodCauseAssessment.CourtDetermined)
    (hVoluntary :
      f.applicant = .complainant → f.complainantApplicationFreeAndVoluntary)
    (hGrant : f.courtGrantsVariationOrSetAside) :
    Section10VersionedOrderPermitted f :=
  section10_original_version_does_not_add_material_change_or_proper_service
    f hDate hGoodCause hVoluntary hGrant

/-- From 14 April 2023 the substituted s 10(2) requires material change,
good cause and proper service cumulatively. -/
example (f : Section10VersionedMeritsFacts)
    (hDate : f.conductDate = ⟨2023,4,14⟩)
    (hGoodCause : f.goodCauseAssessment.CourtDetermined)
    (hMaterialChange : f.materialChangeSinceOriginalOrder)
    (hProperService : f.properServiceOnRespondent)
    (hVoluntary :
      f.applicant = .complainant → f.complainantApplicationFreeAndVoluntary)
    (hGrant : f.courtGrantsVariationOrSetAside) :
    Section10VersionedOrderPermitted f :=
  section10_substituted_version_requires_material_change_and_proper_service
    f hDate hGoodCause hMaterialChange hProperService hVoluntary hGrant

/-- A court cannot grant under the substituted version if proper service
has not been effected on the respondent. -/
example (f : Section10VersionedMeritsFacts)
    (hDate : f.conductDate = ⟨2023,4,14⟩)
    (hNoService : ¬ f.properServiceOnRespondent)
    (hGrant : f.courtGrantsVariationOrSetAside) :
    ¬ Section10VersionedOrderPermitted f :=
  section10_substituted_version_rejects_missing_proper_service
    f hDate hNoService hGrant

/-- The substituted version's material-change requirement cannot be
satisfied by good cause alone. -/
example (f : Section10VersionedMeritsFacts)
    (hDate : f.conductDate = ⟨2023,4,14⟩)
    (hNoChange : ¬ f.materialChangeSinceOriginalOrder)
    (hGrant : f.courtGrantsVariationOrSetAside) :
    ¬ Section10VersionedOrderPermitted f :=
  section10_substituted_version_rejects_missing_material_change
    f hDate hNoChange hGrant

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

/-- Original s 11(2)(b): a court direction could reach further
information, subject to interests of justice and the law-report exception. -/
example (f : Section11VersionedPublicationFacts)
    (hDirection : f.courtDirectionProhibitsInformation)
    (hFurther : f.informationIsFurtherToIdentityProhibition)
    (hInterests : f.interestsOfJustice)
    (hPublication : f.publicationOccurs)
    (hNotExempt : ¬ (f.bonaFideLawReport ∧
      ¬ f.lawReportIdentifiesPartyOrWitness)) :
    Section11VersionedPublicationProhibited f :=
  section11_original_direction_requires_further_information
    f hDirection hFurther hInterests hPublication hNotExempt

/-- Before the 2021 amendment commenced, a non-identifying publication
that is not “further information” is outside the old direction power. -/
example (f : Section11VersionedPublicationFacts)
    (hDate : f.publicationDate = ⟨2023,4,13⟩)
    (hNoIdentity : ¬ (f.publicationMayIdentifyParty ∧ f.publicationOccurs))
    (hNotFurther : ¬ f.informationIsFurtherToIdentityProhibition) :
    ¬ Section11VersionedPublicationProhibited f :=
  section11_original_direction_does_not_reach_nonfurther_information
    f hDate hNoIdentity hNotFurther

/-- From 14 April 2023, the substituted s 11(2)(b) no longer requires
the restricted information to be “further” information. -/
example (f : Section11VersionedPublicationFacts)
    (hDate : f.publicationDate = ⟨2023,4,14⟩)
    (hDirection : f.courtDirectionProhibitsInformation)
    (hInterests : f.interestsOfJustice)
    (hPublication : f.publicationOccurs)
    (hNotFurther : ¬ f.informationIsFurtherToIdentityProhibition)
    (hNotExempt : ¬ (f.bonaFideLawReport ∧
      ¬ f.lawReportIdentifiesPartyOrWitness)) :
    Section11VersionedPublicationProhibited f ∧
      ¬ f.informationIsFurtherToIdentityProhibition :=
  section11_amended_direction_covers_nonfurther_information
    f hDate hDirection hInterests hPublication hNotFurther hNotExempt

/-- The bona fide law-report exception remains effective for a
non-identifying report, including under the substituted wording. -/
example (f : Section11VersionedPublicationFacts)
    (hNoIdentity : ¬ (f.publicationMayIdentifyParty ∧ f.publicationOccurs))
    (hBonaFide : f.bonaFideLawReport)
    (hNoIdentities : ¬ f.lawReportIdentifiesPartyOrWitness) :
    ¬ Section11VersionedPublicationProhibited f :=
  section11_bona_fide_nonidentifying_law_report_exception_preserved
    f hNoIdentity hBonaFide hNoIdentities

/-- Section 11(1)(a): a complainant support person is permitted when
the complainant's own support-person count does not exceed three; the
respondent's separate count is irrelevant to this branch. -/
example :
    Section11AttendancePermitted
      { attendeeIsCourtOfficerPartyApplicantRepresentativeLegalRepresentativeOrWitness := False
        attendeeSupportFor := some .complainant
        complainantSupportPersons := 3
        respondentSupportPersons := 4
        otherAttendeePermittedByCourt := False
        attendeeExcludedByCourtInInterestsOfJustice := False } := by
  simp [Section11AttendancePermitted, Section11SupportAttendancePermitted]

/-- Section 11(1)(a): the respondent support-person limit is assessed
independently of the complainant's count. -/
example :
    Section11AttendancePermitted
      { attendeeIsCourtOfficerPartyApplicantRepresentativeLegalRepresentativeOrWitness := False
        attendeeSupportFor := some .respondent
        complainantSupportPersons := 4
        respondentSupportPersons := 3
        otherAttendeePermittedByCourt := False
        attendeeExcludedByCourtInInterestsOfJustice := False } := by
  simp [Section11AttendancePermitted, Section11SupportAttendancePermitted]

/-- Section 11(1)(a) negative: a fourth complainant support person is not
permitted merely because the respondent has fewer support persons. -/
example :
    ¬ Section11AttendancePermitted
      { attendeeIsCourtOfficerPartyApplicantRepresentativeLegalRepresentativeOrWitness := False
        attendeeSupportFor := some .complainant
        complainantSupportPersons := 4
        respondentSupportPersons := 0
        otherAttendeePermittedByCourt := False
        attendeeExcludedByCourtInInterestsOfJustice := False } := by
  simp [Section11AttendancePermitted, Section11SupportAttendancePermitted]

/-- Section 11(1)(a): an attendee cannot claim the support-person exception
without being identified as supporting one of the two parties. -/
example :
    ¬ Section11AttendancePermitted
      { attendeeIsCourtOfficerPartyApplicantRepresentativeLegalRepresentativeOrWitness := False
        attendeeSupportFor := none
        complainantSupportPersons := 0
        respondentSupportPersons := 0
        otherAttendeePermittedByCourt := False
        attendeeExcludedByCourtInInterestsOfJustice := False } := by
  simp [Section11AttendancePermitted, Section11SupportAttendancePermitted]

/-- Section 11(1)(a) negative: a purported complainant support attendee
cannot be counted as a support person when the attendance record contains
zero complainant support persons. The attendee is part of the capped set. -/
example :
    ¬ Section11AttendancePermitted
      { attendeeIsCourtOfficerPartyApplicantRepresentativeLegalRepresentativeOrWitness := False
        attendeeSupportFor := some .complainant
        complainantSupportPersons := 0
        respondentSupportPersons := 0
        otherAttendeePermittedByCourt := False
        attendeeExcludedByCourtInInterestsOfJustice := False } := by
  simp [Section11AttendancePermitted, Section11SupportAttendancePermitted]

/-- Section 11(1)(a) negative: the same non-empty-set boundary applies to
the respondent's support-person allowance. -/
example :
    ¬ Section11AttendancePermitted
      { attendeeIsCourtOfficerPartyApplicantRepresentativeLegalRepresentativeOrWitness := False
        attendeeSupportFor := some .respondent
        complainantSupportPersons := 0
        respondentSupportPersons := 0
        otherAttendeePermittedByCourt := False
        attendeeExcludedByCourtInInterestsOfJustice := False } := by
  simp [Section11AttendancePermitted, Section11SupportAttendancePermitted]

/-- Section 11(1)(b): subsection (1)(a) does not limit an independently
existing power to hear proceedings in camera. -/
example :
    Section11OtherCourtPowerPreserved
      { power := .hearInCamera
        powerExistsApartFromSection11 := True
        section11LimitsThatPower := False } := by
  simp [Section11OtherCourtPowerPreserved]

/-- Section 11(1)(b): the non-derogation also preserves an independent
power to exclude any person. -/
example :
    Section11OtherCourtPowerPreserved
      { power := .excludeAnyPerson
        powerExistsApartFromSection11 := True
        section11LimitsThatPower := False } := by
  simp [Section11OtherCourtPowerPreserved]

/-- Section 11(1)(b) negative: limiting an independently existing court
power is inconsistent with the statutory preservation. -/
example :
    ¬ Section11OtherCourtPowerPreserved
      { power := .excludeAnyPerson
        powerExistsApartFromSection11 := True
        section11LimitsThatPower := True } := by
  simp [Section11OtherCourtPowerPreserved]

/-- Section 13(1)(a): compliant service entails service on the person
affected, immediately and in the prescribed manner; actor and place are
restricted by their statutory inductive types. -/
example (f : Section13ServiceFacts)
    (h : Section13ServiceCompliant f) :
    f.documentServedOnPersonAffected ∧ f.serviceImmediate ∧ f.prescribedManner ∧
      (f.place = .residence →
        ∃ residence, f.residenceEvidence = some residence ∧ IsDvaResidence residence) := h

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

/-- U-076: s 15(2)(c) is formally preserved as a literal s 5B(6)
reference, while the enacted s 5B(6) subject is the removal/disabling order.
This records the mismatch without substituting s 5B(7). -/
example :
    Section15CostHeadLiteralCrossReference
        .providingInformationReferencedTo5B6 = some .subsection6 ∧
      Section15CostHeadDescribedOperation
        .providingInformationReferencedTo5B6 = some .informationProvision ∧
      Section5BSubsectionEnactedOperation .subsection6 =
        .removalOrDisabling :=
  section15_2c_literal_reference_is_5b6_but_description_is_information

/-- U-076: s 15(2)(d) is formally preserved as a literal s 5B(7)
reference, while the enacted s 5B(7) subject is respondent notification. -/
example :
    Section15CostHeadLiteralCrossReference
        .removalReferencedTo5B7 = some .subsection7 ∧
      Section15CostHeadDescribedOperation
        .removalReferencedTo5B7 = some .removalOrDisabling ∧
      Section5BSubsectionEnactedOperation .subsection7 =
        .respondentNotification :=
  section15_2d_literal_reference_is_5b7_but_description_is_removal

/-- The two s 15(2) subject/reference mismatches are explicit proof
results, not a silent repair or an inferred legal interpretation. -/
example :
    ¬ Section15CostHeadReferenceMatchesDescribedOperation
      .providingInformationReferencedTo5B6 :=
  section15_2c_reference_description_mismatch

example :
    ¬ Section15CostHeadReferenceMatchesDescribedOperation
      .removalReferencedTo5B7 :=
  section15_2d_reference_description_mismatch

/-- The s 15(2)(b) reference to s 5B(1)(b) does match the information-to-
court subject matter and is not part of U-076. -/
example :
    Section15CostHeadReferenceMatchesDescribedOperation
      .obtainingInformationUnder5B1B :=
  section15_2b_reference_matches_information_subject

/-- Section 15(2): a final order always requires a respondent costs
order, while each enumerated head is included when costs under that head
were incurred. -/
example (f : Section15MandatoryFinalOrderCosts)
    (hFinal : f.finalProtectionOrderIssued)
    (h : Section15MandatoryCostsDuty f) :
    f.costsOrderAgainstRespondent ∧
      (f.processAndDocumentServiceCostsIncurred →
        f.processAndDocumentServiceCostsIncluded) ∧
      (f.section5B_1_bInformationCostsIncurred →
        f.section5B_1_bInformationCostsIncluded) ∧
      (f.section5B_6ReferencedCostsIncurred →
        f.section5B_6ReferencedCostsIncluded) ∧
      (f.section5B_7ReferencedCostsIncurred →
        f.section5B_7ReferencedCostsIncluded) :=
  h hFinal

/-- Section 15(2): the mandatory order remains required even where none of
the four enumerated cost heads was incurred. -/
example :
    Section15MandatoryCostsDuty
      { finalProtectionOrderIssued := True
        costsOrderAgainstRespondent := True
        processAndDocumentServiceCostsIncurred := False
        processAndDocumentServiceCostsIncluded := False
        section5B_1_bInformationCostsIncurred := False
        section5B_1_bInformationCostsIncluded := False
        section5B_6ReferencedCostsIncurred := False
        section5B_6ReferencedCostsIncluded := False
        section5B_7ReferencedCostsIncurred := False
        section5B_7ReferencedCostsIncluded := False } := by
  simp [Section15MandatoryCostsDuty]

/-- Section 15(2): incurred service costs cannot be omitted from the
mandatory respondent costs order. -/
example :
    ¬ Section15MandatoryCostsDuty
      { finalProtectionOrderIssued := True
        costsOrderAgainstRespondent := True
        processAndDocumentServiceCostsIncurred := True
        processAndDocumentServiceCostsIncluded := False
        section5B_1_bInformationCostsIncurred := False
        section5B_1_bInformationCostsIncluded := False
        section5B_6ReferencedCostsIncurred := False
        section5B_6ReferencedCostsIncluded := False
        section5B_7ReferencedCostsIncurred := False
        section5B_7ReferencedCostsIncluded := False } := by
  simp [Section15MandatoryCostsDuty]

/-- Section 15(2): incurred costs in one head are included without
inventing costs in the other statutory heads. -/
example :
    Section15MandatoryCostsDuty
      { finalProtectionOrderIssued := True
        costsOrderAgainstRespondent := True
        processAndDocumentServiceCostsIncurred := True
        processAndDocumentServiceCostsIncluded := True
        section5B_1_bInformationCostsIncurred := False
        section5B_1_bInformationCostsIncluded := False
        section5B_6ReferencedCostsIncurred := False
        section5B_6ReferencedCostsIncluded := False
        section5B_7ReferencedCostsIncurred := False
        section5B_7ReferencedCostsIncluded := False } := by
  simp [Section15MandatoryCostsDuty]

/-- Section 15(2): a final order cannot omit the mandatory respondent
costs order, even if no enumerated expenses were incurred. -/
example :
    ¬ Section15MandatoryCostsDuty
      { finalProtectionOrderIssued := True
        costsOrderAgainstRespondent := False
        processAndDocumentServiceCostsIncurred := False
        processAndDocumentServiceCostsIncluded := False
        section5B_1_bInformationCostsIncurred := False
        section5B_1_bInformationCostsIncluded := False
        section5B_6ReferencedCostsIncurred := False
        section5B_6ReferencedCostsIncluded := False
        section5B_7ReferencedCostsIncurred := False
        section5B_7ReferencedCostsIncluded := False } := by
  simp [Section15MandatoryCostsDuty]

/-- Section 15(2): the mandatory costs order is attributed to the
same respondent named in the final protection order. -/
example : Section15MandatoryCostsRespondentLinkedCompliant
    { facts := {
        finalProtectionOrderIssued := True
        costsOrderAgainstRespondent := True
        processAndDocumentServiceCostsIncurred := False
        processAndDocumentServiceCostsIncluded := False
        section5B_1_bInformationCostsIncurred := False
        section5B_1_bInformationCostsIncluded := False
        section5B_6ReferencedCostsIncurred := False
        section5B_6ReferencedCostsIncluded := False
        section5B_7ReferencedCostsIncurred := False
        section5B_7ReferencedCostsIncluded := False }
      finalOrderRespondentIdentity := 201
      costsOrderRespondentIdentity := some 201 } := by
  simp [Section15MandatoryCostsRespondentLinkedCompliant,
    Section15MandatoryCostsDuty]

/-- Section 15(2): a costs order against a different respondent does not
satisfy the mandatory order attached to the final protection order. -/
example : ¬ Section15MandatoryCostsRespondentLinkedCompliant
    { facts := {
        finalProtectionOrderIssued := True
        costsOrderAgainstRespondent := True
        processAndDocumentServiceCostsIncurred := False
        processAndDocumentServiceCostsIncluded := False
        section5B_1_bInformationCostsIncurred := False
        section5B_1_bInformationCostsIncluded := False
        section5B_6ReferencedCostsIncurred := False
        section5B_6ReferencedCostsIncluded := False
        section5B_7ReferencedCostsIncurred := False
        section5B_7ReferencedCostsIncluded := False }
      finalOrderRespondentIdentity := 201
      costsOrderRespondentIdentity := some 202 } := by
  simp [Section15MandatoryCostsRespondentLinkedCompliant,
    Section15MandatoryCostsDuty]

/-- Missing respondent identity cannot satisfy the costs-recipient link
when a final protection order has issued. -/
example : ¬ Section15MandatoryCostsRespondentLinkedCompliant
    { facts := {
        finalProtectionOrderIssued := True
        costsOrderAgainstRespondent := True
        processAndDocumentServiceCostsIncurred := False
        processAndDocumentServiceCostsIncluded := False
        section5B_1_bInformationCostsIncurred := False
        section5B_1_bInformationCostsIncluded := False
        section5B_6ReferencedCostsIncurred := False
        section5B_6ReferencedCostsIncluded := False
        section5B_7ReferencedCostsIncurred := False
        section5B_7ReferencedCostsIncluded := False }
      finalOrderRespondentIdentity := 201
      costsOrderRespondentIdentity := none } := by
  simp [Section15MandatoryCostsRespondentLinkedCompliant,
    Section15MandatoryCostsDuty]

/-- Section 16: both incorporated appeal/review regimes apply to any
proceeding under the Act; an appeal need not already have been instituted. -/
example (f : Section16AppealReviewFacts)
    (hProceeding : f.proceedingUnderDomesticViolenceAct)
    (h : Section16ExternalProcedureInterface f) :
    f.magistratesCourtsActAppealReviewProvisionsApply ∧
      f.superiorCourtsActAppealReviewProvisionsApply :=
  h hProceeding

/-- Section 16: a DVA proceeding cannot omit the Magistrates' Courts Act
appeal/review provisions from the statutory interface. -/
example :
    ¬ Section16ExternalProcedureInterface
      { proceedingUnderDomesticViolenceAct := True
        magistratesCourtsActAppealReviewProvisionsApply := False
        superiorCourtsActAppealReviewProvisionsApply := True } := by
  simp [Section16ExternalProcedureInterface]

/-- Section 16: a DVA proceeding cannot omit the Superior Courts Act
appeal/review provisions from the statutory interface. -/
example :
    ¬ Section16ExternalProcedureInterface
      { proceedingUnderDomesticViolenceAct := True
        magistratesCourtsActAppealReviewProvisionsApply := True
        superiorCourtsActAppealReviewProvisionsApply := False } := by
  simp [Section16ExternalProcedureInterface]

/-- Section 16 does not impose this DVA-specific incorporation predicate
on proceedings that are not proceedings under the Act. -/
example :
    Section16ExternalProcedureInterface
      { proceedingUnderDomesticViolenceAct := False
        magistratesCourtsActAppealReviewProvisionsApply := False
        superiorCourtsActAppealReviewProvisionsApply := False } := by
  simp [Section16ExternalProcedureInterface]


/-- Original s 16 incorporated the Magistrates' Courts Act and the
Supreme Court Act 1959. -/
example (f : Section16VersionedAppealReviewFacts)
    (hDate : f.date = ⟨2023,4,13⟩)
    (hMagistrates : f.magistratesCourtsActAppealReviewProvisionsApply)
    (hSupreme : f.supremeCourtAct1959AppealReviewProvisionsApply) :
    Section16VersionedExternalProcedureInterface f :=
  section16_original_version_references_supreme_court_act
    f hDate hMagistrates hSupreme

/-- From 14 April 2023, substituted s 16 incorporates the Superior Courts
Act 2013 while retaining the Magistrates' Courts Act reference. -/
example (f : Section16VersionedAppealReviewFacts)
    (hDate : f.date = ⟨2023,4,14⟩)
    (hMagistrates : f.magistratesCourtsActAppealReviewProvisionsApply)
    (hSuperior : f.superiorCourtsAct2013AppealReviewProvisionsApply) :
    Section16VersionedExternalProcedureInterface f :=
  section16_amended_version_references_superior_courts_act
    f hDate hMagistrates hSuperior

/-- A post-commencement DVA proceeding cannot omit the substituted
Superior Courts Act reference. -/
example (f : Section16VersionedAppealReviewFacts)
    (hDate : f.date = ⟨2023,4,14⟩)
    (hProceeding : f.proceedingUnderDomesticViolenceAct)
    (hNoSuperior : ¬ f.superiorCourtsAct2013AppealReviewProvisionsApply) :
    ¬ Section16VersionedExternalProcedureInterface f :=
  section16_amended_version_requires_superior_courts_reference
    f hDate hProceeding hNoSuperior

/-- Section 17(1)(d): either the specified affidavit or a declaration
relating to any Act application, plus material falsity and wilfulness. -/
example (f : Section17FalseStatementFacts)
    (h : Section17FalseStatementOffenceCommitted f) :
    (f.affidavitUnderSection8_4_a ∨
      f.declarationRelatingToAnyApplicationUnderAct) ∧
      f.falseInMaterialRespect ∧ f.madeWilfully := h

/-- Current s 17(1)(d): the section 8(4)(a) affidavit route independently
satisfies the document limb when material falsity and wilfulness are present. -/
example :
    Section17FalseStatementOffenceCommitted
      { affidavitUnderSection8_4_a := True
        declarationRelatingToAnyApplicationUnderAct := False
        falseInMaterialRespect := True
        madeWilfully := True } := by
  simp [Section17FalseStatementOffenceCommitted]

/-- Current s 17(1)(d): a declaration relating to any application under the
Act is an independent alternative to the specified affidavit. -/
example :
    Section17FalseStatementOffenceCommitted
      { affidavitUnderSection8_4_a := False
        declarationRelatingToAnyApplicationUnderAct := True
        falseInMaterialRespect := True
        madeWilfully := True } := by
  simp [Section17FalseStatementOffenceCommitted]

/-- A declaration outside an application under the Act does not satisfy the
document limb merely because it is false and wilful. -/
example :
    ¬ Section17FalseStatementOffenceCommitted
      { affidavitUnderSection8_4_a := False
        declarationRelatingToAnyApplicationUnderAct := False
        falseInMaterialRespect := True
        madeWilfully := True } := by
  simp [Section17FalseStatementOffenceCommitted]

/-- Material falsity without wilfulness does not satisfy s 17(1)(d). -/
example :
    ¬ Section17FalseStatementOffenceCommitted
      { affidavitUnderSection8_4_a := False
        declarationRelatingToAnyApplicationUnderAct := True
        falseInMaterialRespect := True
        madeWilfully := False } := by
  simp [Section17FalseStatementOffenceCommitted]

/-- Wilfulness does not dispense with the requirement that the statement
be false in a material respect. -/
example :
    ¬ Section17FalseStatementOffenceCommitted
      { affidavitUnderSection8_4_a := True
        declarationRelatingToAnyApplicationUnderAct := False
        falseInMaterialRespect := False
        madeWilfully := True } := by
  simp [Section17FalseStatementOffenceCommitted]

/-! ## Section 17(1)(b)-(c): incorporated publication offence elements -/

/-- Section 17(1)(b): publication must both occur and be capable of
identifying a party; identity-revealing content without publication is
insufficient. -/
example :
    ¬ Section17Subsection1OffenceCommitted
      { offence := .identityRevealingPublicationUnderSection11_2_a
        contravenesSection7ProhibitionConditionObligationOrOrder := False
        publicationMayIdentifyParty := True
        publicationOccurs := False
        courtDirectionUnderSection11_2_bIssued := False
        failsToComplyWithCourtPublicationDirection := False
        affidavitMadeUnderSection8_4_a := False
        declarationRelatingToAnyApplicationUnderAct := False
        statementFalseInMaterialRespect := False
        statementMadeWilfully := False } := by
  simp [Section17Subsection1OffenceCommitted]

/-- Section 17(1)(b): a publication that cannot identify a party does not
satisfy the identity-publication offence. -/
example :
    ¬ Section17Subsection1OffenceCommitted
      { offence := .identityRevealingPublicationUnderSection11_2_a
        contravenesSection7ProhibitionConditionObligationOrOrder := False
        publicationMayIdentifyParty := False
        publicationOccurs := True
        courtDirectionUnderSection11_2_bIssued := False
        failsToComplyWithCourtPublicationDirection := False
        affidavitMadeUnderSection8_4_a := False
        declarationRelatingToAnyApplicationUnderAct := False
        statementFalseInMaterialRespect := False
        statementMadeWilfully := False } := by
  simp [Section17Subsection1OffenceCommitted]

/-- Section 17(1)(b): the offence is established when identity-revealing
publication occurs; no additional wilfulness field is imported into the
enacted paragraph's express elements. -/
example :
    Section17Subsection1OffenceCommitted
      { offence := .identityRevealingPublicationUnderSection11_2_a
        contravenesSection7ProhibitionConditionObligationOrOrder := False
        publicationMayIdentifyParty := True
        publicationOccurs := True
        courtDirectionUnderSection11_2_bIssued := False
        failsToComplyWithCourtPublicationDirection := False
        affidavitMadeUnderSection8_4_a := False
        declarationRelatingToAnyApplicationUnderAct := False
        statementFalseInMaterialRespect := False
        statementMadeWilfully := False } := by
  simp [Section17Subsection1OffenceCommitted]

/-- Section 17(1)(c): non-compliance is not an offence under this paragraph
unless a court direction under s 11(2)(b) was issued. -/
example :
    ¬ Section17Subsection1OffenceCommitted
      { offence := .failureToComplyWithSection11_2_bDirection
        contravenesSection7ProhibitionConditionObligationOrOrder := False
        publicationMayIdentifyParty := False
        publicationOccurs := False
        courtDirectionUnderSection11_2_bIssued := False
        failsToComplyWithCourtPublicationDirection := True
        affidavitMadeUnderSection8_4_a := False
        declarationRelatingToAnyApplicationUnderAct := False
        statementFalseInMaterialRespect := False
        statementMadeWilfully := False } := by
  simp [Section17Subsection1OffenceCommitted]

/-- Section 17(1)(c): an issued direction that is complied with does not
satisfy the failure-to-comply offence. -/
example :
    ¬ Section17Subsection1OffenceCommitted
      { offence := .failureToComplyWithSection11_2_bDirection
        contravenesSection7ProhibitionConditionObligationOrOrder := False
        publicationMayIdentifyParty := False
        publicationOccurs := False
        courtDirectionUnderSection11_2_bIssued := True
        failsToComplyWithCourtPublicationDirection := False
        affidavitMadeUnderSection8_4_a := False
        declarationRelatingToAnyApplicationUnderAct := False
        statementFalseInMaterialRespect := False
        statementMadeWilfully := False } := by
  simp [Section17Subsection1OffenceCommitted]

/-- Section 17(1)(c): the offence requires both an issued s 11(2)(b)
direction and failure to comply with it. -/
example :
    Section17Subsection1OffenceCommitted
      { offence := .failureToComplyWithSection11_2_bDirection
        contravenesSection7ProhibitionConditionObligationOrOrder := False
        publicationMayIdentifyParty := False
        publicationOccurs := False
        courtDirectionUnderSection11_2_bIssued := True
        failsToComplyWithCourtPublicationDirection := True
        affidavitMadeUnderSection8_4_a := False
        declarationRelatingToAnyApplicationUnderAct := False
        statementFalseInMaterialRespect := False
        statementMadeWilfully := False } := by
  simp [Section17Subsection1OffenceCommitted]

/-- Section 17(4): the penalty interface reuses the complete section
2B failure predicate, including the adult reporter and residual-route gates. -/
example (f : Section17AdultReportingOffenceFacts)
    (h : Section17AdultReportingOffenceCommitted f) :
    Section2BFailureOffence f.reportingFacts :=
  section17_4_offence_projects_to_section2b_failure f h

/-- Section 17(4): a report outside the section 2B epistemic trigger cannot
become an offence merely by passing an abstract omission flag. -/
example (f : Section17AdultReportingOffenceFacts)
    (hNoTrigger :
      ¬ Section2BReportingEpistemicTrigger f.reportingFacts) :
    ¬ Section17AdultReportingOffenceCommitted f := by
  intro h
  exact hNoTrigger (h.2.2.1)

/-- Section 17(4): a completed report cannot satisfy the offence's
failure-to-report element. -/
example (f : Section17AdultReportingOffenceFacts)
    (hReported : f.reportingFacts.reportMadeAsSoonAsPossible) :
    ¬ Section17AdultReportingOffenceCommitted f := by
  intro h
  exact h.2.2.2 hReported

/-- Section 19(2)(c): regulations cannot create this offence unless they
expressly provide for it. -/
example (f : Section19RegulationOffenceFacts)
    (h : Section19RegulationOffenceCommitted f) :
    f.regulationExpresslyCreatesOffence ∧
      f.personContravenesProvisionOrFailsToComply := h

/-- Section 19(2)(a): submission is a precondition to Gazette
publication, rather than a precondition to drafting or making alone. -/
example (f : Section19RegulationMakingFacts)
    (hGazette : f.gazettePublicationOccurs)
    (h : Section19RegulationMakingCompliant f) :
    f.regulationMade ∧ f.submittedToParliamentBeforeGazettePublication :=
  h.1 hGazette

/-- Section 19(2)(b): Finance consultation is required where a regulation
is made and may result in State expenditure. -/
example (f : Section19RegulationMakingFacts)
    (hMade : f.regulationMade)
    (hExpenditure : f.mayResultInStateExpenditure)
    (h : Section19RegulationMakingCompliant f) :
    f.financeConsultationOccurred :=
  h.2 ⟨hMade, hExpenditure⟩

/-- Section 21(2): a legacy application is deemed under the DVA only
when it originated under the predecessor Act and remained pending at DVA
commencement. -/
example (f : Section21TransitionSavingsFacts)
    (hLegacy : f.matter = .application ∧
      f.madeInstitutedOrGrantedUnderPreventionFamilyViolenceAct)
    (hPending : f.pendingAtCommencementOfDomesticViolenceAct)
    (h : Section21TransitionSavingsRule f) :
    f.deemedMadeInstitutedOrGrantedUnderDomesticViolenceAct :=
  h ⟨hLegacy.2, hPending⟩

/-- Section 17 penalty ceilings remain maxima and preserve the first versus
subsequent conviction distinction for section 17(1)(a). -/
example :
    (Section17_1_aPenalty .firstConviction).imprisonmentMonths = 60 ∧
      (Section17_1_aPenalty .secondOrSubsequentConviction).imprisonmentMonths = 120 := by
  decide


/-- Section 17(3)'s enacted Gazette reference is recorded as s 5B(1)(a)-(d). -/
example :
    section17_3EnactedCrossReferences =
      [.section5B_1_a, .section5B_1_b, .section5B_1_c, .section5B_1_d] :=
  section17_3_enacted_reference_is_section5B_1

/-- The offence-creating paragraphs are separately located at s 5B(11)(a)-(d);
the model does not silently rewrite the s 17(3) reference. -/
example :
    section5BProviderOffenceReferences =
      [.section5B_11_a, .section5B_11_b, .section5B_11_c, .section5B_11_d] :=
  section5B_provider_offences_are_section5B_11

/-- Original s 17(1)(a) had a single five-year maximum, without the
later first/repeat conviction distinction. -/
example :
    Section17VersionedPenaltyAllowed {
      offenceDate := ⟨2023,4,13⟩
      paragraph := .paragraphA
      convictionHistory := .secondOrSubsequentConviction
      penalty := ⟨60,true,true,true⟩ } := by
  simp [Section17VersionedPenaltyAllowed, Section17PenaltyMatches, Section17OriginalPenaltyForParagraph,
    Section17AmendedPenaltyForParagraph, Section17_1_aPenalty,
    Section17_1_b_to_dPenalty, Section17PenaltyMatches, LegalDateBefore]

/-- Original s 17(1)(b)-(d) had a single two-year maximum. -/
example :
    Section17VersionedPenaltyAllowed {
      offenceDate := ⟨2023,4,13⟩
      paragraph := .paragraphD
      convictionHistory := .secondOrSubsequentConviction
      penalty := ⟨24,true,true,true⟩ } := by
  simp [Section17VersionedPenaltyAllowed, Section17PenaltyMatches, Section17OriginalPenaltyForParagraph,
    Section17AmendedPenaltyForParagraph, Section17_1_aPenalty,
    Section17_1_b_to_dPenalty, Section17PenaltyMatches, LegalDateBefore]

/-- Under amended s 17(1)(a), a second or subsequent conviction carries a
ten-year maximum; the amended repeat band does not state a combined fine
and imprisonment option. -/
example :
    Section17VersionedPenaltyAllowed {
      offenceDate := ⟨2023,4,14⟩
      paragraph := .paragraphA
      convictionHistory := .secondOrSubsequentConviction
      penalty := ⟨120,true,true,false⟩ } := by
  simp [Section17VersionedPenaltyAllowed, Section17PenaltyMatches, Section17OriginalPenaltyForParagraph,
    Section17AmendedPenaltyForParagraph, Section17_1_aPenalty,
    Section17_1_b_to_dPenalty, Section17PenaltyMatches, LegalDateBefore]

/-- Under amended s 17(1)(b)-(d), a second or subsequent conviction carries
a four-year maximum, with fine, imprisonment or both. -/
example :
    Section17VersionedPenaltyAllowed {
      offenceDate := ⟨2023,4,14⟩
      paragraph := .paragraphC
      convictionHistory := .secondOrSubsequentConviction
      penalty := ⟨48,true,true,true⟩ } := by
  simp [Section17VersionedPenaltyAllowed, Section17PenaltyMatches, Section17OriginalPenaltyForParagraph,
    Section17AmendedPenaltyForParagraph, Section17_1_aPenalty,
    Section17_1_b_to_dPenalty, Section17PenaltyMatches, LegalDateBefore]

/-- Original paragraph (d) of the unnumbered s 17 is limited to the s 8(4)(a) affidavit route and
retains the materiality and wilfulness requirements. -/
example (f : Section17OriginalFalseStatementFacts)
    (hDate : f.conductDate = ⟨2023,4,13⟩)
    (hAffidavit : f.affidavitUnderSection8_4_a)
    (hFalse : f.falseInMaterialRespect)
    (hWilful : f.madeWilfully) :
    Section17OriginalFalseStatementOffenceCommitted f :=
  section17_original_false_statement_affidavit_route
    f hDate hAffidavit hFalse hWilful

/-- The Act 14/2021 inserted s 17(2)-(4) offence/penalty regimes are not
backdated before 14 April 2023. -/
example :
    ¬ Section17Subsections2to4Applicable ⟨2023,4,13⟩ :=
  section17_amended_subsections_2_to_4_not_backdated
    ⟨2023,4,13⟩ rfl

/-- The Act 14/2021 inserted s 17(2)-(4) regimes apply from 14 April 2023. -/
example :
    Section17Subsections2to4Applicable ⟨2023,4,14⟩ :=
  section17_amended_subsections_2_to_4_applicable
    ⟨2023,4,14⟩ rfl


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
    f.informationFurnishedToCourtAtHour ≤ f.respondentNotifiedAtHour ∧
      f.respondentNotifiedAtHour ≤
        f.informationFurnishedToCourtAtHour + 48 ∧
      f.electronicCommunicationUsed ∧
      f.informationProvidedToCourtDisclosed ∧
      f.directionReferenceNumberIncluded ∧ f.issuingCourtAddressIncluded := h

/-- Regression: notification before the provider furnishes the information
cannot satisfy the s 5B(7) post-furnishing duty. -/
example (f : Section5BRespondentNotification)
    (tooEarly :
      f.respondentNotifiedAtHour < f.informationFurnishedToCourtAtHour) :
    ¬ Section5BRespondentNotificationCompliant f := by
  intro h
  exact (Nat.not_lt_of_ge h.1) tooEarly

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
  exact h.2


/-- Topic 8(6)–(7): reports received by the Service are taken seriously
and not turned away. Paragraph 8(8)–(9) dispatch remains separately
triggered by the specified telephone/third-party in-person modes. -/
example :
    NIComplaintReceptionCompliant
      { reportReceivedByCSCOrMember := True,
        reportTreatedSeriously := True,
        noComplainantTurnedAway := True } ∧
    ¬ NIComplaintReceptionCompliant
      { reportReceivedByCSCOrMember := True,
        reportTreatedSeriously := True,
        noComplainantTurnedAway := False } := by
  constructor <;> simp [NIComplaintReceptionCompliant]
/-- A criminal-charge/docket obligation is deliberately not folded into
this reception predicate; it is modelled separately under topic 11. -/
example :
    NIComplaintReceptionCompliant
      { reportReceivedByCSCOrMember := True,
        reportTreatedSeriously := True,
        noComplainantTurnedAway := True } := by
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

/-- A station-reported incident and an attended complainant have distinct
508(b)/508(a) triggers; receipt of orders and breach reports creates new
register entries even if a prior entry exists. -/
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

/-- No incident-register action is imposed by these topic 16 triggers when
none of the specified reporting/attendance/order/breach events occurred. -/
example :
    NIIncidentRegisterEntryCompliant
      { incidentReportedToPoliceStation := False
        stationCommanderEnsuresRegisterAccuracy := False
        SAPS508bEntryMade := False
        complainantAttendedTo := False
        SAPS508aCompleted := False
        priorEntryExists := False
        newSAPS508bEntryMadeForAttendance := False
        allColumnsCompletedForAttendance := False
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

/-- Municipal-police first reporting requires a copy request, source-copy
retrieval if needed, red-ink entry, Column 6 serial and CAS docket. -/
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

/-- If the municipal SAPS 508(a) is unavailable, failure to contact the
municipal office defeats the transfer procedure. -/
example :
    ¬ NIMunicipalPoliceIncidentTransferCompliant
      { complainantLaysChargeAfterMunicipalPoliceReport := True
        copyRequestedFromComplainant := True
        municipalSAPS508aCopyAvailable := False
        copyObtained := False
        municipalOfficeContactedForCopy := False
        incidentEnteredInRedInk := True
        municipalMonthlySerialRecordedInColumn6 := True
        docketOpenedAndRegisteredOnCAS := True } := by
  simp [NIMunicipalPoliceIncidentTransferCompliant]

/-- Topic 16(4): no-charge/no-arrest reasons are recorded in both books;
the same file-control predicate preserves the monthly SAPS 508(a) file,
the separate 39/4/3/1 document file, SAPS 264 and disposal conditions. -/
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
        filesDisposed := True
        disposalAuthorisedByApprovedSchedule := True } := by
  simp [NIIncidentFileControlCompliant]

/-- The clerk forwards certified protection-order and warrant copies to
the complainant's chosen CSC; inspection levels retain their own external
prescripts. -/
example :
    NIClerkCertifiedCopyDistributionCompliant
      { certifiedProtectionOrderIssued := True
        certifiedWarrantOfArrestIssued := True
        complainantChoiceOfCommunityServiceCentreKnown := True
        certifiedCopiesForwardedToChosenCommunityServiceCentre := True } ∧
    NIIncidentRecordInspectionCompliant
      { domesticViolenceRecordsExist := True
        firstLevelInspectionConducted := True
        StandingOrderGeneral301Followed := True
        StandingOrderGeneral256Followed := True
        secondLevelInspectionConducted := True
        NationalInstruction2Of2015Followed := True
        NationalInstruction13Of2016Followed := True
        provincialInspectionConducted := True
        StandingOrderGeneral225Followed := True } := by
  constructor <;> simp [NIClerkCertifiedCopyDistributionCompliant,
    NIIncidentRecordInspectionCompliant]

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
        provincialOfficeInformedCommissionerOfSecretariatStatus := True,
        exemptionGrantedByCivilianSecretariat := True } ∧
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
        provincialOfficeInformedCommissionerOfSecretariatStatus := False,
        exemptionGrantedByCivilianSecretariat := False } := by
  constructor <;> simp [NIExemptionApplicationCompliant]

/-- A failure to comply requires disciplinary proceedings unless the
Civilian Secretariat has granted the prescribed exemption. -/
example :
    NIMisconductDisciplineCompliant
      { memberFailedActOrInstructionObligation := True
        misconductAllegationMade := True
        allegationInvestigatedAndFinalisedAsSoonAsPossible := True
        memberCommanderInstitutedDisciplinaryProceedings := True
        exemptionGrantedByCivilianSecretariat := False } ∧
    NIMisconductDisciplineCompliant
      { memberFailedActOrInstructionObligation := True
        misconductAllegationMade := True
        allegationInvestigatedAndFinalisedAsSoonAsPossible := True
        memberCommanderInstitutedDisciplinaryProceedings := False
        exemptionGrantedByCivilianSecretariat := True } ∧
    ¬ NIMisconductDisciplineCompliant
      { memberFailedActOrInstructionObligation := True
        misconductAllegationMade := True
        allegationInvestigatedAndFinalisedAsSoonAsPossible := True
        memberCommanderInstitutedDisciplinaryProceedings := False
        exemptionGrantedByCivilianSecretariat := False } := by
  constructor
  · simp [NIMisconductDisciplineCompliant]
  constructor <;> simp [NIMisconductDisciplineCompliant]

/-- A granted exemption is accepted as the alternative to discipline only
when its commander/district/provincial application chain is compliant. -/
example :
    NIMisconductResolutionCompliant
      { memberFailedActOrInstructionObligation := True
        misconductAllegationMade := True
        allegationInvestigatedAndFinalisedAsSoonAsPossible := True
        memberCommanderInstitutedDisciplinaryProceedings := False
        exemptionGrantedByCivilianSecretariat := True }
      { commanderOfDefaultingMember := True
        commanderConsidersNoDisciplineShouldBeInstituted := True
        exemptionApplicationSentToCivilianSecretariat := True
        fullReportWithReasonsAttached := True
        occurrenceBookEntryAttachedWhereApplicable := True
        pocketBookEntryAttachedWhereApplicable := True
        arrestWarrantAttachedWhereApplicable := True
        investigatingOfficerStatementAttachedWhereDocketOpened := True
        complainantStatementAttachedWhereApplicable := True
        applicationForwardedToDistrictWithin30DaysOfComplaint := True
        districtCommissionerAgreesNoDiscipline := True
        districtSubmissionToProvincialCommissionerWithin14Days := True
        provincialCommissionerAgreesNoDiscipline := True
        provincialCommissionerImmediatelySubmitsToProvincialSecretariat := True
        noSecretariatResponseWithin30Days := False
        provincialOfficeInformedCommissionerOfSecretariatStatus := False
        exemptionGrantedByCivilianSecretariat := True } := by
  simp [NIMisconductResolutionCompliant, NIMisconductDisciplineCompliant,
    NIExemptionApplicationCompliant]

/-- A purported exemption without the district/provincial approval chain
cannot displace the disciplinary duty. -/
example :
    ¬ NIMisconductResolutionCompliant
      { memberFailedActOrInstructionObligation := True
        misconductAllegationMade := True
        allegationInvestigatedAndFinalisedAsSoonAsPossible := True
        memberCommanderInstitutedDisciplinaryProceedings := False
        exemptionGrantedByCivilianSecretariat := True }
      { commanderOfDefaultingMember := True
        commanderConsidersNoDisciplineShouldBeInstituted := True
        exemptionApplicationSentToCivilianSecretariat := True
        fullReportWithReasonsAttached := True
        occurrenceBookEntryAttachedWhereApplicable := True
        pocketBookEntryAttachedWhereApplicable := True
        arrestWarrantAttachedWhereApplicable := True
        investigatingOfficerStatementAttachedWhereDocketOpened := True
        complainantStatementAttachedWhereApplicable := True
        applicationForwardedToDistrictWithin30DaysOfComplaint := True
        districtCommissionerAgreesNoDiscipline := False
        districtSubmissionToProvincialCommissionerWithin14Days := False
        provincialCommissionerAgreesNoDiscipline := False
        provincialCommissionerImmediatelySubmitsToProvincialSecretariat := False
        noSecretariatResponseWithin30Days := False
        provincialOfficeInformedCommissionerOfSecretariatStatus := False
        exemptionGrantedByCivilianSecretariat := True } := by
  simp [NIMisconductResolutionCompliant, NIMisconductDisciplineCompliant,
    NIExemptionApplicationCompliant]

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

/-- Topic 20(2)–(3): once another member is alleged to be the respondent,
the attending member's report to the commander is the event that starts the
separate SAPS 508(c) reporting clock. -/
example :
    ¬ NI508cMemberRespondentReportingCompliant
      { anotherMemberAllegedRespondent := True,
        attendingMemberPocketBookEntryMade := True,
        attendingMemberReportedToCommander := True,
        attendingMemberCommanderInformed := False,
        SAPS508cCompleted := False,
        SAPS508cForwardedToRespondentMemberCommander := False,
        SAPS508cForwardedWithin48HoursOfBeingInformed := False,
        respondentMemberCommanderReceived508c := False,
        copiesForwardedWithin48HoursOfReceipt := False,
        copyToProvincialHeadVisiblePolicing := False,
        copyToProvincialHeadDisciplineManagement := False,
        copyToProvincialHeadHealthAndWellness := False,
        copyToRelevantDistrictCommissioner := False } := by
  simp [NI508cMemberRespondentReportingCompliant]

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

/-- Topic 21(1): the provincial commissioner must ensure commander
action after a National Instruction contravention; where a criminal charge
is applicable, that action must also be ensured and taken. -/
example :
    NIProvincialImplementationOversightCompliant
      { provincialCommissionerMonitorsCompliance := True
        memberContraventionOfInstructionIdentified := True
        provincialCommissionerEnsuresCommanderInstitutesDisciplinarySteps := True
        commanderInstitutedDisciplinarySteps := True
        criminalChargeApplicable := True
        provincialCommissionerEnsuresCommanderInstitutesCriminalCharge := True
        commanderInstitutedCriminalCharge := True } := by
  simp [NIProvincialImplementationOversightCompliant]

/-- Topic 21(1) negative: a commander acting without the Provincial
Commissioner's required oversight/ensuring action is not sufficient. -/
example :
    ¬ NIProvincialImplementationOversightCompliant
      { provincialCommissionerMonitorsCompliance := True
        memberContraventionOfInstructionIdentified := True
        provincialCommissionerEnsuresCommanderInstitutesDisciplinarySteps := False
        commanderInstitutedDisciplinarySteps := True
        criminalChargeApplicable := False
        provincialCommissionerEnsuresCommanderInstitutesCriminalCharge := False
        commanderInstitutedCriminalCharge := False } := by
  simp [NIProvincialImplementationOversightCompliant]

/-- Topic 21(1) boundary: where no criminal charge is applicable, the
criminal-charge action is not imposed as an additional condition. -/
example :
    NIProvincialImplementationOversightCompliant
      { provincialCommissionerMonitorsCompliance := True
        memberContraventionOfInstructionIdentified := True
        provincialCommissionerEnsuresCommanderInstitutesDisciplinarySteps := True
        commanderInstitutedDisciplinarySteps := True
        criminalChargeApplicable := False
        provincialCommissionerEnsuresCommanderInstitutesCriminalCharge := False
        commanderInstitutedCriminalCharge := False } := by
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
        directoryUpdatedAtLeastEverySixMonths := True } ∧
    NIStationSupportDirectoryCompliant
      { liaisedWithDepartmentOfSocialDevelopment := True,
        liaisedWithCommunityPoliceForum := True,
        liaisedWithOtherRelevantLocalInstitutions := True,
        willingAndAbleSupportOrganisationsIdentified := False,
        servicesRenderedByEachOrganisationRecorded := False,
        afterHoursWeekendHolidayAvailabilityRecorded := False,
        freeOrFeeBasisRecorded := False,
        organisationContactParticularsRecorded := False,
        hospitalsAmbulanceServicesAndMedicalPractitionersIncluded := True,
        directoryCompiled := True,
        originalDirectoryKeptByStationCommander := True,
        directoryUpdatedAtLeastEverySixMonths := True } ∧
    ¬ NIStationSupportDirectoryCompliant
      { liaisedWithDepartmentOfSocialDevelopment := True,
        liaisedWithCommunityPoliceForum := True,
        liaisedWithOtherRelevantLocalInstitutions := True,
        willingAndAbleSupportOrganisationsIdentified := False,
        servicesRenderedByEachOrganisationRecorded := False,
        afterHoursWeekendHolidayAvailabilityRecorded := False,
        freeOrFeeBasisRecorded := False,
        organisationContactParticularsRecorded := False,
        hospitalsAmbulanceServicesAndMedicalPractitionersIncluded := False,
        directoryCompiled := True,
        originalDirectoryKeptByStationCommander := True,
        directoryUpdatedAtLeastEverySixMonths := True } := by
  constructor
  · simp [NIStationSupportDirectoryCompliant]
  constructor
  · simp [NIStationSupportDirectoryCompliant]
  · simp [NIStationSupportDirectoryCompliant]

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
        additionalStationSpecificTreatmentMatterDeemedNecessary := False,
        correspondingAdditionalStationOrderIncluded := False } ∧
    NIStationOrdersCompliant
      { stationOrdersIssued := True,
        complainantMustBeInformedOfListedServices := True,
        methodOfInformingComplainantSpecified := True,
        assistanceStepsOnRequestSpecified := True,
        medicalTreatmentAccessStepsSpecified := True,
        additionalStationSpecificTreatmentMatterDeemedNecessary := True,
        correspondingAdditionalStationOrderIncluded := True } ∧
    ¬ NIStationOrdersCompliant
      { stationOrdersIssued := True,
        complainantMustBeInformedOfListedServices := True,
        methodOfInformingComplainantSpecified := True,
        assistanceStepsOnRequestSpecified := True,
        medicalTreatmentAccessStepsSpecified := True,
        additionalStationSpecificTreatmentMatterDeemedNecessary := True,
        correspondingAdditionalStationOrderIncluded := False } ∧
    ¬ NIStationOrdersCompliant
      { stationOrdersIssued := False,
        complainantMustBeInformedOfListedServices := True,
        methodOfInformingComplainantSpecified := True,
        assistanceStepsOnRequestSpecified := True,
        medicalTreatmentAccessStepsSpecified := True,
        additionalStationSpecificTreatmentMatterDeemedNecessary := False,
        correspondingAdditionalStationOrderIncluded := False } ∧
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
        endeavourMadeToObtainSufficientIncidentInformation := True,
        vehicleDispatchedWithoutUnreasonableDelay := True,
        appropriateRadioControlUnitOrStationUsed := True,
        crewInformedOfViolenceOrThreat := True,
        crewInformedOfComplainantIdentity := True,
        crewInformedWhetherRespondentHasFirearm := True,
        complainantReportsInPersonAtCSC := True,
        paragraph9_2_a_to_dStepsTaken := True,
        incidentReportedToService := True,
        reportMadeToMember := True,
        personTreatedProfessionally := True,
        personReassuredReportTakenSeriouslyAndInvestigated := True,
        personTurnedAway := False } ∧
    ¬ NIComplaintIntakeDispatchCompliant
      { telephoneReportByComplainantOrOtherPerson := True,
        inPersonReportByOtherThanComplainantAtCSC := False,
        endeavourMadeToObtainSufficientIncidentInformation := True,
        vehicleDispatchedWithoutUnreasonableDelay := True,
        appropriateRadioControlUnitOrStationUsed := True,
        crewInformedOfViolenceOrThreat := True,
        crewInformedOfComplainantIdentity := True,
        crewInformedWhetherRespondentHasFirearm := False,
        complainantReportsInPersonAtCSC := True,
        paragraph9_2_a_to_dStepsTaken := True,
        incidentReportedToService := True,
        reportMadeToMember := True,
        personTreatedProfessionally := True,
        personReassuredReportTakenSeriouslyAndInvestigated := True,
        personTurnedAway := False } := by
  constructor <;> simp [NIComplaintIntakeDispatchCompliant]

/-- The no-turn-away rule applies to every report to the Service, but
does not itself force the specialised telephone/third-party dispatch
route where that route's trigger is absent. -/
example :
    NIComplaintIntakeDispatchCompliant
      { telephoneReportByComplainantOrOtherPerson := False,
        inPersonReportByOtherThanComplainantAtCSC := False,
        endeavourMadeToObtainSufficientIncidentInformation := False,
        vehicleDispatchedWithoutUnreasonableDelay := False,
        appropriateRadioControlUnitOrStationUsed := False,
        crewInformedOfViolenceOrThreat := False,
        crewInformedOfComplainantIdentity := False,
        crewInformedWhetherRespondentHasFirearm := False,
        complainantReportsInPersonAtCSC := False,
        paragraph9_2_a_to_dStepsTaken := False,
        incidentReportedToService := True,
        reportMadeToMember := False,
        personTreatedProfessionally := False,
        personReassuredReportTakenSeriouslyAndInvestigated := False,
        personTurnedAway := False } := by
  simp [NIComplaintIntakeDispatchCompliant]

example :
    ¬ NIComplaintIntakeDispatchCompliant
      { telephoneReportByComplainantOrOtherPerson := False,
        inPersonReportByOtherThanComplainantAtCSC := False,
        endeavourMadeToObtainSufficientIncidentInformation := False,
        vehicleDispatchedWithoutUnreasonableDelay := False,
        appropriateRadioControlUnitOrStationUsed := False,
        crewInformedOfViolenceOrThreat := False,
        crewInformedOfComplainantIdentity := False,
        crewInformedWhetherRespondentHasFirearm := False,
        complainantReportsInPersonAtCSC := False,
        paragraph9_2_a_to_dStepsTaken := False,
        incidentReportedToService := True,
        reportMadeToMember := False,
        personTreatedProfessionally := False,
        personReassuredReportTakenSeriouslyAndInvestigated := False,
        personTurnedAway := True } := by
  simp [NIComplaintIntakeDispatchCompliant]

/-- A complainant's own in-person CSC report is also a Service report
for the no-turn-away rule, even though it does not trigger third-party
dispatch under paragraph 8(8)–(9). -/
example :
    ¬ NIComplaintIntakeDispatchCompliant
      { telephoneReportByComplainantOrOtherPerson := False,
        inPersonReportByOtherThanComplainantAtCSC := False,
        endeavourMadeToObtainSufficientIncidentInformation := False,
        vehicleDispatchedWithoutUnreasonableDelay := False,
        appropriateRadioControlUnitOrStationUsed := False,
        crewInformedOfViolenceOrThreat := False,
        crewInformedOfComplainantIdentity := False,
        crewInformedWhetherRespondentHasFirearm := False,
        complainantReportsInPersonAtCSC := True,
        paragraph9_2_a_to_dStepsTaken := True,
        incidentReportedToService := False,
        reportMadeToMember := True,
        personTreatedProfessionally := True,
        personReassuredReportTakenSeriouslyAndInvestigated := True,
        personTurnedAway := True } := by
  simp [NIComplaintIntakeDispatchCompliant]

/-- Adult reporter identity is protected; member training remains an
independent station-level obligation. -/
example :
    NIAdultReporterConfidentialityCompliant
      { adultReportMade := True,
        interestsOfJusticeRequireDisclosure := False,
        reporterIdentityKeptConfidential := True } ∧
    ¬ NIAdultReporterConfidentialityCompliant
      { adultReportMade := True,
        interestsOfJusticeRequireDisclosure := False,
        reporterIdentityKeptConfidential := False } ∧
    NIAdultReporterConfidentialityCompliant
      { adultReportMade := True,
        interestsOfJusticeRequireDisclosure := True,
        reporterIdentityKeptConfidential := False } ∧
    NIStationDomesticViolenceTrainingCompliant
      { membersUndergoRegularDomesticViolenceTraining := True } := by
  constructor
  · simp [NIAdultReporterConfidentialityCompliant]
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
          initialRecipient := .southAfricanPoliceService
          submissionRecipient := .sapsMember
          submittedInPrescribedManner := True }
        Form3AffidavitCompleted := True
        submissionRoute := NIReportingSubmissionRoute.handToPoliceOfficial
        reporterIdentityDisclosureRequiredByInterestsOfJustice := False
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
          initialRecipient := .socialWorker
          submissionRecipient := .socialWorker
          submittedInPrescribedManner := True }
        Form3AffidavitCompleted := True
        submissionRoute := NIReportingSubmissionRoute.electronicallyToSocialWorker
        reporterIdentityDisclosureRequiredByInterestsOfJustice := False
        adultReporterIdentityKeptConfidential := False } := by
  simp [NISection2BForm3ImplementationCompliant, Section2BCompliant,
    Section2BReportingEpistemicTrigger,
    ReasonableGroundsAssessment.AdultReporterDetermined]


/-- The Act's section 2B(3)(b) interests-of-justice exception remains
available: disclosure does not breach the confidentiality safeguard
where the statutory exception applies. -/
example :
    NISection2BForm3ImplementationCompliant
      { statutoryReport := {
          notSection2AFunctionaryCircumstances := True
          reporterIsAdult := True
          protectedClass := .olderPerson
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
          initialRecipient := .southAfricanPoliceService
          submissionRecipient := .sapsMember
          submittedInPrescribedManner := True }
        Form3AffidavitCompleted := True
        submissionRoute := NIReportingSubmissionRoute.handToPoliceOfficial
        reporterIdentityDisclosureRequiredByInterestsOfJustice := True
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



/-! ## Regulation 7(1A) — integrated Form 6A information flow -/

/-- A post-R.5966 application has one identity across the application,
office-use Form 6A record and respondent-service bundle. The sensitive
particulars remain solely in the office-use record. -/
example :
    Regulation7Form6AInformationFlowCompliant
      { application :=
          { applicationDate := ⟨2025,3,7⟩
            applicationIdentity := 42
            form6AApplicationIdentity := 42
            application :=
              { formCorrespondsSubstantiallyWithForm6 := True
                channel := .byHand
                affidavitStatesUnderlyingFacts := True
                affidavitStatesNatureOfOrder := True
                affidavitStatesPoliceStationForLikelyBreachReport := True
                affidavitStatesPreferredOrAttendableCourt := True
                madeByRepresentative := False
                representativeStatesMaterialInterestGrounds := True
                representativeStatesOccupationAndCapacity := True
                statutoryConsentExceptionApplies := False
                proofOfWrittenConsentIncluded := True
                consentFormCorrespondsSubstantiallyWithForm7 := True
                supportingAffidavitSubmitted := True }
            personalInformationBelongsToComplainantOrApplicant := True
            form6ACorrespondsSubstantiallyWithPrescribedForm := True
            form6AHandling :=
              { personalParticularsRecordedOnForm6A := True
                form6AKeptForOfficeUse := True
                form6AServedOnRespondent := False } }
        officeUseApplicationIdentity := 42
        respondentServiceApplicationIdentity := 42
        officeUseRecord :=
          { destination := .officeUseRecord
            fields := [.complainantSurname, .complainantIdentityNumberOrDateOfBirth] }
        respondentServiceBundle :=
          { destination := .respondentServiceBundle
            fields := [] } } := by
  simp [Regulation7Form6AInformationFlowCompliant,
    Regulation7VersionedApplicationCompliant, Regulation7Compliant,
    RegulationDateOnOrAfter, RegulationDateBefore,
    Form6HandlingCompliant, Form6AInformationBundle.Compliant]

/-- A Form 6A bundle belonging to a different application cannot be
substituted even if it is otherwise empty and correctly labelled. -/
example (flow : Regulation7Form6AInformationFlow)
    (hCurrent : RegulationDateOnOrAfter
      flow.application.applicationDate ⟨2025,3,7⟩)
    (hWrongApplication :
      flow.respondentServiceApplicationIdentity ≠
        flow.application.applicationIdentity) :
    ¬ Regulation7Form6AInformationFlowCompliant flow :=
  regulation7_form6a_flow_rejects_substituted_respondent_application
    flow hCurrent hWrongApplication

/-- A single Form 6A field cannot leak into the respondent-service
bundle, even when all other application conditions are met. -/
example (flow : Regulation7Form6AInformationFlow)
    (hCurrent : RegulationDateOnOrAfter
      flow.application.applicationDate ⟨2025,3,7⟩)
    (hLeaked : flow.respondentServiceBundle.fields ≠ []) :
    ¬ Regulation7Form6AInformationFlowCompliant flow :=
  regulation7_form6a_flow_rejects_nonempty_respondent_bundle
    flow hCurrent hLeaked

/-- For every compliant post-R.5966 flow, the respondent-facing bundle
is empty and both destinations retain the same application identity. -/
example (flow : Regulation7Form6AInformationFlow)
    (h : Regulation7Form6AInformationFlowCompliant flow)
    (hCurrent : RegulationDateOnOrAfter
      flow.application.applicationDate ⟨2025,3,7⟩) :
    flow.respondentServiceBundle.fields = [] ∧
      flow.officeUseApplicationIdentity =
        flow.application.applicationIdentity ∧
      flow.respondentServiceApplicationIdentity =
        flow.application.applicationIdentity := by
  exact ⟨
    regulation7_form6a_flow_excludes_fields_from_respondent_service
      flow h hCurrent,
    (regulation7_form6a_flow_uses_same_application_identity
      flow h hCurrent).1,
    (regulation7_form6a_flow_uses_same_application_identity
      flow h hCurrent).2⟩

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



private def niSection25SupportedEvidenceBasis : OpenTexturedEvidenceBasis :=
  { evidenceSourceIdentified := True, factsAvailableAtDecision := True,
    relevantFactorsConsidered := True, reasonsRecorded := True }

private def niSection25UnsupportedSourceEvidenceBasis : OpenTexturedEvidenceBasis :=
  { evidenceSourceIdentified := False, factsAvailableAtDecision := True,
    relevantFactorsConsidered := True, reasonsRecorded := True }

private def niSection25ArticleGroundOffence : NIChapter2ArticleGrounds :=
  { articleConcernedInOffence := True, articleMayAffordEvidence := False,
    articleIntendedForOffence := False,
    firearmOrAmmunitionWithPersonWhoseConditionCausesIncapacityOrDanger := False }

private def niSection25NoArticleGround : NIChapter2ArticleGrounds :=
  { articleConcernedInOffence := False, articleMayAffordEvidence := False,
    articleIntendedForOffence := False,
    firearmOrAmmunitionWithPersonWhoseConditionCausesIncapacityOrDanger := False }

/-! ## CPA section 25 premises-entry authority regressions -/

private def niSection25ExecutionValid : NIChapter2Section25Execution :=
  { entryAtReasonableTime := True,
    investigationOrPreventionPurpose := False,
    searchForSection20Article := True,
    section20ArticleGrounds := niSection25ArticleGroundOffence,
    articleAtPremisesSuspicionAssessment := {
      basis := niSection25SupportedEvidenceBasis,
      decisionMaker := .sapsMember, reasonableSuspicionFound := True },
    articleFoundByAuthorisedSearch := True,
    seizureOfArticleFound := True }

private def niSection25WarrantValid : NIChapter2Section25WarrantAssessment :=
  { issuedByMagistrateOrJustice := True,
    informationOnOath := True,
    reasonableGroundsStateSecurityOrLawAndOrderThreatenedByMeeting := False,
    reasonableGroundsOffenceOrPreparationAtPremises := True,
    withinIssuingAuthorityArea := True,
    section21_1AListedOffence := False }

private def niSection25BeliefValid : ReasonableBeliefAssessment :=
  { basis := niSection25SupportedEvidenceBasis,
    decisionMaker := .sapsMember,
    reasonableBeliefFound := True }

private def niSection25WarrantlessValid :
    NIChapter2Section25WarrantlessEntryAssessment :=
  { entryWithoutWarrant := True,
    warrantWouldIssueAssessment := niSection25BeliefValid,
    delayWouldDefeatObjectAssessment := niSection25BeliefValid,
    execution := niSection25ExecutionValid }

/-- A properly supported s 25(1) warrant, within the issuing authority's
area, permits entry for the authorised search and consequential seizure. -/
example :
    NIChapter2PremisesEntryAssessment.AuthorityAvailable
      { entryAttempted := True,
        warrantIssued := True,
        warrantInForce := True,
        warrantAssessment := niSection25WarrantValid,
        execution := niSection25ExecutionValid,
        warrantlessAssessment := niSection25WarrantlessValid } := by
  simp_all [NIChapter2PremisesEntryAssessment.AuthorityAvailable,
    NIChapter2PremisesEntryAssessment.Compliant,
    NIChapter2Section25WarrantAssessment.Available,
    NIChapter2Section25WarrantAssessment.SubstantiveGrounds,
    NIChapter2Section25WarrantAssessment.TerritorialCompetence,
    NIChapter2Section25Execution.PurposeCompliant,
    NIChapter2ArticleGrounds.Satisfied,
    ReasonableSuspicionAssessment.Valid,
    ReasonableSuspicionAssessment.Determined,
    niSection25WarrantValid, niSection25ExecutionValid,
    OpenTexturedEvidenceBasis.Supported,
    niSection25ArticleGroundOffence, niSection25SupportedEvidenceBasis]

/-- Section 25(1)(a)'s separate State-security/law-and-order meeting
ground is retained alongside the offence/preparation ground in paragraph (b). -/
example :
    NIChapter2Section25WarrantAssessment.Available
      { issuedByMagistrateOrJustice := True,
        informationOnOath := True,
        reasonableGroundsStateSecurityOrLawAndOrderThreatenedByMeeting := True,
        reasonableGroundsOffenceOrPreparationAtPremises := False,
        withinIssuingAuthorityArea := True,
        section21_1AListedOffence := False } := by
  simp [NIChapter2Section25WarrantAssessment.Available,
    NIChapter2Section25WarrantAssessment.SubstantiveGrounds,
    NIChapter2Section25WarrantAssessment.TerritorialCompetence]

/-- A warrant purportedly issued by someone other than a magistrate
or justice does not satisfy CPA s 25(1). -/
example :
    ¬ NIChapter2Section25WarrantAssessment.Available
      { issuedByMagistrateOrJustice := False,
        informationOnOath := True,
        reasonableGroundsStateSecurityOrLawAndOrderThreatenedByMeeting := False,
        reasonableGroundsOffenceOrPreparationAtPremises := True,
        withinIssuingAuthorityArea := True,
        section21_1AListedOffence := False } := by
  simp [NIChapter2Section25WarrantAssessment.Available,
    NIChapter2Section25WarrantAssessment.SubstantiveGrounds,
    NIChapter2Section25WarrantAssessment.TerritorialCompetence]

/-- The s 25(1A) listed-offence jurisdictional exception does not remove
the sworn-information or reasonable-grounds requirements. -/
example :
    NIChapter2Section25WarrantAssessment.Available
      { issuedByMagistrateOrJustice := True,
        informationOnOath := True,
        reasonableGroundsStateSecurityOrLawAndOrderThreatenedByMeeting := False,
        reasonableGroundsOffenceOrPreparationAtPremises := True,
        withinIssuingAuthorityArea := False,
        section21_1AListedOffence := True } := by
  simp [NIChapter2Section25WarrantAssessment.Available,
    NIChapter2Section25WarrantAssessment.SubstantiveGrounds,
    NIChapter2Section25WarrantAssessment.TerritorialCompetence]

example :
    ¬ NIChapter2Section25WarrantAssessment.Available
      { issuedByMagistrateOrJustice := True,
        informationOnOath := True,
        reasonableGroundsStateSecurityOrLawAndOrderThreatenedByMeeting := False,
        reasonableGroundsOffenceOrPreparationAtPremises := True,
        withinIssuingAuthorityArea := False,
        section21_1AListedOffence := False } := by
  simp [NIChapter2Section25WarrantAssessment.Available,
    NIChapter2Section25WarrantAssessment.SubstantiveGrounds,
    NIChapter2Section25WarrantAssessment.TerritorialCompetence]

/-- Warrantless s 25(3) entry requires both a supported member-attributed
belief that a warrant would issue and a belief that delay would defeat its
object. -/
example :
    NIChapter2PremisesEntryAssessment.WarrantlessAuthorityAvailable
      { entryAttempted := True,
        warrantIssued := False,
        warrantInForce := False,
        warrantAssessment := niSection25WarrantValid,
        execution := niSection25ExecutionValid,
        warrantlessAssessment := niSection25WarrantlessValid } := by
  simp_all [NIChapter2PremisesEntryAssessment.WarrantlessAuthorityAvailable,
    NIChapter2PremisesEntryAssessment.Compliant,
    NIChapter2Section25WarrantlessEntryAssessment.Available,
    NIChapter2Section25WarrantAssessment.SubstantiveGrounds,
    NIChapter2Section25WarrantAssessment.TerritorialCompetence,
    NIChapter2Section25Execution.PurposeCompliant,
    NIChapter2ArticleGrounds.Satisfied,
    ReasonableSuspicionAssessment.Valid,
    ReasonableSuspicionAssessment.Determined,
    ReasonableBeliefAssessment.Valid,
    ReasonableBeliefAssessment.Determined,
    OpenTexturedEvidenceBasis.Supported,
    niSection25WarrantValid, niSection25ExecutionValid,
    niSection25WarrantlessValid, niSection25BeliefValid,
    niSection25ArticleGroundOffence, niSection25SupportedEvidenceBasis]

example :
    ¬ NIChapter2Section25WarrantlessEntryAssessment.Available
      { entryWithoutWarrant := True,
        warrantWouldIssueAssessment := niSection25BeliefValid,
        delayWouldDefeatObjectAssessment := {
          basis := niSection25SupportedEvidenceBasis,
          decisionMaker := .sapsMember, reasonableBeliefFound := False },
        execution := niSection25ExecutionValid } := by
  simp_all [NIChapter2Section25WarrantlessEntryAssessment.Available,
    NIChapter2Section25Execution.PurposeCompliant,
    ReasonableBeliefAssessment.Valid,
    ReasonableBeliefAssessment.Determined,
    NIChapter2ArticleGrounds.Satisfied,
    ReasonableSuspicionAssessment.Valid,
    ReasonableSuspicionAssessment.Determined,
    ReasonableBeliefAssessment.Valid,
    ReasonableBeliefAssessment.Determined,
    OpenTexturedEvidenceBasis.Supported,
    niSection25BeliefValid, niSection25ExecutionValid,
    niSection25ArticleGroundOffence, niSection25SupportedEvidenceBasis]

example :
    ¬ NIChapter2Section25WarrantlessEntryAssessment.Available
      { entryWithoutWarrant := True,
        warrantWouldIssueAssessment :=
          { basis := niSection25UnsupportedSourceEvidenceBasis,
            decisionMaker := .sapsMember,
            reasonableBeliefFound := True },
        delayWouldDefeatObjectAssessment := niSection25BeliefValid,
        execution := niSection25ExecutionValid } := by
  simp_all [NIChapter2Section25WarrantlessEntryAssessment.Available,
    NIChapter2Section25Execution.PurposeCompliant,
    ReasonableBeliefAssessment.Valid,
    ReasonableBeliefAssessment.Determined,
    NIChapter2ArticleGrounds.Satisfied,
    ReasonableSuspicionAssessment.Valid,
    ReasonableSuspicionAssessment.Determined,
    ReasonableBeliefAssessment.Valid,
    ReasonableBeliefAssessment.Determined,
    OpenTexturedEvidenceBasis.Supported,
    niSection25ExecutionValid, niSection25ArticleGroundOffence,
    niSection25UnsupportedSourceEvidenceBasis,
    niSection25SupportedEvidenceBasis]

/-- The delay limb of s 25(3) is not satisfied by an unsupported
assertion even if the member says delay would defeat the warrant's object. -/
example :
    ¬ NIChapter2Section25WarrantlessEntryAssessment.Available
      { entryWithoutWarrant := True,
        warrantWouldIssueAssessment := niSection25BeliefValid,
        delayWouldDefeatObjectAssessment := {
          basis := niSection25UnsupportedSourceEvidenceBasis,
          decisionMaker := .sapsMember, reasonableBeliefFound := True },
        execution := niSection25ExecutionValid } := by
  simp_all [NIChapter2Section25WarrantlessEntryAssessment.Available,
    NIChapter2Section25Execution.PurposeCompliant,
    ReasonableBeliefAssessment.Valid,
    ReasonableBeliefAssessment.Determined,
    ReasonableSuspicionAssessment.Valid,
    ReasonableSuspicionAssessment.Determined,
    NIChapter2ArticleGrounds.Satisfied,
    OpenTexturedEvidenceBasis.Supported,
    niSection25BeliefValid, niSection25ExecutionValid,
    niSection25ArticleGroundOffence,
    niSection25UnsupportedSourceEvidenceBasis,
    niSection25SupportedEvidenceBasis]

/-- A bare assertion that a section 20 article is at the premises does not
satisfy the supported reasonable-suspicion requirement for the s 25 search. -/
example :
    ¬ NIChapter2Section25Execution.PurposeCompliant
      { entryAtReasonableTime := True,
        investigationOrPreventionPurpose := False,
        searchForSection20Article := True,
        section20ArticleGrounds := niSection25ArticleGroundOffence,
        articleAtPremisesSuspicionAssessment := {
          basis := niSection25UnsupportedSourceEvidenceBasis,
          decisionMaker := .sapsMember, reasonableSuspicionFound := True },
        articleFoundByAuthorisedSearch := True,
        seizureOfArticleFound := True } := by
  simp_all [NIChapter2Section25Execution.PurposeCompliant,
    ReasonableSuspicionAssessment.Valid,
    ReasonableSuspicionAssessment.Determined,
    NIChapter2ArticleGrounds.Satisfied,
    OpenTexturedEvidenceBasis.Supported,
    niSection25ArticleGroundOffence,
    niSection25UnsupportedSourceEvidenceBasis]

/-- An attempted entry cannot rely on s 25(1)-(3) if its execution does
not meet the statutory search-purpose/article-ground conditions. -/
example :
    ¬ NIChapter2PremisesEntryAssessment.AuthorityAvailable
      { entryAttempted := True,
        warrantIssued := True,
        warrantInForce := True,
        warrantAssessment := niSection25WarrantValid,
        execution :=
          { entryAtReasonableTime := True,
            investigationOrPreventionPurpose := False,
            searchForSection20Article := True,
            section20ArticleGrounds := niSection25NoArticleGround,
            articleAtPremisesSuspicionAssessment := {
              basis := niSection25SupportedEvidenceBasis,
              decisionMaker := .sapsMember, reasonableSuspicionFound := True },
            articleFoundByAuthorisedSearch := False,
            seizureOfArticleFound := True },
        warrantlessAssessment := niSection25WarrantlessValid } := by
  simp_all [NIChapter2PremisesEntryAssessment.AuthorityAvailable,
    NIChapter2PremisesEntryAssessment.Compliant,
    NIChapter2Section25WarrantAssessment.Available,
    NIChapter2Section25WarrantAssessment.SubstantiveGrounds,
    NIChapter2Section25WarrantAssessment.TerritorialCompetence,
    NIChapter2Section25Execution.PurposeCompliant,
    NIChapter2ArticleGrounds.Satisfied,
    ReasonableSuspicionAssessment.Valid,
    ReasonableSuspicionAssessment.Determined,
    niSection25WarrantValid, niSection25WarrantlessValid,
    niSection25ExecutionValid, niSection25ArticleGroundOffence,
    niSection25NoArticleGround]

/-- Under s 25(2), an issued warrant that has already been executed or
cancelled is no longer an available authority for a fresh entry. -/
example :
    ¬ NIChapter2PremisesEntryAssessment.AuthorityAvailable
      { entryAttempted := True,
        warrantIssued := True,
        warrantInForce := False,
        warrantAssessment := niSection25WarrantValid,
        execution := niSection25ExecutionValid,
        warrantlessAssessment := niSection25WarrantlessValid } := by
  simp_all [NIChapter2PremisesEntryAssessment.AuthorityAvailable,
    NIChapter2PremisesEntryAssessment.Compliant,
    NIChapter2Section25WarrantAssessment.Available,
    NIChapter2Section25WarrantAssessment.SubstantiveGrounds,
    NIChapter2Section25WarrantAssessment.TerritorialCompetence,
    NIChapter2Section25Execution.PurposeCompliant,
    NIChapter2ArticleGrounds.Satisfied,
    ReasonableSuspicionAssessment.Valid,
    ReasonableSuspicionAssessment.Determined,
    niSection25WarrantValid, niSection25ExecutionValid,
    niSection25WarrantlessValid, niSection25ArticleGroundOffence,
    niSection25NoArticleGround]

/-- Section 25 is not an abstract fallback where no premises entry was
attempted; the separate CPA s 22 search route remains independently modelled. -/
example :
    ¬ NIChapter2PremisesEntryAssessment.AuthorityAvailable
      { entryAttempted := False,
        warrantIssued := False,
        warrantInForce := False,
        warrantAssessment := niSection25WarrantValid,
        execution := niSection25ExecutionValid,
        warrantlessAssessment := niSection25WarrantlessValid } := by
  simp_all [NIChapter2PremisesEntryAssessment.AuthorityAvailable,
    NIChapter2PremisesEntryAssessment.Compliant,
    niSection25WarrantValid, niSection25ExecutionValid,
    niSection25WarrantlessValid]


/-- A person appearing before the Registrar can exercise all three
s 102(3) rights: representation, requesting a statement-maker's attendance,
and examining a person called. -/
example :
    FCASection102AppearanceRightsCompliant
      { personAppearsPursuantToNotice := True,
        personElectsLegalRepresentation := True,
        legalRepresentationPermitted := True,
        personRequestsRegistrarToCallStatementMaker := True,
        requestToCallWitnessPermitted := True,
        witnessCalledUnderSection102_1_or_3b := True,
        personElectsToExamineCalledPerson := True,
        examinationOrExaminationByLegalRepresentativePermitted := True } := by
  simp [FCASection102AppearanceRightsCompliant]

/-- Denying an elected legal representative violates the s 102(3)(a) right. -/
example :
    ¬ FCASection102AppearanceRightsCompliant
      { personAppearsPursuantToNotice := True,
        personElectsLegalRepresentation := True,
        legalRepresentationPermitted := False,
        personRequestsRegistrarToCallStatementMaker := False,
        requestToCallWitnessPermitted := False,
        witnessCalledUnderSection102_1_or_3b := False,
        personElectsToExamineCalledPerson := False,
        examinationOrExaminationByLegalRepresentativePermitted := False } := by
  simp [FCASection102AppearanceRightsCompliant]

/-- Section 102(4) applies CPA s 183 to persons called under s 102(2)(a)
and CPA s 181 to a witness whose appearance is requested under s 102(3)(b). -/
example :
    FCASection102WitnessProcedureCompliant
      { personCalledUnderSection102_2a := True,
        witnessCalledUnderSection102 := True,
        CPASection183AppliedWithNecessaryChanges := True,
        writtenAdviceUnderAdaptedSection183 := True,
        addressKeptCurrentUntilReleaseOrFinalDisposal := True,
        inquiryFinallyDisposedOrOfficiallyAdvisedNoLongerRequired := False,
        witnessAppearanceRequestedUnderSection102_3b := True,
        CPASection181AppliedWithNecessaryChanges := True,
        subpoenaServed := True,
        subpoenaServedOutsideRelevantMagisterialDistrict := True,
        witnessRequiredToTravelToInquiry := True,
        necessaryExpensesDemanded := True,
        necessaryTravelAndSojournExpensesPaidAtService := True } := by
  simp [FCASection102WitnessProcedureCompliant,
    FCASection102CPA183AddressDutySatisfied,
    FCASection102CPA181ExpensesDue]

/-- Omitting the incorporated CPA s 183 procedure for a person called
under s 102(2)(a) is non-compliant. -/
example :
    ¬ FCASection102WitnessProcedureCompliant
      { personCalledUnderSection102_2a := True,
        witnessCalledUnderSection102 := False,
        CPASection183AppliedWithNecessaryChanges := False,
        writtenAdviceUnderAdaptedSection183 := False,
        addressKeptCurrentUntilReleaseOrFinalDisposal := False,
        inquiryFinallyDisposedOrOfficiallyAdvisedNoLongerRequired := False,
        witnessAppearanceRequestedUnderSection102_3b := False,
        CPASection181AppliedWithNecessaryChanges := False,
        subpoenaServed := False,
        subpoenaServedOutsideRelevantMagisterialDistrict := False,
        witnessRequiredToTravelToInquiry := False,
        necessaryExpensesDemanded := False,
        necessaryTravelAndSojournExpensesPaidAtService := False } := by
  simp [FCASection102WitnessProcedureCompliant,
    FCASection102CPA183AddressDutySatisfied,
    FCASection102CPA181ExpensesDue]

/-- The s 183 whereabouts obligation lasts until final disposal or formal
notice that the witness is no longer required. -/
example :
    FCASection102CPA183AddressDutySatisfied
      { personCalledUnderSection102_2a := True,
        witnessCalledUnderSection102 := False,
        CPASection183AppliedWithNecessaryChanges := True,
        writtenAdviceUnderAdaptedSection183 := True,
        addressKeptCurrentUntilReleaseOrFinalDisposal := False,
        inquiryFinallyDisposedOrOfficiallyAdvisedNoLongerRequired := True,
        witnessAppearanceRequestedUnderSection102_3b := False,
        CPASection181AppliedWithNecessaryChanges := False,
        subpoenaServed := False,
        subpoenaServedOutsideRelevantMagisterialDistrict := False,
        witnessRequiredToTravelToInquiry := False,
        necessaryExpensesDemanded := False,
        necessaryTravelAndSojournExpensesPaidAtService := False } := by
  simp [FCASection102CPA183AddressDutySatisfied]

/-- Failure to keep the adapted address duty is the separate s 183(2)
offence trigger while the witness is still required. -/
example :
    FCASection102CPA183OffenceTriggered
      { personCalledUnderSection102_2a := False,
        witnessCalledUnderSection102 := True,
        CPASection183AppliedWithNecessaryChanges := True,
        writtenAdviceUnderAdaptedSection183 := True,
        addressKeptCurrentUntilReleaseOrFinalDisposal := False,
        inquiryFinallyDisposedOrOfficiallyAdvisedNoLongerRequired := False,
        witnessAppearanceRequestedUnderSection102_3b := False,
        CPASection181AppliedWithNecessaryChanges := False,
        subpoenaServed := False,
        subpoenaServedOutsideRelevantMagisterialDistrict := False,
        witnessRequiredToTravelToInquiry := False,
        necessaryExpensesDemanded := False,
        necessaryTravelAndSojournExpensesPaidAtService := False } := by
  simp [FCASection102CPA183OffenceTriggered]

/-- CPA s 181 expenses are not due merely because a witness is requested:
the subpoena must be served outside the relevant district, travel required,
and expenses demanded. -/
example :
    FCASection102WitnessProcedureCompliant
      { personCalledUnderSection102_2a := False,
        witnessCalledUnderSection102 := False,
        CPASection183AppliedWithNecessaryChanges := False,
        writtenAdviceUnderAdaptedSection183 := False,
        addressKeptCurrentUntilReleaseOrFinalDisposal := False,
        inquiryFinallyDisposedOrOfficiallyAdvisedNoLongerRequired := False,
        witnessAppearanceRequestedUnderSection102_3b := True,
        CPASection181AppliedWithNecessaryChanges := True,
        subpoenaServed := True,
        subpoenaServedOutsideRelevantMagisterialDistrict := False,
        witnessRequiredToTravelToInquiry := True,
        necessaryExpensesDemanded := True,
        necessaryTravelAndSojournExpensesPaidAtService := False } := by
  simp [FCASection102WitnessProcedureCompliant,
    FCASection102CPA183AddressDutySatisfied,
    FCASection102CPA181ExpensesDue]

/-- When the s 181 outside-district, travel and demand conditions are all
met, failure to pay at service is non-compliant. -/
example :
    ¬ FCASection102WitnessProcedureCompliant
      { personCalledUnderSection102_2a := False,
        witnessCalledUnderSection102 := False,
        CPASection183AppliedWithNecessaryChanges := False,
        writtenAdviceUnderAdaptedSection183 := False,
        addressKeptCurrentUntilReleaseOrFinalDisposal := False,
        inquiryFinallyDisposedOrOfficiallyAdvisedNoLongerRequired := False,
        witnessAppearanceRequestedUnderSection102_3b := True,
        CPASection181AppliedWithNecessaryChanges := True,
        subpoenaServed := True,
        subpoenaServedOutsideRelevantMagisterialDistrict := True,
        witnessRequiredToTravelToInquiry := True,
        necessaryExpensesDemanded := True,
        necessaryTravelAndSojournExpensesPaidAtService := False } := by
  simp [FCASection102WitnessProcedureCompliant,
    FCASection102CPA183AddressDutySatisfied,
    FCASection102CPA181ExpensesDue]

/-- Operative FCA s 102(2): declaration requires the active sworn
information, hand-delivered notice, opportunity, due consideration and
Registrar-satisfaction safeguards. -/
example :
    FCASection102RegistrarDecisionCompliant
      { declarationIssued := True,
        informationInStatementUnderOathOrAffirmation := True,
        noticeDeliveredByHandCallingPersonToAppearAtSpecifiedTimeAndPlace := True,
        reasonableOpportunityToAdvanceReasons := True,
        matterDulyConsidered := True,
        registrarSatisfiedPersonIsUnfitOnSection102_1Ground := True,
        firearmDeclarationReliesSolelyOnSameConvictionFactsRejectedByCourtUnderSection103_1_or_2 := False } := by
  simp [FCASection102RegistrarDecisionCompliant]

/-- The operative Registrar declaration cannot omit the duty to duly
consider the matter. -/
example :
    ¬ FCASection102RegistrarDecisionCompliant
      { declarationIssued := True,
        informationInStatementUnderOathOrAffirmation := True,
        noticeDeliveredByHandCallingPersonToAppearAtSpecifiedTimeAndPlace := True,
        reasonableOpportunityToAdvanceReasons := True,
        matterDulyConsidered := False,
        registrarSatisfiedPersonIsUnfitOnSection102_1Ground := True,
        firearmDeclarationReliesSolelyOnSameConvictionFactsRejectedByCourtUnderSection103_1_or_2 := False } := by
  simp [FCASection102RegistrarDecisionCompliant]

/-- The 2006 proposed evidence-specific safeguard is conditional on the
person having advanced sworn reasons/submissions/evidence. -/
example :
    FCASection102UncommencedEvidenceSafeguardCompliant
      { personAdvancedReasonsSubmissionsOrEvidenceUnderOathOrAffirmation := False,
        registrarConsideredThoseReasonsSubmissionsAndEvidence := False,
        otherSwornInformationOrEvidenceAtRegistrarsDisposal := True,
        registrarConsideredOtherSwornInformationOrEvidence := True } := by
  simp [FCASection102UncommencedEvidenceSafeguardCompliant]

/-- Operative FCA s 102(2)(e) already prohibits sole reliance on the
same conviction facts where a court made a not-unfit determination under
s 103(1) or (2), for firearm declarations. -/
example :
    ¬ FCASection102RegistrarDecisionCompliant
      { declarationIssued := True,
        informationInStatementUnderOathOrAffirmation := True,
        noticeDeliveredByHandCallingPersonToAppearAtSpecifiedTimeAndPlace := True,
        reasonableOpportunityToAdvanceReasons := True,
        matterDulyConsidered := True,
        registrarSatisfiedPersonIsUnfitOnSection102_1Ground := True,
        firearmDeclarationReliesSolelyOnSameConvictionFactsRejectedByCourtUnderSection103_1_or_2 := True } := by
  simp [FCASection102RegistrarDecisionCompliant]

/-- The 2006 amendment proposes extending the same prior-court protection
to declarations concerning muzzle-loading firearms; that extension is
kept separate from the operative firearm rule. -/
example :
    ¬ FCASection102UncommencedMuzzleLoadingPriorCourtSafeguard
      { declarationIssued := True,
        muzzleLoadingFirearmDeclarationReliesSolelyOnSameConvictionFactsRejectedByCourtUnderSection103_1_or_2 := True,
        inquiryProceedsAtNotifiedTime := False,
        proofNoticeDulyDeliveredOrTendered := False,
        personCompliesWithNotice := False } := by
  simp [FCASection102UncommencedMuzzleLoadingPriorCourtSafeguard]

/-- The proposed 2006 s 102(2A) inquiry provision remains explicitly
classified as uncommenced; its delivery/tender condition is not treated as
an operative DVA interface rule. -/
example :
    FCASection102UncommencedInquiryMayProceed
      { declarationIssued := False,
        muzzleLoadingFirearmDeclarationReliesSolelyOnSameConvictionFactsRejectedByCourtUnderSection103_1_or_2 := False,
        inquiryProceedsAtNotifiedTime := True,
        proofNoticeDulyDeliveredOrTendered := True,
        personCompliesWithNotice := False } := by
  simp [FCASection102UncommencedInquiryMayProceed]


/-- Section 13(2): the regulatory assistance scheme must cover complainants
and respondents who lack means, for fees of any service under the Act. -/
example (f : Section13FinancialAssistanceScheme)
    (h : Section13FinancialAssistanceProvisionRequired f) :
    f.complainantWithoutMeansCoveredForAnyActService ∧
      f.respondentWithoutMeansCoveredForAnyActService :=
  section13_financial_assistance_requires_both_party_classes f h

/-- A scheme that covers only complainants does not satisfy section 13(2). -/
example :
    ¬ Section13FinancialAssistanceProvisionRequired
      { complainantWithoutMeansCoveredForAnyActService := True
        respondentWithoutMeansCoveredForAnyActService := False } := by
  simp [Section13FinancialAssistanceProvisionRequired]

/-- Where a complainant lacks means and an Act service is provided, the State
must bear the service fee; scheme coverage is not merely a paper category. -/
example (scheme : Section13FinancialAssistanceScheme)
    (facts : Section13ServiceFeeAssistanceFacts)
    (hScheme : Section13FinancialAssistanceProvisionRequired scheme)
    (hState : Section13StateFeeBearingRequired facts) :
    Section13FeeAssistanceOperationallyCompliant scheme facts := by
  refine ⟨hScheme, ?_⟩
  intro hTrigger
  constructor
  · cases hBeneficiary : facts.beneficiary with
    | complainant =>
        simpa [Section13FeeAssistanceSchemeCovers, hBeneficiary] using hScheme.1
    | respondent =>
        simpa [Section13FeeAssistanceSchemeCovers, hBeneficiary] using hScheme.2
  · exact hState

/-- The State-bearing rule is not triggered merely because a person lacks
means when no service under the Act is being provided. -/
example (facts : Section13ServiceFeeAssistanceFacts)
    (hNoService : ¬ facts.serviceUnderAct) :
    Section13StateFeeBearingRequired facts := by
  intro h
  exact False.elim (hNoService h.1)

/-- Section 13(2) assistance is not triggered by a service for which
no fee is charged, even if the beneficiary lacks means. -/
example (facts : Section13ServiceFeeAssistanceFacts)
    (hNoFee : ¬ facts.serviceFeeCharged) :
    Section13StateFeeBearingRequired facts := by
  intro h
  exact False.elim (hNoFee h.2.1)

/-- The State-bearing rule is not triggered merely by an Act service where
the beneficiary does not lack means. -/
example (facts : Section13ServiceFeeAssistanceFacts)
    (hHasMeans : ¬ facts.beneficiaryLacksMeans) :
    Section13StateFeeBearingRequired facts := by
  intro h
  exact False.elim (hHasMeans h.2.2)

/-- The respondent branch is independently represented, not inferred from
the complainant branch. -/
example (scheme : Section13FinancialAssistanceScheme)
    (facts : Section13ServiceFeeAssistanceFacts)
    (hRespondent : facts.beneficiary = .respondent)
    (hCovered : Section13FeeAssistanceSchemeCovers scheme facts) :
    scheme.respondentWithoutMeansCoveredForAnyActService := by
  simp [Section13FeeAssistanceSchemeCovers, hRespondent] at hCovered
  exact hCovered

/-- Section 14's entitlement is available to any party, not only the
complainant. -/
example (f : Section14RepresentationFacts) (h : Section14RepresentationEntitlement f) :
    f.partyToProceedings := h

/-- A person who is not a party has no section 14 representation entitlement
under this provision. -/
example :
    ¬ Section14RepresentationEntitlement
      { partyToProceedings := False } := by
  simp [Section14RepresentationEntitlement]


/-- Section 13(1)(a): service on the affected person, immediately and in
the prescribed manner, through a typed statutory actor/place route complies. -/
example :
    Section13ServiceCompliant
      { actor := Section13ServiceActor.clerkOfCourt,
        place := Section13ServicePlace.residence,
        documentServedOnPersonAffected := True,
        serviceImmediate := True,
        prescribedManner := True,
        residenceEvidence := some {
          id := 1, kind := .boat, usedAsNaturalPersonResidence := True } } := by
  simp [Section13ServiceCompliant, IsDvaResidence]

/-- Service on someone other than the person affected is not compliant,
even where timing and prescribed manner are otherwise satisfied. -/
example :
    ¬ Section13ServiceCompliant
      { actor := Section13ServiceActor.sheriff,
        place := Section13ServicePlace.placeOfEmployment,
        documentServedOnPersonAffected := False,
        serviceImmediate := True,
        prescribedManner := True } := by
  simp [Section13ServiceCompliant]


/-- A service location labelled "residence" is not sufficient by itself:
the place must satisfy the section 1 natural-person residential-use
definition. -/
example :
    ¬ Section13ServiceCompliant
      { actor := .clerkOfCourt
        place := .residence
        documentServedOnPersonAffected := True
        serviceImmediate := True
        prescribedManner := True } := by
  simp [Section13ServiceCompliant]

example :
    ¬ Section13ServiceCompliant
      { actor := .sheriff
        place := .residence
        documentServedOnPersonAffected := True
        serviceImmediate := True
        prescribedManner := True
        residenceEvidence := some {
          id := 2, kind := .otherPlace, usedAsNaturalPersonResidence := False } } := by
  simp [Section13ServiceCompliant, IsDvaResidence]

/-- The residual "other place" category qualifies when it is used as a
natural person's residence; no exclusive-occupancy condition is added. -/
example :
    Section13ServiceCompliant
      { actor := .peaceOfficer
        place := .residence
        documentServedOnPersonAffected := True
        serviceImmediate := True
        prescribedManner := True
        residenceEvidence := some {
          id := 3, kind := .otherPlace, usedAsNaturalPersonResidence := True } } := by
  simp [Section13ServiceCompliant, IsDvaResidence]

/-- The definition-specific evidence is required only for the residence
service alternative; the other three statutory service places remain
independent of the s 1 residence definition. -/
example :
    Section13ServiceCompliant
      { actor := .clerkOfCourt
        place := .placeOfStudy
        documentServedOnPersonAffected := True
        serviceImmediate := True
        prescribedManner := True } := by
  simp [Section13ServiceCompliant]

/-- Section 13(1)(a): the service record identifies the person affected
by the document and records service on that same person. -/
example : Section13ServiceRecipientIdentityLinkedCompliant
    { service := {
        actor := .clerkOfCourt
        place := .placeOfStudy
        documentServedOnPersonAffected := True
        serviceImmediate := True
        prescribedManner := True }
      personAffectedIdentity := 101
      servedPersonIdentity := some 101 } := by
  simp [Section13ServiceRecipientIdentityLinkedCompliant,
    Section13ServiceCompliant]

/-- A service event cannot be credited to a different person from the one
affected by the document. -/
example : ¬ Section13ServiceRecipientIdentityLinkedCompliant
    { service := {
        actor := .peaceOfficer
        place := .placeOfBusiness
        documentServedOnPersonAffected := True
        serviceImmediate := True
        prescribedManner := True }
      personAffectedIdentity := 101
      servedPersonIdentity := some 102 } := by
  simp [Section13ServiceRecipientIdentityLinkedCompliant,
    Section13ServiceCompliant]

/-- Missing recipient identity cannot prove service on the person affected. -/
example : ¬ Section13ServiceRecipientIdentityLinkedCompliant
    { service := {
        actor := .sheriff
        place := .residence
        documentServedOnPersonAffected := True
        serviceImmediate := True
        prescribedManner := True
        residenceEvidence := some {
          id := 91, kind := .house, usedAsNaturalPersonResidence := True } }
      personAffectedIdentity := 101
      servedPersonIdentity := none } := by
  simp [Section13ServiceRecipientIdentityLinkedCompliant,
    Section13ServiceCompliant, IsDvaResidence]

/-- Shared-residence respondent documents require personal hand service. -/
example :
    ¬ Section13SharedResidenceServiceCompliant
      { partiesShareResidence := True,
        documentSetForRespondentUnderSections5_3a_5_4_6_5a := True,
        documentSetForComplainantUnderSections5_7c_6_5b := False,
        respondentServedPersonallyByHand := False,
        complainantServedPersonallyByHand := False } := by
  simp [Section13SharedResidenceServiceCompliant]

/-- Section 13(1)(c): an alternative-service order is linked to a
supported finding made by the court itself. -/
example : Section13AlternativeServiceJudiciallyLinkedPermitted
    { facts := {
        courtSatisfiedPrescribedServiceCannotBeEffected := True
        courtOrdersAlternativeService := True
        alternativeFormOrMannerSpecified := True }
      assessment := {
        basis := {
          evidenceSourceIdentified := True
          factsAvailableAtDecision := True
          relevantFactorsConsidered := True
          reasonsRecorded := False }
        decisionMaker := .court
        prescribedServiceCannotBeEffectedDetermined := True }
      courtQualification := {
        isMagistratesCourt := True
        isForDistrict := True
        contemplatedByMagistratesCourtsAct := True
        districtIdentity := 13 } } := by
  simp [Section13AlternativeServiceJudiciallyLinkedPermitted,
    Section13AlternativeServicePermitted,
    Section13AlternativeServiceAssessment.CourtDetermined,
    OpenTexturedEvidenceBasis.Supported, IsDvaCourt]

/-- A service alternative cannot be ordered on a purported finding made by
an applicant rather than the court. -/
example : ¬ Section13AlternativeServiceJudiciallyLinkedPermitted
    { facts := {
        courtSatisfiedPrescribedServiceCannotBeEffected := True
        courtOrdersAlternativeService := True
        alternativeFormOrMannerSpecified := True }
      assessment := {
        basis := {
          evidenceSourceIdentified := True
          factsAvailableAtDecision := True
          relevantFactorsConsidered := True
          reasonsRecorded := False }
        decisionMaker := .applicant
        prescribedServiceCannotBeEffectedDetermined := True }
      courtQualification := {
        isMagistratesCourt := True
        isForDistrict := True
        contemplatedByMagistratesCourtsAct := True
        districtIdentity := 13 } } := by
  simp [Section13AlternativeServiceJudiciallyLinkedPermitted,
    Section13AlternativeServicePermitted,
    Section13AlternativeServiceAssessment.CourtDetermined,
    OpenTexturedEvidenceBasis.Supported, IsDvaCourt]

/-- The evidence basis cannot be empty merely because the court-order flag
is asserted. -/
example : ¬ Section13AlternativeServiceJudiciallyLinkedPermitted
    { facts := {
        courtSatisfiedPrescribedServiceCannotBeEffected := True
        courtOrdersAlternativeService := True
        alternativeFormOrMannerSpecified := True }
      assessment := {
        basis := {
          evidenceSourceIdentified := False
          factsAvailableAtDecision := False
          relevantFactorsConsidered := False
          reasonsRecorded := False }
        decisionMaker := .court
        prescribedServiceCannotBeEffectedDetermined := True }
      courtQualification := {
        isMagistratesCourt := True
        isForDistrict := True
        contemplatedByMagistratesCourtsAct := True
        districtIdentity := 13 } } := by
  simp [Section13AlternativeServiceJudiciallyLinkedPermitted,
    Section13AlternativeServicePermitted,
    Section13AlternativeServiceAssessment.CourtDetermined,
    OpenTexturedEvidenceBasis.Supported, IsDvaCourt]

/-- An otherwise supported alternative-service assessment cannot
be attributed to a non-Magistrates' Court. -/
example : ¬ Section13AlternativeServiceJudiciallyLinkedPermitted
    { facts := {
        courtSatisfiedPrescribedServiceCannotBeEffected := True
        courtOrdersAlternativeService := True
        alternativeFormOrMannerSpecified := True }
      assessment := {
        basis := {
          evidenceSourceIdentified := True
          factsAvailableAtDecision := True
          relevantFactorsConsidered := True
          reasonsRecorded := False }
        decisionMaker := .court
        prescribedServiceCannotBeEffectedDetermined := True }
      courtQualification := {
        isMagistratesCourt := False
        isForDistrict := True
        contemplatedByMagistratesCourtsAct := True
        districtIdentity := 13 } } := by
  simp [Section13AlternativeServiceJudiciallyLinkedPermitted,
    Section13AlternativeServicePermitted,
    Section13AlternativeServiceAssessment.CourtDetermined,
    OpenTexturedEvidenceBasis.Supported, IsDvaCourt]

/-- If no alternative order is made, this link does not fabricate a court
assessment or evidence precondition. -/
example : Section13AlternativeServiceJudiciallyLinkedPermitted
    { facts := {
        courtSatisfiedPrescribedServiceCannotBeEffected := False
        courtOrdersAlternativeService := False
        alternativeFormOrMannerSpecified := False }
      assessment := {
        basis := {
          evidenceSourceIdentified := False
          factsAvailableAtDecision := False
          relevantFactorsConsidered := False
          reasonsRecorded := False }
        decisionMaker := .applicant
        prescribedServiceCannotBeEffectedDetermined := False }
      courtQualification := {
        isMagistratesCourt := False
        isForDistrict := False
        contemplatedByMagistratesCourtsAct := False
        districtIdentity := 0 } } := by
  simp [Section13AlternativeServiceJudiciallyLinkedPermitted,
    Section13AlternativeServicePermitted,
    Section13AlternativeServiceAssessment.CourtDetermined,
    OpenTexturedEvidenceBasis.Supported, IsDvaCourt]

/-- Section 13(1)(b): both personal-hand-service branches are tied
to the same qualifying residence and same complainant/respondent pair. -/
example : Section13SharedResidenceDefinitionLinkedCompliant
    { service := {
        partiesShareResidence := True
        documentSetForRespondentUnderSections5_3a_5_4_6_5a := True
        documentSetForComplainantUnderSections5_7c_6_5b := True
        respondentServedPersonallyByHand := True
        complainantServedPersonallyByHand := True }
      complainantIdentity := 11
      respondentIdentity := 22
      residenceEvidence := some {
        id := 81, kind := .house, usedAsNaturalPersonResidence := True }
      relationEvidence := some {
        complainant := 11, respondent := 22, residenceId := 81,
        shared := True, complainantUsesResidence := True,
        complainantExclusivePart := False } } := by
  simp [Section13SharedResidenceDefinitionLinkedCompliant,
    Section13SharedResidenceServiceCompliant, IsDvaResidence]

/-- The shared-residence hand-service rule cannot be linked to a different
respondent from the one recorded in the service proceeding. -/
example : ¬ Section13SharedResidenceDefinitionLinkedCompliant
    { service := {
        partiesShareResidence := True
        documentSetForRespondentUnderSections5_3a_5_4_6_5a := True
        documentSetForComplainantUnderSections5_7c_6_5b := False
        respondentServedPersonallyByHand := True
        complainantServedPersonallyByHand := False }
      complainantIdentity := 11
      respondentIdentity := 22
      residenceEvidence := some {
        id := 81, kind := .house, usedAsNaturalPersonResidence := True }
      relationEvidence := some {
        complainant := 11, respondent := 23, residenceId := 81,
        shared := True, complainantUsesResidence := True,
        complainantExclusivePart := False } } := by
  simp [Section13SharedResidenceDefinitionLinkedCompliant,
    Section13SharedResidenceServiceCompliant, IsDvaResidence]

/-- Where the parties do not share a residence, the special s 13(1)(b)
branches do not manufacture a residence-evidence precondition. -/
example : Section13SharedResidenceDefinitionLinkedCompliant
    { service := {
        partiesShareResidence := False
        documentSetForRespondentUnderSections5_3a_5_4_6_5a := True
        documentSetForComplainantUnderSections5_7c_6_5b := True
        respondentServedPersonallyByHand := False
        complainantServedPersonallyByHand := False }
      complainantIdentity := 11
      respondentIdentity := 22
      residenceEvidence := none
      relationEvidence := none } := by
  simp [Section13SharedResidenceDefinitionLinkedCompliant,
    Section13SharedResidenceServiceCompliant]

/-- Where prescribed service cannot be effected, the court may specify an
alternative form or manner. -/
example :
    Section13AlternativeServicePermitted
      { courtSatisfiedPrescribedServiceCannotBeEffected := True,
        courtOrdersAlternativeService := True,
        alternativeFormOrMannerSpecified := True } := by
  simp [Section13AlternativeServicePermitted]

/-- An alternative-service order without the court's satisfaction that
prescribed service cannot be effected is not authorised by section 13(1)(c). -/
example :
    ¬ Section13AlternativeServicePermitted
      { courtSatisfiedPrescribedServiceCannotBeEffected := False,
        courtOrdersAlternativeService := True,
        alternativeFormOrMannerSpecified := True } := by
  simp [Section13AlternativeServicePermitted]


/-- Shared-residence complainant documents must likewise be handed
personally to the complainant. -/
example :
    ¬ Section13SharedResidenceServiceCompliant
      { partiesShareResidence := True,
        documentSetForRespondentUnderSections5_3a_5_4_6_5a := False,
        documentSetForComplainantUnderSections5_7c_6_5b := True,
        respondentServedPersonallyByHand := False,
        complainantServedPersonallyByHand := False } := by
  simp [Section13SharedResidenceServiceCompliant]

/-- The special personal-hand-service branches do not apply merely because
the specified documents exist; the parties must share the residence. -/
example :
    Section13SharedResidenceServiceCompliant
      { partiesShareResidence := False,
        documentSetForRespondentUnderSections5_3a_5_4_6_5a := True,
        documentSetForComplainantUnderSections5_7c_6_5b := True,
        respondentServedPersonallyByHand := False,
        complainantServedPersonallyByHand := False } := by
  simp [Section13SharedResidenceServiceCompliant]

/-- Section 13(1)(a)'s immediacy requirement is independent of prescribed
manner and service on the affected person. -/
example :
    ¬ Section13ServiceCompliant
      { actor := Section13ServiceActor.peaceOfficer,
        place := Section13ServicePlace.placeOfStudy,
        documentServedOnPersonAffected := True,
        serviceImmediate := False,
        prescribedManner := True } := by
  simp [Section13ServiceCompliant]


/-! ## Section 1(2)(a)-(b): preserved third-party remedy and concurrent filing -/

example :
    Section1ThirdPartyHarassmentRemedyAvailable
      { complainant := 1, thirdPartyActor := 3,
        actorQualifiesAsThirdPartyActor := True,
        conductWouldBeDomesticViolenceIfCommittedByRespondent := True,
        conductConstitutesHarassmentUnderProtectionFromHarassmentAct := True } := by
  simp [Section1ThirdPartyHarassmentRemedyAvailable]

example (f : Section1ThirdPartyHarassmentRemedyFacts)
    (h : ¬ f.actorQualifiesAsThirdPartyActor) :
    ¬ Section1ThirdPartyHarassmentRemedyAvailable f := by
  intro hAvailable
  exact h hAvailable.1

example (f : Section1ThirdPartyHarassmentRemedyFacts)
    (h : ¬ f.conductWouldBeDomesticViolenceIfCommittedByRespondent) :
    ¬ Section1ThirdPartyHarassmentRemedyAvailable f := by
  intro hAvailable
  exact h hAvailable.2.1

example (f : Section1ThirdPartyHarassmentRemedyFacts)
    (h : ¬ f.conductConstitutesHarassmentUnderProtectionFromHarassmentAct) :
    ¬ Section1ThirdPartyHarassmentRemedyAvailable f := by
  intro hAvailable
  exact h hAvailable.2.2

example :
    Section1ConcurrentApplicationRouteAvailable
      { complainant := 1, paragraphAApplicationMadeAndQualifies := True,
        section4ApplicationMade := True,
        applicationsMadeSimultaneously := True } := by
  simp [Section1ConcurrentApplicationRouteAvailable]

example (f : Section1ConcurrentApplicationFacts)
    (h : ¬ f.paragraphAApplicationMadeAndQualifies) :
    ¬ Section1ConcurrentApplicationRouteAvailable f := by
  intro hAvailable
  exact h hAvailable.1

example (f : Section1ConcurrentApplicationFacts)
    (h : ¬ f.section4ApplicationMade) :
    ¬ Section1ConcurrentApplicationRouteAvailable f := by
  intro hAvailable
  exact h hAvailable.2.1

example (f : Section1ConcurrentApplicationFacts)
    (h : ¬ f.applicationsMadeSimultaneously) :
    ¬ Section1ConcurrentApplicationRouteAvailable f := by
  intro hAvailable
  exact h hAvailable.2.2


/-! ## Section 1 functionary definition ↔ section 2A reporting cross-reference -/

/-- Linked compliance entails both the operative reporting requirements
and a qualification through one of the statutory functionary routes. -/
example (link : Section2AFunctionaryDefinitionLink)
    (h : Section2AFunctionaryDefinitionLinkedCompliant link) :
    IsFunctionary link.qualification ∧
    Section2ACompliant link.report :=
  section2a_linked_compliance_preserves_qualification link h

/-- A report cannot invoke section 2A where its reporter-status assertion
has no matching statutory qualification route. -/
example :
    ¬ Section2AFunctionaryDefinitionLinkedCompliant
      { report := {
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
        qualification := {
          registeredMedicalPractitioner := False
          qualifiesAsSocialWorker := False
          educator := False
          careGiver := False
          healthCarePersonnelUnderNationalHealthAct := False
          healthCarePersonnelCategoryDesignatedByDGHealthUnder18B := False
          employedByPublicHealthEstablishment := False
          publicHealthOfficialCategoryDesignatedByDGHealthUnder18B := False
          otherPersonInGazettedMinisterialClassOrCategoryUnder2A1 := False
          otherPersonEmployedByGazettedMinisterialClassOrCategoryOfEntitiesUnder2A1 := False } } := by
  simp [Section2AFunctionaryDefinitionLinkedCompliant,
    Section2AFunctionaryDefinitionLinkCoherent, IsFunctionary,
    Section2ACompliant]

/-- The health-care route retains its conjunctive National Health Act and
section 18B designation requirements when used as a functionary route. -/
example (q : FunctionaryQualification)
    (h : IsFunctionary q)
    (hnha : q.healthCarePersonnelUnderNationalHealthAct)
    (hnotOther :
      ¬ (q.registeredMedicalPractitioner ∧
        ∃ m, q.medicalPractitionerEvidence = some m ∧ IsDvaMedicalPractitioner m) ∧
      ¬ (q.qualifiesAsSocialWorker ∧
        ∃ sw, q.socialWorkerEvidence = some sw ∧ IsDvaSocialWorker sw) ∧
      ¬ (q.educator ∧
        ∃ e, q.educatorEvidence = some e ∧ IsDvaEducator e) ∧
      ¬ (q.careGiver ∧
        ∃ c, q.careGiverEvidence = some c ∧ IsDvaCareGiver c) ∧
      ¬ (q.employedByPublicHealthEstablishment ∧
        q.publicHealthOfficialCategoryDesignatedByDGHealthUnder18B) ∧
      ¬ q.otherPersonInGazettedMinisterialClassOrCategoryUnder2A1 ∧
      ¬ q.otherPersonEmployedByGazettedMinisterialClassOrCategoryOfEntitiesUnder2A1) :
    q.healthCarePersonnelCategoryDesignatedByDGHealthUnder18B :=
  (functionary_health_care_personnel_requires_both_conditions q h hnha hnotOther).2


/-! ## Section 1 Minister definition ↔ section 2A(1) designation -/

/-- A section 2A(1) designation through the person-class route must be
issued by the qualified Minister, published in the Gazette and tied to the
same otherwise-unenumerated person used by the functionary qualification. -/
example :
    Section2AMinisterialDesignationDefinitionLinked
      { minister := {
          cabinetMemberResponsibleForAdministrationOfJustice := True }
        designationDate := ⟨2023, 4, 14⟩
        ministerialPortfolio := .justiceAndCorrectionalServices
        functionary := {
          registeredMedicalPractitioner := False
          qualifiesAsSocialWorker := False
          educator := False
          careGiver := False
          healthCarePersonnelUnderNationalHealthAct := False
          healthCarePersonnelCategoryDesignatedByDGHealthUnder18B := False
          employedByPublicHealthEstablishment := False
          publicHealthOfficialCategoryDesignatedByDGHealthUnder18B := False
          otherPersonInGazettedMinisterialClassOrCategoryUnder2A1 := True
          otherPersonEmployedByGazettedMinisterialClassOrCategoryOfEntitiesUnder2A1 := False }
        noticeIssuedByMinister := True
        noticePublishedInGazette := True
        sameMinisterAsIssuer := True
        sameDesignatedPersonAsFunctionary := True
        personBelongsToDesignatedClassOrCategory := True
        personEmployedByDesignatedClassOrCategoryOfEntities := False } := by
  simp [Section2AMinisterialDesignationDefinitionLinked,
    Section2AOtherPersonNotOtherwiseEnumerated, IsDvaMinister,
    ministerResponsibleOn, ResponsibilityDate.code,
    ministerialTransferEffectiveDate]

/-- The alternative section 2A(1)(b) employment-class route remains
distinct and is evaluated against the office-holder responsible on the
designation date. -/
example :
    Section2AMinisterialDesignationDefinitionLinked
      { minister := {
          cabinetMemberResponsibleForAdministrationOfJustice := True }
        designationDate := ⟨2026, 12, 22⟩
        ministerialPortfolio := .justiceAndConstitutionalDevelopment
        functionary := {
          registeredMedicalPractitioner := False
          qualifiesAsSocialWorker := False
          educator := False
          careGiver := False
          healthCarePersonnelUnderNationalHealthAct := False
          healthCarePersonnelCategoryDesignatedByDGHealthUnder18B := False
          employedByPublicHealthEstablishment := False
          publicHealthOfficialCategoryDesignatedByDGHealthUnder18B := False
          otherPersonInGazettedMinisterialClassOrCategoryUnder2A1 := False
          otherPersonEmployedByGazettedMinisterialClassOrCategoryOfEntitiesUnder2A1 := True }
        noticeIssuedByMinister := True
        noticePublishedInGazette := True
        sameMinisterAsIssuer := True
        sameDesignatedPersonAsFunctionary := True
        personBelongsToDesignatedClassOrCategory := False
        personEmployedByDesignatedClassOrCategoryOfEntities := True } := by
  simp [Section2AMinisterialDesignationDefinitionLinked,
    Section2AOtherPersonNotOtherwiseEnumerated, IsDvaMinister,
    ministerResponsibleOn, ResponsibilityDate.code,
    ministerialTransferEffectiveDate]

/-- The linked designation route actually entails the section 1
functionary predicate, rather than merely recording an issuer identity. -/
example (link : Section2AMinisterialDesignationDefinitionLink)
    (h : Section2AMinisterialDesignationDefinitionLinked link) :
    IsFunctionary link.functionary :=
  section2a_ministerial_designation_yields_functionary link h

/-- A section 2A(1) designation without Gazette publication cannot
satisfy the statutory designation route. -/
example (link : Section2AMinisterialDesignationDefinitionLink)
    (hNoGazette : ¬ link.noticePublishedInGazette) :
    ¬ Section2AMinisterialDesignationDefinitionLinked link := by
  intro hLinked
  exact hNoGazette
    (section2a_ministerial_designation_requires_gazette_notice link hLinked)

/-- A designation cannot be attributed to a person who does not satisfy
the section 1 Minister definition. -/
example :
    ¬ Section2AMinisterialDesignationDefinitionLinked
      { minister := {
          cabinetMemberResponsibleForAdministrationOfJustice := False }
        designationDate := ⟨2023, 4, 14⟩
        ministerialPortfolio := .justiceAndCorrectionalServices
        functionary := {
          registeredMedicalPractitioner := False
          qualifiesAsSocialWorker := False
          educator := False
          careGiver := False
          healthCarePersonnelUnderNationalHealthAct := False
          healthCarePersonnelCategoryDesignatedByDGHealthUnder18B := False
          employedByPublicHealthEstablishment := False
          publicHealthOfficialCategoryDesignatedByDGHealthUnder18B := False
          otherPersonInGazettedMinisterialClassOrCategoryUnder2A1 := True
          otherPersonEmployedByGazettedMinisterialClassOrCategoryOfEntitiesUnder2A1 := False }
        noticeIssuedByMinister := True
        noticePublishedInGazette := True
        sameMinisterAsIssuer := True
        sameDesignatedPersonAsFunctionary := True
        personBelongsToDesignatedClassOrCategory := True
        personEmployedByDesignatedClassOrCategoryOfEntities := False } := by
  simp [Section2AMinisterialDesignationDefinitionLinked, IsDvaMinister]

/-- Section 2A(1)'s Ministerial power cannot be exercised under this link
before the subsection's 14 April 2023 commencement. -/
example :
    ¬ Section2AMinisterialDesignationDefinitionLinked
      { minister := {
          cabinetMemberResponsibleForAdministrationOfJustice := True }
        designationDate := ⟨2023, 4, 13⟩
        ministerialPortfolio := .justiceAndCorrectionalServices
        functionary := {
          registeredMedicalPractitioner := False
          qualifiesAsSocialWorker := False
          educator := False
          careGiver := False
          healthCarePersonnelUnderNationalHealthAct := False
          healthCarePersonnelCategoryDesignatedByDGHealthUnder18B := False
          employedByPublicHealthEstablishment := False
          publicHealthOfficialCategoryDesignatedByDGHealthUnder18B := False
          otherPersonInGazettedMinisterialClassOrCategoryUnder2A1 := True
          otherPersonEmployedByGazettedMinisterialClassOrCategoryOfEntitiesUnder2A1 := False }
        noticeIssuedByMinister := True
        noticePublishedInGazette := True
        sameMinisterAsIssuer := True
        sameDesignatedPersonAsFunctionary := True
        personBelongsToDesignatedClassOrCategory := True
        personEmployedByDesignatedClassOrCategoryOfEntities := False } := by
  intro hLinked
  have hDate := hLinked.2.1
  change 20230414 ≤ 20230413 at hDate
  exact (by decide : ¬ 20230414 ≤ 20230413) hDate

/-- A directly enumerated functionary cannot be re-labelled as an "other
person" to bypass the statutory boundary in s 1(1)(b). -/
example :
    ¬ Section2AMinisterialDesignationDefinitionLinked
      { minister := {
          cabinetMemberResponsibleForAdministrationOfJustice := True }
        designationDate := ⟨2023, 4, 14⟩
        ministerialPortfolio := .justiceAndCorrectionalServices
        functionary := {
          registeredMedicalPractitioner := True
          medicalPractitionerEvidence := some {
            registeredUnderHealthProfessionsAct := True }
          qualifiesAsSocialWorker := False
          educator := False
          careGiver := False
          healthCarePersonnelUnderNationalHealthAct := False
          healthCarePersonnelCategoryDesignatedByDGHealthUnder18B := False
          employedByPublicHealthEstablishment := False
          publicHealthOfficialCategoryDesignatedByDGHealthUnder18B := False
          otherPersonInGazettedMinisterialClassOrCategoryUnder2A1 := True
          otherPersonEmployedByGazettedMinisterialClassOrCategoryOfEntitiesUnder2A1 := False }
        noticeIssuedByMinister := True
        noticePublishedInGazette := True
        sameMinisterAsIssuer := True
        sameDesignatedPersonAsFunctionary := True
        personBelongsToDesignatedClassOrCategory := True
        personEmployedByDesignatedClassOrCategoryOfEntities := False } := by
  simp [Section2AMinisterialDesignationDefinitionLinked,
    Section2AOtherPersonNotOtherwiseEnumerated]

/-- A published notice does not cure a missing same-person link between
the designated class member and the asserted functionary. -/
example :
    ¬ Section2AMinisterialDesignationDefinitionLinked
      { minister := {
          cabinetMemberResponsibleForAdministrationOfJustice := True }
        designationDate := ⟨2023, 4, 14⟩
        ministerialPortfolio := .justiceAndCorrectionalServices
        functionary := {
          registeredMedicalPractitioner := False
          qualifiesAsSocialWorker := False
          educator := False
          careGiver := False
          healthCarePersonnelUnderNationalHealthAct := False
          healthCarePersonnelCategoryDesignatedByDGHealthUnder18B := False
          employedByPublicHealthEstablishment := False
          publicHealthOfficialCategoryDesignatedByDGHealthUnder18B := False
          otherPersonInGazettedMinisterialClassOrCategoryUnder2A1 := True
          otherPersonEmployedByGazettedMinisterialClassOrCategoryOfEntitiesUnder2A1 := False }
        noticeIssuedByMinister := True
        noticePublishedInGazette := True
        sameMinisterAsIssuer := True
        sameDesignatedPersonAsFunctionary := False
        personBelongsToDesignatedClassOrCategory := True
        personEmployedByDesignatedClassOrCategoryOfEntities := False } := by
  simp [Section2AMinisterialDesignationDefinitionLinked,
    Section2AOtherPersonNotOtherwiseEnumerated, IsDvaMinister,
    ministerResponsibleOn, ResponsibilityDate.code,
    ministerialTransferEffectiveDate]

/-- Section 10(1)-(2): complainant application status is carried
consistently into the merits assessment and the free-and-voluntary gate. -/
example : Section10ApplicationMeritsLinkedPermitted
    { application := {
        applicant := .complainant
        prescribedManner := True
        writtenNoticeToOtherParty := True
        writtenNoticeToCourt := True }
      merits := {
        materialChangeSinceOriginalOrder := True
        goodCauseAssessment := {
          basis := {
            evidenceSourceIdentified := False
            factsAvailableAtDecision := False
            relevantFactorsConsidered := False
            reasonsRecorded := False }
          decisionMaker := .court
          goodCauseFound := True }
        properServiceOnRespondent := True
        applicantIsComplainant := True
        complainantApplicationFreeAndVoluntary := True
        courtGrantsVariationOrSetAside := True } } := by
  simp [Section10ApplicationMeritsLinkedPermitted,
    Section10ApplicationCompliant, Section10OrderPermitted,
    GoodCauseAssessment.CourtDetermined]

/-- A respondent application is not reclassified as a complainant
application in the court's merits assessment. -/
example : Section10ApplicationMeritsLinkedPermitted
    { application := {
        applicant := .respondent
        prescribedManner := True
        writtenNoticeToOtherParty := True
        writtenNoticeToCourt := True }
      merits := {
        materialChangeSinceOriginalOrder := True
        goodCauseAssessment := {
          basis := {
            evidenceSourceIdentified := False
            factsAvailableAtDecision := False
            relevantFactorsConsidered := False
            reasonsRecorded := False }
          decisionMaker := .court
          goodCauseFound := True }
        properServiceOnRespondent := True
        applicantIsComplainant := False
        complainantApplicationFreeAndVoluntary := False
        courtGrantsVariationOrSetAside := True } } := by
  simp [Section10ApplicationMeritsLinkedPermitted,
    Section10ApplicationCompliant, Section10OrderPermitted,
    GoodCauseAssessment.CourtDetermined]

/-- A mismatch between the prescribed applicant and merits role is
rejected even if the standalone merits predicate is otherwise satisfied. -/
example : ¬ Section10ApplicationMeritsLinkedPermitted
    { application := {
        applicant := .complainant
        prescribedManner := True
        writtenNoticeToOtherParty := True
        writtenNoticeToCourt := True }
      merits := {
        materialChangeSinceOriginalOrder := True
        goodCauseAssessment := {
          basis := {
            evidenceSourceIdentified := False
            factsAvailableAtDecision := False
            relevantFactorsConsidered := False
            reasonsRecorded := False }
          decisionMaker := .court
          goodCauseFound := True }
        properServiceOnRespondent := True
        applicantIsComplainant := False
        complainantApplicationFreeAndVoluntary := False
        courtGrantsVariationOrSetAside := True } } := by
  simp [Section10ApplicationMeritsLinkedPermitted,
    Section10ApplicationCompliant, Section10OrderPermitted,
    GoodCauseAssessment.CourtDetermined]

/-! ## Section 1 clerk definition ↔ operative clerk duties -/

/-- A clerk appointed under the Magistrates' Courts Act qualifies for the
section 4, section 5, section 10 and section 13 actor links. -/
example (link : Section4ClerkDefinitionLink)
    (h : Section4ClerkDefinitionLinkedCompliant link) :
    IsDvaClerkOfCourt link.qualification :=
  section4_clerk_link_preserves_statutory_qualification link h

example (link : Section5ClerkDefinitionLink)
    (h : Section5ClerkDefinitionLinkedCompliant link) :
    IsDvaClerkOfCourt link.qualification :=
  section5_clerk_link_preserves_statutory_qualification link h

example (link : Section10ClerkDefinitionLink)
    (h : Section10ClerkDefinitionLinkedCompliant link)
    (hOutcome : link.outcome.orderVariedOrSetAside) :
    IsDvaClerkOfCourt link.qualification :=
  section10_clerk_link_preserves_statutory_qualification link h hOutcome

/-- Section 10(3): where no variation or setting aside occurs, no clerk
notification duty is activated and no clerk qualification is demanded. -/
example :
    Section10ClerkDefinitionLinkedCompliant
      { qualification :=
          { appointedUnderMagistratesCourtsActSection13 := False
            isAssistantClerkSoAppointed := False }
        outcome :=
          { orderVariedOrSetAside := False
            prescribedNoticeForwardedToComplainant := False
            prescribedNoticeForwardedToRespondent := False } } := by
  simp [Section10ClerkDefinitionLinkedCompliant,
    Section10OutcomeAdministrationDuty, IsDvaClerkOfCourt]

/-- Section 10(3): once the order is varied or set aside, an unqualified
clerk cannot satisfy the linked notification duty. -/
example :
    ¬ Section10ClerkDefinitionLinkedCompliant
      { qualification :=
          { appointedUnderMagistratesCourtsActSection13 := False
            isAssistantClerkSoAppointed := False }
        outcome :=
          { orderVariedOrSetAside := True
            prescribedNoticeForwardedToComplainant := True
            prescribedNoticeForwardedToRespondent := True } } := by
  simp [Section10ClerkDefinitionLinkedCompliant,
    Section10OutcomeAdministrationDuty, IsDvaClerkOfCourt]

example (link : Section13ClerkDefinitionLink)
    (h : Section13ClerkDefinitionLinkedCompliant link)
    (hClerk : link.service.actor = .clerkOfCourt) :
    IsDvaClerkOfCourt link.qualification :=
  section13_clerk_route_requires_statutory_qualification link h hClerk

/-- An unappointed person cannot satisfy a section 4 clerk duty link merely
because the record carries the clerk role. -/
example :
    ¬ IsDvaClerkOfCourt
      { appointedUnderMagistratesCourtsActSection13 := False
        isAssistantClerkSoAppointed := False } := by
  simp [IsDvaClerkOfCourt]

/-- An assistant clerk appointed under the same statutory route remains
within the section 1 definition. -/
example :
    IsDvaClerkOfCourt
      { appointedUnderMagistratesCourtsActSection13 := False
        isAssistantClerkSoAppointed := True } := by
  simp [IsDvaClerkOfCourt]


/-! ## Section 1 sheriff and peace-officer qualifications ↔ section 13 service -/

/-- A section 13 sheriff service route preserves the statutory sheriff
qualification, including an acting sheriff appointed under section 5. -/
example (link : Section13SheriffDefinitionLink)
    (h : Section13SheriffDefinitionLinkedCompliant link)
    (hSheriff : link.service.actor = .sheriff) :
    IsDvaSheriff link.qualification :=
  section13_sheriff_route_requires_statutory_qualification link h hSheriff

/-- An unappointed person cannot satisfy the section 13 sheriff route merely
because the service record labels that person a sheriff. -/
example :
    ¬ IsDvaSheriff
      { appointedUnderSheriffsActSection2 := False
        actingSheriffAppointedUnderSection5 := False } := by
  simp [IsDvaSheriff]

/-- An acting sheriff appointed under the statutory route remains qualified. -/
example :
    IsDvaSheriff
      { appointedUnderSheriffsActSection2 := False
        actingSheriffAppointedUnderSection5 := True } := by
  simp [IsDvaSheriff]

/-- A section 13 peace-officer service route preserves the incorporated CPA
qualification. -/
example (link : Section13PeaceOfficerDefinitionLink)
    (h : Section13PeaceOfficerDefinitionLinkedCompliant link)
    (hPeaceOfficer : link.service.actor = .peaceOfficer) :
    IsDvaPeaceOfficer link.qualification :=
  section13_peace_officer_route_requires_statutory_qualification
    link h hPeaceOfficer

/-- An unqualified person cannot satisfy the section 13 peace-officer route. -/
example :
    ¬ IsDvaPeaceOfficer
      { qualifiesAsPeaceOfficerUnderCriminalProcedureActSection1 := False } := by
  simp [IsDvaPeaceOfficer]


/-! ## Section 1 peace-officer definition ↔ section 3 powers and duties -/

/-- Section 3(1)'s discretionary arrest route consumes the defined peace-
officer qualification without changing its distinct reasonable-suspicion
threshold. -/
example (link : Section3ArrestDefinitionLink)
    (h : Section3MayArrestDefinitionLinkedPermitted link) :
    IsDvaPeaceOfficer link.qualification :=
  section3_discretionary_arrest_requires_qualified_peace_officer link h

/-- Section 3(2)'s mandatory arrest route independently consumes the same
defined-term qualification and retains its reasonable-belief threshold. -/
example (link : Section3ArrestDefinitionLink)
    (h : Section3MustArrestDefinitionLinkedRequired link) :
    IsDvaPeaceOfficer link.qualification :=
  section3_mandatory_arrest_requires_qualified_peace_officer link h

/-- A person cannot exercise either section 3 arrest route as a peace officer
merely by being labelled as one in the facts. -/
example (facts : Section3ArrestFacts) (hActor : facts.peaceOfficer) :
    ¬ Section3ArrestDefinitionLinkedCompliant
      { facts := facts
        qualification := {
          qualifiesAsPeaceOfficerUnderCriminalProcedureActSection1 := False }
        qualificationIdentity := 1 } := by
  intro h
  exact (by simpa [IsDvaPeaceOfficer] using (h hActor).2)

/-- Section 3(3)'s non-SAPS assistance route also consumes the defined
peace-officer qualification for the responding officer. -/
example (link : Section3AssistanceDefinitionLink)
    (h : Section3AssistanceDefinitionLinkedCompliant link) :
    IsDvaPeaceOfficer link.qualification :=
  section3_assistance_requires_qualified_peace_officer link h

/-- A responding non-SAPS officer does not satisfy the section 3(3)
definition link without the incorporated peace-officer qualification. -/
example (facts : Section3AssistanceFacts) (hActor : facts.peaceOfficer) :
    ¬ Section3AssistanceDefinitionLinkedCompliant
      { facts := facts
        qualification := {
          qualifiesAsPeaceOfficerUnderCriminalProcedureActSection1 := False }
        qualificationIdentity := 1 } := by
  intro h
  exact (by simpa [IsDvaPeaceOfficer] using (h.2 hActor).2)



/-- Section 3(1)-(2): a qualified peace officer still cannot satisfy the
arrest link when the operation record identifies a different person. -/
example (facts : Section3ArrestFacts) (hActor : facts.peaceOfficer)
    (hMismatch : 1 ≠ facts.peaceOfficerIdentity) :
    ¬ Section3ArrestDefinitionLinkedCompliant
      { facts := facts
        qualification := {
          qualifiesAsPeaceOfficerUnderCriminalProcedureActSection1 := True }
        qualificationIdentity := 1 } := by
  intro h
  exact hMismatch ((h hActor).1)

/-- Section 3(3): a qualified responding peace officer cannot satisfy the
assistance link with a different operation-record identity token. -/
example (facts : Section3AssistanceFacts)
    (hMismatch : 1 ≠ facts.peaceOfficerIdentity) :
    ¬ Section3AssistanceDefinitionLinkedCompliant
      { facts := facts
        qualification := {
          qualifiesAsPeaceOfficerUnderCriminalProcedureActSection1 := True }
        qualificationIdentity := 1 } := by
  intro h
  exact hMismatch ((h.2 h.1.1).1)

/-- The section 3(3) positive projection exposes both the identity join and
the incorporated peace-officer qualification from the full compliance link. -/
example (link : Section3AssistanceDefinitionLink)
    (h : Section3AssistanceDefinitionLinkedCompliant link) :
    link.qualificationIdentity = link.facts.peaceOfficerIdentity ∧
      IsDvaPeaceOfficer link.qualification :=
  section3_assistance_requires_same_qualified_peace_officer_identity link h

/-! ## Section 1 service-actor qualifications ↔ sections 5 and 6 -/

/-- Section 5 interim service consumes the selected section 13 actor's
qualification rather than treating the packet's aggregate actor flag as proof. -/
example (link : Section5InterimServiceDefinitionLink)
    (h : Section5InterimServiceDefinitionLinkedCompliant link)
    (hSheriff : link.actorQualification.service.actor = .sheriff) :
    IsDvaSheriff link.actorQualification.sheriffQualification :=
  section5_interim_service_sheriff_requires_statutory_qualification
    link h hSheriff

/-- Section 5 peace-officer service requires both the incorporated CPA
qualification and identification by the court. -/
example (link : Section5InterimServiceDefinitionLink)
    (h : Section5InterimServiceDefinitionLinkedCompliant link)
    (hPeaceOfficer : link.actorQualification.service.actor = .peaceOfficer) :
    IsDvaPeaceOfficer link.actorQualification.peaceOfficerQualification ∧
      link.actorQualification.peaceOfficerIdentifiedByCourt :=
  section5_interim_service_peace_officer_requires_qualification_and_court_identification
    link h hPeaceOfficer

/-- A section 5 service record cannot qualify an unappointed sheriff merely
by selecting the sheriff actor variant. -/
example :
    ¬ DvaServiceActorDefinitionLinkedCompliant
      { service := {
          actor := .sheriff
          place := .residence
          documentServedOnPersonAffected := True
          serviceImmediate := True
          prescribedManner := True
          residenceEvidence := some {
            id := 4, kind := .house, usedAsNaturalPersonResidence := True } }
        clerkQualification := {
          appointedUnderMagistratesCourtsActSection13 := False
          isAssistantClerkSoAppointed := False }
        sheriffQualification := {
          appointedUnderSheriffsActSection2 := False
          actingSheriffAppointedUnderSection5 := False }
        peaceOfficerQualification := {
          qualifiesAsPeaceOfficerUnderCriminalProcedureActSection1 := False }
        peaceOfficerIdentifiedByCourt := True } := by
  simp [DvaServiceActorDefinitionLinkedCompliant,
    Section13ServiceCompliant, IsDvaSheriff]

/-- Peace-officer qualification alone does not replace the statutory
identification-by-the-court requirement in the s 5/6 service route. -/
example :
    ¬ DvaServiceActorDefinitionLinkedCompliant
      { service := {
          actor := .peaceOfficer
          place := .residence
          documentServedOnPersonAffected := True
          serviceImmediate := True
          prescribedManner := True
          residenceEvidence := some {
            id := 4, kind := .house, usedAsNaturalPersonResidence := True } }
        clerkQualification := {
          appointedUnderMagistratesCourtsActSection13 := False
          isAssistantClerkSoAppointed := False }
        sheriffQualification := {
          appointedUnderSheriffsActSection2 := False
          actingSheriffAppointedUnderSection5 := False }
        peaceOfficerQualification := {
          qualifiesAsPeaceOfficerUnderCriminalProcedureActSection1 := True }
        peaceOfficerIdentifiedByCourt := False } := by
  simp [DvaServiceActorDefinitionLinkedCompliant,
    Section13ServiceCompliant, IsDvaPeaceOfficer]

/-- Section 6 final-order administration cannot omit the authorised service
actor condition when all other administration duties are satisfied. -/
example :
    ¬ Section6FinalOrderAdministrationCompliant
      { finalOrderIssued := True
        originalOrderServedOnRespondentWithin48HoursOrAsSoonAsReasonablyPossible := True
        servedByClerkSheriffOrIdentifiedPeaceOfficer := False
        certifiedOrderAndOriginalWarrantServedOnComplainant := True
        orderAndWarrantForwardedImmediatelyToChosenPoliceStation := True
        finalOrderCaptured := True
        warrantCaptured := True
        respondentServiceReturnCaptured := True
        complainantServiceReturnsCaptured := True
        forwardingClerkIdentity := 1 } := by
  simp [Section6FinalOrderAdministrationCompliant]

/-- Section 6 keeps respondent and complainant service events distinct and
requires the selected actor for each to meet its own statutory qualification. -/
example (link : Section6FinalOrderServiceDefinitionLink)
    (h : Section6FinalOrderServiceDefinitionLinkedCompliant link)
    (hPeaceOfficer :
      link.complainantServiceActor.service.actor = .peaceOfficer) :
    IsDvaPeaceOfficer link.complainantServiceActor.peaceOfficerQualification ∧
      link.complainantServiceActor.peaceOfficerIdentifiedByCourt :=
  section6_final_order_service_complainant_peace_officer_qualified_and_identified
    link h hPeaceOfficer


/-! ## Section 1 electronic-disclosure definition ↔ section 5B gateway -/

/-- A send by means of a qualifying electronic communications service is
consumed by the section 5B direction gateway. -/
example (link : Section5BElectronicDisclosureDefinitionLink)
    (h : Section5BElectronicDisclosureLinkedDirectionPermitted link) :
    IsDvaElectronicDisclosure link.disclosure ∧
    Section5BDirectionPermitted link.directionGateway :=
  section5b_linked_direction_uses_defined_disclosure link h

/-- The storage limb cannot enter the section 5B route when the stored
content is not viewable, copyable or downloadable. -/
example :
    ¬ Section5BElectronicDisclosureLinkedDirectionPermitted
      { disclosure := {
          act := .storeOnAccessibleNetwork
          isElectronicCommunication := True
          madeByMeansOfElectronicCommunicationsService := True
          storedContentOnElectronicCommunicationsNetwork := True
          storedContentCanBeViewedCopiedOrDownloaded := False }
        directionGateway := {
          section4ApplicationMade := True
          electronicCommunicationUsedToCommitDomesticViolence := True
          necessaryToDetermineWhetherRespondentDisclosedCommunication := True
          providerBelievedAbleToFurnishParticulars := True } } := by
  simp [Section5BElectronicDisclosureLinkedDirectionPermitted,
    Section5BElectronicDisclosureDefinitionLinkCoherent,
    IsDvaElectronicDisclosure, Section5BDirectionPermitted]

/-- The link-disclosure limb also retains the network-accessibility condition. -/
example :
    ¬ IsDvaElectronicDisclosure
      { act := .provideLinkToStoredContent
        isElectronicCommunication := True
        madeByMeansOfElectronicCommunicationsService := True
        storedContentOnElectronicCommunicationsNetwork := True
        storedContentCanBeViewedCopiedOrDownloaded := False } := by
  simp [IsDvaElectronicDisclosure]

/-- Section 17(3): the service-provider route has a R10 000 fine cap
and no imprisonment penalty under this subsection. -/
example :
    (Section17_3PenaltyForActor .serviceProvider).fineMaximumRand =
      some 10000 ∧
    (Section17_3PenaltyForActor .serviceProvider).imprisonmentMaximumMonths =
      none ∧
    !(Section17_3PenaltyForActor .serviceProvider).imprisonmentMayBeImposed := by
  simp [Section17_3PenaltyForActor]

/-- Section 17(3): an employee may receive a fine, imprisonment up to six
months, or both; the subsection supplies no numeric fine ceiling. -/
example :
    (Section17_3PenaltyForActor .employee).fineMaximumRand = none ∧
    (Section17_3PenaltyForActor .employee).imprisonmentMaximumMonths =
      some 6 ∧
    (Section17_3PenaltyForActor .employee).fineMayBeImposed ∧
    (Section17_3PenaltyForActor .employee).imprisonmentMayBeImposed ∧
    (Section17_3PenaltyForActor .employee).bothFineAndImprisonmentMayBeImposed := by
  simp [Section17_3PenaltyForActor]

/-- The legacy employee penalty projection remains consistent with the
actor-specific section 17(3) record. -/
example :
    Section17_3EmployeePenalty = ⟨6,true,true,true⟩ := by
  rfl


/-! ## Section 8(4): immediate written-notice fallback -/

/-- Where the member finds insufficient grounds for arrest, the prescribed
notice route is compliant only when the notice is handed over immediately,
contains the required particulars and certification, and its duplicate
original is immediately forwarded to the clerk. -/
example :
    Section8BreachResponseCompliant
      { warrantAndPrescribedBreachAffidavitPresented := True
        reasonableSuspicionAssessment := {
          basis := {
            evidenceSourceIdentified := True
            factsAvailableAtDecision := True
            relevantFactorsConsidered := True
            reasonsRecorded := True }
          decisionMaker := .sapsMember
          outcome := .insufficientGroundsForArrest }
        riskToSafetyHealthWellbeingOrPropertyConsidered := True
        seriousnessOfAllegedBreachConsidered := True
        timeSinceAllegedBreachConsidered := True
        priorHarmInDomesticRelationshipConsidered := True
        memberImmediatelyArrestsRespondent := False
        prescribedWrittenNoticeHandedToRespondent := True
        prescribedWrittenNoticeImmediatelyHandedToRespondent := True
        writtenNoticeInPrescribedForm := True

        respondentNameResidentialWorkAddressAndOccupationOrStatusSpecified := True

        courtAndAppearanceDateAndTimeSpecified := True

        section17_1_aChargeSpecified := True

        memberSignedCertificateOfHandingAndExplanation := True
        duplicateOriginalImmediatelyForwardedToClerk := True } := by
  change True → _
  intro _
  refine ⟨rfl, True.intro, True.intro, True.intro, True.intro, ?_⟩
  change (¬ False ∧ True ∧ True ∧ True ∧ True ∧ True ∧ True ∧ True ∧ True)
  simp

/-- Section 8(4)(c) negative regression: handing over the prescribed
notice without doing so immediately is not compliant. -/
example :
    ¬ Section8BreachResponseCompliant
      { warrantAndPrescribedBreachAffidavitPresented := True
        reasonableSuspicionAssessment := {
          basis := {
            evidenceSourceIdentified := True
            factsAvailableAtDecision := True
            relevantFactorsConsidered := True
            reasonsRecorded := True }
          decisionMaker := .sapsMember
          outcome := .insufficientGroundsForArrest }
        riskToSafetyHealthWellbeingOrPropertyConsidered := True
        seriousnessOfAllegedBreachConsidered := True
        timeSinceAllegedBreachConsidered := True
        priorHarmInDomesticRelationshipConsidered := True
        memberImmediatelyArrestsRespondent := False
        prescribedWrittenNoticeHandedToRespondent := True
        prescribedWrittenNoticeImmediatelyHandedToRespondent := False
        writtenNoticeInPrescribedForm := True

        respondentNameResidentialWorkAddressAndOccupationOrStatusSpecified := True

        courtAndAppearanceDateAndTimeSpecified := True

        section17_1_aChargeSpecified := True

        memberSignedCertificateOfHandingAndExplanation := True
        duplicateOriginalImmediatelyForwardedToClerk := True } := by
  simp [Section8BreachResponseCompliant,
    Section8HarmSuspicionAssessment.SAPSMemberAssessmentMade]


/-! ## Section 4A(7)(c) and (10): conditional residence entry -/

/-- A member's actual entry is permitted by the execution model only where
the notice directs the section 4A(7)(c) entry action and the member has been
prevented from seeing the complainant; prescribed execution remains required. -/
example :
    Section4AExecutionCompliant
      { noticeDirectsVisitOrEntry := True
        noticeDirectsEntryUnderSection4A7c := True
        memberActuallyEntersJointResidence := True
        memberPreventedFromSeeingComplainant := True
        memberExecutesInPrescribedManner := True } := by
  simp [Section4AExecutionCompliant]

/-- Section 4A(7)(c) negative regression: a member cannot rely on the
conditional entry power where they have not been prevented from seeing
the complainant. -/
example :
    ¬ Section4AExecutionCompliant
      { noticeDirectsVisitOrEntry := True
        noticeDirectsEntryUnderSection4A7c := True
        memberActuallyEntersJointResidence := True
        memberPreventedFromSeeingComplainant := False
        memberExecutesInPrescribedManner := True } := by
  simp [Section4AExecutionCompliant]


/-! ## Clerk identity correlation: deliberate mismatch rejection -/

/-- Section 6(6)(a): a forwarding actor with a different correlation token
cannot satisfy the qualified-clerk link. -/
example (link : Section6ClerkForwardingDefinitionLink)
    (h : Section6ClerkForwardingDefinitionLinkedCompliant link)
    (hIssued : link.administration.finalOrderIssued)
    (hMismatch :
      link.qualificationClerkIdentity ≠ link.administration.forwardingClerkIdentity) :
    False :=
  hMismatch ((h.2 hIssued).1)

/-- Section 6(2A)(a): a different notification actor token is rejected when
the complainant-absence trigger activates the clerk duty. -/
example (link : Section6MandatoryExtensionClerkDefinitionLink)
    (h : Section6MandatoryExtensionClerkDefinitionLinkedCompliant link)
    (hTriggered : ¬ link.facts.complainantAppeared)
    (hMismatch :
      link.qualificationClerkIdentity ≠ link.facts.notificationClerkIdentity) :
    False :=
  hMismatch ((h.2 hTriggered).1)

/-- Section 6(2B)(b): a different notification actor token is rejected only
on the new-return-date branch. -/
example (link : Section6DiscretionaryNewDateClerkDefinitionLink)
    (h : Section6DiscretionaryNewDateClerkDefinitionLinkedCompliant link)
    (hNewDate :
      link.facts.disposition = some .newReturnDateForOralEvidence)
    (hMismatch :
      link.qualificationClerkIdentity ≠ link.facts.notificationClerkIdentity) :
    False :=
  hMismatch ((h.2 hNewDate).1)

/-- Section 8(3): a replacement-warrant issuer with a different token is
not the clerk whose qualification is linked to the statutory duty. -/
example (link : Section8ReplacementWarrantClerkDefinitionLink)
    (h : Section8ReplacementWarrantClerkDefinitionLinkedCompliant link)
    (hTrigger :
      link.facts.prescribedAffidavitFiled ∧
      link.facts.statesWarrantRequiredForProtection ∧
      (link.facts.existingWarrantExecutedAndCancelled ∨
        link.facts.existingWarrantLostOrDestroyed))
    (hMismatch :
      link.qualificationClerkIdentity ≠
        link.facts.issuerClerkIdentity) :
    False :=
  hMismatch ((h.2 hTrigger).1)

/-- Section 9(2): a different referral-actor token is rejected for the
firearm/arm route. -/
example (link : Section9CustodyClerkDefinitionLink)
    (h : Section9CustodyClerkDefinitionLinkedCompliant link)
    (hFirearm :
      link.custody.weaponClass = .firearmOrArmUnderFirearmsControlAct)
    (hMismatch :
      link.qualificationClerkIdentity ≠ link.custody.referralClerkIdentity) :
    False := by
  cases hClass : link.custody.weaponClass with
  | firearmOrArmUnderFirearmsControlAct =>
      have hLinked :
          link.qualificationClerkIdentity = link.custody.referralClerkIdentity ∧
            IsDvaClerkOfCourt link.qualification := by
        simpa [hClass] using h.2
      exact hMismatch hLinked.1
  | otherWeapon =>
      simp [hClass] at hFirearm

/-- Section 9(4)(a): a different notifier token is rejected after a final
protection order. -/
example (link : Section9FinalOrderClerkDefinitionLink)
    (h : Section9FinalOrderClerkDefinitionLinkedCompliant link)
    (hFinal : link.review.finalProtectionOrderIssued)
    (hMismatch :
      link.qualificationClerkIdentity ≠ link.review.notifierClerkIdentity) :
    False :=
  hMismatch ((h.2 hFinal).1)



/- Section 2A(3): a matching report ID does not cure a mismatched
functionary identity. -/
example (report : Section2AReportFacts) (protection : ReportingProtectionFacts)
    (hReportId : report.reportIdentity = some 101)
    (hProtectionId : protection.reportIdentity = 101)
    (hReporterId : report.reporterIdentity = some 7)
    (hProtectionReporterId : protection.reporterIdentity = 8) :
    ¬ Section2AReportingProtectionLinked ⟨report, protection⟩ := by
  intro h
  rcases h.2.1 with ⟨identity, hReport, hProtection⟩
  have hSome : (some 7 : Option Nat) = some identity :=
    hReporterId.symm.trans hReport
  have hReportIdentity : identity = 7 :=
    (Option.some.inj hSome).symm
  have hProtectionIdentity : 8 = identity :=
    hProtectionReporterId.symm.trans hProtection
  have hImpossible : 8 = 7 :=
    hProtectionIdentity.trans hReportIdentity
  cases hImpossible

/- Section 2B(3): a matching adult-report ID does not cure a mismatched
adult-reporter identity. -/
example (report : Section2BReportFacts) (protection : ReportingProtectionFacts)
    (hReportId : report.reportIdentity = some 201)
    (hProtectionId : protection.reportIdentity = 201)
    (hReporterId : report.reporterIdentity = some 9)
    (hProtectionReporterId : protection.reporterIdentity = 10) :
    ¬ Section2BReportingProtectionLinked ⟨report, protection⟩ := by
  intro h
  rcases h.2.1 with ⟨identity, hReport, hProtection⟩
  have hSome : (some 9 : Option Nat) = some identity :=
    hReporterId.symm.trans hReport
  have hReportIdentity : identity = 9 :=
    (Option.some.inj hSome).symm
  have hProtectionIdentity : 10 = identity :=
    hProtectionReporterId.symm.trans hProtection
  have hImpossible : 10 = 9 :=
    hProtectionIdentity.trans hReportIdentity
  cases hImpossible

/-! ## Section 11(2)(b) court-definition link verification -/

/-- A defined Magistrates' Court may issue the additional publication
restriction when it is in the interests of justice. -/
example : Section11CourtRestrictionDefinitionLinkedPermitted
    { facts := {
        publicationMayIdentifyParty := False
        publicationOccurs := False
        courtDirectionProhibitsOtherInformation := True
        interestsOfJustice := True
        bonaFideLawReport := False
        lawReportIdentifiesPartyOrWitness := False }
      courtQualification := {
        isMagistratesCourt := True
        isForDistrict := True
        contemplatedByMagistratesCourtsAct := True
        districtIdentity := 7 } } := by
  simp [Section11CourtRestrictionDefinitionLinkedPermitted,
    Section11CourtRestrictionPermitted, IsDvaCourt]

/-- A discretionary restriction is not available where the interests of
justice condition is absent. -/
example : ¬ Section11CourtRestrictionDefinitionLinkedPermitted
    { facts := {
        publicationMayIdentifyParty := False
        publicationOccurs := False
        courtDirectionProhibitsOtherInformation := True
        interestsOfJustice := False
        bonaFideLawReport := False
        lawReportIdentifiesPartyOrWitness := False }
      courtQualification := {
        isMagistratesCourt := True
        isForDistrict := True
        contemplatedByMagistratesCourtsAct := True
        districtIdentity := 7 } } := by
  simp [Section11CourtRestrictionDefinitionLinkedPermitted,
    Section11CourtRestrictionPermitted, IsDvaCourt]

/-- A non-Magistrates' Court cannot exercise the DVA-specific additional
publication-restriction power. -/
example : ¬ Section11CourtRestrictionDefinitionLinkedPermitted
    { facts := {
        publicationMayIdentifyParty := False
        publicationOccurs := False
        courtDirectionProhibitsOtherInformation := True
        interestsOfJustice := True
        bonaFideLawReport := False
        lawReportIdentifiesPartyOrWitness := False }
      courtQualification := {
        isMagistratesCourt := False
        isForDistrict := True
        contemplatedByMagistratesCourtsAct := True
        districtIdentity := 7 } } := by
  simp [Section11CourtRestrictionDefinitionLinkedPermitted,
    Section11CourtRestrictionPermitted, IsDvaCourt]

/-- The unconditional identification prohibition is independent of the
court's discretionary s 11(2)(b) direction power. -/
example : Section11CourtRestrictionDefinitionLinkedPermitted
    { facts := {
        publicationMayIdentifyParty := True
        publicationOccurs := True
        courtDirectionProhibitsOtherInformation := False
        interestsOfJustice := False
        bonaFideLawReport := False
        lawReportIdentifiesPartyOrWitness := False }
      courtQualification := {
        isMagistratesCourt := False
        isForDistrict := False
        contemplatedByMagistratesCourtsAct := False
        districtIdentity := 0 } } := by
  simp [Section11CourtRestrictionDefinitionLinkedPermitted,
    Section11CourtRestrictionPermitted, IsDvaCourt]

/-! ## Section 12 verification:
/-- Section 12 consumes the section 1 court definition and binds the
qualified Magistrates' Court to the same district as the territorial test. -/
example : Section12CourtDefinitionLinkedJurisdiction
    { jurisdiction := {
        courtArea := 5
        territorialConnections := [{
          party := .complainant
          basis := .residenceTemporary
          area := 5
          durationDays := 0 }]
        causeOfActionArea := 6 }
      courtQualification := {
        isMagistratesCourt := True
        isForDistrict := True
        contemplatedByMagistratesCourtsAct := True
        districtIdentity := 5 } } := by
  simp [Section12CourtDefinitionLinkedJurisdiction,
    IsDvaCourt, Section12HasTerritorialJurisdiction]

/-- A court for a different district cannot exercise section 12 jurisdiction
merely because the case has a connection to another district. -/
example : ¬ Section12CourtDefinitionLinkedJurisdiction
    { jurisdiction := {
        courtArea := 5
        territorialConnections := [{
          party := .complainant
          basis := .residenceTemporary
          area := 5
          durationDays := 0 }]
        causeOfActionArea := 6 }
      courtQualification := {
        isMagistratesCourt := True
        isForDistrict := True
        contemplatedByMagistratesCourtsAct := True
        districtIdentity := 6 } } := by
  simp [Section12CourtDefinitionLinkedJurisdiction,
    IsDvaCourt, Section12HasTerritorialJurisdiction]

/-- The cause-of-action gateway remains independent of party residence,
study, business or employment connections. -/
example : Section12CourtDefinitionLinkedJurisdiction
    { jurisdiction := {
        courtArea := 8
        territorialConnections := []
        causeOfActionArea := 8 }
      courtQualification := {
        isMagistratesCourt := True
        isForDistrict := True
        contemplatedByMagistratesCourtsAct := True
        districtIdentity := 8 } } := by
  simp [Section12CourtDefinitionLinkedJurisdiction,
    IsDvaCourt, Section12HasTerritorialJurisdiction]

 each territorial gateway is alternative,
zero-duration connections are not excluded, and national enforceability is
separate from the granting court's territorial jurisdiction. -/

example (basis : Section12TerritorialBasis)
    (party : Section12ConnectedParty) :
    Section12HasTerritorialJurisdiction
      { courtArea := 7
        territorialConnections := [
          { party := party, basis := basis, area := 7, durationDays := 0 }]
        causeOfActionArea := 9 } := by
  simp [Section12HasTerritorialJurisdiction]

example :
    Section12HasTerritorialJurisdiction
      { courtArea := 7
        territorialConnections := []
        causeOfActionArea := 7 } := by
  simp [Section12HasTerritorialJurisdiction]

example :
    ¬ Section12HasTerritorialJurisdiction
      { courtArea := 7
        territorialConnections := [
          { party := .complainant, basis := .residenceTemporary,
            area := 6, durationDays := 90 }]
        causeOfActionArea := 8 } := by
  simp [Section12HasTerritorialJurisdiction]

example (f : Section12JurisdictionFacts)
    (connection : Section12TerritorialConnection)
    (hMember : connection ∈ f.territorialConnections)
    (hZero : connection.durationDays = 0)
    (hArea : connection.area = f.courtArea) :
    Section12HasTerritorialJurisdiction f :=
  section12_no_minimum_period f connection hMember hZero hArea


/-- Before Act 14/2021 commenced, study alone was not a listed territorial
connection. -/
example (f : Section12VersionedJurisdictionFacts)
    (hDate : f.date = ⟨2023,4,13⟩)
    (hStudy : ∀ connection, connection ∈ f.territorialConnections →
      connection.basis = .study)
    (hNoCause : f.causeOfActionArea ≠ f.courtArea) :
    ¬ Section12VersionedHasTerritorialJurisdiction f :=
  section12_original_version_excludes_study_as_connection
    f hDate hStudy hNoCause

/-- From 14 April 2023, study is an express jurisdictional connection for
either party. -/
example (f : Section12VersionedJurisdictionFacts)
    (hDate : f.date = ⟨2023,4,14⟩)
    (connection : Section12TerritorialConnection)
    (hMember : connection ∈ f.territorialConnections)
    (hStudy : connection.basis = .study)
    (hArea : connection.area = f.courtArea) :
    Section12VersionedHasTerritorialJurisdiction f ∧
      connection.basis = .study :=
  section12_amended_version_admits_study_connection
    f hDate connection hMember hStudy hArea

/-- Original s 12(2) expressly removed a minimum-period requirement only
for the complainant's subsection (1)(a) connections. -/
example :
    Section12NoMinimumPeriodRuleApplies ⟨2023,4,13⟩ .complainant := by
  apply section12_original_no_minimum_period_only_covers_complainant
  unfold Section12DateBefore
  decide

/-- Original s 12(2) did not expressly extend the no-minimum-period rule
to respondent connections. -/
example :
    ¬ Section12NoMinimumPeriodRuleApplies ⟨2023,4,13⟩ .respondent :=
  section12_original_no_minimum_period_not_extended_to_respondent
    ⟨2023,4,13⟩ (by
      unfold Section12DateBefore
      decide)

/-- Substituted s 12(2) extends the express no-minimum-period rule to
respondent connections from 14 April 2023. -/
example :
    Section12NoMinimumPeriodRuleApplies ⟨2023,4,14⟩ .respondent :=
  section12_amended_no_minimum_period_covers_respondent
    ⟨2023,4,14⟩ (by
      unfold Section12DateBefore
      decide)

example (f : Section12NationalEnforceabilityFacts)
    (h : Section12NationalEnforceabilityDuty f)
    (hGranted : f.protectionOrderGrantedUnderAct) :
    f.enforceableThroughoutRepublic :=
  section12_order_is_nationally_enforceable f h hGranted

example :
    ¬ Section12NationalEnforceabilityDuty
      { protectionOrderGrantedUnderAct := True
        enforceableThroughoutRepublic := False } := by
  simp [Section12NationalEnforceabilityDuty]


/-! ## Section 15(1) — discretionary costs party identity

The costs recipient is linked to the party whose conduct the court assessed.
These regressions reject substitution of an unrelated party after the
statutory conduct finding.
-/

example (link : Section15DiscretionaryCostsPartyLink)
    (h : Section15DiscretionaryCostsPartyLinkedPermitted link)
    (hOrdered : link.facts.costsOrderedAgainstParty) :
    link.costsOrderTarget = some link.assessedParty :=
  section15_discretionary_costs_target_assessed_party link h hOrdered

example (link : Section15DiscretionaryCostsPartyLink)
    (hOrdered : link.facts.costsOrderedAgainstParty)
    (hMismatch : link.costsOrderTarget ≠ some link.assessedParty) :
    ¬ Section15DiscretionaryCostsPartyLinkedPermitted link := by
  intro hLinked
  exact hMismatch (hLinked.2 hOrdered)


/-! ## Section 14 — representation party and representative identity -/

example (link : Section14RepresentationIdentityLink)
    (h : Section14RepresentationIdentityLinkedPermitted link) :
    link.proceedingPartyIdentity = some link.partyIdentity ∧
      link.representativeIsLegalRepresentative :=
  section14_representation_attaches_to_party_and_legal_representative link h

example (link : Section14RepresentationIdentityLink)
    (hWrongParty : link.proceedingPartyIdentity ≠ some link.partyIdentity) :
    ¬ Section14RepresentationIdentityLinkedPermitted link := by
  intro h
  exact hWrongParty h.2.1

example (link : Section14RepresentationIdentityLink)
    (hNotLegalRepresentative : ¬ link.representativeIsLegalRepresentative) :
    ¬ Section14RepresentationIdentityLinkedPermitted link := by
  intro h
  exact hNotLegalRepresentative h.2.2





/-! ## Section 9(3)(b) forfeiture decision regressions -/

def section9ValidLowValueForfeiture : Section9ForfeitureDecisionFacts := {
  weaponIdentity := 41
  seizedWeaponIdentity := 41
  weaponFallsWithinDefinitionParagraphB := True
  weaponValueRand := 199
  courtConsidersValueBelowThreshold := True
  noReturnOrderWithinTwelveMonths := False
  forfeitureInInterestOfSafety := False
  courtOrdersForfeitureToState := True
}

example : Section9ForfeitureDecisionCompliant section9ValidLowValueForfeiture := by
  simp [Section9ForfeitureDecisionCompliant, Section9ForfeitureGroundsSatisfied, section9ValidLowValueForfeiture, section9ValidLowValueForfeiture, weaponForfeitureValueThresholdRand]

def section9AtThresholdForfeiture : Section9ForfeitureDecisionFacts :=
  { section9ValidLowValueForfeiture with weaponValueRand := 200 }

example : ¬ Section9ForfeitureDecisionCompliant section9AtThresholdForfeiture := by
  simp [Section9ForfeitureDecisionCompliant, Section9ForfeitureGroundsSatisfied, section9AtThresholdForfeiture, section9ValidLowValueForfeiture, weaponForfeitureValueThresholdRand]

def section9NoCourtOpinionForLowValue : Section9ForfeitureDecisionFacts :=
  { section9ValidLowValueForfeiture with courtConsidersValueBelowThreshold := False }

example : ¬ Section9ForfeitureDecisionCompliant section9NoCourtOpinionForLowValue := by
  simp [Section9ForfeitureDecisionCompliant, Section9ForfeitureGroundsSatisfied, section9NoCourtOpinionForLowValue, section9ValidLowValueForfeiture, weaponForfeitureValueThresholdRand]

def section9TwelveMonthForfeiture : Section9ForfeitureDecisionFacts :=
  { section9ValidLowValueForfeiture with
      weaponValueRand := 900
      courtConsidersValueBelowThreshold := False
      noReturnOrderWithinTwelveMonths := True }

example : Section9ForfeitureDecisionCompliant section9TwelveMonthForfeiture := by
  simp [Section9ForfeitureDecisionCompliant, Section9ForfeitureGroundsSatisfied, section9TwelveMonthForfeiture, section9ValidLowValueForfeiture, weaponForfeitureValueThresholdRand]

def section9SafetyForfeiture : Section9ForfeitureDecisionFacts :=
  { section9ValidLowValueForfeiture with
      weaponValueRand := 900
      courtConsidersValueBelowThreshold := False
      forfeitureInInterestOfSafety := True }

example : Section9ForfeitureDecisionCompliant section9SafetyForfeiture := by
  simp [Section9ForfeitureDecisionCompliant, Section9ForfeitureGroundsSatisfied, section9SafetyForfeiture, section9ValidLowValueForfeiture, weaponForfeitureValueThresholdRand]

def section9WrongWeaponForfeiture : Section9ForfeitureDecisionFacts :=
  { section9ValidLowValueForfeiture with seizedWeaponIdentity := 42 }

example : ¬ Section9ForfeitureDecisionCompliant section9WrongWeaponForfeiture := by
  simp [Section9ForfeitureDecisionCompliant, Section9ForfeitureGroundsSatisfied, section9WrongWeaponForfeiture, section9ValidLowValueForfeiture, weaponForfeitureValueThresholdRand]

def section9ForfeitureWithoutCourtOrder : Section9ForfeitureDecisionFacts :=
  { section9ValidLowValueForfeiture with
      weaponValueRand := 900
      courtConsidersValueBelowThreshold := False
      courtOrdersForfeitureToState := False }

example : Section9ForfeitureDecisionCompliant section9ForfeitureWithoutCourtOrder := by
  simp [Section9ForfeitureDecisionCompliant, Section9ForfeitureGroundsSatisfied, section9ForfeitureWithoutCourtOrder, section9ValidLowValueForfeiture, weaponForfeitureValueThresholdRand]


/-! ## Section 9(3)(a)-(b) retention and return regressions -/

def section9ValidRespondentReturn : Section9ReturnDecisionFacts := {
  weaponIdentity := 71
  seizedWeaponIdentity := 71
  respondentIdentity := 10
  ownerIdentity := 10
  respondentIsOwner := True
  returnRecipientIdentity := 10
  courtDeterminedRetentionPeriodUnits := 12
  elapsedRetentionPeriodUnits := 12
  courtOrdersReturn := True
  courtImposedReturnConditions := True
  returnConditionsSatisfied := True
  weaponReleasedFromCustody := True
  weaponActuallyReturned := True
}

example : Section9ReturnDecisionCompliant section9ValidRespondentReturn := by
  simp [Section9ReturnDecisionCompliant, Section9ReturnRecipientCorrect, Section9RetentionPeriodElapsed, section9ValidRespondentReturn, section9ValidRespondentReturn]

def section9ValidOwnerReturn : Section9ReturnDecisionFacts :=
  { section9ValidRespondentReturn with
      respondentIdentity := 10
      ownerIdentity := 20
      respondentIsOwner := False
      returnRecipientIdentity := 20 }

example : Section9ReturnDecisionCompliant section9ValidOwnerReturn := by
  simp [Section9ReturnDecisionCompliant, Section9ReturnRecipientCorrect, Section9RetentionPeriodElapsed, section9ValidOwnerReturn, section9ValidRespondentReturn]

/-- The court-determined retention period must have elapsed before release;
no fixed number or unit is imposed by the model. -/
def section9PrematureRelease : Section9ReturnDecisionFacts :=
  { section9ValidRespondentReturn with elapsedRetentionPeriodUnits := 11 }

example : ¬ Section9ReturnDecisionCompliant section9PrematureRelease := by
  simp [Section9ReturnDecisionCompliant, Section9ReturnRecipientCorrect, Section9RetentionPeriodElapsed, section9PrematureRelease, section9ValidRespondentReturn]

/-- Expiry of retention alone does not authorise a return without a court
order. -/
def section9ReturnWithoutCourtOrder : Section9ReturnDecisionFacts :=
  { section9ValidRespondentReturn with courtOrdersReturn := False }

example :
    ¬ Section9ReturnDecisionCompliant section9ReturnWithoutCourtOrder := by
  simp [Section9ReturnDecisionCompliant, Section9ReturnRecipientCorrect, Section9RetentionPeriodElapsed, section9ReturnWithoutCourtOrder, section9ValidRespondentReturn]

def section9ReturnToWrongOwner : Section9ReturnDecisionFacts :=
  { section9ValidOwnerReturn with returnRecipientIdentity := 10 }

example : ¬ Section9ReturnDecisionCompliant section9ReturnToWrongOwner := by
  simp [Section9ReturnDecisionCompliant, Section9ReturnRecipientCorrect, Section9RetentionPeriodElapsed, section9ReturnToWrongOwner, section9ValidOwnerReturn, section9ValidRespondentReturn]

def section9ReturnWithUnmetCondition : Section9ReturnDecisionFacts :=
  { section9ValidRespondentReturn with returnConditionsSatisfied := False }

example :
    ¬ Section9ReturnDecisionCompliant section9ReturnWithUnmetCondition := by
  simp [Section9ReturnDecisionCompliant, Section9ReturnRecipientCorrect, Section9RetentionPeriodElapsed, section9ReturnWithUnmetCondition, section9ValidRespondentReturn]

def section9ReturnForDifferentWeapon : Section9ReturnDecisionFacts :=
  { section9ValidRespondentReturn with weaponIdentity := 72 }

example :
    ¬ Section9ReturnDecisionCompliant section9ReturnForDifferentWeapon := by
  simp [Section9ReturnDecisionCompliant, Section9ReturnRecipientCorrect, Section9RetentionPeriodElapsed, section9ReturnForDifferentWeapon, section9ValidRespondentReturn]



/-! ## Section 9 weapon identity continuity regression -/

def section9ContinuousWeaponIdentity : Section9WeaponIdentityChain := {
  orderWeaponIdentity := 81
  seizedWeaponIdentity := 81
  markedWeaponIdentity := 81
  custodyWeaponIdentity := 81
  dispositionWeaponIdentity := 81
}

example :
    Section9WeaponIdentityChainCompliant section9ContinuousWeaponIdentity := by
  simp [Section9WeaponIdentityChainCompliant, section9ContinuousWeaponIdentity]

def section9MisidentifiedMarkedWeapon : Section9WeaponIdentityChain :=
  { section9ContinuousWeaponIdentity with markedWeaponIdentity := 82 }

example :
    ¬ Section9WeaponIdentityChainCompliant section9MisidentifiedMarkedWeapon := by
  simp [Section9WeaponIdentityChainCompliant,
    section9MisidentifiedMarkedWeapon, section9ContinuousWeaponIdentity]

def section9MisidentifiedDispositionWeapon : Section9WeaponIdentityChain :=
  { section9ContinuousWeaponIdentity with dispositionWeaponIdentity := 83 }

example :
    ¬ Section9WeaponIdentityChainCompliant
      section9MisidentifiedDispositionWeapon := by
  simp [Section9WeaponIdentityChainCompliant,
    section9MisidentifiedDispositionWeapon, section9ContinuousWeaponIdentity]



/-! ## Section 1 weapon definition → section 7(2)(a)(i) seizure-condition regressions -/

def section7ValidWeaponSeizureDefinitionLink :
    Section7WeaponDefinitionLink :=
  { facts := {
      courtImposesWeaponSeizureCondition := True
      reasonablyNecessaryForSafetyHealthOrWellbeing := True
      weaponInRespondentPossessionOrControl := True
      orderRespondentIdentity := 71
      possessionRespondentIdentity := 71
      weaponIdentity := 7001
    }
    definitionEvidence := {
      weaponClass := .firearm
      qualifiesUnderFirearmsControlActSection1 := True
      residualObjectLikelyToInflictGrievousBodilyHarmOrDangerousWoundIfUsedToCommitAssault := False
    }
    definitionWeaponIdentity := 7001 }

example : Section7WeaponDefinitionLinkedCompliant
    section7ValidWeaponSeizureDefinitionLink := by
  simp [Section7WeaponDefinitionLinkedCompliant,
    section7ValidWeaponSeizureDefinitionLink, IsDvaWeapon]

example : ¬ Section7WeaponDefinitionLinkedCompliant
    { section7ValidWeaponSeizureDefinitionLink with
        definitionEvidence := {
          section7ValidWeaponSeizureDefinitionLink.definitionEvidence with
          qualifiesUnderFirearmsControlActSection1 := False
        } } := by
  simp [Section7WeaponDefinitionLinkedCompliant,
    section7ValidWeaponSeizureDefinitionLink, IsDvaWeapon]

example : ¬ Section7WeaponDefinitionLinkedCompliant
    { section7ValidWeaponSeizureDefinitionLink with
        facts := {
          section7ValidWeaponSeizureDefinitionLink.facts with
          weaponInRespondentPossessionOrControl := False
        } } := by
  simp [Section7WeaponDefinitionLinkedCompliant,
    section7ValidWeaponSeizureDefinitionLink, IsDvaWeapon]

example : ¬ Section7WeaponDefinitionLinkedCompliant
    { section7ValidWeaponSeizureDefinitionLink with
        facts := {
          section7ValidWeaponSeizureDefinitionLink.facts with
          possessionRespondentIdentity := 72
        } } := by
  simp [Section7WeaponDefinitionLinkedCompliant,
    section7ValidWeaponSeizureDefinitionLink, IsDvaWeapon]

example : ¬ Section7WeaponDefinitionLinkedCompliant
    { section7ValidWeaponSeizureDefinitionLink with
        definitionWeaponIdentity := 7002 } := by
  simp [Section7WeaponDefinitionLinkedCompliant,
    section7ValidWeaponSeizureDefinitionLink, IsDvaWeapon]

example : Section7WeaponDefinitionLinkedCompliant
    { section7ValidWeaponSeizureDefinitionLink with
        facts := {
          section7ValidWeaponSeizureDefinitionLink.facts with
          courtImposesWeaponSeizureCondition := False
          reasonablyNecessaryForSafetyHealthOrWellbeing := False
          weaponInRespondentPossessionOrControl := False
          orderRespondentIdentity := 0
          possessionRespondentIdentity := 99
        }
        definitionWeaponIdentity := 0 } := by
  simp [Section7WeaponDefinitionLinkedCompliant]


example : Section7WeaponDefinitionLinkedCompliant
    { section7ValidWeaponSeizureDefinitionLink with
        definitionEvidence := {
          section7ValidWeaponSeizureDefinitionLink.definitionEvidence with
          weaponClass := .otherObjectLikelyToCauseGrievousBodilyHarmOrDangerousWound
          qualifiesUnderFirearmsControlActSection1 := False
          residualObjectLikelyToInflictGrievousBodilyHarmOrDangerousWoundIfUsedToCommitAssault := True
        } } := by
  simp [Section7WeaponDefinitionLinkedCompliant,
    section7ValidWeaponSeizureDefinitionLink, IsDvaWeapon]

example : ¬ Section7WeaponDefinitionLinkedCompliant
    { section7ValidWeaponSeizureDefinitionLink with
        facts := {
          section7ValidWeaponSeizureDefinitionLink.facts with
          reasonablyNecessaryForSafetyHealthOrWellbeing := False
        } } := by
  simp [Section7WeaponDefinitionLinkedCompliant,
    section7ValidWeaponSeizureDefinitionLink, IsDvaWeapon]


/-! ## Section 1 court definition → section 4(1) application consumer regressions -/

def section4ValidCourtDefinitionLink : Section4CourtDefinitionLink :=
  { application := {
      applicantIsComplainant := True
      exParte := True
      prescribedForm := True
      prescribedManner := True
      courtHasJurisdiction := True
    }
    applicationCourtIdentity := 401
    qualifiedCourtIdentity := 401
    applicationCourtDistrictIdentity := 40
    courtQualification := {
      isMagistratesCourt := True
      isForDistrict := True
      contemplatedByMagistratesCourtsAct := True
      districtIdentity := 40
    } }

example : Section4CourtDefinitionLinkedPermitted
    section4ValidCourtDefinitionLink := by
  simp [Section4CourtDefinitionLinkedPermitted, Section4ApplicationPermitted,
    section4ValidCourtDefinitionLink, IsDvaCourt]

example : ¬ Section4CourtDefinitionLinkedPermitted
    { section4ValidCourtDefinitionLink with
        courtQualification := {
          section4ValidCourtDefinitionLink.courtQualification with
          isMagistratesCourt := False
        } } := by
  simp [Section4CourtDefinitionLinkedPermitted, Section4ApplicationPermitted,
    section4ValidCourtDefinitionLink, IsDvaCourt]

example : ¬ Section4CourtDefinitionLinkedPermitted
    { section4ValidCourtDefinitionLink with
        applicationCourtIdentity := 402 } := by
  simp [Section4CourtDefinitionLinkedPermitted, Section4ApplicationPermitted,
    section4ValidCourtDefinitionLink, IsDvaCourt]

example : ¬ Section4CourtDefinitionLinkedPermitted
    { section4ValidCourtDefinitionLink with
        application := {
          section4ValidCourtDefinitionLink.application with
          courtHasJurisdiction := False
        } } := by
  simp [Section4CourtDefinitionLinkedPermitted, Section4ApplicationPermitted,
    section4ValidCourtDefinitionLink, IsDvaCourt]

example : ¬ Section4CourtDefinitionLinkedPermitted
    { section4ValidCourtDefinitionLink with
        applicationCourtDistrictIdentity := 41 } := by
  simp [Section4CourtDefinitionLinkedPermitted, Section4ApplicationPermitted,
    section4ValidCourtDefinitionLink, IsDvaCourt]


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
    (hParliament : s.submittedToParliamentBeforeEffect)
    (hMinister : s.submittedByMinister) :
    R3282MayTakeEffect s :=
  ⟨hIssuer, hGazette, hParliament, hMinister⟩

/-- The section 1 Director-General qualification projects from the
section 18A(1) R.3282 issuer record. -/
example (link : R3282IssuerDefinitionLink)
    (h : R3282InstrumentIssuerDefinitionLinkedCompliant link)
    (hIssuer : link.status.issuedByDirectorGeneralJustice) :
    IsDvaDirectorGeneral link.qualification :=
  r3282_issuer_requires_statutory_director_general link h hIssuer

/-- The section 18A(2) Minister qualification projects from the
R.3282 parliamentary-submission link. -/
example (link : R3282MinisterialSubmissionDefinitionLink)
    (h : R3282MinisterialSubmissionDefinitionLinkedCompliant link) :
    IsDvaMinister link.qualification :=
  r3282_submission_requires_statutory_minister link h

/-- A submission represented as made by someone other than the statutory
Minister cannot satisfy the section 18A(2) effect gate. -/
example (s : R3282InstrumentStatus)
    (hNoMinister : ¬ s.submittedByMinister) :
    ¬ R3282MayTakeEffect s := by
  intro hEffect
  exact hNoMinister hEffect.2.2.2

/-- An unqualified submitting office-holder cannot satisfy the linked
section 18A(2) Minister identity requirement. -/
example :
    ¬ R3282MinisterialSubmissionDefinitionLinkedCompliant
      { qualification := {
          cabinetMemberResponsibleForAdministrationOfJustice := False }
        status := {
          issuedByDirectorGeneralJustice := True
          publishedInGazette48419 := True
          publicationDateIs14April2023 := True
          submittedToParliamentBeforeEffect := True
          submittedByMinister := True }
        sameMinisterAsSubmittingMinister := True } := by
  simp [R3282MinisterialSubmissionDefinitionLinkedCompliant,
    R3282MayTakeEffect, IsDvaMinister]

/-- An instrument cannot satisfy the linked issuer condition when its
represented Director-General does not hold the section 1 office. -/
example :
    ¬ R3282InstrumentIssuerDefinitionLinkedCompliant
      { qualification := {
          holdsDirectorGeneralJusticeAndConstitutionalDevelopmentOffice := False }
        status := {
          issuedByDirectorGeneralJustice := True
          publishedInGazette48419 := True
          publicationDateIs14April2023 := True
          submittedToParliamentBeforeEffect := True
          submittedByMinister := True }
        sameDirectorGeneralAsIssuer := True } := by
  simp [R3282InstrumentIssuerDefinitionLinkedCompliant,
    R3282MayTakeEffect, IsDvaDirectorGeneral]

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

/-- The section 1 clerk qualification projects from the directive 9
disciplinary route when the actor is the clerk of the court. -/
example (link : R3282ClerkDisciplinaryDefinitionLink)
    (h : R3282ClerkDisciplinaryDefinitionLinkedCompliant link)
    (hClerk : link.facts.role = .clerkOfCourt) :
    IsDvaClerkOfCourt link.qualification :=
  (h.2 hClerk).2

/-- An unappointed person cannot be represented as the clerk in the
directive 9 disciplinary route. -/
example :
    ¬ R3282ClerkDisciplinaryDefinitionLinkedCompliant
      { qualification := {
          appointedUnderMagistratesCourtsActSection13 := False
          isAssistantClerkSoAppointed := False }
        facts := {
          role := .clerkOfCourt
          failedToComplyWithDirective := True
          misconductConstituted := True
          publicServiceRegulationsAndResolution2Applied := True }
        sameClerkAsDirective9Actor := True } := by
  simp [R3282ClerkDisciplinaryDefinitionLinkedCompliant,
    R3282DisciplinaryConsequence, IsDvaClerkOfCourt]

/-- The appointed assistant-clerk alternative remains within the DVA
definition for directive 9 disciplinary purposes. -/
example :
    R3282ClerkDisciplinaryDefinitionLinkedCompliant
      { qualification := {
          appointedUnderMagistratesCourtsActSection13 := False
          isAssistantClerkSoAppointed := True }
        facts := {
          role := .clerkOfCourt
          failedToComplyWithDirective := True
          misconductConstituted := True
          publicServiceRegulationsAndResolution2Applied := True }
        sameClerkAsDirective9Actor := True } := by
  simp [R3282ClerkDisciplinaryDefinitionLinkedCompliant,
    R3282DisciplinaryConsequence, IsDvaClerkOfCourt]

/-- The clerk qualification does not leak into directive 9's distinct
court-manager, office-manager or supervisor roles. -/
example :
    R3282ClerkDisciplinaryDefinitionLinkedCompliant
      { qualification := {
          appointedUnderMagistratesCourtsActSection13 := False
          isAssistantClerkSoAppointed := False }
        facts := {
          role := .supervisor
          failedToComplyWithDirective := True
          misconductConstituted := True
          publicServiceRegulationsAndResolution2Applied := True }
        sameClerkAsDirective9Actor := False } := by
  simp [R3282ClerkDisciplinaryDefinitionLinkedCompliant,
    R3282DisciplinaryConsequence]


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

/-- Complete section 18B operational-content fixture. Each statutory
content cluster is independently represented; this is a proof fixture,
not an assertion that the directives have in fact been issued. -/
def section18bTestOperationalContent : Section18BOperationalContent :=
  { vulnerableServices := {
      servicesForChildComplainantSpecified := True
      servicesForComplainantWithDisabilitySpecified := True
      servicesForOlderComplainantSpecified := True
      protectiveMannerForThoseComplainantsSpecified := True }
    adultServices := { servicesForAdultComplainantSpecified := True }
    sceneAssistance := {
      sapsAssistanceToComplainantSpecified := True
      sapsAssistanceToAffectedChildrenSpecified := True
      peaceOfficerAssistanceToComplainantSpecified := True
      peaceOfficerAssistanceToAffectedChildrenSpecified := True }
    publicEducation := {
      provisionsOfActExplained := True
      relevantFunctionaryObligationsExplained := True
      sapsObligationsIncluded := True
      institutionsForComplaintsAgainstFunctionariesIdentified := True
      institutionsForComplaintsAgainstSapsMembersIdentified := True
      institutionsForComplaintsAgainstPeaceOfficersIdentified := True }
    shelterGovernance := {
      designationOfAccreditedSheltersSpecified := True
      standardsForAccreditedShelterServicesSpecified := True
      minimumConditionsForAccreditedShelterServicesSpecified := True }
    riskAssessment := {
      mannerOfRiskAssessmentSpecified := True
      riskAssessmentInRespectOfComplainantSpecified := True
      provisionOrReferralForFurtherServicesLinked := True }
    discipline := {
      adequateStepsForFunctionaryNonComplianceSpecified := True
      adequateStepsForOtherPersonNonComplianceSpecified := True } }

example : Section18BOperationalContentComplete section18bTestOperationalContent := by
  simp [Section18BOperationalContentComplete,
    Section18BVulnerableServicesComplete, Section18BAdultServicesComplete,
    Section18BSceneAssistanceComplete, Section18BPublicEducationComplete,
    Section18BShelterGovernanceComplete, Section18BRiskAssessmentComplete,
    Section18BDisciplineComplete, section18bTestOperationalContent]

/-- Missing the child-service specification defeats s 18B(2)(a) content. -/
example : ¬ Section18BOperationalContentComplete
    { section18bTestOperationalContent with
      vulnerableServices := {
        section18bTestOperationalContent.vulnerableServices with
        servicesForChildComplainantSpecified := False } } := by
  simp [Section18BOperationalContentComplete,
    Section18BVulnerableServicesComplete, Section18BAdultServicesComplete,
    Section18BSceneAssistanceComplete, Section18BPublicEducationComplete,
    Section18BShelterGovernanceComplete, Section18BRiskAssessmentComplete,
    Section18BDisciplineComplete, section18bTestOperationalContent]

/-- Missing the adult-service specification defeats s 18B(2)(c) content. -/
example : ¬ Section18BOperationalContentComplete
    { section18bTestOperationalContent with
      adultServices := { servicesForAdultComplainantSpecified := False } } := by
  simp [Section18BOperationalContentComplete,
    Section18BVulnerableServicesComplete, Section18BAdultServicesComplete,
    Section18BSceneAssistanceComplete, Section18BPublicEducationComplete,
    Section18BShelterGovernanceComplete, Section18BRiskAssessmentComplete,
    Section18BDisciplineComplete, section18bTestOperationalContent]

/-- Missing peace-officer assistance to affected children defeats
s 18B(2)(d) content. -/
example : ¬ Section18BOperationalContentComplete
    { section18bTestOperationalContent with
      sceneAssistance := {
        section18bTestOperationalContent.sceneAssistance with
        peaceOfficerAssistanceToAffectedChildrenSpecified := False } } := by
  simp [Section18BOperationalContentComplete,
    Section18BVulnerableServicesComplete, Section18BAdultServicesComplete,
    Section18BSceneAssistanceComplete, Section18BPublicEducationComplete,
    Section18BShelterGovernanceComplete, Section18BRiskAssessmentComplete,
    Section18BDisciplineComplete, section18bTestOperationalContent]

/-- Missing the complaints institution for SAPS members defeats
s 18B(2)(e) content. -/
example : ¬ Section18BOperationalContentComplete
    { section18bTestOperationalContent with
      publicEducation := {
        section18bTestOperationalContent.publicEducation with
        institutionsForComplaintsAgainstSapsMembersIdentified := False } } := by
  simp [Section18BOperationalContentComplete,
    Section18BVulnerableServicesComplete, Section18BAdultServicesComplete,
    Section18BSceneAssistanceComplete, Section18BPublicEducationComplete,
    Section18BShelterGovernanceComplete, Section18BRiskAssessmentComplete,
    Section18BDisciplineComplete, section18bTestOperationalContent]

/-- Missing minimum shelter-service conditions defeats s 18B(2)(g)
content. -/
example : ¬ Section18BOperationalContentComplete
    { section18bTestOperationalContent with
      shelterGovernance := {
        section18bTestOperationalContent.shelterGovernance with
        minimumConditionsForAccreditedShelterServicesSpecified := False } } := by
  simp [Section18BOperationalContentComplete,
    Section18BVulnerableServicesComplete, Section18BAdultServicesComplete,
    Section18BSceneAssistanceComplete, Section18BPublicEducationComplete,
    Section18BShelterGovernanceComplete, Section18BRiskAssessmentComplete,
    Section18BDisciplineComplete, section18bTestOperationalContent]

/-- Missing the link between risk assessment and further services defeats
s 18B(2)(h) content. -/
example : ¬ Section18BOperationalContentComplete
    { section18bTestOperationalContent with
      riskAssessment := {
        section18bTestOperationalContent.riskAssessment with
        provisionOrReferralForFurtherServicesLinked := False } } := by
  simp [Section18BOperationalContentComplete,
    Section18BVulnerableServicesComplete, Section18BAdultServicesComplete,
    Section18BSceneAssistanceComplete, Section18BPublicEducationComplete,
    Section18BShelterGovernanceComplete, Section18BRiskAssessmentComplete,
    Section18BDisciplineComplete, section18bTestOperationalContent]

/-- Omitting adequate steps for an ordinary non-functionary who breaches
a directive defeats s 18B(3) content. -/
example : ¬ Section18BOperationalContentComplete
    { section18bTestOperationalContent with
      discipline := {
        section18bTestOperationalContent.discipline with
        adequateStepsForOtherPersonNonComplianceSpecified := False } } := by
  simp [Section18BOperationalContentComplete,
    Section18BVulnerableServicesComplete, Section18BAdultServicesComplete,
    Section18BSceneAssistanceComplete, Section18BPublicEducationComplete,
    Section18BShelterGovernanceComplete, Section18BRiskAssessmentComplete,
    Section18BDisciplineComplete, section18bTestOperationalContent]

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


/-- Consultation records are assessed separately; aggregate consultation
flags and post-issuance audit review are not silently promoted into
additional statutory lifecycle conditions. -/
def section18bTestLifecycleWithoutAuditReview : Section18BInstrumentEvidence :=
  { healthDirectorGeneralIssued := True
    socialDevelopmentDirectorGeneralIssued := True
    basicEducationDirectorGeneralIssued := True
    higherEducationAndTrainingDirectorGeneralIssued := True
    communicationsAndDigitalTechnologiesDirectorGeneralIssued := True
    allRequiredCabinetConsultationsCompleted := False
    justiceDirectorGeneralConsulted := False
    nationalDirectorPublicProsecutionsConsulted := False
    sapsNationalCommissionerConsulted := False
    publishedInGovernmentGazette := True
    submittedToParliamentBeforeTakingEffect := True
    effectiveDateEstablished := True
    laterAmendmentOrWithdrawalChecked := False }

example : Section18BInstrumentLifecycleEstablished
    section18bTestLifecycleWithoutAuditReview := by
  simp [Section18BInstrumentLifecycleEstablished,
    section18bTestLifecycleWithoutAuditReview]

example : ¬ Section18BPostIssuanceAuditReviewed
    section18bTestLifecycleWithoutAuditReview := by
  simp [Section18BPostIssuanceAuditReviewed,
    section18bTestLifecycleWithoutAuditReview]


/- Section 18B(1): consultation coverage is identity-bearing and covers
the seven Cabinet portfolios plus the three separately named offices. -/

def section18bTestCabinetConsultationRecord
    (portfolio : Section18BCabinetPortfolio) (identity : Person) :
    Section18BCabinetConsultationRecord :=
  { portfolio := portfolio
    responsibleCabinetMemberIdentity := identity
    consultedPersonIdentity := identity
    qualifiesAsResponsibleCabinetMemberForPortfolio := True
    consultationOccurred := True }

def section18bTestAdditionalOfficeConsultationRecord
    (office : Section18BAdditionalConsultedOffice) (identity : Person) :
    Section18BAdditionalOfficeConsultationRecord :=
  { office := office
    requiredOfficeholderIdentity := identity
    consultedPersonIdentity := identity
    qualifiesAsRequiredOfficeholder := True
    consultationOccurred := True }

def section18bTestConsultationIdentityLink :
    Section18BConsultationIdentityLink :=
  { instrumentEvidence := {
      healthDirectorGeneralIssued := True
      socialDevelopmentDirectorGeneralIssued := True
      basicEducationDirectorGeneralIssued := True
      higherEducationAndTrainingDirectorGeneralIssued := True
      communicationsAndDigitalTechnologiesDirectorGeneralIssued := True
      allRequiredCabinetConsultationsCompleted := True
      justiceDirectorGeneralConsulted := True
      nationalDirectorPublicProsecutionsConsulted := True
      sapsNationalCommissionerConsulted := True
      publishedInGovernmentGazette := True
      submittedToParliamentBeforeTakingEffect := True
      effectiveDateEstablished := True
      laterAmendmentOrWithdrawalChecked := True }
    jointDirectiveSetIdentity := 1800
    cabinetConsultations := [
      section18bTestCabinetConsultationRecord .health 181,
      section18bTestCabinetConsultationRecord .socialDevelopment 182,
      section18bTestCabinetConsultationRecord .basicEducation 183,
      section18bTestCabinetConsultationRecord .higherEducation 184,
      section18bTestCabinetConsultationRecord .scienceAndInnovation 185,
      section18bTestCabinetConsultationRecord .police 186,
      section18bTestCabinetConsultationRecord .communicationsAndDigitalTechnologies 187]
    additionalOfficeConsultations := [
      section18bTestAdditionalOfficeConsultationRecord .justiceDirectorGeneral 188,
      section18bTestAdditionalOfficeConsultationRecord .nationalDirectorOfPublicProsecutions 189,
      section18bTestAdditionalOfficeConsultationRecord .nationalCommissionerOfSAPS 190] }

example : Section18BConsultationIdentityLinkedCompliant
    section18bTestConsultationIdentityLink := by
  simp [Section18BConsultationIdentityLinkedCompliant,
    Section18BInstrumentLifecycleEstablished,
    Section18BCabinetConsultationCoverageComplete,
    Section18BAdditionalOfficeConsultationCoverageComplete,
    section18BRequiredCabinetPortfolios,
    section18BRequiredAdditionalConsultedOffices,
    section18bTestConsultationIdentityLink,
    section18bTestCabinetConsultationRecord,
    section18bTestAdditionalOfficeConsultationRecord]

def section18bTestMissingCabinetPortfolio :
    Section18BConsultationIdentityLink :=
  { section18bTestConsultationIdentityLink with
    cabinetConsultations :=
      section18bTestConsultationIdentityLink.cabinetConsultations.dropLast }

example : ¬ Section18BConsultationIdentityLinkedCompliant
    section18bTestMissingCabinetPortfolio := by
  simp [Section18BConsultationIdentityLinkedCompliant,
    Section18BInstrumentLifecycleEstablished,
    Section18BCabinetConsultationCoverageComplete,
    Section18BAdditionalOfficeConsultationCoverageComplete,
    section18BRequiredCabinetPortfolios,
    section18BRequiredAdditionalConsultedOffices,
    section18bTestMissingCabinetPortfolio,
    section18bTestConsultationIdentityLink,
    section18bTestCabinetConsultationRecord,
    section18bTestAdditionalOfficeConsultationRecord]

def section18bTestWrongCabinetConsultationIdentity :
    Section18BConsultationIdentityLink :=
  { section18bTestConsultationIdentityLink with
    cabinetConsultations :=
      section18bTestConsultationIdentityLink.cabinetConsultations.map
        fun record =>
          if record.portfolio = .health then
            { record with consultedPersonIdentity := 199 }
          else record }

example : ¬ Section18BConsultationIdentityLinkedCompliant
    section18bTestWrongCabinetConsultationIdentity := by
  simp [Section18BConsultationIdentityLinkedCompliant,
    Section18BInstrumentLifecycleEstablished,
    Section18BCabinetConsultationCoverageComplete,
    Section18BAdditionalOfficeConsultationCoverageComplete,
    section18BRequiredCabinetPortfolios,
    section18BRequiredAdditionalConsultedOffices,
    section18bTestWrongCabinetConsultationIdentity,
    section18bTestConsultationIdentityLink,
    section18bTestCabinetConsultationRecord,
    section18bTestAdditionalOfficeConsultationRecord]

def section18bTestMissingAdditionalOffice :
    Section18BConsultationIdentityLink :=
  { section18bTestConsultationIdentityLink with
    additionalOfficeConsultations :=
      section18bTestConsultationIdentityLink.additionalOfficeConsultations.dropLast }

example : ¬ Section18BConsultationIdentityLinkedCompliant
    section18bTestMissingAdditionalOffice := by
  simp [Section18BConsultationIdentityLinkedCompliant,
    Section18BInstrumentLifecycleEstablished,
    Section18BCabinetConsultationCoverageComplete,
    Section18BAdditionalOfficeConsultationCoverageComplete,
    section18BRequiredCabinetPortfolios,
    section18BRequiredAdditionalConsultedOffices,
    section18bTestMissingAdditionalOffice,
    section18bTestConsultationIdentityLink,
    section18bTestCabinetConsultationRecord,
    section18bTestAdditionalOfficeConsultationRecord]

def section18bTestWrongAdditionalOfficeIdentity :
    Section18BConsultationIdentityLink :=
  { section18bTestConsultationIdentityLink with
    additionalOfficeConsultations :=
      section18bTestConsultationIdentityLink.additionalOfficeConsultations.map
        fun record =>
          if record.office = .justiceDirectorGeneral then
            { record with consultedPersonIdentity := 199 }
          else record }

example : ¬ Section18BConsultationIdentityLinkedCompliant
    section18bTestWrongAdditionalOfficeIdentity := by
  simp [Section18BConsultationIdentityLinkedCompliant,
    Section18BInstrumentLifecycleEstablished,
    Section18BCabinetConsultationCoverageComplete,
    Section18BAdditionalOfficeConsultationCoverageComplete,
    section18BRequiredCabinetPortfolios,
    section18BRequiredAdditionalConsultedOffices,
    section18bTestWrongAdditionalOfficeIdentity,
    section18bTestConsultationIdentityLink,
    section18bTestCabinetConsultationRecord,
    section18bTestAdditionalOfficeConsultationRecord]

example (f : Section18BVulnerablePersonServices)
    (h : Section18BVulnerableServicesComplete f) :
    f.servicesForChildComplainantSpecified ∧
      f.servicesForComplainantWithDisabilitySpecified ∧
      f.servicesForOlderComplainantSpecified ∧
      f.protectiveMannerForThoseComplainantsSpecified :=
  h

/- Section 18B: all five qualified departmental issuers must contribute
to the same joint directive set; a generic five-Boolean assertion is not
enough to establish issuer identity or jointness. -/

def section18bTestIssuer
    (department : Section18BDepartment) (identity : Person) :
    Section18BDepartmentalIssuerRecord :=
  { department := department
    directorGeneralIdentity := identity
    issuingPersonIdentity := identity
    qualifiesAsDirectorGeneralForDepartment := True
    jointDirectiveSetIdentity := 1800
    issuedAsPartOfJointDirectiveSet := True }

def section18bTestJointIssuanceIdentityLink :
    Section18BJointIssuanceIdentityLink :=
  { lifecycleEvidence := {
      healthDirectorGeneralIssued := True
      socialDevelopmentDirectorGeneralIssued := True
      basicEducationDirectorGeneralIssued := True
      higherEducationAndTrainingDirectorGeneralIssued := True
      communicationsAndDigitalTechnologiesDirectorGeneralIssued := True
      allRequiredCabinetConsultationsCompleted := True
      justiceDirectorGeneralConsulted := True
      nationalDirectorPublicProsecutionsConsulted := True
      sapsNationalCommissionerConsulted := True
      publishedInGovernmentGazette := True
      submittedToParliamentBeforeTakingEffect := True
      effectiveDateEstablished := True
      laterAmendmentOrWithdrawalChecked := True }
    jointDirectiveSetIdentity := 1800
    departmentalIssuers := [
      section18bTestIssuer .health 1810,
      section18bTestIssuer .socialDevelopment 1811,
      section18bTestIssuer .basicEducation 1812,
      section18bTestIssuer .higherEducationAndTraining 1813,
      section18bTestIssuer .communicationsAndDigitalTechnologies 1814] }

example : Section18BJointIssuanceIdentityLinkedCompliant
    section18bTestJointIssuanceIdentityLink := by
  simp [Section18BJointIssuanceIdentityLinkedCompliant,
    Section18BInstrumentLifecycleEstablished,
    Section18BDepartmentIssuedInEvidence,
    section18BJointIssuingDepartments,
    section18bTestJointIssuanceIdentityLink, section18bTestIssuer]

def section18bTestMissingDepartment :
    Section18BJointIssuanceIdentityLink :=
  { section18bTestJointIssuanceIdentityLink with
    departmentalIssuers := [
      section18bTestIssuer .health 1810,
      section18bTestIssuer .socialDevelopment 1811,
      section18bTestIssuer .basicEducation 1812,
      section18bTestIssuer .higherEducationAndTraining 1813] }

example : ¬ Section18BJointIssuanceIdentityLinkedCompliant
    section18bTestMissingDepartment := by
  simp [Section18BJointIssuanceIdentityLinkedCompliant,
    Section18BInstrumentLifecycleEstablished,
    Section18BDepartmentIssuedInEvidence,
    section18BJointIssuingDepartments,
    section18bTestMissingDepartment, section18bTestJointIssuanceIdentityLink,
    section18bTestIssuer]

def section18bTestWrongDepartmentalIssuer :
    Section18BJointIssuanceIdentityLink :=
  { section18bTestJointIssuanceIdentityLink with
    departmentalIssuers :=
      (section18bTestJointIssuanceIdentityLink.departmentalIssuers.map
        fun issuer =>
          if issuer.department = .health then
            { issuer with issuingPersonIdentity := 1899 }
          else issuer) }

example : ¬ Section18BJointIssuanceIdentityLinkedCompliant
    section18bTestWrongDepartmentalIssuer := by
  simp [Section18BJointIssuanceIdentityLinkedCompliant,
    Section18BInstrumentLifecycleEstablished,
    Section18BDepartmentIssuedInEvidence,
    section18BJointIssuingDepartments,
    section18bTestWrongDepartmentalIssuer,
    section18bTestJointIssuanceIdentityLink, section18bTestIssuer]

def section18bTestDifferentJointSet :
    Section18BJointIssuanceIdentityLink :=
  { section18bTestJointIssuanceIdentityLink with
    departmentalIssuers :=
      (section18bTestJointIssuanceIdentityLink.departmentalIssuers.map
        fun issuer =>
          if issuer.department = .health then
            { issuer with jointDirectiveSetIdentity := 1801 }
          else issuer) }

example : ¬ Section18BJointIssuanceIdentityLinkedCompliant
    section18bTestDifferentJointSet := by
  simp [Section18BJointIssuanceIdentityLinkedCompliant,
    Section18BInstrumentLifecycleEstablished,
    Section18BDepartmentIssuedInEvidence,
    section18BJointIssuingDepartments,
    section18bTestDifferentJointSet,
    section18bTestJointIssuanceIdentityLink, section18bTestIssuer]

def section18bTestUnqualifiedDepartmentalDG :
    Section18BJointIssuanceIdentityLink :=
  { section18bTestJointIssuanceIdentityLink with
    departmentalIssuers :=
      (section18bTestJointIssuanceIdentityLink.departmentalIssuers.map
        fun issuer =>
          if issuer.department = .health then
            { issuer with qualifiesAsDirectorGeneralForDepartment := False }
          else issuer) }

example : ¬ Section18BJointIssuanceIdentityLinkedCompliant
    section18bTestUnqualifiedDepartmentalDG := by
  simp [Section18BJointIssuanceIdentityLinkedCompliant,
    Section18BInstrumentLifecycleEstablished,
    Section18BDepartmentIssuedInEvidence,
    section18BJointIssuingDepartments,
    section18bTestUnqualifiedDepartmentalDG,
    section18bTestJointIssuanceIdentityLink, section18bTestIssuer]


example (f : Section18BPublicEducation)
    (h : Section18BPublicEducationComplete f) :
    f.provisionsOfActExplained ∧ f.relevantFunctionaryObligationsExplained ∧
      f.sapsObligationsIncluded ∧
      f.institutionsForComplaintsAgainstFunctionariesIdentified ∧
      f.institutionsForComplaintsAgainstSapsMembersIdentified ∧
      f.institutionsForComplaintsAgainstPeaceOfficersIdentified :=
  h

/-! ## Integrated section 18B acceptance regressions

The issuer set, consultation record and prescribed content must all refer
to the same joint directive set and lifecycle record. -/

def section18bTestFullDirectiveComplianceLink :
    Section18BFullDirectiveComplianceLink :=
  { issuanceIdentity := section18bTestJointIssuanceIdentityLink
    consultationIdentity := section18bTestConsultationIdentityLink
    operationalContent := section18bTestOperationalContent }

example : Section18BFullDirectiveCompliant
    section18bTestFullDirectiveComplianceLink := by
  simp [Section18BFullDirectiveCompliant,
    Section18BJointIssuanceIdentityLinkedCompliant,
    Section18BConsultationIdentityLinkedCompliant,
    Section18BInstrumentLifecycleEstablished,
    Section18BDepartmentIssuedInEvidence,
    Section18BCabinetConsultationCoverageComplete,
    Section18BAdditionalOfficeConsultationCoverageComplete,
    Section18BOperationalContentComplete,
    Section18BVulnerableServicesComplete, Section18BAdultServicesComplete,
    Section18BSceneAssistanceComplete, Section18BPublicEducationComplete,
    Section18BShelterGovernanceComplete, Section18BRiskAssessmentComplete,
    Section18BDisciplineComplete,
    section18BJointIssuingDepartments, section18BRequiredCabinetPortfolios,
    section18BRequiredAdditionalConsultedOffices,
    section18bTestFullDirectiveComplianceLink,
    section18bTestJointIssuanceIdentityLink,
    section18bTestConsultationIdentityLink,
    section18bTestOperationalContent,
    section18bTestIssuer,
    section18bTestCabinetConsultationRecord,
    section18bTestAdditionalOfficeConsultationRecord]

def section18bTestConsultationForDifferentDirectiveSet :
    Section18BFullDirectiveComplianceLink :=
  { section18bTestFullDirectiveComplianceLink with
    consultationIdentity := {
      section18bTestConsultationIdentityLink with
      jointDirectiveSetIdentity := 1801 } }

example : ¬ Section18BFullDirectiveCompliant
    section18bTestConsultationForDifferentDirectiveSet := by
  simp [Section18BFullDirectiveCompliant,
    Section18BJointIssuanceIdentityLinkedCompliant,
    Section18BConsultationIdentityLinkedCompliant,
    Section18BInstrumentLifecycleEstablished,
    Section18BDepartmentIssuedInEvidence,
    Section18BCabinetConsultationCoverageComplete,
    Section18BAdditionalOfficeConsultationCoverageComplete,
    Section18BOperationalContentComplete,
    Section18BVulnerableServicesComplete, Section18BAdultServicesComplete,
    Section18BSceneAssistanceComplete, Section18BPublicEducationComplete,
    Section18BShelterGovernanceComplete, Section18BRiskAssessmentComplete,
    Section18BDisciplineComplete,
    section18BJointIssuingDepartments, section18BRequiredCabinetPortfolios,
    section18BRequiredAdditionalConsultedOffices,
    section18bTestConsultationForDifferentDirectiveSet,
    section18bTestFullDirectiveComplianceLink,
    section18bTestJointIssuanceIdentityLink,
    section18bTestConsultationIdentityLink,
    section18bTestOperationalContent,
    section18bTestIssuer,
    section18bTestCabinetConsultationRecord,
    section18bTestAdditionalOfficeConsultationRecord]

def section18bTestIncompleteFullDirectiveContent :
    Section18BFullDirectiveComplianceLink :=
  { section18bTestFullDirectiveComplianceLink with
    operationalContent := {
      section18bTestOperationalContent with
      discipline := {
        section18bTestOperationalContent.discipline with
        adequateStepsForOtherPersonNonComplianceSpecified := False } } }

example : ¬ Section18BFullDirectiveCompliant
    section18bTestIncompleteFullDirectiveContent := by
  simp [Section18BFullDirectiveCompliant,
    Section18BJointIssuanceIdentityLinkedCompliant,
    Section18BConsultationIdentityLinkedCompliant,
    Section18BInstrumentLifecycleEstablished,
    Section18BDepartmentIssuedInEvidence,
    Section18BCabinetConsultationCoverageComplete,
    Section18BAdditionalOfficeConsultationCoverageComplete,
    Section18BOperationalContentComplete,
    Section18BVulnerableServicesComplete, Section18BAdultServicesComplete,
    Section18BSceneAssistanceComplete, Section18BPublicEducationComplete,
    Section18BShelterGovernanceComplete, Section18BRiskAssessmentComplete,
    Section18BDisciplineComplete,
    section18BJointIssuingDepartments, section18BRequiredCabinetPortfolios,
    section18BRequiredAdditionalConsultedOffices,
    section18bTestIncompleteFullDirectiveContent,
    section18bTestFullDirectiveComplianceLink,
    section18bTestJointIssuanceIdentityLink,
    section18bTestConsultationIdentityLink,
    section18bTestOperationalContent,
    section18bTestIssuer,
    section18bTestCabinetConsultationRecord,
    section18bTestAdditionalOfficeConsultationRecord]

end DomesticViolenceAct


namespace DomesticViolenceAct

/-! ## Section 19 — versioned regulation power and procedure regressions -/

def section19TestOriginalFormPower : Section19VersionedRegulationScopeFacts :=
  { regulationDate := ⟨2023,4,13⟩
    ministerDesignation := .ministerOfJustice
    subject := .original (.prescribedForm True) }

example : Section19VersionedRegulationScopeWithinPower
    section19TestOriginalFormPower := by
  simp [Section19VersionedRegulationScopeWithinPower,
    Section19OriginalRegulationSubjectWithinPower,
    section19TestOriginalFormPower, LegalDateBefore]

/-- The original s 19 power is not silently backdated with the 2021
financial-assistance and legal-aid additions. -/
example : ¬ Section19VersionedRegulationScopeWithinPower
    { section19TestOriginalFormPower with
      regulationDate := ⟨2023,4,14⟩ } := by
  simp [Section19VersionedRegulationScopeWithinPower,
    Section19OriginalRegulationSubjectWithinPower,
    section19TestOriginalFormPower, LegalDateBefore]

def section19TestWitnessFinancialAssistance :
    Section19FinancialAssistanceScopeFacts :=
  { recipient := .witnessAttendingProceedings
    serviceUnderAct := False
    serviceFeeCharged := False
    lacksMeansToPayServiceFees := False
    attendsProceedingsUnderAct := True }

example : Section19FinancialAssistanceWithinPower
    section19TestWitnessFinancialAssistance := by
  simp [Section19FinancialAssistanceWithinPower,
    section19TestWitnessFinancialAssistance]

/-- A witness's attendance route has no invented means-test condition. -/
example : Section19SubstitutedRegulationSubjectWithinPower
    (.stateFinancialAssistance section19TestWitnessFinancialAssistance) := by
  simp [Section19SubstitutedRegulationSubjectWithinPower,
    Section19FinancialAssistanceWithinPower,
    section19TestWitnessFinancialAssistance]

def section19TestComplainantFinancialAssistance :
    Section19FinancialAssistanceScopeFacts :=
  { recipient := .complainantWithoutMeans
    serviceUnderAct := True
    serviceFeeCharged := True
    lacksMeansToPayServiceFees := True
    attendsProceedingsUnderAct := False }

example : Section19FinancialAssistanceWithinPower
    section19TestComplainantFinancialAssistance := by
  simp [Section19FinancialAssistanceWithinPower,
    section19TestComplainantFinancialAssistance]

example : ¬ Section19FinancialAssistanceWithinPower
    { section19TestComplainantFinancialAssistance with
      lacksMeansToPayServiceFees := False } := by
  simp [Section19FinancialAssistanceWithinPower,
    section19TestComplainantFinancialAssistance]

example : ¬ Section19FinancialAssistanceWithinPower
    { section19TestComplainantFinancialAssistance with
      serviceFeeCharged := False } := by
  simp [Section19FinancialAssistanceWithinPower,
    section19TestComplainantFinancialAssistance]

example : ¬ Section19FinancialAssistanceWithinPower
    { section19TestWitnessFinancialAssistance with
      attendsProceedingsUnderAct := False } := by
  simp [Section19FinancialAssistanceWithinPower,
    section19TestWitnessFinancialAssistance]

def section19TestChildLegalAid : Section19LegalAidScopeFacts :=
  { recipient := .child
    appropriateCase := True
    legalAidAtStateExpense := True
    consultationWithLegalAidSouthAfrica := True
    assistsWithProtectionOrderApplication := True }

example : Section19LegalAidWithinPower section19TestChildLegalAid := by
  simp [Section19LegalAidWithinPower, section19TestChildLegalAid]

example : Section19SubstitutedRegulationSubjectWithinPower
    (.stateLegalAid section19TestChildLegalAid) := by
  simp [Section19SubstitutedRegulationSubjectWithinPower,
    Section19LegalAidWithinPower, section19TestChildLegalAid]

example : ¬ Section19LegalAidWithinPower
    { section19TestChildLegalAid with
      consultationWithLegalAidSouthAfrica := False } := by
  simp [Section19LegalAidWithinPower, section19TestChildLegalAid]

example : ¬ Section19LegalAidWithinPower
    { section19TestChildLegalAid with
      assistsWithProtectionOrderApplication := False } := by
  simp [Section19LegalAidWithinPower, section19TestChildLegalAid]

def section19TestAmendedWitnessPower : Section19VersionedRegulationScopeFacts :=
  { regulationDate := ⟨2023,4,14⟩
    ministerDesignation := .ministerUnderAct
    subject := .substituted
      (.stateFinancialAssistance section19TestWitnessFinancialAssistance) }

example : Section19VersionedRegulationScopeWithinPower
    section19TestAmendedWitnessPower := by
  simp [Section19VersionedRegulationScopeWithinPower,
    Section19SubstitutedRegulationSubjectWithinPower,
    Section19FinancialAssistanceWithinPower,
    section19TestAmendedWitnessPower,
    section19TestWitnessFinancialAssistance, LegalDateBefore]

/-- The amended scope does not apply before its commencement date. -/
example : ¬ Section19VersionedRegulationScopeWithinPower
    { section19TestAmendedWitnessPower with
      regulationDate := ⟨2023,4,13⟩ } := by
  simp [Section19VersionedRegulationScopeWithinPower,
    Section19SubstitutedRegulationSubjectWithinPower,
    Section19FinancialAssistanceWithinPower,
    section19TestAmendedWitnessPower,
    section19TestWitnessFinancialAssistance, LegalDateBefore]

def section19TestOriginalProcedure : Section19VersionedRegulationProcedureFacts :=
  { regulationDate := ⟨2023,4,13⟩
    ministerDesignation := .ministerOfJustice
    regulationMade := True
    gazettePublicationOccurs := True
    submittedToParliamentBeforeGazettePublication := True
    mayResultInStateExpenditure := True
    financeConsultationOffice := .ministerOfFinance
    financeConsultationOccurredBeforeMaking := True }

example : Section19VersionedRegulationProcedureCompliant
    section19TestOriginalProcedure := by
  simp [Section19VersionedRegulationProcedureCompliant,
    section19TestOriginalProcedure, LegalDateBefore]

def section19TestAmendedProcedure : Section19VersionedRegulationProcedureFacts :=
  { regulationDate := ⟨2023,4,14⟩
    ministerDesignation := .ministerUnderAct
    regulationMade := True
    gazettePublicationOccurs := True
    submittedToParliamentBeforeGazettePublication := True
    mayResultInStateExpenditure := True
    financeConsultationOffice := .cabinetMemberResponsibleForFinance
    financeConsultationOccurredBeforeMaking := True }

example : Section19VersionedRegulationProcedureCompliant
    section19TestAmendedProcedure := by
  simp [Section19VersionedRegulationProcedureCompliant,
    section19TestAmendedProcedure, LegalDateBefore]


def section19TestFullAmendedRegulationLink :
    Section19FullRegulationComplianceLink :=
  { scope := section19TestAmendedWitnessPower
    procedure := section19TestAmendedProcedure }

example : Section19FullRegulationCompliant
    section19TestFullAmendedRegulationLink := by
  simp [Section19FullRegulationCompliant,
    Section19VersionedRegulationScopeWithinPower,
    Section19SubstitutedRegulationSubjectWithinPower,
    Section19FinancialAssistanceWithinPower,
    Section19VersionedRegulationProcedureCompliant,
    section19TestFullAmendedRegulationLink,
    section19TestAmendedWitnessPower,
    section19TestAmendedProcedure,
    section19TestWitnessFinancialAssistance, LegalDateBefore]

example : ¬ Section19FullRegulationCompliant
    { section19TestFullAmendedRegulationLink with
      procedure := {
        section19TestAmendedProcedure with
        regulationDate := ⟨2023,4,13⟩ } } := by
  simp [Section19FullRegulationCompliant,
    Section19VersionedRegulationScopeWithinPower,
    Section19SubstitutedRegulationSubjectWithinPower,
    Section19FinancialAssistanceWithinPower,
    Section19VersionedRegulationProcedureCompliant,
    section19TestFullAmendedRegulationLink,
    section19TestAmendedWitnessPower,
    section19TestAmendedProcedure,
    section19TestWitnessFinancialAssistance, LegalDateBefore]

/-- Each statutory legal-aid recipient class is represented without
restricting disability, older-person or child recipients to complainants. -/
example : Section19LegalAidWithinPower
    { section19TestChildLegalAid with recipient := .complainant } := by
  simp [Section19LegalAidWithinPower, section19TestChildLegalAid]

example : Section19LegalAidWithinPower
    { section19TestChildLegalAid with recipient := .respondent } := by
  simp [Section19LegalAidWithinPower, section19TestChildLegalAid]

example : Section19LegalAidWithinPower
    { section19TestChildLegalAid with recipient := .personWithDisability } := by
  simp [Section19LegalAidWithinPower, section19TestChildLegalAid]

example : Section19LegalAidWithinPower
    { section19TestChildLegalAid with recipient := .olderPerson } := by
  simp [Section19LegalAidWithinPower, section19TestChildLegalAid]

example : Section19FinancialAssistanceWithinPower
    { section19TestComplainantFinancialAssistance with
      recipient := .respondentWithoutMeans } := by
  simp [Section19FinancialAssistanceWithinPower,
    section19TestComplainantFinancialAssistance]

example : ¬ Section19VersionedRegulationProcedureCompliant
    { section19TestAmendedProcedure with
      submittedToParliamentBeforeGazettePublication := False } := by
  simp [Section19VersionedRegulationProcedureCompliant,
    section19TestAmendedProcedure, LegalDateBefore]

/-- No Finance consultation is required by s 19(2)(b) if the regulation
will not result in State expenditure. -/
example : Section19VersionedRegulationProcedureCompliant
    { section19TestAmendedProcedure with
      gazettePublicationOccurs := False
      submittedToParliamentBeforeGazettePublication := False
      mayResultInStateExpenditure := False
      financeConsultationOccurredBeforeMaking := False } := by
  simp [Section19VersionedRegulationProcedureCompliant,
    section19TestAmendedProcedure, LegalDateBefore]

example : ¬ Section19RegulationOffenceCommitted
    { regulationExpresslyCreatesOffence := False
      personContravenesProvisionOrFailsToComply := True } := by
  simp [Section19RegulationOffenceCommitted]

example : ¬ Section19RegulationOffenceCommitted
    { regulationExpresslyCreatesOffence := True
      personContravenesProvisionOrFailsToComply := False } := by
  simp [Section19RegulationOffenceCommitted]

def section19TestRegulationOffencePenalty : Section19RegulationOffencePenaltyFacts :=
  { offenceFacts := {
      regulationExpresslyCreatesOffence := True
      personContravenesProvisionOrFailsToComply := True }
    imposedPenalty := ⟨12,true,true,false⟩ }

example : Section19RegulationOffencePenaltyWithinCeiling
    section19TestRegulationOffencePenalty := by
  simp [Section19RegulationOffencePenaltyWithinCeiling,
    Section19RegulationOffenceCommitted,
    section19TestRegulationOffencePenalty]

example : ¬ Section19RegulationOffencePenaltyWithinCeiling
    { section19TestRegulationOffencePenalty with
      imposedPenalty := ⟨13,true,true,false⟩ } := by
  simp [Section19RegulationOffencePenaltyWithinCeiling,
    Section19RegulationOffenceCommitted,
    section19TestRegulationOffencePenalty]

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
      (f.failureAndReasonsReportedByDeadline ∧
        (f.laterReportIntervalsDeterminedByParliament →
          f.reportsAtEachParliamentDeterminedIntervalSubmitted)) :=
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

example : dvaPrimaryAmendmentLinks.length = 17 :=
  dva_primary_amendment_link_count

example :
    ∃ link ∈ dvaPrimaryAmendmentLinks,
      link.amendingProvision = "s 19" ∧
      link.dvaProvision = "DVA s 5(1A)" ∧
      link.effectiveDate = ⟨2005,3,31⟩ :=
  dva_2003_amendment_links_family_advocate_investigation

example :
    ∃ link ∈ dvaPrimaryAmendmentLinks,
      link.amendingProvision = "Schedule 1, item 1" ∧
      link.dvaProvision = "DVA s 1, definition of court" ∧
      link.effectiveDate = ⟨2010,8,9⟩ :=
  dva_2008_amendment_links_court_definition

example :
    ∃ link ∈ dvaPrimaryAmendmentLinks,
      link.amendingProvision = "Schedule 1, item 1(a)" ∧
      link.dvaProvision = "DVA s 18(4)(a)" ∧
      link.effectiveDate = ⟨2012,4,1⟩ :=
  dva_2011_amendment_links_section18_4a

example :
    ∃ link ∈ dvaPrimaryAmendmentLinks,
      link.dvaProvision = "DVA s 18(4)(b)" ∧
      link.effectiveDate = ⟨2012,4,1⟩ ∧
      link.effectiveUntilExclusive = none ∧
      link.supersededBy = none :=
  dva_2011_amendment_links_section18_4b_retained

example :
    ∃ link ∈ dvaPrimaryAmendmentLinks,
      link.dvaProvision = "DVA s 5(1A)" ∧
      link.effectiveDate = ⟨2005,3,31⟩ ∧
      link.effectiveUntilExclusive = some ⟨2023,4,14⟩ ∧
      link.supersededBy = some "Domestic Violence Amendment Act 14 of 2021, s 9" :=
  dva_2003_section5_1a_historical_interval

example :
    ∃ link ∈ dvaPrimaryAmendmentLinks,
      link.dvaProvision = "DVA s 1, definition of court" ∧
      link.effectiveDate = ⟨2010,8,9⟩ ∧
      link.effectiveUntilExclusive = some ⟨2023,4,14⟩ ∧
      link.supersededBy = some "Domestic Violence Amendment Act 14 of 2021, s 2" :=
  dva_2008_court_definition_historical_interval

example :
    ∃ link ∈ dvaPrimaryAmendmentLinks,
      link.dvaProvision = "DVA s 18(4)(a)" ∧
      link.effectiveDate = ⟨2012,4,1⟩ ∧
      link.effectiveUntilExclusive = some ⟨2023,4,14⟩ ∧
      link.supersededBy = some "Domestic Violence Amendment Act 14 of 2021, s 23(b)" :=
  dva_2011_section18_4a_historical_interval

example :
    ∃ link ∈ dvaPrimaryAmendmentLinks,
      link.amendingProvision = "Schedule 1, item 1(b)" ∧
      link.dvaProvision = "DVA s 18(5)(c)–(d)" ∧
      link.effectiveDate = ⟨2012,4,1⟩ :=
  dva_2011_amendment_links_section18_5

example :
    ∃ link ∈ dvaPrimaryAmendmentLinks,
      link.amendingProvision = "s 19" ∧
      link.dvaProvision = "DVA s 17(1)(d)" ∧
      link.effectiveDate = ⟨2024,4,3⟩ :=
  dva_2024_amendment_links_section17_false_statement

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

example (e : Section6AProclamationEvidence)
    (h : Section6AProclamationEvidenceComplete e = true) :
    section6AStatusFromEvidence (some e) = .commenced :=
  section6a_complete_proclamation_evidence_changes_status e h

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

/-- A qualified actor's negative reasonableness conclusion is a completed
assessment and may activate the statutory impossibility exception. -/
example :
    ReasonablenessAssessment.Determined
      { basis := {
          evidenceSourceIdentified := False
          factsAvailableAtDecision := False
          relevantFactorsConsidered := False
          reasonsRecorded := False }
        decisionMaker := .sapsMember
        assessmentMade := True
        reasonablyPossible := False } := by
  simp [ReasonablenessAssessment.Determined]

/-- Merely naming an authorised actor is insufficient: the assessment must
actually have been made before the conditional notice route can be relied on. -/
example :
    ¬ ReasonablenessAssessment.Determined
      { basis := {
          evidenceSourceIdentified := False
          factsAvailableAtDecision := False
          relevantFactorsConsidered := False
          reasonsRecorded := False }
        decisionMaker := .sapsMember
        assessmentMade := False
        reasonablyPossible := False } := by
  simp [ReasonablenessAssessment.Determined]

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
            assessmentMade := True
            reasonablyPossible := False }
        noticeHandedToComplainant := False
        noticeInChosenOfficialLanguage := False
        explanationReasonablenessAssessment :=
          { basis := { evidenceSourceIdentified := True
                       factsAvailableAtDecision := True
                       relevantFactorsConsidered := True
                       reasonsRecorded := False }
            decisionMaker := .sapsMember
            assessmentMade := True
            reasonablyPossible := False }
        noticeContentExplained := False
        remediesExplained := False
        criminalComplaintRightApplicable := True
        criminalComplaintRightExplained := False }
    assessment.Compliant := by
  simp [Section2AssistanceAssessment.Compliant, ReasonablenessAssessment.Determined]

/-- Section 2 compliance necessarily includes both completed
reasonableness assessments, independently of whether the conclusions are
positive or negative. -/
example (a : Section2AssistanceAssessment) (h : a.Compliant) :
    a.noticeReasonablenessAssessment.assessmentMade ∧
      a.explanationReasonablenessAssessment.assessmentMade :=
  ⟨section2_compliance_requires_notice_assessment_made a h,
    section2_compliance_requires_explanation_assessment_made a h⟩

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
            assessmentMade := True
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
            assessmentMade := True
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
        personAgeInYears := 17
        principalComplainant := 1
        principalRelationship := relationship
        principalSubjectedOrAllegedlySubjected := True
        personIsChildInCareOfPrincipal := True }
    childAssessment.Qualifies := by
  simp [ComplainantDefinitionAssessment.Qualifies, IsChild]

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
        contemplatedByMagistratesCourtsAct := True
        districtIdentity := 5 } := by
  simp [IsDvaCourt]

example :
    ¬ IsDvaCourt
      { isMagistratesCourt := False
        isForDistrict := True
        contemplatedByMagistratesCourtsAct := True
        districtIdentity := 5 } := by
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
        caseOrUniqueReference := "DVA-2026-BASE"
        relatedSafetyMonitoringNoticeIdentity := none
        scannedOrConvertedToRepositoryCompatibleFormat := True
        uploadedUnderCaseOrUniqueReference := True
        partyNamesCaptured := True
        partyIdentityNumbersCaptured := True
        partyDatesOfBirthCaptured := True
        legalPractitionerParticularsCaptured := True
        returnDateCapturedWhenApplicable := True
        uploadedAsSoonAsPossibleAfterSubmissionOrFiling := True } := by
  simp [Regulation9Compliant]

/-- The Form 10 court-order recitals and operational directions
are modelled separately from the later regulation 10(5)(b) service returns. -/
def regulation10ValidForm10Order : Regulation10Form10Order :=
  {
    orderServiceDate := ⟨2026,12,24⟩
    orderValidUntilDate := ⟨2026,12,31⟩
    expiryReportActor := .stationCommander
    protectionOrderAlreadyGranted := True
    complainantAndRespondentShareSameResidence := True
    complainantAppliedForSafetyMonitoringNotice := True
    reasonableGroundsToSuspectThreatToComplainantPersonalSafety := True
    courtIssuesSafetyMonitoringNotice := True
    memberContactsComplainantImmediatelyAfterReceivingCourtOrder := True
    memberUsesContactMeansContainedInAnnexure := True
    memberGoesToSharedResidence := True
    memberServesOrderWithin24HoursOfAssignment := True
    memberAttemptsHandServiceAtSharedResidence := True
    memberCommunicatesWithComplainantInPrivate := True
    memberAscertainsComplainantWellbeing := True
    memberPreventedFromSeeingComplainant := False
    memberEntersJointResidenceIfPrevented := False
    memberOvercomesResistanceUsingReasonableForceIfNecessary := False
    noticeCouldNotBeServed := False
    memberContactsComplainantOrRepresentativeForWhereaboutsIfNoticeUnserved := False
    memberUsesInPersonOrTelephonicWhereaboutsContact := False
    memberSubmitsReturnWithin6HoursOfReceivingCourtOrder := True
    memberSubmitsReturnByHandOrElectronically := True
    expiryReportSubmittedToCourtWithin48Hours := True
  }

def regulation10UnservedForm10Order : Regulation10Form10Order :=
  {
    regulation10ValidForm10Order with
    noticeCouldNotBeServed := True
    memberContactsComplainantOrRepresentativeForWhereaboutsIfNoticeUnserved := True
    memberUsesInPersonOrTelephonicWhereaboutsContact := True
  }

/-- Regulation 10: ordinary successful service requires the receipt
contact, immediate post-service contact and the service return. -/
def regulation10SuccessfulService : Regulation10SafetyMonitoringWorkflow :=
  {
    applicationCorrespondsSubstantiallyWithForm9 := True
    issuedNoticeCorrespondsSubstantiallyWithForm10 := True
    clerkNotifiesComplainantWithinTwoHoursAfterDecision := True
    clerkServesStationCommanderImmediately := True
    stationCommanderAssignsSapsMemberImmediately := True
    memberAttemptsServiceWithin24Hours := True
    respondentCopyExcludesAnnexure := True
    form10Order := regulation10ValidForm10Order
    applicationOrNoticeCouldNotBeServed := False
    respondentWasServed := True
    respondentStillCouldNotBeServedDespiteAssistance := False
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
    complainantAppearedHurtOrThreatened := False
    relatedPersonAppearedHurtOrThreatened := False
    reportRecordsInformationGivenWhenHurtOrThreatened := False
    medicalAssistanceReferralInformationGiven := False
    reportRecordsMedicalAssistanceReferralInformation := False
    shelterReferralInformationGiven := False
    reportRecordsShelterReferralInformation := False
    criminalComplaintOpeningInformationGiven := False
    reportRecordsCriminalComplaintOpeningInformation := False
    reportFiledWithin48HoursAfterNoticePeriodExpires := True
    singleForm11UsedForEveryComplainantContact := True
    singleForm11RecordsOutcomeOfSafetyMonitoring := True
    clerkCapturesReportOnICMS := True
    identityLink := {
      caseOrUniqueReference := "DVA-2026-001"
      assignedMemberIdentity := 100
      memberWhoAttemptsServiceIdentity := 100
      memberWhoContactsOnReceiptIdentity := 100
      memberWhoServesAtSharedResidenceIdentity := 100
      memberWhoCommunicatesPrivatelyWithComplainantIdentity := 100
      memberWhoSubmitsForm10ReturnIdentity := 100
      memberWhoContactsForForm10WhereaboutsIdentity := none
      memberWhoContactsAfterServiceIdentity := some 100
      memberWhoContactsForWhereaboutsIdentity := none
      memberWhoFilesServiceReturnIdentity := some 100
      memberWhoFilesNonServiceReturnIdentity := none
      memberWhoWritesForm11Identity := 100
      complainantIdentity := 200
      complainantContactedOnReceiptIdentity := 200
      complainantContactedPrivatelyIdentity := 200
      complainantContactedAfterServiceIdentity := some 200
      complainantContactedForWhereaboutsIdentity := none
      form11ComplainantIdentity := 200
      noticeIdentity := 300
      form10OrderNoticeIdentity := 300
      form10ReturnNoticeIdentity := 300
      noticeServedOnStationCommanderIdentity := 300
      noticeAssignedToMemberIdentity := 300
      noticeSubmittedForRespondentServiceIdentity := 300
      serviceReturnNoticeIdentity := some 300
      nonServiceReturnNoticeIdentity := none
      form11NoticeIdentity := 300
    }
  }

example : Regulation10Compliant regulation10SuccessfulService := by
  simp [Regulation10Compliant, Regulation10OperationalCompliant,
    Regulation10ReportCompliant, Regulation10Form10OrderCompliant,
    Regulation10IdentityLinked, regulation10ValidForm10Order,
    regulation10UnservedForm10Order, regulation10SuccessfulService, regulation10ValidForm10Order, regulation10UnservedForm10Order, regulation10ValidForm10Order, RegulationDateOnOrAfter, RegulationDateBefore]

/-- Regulation 10(5)(b)(iii): initial inability to serve triggers the
whereabouts contact even when the member subsequently succeeds in serving
the respondent. -/
def regulation10InitialFailureThenService : Regulation10SafetyMonitoringWorkflow :=
  {
    applicationCorrespondsSubstantiallyWithForm9 := True
    issuedNoticeCorrespondsSubstantiallyWithForm10 := True
    clerkNotifiesComplainantWithinTwoHoursAfterDecision := True
    clerkServesStationCommanderImmediately := True
    stationCommanderAssignsSapsMemberImmediately := True
    memberAttemptsServiceWithin24Hours := True
    respondentCopyExcludesAnnexure := True
    form10Order := regulation10UnservedForm10Order
    applicationOrNoticeCouldNotBeServed := True
    respondentWasServed := True
    respondentStillCouldNotBeServedDespiteAssistance := False
    memberContactsComplainantImmediatelyAfterService := True
    memberContactsComplainantForRespondentWhereaboutsIfUnserved := True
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
    complainantAppearedHurtOrThreatened := False
    relatedPersonAppearedHurtOrThreatened := False
    reportRecordsInformationGivenWhenHurtOrThreatened := False
    medicalAssistanceReferralInformationGiven := False
    reportRecordsMedicalAssistanceReferralInformation := False
    shelterReferralInformationGiven := False
    reportRecordsShelterReferralInformation := False
    criminalComplaintOpeningInformationGiven := False
    reportRecordsCriminalComplaintOpeningInformation := False
    reportFiledWithin48HoursAfterNoticePeriodExpires := True
    singleForm11UsedForEveryComplainantContact := True
    singleForm11RecordsOutcomeOfSafetyMonitoring := True
    clerkCapturesReportOnICMS := True
    identityLink := {
      caseOrUniqueReference := "DVA-2026-001"
      assignedMemberIdentity := 100
      memberWhoAttemptsServiceIdentity := 100
      memberWhoContactsOnReceiptIdentity := 100
      memberWhoServesAtSharedResidenceIdentity := 100
      memberWhoCommunicatesPrivatelyWithComplainantIdentity := 100
      memberWhoSubmitsForm10ReturnIdentity := 100
      memberWhoContactsForForm10WhereaboutsIdentity := some 100
      memberWhoContactsAfterServiceIdentity := some 100
      memberWhoContactsForWhereaboutsIdentity := some 100
      memberWhoFilesServiceReturnIdentity := some 100
      memberWhoFilesNonServiceReturnIdentity := none
      memberWhoWritesForm11Identity := 100
      complainantIdentity := 200
      complainantContactedOnReceiptIdentity := 200
      complainantContactedPrivatelyIdentity := 200
      complainantContactedAfterServiceIdentity := some 200
      complainantContactedForWhereaboutsIdentity := some 200
      form11ComplainantIdentity := 200
      noticeIdentity := 300
      form10OrderNoticeIdentity := 300
      form10ReturnNoticeIdentity := 300
      noticeServedOnStationCommanderIdentity := 300
      noticeAssignedToMemberIdentity := 300
      noticeSubmittedForRespondentServiceIdentity := 300
      serviceReturnNoticeIdentity := some 300
      nonServiceReturnNoticeIdentity := none
      form11NoticeIdentity := 300
    }
  }

example : Regulation10Compliant regulation10InitialFailureThenService := by
  simp [Regulation10Compliant, Regulation10OperationalCompliant,
    Regulation10ReportCompliant, Regulation10Form10OrderCompliant,
    Regulation10IdentityLinked, regulation10ValidForm10Order,
    regulation10UnservedForm10Order, regulation10InitialFailureThenService, RegulationDateOnOrAfter, RegulationDateBefore]

/-- Regulation 10(5)(b)(v): a non-service return follows inability despite
the complainant-assistance step, not merely an initial unsuccessful attempt. -/
def regulation10UnservedDespiteAssistance : Regulation10SafetyMonitoringWorkflow :=
  {
    applicationCorrespondsSubstantiallyWithForm9 := True
    issuedNoticeCorrespondsSubstantiallyWithForm10 := True
    clerkNotifiesComplainantWithinTwoHoursAfterDecision := True
    clerkServesStationCommanderImmediately := True
    stationCommanderAssignsSapsMemberImmediately := True
    memberAttemptsServiceWithin24Hours := True
    respondentCopyExcludesAnnexure := True
    form10Order := regulation10UnservedForm10Order
    applicationOrNoticeCouldNotBeServed := True
    respondentWasServed := False
    respondentStillCouldNotBeServedDespiteAssistance := True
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
    complainantAppearedHurtOrThreatened := False
    relatedPersonAppearedHurtOrThreatened := False
    reportRecordsInformationGivenWhenHurtOrThreatened := False
    medicalAssistanceReferralInformationGiven := False
    reportRecordsMedicalAssistanceReferralInformation := False
    shelterReferralInformationGiven := False
    reportRecordsShelterReferralInformation := False
    criminalComplaintOpeningInformationGiven := False
    reportRecordsCriminalComplaintOpeningInformation := False
    reportFiledWithin48HoursAfterNoticePeriodExpires := True
    singleForm11UsedForEveryComplainantContact := True
    singleForm11RecordsOutcomeOfSafetyMonitoring := True
    clerkCapturesReportOnICMS := True
    identityLink := {
      caseOrUniqueReference := "DVA-2026-001"
      assignedMemberIdentity := 100
      memberWhoAttemptsServiceIdentity := 100
      memberWhoContactsOnReceiptIdentity := 100
      memberWhoServesAtSharedResidenceIdentity := 100
      memberWhoCommunicatesPrivatelyWithComplainantIdentity := 100
      memberWhoSubmitsForm10ReturnIdentity := 100
      memberWhoContactsForForm10WhereaboutsIdentity := some 100
      memberWhoContactsAfterServiceIdentity := none
      memberWhoContactsForWhereaboutsIdentity := some 100
      memberWhoFilesServiceReturnIdentity := none
      memberWhoFilesNonServiceReturnIdentity := some 100
      memberWhoWritesForm11Identity := 100
      complainantIdentity := 200
      complainantContactedOnReceiptIdentity := 200
      complainantContactedPrivatelyIdentity := 200
      complainantContactedAfterServiceIdentity := none
      complainantContactedForWhereaboutsIdentity := some 200
      form11ComplainantIdentity := 200
      noticeIdentity := 300
      form10OrderNoticeIdentity := 300
      form10ReturnNoticeIdentity := 300
      noticeServedOnStationCommanderIdentity := 300
      noticeAssignedToMemberIdentity := 300
      noticeSubmittedForRespondentServiceIdentity := 300
      serviceReturnNoticeIdentity := none
      nonServiceReturnNoticeIdentity := some 300
      form11NoticeIdentity := 300
    }
  }

example : Regulation10Compliant regulation10UnservedDespiteAssistance := by
  simp [Regulation10Compliant, Regulation10OperationalCompliant,
    Regulation10ReportCompliant, Regulation10Form10OrderCompliant,
    Regulation10IdentityLinked, regulation10ValidForm10Order,
    regulation10UnservedForm10Order, regulation10UnservedDespiteAssistance, RegulationDateOnOrAfter, RegulationDateBefore]

/-- Form 10 requires entry into the joint residence and reasonable force
only when the assigned member is prevented from seeing the complainant. -/
example (o : Regulation10Form10Order)
    (h : Regulation10Form10OrderCompliant o)
    (hPrevented : o.memberPreventedFromSeeingComplainant) :
    o.memberEntersJointResidenceIfPrevented ∧
      o.memberOvercomesResistanceUsingReasonableForceIfNecessary :=
  regulation10_form10_requires_entry_and_reasonable_force_if_prevented
    o h hPrevented

/-- Form 10 separately requires the member's return within six hours of
receiving the court order, by hand or electronically. -/
example (o : Regulation10Form10Order)
    (h : Regulation10Form10OrderCompliant o) :
    o.memberSubmitsReturnWithin6HoursOfReceivingCourtOrder ∧
      o.memberSubmitsReturnByHandOrElectronically :=
  ⟨regulation10_form10_requires_six_hour_return o h,
   regulation10_form10_requires_return_by_hand_or_electronically o h⟩


/-- Form 10 has a distinct 24-hour deadline for service of the court order;
this is not the Regulation 10(5)(b)(i) deadline for service of the notice. -/
example (o : Regulation10Form10Order)
    (h : Regulation10Form10OrderCompliant o) :
    o.memberServesOrderWithin24HoursOfAssignment :=
  h.2.2.2.2.2.2.2.2.2.1

/-- Form 10's stated expiry date cannot precede the date on which the order
is served. -/
def regulation10Form10OrderExpiryBeforeService : Regulation10Form10Order :=
  { regulation10ValidForm10Order with
      orderValidUntilDate := ⟨2026,12,23⟩ }

example : ¬ Regulation10Form10OrderCompliant
    regulation10Form10OrderExpiryBeforeService := by
  simp [Regulation10Form10OrderCompliant,
    regulation10Form10OrderExpiryBeforeService,
    regulation10ValidForm10Order, RegulationDateOnOrAfter,
    RegulationDateBefore]

/-- The station commander or delegate must report to the court within
48 hours after expiry of the Form 10 validity period. -/
def regulation10Form10MissingExpiryReport : Regulation10Form10Order :=
  { regulation10ValidForm10Order with
      expiryReportSubmittedToCourtWithin48Hours := False }

example : ¬ Regulation10Form10OrderCompliant
    regulation10Form10MissingExpiryReport := by
  simp [Regulation10Form10OrderCompliant,
    regulation10Form10MissingExpiryReport,
    regulation10ValidForm10Order, RegulationDateOnOrAfter,
    RegulationDateBefore]

/-- Form 10's 24-hour court-order service obligation is not discharged by
the separate notice-service obligation. -/
def regulation10Form10MissingOrderService : Regulation10Form10Order :=
  { regulation10ValidForm10Order with
      memberServesOrderWithin24HoursOfAssignment := False }

example : ¬ Regulation10Form10OrderCompliant
    regulation10Form10MissingOrderService := by
  simp [Regulation10Form10OrderCompliant,
    regulation10Form10MissingOrderService,
    regulation10ValidForm10Order, RegulationDateOnOrAfter,
    RegulationDateBefore]

/-- If the Form 10 notice could not be served, the whereabouts contact must
use the specified in-person or telephonic channel. -/
def regulation10Form10UnservedWithoutPermittedChannel : Regulation10Form10Order :=
  { regulation10UnservedForm10Order with
      memberUsesInPersonOrTelephonicWhereaboutsContact := False }

example : ¬ Regulation10Form10OrderCompliant
    regulation10Form10UnservedWithoutPermittedChannel := by
  simp [Regulation10Form10OrderCompliant,
    regulation10Form10UnservedWithoutPermittedChannel,
    regulation10UnservedForm10Order, regulation10ValidForm10Order,
    RegulationDateOnOrAfter, RegulationDateBefore]


/-- Regulation 10: the assigned member must contact the complainant for
whereabouts assistance whenever the application or notice could not be
served, regardless of the eventual service outcome. -/
example (w : Regulation10SafetyMonitoringWorkflow)
    (h : Regulation10Compliant w)
    (hInitialFailure : w.applicationOrNoticeCouldNotBeServed) :
    w.memberContactsComplainantForRespondentWhereaboutsIfUnserved :=
  regulation10_initial_failure_requires_whereabouts_contact w h hInitialFailure

/-- Regulation 10: a different member cannot perform the service attempt
in place of the assigned member. -/
example (w : Regulation10SafetyMonitoringWorkflow)
    (hMismatch :
      w.identityLink.assignedMemberIdentity ≠
        w.identityLink.memberWhoAttemptsServiceIdentity) :
    ¬ Regulation10Compliant w := by
  intro h
  exact hMismatch h.2.2.2.1

/-- Regulation 10: the Form 11 report must concern the same complainant
who was contacted on receipt of the notice. -/
example (w : Regulation10SafetyMonitoringWorkflow)
    (hMismatch :
      w.identityLink.complainantIdentity ≠
        w.identityLink.complainantContactedOnReceiptIdentity) :
    ¬ Regulation10Compliant w := by
  intro h
  have hLinked := h.2.2.2
  rcases hLinked with ⟨_, _, _, _, _, _, _, _, _, _, hComplainant, _, _, _, _, _, _, _, _⟩
  exact hMismatch hComplainant

/-- Regulation 10: the Form 11 report must concern the same notice that
was served on the station commander and assigned for respondent service. -/
example (w : Regulation10SafetyMonitoringWorkflow)
    (hMismatch :
      w.identityLink.noticeIdentity ≠
        w.identityLink.form11NoticeIdentity) :
    ¬ Regulation10Compliant w := by
  intro h
  have hLinked := h.2.2.2
  rcases hLinked with ⟨_, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, hNotice⟩
  exact hMismatch hNotice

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
        returnDateSpecifiedInNotice := True
        applicationAndSupportingAffidavitsAreCertifiedCopies := True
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
        requestRelief := .extension
        requestMarkedConfidential := True
        requestIdentifiesApplicationAndDirection := True
        requestIdentifiesProviderAndCourtContactChannels := True
        requestStatesAdditionalEvidenceSought := True
        requestSpecifiesAffidavitFilingDeadline := True
        requestIdentifiesCourtDirectedClerkAndServiceAddress := True
        requestServedOnProviderByHandOrElectronically := True
        requestAndReturnCapturedOnICMSAndRepository := True
        providerAffidavitCorrespondsSubstantiallyWithForm21 := True
        providerAffidavitMarkedConfidential := True
        providerAffidavitIdentifiesApplicationAndDirection := True
        providerAffidavitIdentifiesClerkAndProviderDeponent := True
        providerAffidavitRespondsToRequestedEvidence := True
        providerAffidavitProperlySwornOrAffirmed := True
        providerAffidavitSubmittedBySpecifiedDeadline := True
        providerAffidavitSubmittedToClerkByHandOrElectronically := True
        clerkCapturesAdditionalEvidenceOnICMS := True
        clerkSubmitsAdditionalEvidenceToCourt := True } := by
  simp [Regulation18Compliant]

example :
    Regulation19Compliant
      { outcomeCorrespondsSubstantiallyWithForm22 := True
        requestedRelief := .extension
        outcomeMarkedSuccessful := True
        outcomeMarkedUnsuccessful := False
        reasonsForUnsuccessfulOutcomeRecorded := False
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
        criminalCourtOrderDealtWithAsActOrder := False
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
        criminalCourtOrderDealtWithAsActOrder := True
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
      { warrantAuthorisedAndIssuedByCourt := True
        warrantCorrespondsSubstantiallyWithForm33 := True
        capturedOnICMSOnDayOfIssue := True
        uploadedToRepositoryWithRelevantInformation := True
        certifiedCopyOfWarrantSentToChosenPoliceStation := True
        copyOfProtectionOrderSentToChosenPoliceStation := True
        protectionOrderCopyCertifiedIfHandDelivered := True
        submissionMode := .handDelivery
        submissionOnDayOfIssue := True } := by
  simp [Regulation25Compliant]

example :
    Regulation26Compliant
      { furtherWarrantAuthorisedAndIssuedByCourt := True
        affidavitCorrespondsSubstantiallyWithForm34 := True
        affidavitStatesWarrantRequiredForComplainantProtection := True
        affidavitRecordsExistingWarrantDisposition := True
        affidavitSubmittedToClerk := True
        existingWarrantDisposition := .executedAndCancelled
        affidavitSubmissionMode := .handDelivery
        warrantUploadedAndCapturedOnRepositoryOnDayOfIssue := True
        warrantAndRelevantInformationUploadedAndCapturedOnRepositoryOnDayOfIssue := True
        certifiedCopyOfFurtherWarrantSentToChosenPoliceStation := True
        copyOfProtectionOrderSentToChosenPoliceStation := True
        policeSubmissionMode := .handDelivery
        complainantNotifiedElectronicallyOfSubmission := True
        complainantNotificationOnDayOfIssue := True } := by
  simp [Regulation26Compliant]

example :
    Regulation27Compliant
      { affidavitCorrespondsSubstantiallyWithForm35 := True
        identifiesContravenedProhibitionConditionObligationOrOrder := True
        statesMannerOrExtentOfContravention := True
        affidavitHandedToPolice := True
        orderAndWarrantSubmittedWithAffidavit := True
        documentBundleMode := .electronic
        certifiedCopyOfProtectionOrderSubmitted := False
        originalWarrantSubmitted := False
        electronicCopiesNeedNotBeCertified := True } := by
  simp [Regulation27Compliant]

def regulation28ValidForm36 : Regulation28Form36Content :=
  { identifiesCourtAndCase := True
    identifiesRespondent := True
    specifiesPersonalAppearance := True
    specifiesHearingPlaceDateAndTime := True
    identifiesSection17_1_aCharge := True
    statesDatePlaceAndDistrictOfAllegedContravention := True
    statesParticularsOfAllegedContravention := True
    memberCertifiesHandingOriginalToRespondent := True
    memberCertifiesExplanationToRespondent := True }

def regulation28ValidNotice : Regulation28WrittenNotice :=
  { form36 := regulation28ValidForm36
    noticeCorrespondsSubstantiallyWithForm36 := True
    noticeCapturedOnICMS := True
    sapsMemberFilesCopyInDocketForProsecutorByHearingDate := True
    sapsMemberSendsCopyToProtectionOrderClerk := True
    clerkCopyDeliveryMode := .electronic }

example : Regulation28Compliant regulation28ValidNotice := by
  simp [Regulation28Compliant, Regulation28Form36ContentComplete,
    regulation28ValidNotice, regulation28ValidForm36]

def regulation28ValidFailure : Regulation28FailureFacts :=
  { failedToAppearAtSpecifiedPlaceDateTime := True
    failedToRemainInAttendance := False
    convicted := True
    fineImposed := False
    imprisonmentImposed := True
    imprisonmentYears := 1 }

example : Regulation28OffenceEstablished regulation28ValidFailure := by
  simp [Regulation28OffenceEstablished, regulation28ValidFailure]

example : Regulation28SentenceLawful regulation28ValidFailure := by
  simp [Regulation28SentenceLawful, regulation28ValidFailure]

def regulation28OverlongSentence : Regulation28FailureFacts :=
  { regulation28ValidFailure with imprisonmentYears := 2 }

example : ¬ Regulation28SentenceLawful regulation28OverlongSentence := by
  simp [Regulation28SentenceLawful, regulation28OverlongSentence, regulation28ValidFailure]

def regulation28NoAttendanceFailure : Regulation28FailureFacts :=
  { regulation28ValidFailure with
      failedToAppearAtSpecifiedPlaceDateTime := False
      failedToRemainInAttendance := False }

example : ¬ Regulation28OffenceEstablished regulation28NoAttendanceFailure := by
  simp [Regulation28OffenceEstablished, regulation28NoAttendanceFailure, regulation28ValidFailure]

def regulation28ValidWarrant : Regulation28WarrantFacts :=
  { duplicateNoticeIdentity := 284
    duplicateNoticeIsOfSameNotice := True
    duplicateNoticeShowsOriginalHandedToRespondent := True
    duplicateNoticeShowsFailureToAppearAtSpecifiedPlaceDateTime := True
    duplicateNoticeShowsFailureToRemain := False
    courtSatisfiedFromDuplicateNotice := True
    courtElectsToIssueWarrant := True }

example : Regulation28WarrantGatewaySatisfied regulation28ValidWarrant := by
  simp [Regulation28WarrantGatewaySatisfied, regulation28ValidWarrant]

example : Regulation28WarrantIssueLawful regulation28ValidWarrant := by
  simp [Regulation28WarrantIssueLawful, Regulation28WarrantGatewaySatisfied,
    regulation28ValidWarrant]

/-- A court may decline to issue a warrant even when the gateway is met. -/
def regulation28CourtDeclinesWarrant : Regulation28WarrantFacts :=
  { regulation28ValidWarrant with courtElectsToIssueWarrant := False }

example : Regulation28WarrantIssueLawful regulation28CourtDeclinesWarrant := by
  simp [Regulation28WarrantIssueLawful, regulation28CourtDeclinesWarrant, regulation28ValidWarrant]

def regulation28WrongNoticeForDuplicate : Regulation28WarrantFacts :=
  { regulation28ValidWarrant with duplicateNoticeIsOfSameNotice := False }

example : ¬ Regulation28WarrantIssueLawful regulation28WrongNoticeForDuplicate := by
  simp [Regulation28WarrantIssueLawful, Regulation28WarrantGatewaySatisfied,
    regulation28WrongNoticeForDuplicate, regulation28ValidWarrant]

def regulation28NoHandingProof : Regulation28WarrantFacts :=
  { regulation28ValidWarrant with
      duplicateNoticeShowsOriginalHandedToRespondent := False }

example : ¬ Regulation28WarrantIssueLawful regulation28NoHandingProof := by
  simp [Regulation28WarrantIssueLawful, Regulation28WarrantGatewaySatisfied,
    regulation28NoHandingProof, regulation28ValidWarrant]

def regulation28ValidIntegratedNotice : Regulation28IntegratedNotice :=
  { notice := regulation28ValidNotice
    identity := {
      caseIdentity := 280
      caseIdentityInNotice := 280
      caseIdentityInDocket := 280
      caseIdentityInClerkCopy := 280
      respondentIdentity := 281
      respondentIdentityInNotice := 281
      respondentIdentityInHandingCertificate := 281
      respondentIdentityInDuplicateNotice := 281
      policeMemberIdentity := 282
      policeMemberIdentityInHandingCertificate := 282
      policeMemberIdentityInExplanationCertificate := 282
      hearingIdentity := 283
      hearingIdentityInNotice := 283
      hearingIdentityInDocket := 283
      noticeIdentity := 284
      noticeIdentityInICMS := 284
      noticeIdentityInDocket := 284
      noticeIdentityInClerkCopy := 284
      noticeIdentityInDuplicate := 284 }
    warrant := regulation28ValidWarrant }

example : Regulation28IntegratedNoticeCompliant
    regulation28ValidIntegratedNotice := by
  simp [Regulation28IntegratedNoticeCompliant, Regulation28Compliant,
    Regulation28Form36ContentComplete, Regulation28IdentityLinked,
    Regulation28WarrantIssueLawful, Regulation28WarrantGatewaySatisfied,
    regulation28ValidIntegratedNotice, regulation28ValidNotice,
    regulation28ValidForm36, regulation28ValidWarrant]

def regulation28SubstitutedRespondent : Regulation28IntegratedNotice :=
  { regulation28ValidIntegratedNotice with
      identity := {
        regulation28ValidIntegratedNotice.identity with
        respondentIdentityInDuplicateNotice := 999 } }

example : ¬ Regulation28IdentityLinked regulation28SubstitutedRespondent := by
  simp [Regulation28IdentityLinked, regulation28SubstitutedRespondent,
    regulation28ValidIntegratedNotice]

def regulation28MissingForm36Time : Regulation28WrittenNotice :=
  { regulation28ValidNotice with
      form36 := { regulation28ValidForm36 with
        specifiesHearingPlaceDateAndTime := False } }

example : ¬ Regulation28Compliant regulation28MissingForm36Time := by
  simp [Regulation28Compliant, Regulation28Form36ContentComplete,
    regulation28MissingForm36Time, regulation28ValidNotice,
    regulation28ValidForm36]

def regulation28NoICMSCapture : Regulation28WrittenNotice :=
  { regulation28ValidNotice with noticeCapturedOnICMS := False }

example : ¬ Regulation28Compliant regulation28NoICMSCapture := by
  simp [Regulation28Compliant, regulation28NoICMSCapture,
    regulation28ValidNotice, regulation28ValidForm36,
    Regulation28Form36ContentComplete]



def regulation29ValidForm37 : Regulation29Form37Content :=
  { identifiesCourtDistrictAndSittingPlace := True
    identifiesApplicationCaseNumber := True
    identifiesComplainant := True
    identifiesRespondent := True
    identifiesStationCommanderAndPoliceStation := True
    identifiesNationalCommissioner := True
    statesFinalOrderWasGranted := True
    statesFinalOrderIssueDateAndCourt := True
    drawsAttentionToSection9_4 := True
    completedAndSignedByClerk := True }

def regulation29ValidServiceReturn : Regulation32ServiceReturn :=
  { serviceOccurred := True
    returnOfServiceFiledByHandOrElectronically := True
    serviceDateAndTimeRecorded := True
    emailPhysicalAddressOrSocialMediaDestinationRecorded := True
    serviceWasByHand := True
    fullNamesAndAgeOfPersonServedRecorded := True
    personServedWasNotIntendedRecipient := False
    relationshipToIntendedRecipientRecorded := False
    nonServiceOccurred := False
    returnOfNonServiceStatesReason := False
    returnOfNonServiceStatesAttemptsMade := False
    returnFiledAsSoonAsPossible := True
    returnFiledWithin24HoursOfServiceOrAttempt := True }

def regulation29ValidHandService : Regulation29RecipientService :=
  { serviceMode := .inPerson
    effectedByClerkOfCourt := True
    certifiedCopyHandedIfInPerson := True
    returnOfService := regulation29ValidServiceReturn }

def regulation29ValidElectronicService : Regulation29RecipientService :=
  { serviceMode := .electronic
    effectedByClerkOfCourt := True
    certifiedCopyHandedIfInPerson := False
    returnOfService := {
      regulation29ValidServiceReturn with
      serviceWasByHand := False
      fullNamesAndAgeOfPersonServedRecorded := False
    } }

def regulation29ValidNotification : Regulation29FinalOrderNotification :=
  { identity := {
      caseIdentity := 290
      caseIdentityInForm37 := 290
      complainantIdentity := 291
      complainantIdentityInForm37 := 291
      respondentIdentity := 292
      respondentIdentityInForm37 := 292
      respondentIdentityInFinalOrder := 292
      finalOrderIdentity := 293
      finalOrderIdentityInForm37 := 293
      finalOrderIdentityInStationNotification := 293
      finalOrderIdentityInCommissionerNotification := 293
      stationCommanderIdentity := 294
      stationCommanderIdentityInForm37 := 294
      stationCommanderIdentityInService := 294
      policeStationIdentity := 295
      policeStationIdentityInForm37 := 295
      respondentAreaIdentity := 296
      respondentAreaIdentityUsedForStationSelection := 296
      nationalCommissionerIdentity := 297
      nationalCommissionerIdentityInForm37 := 297
      nationalCommissionerIdentityInService := 297
      clerkIdentity := 298
      clerkIdentityInForm37 := 298
      clerkIdentityInStationService := 298
      clerkIdentityInCommissionerService := 298
      form37Identity := 299
      form37IdentityInStationService := 299
      form37IdentityInCommissionerService := 299 }
    form37 := regulation29ValidForm37
    form37CorrespondsSubstantially := True
    respondentAreaBasis := .residence
    stationServesSelectedRespondentArea := True
    nationalCommissionerIsCorrectRecipient := True
    notificationAsSoonAsReasonablyPossible := True
    protectionOrderIssueTimeHours := 100
    notificationTimeHours := 124
    stationCommanderService := regulation29ValidHandService
    nationalCommissionerService := regulation29ValidElectronicService
    bothServicesCompletedBeforeCapture := True
    formAndBothReturnsCapturedOnICMS := True }

example : Regulation29Compliant regulation29ValidNotification := by
  simp [Regulation29Compliant, Regulation29IdentityLinked,
    Regulation29Form37ContentComplete, Regulation29Within24Hours,
    Regulation29RecipientServiceCompliant, Regulation32ReturnCompliant,
    regulation29ValidNotification, regulation29ValidForm37,
    regulation29ValidHandService, regulation29ValidElectronicService,
    regulation29ValidServiceReturn]

def regulation29LateNotification : Regulation29FinalOrderNotification :=
  { regulation29ValidNotification with notificationTimeHours := 125 }

example : ¬ Regulation29Within24Hours regulation29LateNotification := by
  simp [Regulation29Within24Hours, regulation29LateNotification,
    regulation29ValidNotification]

def regulation29WrongAreaStation : Regulation29FinalOrderNotification :=
  { regulation29ValidNotification with stationServesSelectedRespondentArea := False }

example : ¬ Regulation29Compliant regulation29WrongAreaStation := by
  simp [Regulation29Compliant, regulation29WrongAreaStation,
    regulation29ValidNotification, Regulation29Form37ContentComplete,
    Regulation29Within24Hours, Regulation29RecipientServiceCompliant,
    Regulation32ReturnCompliant, regulation29ValidForm37,
    regulation29ValidHandService, regulation29ValidElectronicService,
    regulation29ValidServiceReturn]

def regulation29NoNationalCommissionerService : Regulation29FinalOrderNotification :=
  { regulation29ValidNotification with
      nationalCommissionerService := {
        regulation29ValidElectronicService with effectedByClerkOfCourt := False } }

example : ¬ Regulation29Compliant regulation29NoNationalCommissionerService := by
  simp [Regulation29Compliant, regulation29NoNationalCommissionerService,
    regulation29ValidNotification, Regulation29Form37ContentComplete,
    Regulation29Within24Hours, Regulation29RecipientServiceCompliant,
    Regulation32ReturnCompliant, regulation29ValidForm37,
    regulation29ValidHandService, regulation29ValidElectronicService,
    regulation29ValidServiceReturn]

def regulation29ICMSCapturedBeforeService : Regulation29FinalOrderNotification :=
  { regulation29ValidNotification with bothServicesCompletedBeforeCapture := False }

example : ¬ Regulation29Compliant regulation29ICMSCapturedBeforeService := by
  simp [Regulation29Compliant, regulation29ICMSCapturedBeforeService,
    regulation29ValidNotification, Regulation29Form37ContentComplete,
    Regulation29Within24Hours, Regulation29RecipientServiceCompliant,
    Regulation32ReturnCompliant, regulation29ValidForm37,
    regulation29ValidHandService, regulation29ValidElectronicService,
    regulation29ValidServiceReturn]


def regulation29SubstitutedRespondent : Regulation29FinalOrderNotification :=
  { regulation29ValidNotification with
      identity := {
        regulation29ValidNotification.identity with
        respondentIdentityInFinalOrder := 999 } }

example : ¬ Regulation29IdentityLinked
    regulation29SubstitutedRespondent.identity := by
  simp [Regulation29IdentityLinked, regulation29SubstitutedRespondent,
    regulation29ValidNotification]

def regulation29MissingForm37OrderDate : Regulation29FinalOrderNotification :=
  { regulation29ValidNotification with
      form37 := { regulation29ValidForm37 with
        statesFinalOrderIssueDateAndCourt := False } }

example : ¬ Regulation29Compliant regulation29MissingForm37OrderDate := by
  simp [Regulation29Compliant, regulation29MissingForm37OrderDate,
    regulation29ValidNotification, Regulation29Form37ContentComplete,
    Regulation29Within24Hours, Regulation29RecipientServiceCompliant,
    Regulation32ReturnCompliant, regulation29ValidForm37,
    regulation29ValidHandService, regulation29ValidElectronicService,
    regulation29ValidServiceReturn]

def regulation30ValidForm38 : Regulation30Form38Content :=
  { identifiesCourtAndCase := True
    identifiesApplicantAndRespondent := True
    identifiesExistingProtectionOrderAndCourtDate := True
    identifiesRequestedRelief := True
    variationTermsProvidedWhenVariationRequested := True
    reasonsForRequestedReliefProvided := True
    applicantDeclarationSignedAndDated := True
    oathOrAffirmationCertificationCompleted := True
    commissionerOfOathsParticularsRecorded := True }

def regulation30ValidApplication : Regulation30VariationApplication :=
  { identity := {
      caseIdentity := 303
      caseIdentityInForm38 := 303
      applicationIdentity := 304
      applicationIdentityInForm38 := 304
      applicantRole := .complainant
      applicantIdentity := 300
      complainantIdentity := 300
      respondentIdentity := 301
      existingProtectionOrderIdentity := 302
      orderIdentityInForm38 := 302
      applicantIdentityInForm38 := 300
      otherPartyIdentity := 301
      otherPartyIdentityInForwardedCopy := 301 }
    form38 := regulation30ValidForm38
    requestedRelief := .vary
    applicationCorrespondsSubstantiallyWithForm38 := True
    submittedToClerkMode := .electronic
    submittedToClerk := True
    copyForwardedToOtherParty := True }

example : Regulation30Compliant regulation30ValidApplication := by
  simp [Regulation30Compliant, Regulation30IdentityLinked,
    Regulation30Form38ContentComplete, regulation30ValidApplication,
    regulation30ValidForm38]

def regulation30WrongApplicantRole : Regulation30VariationApplication :=
  { regulation30ValidApplication with
      identity := { regulation30ValidApplication.identity with
        applicantRole := .respondent } }

example : ¬ Regulation30IdentityLinked regulation30WrongApplicantRole.identity := by
  simp [Regulation30IdentityLinked, regulation30WrongApplicantRole,
    regulation30ValidApplication]

def regulation30WrongOtherPartyCopy : Regulation30VariationApplication :=
  { regulation30ValidApplication with
      identity := { regulation30ValidApplication.identity with
        otherPartyIdentityInForwardedCopy := 999 } }

example : ¬ Regulation30IdentityLinked regulation30WrongOtherPartyCopy.identity := by
  simp [Regulation30IdentityLinked, regulation30WrongOtherPartyCopy,
    regulation30ValidApplication]

def regulation30NoOtherPartyCopy : Regulation30VariationApplication :=
  { regulation30ValidApplication with copyForwardedToOtherParty := False }

example : ¬ Regulation30Compliant regulation30NoOtherPartyCopy := by
  simp [Regulation30Compliant, regulation30NoOtherPartyCopy,
    regulation30ValidApplication, Regulation30IdentityLinked,
    Regulation30Form38ContentComplete, regulation30ValidForm38]

def regulation30SetAsideWithoutVariationTerms : Regulation30VariationApplication :=
  { regulation30ValidApplication with
      requestedRelief := .setAside
      form38 := { regulation30ValidForm38 with
        variationTermsProvidedWhenVariationRequested := False } }

example : Regulation30Compliant regulation30SetAsideWithoutVariationTerms := by
  simp [Regulation30Compliant, Regulation30IdentityLinked,
    Regulation30Form38ContentComplete, regulation30SetAsideWithoutVariationTerms,
    regulation30ValidApplication, regulation30ValidForm38]

def regulation31ValidForm39 : Regulation31Form39Content :=
  { courtOutcome := .vary
    applicantRole := .complainant
    requestedRelief := .vary
    identifiesCourtAndCase := True
    identifiesComplainantAndRespondent := True
    identifiesExistingProtectionOrderAndDate := True
    identifiesWhetherSetAsideOrVaried := True
    variationTermsRecordedWhenVaried := True
    statesCourtOrderDate := True
    magistrateSignsOrder := True }

def regulation31ValidNotice : Regulation31VariationNotice :=
  { identity := {
      caseIdentity := 303
      caseIdentityInForm39 := 303
      applicationIdentity := 304
      applicationIdentityInForm39 := 304
      complainantIdentity := 300
      complainantIdentityInForm39 := 300
      respondentIdentity := 301
      respondentIdentityInForm39 := 301
      applicantRole := .complainant
      applicantIdentity := 300
      applicantIdentityInForm39 := 300
      existingProtectionOrderIdentity := 302
      orderIdentityInForm39 := 302
      form39Identity := 313
      form39IdentityInComplainantForwarding := 313
      form39IdentityInRespondentForwarding := 313
      clerkIdentity := 314
      clerkIdentityInComplainantForwarding := 314
      clerkIdentityInRespondentForwarding := 314 }
    form39 := regulation31ValidForm39
    noticeCorrespondsSubstantiallyWithForm39 := True
    complainantForwarding := {
      recipientIdentity := 300
      recipientIsIntendedParty := True
      noticeIdentity := 313
      clerkIdentity := 314
      clerkForwardsNotice := True
      deliveryMode := .inPerson
      certifiedCopyHandedIfInPerson := True }
    respondentForwarding := {
      recipientIdentity := 301
      recipientIsIntendedParty := True
      noticeIdentity := 313
      clerkIdentity := 314
      clerkForwardsNotice := True
      deliveryMode := .electronic
      certifiedCopyHandedIfInPerson := False } }

example : Regulation31Compliant regulation31ValidNotice := by
  simp [Regulation31Compliant, Regulation31IdentityLinked,
    Regulation31Form39ContentComplete, Regulation31PartyForwardingCompliant,
    regulation31ValidNotice, regulation31ValidForm39]



def regulation30To31ValidWorkflow : Regulation30To31Workflow :=
  { application := regulation30ValidApplication
    notice := regulation31ValidNotice }

example : Regulation30To31WorkflowCompliant regulation30To31ValidWorkflow := by
  simp [Regulation30To31WorkflowCompliant, Regulation30Compliant,
    Regulation30IdentityLinked, Regulation30Form38ContentComplete,
    Regulation31Compliant, Regulation31IdentityLinked,
    Regulation31Form39ContentComplete, Regulation31PartyForwardingCompliant,
    regulation30To31ValidWorkflow, regulation30ValidApplication,
    regulation30ValidForm38, regulation31ValidNotice, regulation31ValidForm39]

def regulation30To31WrongCase : Regulation30To31Workflow :=
  { regulation30To31ValidWorkflow with
      notice := { regulation31ValidNotice with
        identity := { regulation31ValidNotice.identity with caseIdentity := 999 } } }

example : ¬ Regulation30To31WorkflowCompliant regulation30To31WrongCase := by
  simp [Regulation30To31WorkflowCompliant, Regulation30Compliant,
    Regulation30IdentityLinked, Regulation30Form38ContentComplete,
    Regulation31Compliant, Regulation31IdentityLinked,
    Regulation31Form39ContentComplete, Regulation31PartyForwardingCompliant,
    regulation30To31WrongCase, regulation30To31ValidWorkflow,
    regulation30ValidApplication, regulation30ValidForm38,
    regulation31ValidNotice, regulation31ValidForm39]

def regulation30To31WrongApplicant : Regulation30To31Workflow :=
  { regulation30To31ValidWorkflow with
      notice := { regulation31ValidNotice with
        identity := { regulation31ValidNotice.identity with applicantIdentity := 999 } } }

example : ¬ Regulation30To31WorkflowCompliant regulation30To31WrongApplicant := by
  simp [Regulation30To31WorkflowCompliant, Regulation30Compliant,
    Regulation30IdentityLinked, Regulation30Form38ContentComplete,
    Regulation31Compliant, Regulation31IdentityLinked,
    Regulation31Form39ContentComplete, Regulation31PartyForwardingCompliant,
    regulation30To31WrongApplicant, regulation30To31ValidWorkflow,
    regulation30ValidApplication, regulation30ValidForm38,
    regulation31ValidNotice, regulation31ValidForm39]

def regulation30To31WrongRelief : Regulation30To31Workflow :=
  { regulation30To31ValidWorkflow with
      notice := { regulation31ValidNotice with
        form39 := { regulation31ValidForm39 with requestedRelief := .setAside } } }

example : ¬ Regulation30To31WorkflowCompliant regulation30To31WrongRelief := by
  simp [Regulation30To31WorkflowCompliant, Regulation30Compliant,
    Regulation30IdentityLinked, Regulation30Form38ContentComplete,
    Regulation31Compliant, Regulation31IdentityLinked,
    Regulation31Form39ContentComplete, Regulation31PartyForwardingCompliant,
    regulation30To31WrongRelief, regulation30To31ValidWorkflow,
    regulation30ValidApplication, regulation30ValidForm38,
    regulation31ValidNotice, regulation31ValidForm39]

def regulation31WrongRespondentRecipient : Regulation31VariationNotice :=
  { regulation31ValidNotice with
      respondentForwarding := {
        regulation31ValidNotice.respondentForwarding with
        recipientIdentity := 999 } }

example : ¬ Regulation31Compliant regulation31WrongRespondentRecipient := by
  simp [Regulation31Compliant, Regulation31IdentityLinked,
    Regulation31Form39ContentComplete, Regulation31PartyForwardingCompliant,
    regulation31WrongRespondentRecipient, regulation31ValidNotice,
    regulation31ValidForm39]

def regulation31HandCopyNotCertified : Regulation31VariationNotice :=
  { regulation31ValidNotice with
      complainantForwarding := {
        regulation31ValidNotice.complainantForwarding with
        certifiedCopyHandedIfInPerson := False } }

example : ¬ Regulation31Compliant regulation31HandCopyNotCertified := by
  simp [Regulation31Compliant, Regulation31IdentityLinked,
    Regulation31Form39ContentComplete, Regulation31PartyForwardingCompliant,
    regulation31HandCopyNotCertified, regulation31ValidNotice,
    regulation31ValidForm39]

def regulation31RespondentNotForwarded : Regulation31VariationNotice :=
  { regulation31ValidNotice with
      respondentForwarding := {
        regulation31ValidNotice.respondentForwarding with
        clerkForwardsNotice := False } }

example : ¬ Regulation31Compliant regulation31RespondentNotForwarded := by
  simp [Regulation31Compliant, Regulation31IdentityLinked,
    Regulation31Form39ContentComplete, Regulation31PartyForwardingCompliant,
    regulation31RespondentNotForwarded, regulation31ValidNotice,
    regulation31ValidForm39]

def regulation31SetAsideWithoutVariationTerms : Regulation31VariationNotice :=
  { regulation31ValidNotice with
      form39 := { regulation31ValidForm39 with
        courtOutcome := .setAside
        variationTermsRecordedWhenVaried := False } }

example : Regulation31Compliant regulation31SetAsideWithoutVariationTerms := by
  simp [Regulation31Compliant, Regulation31IdentityLinked,
    Regulation31Form39ContentComplete, Regulation31PartyForwardingCompliant,
    regulation31SetAsideWithoutVariationTerms, regulation31ValidNotice,
    regulation31ValidForm39]


def regulation33ValidRegister : Regulation33AppealReviewRegister :=
  { identity := {
      matterIdentity := 330
      matterIdentityInNotice := 330
      matterIdentityInOutcome := 330
      noticeIdentity := 331
      noticeIdentityInRegister := 331
      noticeIdentityOnICMS := 331
      noticeIdentityInRepository := 331
      outcomeIdentity := 332
      outcomeIdentityInRegister := 332
      outcomeIdentityInRepository := 332
      relatedOrderIdentity := some 333
      relatedOrderIdentityInRegister := some 333
      outcomeOrderIdentity := some 333
      outcomeOrderIdentityOnICMS := some 333
      clerkIdentity := 334
      registerMaintainerIdentity := 334 }
    noticeIsAppealOrReviewNotice := True
    registerMaintainedByClerk := True
    noticeRecordedInRegister := True
    outcomeRecordedInRegister := True
    relatedCourtOrderRecordedInRegister := True
    noticeCapturedOnICMS := True
    outcomeCourtOrderCapturedOnICMS := True
    noticeUploadedToRepository := True
    outcomeUploadedToRepository := True }

example : Regulation33Compliant regulation33ValidRegister := by
  simp [Regulation33Compliant, Regulation33RecordIdentityLinked,
    regulation33ValidRegister]

def regulation33WrongMatterOnOutcome : Regulation33AppealReviewRegister :=
  { regulation33ValidRegister with
      identity := { regulation33ValidRegister.identity with
        matterIdentityInOutcome := 999 } }

example : ¬ Regulation33Compliant regulation33WrongMatterOnOutcome := by
  simp [Regulation33Compliant, Regulation33RecordIdentityLinked,
    regulation33WrongMatterOnOutcome, regulation33ValidRegister]

def regulation33MissingRelatedOrderEntry : Regulation33AppealReviewRegister :=
  { regulation33ValidRegister with relatedCourtOrderRecordedInRegister := False }

example : ¬ Regulation33Compliant regulation33MissingRelatedOrderEntry := by
  simp [Regulation33Compliant, Regulation33RecordIdentityLinked,
    regulation33MissingRelatedOrderEntry, regulation33ValidRegister]

def regulation33MissingOutcomeRepositoryUpload : Regulation33AppealReviewRegister :=
  { regulation33ValidRegister with outcomeUploadedToRepository := False }

example : ¬ Regulation33Compliant regulation33MissingOutcomeRepositoryUpload := by
  simp [Regulation33Compliant, Regulation33RecordIdentityLinked,
    regulation33MissingOutcomeRepositoryUpload, regulation33ValidRegister]

def regulation33NoOutcomeCourtOrder : Regulation33AppealReviewRegister :=
  { regulation33ValidRegister with
      identity := { regulation33ValidRegister.identity with
        outcomeOrderIdentity := none
        outcomeOrderIdentityOnICMS := none }
      outcomeCourtOrderCapturedOnICMS := False }

example : Regulation33Compliant regulation33NoOutcomeCourtOrder := by
  simp [Regulation33Compliant, Regulation33RecordIdentityLinked,
    regulation33NoOutcomeCourtOrder, regulation33ValidRegister]

def regulation34NoOrderDespiteEligibility : Regulation34FinancialAssistance :=
  { complainantLacksMeansAtTimeServiceRequired := True
    respondentLacksMeansAtTimeServiceRequired := False
    courtConsidersProofItRequires := False
    courtSatisfiedPartyLacksMeans := False
    serviceCostsIdentified := False
    financialAssistanceOrderMade := False
    courtOrdersStateToPayServiceCosts := False
    witnessFinancialAssistanceInIssue := False
    witnessAssistanceGovernedByMagistratesCourtsAct := False }

example : Regulation34Compliant regulation34NoOrderDespiteEligibility := by
  simp [Regulation34Compliant, regulation34NoOrderDespiteEligibility]

def regulation34ComplainantOnlyOrder : Regulation34FinancialAssistance :=
  { complainantLacksMeansAtTimeServiceRequired := True
    respondentLacksMeansAtTimeServiceRequired := False
    courtConsidersProofItRequires := True
    courtSatisfiedPartyLacksMeans := True
    serviceCostsIdentified := True
    financialAssistanceOrderMade := True
    courtOrdersStateToPayServiceCosts := True
    witnessFinancialAssistanceInIssue := False
    witnessAssistanceGovernedByMagistratesCourtsAct := False }

example : Regulation34Compliant regulation34ComplainantOnlyOrder := by
  simp [Regulation34Compliant, regulation34ComplainantOnlyOrder]

def regulation34RespondentOnlyOrder : Regulation34FinancialAssistance :=
  { regulation34ComplainantOnlyOrder with
      complainantLacksMeansAtTimeServiceRequired := False
      respondentLacksMeansAtTimeServiceRequired := True }

example : Regulation34Compliant regulation34RespondentOnlyOrder := by
  simp [Regulation34Compliant, regulation34RespondentOnlyOrder,
    regulation34ComplainantOnlyOrder]

def regulation34BothPartiesOrder : Regulation34FinancialAssistance :=
  { regulation34ComplainantOnlyOrder with
      respondentLacksMeansAtTimeServiceRequired := True }

example : Regulation34Compliant regulation34BothPartiesOrder := by
  simp [Regulation34Compliant, regulation34BothPartiesOrder,
    regulation34ComplainantOnlyOrder]

def regulation34OrderWithoutMeansFinding : Regulation34FinancialAssistance :=
  { regulation34ComplainantOnlyOrder with
      complainantLacksMeansAtTimeServiceRequired := False
      courtSatisfiedPartyLacksMeans := False }

example : ¬ Regulation34Compliant regulation34OrderWithoutMeansFinding := by
  simp [Regulation34Compliant, regulation34OrderWithoutMeansFinding,
    regulation34ComplainantOnlyOrder]

def regulation34WitnessAssistance : Regulation34FinancialAssistance :=
  { regulation34NoOrderDespiteEligibility with
      witnessFinancialAssistanceInIssue := True
      witnessAssistanceGovernedByMagistratesCourtsAct := True }

example : Regulation34Compliant regulation34WitnessAssistance := by
  simp [Regulation34Compliant, regulation34WitnessAssistance,
    regulation34NoOrderDespiteEligibility]

def regulation34WitnessRuleNotApplied : Regulation34FinancialAssistance :=
  { regulation34WitnessAssistance with
      witnessAssistanceGovernedByMagistratesCourtsAct := False }

example : ¬ Regulation34Compliant regulation34WitnessRuleNotApplied := by
  simp [Regulation34Compliant, regulation34WitnessRuleNotApplied,
    regulation34WitnessAssistance, regulation34NoOrderDespiteEligibility]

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




/-! ## Regulation 11 to Regulation 32 integrated service regressions -/

/-- A complete in-person Regulation 11 service event, with the intended
respondent preserved across the order, application, affidavit and return. -/
def regulation11To32ValidInPersonJoin : Regulation11To32ServiceJoin :=
  { interimOrderService := {
      orderCorrespondsSubstantiallyWithForm12 := True
      serviceMode := .inPerson
      certifiedOrderApplicationAndSupportingAffidavitServed := True
      serviceAsSoonAsPossible := True
      servedWithin24HoursIfInPerson := True
      serviceCompliesWithRegulation32 := True
      complainantNotifiedImmediatelyOfIssue := True
      complainantNoticeChannel := .telephonic
    }
    authority := {
      serviceMode := .inPerson
      specialHandServiceDocument := True
      actor := .sheriff
      otherwiseSpecifiedByActOrRegulations := False
      clerkServesByCertifiedCopyOrElectronicService := False
      certifiedCopyHandedToPersonServed := True
      documentForwardedRatherThanServed := False
      forwardedElectronicallyOrCertifiedCopyByHand := False
      resistanceEncounteredOrReasonablyAnticipated := False
      serverIsNotSapsMember := True
      policeAssistanceRequested := False
      partyRequiringServiceBearsServiceCosts := True
    }
    serviceReturn := {
      serviceOccurred := True
      returnOfServiceFiledByHandOrElectronically := True
      serviceDateAndTimeRecorded := True
      emailPhysicalAddressOrSocialMediaDestinationRecorded := True
      serviceWasByHand := True
      fullNamesAndAgeOfPersonServedRecorded := True
      personServedWasNotIntendedRecipient := False
      relationshipToIntendedRecipientRecorded := False
      nonServiceOccurred := False
      returnOfNonServiceStatesReason := False
      returnOfNonServiceStatesAttemptsMade := False
      returnFiledAsSoonAsPossible := True
      returnFiledWithin24HoursOfServiceOrAttempt := True
    }
    electronicProof := {
      electronicTransmissionUsed := False
      transmissionPermittedSubjectToSection13_1b := False
      faxOrOtherElectronicMediumUsed := False
      transmittedDocumentHasSameForceAsOriginal := False
      deliveryReportScreenshotOrFaxReportObtained := False
      returnOfServiceCompleted := False
      proofOfDeliveryAttachedToReturn := False
      electronicFilingUsed := False
      proofOfFilingKept := False
      deliveryReportAndReturnKeptAsProof := False
      documentServedElectronically := False
      electronicDocumentRegardedAsOriginalWithoutCertification := False
    }
    nonServiceAndAlternative := {
      handServiceRequired := False
      respondentCannotBeLocatedOrMovedToOtherServiceArea := False
      returnOfNonServiceStatesCannotLocateOrMoved := False
      clerkContactsPersonRequiringServiceForNewDetails := False
      newDetailsObtained := False
      clerkAmendsAddressOrDetails := False
      clerkSignsNextToAmendment := False
      clerkSendsDocumentToCorrectPoliceOrSheriffArea := False
      personCannotBeServedByAnyPermittedMeans := False
      clerkImmediatelyNotifiesPersonRequiringServiceForSubstitutedService := False
      alternativeServiceRequested := False
      requestCorrespondsSubstantiallyWithForm41 := False
      proposedServiceLikelihoodAssessment := {
        basis := {
          evidenceSourceIdentified := False
          factsAvailableAtDecision := False
          relevantFactorsConsidered := False
          reasonsRecorded := False
        }
        decisionMaker := .serviceRequester
        harmOrEventLikely := False
      }
      courtAuthorisesAlternativeService := False
      courtOrderCorrespondsSubstantiallyWithForm42 := False
    }
    amendedDocument := {
      amendedDocumentExists := False
      amendedDocumentListedInRegulation9 := False
      listedDocumentCapturedInIntegratedRepository := False
      amendedDocumentCaptured := False
      icmsInformationUpdated := False
      repositoryInformationUpdated := False
    }
    identityLink := {
      serviceEventIdentity := 700
      interimOrderServiceEventIdentity := 700
      applicationServiceEventIdentity := 700
      supportingAffidavitServiceEventIdentity := 700
      serviceReturnEventIdentity := 700
      electronicProofServiceEventIdentity := none
      intendedRespondentIdentityInOrder := 50
      intendedRespondentIdentityInApplication := 50
      intendedRespondentIdentityInSupportingAffidavit := 50
      intendedRespondentIdentityInReturn := 50
      actualPersonServedIdentity := 50
    }
  }

/-- A complete electronic Regulation 11 service event uses the electronic
authority, delivery proof and the same service-event identity. -/
def regulation11To32ValidElectronicJoin : Regulation11To32ServiceJoin :=
  { regulation11To32ValidInPersonJoin with
      interimOrderService := {
        regulation11To32ValidInPersonJoin.interimOrderService with
        serviceMode := .electronic
        servedWithin24HoursIfInPerson := False
      }
      authority := {
        regulation11To32ValidInPersonJoin.authority with
        serviceMode := .electronic
        specialHandServiceDocument := False
        actor := .clerkOfCourt
        clerkServesByCertifiedCopyOrElectronicService := True
        certifiedCopyHandedToPersonServed := False
        documentForwardedRatherThanServed := True
        forwardedElectronicallyOrCertifiedCopyByHand := True
        serverIsNotSapsMember := False
      }
      serviceReturn := {
        regulation11To32ValidInPersonJoin.serviceReturn with
        serviceWasByHand := False
        fullNamesAndAgeOfPersonServedRecorded := False
      }
      electronicProof := {
        electronicTransmissionUsed := True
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
        electronicDocumentRegardedAsOriginalWithoutCertification := True
      }
      identityLink := {
        regulation11To32ValidInPersonJoin.identityLink with
        serviceEventIdentity := 701
        interimOrderServiceEventIdentity := 701
        applicationServiceEventIdentity := 701
        supportingAffidavitServiceEventIdentity := 701
        serviceReturnEventIdentity := 701
        electronicProofServiceEventIdentity := some 701
      }
  }

example : Regulation11To32ServiceJoinCompliant
    regulation11To32ValidInPersonJoin := by
  simp [Regulation11To32ServiceJoinCompliant, Regulation11Compliant,
    Regulation32Compliant, Regulation32AuthorityCompliant,
    Regulation32ReturnCompliant, Regulation32ElectronicCompliant,
    Regulation32NonServiceCompliant, Regulation32AmendedDocumentCompliant,
    Regulation11To32ServiceIdentityLinked, IsRegulation32HandServiceActor,
    regulation11To32ValidInPersonJoin]

example : Regulation11To32ServiceJoinCompliant
    regulation11To32ValidElectronicJoin := by
  simp [Regulation11To32ServiceJoinCompliant, Regulation11Compliant,
    Regulation32Compliant, Regulation32AuthorityCompliant,
    Regulation32ReturnCompliant, Regulation32ElectronicCompliant,
    Regulation32NonServiceCompliant, Regulation32AmendedDocumentCompliant,
    Regulation11To32ServiceIdentityLinked, IsRegulation32HandServiceActor,
    regulation11To32ValidElectronicJoin, regulation11To32ValidInPersonJoin]

def regulation11To32WrongSupportingAffidavitRespondent : Regulation11To32ServiceJoin :=
  { regulation11To32ValidInPersonJoin with
      identityLink := {
        regulation11To32ValidInPersonJoin.identityLink with
        intendedRespondentIdentityInSupportingAffidavit := 51
      } }

example : ¬ Regulation11To32ServiceJoinCompliant
    regulation11To32WrongSupportingAffidavitRespondent := by
  simp [Regulation11To32ServiceJoinCompliant, Regulation11Compliant,
    Regulation32Compliant, Regulation32AuthorityCompliant,
    Regulation32ReturnCompliant, Regulation32ElectronicCompliant,
    Regulation32NonServiceCompliant, Regulation32AmendedDocumentCompliant,
    Regulation11To32ServiceIdentityLinked, IsRegulation32HandServiceActor,
    regulation11To32WrongSupportingAffidavitRespondent,
    regulation11To32ValidInPersonJoin]

def regulation11To32WrongServiceMode : Regulation11To32ServiceJoin :=
  { regulation11To32ValidInPersonJoin with
      authority := {
        regulation11To32ValidInPersonJoin.authority with
        serviceMode := .electronic
      } }

example : ¬ Regulation11To32ServiceJoinCompliant
    regulation11To32WrongServiceMode := by
  simp [Regulation11To32ServiceJoinCompliant, Regulation11Compliant,
    Regulation32Compliant, Regulation32AuthorityCompliant,
    Regulation32ReturnCompliant, Regulation32ElectronicCompliant,
    Regulation32NonServiceCompliant, Regulation32AmendedDocumentCompliant,
    Regulation11To32ServiceIdentityLinked, IsRegulation32HandServiceActor,
    regulation11To32WrongServiceMode, regulation11To32ValidInPersonJoin]

def regulation11To32WrongActualRecipient : Regulation11To32ServiceJoin :=
  { regulation11To32ValidInPersonJoin with
      identityLink := {
        regulation11To32ValidInPersonJoin.identityLink with
        actualPersonServedIdentity := 51
      } }

example : ¬ Regulation11To32ServiceJoinCompliant
    regulation11To32WrongActualRecipient := by
  simp [Regulation11To32ServiceJoinCompliant, Regulation11Compliant,
    Regulation32Compliant, Regulation32AuthorityCompliant,
    Regulation32ReturnCompliant, Regulation32ElectronicCompliant,
    Regulation32NonServiceCompliant, Regulation32AmendedDocumentCompliant,
    Regulation11To32ServiceIdentityLinked, IsRegulation32HandServiceActor,
    regulation11To32WrongActualRecipient, regulation11To32ValidInPersonJoin]

example (j : Regulation11To32ServiceJoin)
    (h : Regulation11To32ServiceJoinCompliant j) :
    j.identityLink.intendedRespondentIdentityInOrder =
      j.identityLink.intendedRespondentIdentityInReturn :=
  regulation11_to_regulation32_preserves_respondent_identity j h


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

/-- Radio-control contact details are not a universal station duty:
the obligation applies when the station belongs to a multi-station area. -/
example :
    NIStationCommanderOperationalControlsCompliant
      { supportDirectoryReviewedAtLeastEverySixMonths := True
        directoryCopiesAvailableInCSCAndPatrolVehicles := True
        localStationOrdersIssued := True
        multiStationRadioControlAreaExists := False
        radioControlRoomGivenRelevantContactDetails := False
        membersReceiveRegularDomesticViolenceTraining := True } ∧
    NIStationCommanderOperationalControlsCompliant
      { supportDirectoryReviewedAtLeastEverySixMonths := True
        directoryCopiesAvailableInCSCAndPatrolVehicles := True
        localStationOrdersIssued := True
        multiStationRadioControlAreaExists := True
        radioControlRoomGivenRelevantContactDetails := True
        membersReceiveRegularDomesticViolenceTraining := True } ∧
    ¬ NIStationCommanderOperationalControlsCompliant
      { supportDirectoryReviewedAtLeastEverySixMonths := True
        directoryCopiesAvailableInCSCAndPatrolVehicles := True
        localStationOrdersIssued := True
        multiStationRadioControlAreaExists := True
        radioControlRoomGivenRelevantContactDetails := False
        membersReceiveRegularDomesticViolenceTraining := True } := by
  constructor
  · simp [NIStationCommanderOperationalControlsCompliant]
  constructor <;> simp [NIStationCommanderOperationalControlsCompliant]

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
        endeavourMadeToObtainSufficientIncidentInformation := True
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
        incidentReportedToService := True
        personTurnedAway := False } := by
  simp [NIComplaintIntakeDispatchCompliant]

/-- Dispatch cannot be treated as compliant if the receiving official makes
no endeavour to obtain the information needed for the response. -/
example :
    ¬ NIComplaintIntakeDispatchCompliant
      { telephoneReportByComplainantOrOtherPerson := True
        inPersonReportByOtherThanComplainantAtCSC := False
        endeavourMadeToObtainSufficientIncidentInformation := False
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
        incidentReportedToService := True
        personTurnedAway := False } := by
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

/-! ## National Instruction topic 9(2)(a) assistance trigger regression -/

/-- The member must render assistance reasonably required by the circumstances;
where none is reasonably required, the absence of additional assistance is
not itself non-compliance. -/
example :
    NIMemberSceneAttendanceCompliant
      { memberAttendsScene := True,
        dangerAssessmentMade := True,
        reasonableStepsToSecureScene := True,
        reasonableStepsToProtectComplainant := True,
        sceneSecured := True,
        assistanceReasonablyRequired := False,
        reasonableAssistanceRendered := False,
        form1ReasonablyPossible := False,
        form1HandedAndExplained := False,
        shelterAssistanceOrArrangements := True,
        medicalTreatmentAssistanceOrArrangements := True,
        incidentInvestigated := True,
        allAvailableEvidenceForAnyOffenceGathered := True } ∧
    NIMemberSceneAttendanceCompliant
      { memberAttendsScene := True,
        dangerAssessmentMade := True,
        reasonableStepsToSecureScene := True,
        reasonableStepsToProtectComplainant := True,
        sceneSecured := True,
        assistanceReasonablyRequired := True,
        reasonableAssistanceRendered := True,
        form1ReasonablyPossible := True,
        form1HandedAndExplained := True,
        shelterAssistanceOrArrangements := True,
        medicalTreatmentAssistanceOrArrangements := True,
        incidentInvestigated := True,
        allAvailableEvidenceForAnyOffenceGathered := True } ∧
    ¬ NIMemberSceneAttendanceCompliant
      { memberAttendsScene := True,
        dangerAssessmentMade := True,
        reasonableStepsToSecureScene := True,
        reasonableStepsToProtectComplainant := True,
        sceneSecured := True,
        assistanceReasonablyRequired := True,
        reasonableAssistanceRendered := False,
        form1ReasonablyPossible := False,
        form1HandedAndExplained := False,
        shelterAssistanceOrArrangements := True,
        medicalTreatmentAssistanceOrArrangements := True,
        incidentInvestigated := True,
        allAvailableEvidenceForAnyOffenceGathered := True } := by
  constructor
  · simp [NIMemberSceneAttendanceCompliant]
  constructor
  · simp [NIMemberSceneAttendanceCompliant]
  · simp [NIMemberSceneAttendanceCompliant]

private def niUnsupportedEvidenceBasis : OpenTexturedEvidenceBasis :=
  { evidenceSourceIdentified := False, factsAvailableAtDecision := False,
    relevantFactorsConsidered := False, reasonsRecorded := False }

private def niSupportedEvidenceBasis : OpenTexturedEvidenceBasis :=
  { evidenceSourceIdentified := True, factsAvailableAtDecision := True,
    relevantFactorsConsidered := True, reasonsRecorded := True }

private def niUnsupportedSourceEvidenceBasis : OpenTexturedEvidenceBasis :=
  { evidenceSourceIdentified := False, factsAvailableAtDecision := True,
    relevantFactorsConsidered := True, reasonsRecorded := True }

private def niArticleGroundOffence : NIChapter2ArticleGrounds :=
  { articleConcernedInOffence := True, articleMayAffordEvidence := False,
    articleIntendedForOffence := False,
    firearmOrAmmunitionWithPersonWhoseConditionCausesIncapacityOrDanger := False }

private def niArticleGroundCondition : NIChapter2ArticleGrounds :=
  { articleConcernedInOffence := False, articleMayAffordEvidence := False,
    articleIntendedForOffence := False,
    firearmOrAmmunitionWithPersonWhoseConditionCausesIncapacityOrDanger := True }

private def niNoArticleGround : NIChapter2ArticleGrounds :=
  { articleConcernedInOffence := False, articleMayAffordEvidence := False,
    articleIntendedForOffence := False,
    firearmOrAmmunitionWithPersonWhoseConditionCausesIncapacityOrDanger := False }

/-! ## National Instruction topic 10(2): private-premises entry and force boundaries -/

/-- The paragraph 10(2) power is permissive: its availability does not
compel entry. -/
example :
    NIPrivatePremisesEntryCompliant
      { informationOfViolentOffenceAgainstComplainant := False,
        reasonableSuspicionAssessment := {
          basis := niUnsupportedEvidenceBasis,
          decisionMaker := .sapsMember, reasonableSuspicionFound := False },
        personWhoMayFurnishInformationInPrivateResidence := False,
        entryWithoutWarrantUnderParagraph10_2 := False,
        entryForInterrogationAndStatementOnly := False,
        audibleDemandForAdmission := False, purposeOfEntryAnnounced := False,
        occupierRefusesAdmission := False, forceUsed := False,
        forceNecessityAssessment := {
          basis := niUnsupportedEvidenceBasis,
          decisionMaker := .sapsMember, necessityDetermined := False } } := by
  simp [NIPrivatePremisesEntryCompliant]

/-- Entry requires both source gateways, a supported reasonable-suspicion
assessment attributed to the SAPS member, the restricted purpose, and the
audible demand/notice. Force additionally requires refusal and a supported
member-determined necessity assessment. -/
example :
    NIPrivatePremisesEntryCompliant
      { informationOfViolentOffenceAgainstComplainant := True,
        reasonableSuspicionAssessment := {
          basis := niSupportedEvidenceBasis,
          decisionMaker := .sapsMember, reasonableSuspicionFound := True },
        personWhoMayFurnishInformationInPrivateResidence := True,
        entryWithoutWarrantUnderParagraph10_2 := True,
        entryForInterrogationAndStatementOnly := True,
        audibleDemandForAdmission := True, purposeOfEntryAnnounced := True,
        occupierRefusesAdmission := True, forceUsed := True,
        forceNecessityAssessment := {
          basis := niSupportedEvidenceBasis,
          decisionMaker := .sapsMember, necessityDetermined := True } } := by
  simp [NIPrivatePremisesEntryCompliant, NIParagraph10_2EntryPowerAvailable,
    ReasonableSuspicionAssessment.Valid, ReasonableSuspicionAssessment.Determined,
    OpenTexturedEvidenceBasis.Supported, NecessityAssessment.Valid,
    NecessityAssessment.Determined, niUnsupportedEvidenceBasis,
    niSupportedEvidenceBasis, niUnsupportedSourceEvidenceBasis]

/-- A bare subjective assertion of suspicion, unsupported by identified
evidence and available facts, does not authorise no-warrant entry. -/
example :
    ¬ NIParagraph10_2EntryPowerAvailable
      { informationOfViolentOffenceAgainstComplainant := True,
        reasonableSuspicionAssessment := {
          basis := niUnsupportedSourceEvidenceBasis,
          decisionMaker := .sapsMember, reasonableSuspicionFound := True },
        personWhoMayFurnishInformationInPrivateResidence := True,
        entryWithoutWarrantUnderParagraph10_2 := False,
        entryForInterrogationAndStatementOnly := False,
        audibleDemandForAdmission := False, purposeOfEntryAnnounced := False,
        occupierRefusesAdmission := False, forceUsed := False,
        forceNecessityAssessment := {
          basis := niSupportedEvidenceBasis,
          decisionMaker := .sapsMember, necessityDetermined := True } } := by
  simp [NIParagraph10_2EntryPowerAvailable, ReasonableSuspicionAssessment.Valid,
    ReasonableSuspicionAssessment.Determined, OpenTexturedEvidenceBasis.Supported, niUnsupportedEvidenceBasis, niSupportedEvidenceBasis, niUnsupportedSourceEvidenceBasis]

/-- Force after refusal still needs a supported necessity assessment; a
member's unsupported conclusion does not suffice. -/
example :
    ¬ NIPrivatePremisesEntryCompliant
      { informationOfViolentOffenceAgainstComplainant := True,
        reasonableSuspicionAssessment := {
          basis := niSupportedEvidenceBasis,
          decisionMaker := .sapsMember, reasonableSuspicionFound := True },
        personWhoMayFurnishInformationInPrivateResidence := True,
        entryWithoutWarrantUnderParagraph10_2 := True,
        entryForInterrogationAndStatementOnly := True,
        audibleDemandForAdmission := True, purposeOfEntryAnnounced := True,
        occupierRefusesAdmission := True, forceUsed := True,
        forceNecessityAssessment := {
          basis := niUnsupportedSourceEvidenceBasis,
          decisionMaker := .sapsMember, necessityDetermined := True } } := by
  simp [NIPrivatePremisesEntryCompliant, NIParagraph10_2EntryPowerAvailable,
    ReasonableSuspicionAssessment.Valid, ReasonableSuspicionAssessment.Determined,
    OpenTexturedEvidenceBasis.Supported, NecessityAssessment.Valid,
    NecessityAssessment.Determined, niUnsupportedEvidenceBasis,
    niSupportedEvidenceBasis, niUnsupportedSourceEvidenceBasis]


/-! ## National Instruction topic 10(3): arrest thresholds and statutory cross-reference -/

/-- The Instruction's suspicion wording for mandatory arrest is not
substituted for the Act s 3(2) reasonable-grounds-belief requirement. -/
example :
    ¬ DVASection3_2ArrestRequired
      { memberAttendsScene := True,
        personIsOrWasInDomesticRelationship := True,
        actOfDomesticViolence := True,
        offenceConstitutesOffenceInLaw := True,
        offenceAgainstComplainant := True,
        respondentAtScene := True,
        reasonableSuspicionAssessment := {
          basis := niSupportedEvidenceBasis,
          decisionMaker := .sapsMember, reasonableSuspicionFound := True },
        statutoryReasonableBeliefAssessment := {
          basis := niUnsupportedSourceEvidenceBasis,
          decisionMaker := .sapsMember, reasonableBeliefFound := True },
        offenceContainsElementOfViolence := True,
        moreThanOneRespondentSuspected := False,
        respondentArrestedWithoutWarrant := False,
        allSuspectedRespondentsArrested := False,
        sceneSecured := True, separationNecessary := False,
        complainantAndRespondentSeparated := False } := by
  simp [DVASection3_2ArrestRequired, ReasonableBeliefAssessment.Valid,
    ReasonableBeliefAssessment.Determined, OpenTexturedEvidenceBasis.Supported, niUnsupportedEvidenceBasis, niSupportedEvidenceBasis, niUnsupportedSourceEvidenceBasis]

/-- Even where the Instruction's paragraph 10(3)(b) description is met,
the discretionary statutory power is not available unless the Act's
attend-scene / domestic-violence-act / offence conditions are also met. -/
example :
    NIParagraph10_3bInstructionThreshold
      { memberAttendsScene := False,
        personIsOrWasInDomesticRelationship := True,
        actOfDomesticViolence := False,
        offenceConstitutesOffenceInLaw := True,
        offenceAgainstComplainant := True,
        respondentAtScene := False,
        reasonableSuspicionAssessment := {
          basis := niSupportedEvidenceBasis,
          decisionMaker := .sapsMember, reasonableSuspicionFound := True },
        statutoryReasonableBeliefAssessment := {
          basis := niSupportedEvidenceBasis,
          decisionMaker := .sapsMember, reasonableBeliefFound := True },
        offenceContainsElementOfViolence := False,
        moreThanOneRespondentSuspected := False,
        respondentArrestedWithoutWarrant := False,
        allSuspectedRespondentsArrested := False,
        sceneSecured := True, separationNecessary := False,
        complainantAndRespondentSeparated := False } ∧
    ¬ NIParagraph10_3bDiscretionaryArrestAvailable
      { memberAttendsScene := False,
        personIsOrWasInDomesticRelationship := True,
        actOfDomesticViolence := False,
        offenceConstitutesOffenceInLaw := True,
        offenceAgainstComplainant := True,
        respondentAtScene := False,
        reasonableSuspicionAssessment := {
          basis := niSupportedEvidenceBasis,
          decisionMaker := .sapsMember, reasonableSuspicionFound := True },
        statutoryReasonableBeliefAssessment := {
          basis := niSupportedEvidenceBasis,
          decisionMaker := .sapsMember, reasonableBeliefFound := True },
        offenceContainsElementOfViolence := False,
        moreThanOneRespondentSuspected := False,
        respondentArrestedWithoutWarrant := False,
        allSuspectedRespondentsArrested := False,
        sceneSecured := True, separationNecessary := False,
        complainantAndRespondentSeparated := False } := by
  constructor
  · simp [NIParagraph10_3bInstructionThreshold,
      ReasonableSuspicionAssessment.Valid, ReasonableSuspicionAssessment.Determined,
      OpenTexturedEvidenceBasis.Supported, niUnsupportedEvidenceBasis, niSupportedEvidenceBasis, niUnsupportedSourceEvidenceBasis]
  · simp [NIParagraph10_3bDiscretionaryArrestAvailable,
      DVASection3_1ArrestPowerAvailable]

/-- If the member reasonably suspects the violent domestic-violence offence
and separately holds a supported reasonable-grounds belief, the statutory
mandatory threshold is met. -/
example :
    DVASection3_2ArrestRequired
      { memberAttendsScene := True,
        personIsOrWasInDomesticRelationship := True,
        actOfDomesticViolence := True,
        offenceConstitutesOffenceInLaw := True,
        offenceAgainstComplainant := True,
        respondentAtScene := True,
        reasonableSuspicionAssessment := {
          basis := niSupportedEvidenceBasis,
          decisionMaker := .sapsMember, reasonableSuspicionFound := True },
        statutoryReasonableBeliefAssessment := {
          basis := niSupportedEvidenceBasis,
          decisionMaker := .sapsMember, reasonableBeliefFound := True },
        offenceContainsElementOfViolence := True,
        moreThanOneRespondentSuspected := True,
        respondentArrestedWithoutWarrant := True,
        allSuspectedRespondentsArrested := True,
        sceneSecured := True, separationNecessary := False,
        complainantAndRespondentSeparated := False } := by
  simp [DVASection3_2ArrestRequired, ReasonableBeliefAssessment.Valid,
    ReasonableBeliefAssessment.Determined, OpenTexturedEvidenceBasis.Supported, niUnsupportedEvidenceBasis, niSupportedEvidenceBasis, niUnsupportedSourceEvidenceBasis]

/-! ## National Instruction topic 10(4): Firearms Control Act s 110 and CPA Chapter 2 -/

/-- A member's topic 10(4) reason-to-believe grounds do not displace CPA
s 22: absent consent, warrant grounds and urgency must both be present. -/
example :
    ¬ NIChapter2WarrantlessSearchAssessment.Available
      { articleWithinFirearmsControlAct110_1Scope := True,
        articleGrounds := niArticleGroundOffence,
        consentToSearchAndSeizure := False,
        reasonableGroundsWarrantWouldIssue := True,
        delayWouldDefeatObjectOfSearch := False } := by
  simp [NIChapter2WarrantlessSearchAssessment.Available, NIChapter2ArticleGrounds.Satisfied, niArticleGroundOffence, niArticleGroundCondition, niNoArticleGround]

example :
    NIChapter2WarrantlessSearchAssessment.Available
      { articleWithinFirearmsControlAct110_1Scope := True,
        articleGrounds := niArticleGroundOffence,
        consentToSearchAndSeizure := False,
        reasonableGroundsWarrantWouldIssue := True,
        delayWouldDefeatObjectOfSearch := True } := by
  simp [NIChapter2WarrantlessSearchAssessment.Available, NIChapter2ArticleGrounds.Satisfied, niArticleGroundOffence, niArticleGroundCondition, niNoArticleGround]

example :
    NIChapter2WarrantlessSearchAssessment.Available
      { articleWithinFirearmsControlAct110_1Scope := True,
        articleGrounds := niArticleGroundCondition,
        consentToSearchAndSeizure := True,
        reasonableGroundsWarrantWouldIssue := False,
        delayWouldDefeatObjectOfSearch := False } := by
  simp [NIChapter2WarrantlessSearchAssessment.Available, NIChapter2ArticleGrounds.Satisfied, niArticleGroundOffence, niArticleGroundCondition, niNoArticleGround]

/-- CPA s 27 permits the demand proviso to be omitted only on the stated
destruction/disposal ground; necessity of force remains mandatory. -/
example :
    NIChapter2ForceAssessment.Compliant
      { forceUsedAgainstResistance := True,
        forceReasonablyNecessary := True,
        audibleDemandAndPurposeNotice := False,
        reasonableGroundsArticleMayBeDestroyedOrDisposed := True } := by
  simp [NIChapter2ForceAssessment.Compliant]

example :
    ¬ NIChapter2ForceAssessment.Compliant
      { forceUsedAgainstResistance := True,
        forceReasonablyNecessary := True,
        audibleDemandAndPurposeNotice := False,
        reasonableGroundsArticleMayBeDestroyedOrDisposed := False } := by
  simp [NIChapter2ForceAssessment.Compliant]

example :
    ¬ NIChapter2ForceAssessment.Compliant
      { forceUsedAgainstResistance := True,
        forceReasonablyNecessary := False,
        audibleDemandAndPurposeNotice := True,
        reasonableGroundsArticleMayBeDestroyedOrDisposed := False } := by
  simp [NIChapter2ForceAssessment.Compliant]

/-- A no-warrant topic 10(4) action must have a valid CPA s 22
warrantless-search basis or a valid CPA s 25 premises-entry basis. The
two gateways remain distinct and the latter applies only where entry is
actually attempted. -/
theorem ni_topic10_4_warrantless_action_requires_chapter2_route
    (f : NIIncidentWeaponSeizureFacts)
    (h : NIIncidentWeaponSeizureCompliant f)
    (hAction : f.searchWithoutWarrant ∨ f.seizureWithoutWarrant) :
    f.chapter2WarrantlessSearchAssessment.Available ∨
      f.chapter2PremisesEntryAssessment.WarrantlessAuthorityAvailable :=
  (h.1 hAction).2.2

/-- Any force used in a topic 10(4) search must meet the imported CPA s 27
necessity and demand/exception rules. -/
theorem ni_topic10_4_force_must_comply_with_cpa_section27
    (f : NIIncidentWeaponSeizureFacts)
    (h : NIIncidentWeaponSeizureCompliant f) :
    f.chapter2ForceAssessment.Compliant := h.2.2.1


/-- Consent does not remove the requirement that the article be within
the Firearms Control Act s 110(1) list and satisfy a CPA s 20 ground. -/
example :
    ¬ NIChapter2WarrantlessSearchAssessment.Available
      { articleWithinFirearmsControlAct110_1Scope := False,
        articleGrounds := niNoArticleGround,
        consentToSearchAndSeizure := True,
        reasonableGroundsWarrantWouldIssue := False,
        delayWouldDefeatObjectOfSearch := False } := by
  simp [NIChapter2WarrantlessSearchAssessment.Available,
    NIChapter2ArticleGrounds.Satisfied, niArticleGroundOffence, niArticleGroundCondition, niNoArticleGround]

/-- A firearm/ammunition article within the statutory list may meet the
additional s 20(d) ground only where the person's physical or mental
condition causes incapacity or danger. -/
example :
    NIChapter2WarrantlessSearchAssessment.Available
      { articleWithinFirearmsControlAct110_1Scope := True,
        articleGrounds := niArticleGroundCondition,
        consentToSearchAndSeizure := True,
        reasonableGroundsWarrantWouldIssue := False,
        delayWouldDefeatObjectOfSearch := False } := by
  simp [NIChapter2WarrantlessSearchAssessment.Available,
    NIChapter2ArticleGrounds.Satisfied, niArticleGroundOffence, niArticleGroundCondition, niNoArticleGround]

/-- The Instruction's lower suspicion formulation can be present without
the statutory s 3(2) belief threshold. This is recorded as a source conflict,
not converted into a lawful mandatory-arrest power. -/
example :
    NIParagraph10_3cInstructionStatutoryConflict
      { memberAttendsScene := True,
        personIsOrWasInDomesticRelationship := True,
        actOfDomesticViolence := True,
        offenceConstitutesOffenceInLaw := True,
        offenceAgainstComplainant := True,
        respondentAtScene := True,
        reasonableSuspicionAssessment := {
          basis := niSupportedEvidenceBasis,
          decisionMaker := .sapsMember, reasonableSuspicionFound := True },
        statutoryReasonableBeliefAssessment := {
          basis := niUnsupportedSourceEvidenceBasis,
          decisionMaker := .sapsMember, reasonableBeliefFound := True },
        offenceContainsElementOfViolence := True,
        moreThanOneRespondentSuspected := False,
        respondentArrestedWithoutWarrant := False,
        allSuspectedRespondentsArrested := False,
        sceneSecured := True, separationNecessary := False,
        complainantAndRespondentSeparated := False } := by
  simp [NIParagraph10_3cInstructionStatutoryConflict,
    NIParagraph10_3cInstructionThreshold, DVASection3_2ArrestRequired,
    ReasonableSuspicionAssessment.Valid, ReasonableSuspicionAssessment.Determined,
    ReasonableBeliefAssessment.Valid, ReasonableBeliefAssessment.Determined,
    OpenTexturedEvidenceBasis.Supported, niUnsupportedEvidenceBasis, niSupportedEvidenceBasis, niUnsupportedSourceEvidenceBasis]

/-- The Act's s 3(2) mandatory threshold is independently met by the
supported reasonable-grounds belief; the Instruction's suspicion field is
not a substitute or an additional statutory jurisdictional fact. -/
example :
    DVASection3_2ArrestRequired
      { memberAttendsScene := True,
        personIsOrWasInDomesticRelationship := True,
        actOfDomesticViolence := True,
        offenceConstitutesOffenceInLaw := True,
        offenceAgainstComplainant := True,
        respondentAtScene := True,
        reasonableSuspicionAssessment := {
          basis := niUnsupportedEvidenceBasis,
          decisionMaker := .sapsMember, reasonableSuspicionFound := False },
        statutoryReasonableBeliefAssessment := {
          basis := niSupportedEvidenceBasis,
          decisionMaker := .sapsMember, reasonableBeliefFound := True },
        offenceContainsElementOfViolence := True,
        moreThanOneRespondentSuspected := False,
        respondentArrestedWithoutWarrant := False,
        allSuspectedRespondentsArrested := False,
        sceneSecured := True, separationNecessary := False,
        complainantAndRespondentSeparated := False } := by
  simp [DVASection3_2ArrestRequired, ReasonableBeliefAssessment.Valid,
    ReasonableBeliefAssessment.Determined, OpenTexturedEvidenceBasis.Supported, niUnsupportedEvidenceBasis, niSupportedEvidenceBasis, niUnsupportedSourceEvidenceBasis]


/-- Each express Firearms Control Act s 102(1)(a)-(e) category is retained
as an independent purpose ground; the instruction's range is not silently
expanded to the separate paragraph (aA). -/
example :
    NISection102PurposeGrounds.Satisfied
      { finalDomesticViolenceProtectionOrder := False,
        intentionToKillOrInjureByFirearmOrDangerousWeapon := False,
        possessionNotInInterestsDueToConditionViolenceOrSubstance := False,
        failureToTakePrescribedFirearmSafekeepingSteps := True,
        falseOrMisleadingInformationProvidedUnderFirearmsControlAct := False } := by
  simp [NISection102PurposeGrounds.Satisfied]

example :
    ¬ NISection102PurposeGrounds.Satisfied
      { finalDomesticViolenceProtectionOrder := False,
        intentionToKillOrInjureByFirearmOrDangerousWeapon := False,
        possessionNotInInterestsDueToConditionViolenceOrSubstance := False,
        failureToTakePrescribedFirearmSafekeepingSteps := False,
        falseOrMisleadingInformationProvidedUnderFirearmsControlAct := False } := by
  simp [NISection102PurposeGrounds.Satisfied]


/-! ## Section 1: physical and economic abuse qualification -/

/-- Physical violence is complainant-directed and has no substance-consent
condition. -/
example : PhysicalAbuseQualifies
    { mechanism := .physicalViolence,
      directedAtComplainant := True,
      substanceClass := none,
      substanceAdministrationWithoutConsent := False } := by
  simp [PhysicalAbuseQualifies]

/-- A mechanism directed away from the complainant does not qualify. -/
example : ¬ PhysicalAbuseQualifies
    { mechanism := .physicalViolence,
      directedAtComplainant := False,
      substanceClass := none,
      substanceAdministrationWithoutConsent := True } := by
  simp [PhysicalAbuseQualifies]

/-- Attempted administration of a defined drug without consent qualifies. -/
example : PhysicalAbuseQualifies
    { mechanism := .attemptedAdministration,
      directedAtComplainant := True,
      substanceClass := some .drugDefinedByDrugsAndDrugTraffickingAct,
      substanceAdministrationWithoutConsent := True } := by
  simp [PhysicalAbuseQualifies]

/-- A scheduled substance route is represented only with its statutory
effect-or-harm qualification and absence of consent. -/
example : PhysicalAbuseQualifies
    { mechanism := .threatenedAdministration,
      directedAtComplainant := True,
      substanceClass := some .scheduledSubstanceAffectingJudgementOrHarmful,
      substanceAdministrationWithoutConsent := True } := by
  simp [PhysicalAbuseQualifies]

/-- Substance administration with consent does not satisfy the definition. -/
example : ¬ PhysicalAbuseQualifies
    { mechanism := .threatenedAdministration,
      directedAtComplainant := True,
      substanceClass := some .harmfulChemicalOrOtherSubstance,
      substanceAdministrationWithoutConsent := False } := by
  simp [PhysicalAbuseQualifies]

/-- A substance-administration route without a qualifying substance class
is insufficient even where consent is absent. -/
example : ¬ PhysicalAbuseQualifies
    { mechanism := .nonConsensualHarmfulSubstanceAdministration,
      directedAtComplainant := True,
      substanceClass := none,
      substanceAdministrationWithoutConsent := True } := by
  simp [PhysicalAbuseQualifies]

/-- Deprivation qualifies through legal entitlement. -/
example : EconomicAbuseQualifies
    { mechanism := .deprivationOfLegallyDueOrNecessaryResources,
      deprivationOfResourcesOccurred := True,
      resourcesLegallyDueUnderLaw := True,
      resourcesRequiredOutOfNecessity := False,
      disposalOfHouseholdEffectsOccurred := False,
      disposalOfOtherPropertyInWhichComplainantHasInterestOccurred := False,
      disposalWithoutComplainantPermission := False,
      useOfComplainantFinancialResourcesOccurred := False,
      useWithoutComplainantPermission := False,
      coercedRelinquishmentOfAssetOrIncomeControl := False,
      coercedSignatureOfFinancialManagementDocument := False } := by
  simp [EconomicAbuseQualifies]

/-- Deprivation also qualifies through necessity without legal entitlement. -/
example : EconomicAbuseQualifies
    { mechanism := .deprivationOfLegallyDueOrNecessaryResources,
      deprivationOfResourcesOccurred := True,
      resourcesLegallyDueUnderLaw := False,
      resourcesRequiredOutOfNecessity := True,
      disposalOfHouseholdEffectsOccurred := False,
      disposalOfOtherPropertyInWhichComplainantHasInterestOccurred := False,
      disposalWithoutComplainantPermission := False,
      useOfComplainantFinancialResourcesOccurred := False,
      useWithoutComplainantPermission := False,
      coercedRelinquishmentOfAssetOrIncomeControl := False,
      coercedSignatureOfFinancialManagementDocument := False } := by
  simp [EconomicAbuseQualifies]

/-- Deprivation without either statutory resource basis is insufficient. -/
example : ¬ EconomicAbuseQualifies
    { mechanism := .deprivationOfLegallyDueOrNecessaryResources,
      deprivationOfResourcesOccurred := True,
      resourcesLegallyDueUnderLaw := False,
      resourcesRequiredOutOfNecessity := False,
      disposalOfHouseholdEffectsOccurred := False,
      disposalOfOtherPropertyInWhichComplainantHasInterestOccurred := False,
      disposalWithoutComplainantPermission := False,
      useOfComplainantFinancialResourcesOccurred := False,
      useWithoutComplainantPermission := False,
      coercedRelinquishmentOfAssetOrIncomeControl := False,
      coercedSignatureOfFinancialManagementDocument := False } := by
  simp [EconomicAbuseQualifies]

/-- Disposal of household effects without permission is a qualifying route. -/
example : EconomicAbuseQualifies
    { mechanism := .unauthorisedDisposalOfHouseholdEffectsOrOtherPropertyInterest,
      deprivationOfResourcesOccurred := False,
      resourcesLegallyDueUnderLaw := False,
      resourcesRequiredOutOfNecessity := False,
      disposalOfHouseholdEffectsOccurred := True,
      disposalOfOtherPropertyInWhichComplainantHasInterestOccurred := False,
      disposalWithoutComplainantPermission := True,
      useOfComplainantFinancialResourcesOccurred := False,
      useWithoutComplainantPermission := False,
      coercedRelinquishmentOfAssetOrIncomeControl := False,
      coercedSignatureOfFinancialManagementDocument := False } := by
  simp [EconomicAbuseQualifies]

/-- Disposal of other property requires the complainant's property interest. -/
example : EconomicAbuseQualifies
    { mechanism := .unauthorisedDisposalOfHouseholdEffectsOrOtherPropertyInterest,
      deprivationOfResourcesOccurred := False,
      resourcesLegallyDueUnderLaw := False,
      resourcesRequiredOutOfNecessity := False,
      disposalOfHouseholdEffectsOccurred := False,
      disposalOfOtherPropertyInWhichComplainantHasInterestOccurred := True,
      disposalWithoutComplainantPermission := True,
      useOfComplainantFinancialResourcesOccurred := False,
      useWithoutComplainantPermission := False,
      coercedRelinquishmentOfAssetOrIncomeControl := False,
      coercedSignatureOfFinancialManagementDocument := False } := by
  simp [EconomicAbuseQualifies]

/-- Disposal with permission does not satisfy the statutory limb. -/
example : ¬ EconomicAbuseQualifies
    { mechanism := .unauthorisedDisposalOfHouseholdEffectsOrOtherPropertyInterest,
      deprivationOfResourcesOccurred := False,
      resourcesLegallyDueUnderLaw := False,
      resourcesRequiredOutOfNecessity := False,
      disposalOfHouseholdEffectsOccurred := True,
      disposalOfOtherPropertyInWhichComplainantHasInterestOccurred := False,
      disposalWithoutComplainantPermission := False,
      useOfComplainantFinancialResourcesOccurred := False,
      useWithoutComplainantPermission := False,
      coercedRelinquishmentOfAssetOrIncomeControl := False,
      coercedSignatureOfFinancialManagementDocument := False } := by
  simp [EconomicAbuseQualifies]

/-- Unauthorised use of the complainant's financial resources is distinct
from disposal of property. -/
example : EconomicAbuseQualifies
    { mechanism := .unauthorisedUseOfFinancialResources,
      deprivationOfResourcesOccurred := False,
      resourcesLegallyDueUnderLaw := False,
      resourcesRequiredOutOfNecessity := False,
      disposalOfHouseholdEffectsOccurred := False,
      disposalOfOtherPropertyInWhichComplainantHasInterestOccurred := False,
      disposalWithoutComplainantPermission := False,
      useOfComplainantFinancialResourcesOccurred := True,
      useWithoutComplainantPermission := True,
      coercedRelinquishmentOfAssetOrIncomeControl := False,
      coercedSignatureOfFinancialManagementDocument := False } := by
  simp [EconomicAbuseQualifies]

/-- Coercion to relinquish asset or income control is its own alternative. -/
example : EconomicAbuseQualifies
    { mechanism := .coercionToRelinquishAssetOrIncomeControl,
      deprivationOfResourcesOccurred := False,
      resourcesLegallyDueUnderLaw := False,
      resourcesRequiredOutOfNecessity := False,
      disposalOfHouseholdEffectsOccurred := False,
      disposalOfOtherPropertyInWhichComplainantHasInterestOccurred := False,
      disposalWithoutComplainantPermission := False,
      useOfComplainantFinancialResourcesOccurred := False,
      useWithoutComplainantPermission := False,
      coercedRelinquishmentOfAssetOrIncomeControl := True,
      coercedSignatureOfFinancialManagementDocument := False } := by
  simp [EconomicAbuseQualifies]

/-- Coercion to sign a financial-management document is a separate route. -/
example : EconomicAbuseQualifies
    { mechanism := .coercionToSignFinancialManagementDocument,
      deprivationOfResourcesOccurred := False,
      resourcesLegallyDueUnderLaw := False,
      resourcesRequiredOutOfNecessity := False,
      disposalOfHouseholdEffectsOccurred := False,
      disposalOfOtherPropertyInWhichComplainantHasInterestOccurred := False,
      disposalWithoutComplainantPermission := False,
      useOfComplainantFinancialResourcesOccurred := False,
      useWithoutComplainantPermission := False,
      coercedRelinquishmentOfAssetOrIncomeControl := False,
      coercedSignatureOfFinancialManagementDocument := True } := by
  simp [EconomicAbuseQualifies]


/-! ## Section 1: harassment and spiritual-abuse qualification -/

/-- A compact false baseline keeps every mechanism's operative facts
explicit in each regression. -/
def harassmentBaseFacts : HarassmentFacts :=
  { mechanism := .followingWatchingStalkingPursuingAccosting
    target := .complainant
    complainantIdentity := 10
    relatedPersonEvidence := none
    followingOrLoiteringIsUnreasonable := False
    followingOrLoiteringInspiresBeliefOfHarmOrPropertyDamage := False
    repeatedElectronicContactOccurred := False
    contactByElectronicCommunicationsService := False
    repeatedSendingOrDeliveringOccurred := False
    objectsLeftWhereTheyMayBeFoundByOrBroughtToComplainantAttention := False
    unauthorisedAccessToComplainantCommunicationOccurred := False
    monitoringOrTrackingOfComplainantOccurred := False
    complainantConsentToMonitoringOrTracking := False
    entryIntoQualifyingJointResidenceAreaOrOtherPropertyOccurred := False
    entryWithoutComplainantPermission := False
    propertyInterferenceOccurred := False
    propertyIsExclusivelyUsedOrPossessedByComplainant := False
    propertyInterferenceIsUnreasonable := False
    communicationDisclosedToOrCausedToBeReceivedByComplainant := False
    communicationMadeAvailableToAnotherPersonConcerningComplainant := False
    disclosureEffect := none }

/-- The Gazette retains stalking within the following/watching mechanism.
A related-person target must be linked to the complainant; no repetition
condition is added because the former "repeatedly" qualifier is omitted. -/
example : HarassmentQualifies
    { harassmentBaseFacts with
      target := .relatedPerson
      relatedPersonEvidence := some
        { complainant := 10
          person := 89
          familyMemberOfComplainant := True
          memberOfComplainantHousehold := False
          closeRelationshipAssessment := none }
      followingOrLoiteringIsUnreasonable := True
      followingOrLoiteringInspiresBeliefOfHarmOrPropertyDamage := True } := by
  simp [HarassmentQualifies, HarassmentQualifiesUnder, HarassmentTargetDefinitionLinked,
    IsRelatedPersonByStatutoryDefinition, harassmentBaseFacts]

/-- Following/loitering without the belief consequence does not qualify. -/
example : ¬ HarassmentQualifies
    { harassmentBaseFacts with
      followingOrLoiteringIsUnreasonable := True } := by
  simp [HarassmentQualifies, HarassmentQualifiesUnder, HarassmentTargetDefinitionLinked,
    harassmentBaseFacts]

/-- Under the narrower syntactic reading, unreasonable following
qualifies without importing the belief condition that immediately follows
the loitering subparagraph. -/
example : HarassmentQualifiesUnder .loiteringOnly
    { harassmentBaseFacts with
      followingOrLoiteringIsUnreasonable := True } := by
  simp [HarassmentQualifiesUnder, HarassmentTargetDefinitionLinked,
    harassmentBaseFacts]

/-- Under the retained default reading, following also requires the
paragraph (a) belief condition. -/
example : ¬ HarassmentQualifiesUnder .bothFollowingAndLoitering
    { harassmentBaseFacts with
      followingOrLoiteringIsUnreasonable := True } := by
  simp [HarassmentQualifiesUnder, HarassmentTargetDefinitionLinked,
    harassmentBaseFacts]

/-- The belief condition remains necessary for loitering under both
interpretations. -/
example : ¬ HarassmentQualifies
    { harassmentBaseFacts with
      mechanism := .loiteringNearRelevantPlace
      followingOrLoiteringIsUnreasonable := True } := by
  simp [HarassmentQualifies, HarassmentQualifiesUnder,
    HarassmentTargetDefinitionLinked, harassmentBaseFacts]

/-- Following/loitering without the belief consequence does not qualify. -/
example : ¬ HarassmentQualifies
    { harassmentBaseFacts with
      followingOrLoiteringIsUnreasonable := True } := by
  simp [HarassmentQualifies, HarassmentQualifiesUnder, HarassmentTargetDefinitionLinked,
    harassmentBaseFacts]

/-- Repeated electronic contact by an electronic communications service
qualifies without requiring a conversation or information to be conveyed. -/
example : HarassmentQualifies
    { harassmentBaseFacts with
      mechanism := .repeatedElectronicServiceContact
      repeatedElectronicContactOccurred := True
      contactByElectronicCommunicationsService := True } := by
  simp [HarassmentQualifies, HarassmentQualifiesUnder, harassmentBaseFacts]

/-- Contact that is not repeated does not satisfy the electronic-contact limb. -/
example : ¬ HarassmentQualifies
    { harassmentBaseFacts with
      mechanism := .repeatedElectronicServiceContact
      contactByElectronicCommunicationsService := True } := by
  simp [HarassmentQualifies, HarassmentQualifiesUnder, harassmentBaseFacts]

/-- Repeated contact by a non-electronic means does not satisfy the
electronic-communications-service limb. -/
example : ¬ HarassmentQualifies
    { harassmentBaseFacts with
      mechanism := .repeatedElectronicServiceContact
      repeatedElectronicContactOccurred := True } := by
  simp [HarassmentQualifies, HarassmentQualifiesUnder, harassmentBaseFacts]

/-- The repeated-delivery limb accepts repeated sending/delivery. -/
example : HarassmentQualifies
    { harassmentBaseFacts with
      mechanism := .repeatedDeliveryOrPlacement
      repeatedSendingOrDeliveringOccurred := True } := by
  simp [HarassmentQualifies, HarassmentQualifiesUnder, harassmentBaseFacts]

/-- Leaving objects where the complainant may find them is a separate
alternative and does not inherit a repetition requirement. -/
example : HarassmentQualifies
    { harassmentBaseFacts with
      mechanism := .repeatedDeliveryOrPlacement
      objectsLeftWhereTheyMayBeFoundByOrBroughtToComplainantAttention := True } := by
  simp [HarassmentQualifies, HarassmentQualifiesUnder, harassmentBaseFacts]

/-- A single sending event, without the separate leaving alternative,
does not satisfy the repeated-delivery route. -/
example : ¬ HarassmentQualifies
    { harassmentBaseFacts with
      mechanism := .repeatedDeliveryOrPlacement } := by
  simp [HarassmentQualifies, HarassmentQualifiesUnder, harassmentBaseFacts]

/-- Unauthorised access to the complainant's communication is its own limb. -/
example : HarassmentQualifies
    { harassmentBaseFacts with
      mechanism := .unauthorisedCommunicationAccess
      unauthorisedAccessToComplainantCommunicationOccurred := True } := by
  simp [HarassmentQualifies, HarassmentQualifiesUnder, harassmentBaseFacts]

example : ¬ HarassmentQualifies
    { harassmentBaseFacts with
      mechanism := .unauthorisedCommunicationAccess } := by
  simp [HarassmentQualifies, HarassmentQualifiesUnder, harassmentBaseFacts]

/-- Monitoring/tracking qualifies only when it occurs without consent. -/
example : HarassmentQualifies
    { harassmentBaseFacts with
      mechanism := .nonConsensualMonitoringOrTracking
      monitoringOrTrackingOfComplainantOccurred := True
      complainantConsentToMonitoringOrTracking := False } := by
  simp [HarassmentQualifies, HarassmentQualifiesUnder, harassmentBaseFacts]

example : ¬ HarassmentQualifies
    { harassmentBaseFacts with
      mechanism := .nonConsensualMonitoringOrTracking
      monitoringOrTrackingOfComplainantOccurred := True
      complainantConsentToMonitoringOrTracking := True } := by
  simp [HarassmentQualifies, HarassmentQualifiesUnder, harassmentBaseFacts]

/-- Entry into a qualifying joint-residence area or other property of the
complainant requires absence of the complainant's permission. -/
example : HarassmentQualifies
    { harassmentBaseFacts with
      mechanism := .unauthorisedEntryIntoExclusiveArea
      entryIntoQualifyingJointResidenceAreaOrOtherPropertyOccurred := True
      entryWithoutComplainantPermission := True } := by
  simp [HarassmentQualifies, HarassmentQualifiesUnder, harassmentBaseFacts]

example : ¬ HarassmentQualifies
    { harassmentBaseFacts with
      mechanism := .unauthorisedEntryIntoExclusiveArea
      entryIntoQualifyingJointResidenceAreaOrOtherPropertyOccurred := True
      entryWithoutComplainantPermission := False } := by
  simp [HarassmentQualifies, HarassmentQualifiesUnder, harassmentBaseFacts]

/-- Unreasonable interference requires actual interference with property
exclusively used by or possessed by the complainant. -/
example : HarassmentQualifies
    { harassmentBaseFacts with
      mechanism := .interferenceWithExclusiveProperty
      propertyInterferenceOccurred := True
      propertyIsExclusivelyUsedOrPossessedByComplainant := True
      propertyInterferenceIsUnreasonable := True } := by
  simp [HarassmentQualifies, HarassmentQualifiesUnder, harassmentBaseFacts]

example : ¬ HarassmentQualifies
    { harassmentBaseFacts with
      mechanism := .interferenceWithExclusiveProperty
      propertyInterferenceOccurred := True
      propertyInterferenceIsUnreasonable := True } := by
  simp [HarassmentQualifies, HarassmentQualifiesUnder, harassmentBaseFacts]

/-- Disclosure to the complainant qualifies only when the communication
was disclosed/caused to be received and one of the three s 1(h) effects
is established. -/
example : HarassmentQualifies
    { harassmentBaseFacts with
      mechanism := .abusiveCommunicationToComplainant
      communicationDisclosedToOrCausedToBeReceivedByComplainant := True
      disclosureEffect := some .abusiveDegradingOffensiveOrHumiliating } := by
  simp [HarassmentQualifies, HarassmentQualifiesUnder, harassmentBaseFacts]

/-- Private information alone is not one of the s 1(h) effects for a
communication disclosed to the complainant. -/
example : ¬ HarassmentQualifies
    { harassmentBaseFacts with
      mechanism := .abusiveCommunicationToComplainant
      communicationDisclosedToOrCausedToBeReceivedByComplainant := True
      disclosureEffect := some .containsPrivateInformation } := by
  simp [HarassmentQualifies, HarassmentQualifiesUnder, harassmentBaseFacts]

example : ¬ HarassmentQualifies
    { harassmentBaseFacts with
      mechanism := .abusiveCommunicationToComplainant
      disclosureEffect := some .abusiveDegradingOffensiveOrHumiliating } := by
  simp [HarassmentQualifies, HarassmentQualifiesUnder, harassmentBaseFacts]

/-- Disclosure/making available to another person has its own four
alternative effects, including information of a private nature. -/
example : HarassmentQualifies
    { harassmentBaseFacts with
      mechanism := .abusiveCommunicationMadeAvailableToAnother
      communicationMadeAvailableToAnotherPersonConcerningComplainant := True
      disclosureEffect := some .containsPrivateInformation } := by
  simp [HarassmentQualifies, HarassmentQualifiesUnder, harassmentBaseFacts]

example : ¬ HarassmentQualifies
    { harassmentBaseFacts with
      mechanism := .abusiveCommunicationMadeAvailableToAnother
      disclosureEffect := some .containsPrivateInformation } := by
  simp [HarassmentQualifies, HarassmentQualifiesUnder, harassmentBaseFacts]

/-- Advocacy of hatred requires both the religious/spiritual nexus and
incitement to cause harm. -/
example : SpiritualAbuseQualifies
    { mechanism := .advocacyOfHatredConstitutingIncitement,
      directedAtComplainant := True,
      hatredAdvocatedBecauseOfReligiousOrSpiritualBeliefs := True,
      advocacyConstitutesIncitementToCauseHarm := True,
      preventsConstitutionalFreedomOrExternalManifestation := False,
      manipulatesBeliefsToJustifyOrRationaliseAbuse := False } := by
  simp [SpiritualAbuseQualifies]

/-- Advocacy without incitement does not satisfy that spiritual-abuse route. -/
example : ¬ SpiritualAbuseQualifies
    { mechanism := .advocacyOfHatredConstitutingIncitement,
      directedAtComplainant := True,
      hatredAdvocatedBecauseOfReligiousOrSpiritualBeliefs := True,
      advocacyConstitutesIncitementToCauseHarm := False,
      preventsConstitutionalFreedomOrExternalManifestation := False,
      manipulatesBeliefsToJustifyOrRationaliseAbuse := False } := by
  simp [SpiritualAbuseQualifies]

/-- Preventing constitutional freedom, including external manifestation,
is an independent spiritual-abuse alternative. -/
example : SpiritualAbuseQualifies
    { mechanism := .preventionOfConstitutionalReligiousOrConscienceFreedom,
      directedAtComplainant := True,
      hatredAdvocatedBecauseOfReligiousOrSpiritualBeliefs := False,
      advocacyConstitutesIncitementToCauseHarm := False,
      preventsConstitutionalFreedomOrExternalManifestation := True,
      manipulatesBeliefsToJustifyOrRationaliseAbuse := False } := by
  simp [SpiritualAbuseQualifies]

/-- Manipulating beliefs to justify or rationalise abuse is a third route. -/
example : SpiritualAbuseQualifies
    { mechanism := .manipulationOfBeliefsToJustifyAbuse,
      directedAtComplainant := True,
      hatredAdvocatedBecauseOfReligiousOrSpiritualBeliefs := False,
      advocacyConstitutesIncitementToCauseHarm := False,
      preventsConstitutionalFreedomOrExternalManifestation := False,
      manipulatesBeliefsToJustifyOrRationaliseAbuse := True } := by
  simp [SpiritualAbuseQualifies]

/-- Spiritual conduct not directed at the complainant is outside the
defined category even where the mechanism's other conditions are present. -/
example : ¬ SpiritualAbuseQualifies
    { mechanism := .manipulationOfBeliefsToJustifyAbuse,
      directedAtComplainant := False,
      hatredAdvocatedBecauseOfReligiousOrSpiritualBeliefs := False,
      advocacyConstitutesIncitementToCauseHarm := False,
      preventsConstitutionalFreedomOrExternalManifestation := False,
      manipulatesBeliefsToJustifyOrRationaliseAbuse := True } := by
  simp [SpiritualAbuseQualifies]



/-! ## Section 1: composition into the domestic-violence umbrella -/

/-- A constituent form must match the incident classification and satisfy
both its own definition and the umbrella harm threshold. -/
example : DomesticViolenceDefinitionQualifies
    { classification := {
        incident := 1, actor := 2, target := 3,
        form := .physicalAbuse, harmBasis := .actualHarm },
      formEvidence := .physicalAbuse {
        mechanism := .physicalViolence,
        directedAtComplainant := True,
        substanceClass := none,
        substanceAdministrationWithoutConsent := False },
      harmOrReasonableBeliefOfHarm := True } := by
  simp [DomesticViolenceDefinitionQualifies,
    DomesticViolenceFormEvidence.form,
    DomesticViolenceFormEvidence.qualifies,
    PhysicalAbuseQualifies]

/-- A qualifying fact pattern cannot be attached to a different
ViolenceForm classification. -/
example : ¬ DomesticViolenceDefinitionQualifies
    { classification := {
        incident := 1, actor := 2, target := 3,
        form := .economicAbuse, harmBasis := .actualHarm },
      formEvidence := .physicalAbuse {
        mechanism := .physicalViolence,
        directedAtComplainant := True,
        substanceClass := none,
        substanceAdministrationWithoutConsent := False },
      harmOrReasonableBeliefOfHarm := True } := by
  simp [DomesticViolenceDefinitionQualifies,
    DomesticViolenceFormEvidence.form]

/-- A qualifying constituent form without harm or reasonable belief of harm
does not satisfy the umbrella definition. -/
example : ¬ DomesticViolenceDefinitionQualifies
    { classification := {
        incident := 1, actor := 2, target := 3,
        form := .physicalAbuse, harmBasis := .actualHarm },
      formEvidence := .physicalAbuse {
        mechanism := .physicalViolence,
        directedAtComplainant := True,
        substanceClass := none,
        substanceAdministrationWithoutConsent := False },
      harmOrReasonableBeliefOfHarm := False } := by
  simp [DomesticViolenceDefinitionQualifies,
    DomesticViolenceFormEvidence.form,
    DomesticViolenceFormEvidence.qualifies,
    PhysicalAbuseQualifies]

/-- Every typed evidence constructor maps to one of the Act's sixteen
enumerated ViolenceForm values. -/
example (e : DomesticViolenceFormEvidence) :
    e.form ∈ violenceForms :=
  domestic_violence_form_evidence_is_listed e

end DomesticViolenceAct


namespace DomesticViolenceAct

/-! ## Section 5B statutory electronic communications service provider link -/

/-- A licensed provider satisfying the s 1 definition can enter the s 5B
direction route when the independent statutory gateway conditions hold. -/
example :
    Section5BProviderDefinitionLinkedDirectionPermitted
      { provider := {
          personhood := .entity
          licensedUnderEcaChapter3 := True
          exemptedFromEcaChapter3Licensing := False
          providesDvaElectronicCommunicationsService := True }
        directionGateway := {
          section4ApplicationMade := True
          electronicCommunicationUsedToCommitDomesticViolence := True
          necessaryToDetermineWhetherRespondentDisclosedCommunication := True
          providerBelievedAbleToFurnishParticulars := True } } := by
  simp [Section5BProviderDefinitionLinkedDirectionPermitted,
    IsDvaElectronicCommunicationsServiceProvider,
    Section5BDirectionPermitted]

/-- A service provider with neither the required licence nor an exemption
cannot satisfy the linked statutory provider route. -/
example :
    ¬ Section5BProviderDefinitionLinkedDirectionPermitted
      { provider := {
          personhood := .person
          licensedUnderEcaChapter3 := False
          exemptedFromEcaChapter3Licensing := False
          providesDvaElectronicCommunicationsService := True }
        directionGateway := {
          section4ApplicationMade := True
          electronicCommunicationUsedToCommitDomesticViolence := True
          necessaryToDetermineWhetherRespondentDisclosedCommunication := True
          providerBelievedAbleToFurnishParticulars := True } } := by
  simp [Section5BProviderDefinitionLinkedDirectionPermitted,
    IsDvaElectronicCommunicationsServiceProvider,
    Section5BDirectionPermitted]

/-- The defined-provider qualification does not replace the court's
separate belief that the provider can furnish the required particulars. -/
example (p : ElectronicCommunicationsProviderQualification) :
    ¬ Section5BProviderDefinitionLinkedDirectionPermitted
      { provider := p
        directionGateway := {
          section4ApplicationMade := True
          electronicCommunicationUsedToCommitDomesticViolence := True
          necessaryToDetermineWhetherRespondentDisclosedCommunication := True
          providerBelievedAbleToFurnishParticulars := False } } := by
  simp [Section5BProviderDefinitionLinkedDirectionPermitted,
    Section5BDirectionPermitted]

end DomesticViolenceAct

namespace DomesticViolenceAct

/-! ## DVA section 20 Schedule — independent interface regressions

These tests cover the operative effects of the four Schedule rows without
formalising the surrounding external enactments. -/

/-- CPA s 40(1)(q): the suspicion must concern the same person and act
to which the DVA-definition and offence classifications apply. -/
example (f : ScheduleCPASection40Facts)
    (h : ScheduleCPASection40Ground f) :
    f.reasonableSuspicionAssessment.Determined ∧
      f.reasonableSuspicionAssessment.decisionMaker = .peaceOfficer ∧
      f.assessmentSubjectIdentity = f.suspectedPersonIdentity ∧
      f.assessmentActIdentity = f.suspectedActIdentity ∧
      f.actContemplatedInSection1OfDomesticViolenceAct ∧
      f.actConstitutesOffenceUnderAnyLaw := h

/-- CPA s 40(1)(q): suspicion of a DVA act alone is insufficient if the act
does not constitute an offence under any law. -/
example (f : ScheduleCPASection40Facts)
    (hNoOffence : ¬ f.actConstitutesOffenceUnderAnyLaw) :
    ¬ ScheduleCPASection40Ground f := by
  intro h
  rcases h with ⟨_, _, _, _, _, hOffence⟩
  exact hNoOffence hOffence

/-- FCA Schedule 2 item 7(e): a conviction for a DVA/PHA crime or
offence outside FCA s 103(1) can enter the s 103(2) enquiry route, with
the convicted person bound to the enquiry subject. -/
example (f : ScheduleFirearmsUnfitnessEnquiryFacts)
    (h : ScheduleFirearmsUnfitnessEnquiryGround f) :
    f.offenceIsCrimeOrOffence ∧
      f.personConvictedOfOffence ∧
      f.convictedPersonIdentity = f.personSubjectToEnquiryIdentity ∧
      f.offenceNotContemplatedInSection103Subsection1 := h

/-- FCA Schedule 2 item 7(e): no crime/offence is insufficient. -/
example (f : ScheduleFirearmsUnfitnessEnquiryFacts)
    (hNoOffence : ¬ f.offenceIsCrimeOrOffence) :
    ¬ ScheduleFirearmsUnfitnessEnquiryGround f := by
  intro h
  exact hNoOffence h.1

/-- FCA s 103(2)(a): the enquiry route requires a conviction. -/
example (f : ScheduleFirearmsUnfitnessEnquiryFacts)
    (hNoConviction : ¬ f.personConvictedOfOffence) :
    ¬ ScheduleFirearmsUnfitnessEnquiryGround f :=
  schedule_firearms_rejects_without_conviction f hNoConviction

/-- FCA s 103(2)(a): offences already contemplated in s 103(1) are
outside the subsection (2) enquiry route. -/
example (f : ScheduleFirearmsUnfitnessEnquiryFacts)
    (hCoveredBy103_1 : ¬ f.offenceNotContemplatedInSection103Subsection1) :
    ¬ ScheduleFirearmsUnfitnessEnquiryGround f :=
  schedule_firearms_rejects_s103_1_offence f hCoveredBy103_1

/-- FCA Schedule 2 item 7(e): the offence must be attributed to the same
convicted person who is the subject of the unfitness enquiry. -/
example (f : ScheduleFirearmsUnfitnessEnquiryFacts)
    (hMismatch : f.convictedPersonIdentity ≠ f.personSubjectToEnquiryIdentity) :
    ¬ ScheduleFirearmsUnfitnessEnquiryGround f :=
  schedule_firearms_rejects_substituted_offence_accused f hMismatch

/-- FCA Schedule 2 item 7(e): the DVA amendment names the DVA and PHA
offence classes, not protection orders. -/
example (f : ScheduleFirearmsUnfitnessEnquiryFacts) :
    f.offenceBasis = .domesticViolenceAct ∨
      f.offenceBasis = .protectionFromHarassmentAct := by
  cases f.offenceBasis <;> simp

/-- CPA s 40(1)(q): a suspicion assessment by an actor other than a peace
officer cannot satisfy the Schedule's amended arrest ground. -/
example (f : ScheduleCPASection40Facts)
    (hWrongActor :
      f.reasonableSuspicionAssessment.decisionMaker ≠ .peaceOfficer) :
    ¬ ScheduleCPASection40Ground f := by
  intro h
  rcases h with ⟨_, hActor, _, _, _, _⟩
  exact hWrongActor hActor

/-- CPA s 40(1)(q): an unmade or unsupported reasonable-suspicion
determination cannot satisfy the amended arrest ground. -/
example (f : ScheduleCPASection40Facts)
    (hNoDetermination : ¬ f.reasonableSuspicionAssessment.Determined) :
    ¬ ScheduleCPASection40Ground f := by
  intro h
  rcases h with ⟨hDetermined, _, _, _, _, _⟩
  exact hNoDetermination hDetermined

/-- CPA s 40(1)(q): a suspected act outside the DVA definition cannot
satisfy the Schedule ground, even if it is an offence. -/
example (f : ScheduleCPASection40Facts)
    (hNotDVAAct : ¬ f.actContemplatedInSection1OfDomesticViolenceAct) :
    ¬ ScheduleCPASection40Ground f := by
  intro h
  rcases h with ⟨_, _, _, _, hDVAAct, _⟩
  exact hNotDVAAct hDVAAct

/-- CPA s 40(1)(q): a suspicion about a different person cannot justify
arresting the person identified in the statutory ground. -/
example (f : ScheduleCPASection40Facts)
    (hMismatch : f.assessmentSubjectIdentity ≠ f.suspectedPersonIdentity) :
    ¬ ScheduleCPASection40Ground f :=
  schedule_cpa40_rejects_substituted_suspected_person f hMismatch

/-- CPA s 40(1)(q): a suspicion about a different alleged act cannot be
joined to the DVA/offence classification of another act. -/
example (f : ScheduleCPASection40Facts)
    (hMismatch : f.assessmentActIdentity ≠ f.suspectedActIdentity) :
    ¬ ScheduleCPASection40Ground f :=
  schedule_cpa40_rejects_substituted_suspected_act f hMismatch


/-- PHA s 1(2): the same person who may apply under the DVA is not
barred from applying under the PHA; no second application is compelled. -/
example (f : SchedulePHASection1Facts)
    (hDVA : f.mayApplyForHarassmentReliefUnderDVA)
    (h : SchedulePHAConcurrentApplicationPermitted f) :
    f.notBarredFromApplyingForReliefUnderPHA :=
  schedule_pha_concurrent_application_is_permitted f hDVA h

/-- PHA s 1(2): DVA eligibility cannot be borrowed by a different PHA
applicant. -/
example (f : SchedulePHASection1Facts)
    (hDVA : f.mayApplyForHarassmentReliefUnderDVA)
    (hMismatch : f.dvaEligiblePersonIdentity ≠ f.phaApplicantIdentity) :
    ¬ SchedulePHAConcurrentApplicationPermitted f :=
  schedule_pha_concurrent_application_rejects_substituted_person
    f hDVA hMismatch

/-- PHA s 10(5)(a): the non-possession route prohibits refusal both
to issue a protection order and, where the court is competent, to impose a
condition or make another order solely because another remedy is available. -/
example (f : SchedulePHASection10Facts)
    (h : SchedulePHARefusalProhibited f)
    (hNoDVAOrder : f.notInPossessionOfDVAHarassmentOrder)
    (hOtherRemedy : f.otherLegalRemedyAvailableToComplainant)
    (hCompetent : f.conditionOrOtherOrderWithinSection10Competence) :
    ¬ f.protectionOrderRefusedSolelyBecauseOtherRemedy ∧
      ¬ f.conditionOrOtherOrderRefusedSolelyBecauseOtherRemedy := by
  have hOut := schedule_pha_refusal_protection_applies_to_both_outcomes
    f h (Or.inl hNoDVAOrder) hOtherRemedy
  exact ⟨hOut.1, hOut.2 hCompetent⟩

/-- PHA s 10(5)(a): the separate non-application route has the same two
protected refusal outcomes. -/
example (f : SchedulePHASection10Facts)
    (h : SchedulePHARefusalProhibited f)
    (hNotApplying : f.notInProcessOfApplyingForDVAHarassmentOrder)
    (hOtherRemedy : f.otherLegalRemedyAvailableToComplainant)
    (hCompetent : f.conditionOrOtherOrderWithinSection10Competence) :
    ¬ f.protectionOrderRefusedSolelyBecauseOtherRemedy ∧
      ¬ f.conditionOrOtherOrderRefusedSolelyBecauseOtherRemedy := by
  have hOut := schedule_pha_refusal_protection_applies_to_both_outcomes
    f h (Or.inr hNotApplying) hOtherRemedy
  exact ⟨hOut.1, hOut.2 hCompetent⟩

/-- PHA s 10(5)(a): the restriction is not triggered when the complainant
both has a DVA harassment order and is not in the process of applying for
another one. -/
example : SchedulePHARefusalProhibited
    { complainantIdentity := 1
      dvaOrderStatusComplainantIdentity := 1
      otherLegalRemedyComplainantIdentity := 1
      protectionOrderRefusalComplainantIdentity := 1
      conditionOrOrderRefusalComplainantIdentity := 1
      notInPossessionOfDVAHarassmentOrder := False
      notInProcessOfApplyingForDVAHarassmentOrder := False
      otherLegalRemedyAvailableToComplainant := True
      conditionOrOtherOrderWithinSection10Competence := True
      protectionOrderRefusedSolelyBecauseOtherRemedy := True
      conditionOrOtherOrderRefusedSolelyBecauseOtherRemedy := True } := by
  simp [SchedulePHARefusalProhibited, SchedulePHASection10ComplainantLinked]

/-- PHA s 10(5)(a): the proviso is not triggered when no other legal remedy
is available to the complainant. -/
example : SchedulePHARefusalProhibited
    { complainantIdentity := 1
      dvaOrderStatusComplainantIdentity := 1
      otherLegalRemedyComplainantIdentity := 1
      protectionOrderRefusalComplainantIdentity := 1
      conditionOrOrderRefusalComplainantIdentity := 1
      notInPossessionOfDVAHarassmentOrder := True
      notInProcessOfApplyingForDVAHarassmentOrder := False
      otherLegalRemedyAvailableToComplainant := False
      conditionOrOtherOrderWithinSection10Competence := True
      protectionOrderRefusedSolelyBecauseOtherRemedy := True
      conditionOrOtherOrderRefusedSolelyBecauseOtherRemedy := True } := by
  simp [SchedulePHARefusalProhibited, SchedulePHASection10ComplainantLinked]

/-- PHA s 10(5)(a): refusal of a condition/order is restricted only where
the court is competent to impose that condition or make that order under
PHA s 10; the protection-order limb remains independently protected. -/
example : SchedulePHARefusalProhibited
    { complainantIdentity := 1
      dvaOrderStatusComplainantIdentity := 1
      otherLegalRemedyComplainantIdentity := 1
      protectionOrderRefusalComplainantIdentity := 1
      conditionOrOrderRefusalComplainantIdentity := 1
      notInPossessionOfDVAHarassmentOrder := True
      notInProcessOfApplyingForDVAHarassmentOrder := False
      otherLegalRemedyAvailableToComplainant := True
      conditionOrOtherOrderWithinSection10Competence := False
      protectionOrderRefusedSolelyBecauseOtherRemedy := False
      conditionOrOtherOrderRefusedSolelyBecauseOtherRemedy := True } := by
  simp [SchedulePHARefusalProhibited, SchedulePHASection10ComplainantLinked]

/-- PHA s 10(5)(a): the DVA-order status must concern the same complainant
whose PHA refusal is assessed. -/
example (f : SchedulePHASection10Facts)
    (hMismatch :
      f.dvaOrderStatusComplainantIdentity ≠ f.complainantIdentity) :
    ¬ SchedulePHARefusalProhibited f := by
  intro h
  exact hMismatch h.1.1

/-- PHA s 10(5)(a): the other-remedy fact must concern the same complainant. -/
example (f : SchedulePHASection10Facts)
    (hMismatch :
      f.otherLegalRemedyComplainantIdentity ≠ f.complainantIdentity) :
    ¬ SchedulePHARefusalProhibited f := by
  intro h
  exact hMismatch h.1.2.1

/-- PHA s 10(5)(a): the protection-order refusal cannot concern a different
complainant. -/
example (f : SchedulePHASection10Facts)
    (hMismatch :
      f.protectionOrderRefusalComplainantIdentity ≠ f.complainantIdentity) :
    ¬ SchedulePHARefusalProhibited f := by
  intro h
  exact hMismatch h.1.2.2.1

/-- PHA s 10(5)(a): the condition/order refusal cannot concern a different
complainant. -/
example (f : SchedulePHASection10Facts)
    (hMismatch :
      f.conditionOrOrderRefusalComplainantIdentity ≠ f.complainantIdentity) :
    ¬ SchedulePHARefusalProhibited f := by
  intro h
  exact hMismatch h.1.2.2.2

/-- A subpoena on an ordinary judge is compliant with the head of that
court's consent. -/
example : ScheduleSuperiorCourtsActSection47Compliant
    { proceedingIsDomesticViolenceActApplication := False
      civilSummonsOrNoticeOfMotionAgainstJudge := False
      subpoenaInCivilProceedingsServedOnJudge := True
      judgeCapacity := .ordinaryJudge
      subpoenaConsentAuthority := some .headOfCourt } := by
  simp [ScheduleSuperiorCourtsActSection47Compliant,
    ScheduleSuperiorCourtsActRequiredConsentAuthority]

/-- A subpoena on a head of court is compliant with the Chief Justice's
consent. -/
example : ScheduleSuperiorCourtsActSection47Compliant
    { proceedingIsDomesticViolenceActApplication := False
      civilSummonsOrNoticeOfMotionAgainstJudge := False
      subpoenaInCivilProceedingsServedOnJudge := True
      judgeCapacity := .headOfCourt
      subpoenaConsentAuthority := some .chiefJustice } := by
  simp [ScheduleSuperiorCourtsActSection47Compliant,
    ScheduleSuperiorCourtsActRequiredConsentAuthority]

/-- A subpoena on the Chief Justice is compliant with the President of the
Supreme Court of Appeal's consent. -/
example : ScheduleSuperiorCourtsActSection47Compliant
    { proceedingIsDomesticViolenceActApplication := False
      civilSummonsOrNoticeOfMotionAgainstJudge := False
      subpoenaInCivilProceedingsServedOnJudge := True
      judgeCapacity := .chiefJustice
      subpoenaConsentAuthority := some .presidentOfSupremeCourtOfAppeal } := by
  simp [ScheduleSuperiorCourtsActSection47Compliant,
    ScheduleSuperiorCourtsActRequiredConsentAuthority]

/-- Superior Courts Act s 47(1): a DVA application falls outside
the summons/notice-of-motion bar. This is not a general authorisation of
the proceeding. -/
example (f : ScheduleSuperiorCourtsActSection47Facts)
    (h : ScheduleSuperiorCourtsActSection47Compliant f)
    (hProcess : f.civilSummonsOrNoticeOfMotionAgainstJudge) :
    f.proceedingIsDomesticViolenceActApplication :=
  h.1 hProcess

/-- Superior Courts Act s 47(1): the DVA exception does not remove the
separate consent requirement for a civil subpoena served on a judge. -/
example (f : ScheduleSuperiorCourtsActSection47Facts)
    (h : ScheduleSuperiorCourtsActSection47Compliant f)
    (hSubpoena : f.subpoenaInCivilProceedingsServedOnJudge) :
    f.subpoenaConsentAuthority =
      some (ScheduleSuperiorCourtsActRequiredConsentAuthority f.judgeCapacity) :=
  schedule_sca_subpoena_requires_role_specific_consent f h hSubpoena

/-- Superior Courts Act s 47(1): a non-DVA summons/notice-of-motion
against a judge remains barred. -/
example (f : ScheduleSuperiorCourtsActSection47Facts)
    (hNotDVA : ¬ f.proceedingIsDomesticViolenceActApplication)
    (hProcess : f.civilSummonsOrNoticeOfMotionAgainstJudge) :
    ¬ ScheduleSuperiorCourtsActSection47Compliant f := by
  intro h
  exact hNotDVA (h.1 hProcess)

/-- Superior Courts Act s 47(1): a subpoena served on an ordinary judge
requires consent of the head of that court. -/
example : ScheduleSuperiorCourtsActRequiredConsentAuthority .ordinaryJudge =
    .headOfCourt := rfl

/-- Superior Courts Act s 47(1): a subpoena served on a head of court
requires consent of the Chief Justice. -/
example : ScheduleSuperiorCourtsActRequiredConsentAuthority .headOfCourt =
    .chiefJustice := rfl

/-- Superior Courts Act s 47(1): a subpoena served on the Chief Justice
requires consent of the President of the Supreme Court of Appeal. -/
example : ScheduleSuperiorCourtsActRequiredConsentAuthority .chiefJustice =
    .presidentOfSupremeCourtOfAppeal := rfl

/-- The DVA application exception does not waive the separate subpoena
consent requirement. -/
example (f : ScheduleSuperiorCourtsActSection47Facts)
    (hDVA : f.proceedingIsDomesticViolenceActApplication)
    (hSubpoena : f.subpoenaInCivilProceedingsServedOnJudge)
    (hNoConsent : f.subpoenaConsentAuthority ≠
      some (ScheduleSuperiorCourtsActRequiredConsentAuthority f.judgeCapacity)) :
    ¬ ScheduleSuperiorCourtsActSection47Compliant f := by
  intro h
  exact hNoConsent (h.2 hSubpoena)

end DomesticViolenceAct


namespace DomesticViolenceAct

/-! ## Section 19A(1): directive submission and failure-report regressions -/

example : section19ASubmissionDeadline = ⟨2023,1,25⟩ ∧
    section19AFailureReportDeadline = ⟨2023,2,28⟩ := by
  exact ⟨section19a_dates_are_source_anchored.2.1,
    section19a_dates_are_source_anchored.2.2⟩

example : section19ADirectiveReportingOffices.length = 6 :=
  section19a_six_directive_reporting_offices

example : Section19AInstrument.section18ADirectives.responsibleOffice =
    .directorGeneralJustice :=
  section19a_18a_responsibility

/-- The section 18A responsible Director-General must satisfy the section 1
office qualification when the s 19A(1)(b) reporting link is used. -/
example (link : Section19A18AReportingDefinitionLink)
    (h : Section19A18AReportingDefinitionLinkedCompliant link)
    (missed : link.facts.failedToSubmitWithinTwelveMonths) :
    IsDvaDirectorGeneral link.qualification :=
  section19a_18a_failure_report_requires_statutory_director_general link h missed

/-- A qualified section 18A Director-General with the same operation-record
identity satisfies the linked reporting route. -/
example : Section19A18AReportingDefinitionLinkedCompliant
    { qualification := {
        holdsDirectorGeneralJusticeAndConstitutionalDevelopmentOffice := True }
      qualificationIdentity := 7
      facts := {
        office := .directorGeneralJustice18A
        reportingDirectorGeneralIdentity := 7
        failedToSubmitWithinTwelveMonths := True
        reportOfFailureAndReasonsSubmittedBy28February2023 := True
        laterReportIntervalsDeterminedByParliament := True
        reportsAtEachParliamentDeterminedIntervalSubmitted := True
        instrumentLaterSubmitted := True
        instrumentThereafterIssuedOrMade := True } } := by
  simp [Section19A18AReportingDefinitionLinkedCompliant,
    Section19AInitialFailureReportCompliant,
    Section19AContinuingReportsCompliant, IsDvaDirectorGeneral]

/-- An unqualified person cannot discharge the linked section 18A
Director-General failure-report duty. -/
example :
    ¬ Section19A18AReportingDefinitionLinkedCompliant
      { qualification := {
          holdsDirectorGeneralJusticeAndConstitutionalDevelopmentOffice := False }
        qualificationIdentity := 1
        facts := {
          office := .directorGeneralJustice18A
          reportingDirectorGeneralIdentity := 1
          failedToSubmitWithinTwelveMonths := True
          reportOfFailureAndReasonsSubmittedBy28February2023 := True
          laterReportIntervalsDeterminedByParliament := True
          reportsAtEachParliamentDeterminedIntervalSubmitted := True
          instrumentLaterSubmitted := True
          instrumentThereafterIssuedOrMade := True }
         } := by
  simp [Section19A18AReportingDefinitionLinkedCompliant,
    Section19AInitialFailureReportCompliant, IsDvaDirectorGeneral]

/-- The section 18A identity link cannot be populated with one of
the separate section 18B reporting offices. -/
example :
    ¬ Section19A18AReportingDefinitionLinkedCompliant
      { qualification := {
          holdsDirectorGeneralJusticeAndConstitutionalDevelopmentOffice := True }
        qualificationIdentity := 1
        facts := {
          office := .directorGeneralHealth18B
          reportingDirectorGeneralIdentity := 1
          failedToSubmitWithinTwelveMonths := True
          reportOfFailureAndReasonsSubmittedBy28February2023 := True
          laterReportIntervalsDeterminedByParliament := True
          reportsAtEachParliamentDeterminedIntervalSubmitted := True
          instrumentLaterSubmitted := True
          instrumentThereafterIssuedOrMade := True }
         } := by
  simp [Section19A18AReportingDefinitionLinkedCompliant]

/-- Late submission and later issuance preserve the instrument's validity
but do not erase the distinct initial failure-report duty. -/
example (f : Section19AFailureReportFacts)
    (h : Section19ALateInstrumentValidityPreserved f)
    (hMissed : f.failedToSubmitWithinTwelveMonths)
    (hReporting : Section19AInitialFailureReportCompliant f) :
    f.instrumentLaterSubmitted ∧ f.instrumentThereafterIssuedOrMade ∧
      f.reportOfFailureAndReasonsSubmittedBy28February2023 :=
  ⟨h.1, h.2, hReporting hMissed⟩

/-- Once Parliament has determined subsequent reporting intervals,
the linked section 18A reporting route requires reports at each such interval. -/
example (link : Section19A18AReportingDefinitionLink)
    (h : Section19A18AReportingDefinitionLinkedCompliant link)
    (missed : link.facts.failedToSubmitWithinTwelveMonths)
    (intervals : link.facts.laterReportIntervalsDeterminedByParliament) :
    link.facts.reportsAtEachParliamentDeterminedIntervalSubmitted :=
  section19a_18a_reporting_link_preserves_continuing_reports
    link h missed intervals

/-- A failure report does not satisfy the separate continuing-report duty
when Parliament has set intervals and a report at those intervals is absent. -/
example :
    ¬ Section19A18AReportingDefinitionLinkedCompliant
      { qualification := {
          holdsDirectorGeneralJusticeAndConstitutionalDevelopmentOffice := True }
        qualificationIdentity := 1
        facts := {
          office := .directorGeneralJustice18A
          reportingDirectorGeneralIdentity := 1
          failedToSubmitWithinTwelveMonths := True
          reportOfFailureAndReasonsSubmittedBy28February2023 := True
          laterReportIntervalsDeterminedByParliament := True
          reportsAtEachParliamentDeterminedIntervalSubmitted := False
          instrumentLaterSubmitted := True
          instrumentThereafterIssuedOrMade := True }
         } := by
  simp [Section19A18AReportingDefinitionLinkedCompliant,
    Section19AInitialFailureReportCompliant,
    Section19AContinuingReportsCompliant]

/-- The regulation-scope projection retains the entire alternative:
timely submission, or the initial failure report plus any later reports at
intervals Parliament has determined. -/
example (facts : Section19ARegulationScopeFacts)
    (h : Section19ARegulationDutySatisfied facts)
    (scope : facts.regulationNecessaryOrRequiredForImplementation) :
    facts.submittedToParliamentWithinTwelveMonths ∨
      (facts.failureAndReasonsReportedByDeadline ∧
        (facts.laterReportIntervalsDeterminedByParliament →
          facts.reportsAtEachParliamentDeterminedIntervalSubmitted)) :=
  section19a_regulation_reporting_is_scope_conditioned facts h scope

/-! ## Section 19A(1)(b): section 18B departmental Director-General regressions -/

/-- The Health Director-General route is accepted only with the matching
departmental qualification and the complete initial/continuing report facts. -/
example :
    Section19A18BReportingDefinitionLinkedCompliant
      { qualification := {
          isDirectorGeneralHealth := True
          isDirectorGeneralSocialDevelopment := False
          isDirectorGeneralBasicEducation := False
          isDirectorGeneralHigherEducationAndTraining := False
          isDirectorGeneralCommunicationsAndDigitalTechnologies := False }
        qualificationIdentity := 1
        facts := {
          office := .directorGeneralHealth18B
          reportingDirectorGeneralIdentity := 1
          failedToSubmitWithinTwelveMonths := True
          reportOfFailureAndReasonsSubmittedBy28February2023 := True
          laterReportIntervalsDeterminedByParliament := True
          reportsAtEachParliamentDeterminedIntervalSubmitted := True
          instrumentLaterSubmitted := True
          instrumentThereafterIssuedOrMade := True }
         } := by
  simp [Section19A18BReportingDefinitionLinkedCompliant,
    Section19AInitialFailureReportCompliant,
    Section19AContinuingReportsCompliant,
    Section19A18BOfficeQualificationMatches,
    Section18BDepartmentalDirectorGeneralQualified]

/-- A reusable fully qualified fixture: every departmental
qualification is true, while the responsible office is selected explicitly. -/
def section19A18BAllQualifiedTestLink
    (office : Section19AReportingOffice) :
    Section19A18BReportingDefinitionLink :=
  { qualification := {
      isDirectorGeneralHealth := True
      isDirectorGeneralSocialDevelopment := True
      isDirectorGeneralBasicEducation := True
      isDirectorGeneralHigherEducationAndTraining := True
      isDirectorGeneralCommunicationsAndDigitalTechnologies := True }
    qualificationIdentity := 1
    facts := {
      office := office
      reportingDirectorGeneralIdentity := 1
      failedToSubmitWithinTwelveMonths := True
      reportOfFailureAndReasonsSubmittedBy28February2023 := True
      laterReportIntervalsDeterminedByParliament := True
      reportsAtEachParliamentDeterminedIntervalSubmitted := True
      instrumentLaterSubmitted := True
      instrumentThereafterIssuedOrMade := True }
     }

/-- End-to-end linked compliance is independently exercised for each
departmental Director-General route, not merely for the mapping function. -/
example : Section19A18BReportingDefinitionLinkedCompliant
    (section19A18BAllQualifiedTestLink .directorGeneralHealth18B) := by
  simp [Section19A18BReportingDefinitionLinkedCompliant,
    section19A18BAllQualifiedTestLink,
    Section19AInitialFailureReportCompliant,
    Section19AContinuingReportsCompliant,
    Section19A18BOfficeQualificationMatches,
    Section18BDepartmentalDirectorGeneralQualified]
example : Section19A18BReportingDefinitionLinkedCompliant
    (section19A18BAllQualifiedTestLink .directorGeneralSocialDevelopment18B) := by
  simp [Section19A18BReportingDefinitionLinkedCompliant,
    section19A18BAllQualifiedTestLink,
    Section19AInitialFailureReportCompliant,
    Section19AContinuingReportsCompliant,
    Section19A18BOfficeQualificationMatches,
    Section18BDepartmentalDirectorGeneralQualified]
example : Section19A18BReportingDefinitionLinkedCompliant
    (section19A18BAllQualifiedTestLink .directorGeneralBasicEducation18B) := by
  simp [Section19A18BReportingDefinitionLinkedCompliant,
    section19A18BAllQualifiedTestLink,
    Section19AInitialFailureReportCompliant,
    Section19AContinuingReportsCompliant,
    Section19A18BOfficeQualificationMatches,
    Section18BDepartmentalDirectorGeneralQualified]
example : Section19A18BReportingDefinitionLinkedCompliant
    (section19A18BAllQualifiedTestLink .directorGeneralHigherEducation18B) := by
  simp [Section19A18BReportingDefinitionLinkedCompliant,
    section19A18BAllQualifiedTestLink,
    Section19AInitialFailureReportCompliant,
    Section19AContinuingReportsCompliant,
    Section19A18BOfficeQualificationMatches,
    Section18BDepartmentalDirectorGeneralQualified]
example : Section19A18BReportingDefinitionLinkedCompliant
    (section19A18BAllQualifiedTestLink .directorGeneralCommunications18B) := by
  simp [Section19A18BReportingDefinitionLinkedCompliant,
    section19A18BAllQualifiedTestLink,
    Section19AInitialFailureReportCompliant,
    Section19AContinuingReportsCompliant,
    Section19A18BOfficeQualificationMatches,
    Section18BDepartmentalDirectorGeneralQualified]

/-- Each of the five section 18B departmental roles maps to its own
qualification field rather than to the Justice Director-General definition. -/
example (q : Section18BDepartmentalDirectorGeneralQualification) :
    Section19A18BOfficeQualificationMatches q .directorGeneralHealth18B =
      q.isDirectorGeneralHealth := rfl
example (q : Section18BDepartmentalDirectorGeneralQualification) :
    Section19A18BOfficeQualificationMatches q .directorGeneralSocialDevelopment18B =
      q.isDirectorGeneralSocialDevelopment := rfl
example (q : Section18BDepartmentalDirectorGeneralQualification) :
    Section19A18BOfficeQualificationMatches q .directorGeneralBasicEducation18B =
      q.isDirectorGeneralBasicEducation := rfl
example (q : Section18BDepartmentalDirectorGeneralQualification) :
    Section19A18BOfficeQualificationMatches q .directorGeneralHigherEducation18B =
      q.isDirectorGeneralHigherEducationAndTraining := rfl
example (q : Section18BDepartmentalDirectorGeneralQualification) :
    Section19A18BOfficeQualificationMatches q .directorGeneralCommunications18B =
      q.isDirectorGeneralCommunicationsAndDigitalTechnologies := rfl

/-- A fully qualified departmental office-holder satisfies the
corresponding reporting-office qualification for each of the five routes. -/
example :
    Section19A18BOfficeQualificationMatches
      { isDirectorGeneralHealth := True
        isDirectorGeneralSocialDevelopment := True
        isDirectorGeneralBasicEducation := True
        isDirectorGeneralHigherEducationAndTraining := True
        isDirectorGeneralCommunicationsAndDigitalTechnologies := True }
      .directorGeneralHealth18B ∧
    Section19A18BOfficeQualificationMatches
      { isDirectorGeneralHealth := True
        isDirectorGeneralSocialDevelopment := True
        isDirectorGeneralBasicEducation := True
        isDirectorGeneralHigherEducationAndTraining := True
        isDirectorGeneralCommunicationsAndDigitalTechnologies := True }
      .directorGeneralSocialDevelopment18B ∧
    Section19A18BOfficeQualificationMatches
      { isDirectorGeneralHealth := True
        isDirectorGeneralSocialDevelopment := True
        isDirectorGeneralBasicEducation := True
        isDirectorGeneralHigherEducationAndTraining := True
        isDirectorGeneralCommunicationsAndDigitalTechnologies := True }
      .directorGeneralBasicEducation18B ∧
    Section19A18BOfficeQualificationMatches
      { isDirectorGeneralHealth := True
        isDirectorGeneralSocialDevelopment := True
        isDirectorGeneralBasicEducation := True
        isDirectorGeneralHigherEducationAndTraining := True
        isDirectorGeneralCommunicationsAndDigitalTechnologies := True }
      .directorGeneralHigherEducation18B ∧
    Section19A18BOfficeQualificationMatches
      { isDirectorGeneralHealth := True
        isDirectorGeneralSocialDevelopment := True
        isDirectorGeneralBasicEducation := True
        isDirectorGeneralHigherEducationAndTraining := True
        isDirectorGeneralCommunicationsAndDigitalTechnologies := True }
      .directorGeneralCommunications18B := by
  simp [Section19A18BOfficeQualificationMatches,
    Section18BDepartmentalDirectorGeneralQualified]

/-- A qualification for Social Development cannot stand in for the
departmental Director-General responsible for Health. -/
example :
    ¬ Section19A18BReportingDefinitionLinkedCompliant
      { qualification := {
          isDirectorGeneralHealth := False
          isDirectorGeneralSocialDevelopment := True
          isDirectorGeneralBasicEducation := False
          isDirectorGeneralHigherEducationAndTraining := False
          isDirectorGeneralCommunicationsAndDigitalTechnologies := False }
        qualificationIdentity := 1
        facts := {
          office := .directorGeneralHealth18B
          reportingDirectorGeneralIdentity := 1
          failedToSubmitWithinTwelveMonths := True
          reportOfFailureAndReasonsSubmittedBy28February2023 := True
          laterReportIntervalsDeterminedByParliament := True
          reportsAtEachParliamentDeterminedIntervalSubmitted := True
          instrumentLaterSubmitted := True
          instrumentThereafterIssuedOrMade := True }
         } := by
  simp [Section19A18BReportingDefinitionLinkedCompliant,
    Section19AInitialFailureReportCompliant,
    Section19AContinuingReportsCompliant,
    Section19A18BOfficeQualificationMatches,
    Section18BDepartmentalDirectorGeneralQualified]

/-! ## Section 19A(2): Ministerial regulation-reporting regressions -/

/-- The s 19A(2) reporting actor must satisfy the section 1 Minister
qualification. -/
example (link : Section19ARegulationReportingDefinitionLink)
    (h : Section19ARegulationReportingDefinitionLinkedCompliant link)
    (scope : link.facts.regulationNecessaryOrRequiredForImplementation) :
    IsDvaMinister link.qualification :=
  section19a_regulation_reporting_requires_statutory_minister link h scope

/-- A qualified Minister and the same reporting-actor identity satisfy
the section 19A(2) linked route where a regulation was submitted in time. -/
example : Section19ARegulationReportingDefinitionLinkedCompliant
    { qualification := {
        cabinetMemberResponsibleForAdministrationOfJustice := True }
      ministerIdentity := 7
      facts := {
        responsibleMinisterIdentity := 7
        regulationNecessaryOrRequiredForImplementation := True
        submittedToParliamentWithinTwelveMonths := True
        failureAndReasonsReportedByDeadline := False
        laterReportIntervalsDeterminedByParliament := False
        reportsAtEachParliamentDeterminedIntervalSubmitted := False
        laterSubmittedToParliament := True
        thereafterMade := True } } := by
  simp [Section19ARegulationReportingDefinitionLinkedCompliant,
    Section19ARegulationDutySatisfied, IsDvaMinister]

/-- A necessary regulation cannot be reported through an unqualified
Minister, even if the deadline/report facts are otherwise populated. -/
example :
    ¬ Section19ARegulationReportingDefinitionLinkedCompliant
      { qualification := {
          cabinetMemberResponsibleForAdministrationOfJustice := False }
        ministerIdentity := 1
        facts := {
          responsibleMinisterIdentity := 1
          regulationNecessaryOrRequiredForImplementation := True
          submittedToParliamentWithinTwelveMonths := True
          failureAndReasonsReportedByDeadline := True
          laterReportIntervalsDeterminedByParliament := True
          reportsAtEachParliamentDeterminedIntervalSubmitted := True
          laterSubmittedToParliament := True
          thereafterMade := True }
         } := by
  simp [Section19ARegulationReportingDefinitionLinkedCompliant,
    Section19ARegulationDutySatisfied, IsDvaMinister]

/-- If the necessary regulation missed the deadline, a failure report alone
does not discharge continuing reports after Parliament sets intervals. -/
example :
    ¬ Section19ARegulationReportingDefinitionLinkedCompliant
      { qualification := {
          cabinetMemberResponsibleForAdministrationOfJustice := True }
        ministerIdentity := 1
        facts := {
          responsibleMinisterIdentity := 1
          regulationNecessaryOrRequiredForImplementation := True
          submittedToParliamentWithinTwelveMonths := False
          failureAndReasonsReportedByDeadline := True
          laterReportIntervalsDeterminedByParliament := True
          reportsAtEachParliamentDeterminedIntervalSubmitted := False
          laterSubmittedToParliament := True
          thereafterMade := True }
         } := by
  simp [Section19ARegulationReportingDefinitionLinkedCompliant,
    Section19ARegulationDutySatisfied]



/-- Section 19A(1)(b): the section 18A qualification token must identify
the same office-holder recorded as performing the report. -/
example :
    ¬ Section19A18AReportingDefinitionLinkedCompliant
      { qualification := {
          holdsDirectorGeneralJusticeAndConstitutionalDevelopmentOffice := True }
        qualificationIdentity := 1
        facts := {
          office := .directorGeneralJustice18A
          reportingDirectorGeneralIdentity := 2
          failedToSubmitWithinTwelveMonths := True
          reportOfFailureAndReasonsSubmittedBy28February2023 := True
          laterReportIntervalsDeterminedByParliament := True
          reportsAtEachParliamentDeterminedIntervalSubmitted := True
          instrumentLaterSubmitted := True
          instrumentThereafterIssuedOrMade := True } } := by
  simp [Section19A18AReportingDefinitionLinkedCompliant,
    Section19AInitialFailureReportCompliant,
    Section19AContinuingReportsCompliant]

/-- Section 19A(1)(b): a qualified section 18B office-holder cannot satisfy
the reporting link when the report actor token identifies somebody else. -/
example :
    ¬ Section19A18BReportingDefinitionLinkedCompliant
      { qualification := {
          isDirectorGeneralHealth := True
          isDirectorGeneralSocialDevelopment := False
          isDirectorGeneralBasicEducation := False
          isDirectorGeneralHigherEducationAndTraining := False
          isDirectorGeneralCommunicationsAndDigitalTechnologies := False }
        qualificationIdentity := 1
        facts := {
          office := .directorGeneralHealth18B
          reportingDirectorGeneralIdentity := 2
          failedToSubmitWithinTwelveMonths := True
          reportOfFailureAndReasonsSubmittedBy28February2023 := True
          laterReportIntervalsDeterminedByParliament := True
          reportsAtEachParliamentDeterminedIntervalSubmitted := True
          instrumentLaterSubmitted := True
          instrumentThereafterIssuedOrMade := True } } := by
  simp [Section19A18BReportingDefinitionLinkedCompliant,
    Section19AInitialFailureReportCompliant,
    Section19AContinuingReportsCompliant,
    Section19A18BOfficeQualificationMatches,
    Section18BDepartmentalDirectorGeneralQualified]

/-- Section 19A(2): the Minister qualification and report actor must be
joined by the same identity token, not a free-standing proposition. -/
example :
    ¬ Section19ARegulationReportingDefinitionLinkedCompliant
      { qualification := {
          cabinetMemberResponsibleForAdministrationOfJustice := True }
        ministerIdentity := 1
        facts := {
          responsibleMinisterIdentity := 2
          regulationNecessaryOrRequiredForImplementation := True
          submittedToParliamentWithinTwelveMonths := True
          failureAndReasonsReportedByDeadline := True
          laterReportIntervalsDeterminedByParliament := True
          reportsAtEachParliamentDeterminedIntervalSubmitted := True
          laterSubmittedToParliament := True
          thereafterMade := True } } := by
  simp [Section19ARegulationReportingDefinitionLinkedCompliant,
    Section19ARegulationDutySatisfied, IsDvaMinister]


/-! ## Section 19A actor-link activation boundaries -/

/-- Section 19A(1)(b): where the twelve-month deadline was met, no failure
report is due and the model must not demand a reporting-actor identity join. -/
example : Section19A18AReportingDefinitionLinkedCompliant
    { qualification := {
        holdsDirectorGeneralJusticeAndConstitutionalDevelopmentOffice := False }
      qualificationIdentity := 1
      facts := {
        office := .directorGeneralHealth18B
        reportingDirectorGeneralIdentity := 2
        failedToSubmitWithinTwelveMonths := False
        reportOfFailureAndReasonsSubmittedBy28February2023 := False
        laterReportIntervalsDeterminedByParliament := False
        reportsAtEachParliamentDeterminedIntervalSubmitted := False
        instrumentLaterSubmitted := False
        instrumentThereafterIssuedOrMade := False } } := by
  simp [Section19A18AReportingDefinitionLinkedCompliant,
    Section19AInitialFailureReportCompliant,
    Section19AContinuingReportsCompliant]

/-- Section 19A(1)(b): the section 18B identity and office qualification
gates are inactive when the initial twelve-month deadline was met. -/
example : Section19A18BReportingDefinitionLinkedCompliant
    { qualification := {
        isDirectorGeneralHealth := False
        isDirectorGeneralSocialDevelopment := False
        isDirectorGeneralBasicEducation := False
        isDirectorGeneralHigherEducationAndTraining := False
        isDirectorGeneralCommunicationsAndDigitalTechnologies := False }
      qualificationIdentity := 1
      facts := {
        office := .directorGeneralJustice18A
        reportingDirectorGeneralIdentity := 2
        failedToSubmitWithinTwelveMonths := False
        reportOfFailureAndReasonsSubmittedBy28February2023 := False
        laterReportIntervalsDeterminedByParliament := False
        reportsAtEachParliamentDeterminedIntervalSubmitted := False
        instrumentLaterSubmitted := False
        instrumentThereafterIssuedOrMade := False } } := by
  simp [Section19A18BReportingDefinitionLinkedCompliant,
    Section19AInitialFailureReportCompliant,
    Section19AContinuingReportsCompliant]

/-- Section 19A(2): where no regulation was necessary or required, the
conditional Minister reporting and identity gates are inactive. -/
example : Section19ARegulationReportingDefinitionLinkedCompliant
    { qualification := {
        cabinetMemberResponsibleForAdministrationOfJustice := False }
      ministerIdentity := 1
      facts := {
        responsibleMinisterIdentity := 2
        regulationNecessaryOrRequiredForImplementation := False
        submittedToParliamentWithinTwelveMonths := False
        failureAndReasonsReportedByDeadline := False
        laterReportIntervalsDeterminedByParliament := False
        reportsAtEachParliamentDeterminedIntervalSubmitted := False
        laterSubmittedToParliament := False
        thereafterMade := False } } := by
  simp [Section19ARegulationReportingDefinitionLinkedCompliant,
    Section19ARegulationDutySatisfied]

/-- Section 4A(9): an application with no safety-monitoring notice issued
does not require fictitious notice or service-return repository records. -/
example :
    Section4AClerkAdministrationCompliant
      { clerkIdentity := 1
        qualification := {
          appointedUnderMagistratesCourtsActSection13 := True
          isAssistantClerkSoAppointed := False }
        applicationOutcomeNotified := True
        noticeIssued := False
        noticeServedOnRespondent := False
        respondentReturnOfServiceReceived := False
        stationCommanderReturnOfServiceReceived := False
        complainantNotifiedOfService := False
        certifiedNoticeCopyForwardedToComplainant := False
        applicationCaptured := True
        noticeCaptured := False
        respondentReturnOfServiceCaptured := False
        stationCommanderReturnOfServiceCaptured := False
        otherPrescribedInformationCaptured := True } := by
  simp [Section4AClerkAdministrationCompliant, IsDvaClerkOfCourt]

/-- Section 4A(9): once a notice is issued, both the notice record and the
certified copy to the complainant are required. -/
example :
    ¬ Section4AClerkAdministrationCompliant
      { clerkIdentity := 1
        qualification := {
          appointedUnderMagistratesCourtsActSection13 := True
          isAssistantClerkSoAppointed := False }
        applicationOutcomeNotified := True
        noticeIssued := True
        noticeServedOnRespondent := False
        respondentReturnOfServiceReceived := False
        stationCommanderReturnOfServiceReceived := False
        complainantNotifiedOfService := False
        certifiedNoticeCopyForwardedToComplainant := True
        applicationCaptured := True
        noticeCaptured := False
        respondentReturnOfServiceCaptured := False
        stationCommanderReturnOfServiceCaptured := False
        otherPrescribedInformationCaptured := True } := by
  simp [Section4AClerkAdministrationCompliant, IsDvaClerkOfCourt]

/-- Section 4A(9): receipt of each service return independently triggers
capture of that return; complainant notification follows respondent service
or receipt of the respondent return. -/
example :
    Section4AClerkAdministrationCompliant
      { clerkIdentity := 1
        qualification := {
          appointedUnderMagistratesCourtsActSection13 := True
          isAssistantClerkSoAppointed := False }
        applicationOutcomeNotified := True
        noticeIssued := True
        noticeServedOnRespondent := False
        respondentReturnOfServiceReceived := True
        stationCommanderReturnOfServiceReceived := True
        complainantNotifiedOfService := True
        certifiedNoticeCopyForwardedToComplainant := True
        applicationCaptured := True
        noticeCaptured := True
        respondentReturnOfServiceCaptured := True
        stationCommanderReturnOfServiceCaptured := True
        otherPrescribedInformationCaptured := True } := by
  simp [Section4AClerkAdministrationCompliant, IsDvaClerkOfCourt]



/-- Section 4A(9): a clerk without either statutory appointment
route cannot satisfy the notice-administration duty, even when every
procedural record is otherwise complete. -/
example :
    ¬ Section4AClerkAdministrationCompliant
      { clerkIdentity := 2
        qualification := {
          appointedUnderMagistratesCourtsActSection13 := False
          isAssistantClerkSoAppointed := False }
        applicationOutcomeNotified := True
        noticeIssued := False
        noticeServedOnRespondent := False
        respondentReturnOfServiceReceived := False
        stationCommanderReturnOfServiceReceived := False
        complainantNotifiedOfService := False
        certifiedNoticeCopyForwardedToComplainant := False
        applicationCaptured := True
        noticeCaptured := False
        respondentReturnOfServiceCaptured := False
        stationCommanderReturnOfServiceCaptured := False
        otherPrescribedInformationCaptured := True } := by
  simp [Section4AClerkAdministrationCompliant, IsDvaClerkOfCourt]

/-- The section 1 definition expressly includes an appointed assistant clerk. -/
example :
    IsDvaClerkOfCourt
      { appointedUnderMagistratesCourtsActSection13 := False
        isAssistantClerkSoAppointed := True } := by
  simp [IsDvaClerkOfCourt]

/-- Section 4A(6)-(9): if a notice is issued, it must pass the court's
sworn-information gateway and the service duties must be satisfied. -/
example (f : Section4ANoticeLifecycleFacts)
    (h : Section4ANoticeLifecycleCompliant f)
    (hIssued : f.noticeIssued) :
    Section4ANoticeIssuanceGateway f.issuance :=
  section4a_lifecycle_issued_notice_requires_gateway f h hIssued

/-- Section 4A(6): a notice cannot be treated as compliant when issued
without the two court-attributed statutory findings. -/
example (f : Section4ANoticeLifecycleFacts)
    (hIssued : f.noticeIssued)
    (hInvalid : ¬ Section4ANoticeIssuanceGateway f.issuance) :
    ¬ Section4ANoticeLifecycleCompliant f := by
  intro h
  exact hInvalid (section4a_lifecycle_issued_notice_requires_gateway f h hIssued)

/-- Section 4A(9): where no notice is issued, the clerk model cannot
invent a notice-issuance record. -/
example (f : Section4ANoticeLifecycleFacts)
    (h : Section4ANoticeLifecycleCompliant f)
    (hNotIssued : ¬ f.noticeIssued) :
    ¬ f.clerkAdministration.noticeIssued :=
  section4a_lifecycle_no_notice_no_clerk_issue f h hNotIssued

/-- Section 4A(8): an issued notice must be served on both statutory
recipients in the prescribed manner, with the annexure withheld. -/
example (f : Section4ANoticeLifecycleFacts)
    (h : Section4ANoticeLifecycleCompliant f)
    (hIssued : f.noticeIssued) :
    Section4ANoticeServiceCompliant f.service :=
  section4a_lifecycle_issued_notice_requires_service f h hIssued


/-- Section 8(4)(b): the arrest branch is driven by a SAPS-member suspicion
specifically concerning harm to the complainant caused by the alleged breach. -/
example :
    Section8BreachResponseCompliant
      { warrantAndPrescribedBreachAffidavitPresented := True
        reasonableSuspicionAssessment := {
          basis := {
            evidenceSourceIdentified := True
            factsAvailableAtDecision := True
            relevantFactorsConsidered := True
            reasonsRecorded := True }
          decisionMaker := .sapsMember
          outcome := .reasonableGroundsToSuspectHarm }
        riskToSafetyHealthWellbeingOrPropertyConsidered := True
        seriousnessOfAllegedBreachConsidered := True
        timeSinceAllegedBreachConsidered := True
        priorHarmInDomesticRelationshipConsidered := True
        memberImmediatelyArrestsRespondent := True
        prescribedWrittenNoticeHandedToRespondent := False
        prescribedWrittenNoticeImmediatelyHandedToRespondent := False
        writtenNoticeInPrescribedForm := False
        respondentNameResidentialWorkAddressAndOccupationOrStatusSpecified := False
        courtAndAppearanceDateAndTimeSpecified := False
        section17_1_aChargeSpecified := False
        memberSignedCertificateOfHandingAndExplanation := False
        duplicateOriginalImmediatelyForwardedToClerk := False } := by
  simp [Section8BreachResponseCompliant,
    Section8HarmSuspicionAssessment.SAPSMemberAssessmentMade]

/-- Section 8(4)(c): the insufficient-grounds opinion belongs to the SAPS
member; an applicant's or other actor's view cannot activate the notice path. -/
example :
    ¬ Section8BreachResponseCompliant
      { warrantAndPrescribedBreachAffidavitPresented := True
        reasonableSuspicionAssessment := {
          basis := {
            evidenceSourceIdentified := True
            factsAvailableAtDecision := True
            relevantFactorsConsidered := True
            reasonsRecorded := True }
          decisionMaker := .applicant
          outcome := .insufficientGroundsForArrest }
        riskToSafetyHealthWellbeingOrPropertyConsidered := True
        seriousnessOfAllegedBreachConsidered := True
        timeSinceAllegedBreachConsidered := True
        priorHarmInDomesticRelationshipConsidered := True
        memberImmediatelyArrestsRespondent := False
        prescribedWrittenNoticeHandedToRespondent := True
        prescribedWrittenNoticeImmediatelyHandedToRespondent := True
        writtenNoticeInPrescribedForm := True
        respondentNameResidentialWorkAddressAndOccupationOrStatusSpecified := True
        courtAndAppearanceDateAndTimeSpecified := True
        section17_1_aChargeSpecified := True
        memberSignedCertificateOfHandingAndExplanation := True
        duplicateOriginalImmediatelyForwardedToClerk := True } := by
  simp [Section8BreachResponseCompliant,
    Section8HarmSuspicionAssessment.SAPSMemberAssessmentMade]

/-- Section 8(4)(b): a suspicion attributed to an unrelated actor cannot
satisfy the SAPS member's statutory arrest assessment. -/
example :
    ¬ Section8BreachResponseCompliant
      { warrantAndPrescribedBreachAffidavitPresented := True
        reasonableSuspicionAssessment := {
          basis := {
            evidenceSourceIdentified := True
            factsAvailableAtDecision := True
            relevantFactorsConsidered := True
            reasonsRecorded := True }
          decisionMaker := .applicant
          outcome := .reasonableGroundsToSuspectHarm }
        riskToSafetyHealthWellbeingOrPropertyConsidered := True
        seriousnessOfAllegedBreachConsidered := True
        timeSinceAllegedBreachConsidered := True
        priorHarmInDomesticRelationshipConsidered := True
        memberImmediatelyArrestsRespondent := True
        prescribedWrittenNoticeHandedToRespondent := False
        prescribedWrittenNoticeImmediatelyHandedToRespondent := False
        writtenNoticeInPrescribedForm := False
        respondentNameResidentialWorkAddressAndOccupationOrStatusSpecified := False
        courtAndAppearanceDateAndTimeSpecified := False
        section17_1_aChargeSpecified := False
        memberSignedCertificateOfHandingAndExplanation := False
        duplicateOriginalImmediatelyForwardedToClerk := False } := by
  intro hCompliant
  change True → _ at hCompliant
  have hActor : OpenTexturedDecisionMaker.applicant =
      OpenTexturedDecisionMaker.sapsMember :=
    (hCompliant True.intro).1
  cases hActor

/-- Section 8(4): the arrest and written-notice fallback paths cannot both
be executed for the same assessment. -/
example :
    ¬ Section8BreachResponseCompliant
      { warrantAndPrescribedBreachAffidavitPresented := True
        reasonableSuspicionAssessment := {
          basis := {
            evidenceSourceIdentified := True
            factsAvailableAtDecision := True
            relevantFactorsConsidered := True
            reasonsRecorded := True }
          decisionMaker := .sapsMember
          outcome := .reasonableGroundsToSuspectHarm }
        riskToSafetyHealthWellbeingOrPropertyConsidered := True
        seriousnessOfAllegedBreachConsidered := True
        timeSinceAllegedBreachConsidered := True
        priorHarmInDomesticRelationshipConsidered := True
        memberImmediatelyArrestsRespondent := True
        prescribedWrittenNoticeHandedToRespondent := True
        prescribedWrittenNoticeImmediatelyHandedToRespondent := True
        writtenNoticeInPrescribedForm := True
        respondentNameResidentialWorkAddressAndOccupationOrStatusSpecified := True
        courtAndAppearanceDateAndTimeSpecified := True
        section17_1_aChargeSpecified := True
        memberSignedCertificateOfHandingAndExplanation := True
        duplicateOriginalImmediatelyForwardedToClerk := True } := by
  simp [Section8BreachResponseCompliant,
    Section8HarmSuspicionAssessment.SAPSMemberAssessmentMade]



/-- Section 4A(2): filing with the clerk is a complete statutory lodgement
route when the application is otherwise eligible. -/
example :
    Section4AApplicationPermitted
      { applicantIsComplainant := True
        complainantAndRespondentShareJointResidence := True
        submissionWindow := .withSection4Application
        simultaneousWithSection4Application := True
        noInterimOrderIssued := False
        beforeFinalOrderOrDischarge := False
        interimOrFinalOrderInForce := False
        prescribedFormAndManner := False
        courtHasJurisdiction := True
        lodgement := {
          route := .withCourtClerk
          lodgedWithCourtClerk := True
          submittedToCourtElectronicAddress := False } } := by
  simp [Section4AApplicationPermitted, Section4AWindowPermitted, Section4AFormAndMannerSatisfied,
    Section4ALodgementCompliant]

/-- Section 4A(2): electronic submission to the court's electronic address
is an independent permitted lodgement route. -/
example :
    Section4AApplicationPermitted
      { applicantIsComplainant := True
        complainantAndRespondentShareJointResidence := True
        submissionWindow := .withSection4Application
        simultaneousWithSection4Application := True
        noInterimOrderIssued := False
        beforeFinalOrderOrDischarge := False
        interimOrFinalOrderInForce := False
        prescribedFormAndManner := True
        courtHasJurisdiction := True
        lodgement := {
          route := .electronicCourtAddress
          lodgedWithCourtClerk := False
          submittedToCourtElectronicAddress := True } } := by
  simp [Section4AApplicationPermitted, Section4AWindowPermitted, Section4AFormAndMannerSatisfied,
    Section4ALodgementCompliant]

/-- Section 4A(2): evidence of electronic submission cannot cure failure
to lodge through the selected clerk-filing route. -/
example :
    ¬ Section4AApplicationPermitted
      { applicantIsComplainant := True
        complainantAndRespondentShareJointResidence := True
        submissionWindow := .withSection4Application
        simultaneousWithSection4Application := True
        noInterimOrderIssued := False
        beforeFinalOrderOrDischarge := False
        interimOrFinalOrderInForce := False
        prescribedFormAndManner := True
        courtHasJurisdiction := True
        lodgement := {
          route := .withCourtClerk
          lodgedWithCourtClerk := False
          submittedToCourtElectronicAddress := True } } := by
  simp [Section4AApplicationPermitted, Section4AWindowPermitted, Section4AFormAndMannerSatisfied,
    Section4AFormAndMannerSatisfied, Section4ALodgementCompliant]

/-- Section 4A(1)(a): the no-interim-order window before final order or
discharge does not acquire the form/manner condition found only in (1)(b). -/
example :
    Section4AApplicationPermitted
      { applicantIsComplainant := True
        complainantAndRespondentShareJointResidence := True
        submissionWindow := .beforeFinalOrderOrDischargeWithoutInterimOrder
        simultaneousWithSection4Application := False
        noInterimOrderIssued := True
        beforeFinalOrderOrDischarge := True
        interimOrFinalOrderInForce := False
        prescribedFormAndManner := False
        courtHasJurisdiction := True
        lodgement := {
          route := .withCourtClerk
          lodgedWithCourtClerk := True
          submittedToCourtElectronicAddress := False } } := by
  simp [Section4AApplicationPermitted, Section4AWindowPermitted, Section4AFormAndMannerSatisfied,
    Section4AFormAndMannerSatisfied, Section4ALodgementCompliant]

/-- Section 4A(1)(b): an application while an interim/final order is in
force requires the prescribed form and manner. -/
example :
    ¬ Section4AApplicationPermitted
      { applicantIsComplainant := True
        complainantAndRespondentShareJointResidence := True
        submissionWindow := .whileInterimOrFinalOrderInForce
        simultaneousWithSection4Application := False
        noInterimOrderIssued := False
        beforeFinalOrderOrDischarge := False
        interimOrFinalOrderInForce := True
        prescribedFormAndManner := False
        courtHasJurisdiction := True
        lodgement := {
          route := .withCourtClerk
          lodgedWithCourtClerk := True
          submittedToCourtElectronicAddress := False } } := by
  simp [Section4AApplicationPermitted, Section4AWindowPermitted, Section4AFormAndMannerSatisfied,
    Section4AFormAndMannerSatisfied, Section4ALodgementCompliant]

/-- Section 4A(1): a person who is not the complainant cannot use the
complainant-only application route. -/
example :
    ¬ Section4AApplicationPermitted
      { applicantIsComplainant := False
        complainantAndRespondentShareJointResidence := True
        submissionWindow := .withSection4Application
        simultaneousWithSection4Application := True
        noInterimOrderIssued := False
        beforeFinalOrderOrDischarge := False
        interimOrFinalOrderInForce := False
        prescribedFormAndManner := False
        courtHasJurisdiction := True
        lodgement := {
          route := .withCourtClerk
          lodgedWithCourtClerk := True
          submittedToCourtElectronicAddress := False } } := by
  simp [Section4AApplicationPermitted, Section4AWindowPermitted, Section4AFormAndMannerSatisfied,
    Section4AFormAndMannerSatisfied, Section4ALodgementCompliant]


/-- Section 4A(4)-(5): the clerk's submission precedes the court's
consideration, and both steps are completed as soon as reasonably possible. -/
example :
    Section4AProcessingCompliant
      { clerkIdentity := 1
        applicationLodged := True
        clerkSubmitsAsSoonAsReasonablyPossible := True
        courtConsidersAsSoonAsReasonablyPossible := True
        clerkSubmissionPrecedesCourtConsideration := True
        additionalEvidenceReceived := False
        additionalEvidenceFormsPartOfRecord := False } := by
  simp [Section4AProcessingCompliant]

/-- Section 4A(4)-(5): court consideration cannot be treated as compliant
if it precedes the clerk's statutory submission of the application. -/
example :
    ¬ Section4AProcessingCompliant
      { clerkIdentity := 1
        applicationLodged := True
        clerkSubmitsAsSoonAsReasonablyPossible := True
        courtConsidersAsSoonAsReasonablyPossible := True
        clerkSubmissionPrecedesCourtConsideration := False
        additionalEvidenceReceived := False
        additionalEvidenceFormsPartOfRecord := False } := by
  simp [Section4AProcessingCompliant]


/-- Section 4A(12): consultation remains mandatory even where no national
instructions are necessary, and no unnecessary instruction is demanded. -/
example :
    Section4ANationalInstructionDuty
      { nationalCommissionerConsultedJusticeDirectorGeneral := True
        nationalInstructionsNecessary := False
        nationalCommissionerIssuedNecessaryInstructions := False
        consultationPrecedesIssuance := False } := by
  simp [Section4ANationalInstructionDuty]

/-- Section 4A(12): where national instructions are necessary, the National
Commissioner must issue them after consulting the Justice Director-General. -/
example :
    Section4ANationalInstructionDuty
      { nationalCommissionerConsultedJusticeDirectorGeneral := True
        nationalInstructionsNecessary := True
        nationalCommissionerIssuedNecessaryInstructions := True
        consultationPrecedesIssuance := True } := by
  simp [Section4ANationalInstructionDuty]

/-- Section 4A(12): necessary national instructions cannot be omitted. -/
example :
    ¬ Section4ANationalInstructionDuty
      { nationalCommissionerConsultedJusticeDirectorGeneral := True
        nationalInstructionsNecessary := True
        nationalCommissionerIssuedNecessaryInstructions := False
        consultationPrecedesIssuance := False } := by
  simp [Section4ANationalInstructionDuty]


/-- Section 4A(11): the station commander may file the expiry report with
the prescribed information and in the prescribed manner. -/
example :
    Section4AExpiryReportDuty
      { noticePeriodExpired := True
        submitter := .stationCommander
        reportFiled := True
        prescribedInformationIncluded := True
        filedWithClerkInPrescribedManner := True } := by
  simp [Section4AExpiryReportDuty]

/-- Section 4A(11): a delegate is also a permitted report submitter. -/
example :
    Section4AExpiryReportDuty
      { noticePeriodExpired := True
        submitter := .stationCommanderDelegate
        reportFiled := True
        prescribedInformationIncluded := True
        filedWithClerkInPrescribedManner := True } := by
  simp [Section4AExpiryReportDuty]

/-- Section 4A(11): expiry of the monitoring period activates the report
duty; a report that is not filed is non-compliant. -/
example :
    ¬ Section4AExpiryReportDuty
      { noticePeriodExpired := True
        submitter := .stationCommander
        reportFiled := False
        prescribedInformationIncluded := True
        filedWithClerkInPrescribedManner := True } := by
  simp [Section4AExpiryReportDuty]


/-- Section 4A(7): a monitoring direction must assign a member under the
command of the station commander servicing the complainant's area. -/
example :
    Section4AMonitoringTermsCompliant
      { stationCommanderServesComplainantArea := True
        memberUnderStationCommand := True
        periodSpecified := True
        conditionsSpecified := True
        electronicWellbeingContactsOrdered := True
        regularResidenceVisitsAndPrivateCommunicationOrdered := False
        entryActionIncludedInNotice := False
        memberPreventedFromSeeingComplainant := False
        entryToSeeAndCommunicatePrivately := False
        resistanceAgainstEntry := False
        forceUsedToOvercomeResistance := False
        forceWithinReasonableNecessity := False } := by
  simp [Section4AMonitoringTermsCompliant]

/-- Section 4A(7): a member outside the station command cannot satisfy
the monitoring direction, even where the other terms are complete. -/
example :
    ¬ Section4AMonitoringTermsCompliant
      { stationCommanderServesComplainantArea := True
        memberUnderStationCommand := False
        periodSpecified := True
        conditionsSpecified := True
        electronicWellbeingContactsOrdered := True
        regularResidenceVisitsAndPrivateCommunicationOrdered := False
        entryActionIncludedInNotice := False
        memberPreventedFromSeeingComplainant := False
        entryToSeeAndCommunicatePrivately := False
        resistanceAgainstEntry := False
        forceUsedToOvercomeResistance := False
        forceWithinReasonableNecessity := False } := by
  simp [Section4AMonitoringTermsCompliant]


/-- Section 4A(7)(c): force may be used to overcome actual resistance
only where the member is prevented from seeing the complainant and the
force is no more than reasonably required. -/
example :
    Section4AMonitoringTermsCompliant
      { stationCommanderServesComplainantArea := True
        memberUnderStationCommand := True
        periodSpecified := True
        conditionsSpecified := True
        electronicWellbeingContactsOrdered := False
        regularResidenceVisitsAndPrivateCommunicationOrdered := False
        entryActionIncludedInNotice := True
        memberPreventedFromSeeingComplainant := True
        entryToSeeAndCommunicatePrivately := True
        resistanceAgainstEntry := True
        forceUsedToOvercomeResistance := True
        forceWithinReasonableNecessity := True } := by
  simp [Section4AMonitoringTermsCompliant]

/-- Section 4A(7)(c): force cannot be justified by reasonable extent alone
when there is no resistance against entry to overcome. -/
example :
    ¬ Section4AMonitoringTermsCompliant
      { stationCommanderServesComplainantArea := True
        memberUnderStationCommand := True
        periodSpecified := True
        conditionsSpecified := True
        electronicWellbeingContactsOrdered := False
        regularResidenceVisitsAndPrivateCommunicationOrdered := False
        entryActionIncludedInNotice := True
        memberPreventedFromSeeingComplainant := True
        entryToSeeAndCommunicatePrivately := True
        resistanceAgainstEntry := False
        forceUsedToOvercomeResistance := True
        forceWithinReasonableNecessity := True } := by
  simp [Section4AMonitoringTermsCompliant]


/-- Section 4A(8): service on both the station commander and respondent
in the prescribed manner, while withholding the annexure, is compliant. -/
example :
    Section4ANoticeServiceCompliant
      { servedOnStationCommander := True
        servedOnRespondent := True
        servedInPrescribedManner := True
        annexureDisclosedToRespondent := False } := by
  simp [Section4ANoticeServiceCompliant]

/-- Section 4A(8): service on both recipients is insufficient if the
prescribed manner of service was not followed. -/
example :
    ¬ Section4ANoticeServiceCompliant
      { servedOnStationCommander := True
        servedOnRespondent := True
        servedInPrescribedManner := False
        annexureDisclosedToRespondent := False } := by
  simp [Section4ANoticeServiceCompliant]

/-- Section 4A(8): prescribed service cannot cure disclosure of the
electronic-contact annexure to the respondent. -/
example :
    ¬ Section4ANoticeServiceCompliant
      { servedOnStationCommander := True
        servedOnRespondent := True
        servedInPrescribedManner := True
        annexureDisclosedToRespondent := True } := by
  simp [Section4ANoticeServiceCompliant]


/-- Section 8(6): if a warrant is handed to a SAPS member but no
simultaneous criminal charge is applicable, the conditional explanation
duties do not demand an inapplicable explanation. -/
example :
    Section8ComplainantInformationDuty
      { warrantHandedToSAPSMember := True
        criminalChargeApplicable := False
        rightToLayCriminalChargeExplained := False
        methodOfLayingChargeExplained := False } := by
  simp [Section8ComplainantInformationDuty]

/-- Section 8(6): where a simultaneous criminal charge is applicable, the
member must explain both the right and the method of laying the charge. -/
example :
    Section8ComplainantInformationDuty
      { warrantHandedToSAPSMember := True
        criminalChargeApplicable := True
        rightToLayCriminalChargeExplained := True
        methodOfLayingChargeExplained := True } := by
  simp [Section8ComplainantInformationDuty]

/-- Section 8(6): where a charge is applicable, omission of the method
explanation is non-compliant even if the right itself is explained. -/
example :
    ¬ Section8ComplainantInformationDuty
      { warrantHandedToSAPSMember := True
        criminalChargeApplicable := True
        rightToLayCriminalChargeExplained := True
        methodOfLayingChargeExplained := False } := by
  simp [Section8ComplainantInformationDuty]


/-! ## Sections 2A and 2B — defined report-recipient regressions -/

def section2TestSocialWorkerRecipientLink : ReportRecipientDefinitionLink :=
  { qualificationIdentity := 201
    qualification := .socialWorker {
      registeredUnderSocialServiceProfessionsActSection17 := True } }

def section2TestSAPSRecipientLink : ReportRecipientDefinitionLink :=
  { qualificationIdentity := 202
    qualification := .sapsMember {
      qualifiesAsMemberUnderSAPSActSection1 := True } }

/-- A registered social worker can be the defined recipient. -/
example : ReportRecipientDefinitionLinked .socialWorker (some 201)
    section2TestSocialWorkerRecipientLink := by
  simp [ReportRecipientDefinitionLinked, ReportRecipientQualificationMatches,
    IsDvaSocialWorker, section2TestSocialWorkerRecipientLink]

/-- A qualified SAPS member can be the defined recipient. -/
example : ReportRecipientDefinitionLinked .sapsMember (some 202)
    section2TestSAPSRecipientLink := by
  simp [ReportRecipientDefinitionLinked, ReportRecipientQualificationMatches,
    IsDvaSAPSMember, section2TestSAPSRecipientLink]

/-- A social-worker recipient must satisfy the DVA s 1 registration
definition. -/
example : ¬ ReportRecipientDefinitionLinked .socialWorker (some 201)
    { qualificationIdentity := 201
      qualification := .socialWorker {
        registeredUnderSocialServiceProfessionsActSection17 := False } } := by
  simp [ReportRecipientDefinitionLinked, ReportRecipientQualificationMatches,
    IsDvaSocialWorker]

/-- A SAPS-member recipient must satisfy the defined SAPS membership route. -/
example : ¬ ReportRecipientDefinitionLinked .sapsMember (some 202)
    { qualificationIdentity := 202
      qualification := .sapsMember {
        qualifiesAsMemberUnderSAPSActSection1 := False } } := by
  simp [ReportRecipientDefinitionLinked, ReportRecipientQualificationMatches,
    IsDvaSAPSMember]

/-- The social-worker and SAPS-member qualification constructors cannot be
interchanged. -/
example : ¬ ReportRecipientDefinitionLinked .socialWorker (some 201)
    section2TestSAPSRecipientLink := by
  simp [ReportRecipientDefinitionLinked, ReportRecipientQualificationMatches,
    section2TestSAPSRecipientLink]

/-- The qualification identity must match the identity on the report facts. -/
example : ¬ ReportRecipientDefinitionLinked .socialWorker (some 203)
    section2TestSocialWorkerRecipientLink := by
  simp [ReportRecipientDefinitionLinked, ReportRecipientQualificationMatches,
    section2TestSocialWorkerRecipientLink]

/-- Missing recipient identity evidence cannot be silently treated as a
qualified recipient. -/
example : ¬ ReportRecipientDefinitionLinked .socialWorker none
    section2TestSocialWorkerRecipientLink := by
  simp [ReportRecipientDefinitionLinked, ReportRecipientQualificationMatches,
    section2TestSocialWorkerRecipientLink]

/-- The section 2A wrapper retains the base reporting duty and the recipient
qualification link together. -/
example (link : Section2ARecipientDefinitionLink)
    (h : Section2ARecipientDefinitionLinkedCompliant link) :
    ReportRecipientDefinitionLinked link.facts.recipient
      link.facts.recipientIdentity link.recipientLink :=
  section2a_recipient_link_preserves_defined_recipient link h

/-- The section 2B wrapper retains the initial recipient route separately. -/
example (link : Section2BRecipientDefinitionLink)
    (h : Section2BRecipientDefinitionLinkedCompliant link) :
    Section2BInitialRecipientDefinitionLinked link.facts.initialRecipient
      link.facts.initialRecipientIdentity link.initialRecipientEvidence :=
  section2b_initial_recipient_link_preserves_definition link h

/-- The section 2B wrapper separately retains the prescribed-submission
recipient qualification; no same-person equality is imposed across stages. -/
example (link : Section2BRecipientDefinitionLink)
    (h : Section2BRecipientDefinitionLinkedCompliant link) :
    ReportRecipientDefinitionLinked link.facts.submissionRecipient
      link.facts.submissionRecipientIdentity link.submissionRecipientLink :=
  section2b_submission_recipient_link_preserves_definition link h

/-- Under s 2B(1), a registered social worker may receive the initial report. -/
example : Section2BInitialRecipientDefinitionLinked .socialWorker (some 211)
    (.socialWorker 211 {
      registeredUnderSocialServiceProfessionsActSection17 := True }) := by
  simp [Section2BInitialRecipientDefinitionLinked, IsDvaSocialWorker]

/-- The initial social-worker route requires the DVA s 1 registration
qualification and matching recipient identity. -/
example : ¬ Section2BInitialRecipientDefinitionLinked .socialWorker (some 211)
    (.socialWorker 212 {
      registeredUnderSocialServiceProfessionsActSection17 := True }) := by
  simp [Section2BInitialRecipientDefinitionLinked]

example : ¬ Section2BInitialRecipientDefinitionLinked .socialWorker (some 211)
    (.socialWorker 211 {
      registeredUnderSocialServiceProfessionsActSection17 := False }) := by
  simp [Section2BInitialRecipientDefinitionLinked, IsDvaSocialWorker]

/-- The initial s 2B(1) institutional SAPS route is not misrepresented as
an individual SAPS-member recipient. -/
example : Section2BInitialRecipientDefinitionLinked .southAfricanPoliceService
    none .southAfricanPoliceService := by
  simp [Section2BInitialRecipientDefinitionLinked]

example : ¬ Section2BInitialRecipientDefinitionLinked .southAfricanPoliceService
    (some 212) .southAfricanPoliceService := by
  simp [Section2BInitialRecipientDefinitionLinked]

example : ¬ Section2BInitialRecipientDefinitionLinked .socialWorker (some 211)
    .southAfricanPoliceService := by
  simp [Section2BInitialRecipientDefinitionLinked]



/-! ## Section 8(6) — section 1 SAPS-member definition-use regressions -/

def section8TestSAPSMemberLink : Section8SAPSMemberDefinitionLink :=
  { qualification := { qualifiesAsMemberUnderSAPSActSection1 := True }
    qualificationIdentity := 81
    facts := {
      warrantHandedToSAPSMember := True
      sapsMemberIdentity := some 81
      criminalChargeApplicable := True
      rightToLayCriminalChargeExplained := True
      methodOfLayingChargeExplained := True } }

/-- The member who receives the warrant must be a qualified SAPS member
with the same identity recorded on the handover facts. -/
example : Section8SAPSMemberDefinitionLinkedCompliant
    section8TestSAPSMemberLink := by
  simp [Section8SAPSMemberDefinitionLinkedCompliant,
    Section8ComplainantInformationDuty, IsDvaSAPSMember,
    section8TestSAPSMemberLink]

/-- An unqualified person cannot satisfy the section 8(6) member role. -/
example : ¬ Section8SAPSMemberDefinitionLinkedCompliant
    { section8TestSAPSMemberLink with
      qualification := { qualifiesAsMemberUnderSAPSActSection1 := False } } := by
  simp [Section8SAPSMemberDefinitionLinkedCompliant,
    Section8ComplainantInformationDuty, IsDvaSAPSMember,
    section8TestSAPSMemberLink]

/-- A different identity cannot be substituted for the member who received
the warrant. -/
example : ¬ Section8SAPSMemberDefinitionLinkedCompliant
    { section8TestSAPSMemberLink with qualificationIdentity := 82 } := by
  simp [Section8SAPSMemberDefinitionLinkedCompliant,
    Section8ComplainantInformationDuty, IsDvaSAPSMember,
    section8TestSAPSMemberLink]

/-- Missing recipient identity evidence cannot pass the linked section 8(6)
route. -/
example : ¬ Section8SAPSMemberDefinitionLinkedCompliant
    { section8TestSAPSMemberLink with
      facts := { section8TestSAPSMemberLink.facts with
        sapsMemberIdentity := none } } := by
  simp [Section8SAPSMemberDefinitionLinkedCompliant,
    Section8ComplainantInformationDuty, IsDvaSAPSMember,
    section8TestSAPSMemberLink]

/-- If no warrant is handed to a SAPS member, this conditional link does
not invent a member qualification or identity requirement. -/
example : Section8SAPSMemberDefinitionLinkedCompliant
    { qualification := { qualifiesAsMemberUnderSAPSActSection1 := False }
      qualificationIdentity := 82
      facts := {
        warrantHandedToSAPSMember := False
        sapsMemberIdentity := none
        criminalChargeApplicable := False
        rightToLayCriminalChargeExplained := False
        methodOfLayingChargeExplained := False } } := by
  simp [Section8SAPSMemberDefinitionLinkedCompliant,
    Section8ComplainantInformationDuty, IsDvaSAPSMember]


end DomesticViolenceAct





namespace DomesticViolenceAct

/-! ## Section 1 Minister definition ↔ ss 5B(9), 9(3)(b)(i) and 19(1) -/

def section5BTestMinisterialTariffLink :
    Section5BMinisterialTariffDefinitionLink :=
  { qualification := {
      cabinetMemberResponsibleForAdministrationOfJustice := True }
    ministerIdentity := 501
    noticeIssuerIdentity := 501
    noticeDate := ⟨2023,3,31⟩
    ministerialPortfolio := .justiceAndCorrectionalServices
    noticePublishedInGazette := True
    tariffsAreReasonable := True
    schedule := ecspTariffSchedule }

def section9TestMinisterialWeaponValueLink :
    Section9MinisterWeaponValueDefinitionLink :=
  { qualification := {
      cabinetMemberResponsibleForAdministrationOfJustice := True }
    ministerIdentity := 901
    determinationIssuerIdentity := 901
    determinationDate := ⟨2023,3,31⟩
    ministerialPortfolio := .justiceAndCorrectionalServices
    determinationPublishedInGazette := True
    determination := r3283WeaponValueDetermination }

def section19TestMinisterialRegulationLink :
    Section19MinisterRegulationDefinitionLink :=
  { qualification := {
      cabinetMemberResponsibleForAdministrationOfJustice := True }
    qualificationIdentity := 1901
    facts := {
      regulationMadeUnderSection19_1 := True
      regulationMakerIdentity := some 1901
      regulationDate := ⟨2023,3,31⟩
      ministerialPortfolio := .justiceAndCorrectionalServices
      matter := .prescribedForm } }

/-- Section 5B(9): the R.3281 tariff notice is linked to a qualified
Minister, the same issuer identity, Gazette publication and the recorded
three-event schedule. Reasonableness remains an explicit assessment. -/
example : Section5BMinisterialTariffDefinitionLinked
    section5BTestMinisterialTariffLink := by
  simp [Section5BMinisterialTariffDefinitionLinked,
    IsDvaMinister, ministerResponsibleOn, ResponsibilityDate.code,
    ministerialTransferEffectiveDate, section5BTestMinisterialTariffLink]

/-- An unqualified office-holder cannot issue the section 5B(9) tariff notice. -/
example : ¬ Section5BMinisterialTariffDefinitionLinked
    { section5BTestMinisterialTariffLink with
      qualification := {
        cabinetMemberResponsibleForAdministrationOfJustice := False } } := by
  simp [Section5BMinisterialTariffDefinitionLinked,
    IsDvaMinister, ministerResponsibleOn, ResponsibilityDate.code,
    ministerialTransferEffectiveDate, section5BTestMinisterialTariffLink]

/-- A tariff notice cannot be attributed to a different Minister identity. -/
example : ¬ Section5BMinisterialTariffDefinitionLinked
    { section5BTestMinisterialTariffLink with noticeIssuerIdentity := 502 } := by
  simp [Section5BMinisterialTariffDefinitionLinked,
    IsDvaMinister, ministerResponsibleOn, ResponsibilityDate.code,
    ministerialTransferEffectiveDate, section5BTestMinisterialTariffLink]

/-- Section 9(3)(b)(i): the R.3283 R200 determination is linked to the
qualified Minister and same issuer identity. -/
example : Section9MinisterWeaponValueDefinitionLinked
    section9TestMinisterialWeaponValueLink := by
  simp [Section9MinisterWeaponValueDefinitionLinked,
    IsDvaMinister, ministerResponsibleOn, ResponsibilityDate.code,
    ministerialTransferEffectiveDate, section9TestMinisterialWeaponValueLink]

/-- A non-Minister cannot supply the section 9(3)(b)(i) threshold. -/
example : ¬ Section9MinisterWeaponValueDefinitionLinked
    { section9TestMinisterialWeaponValueLink with
      qualification := {
        cabinetMemberResponsibleForAdministrationOfJustice := False } } := by
  simp [Section9MinisterWeaponValueDefinitionLinked,
    IsDvaMinister, ministerResponsibleOn, ResponsibilityDate.code,
    ministerialTransferEffectiveDate, section9TestMinisterialWeaponValueLink]

/-- A weapon-value determination cannot be substituted from a different
Ministerial identity or an unpromulgated notice. -/
example : ¬ Section9MinisterWeaponValueDefinitionLinked
    { section9TestMinisterialWeaponValueLink with
      determinationIssuerIdentity := 902 } := by
  simp [Section9MinisterWeaponValueDefinitionLinked,
    IsDvaMinister, ministerResponsibleOn, ResponsibilityDate.code,
    ministerialTransferEffectiveDate, section9TestMinisterialWeaponValueLink]

example : ¬ Section9MinisterWeaponValueDefinitionLinked
    { section9TestMinisterialWeaponValueLink with
      determinationPublishedInGazette := False } := by
  simp [Section9MinisterWeaponValueDefinitionLinked,
    IsDvaMinister, ministerResponsibleOn, ResponsibilityDate.code,
    ministerialTransferEffectiveDate, section9TestMinisterialWeaponValueLink]

/-- Section 19(1) is a power, not a duty to make every possible regulation.
Where the power is exercised, the maker must be the defined Minister and
match the effective-dated portfolio. -/
example : Section19MinisterRegulationDefinitionLinked
    section19TestMinisterialRegulationLink := by
  simp [Section19MinisterRegulationDefinitionLinked,
    IsDvaMinister, ministerResponsibleOn, ResponsibilityDate.code,
    ministerialTransferEffectiveDate, section19TestMinisterialRegulationLink]

/-- Section 19(1) rejects a regulation-making record attributed to an
unqualified Minister. -/
example : ¬ Section19MinisterRegulationDefinitionLinked
    { section19TestMinisterialRegulationLink with
      qualification := {
        cabinetMemberResponsibleForAdministrationOfJustice := False } } := by
  simp [Section19MinisterRegulationDefinitionLinked,
    IsDvaMinister, ministerResponsibleOn, ResponsibilityDate.code,
    ministerialTransferEffectiveDate, section19TestMinisterialRegulationLink]

/-- A section 19(1) regulation cannot be attributed to a different maker. -/
example : ¬ Section19MinisterRegulationDefinitionLinked
    { section19TestMinisterialRegulationLink with
      facts := { section19TestMinisterialRegulationLink.facts with
        regulationMakerIdentity := some 1902 } } := by
  simp [Section19MinisterRegulationDefinitionLinked,
    IsDvaMinister, ministerResponsibleOn, ResponsibilityDate.code,
    ministerialTransferEffectiveDate, section19TestMinisterialRegulationLink]

/-- When no regulation is made under section 19(1), the actor link imposes
no fictitious exercise or identity requirement. -/
example : Section19MinisterRegulationDefinitionLinked
    { qualification := {
        cabinetMemberResponsibleForAdministrationOfJustice := False }
      qualificationIdentity := 1903
      facts := {
        regulationMadeUnderSection19_1 := False
        regulationMakerIdentity := none
        regulationDate := ⟨2023,3,31⟩
        ministerialPortfolio := .justiceAndCorrectionalServices
        matter := .otherNecessaryOrExpedientMatter } } := by
  simp [Section19MinisterRegulationDefinitionLinked]

/-- The post-transfer section 19 maker is attributed to the Justice and
Constitutional Development portfolio from 19 June 2024. -/
example : Section19MinisterRegulationDefinitionLinked
    { qualification := {
        cabinetMemberResponsibleForAdministrationOfJustice := True }
      qualificationIdentity := 1904
      facts := {
        regulationMadeUnderSection19_1 := True
        regulationMakerIdentity := some 1904
        regulationDate := ⟨2026,4,10⟩
        ministerialPortfolio := .justiceAndConstitutionalDevelopment
        matter := .otherNecessaryOrExpedientMatter } } := by
  simp [Section19MinisterRegulationDefinitionLinked,
    IsDvaMinister, ministerResponsibleOn, ResponsibilityDate.code,
    ministerialTransferEffectiveDate]


/-! ## Sections 9(3)(b)(i) and 19(1) — statutory Minister definition-use regressions -/

def section9TestMinisterWeaponValueLink :
    Section9MinisterWeaponValueDefinitionLink :=
  { qualification := {
      cabinetMemberResponsibleForAdministrationOfJustice := True }
    ministerIdentity := 901
    determinationIssuerIdentity := 901
    determinationDate := ⟨2023, 4, 14⟩
    ministerialPortfolio := .justiceAndCorrectionalServices
    determinationPublishedInGazette := True
    determination := r3283WeaponValueDetermination }

/-- The Gazette weapon-value determination must be attributable to the
qualified statutory Minister holding the relevant portfolio on its date. -/
example : Section9MinisterWeaponValueDefinitionLinked
    section9TestMinisterWeaponValueLink := by
  simp [Section9MinisterWeaponValueDefinitionLinked, IsDvaMinister,
    ministerResponsibleOn, ResponsibilityDate.code,
    ministerialTransferEffectiveDate, section9TestMinisterWeaponValueLink]

/-- An unqualified cabinet member cannot satisfy the section 1 Minister
definition for the section 9 determination. -/
example : ¬ Section9MinisterWeaponValueDefinitionLinked
    { section9TestMinisterWeaponValueLink with
      qualification := {
        cabinetMemberResponsibleForAdministrationOfJustice := False } } := by
  simp [Section9MinisterWeaponValueDefinitionLinked, IsDvaMinister,
    ministerResponsibleOn, ResponsibilityDate.code,
    ministerialTransferEffectiveDate, section9TestMinisterWeaponValueLink]

/-- The determination issuer identity must match the qualified Minister. -/
example : ¬ Section9MinisterWeaponValueDefinitionLinked
    { section9TestMinisterWeaponValueLink with
      determinationIssuerIdentity := 902 } := by
  simp [Section9MinisterWeaponValueDefinitionLinked, IsDvaMinister,
    ministerResponsibleOn, ResponsibilityDate.code,
    ministerialTransferEffectiveDate, section9TestMinisterWeaponValueLink]

/-- The responsible portfolio is date-sensitive; the post-transfer portfolio
cannot be attributed to the Minister on the 2023 determination date. -/
example : ¬ Section9MinisterWeaponValueDefinitionLinked
    { section9TestMinisterWeaponValueLink with
      ministerialPortfolio := .justiceAndConstitutionalDevelopment } := by
  simp [Section9MinisterWeaponValueDefinitionLinked, IsDvaMinister,
    ministerResponsibleOn, ResponsibilityDate.code,
    ministerialTransferEffectiveDate, section9TestMinisterWeaponValueLink]

/-- Gazette publication is a separate required condition for the
section 9 weapon-value determination. -/
example : ¬ Section9MinisterWeaponValueDefinitionLinked
    { section9TestMinisterWeaponValueLink with
      determinationPublishedInGazette := False } := by
  simp [Section9MinisterWeaponValueDefinitionLinked, IsDvaMinister,
    ministerResponsibleOn, ResponsibilityDate.code,
    ministerialTransferEffectiveDate, section9TestMinisterWeaponValueLink]

def section19TestMinisterRegulationLink :
    Section19MinisterRegulationDefinitionLink :=
  { qualification := {
      cabinetMemberResponsibleForAdministrationOfJustice := True }
    qualificationIdentity := 1901
    facts := {
      regulationMadeUnderSection19_1 := True
      regulationMakerIdentity := some 1901
      regulationDate := ⟨2026, 12, 23⟩
      ministerialPortfolio := .justiceAndConstitutionalDevelopment
      matter := .prescribedForm } }

/-- A regulation made under section 19(1) must be attributable to the
qualified Minister responsible on the date it is made. -/
example : Section19MinisterRegulationDefinitionLinked
    section19TestMinisterRegulationLink := by
  simp [Section19MinisterRegulationDefinitionLinked, IsDvaMinister,
    ministerResponsibleOn, ResponsibilityDate.code,
    ministerialTransferEffectiveDate, section19TestMinisterRegulationLink]

/-- An unqualified person cannot make regulations under section 19(1) as
the statutory Minister. -/
example : ¬ Section19MinisterRegulationDefinitionLinked
    { section19TestMinisterRegulationLink with
      qualification := {
        cabinetMemberResponsibleForAdministrationOfJustice := False } } := by
  simp [Section19MinisterRegulationDefinitionLinked, IsDvaMinister,
    ministerResponsibleOn, ResponsibilityDate.code,
    ministerialTransferEffectiveDate, section19TestMinisterRegulationLink]

/-- The regulation-maker identity must match the qualified Minister. -/
example : ¬ Section19MinisterRegulationDefinitionLinked
    { section19TestMinisterRegulationLink with
      facts := { section19TestMinisterRegulationLink.facts with
        regulationMakerIdentity := some 1902 } } := by
  simp [Section19MinisterRegulationDefinitionLinked, IsDvaMinister,
    ministerResponsibleOn, ResponsibilityDate.code,
    ministerialTransferEffectiveDate, section19TestMinisterRegulationLink]

/-- The ministerial portfolio must match the responsibility interval in
force on the regulation date. -/
example : ¬ Section19MinisterRegulationDefinitionLinked
    { section19TestMinisterRegulationLink with
      facts := { section19TestMinisterRegulationLink.facts with
        ministerialPortfolio := .justiceAndCorrectionalServices } } := by
  simp [Section19MinisterRegulationDefinitionLinked, IsDvaMinister,
    ministerResponsibleOn, ResponsibilityDate.code,
    ministerialTransferEffectiveDate, section19TestMinisterRegulationLink]

/-- The regulation-making power is discretionary: where no regulation is
made under section 19(1), this actor link imposes no qualification,
identity or portfolio condition. -/
example : Section19MinisterRegulationDefinitionLinked
    { qualification := {
        cabinetMemberResponsibleForAdministrationOfJustice := False }
      qualificationIdentity := 1902
      facts := {
        regulationMadeUnderSection19_1 := False
        regulationMakerIdentity := none
        regulationDate := ⟨2026, 12, 23⟩
        ministerialPortfolio := .justiceAndCorrectionalServices
        matter := .legalAid } } := by
  simp [Section19MinisterRegulationDefinitionLinked]


end DomesticViolenceAct


namespace DomesticViolenceAct

/-! ## Section 1 SAPS-member definition ↔ section 9(1) weapon seizure actor -/

def section9TestSAPSSeizureLink : Section9SAPSMemberDefinitionLink :=
  { qualification := { qualifiesAsMemberUnderSAPSActSection1 := True }
    qualificationIdentity := 901
    facts := {
      evidenceBeforeCourt := True
      seizureOrderedRegardlessOfEmploymentPossessionRequirements := True
      respondentThreatenedOrExpressedIntentToKillOrInjure := True
      possessionNotInBestInterestsDueToMentalStateOrViolenceOrIntoxicants := False
      courtOrdersSAPSSeizure := True
      sapsMemberIdentity := some 901 } }

/-- A section 9(1) seizure order is linked to a qualified SAPS member and
the same identity recorded on the seizure-order facts. -/
example : Section9SAPSMemberDefinitionLinkedCompliant
    section9TestSAPSSeizureLink := by
  simp [Section9SAPSMemberDefinitionLinkedCompliant,
    Section9SeizureDuty, IsDvaSAPSMember, section9TestSAPSSeizureLink]

/-- An unqualified person cannot satisfy the SAPS seizure actor route. -/
example : ¬ Section9SAPSMemberDefinitionLinkedCompliant
    { section9TestSAPSSeizureLink with
      qualification := { qualifiesAsMemberUnderSAPSActSection1 := False } } := by
  simp [Section9SAPSMemberDefinitionLinkedCompliant,
    Section9SeizureDuty, IsDvaSAPSMember, section9TestSAPSSeizureLink]

/-- A different SAPS member cannot be substituted for the member named on
the seizure-order facts. -/
example : ¬ Section9SAPSMemberDefinitionLinkedCompliant
    { section9TestSAPSSeizureLink with qualificationIdentity := 902 } := by
  simp [Section9SAPSMemberDefinitionLinkedCompliant,
    Section9SeizureDuty, IsDvaSAPSMember, section9TestSAPSSeizureLink]

/-- Missing identity evidence cannot satisfy a section 9(1) seizure-order
actor link. -/
example : ¬ Section9SAPSMemberDefinitionLinkedCompliant
    { section9TestSAPSSeizureLink with
      facts := { section9TestSAPSSeizureLink.facts with
        sapsMemberIdentity := none } } := by
  simp [Section9SAPSMemberDefinitionLinkedCompliant,
    Section9SeizureDuty, IsDvaSAPSMember, section9TestSAPSSeizureLink]

/-- Without a seizure order, the conditional link does not invent a SAPS
member, qualification or identity requirement. -/
example : Section9SAPSMemberDefinitionLinkedCompliant
    { qualification := { qualifiesAsMemberUnderSAPSActSection1 := False }
      qualificationIdentity := 903
      facts := {
        evidenceBeforeCourt := False
        seizureOrderedRegardlessOfEmploymentPossessionRequirements := False
        respondentThreatenedOrExpressedIntentToKillOrInjure := False
        possessionNotInBestInterestsDueToMentalStateOrViolenceOrIntoxicants := False
        courtOrdersSAPSSeizure := False
        sapsMemberIdentity := none } } := by
  simp [Section9SAPSMemberDefinitionLinkedCompliant,
    Section9SeizureDuty, IsDvaSAPSMember]


end DomesticViolenceAct


namespace DomesticViolenceAct

/-! ## Section 1 SAPS-member definition ↔ section 3A warrantless-entry actor -/

def section3ATestSAPSMemberLink : Section3ASAPSMemberDefinitionLink :=
  { qualification := { qualifiesAsMemberUnderSAPSActSection1 := True }
    qualificationIdentity := 301
    facts := {
      sapsMember := True
      reportReceived := True
      allegedOffenceContainsPhysicalViolenceElement := True
      domesticViolenceIncident := True
      personWhoMayFurnishInformationInPrivateResidence := True
      reasonableSuspicionAssessment := {
        basis := {
          evidenceSourceIdentified := True
          factsAvailableAtDecision := True
          relevantFactorsConsidered := True
          reasonsRecorded := True }
        decisionMaker := .sapsMember
        reasonableSuspicionFound := True }
      warrantlessEntry := True
      purposeIsInterrogationAndStatement := True
      audibleDemandForAdmission := True
      purposeOfEntryNotified := True
      occupierRefusedAdmission := False
      resistanceAgainstEntry := False
      forceUsed := False
      forceNecessityAssessment := {
        basis := {
          evidenceSourceIdentified := False
          factsAvailableAtDecision := False
          relevantFactorsConsidered := False
          reasonsRecorded := False }
        decisionMaker := .sapsMember
        necessityDetermined := False }
      sapsMemberIdentity := some 301 } }

/-- A lawful section 3A entry is linked to a qualified SAPS member and the
same member identity recorded on the entry facts. -/
example : Section3ASAPSMemberDefinitionLinkedCompliant
    section3ATestSAPSMemberLink := by
  simp [Section3ASAPSMemberDefinitionLinkedCompliant,
    Section3AMayEnter, Section3AEntryProcedureCompliant,
    IsDvaSAPSMember, ReasonableSuspicionAssessment.Determined,
    section3ATestSAPSMemberLink]

/-- An unqualified person cannot exercise the section 3A entry power. -/
example : ¬ Section3ASAPSMemberDefinitionLinkedCompliant
    { section3ATestSAPSMemberLink with
      qualification := { qualifiesAsMemberUnderSAPSActSection1 := False } } := by
  simp [Section3ASAPSMemberDefinitionLinkedCompliant,
    Section3AMayEnter, Section3AEntryProcedureCompliant,
    IsDvaSAPSMember, ReasonableSuspicionAssessment.Determined,
    section3ATestSAPSMemberLink]

/-- A different SAPS member cannot be substituted for the member who
exercised the section 3A entry power. -/
example : ¬ Section3ASAPSMemberDefinitionLinkedCompliant
    { section3ATestSAPSMemberLink with qualificationIdentity := 302 } := by
  simp [Section3ASAPSMemberDefinitionLinkedCompliant,
    Section3AMayEnter, Section3AEntryProcedureCompliant,
    IsDvaSAPSMember, ReasonableSuspicionAssessment.Determined,
    section3ATestSAPSMemberLink]

/-- Missing member identity cannot satisfy the section 3A actor link. -/
example : ¬ Section3ASAPSMemberDefinitionLinkedCompliant
    { section3ATestSAPSMemberLink with
      facts := { section3ATestSAPSMemberLink.facts with
        sapsMemberIdentity := none } } := by
  simp [Section3ASAPSMemberDefinitionLinkedCompliant,
    Section3AMayEnter, Section3AEntryProcedureCompliant,
    IsDvaSAPSMember, ReasonableSuspicionAssessment.Determined,
    section3ATestSAPSMemberLink]

/-- The link cannot convert a non-SAPS actor into a section 3A member. -/
example : ¬ Section3ASAPSMemberDefinitionLinkedCompliant
    { section3ATestSAPSMemberLink with
      facts := { section3ATestSAPSMemberLink.facts with sapsMember := False } } := by
  simp [Section3ASAPSMemberDefinitionLinkedCompliant,
    Section3AMayEnter, Section3AEntryProcedureCompliant,
    IsDvaSAPSMember, ReasonableSuspicionAssessment.Determined,
    section3ATestSAPSMemberLink]


/-- Section 2B's initial institutional recipient and prescribed-submission
member recipient are separate statutory stages. This positive case uses the
SAPS institution initially and a distinct, identified SAPS member for the
prescribed submission; no same-person condition is imposed. -/
def section2BTestDistinctRecipientStages : Section2BRecipientDefinitionLink :=
  { facts := {
      notSection2AFunctionaryCircumstances := True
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
      initialRecipient := .southAfricanPoliceService
      initialRecipientIdentity := none
      submissionRecipient := .sapsMember
      submissionRecipientIdentity := some 212
      submittedInPrescribedManner := True }
    initialRecipientEvidence := .southAfricanPoliceService
    submissionRecipientLink := {
      qualificationIdentity := 212
      qualification := .sapsMember {
        qualifiesAsMemberUnderSAPSActSection1 := True } } }

example : Section2BRecipientDefinitionLinkedCompliant
    section2BTestDistinctRecipientStages := by
  simp [Section2BRecipientDefinitionLinkedCompliant, Section2BCompliant,
    Section2BReportingEpistemicTrigger,
    Section2BInitialRecipientDefinitionLinked,
    ReportRecipientDefinitionLinked, ReportRecipientQualificationMatches,
    IsDvaSAPSMember, section2BTestDistinctRecipientStages]

end DomesticViolenceAct


namespace DomesticViolenceAct

/-! ## Section 1 SAPS-member definition ↔ sections 8(4)-(5) breach-response actor -/

def section8TestSAPSArrestResponse : Section8BreachSAPSMemberDefinitionLink :=
  { qualification := { qualifiesAsMemberUnderSAPSActSection1 := True }
    qualificationIdentity := 804
    complainantIdentity := 10
    relatedPersonRiskConsidered := False
    relatedPersonRiskEvidence := none
    relatedPersonPriorHarmConsidered := False
    relatedPersonPriorHarmEvidence := none
    facts := {
      warrantAndPrescribedBreachAffidavitPresented := True
      sapsMemberIdentity := some 804
      reasonableSuspicionAssessment := {
        basis := {
          evidenceSourceIdentified := True
          factsAvailableAtDecision := True
          relevantFactorsConsidered := True
          reasonsRecorded := True }
        decisionMaker := .sapsMember
        outcome := .reasonableGroundsToSuspectHarm }
      riskToSafetyHealthWellbeingOrPropertyConsidered := True
      seriousnessOfAllegedBreachConsidered := True
      timeSinceAllegedBreachConsidered := True
      priorHarmInDomesticRelationshipConsidered := True
      memberImmediatelyArrestsRespondent := True
      prescribedWrittenNoticeHandedToRespondent := False
      prescribedWrittenNoticeImmediatelyHandedToRespondent := False
      writtenNoticeInPrescribedForm := False
      respondentNameResidentialWorkAddressAndOccupationOrStatusSpecified := False
      courtAndAppearanceDateAndTimeSpecified := False
      section17_1_aChargeSpecified := False
      memberSignedCertificateOfHandingAndExplanation := False
      duplicateOriginalImmediatelyForwardedToClerk := False } }

def section8TestSAPSNoticeResponse : Section8BreachSAPSMemberDefinitionLink :=
  { qualification := { qualifiesAsMemberUnderSAPSActSection1 := True }
    qualificationIdentity := 805
    complainantIdentity := 10
    relatedPersonRiskConsidered := False
    relatedPersonRiskEvidence := none
    relatedPersonPriorHarmConsidered := False
    relatedPersonPriorHarmEvidence := none
    facts := {
      warrantAndPrescribedBreachAffidavitPresented := True
      sapsMemberIdentity := some 805
      reasonableSuspicionAssessment := {
        basis := {
          evidenceSourceIdentified := True
          factsAvailableAtDecision := True
          relevantFactorsConsidered := True
          reasonsRecorded := True }
        decisionMaker := .sapsMember
        outcome := .insufficientGroundsForArrest }
      riskToSafetyHealthWellbeingOrPropertyConsidered := True
      seriousnessOfAllegedBreachConsidered := True
      timeSinceAllegedBreachConsidered := True
      priorHarmInDomesticRelationshipConsidered := True
      memberImmediatelyArrestsRespondent := False
      prescribedWrittenNoticeHandedToRespondent := True
      prescribedWrittenNoticeImmediatelyHandedToRespondent := True
      writtenNoticeInPrescribedForm := True
      respondentNameResidentialWorkAddressAndOccupationOrStatusSpecified := True
      courtAndAppearanceDateAndTimeSpecified := True
      section17_1_aChargeSpecified := True
      memberSignedCertificateOfHandingAndExplanation := True
      duplicateOriginalImmediatelyForwardedToClerk := True } }

/-- The arrest branch under s 8(4) is linked to a qualified, same-identity
SAPS member and retains the member's risk assessment. -/
example : Section8BreachSAPSMemberDefinitionLinkedCompliant
    section8TestSAPSArrestResponse := by
  simp [Section8BreachSAPSMemberDefinitionLinkedCompliant,
    Section8BreachResponseCompliant, IsDvaSAPSMember,
    Section8RelatedPersonEvidenceMatchesComplainant,
    section8TestSAPSArrestResponse]

/-- The insufficient-grounds notice branch under s 8(5) uses the same
qualified, same-identity SAPS actor. -/
example : Section8BreachSAPSMemberDefinitionLinkedCompliant
    section8TestSAPSNoticeResponse := by
  simp [Section8BreachSAPSMemberDefinitionLinkedCompliant,
    Section8BreachResponseCompliant, IsDvaSAPSMember,
    Section8RelatedPersonEvidenceMatchesComplainant,
    section8TestSAPSNoticeResponse]

/-- An unqualified actor cannot carry out the s 8(4)-(5) breach response. -/
example : ¬ Section8BreachSAPSMemberDefinitionLinkedCompliant
    { section8TestSAPSArrestResponse with
      qualification := { qualifiesAsMemberUnderSAPSActSection1 := False } } := by
  simp [Section8BreachSAPSMemberDefinitionLinkedCompliant,
    Section8BreachResponseCompliant, IsDvaSAPSMember,
    Section8RelatedPersonEvidenceMatchesComplainant,
    section8TestSAPSArrestResponse]

/-- A different SAPS member cannot be substituted for the member recorded
on the s 8 breach-response facts. -/
example : ¬ Section8BreachSAPSMemberDefinitionLinkedCompliant
    { section8TestSAPSArrestResponse with qualificationIdentity := 806 } := by
  simp [Section8BreachSAPSMemberDefinitionLinkedCompliant,
    Section8BreachResponseCompliant, IsDvaSAPSMember,
    Section8RelatedPersonEvidenceMatchesComplainant,
    section8TestSAPSArrestResponse]

/-- Missing identity evidence cannot satisfy the triggered s 8(4)-(5)
member-definition link. -/
example : ¬ Section8BreachSAPSMemberDefinitionLinkedCompliant
    { section8TestSAPSArrestResponse with
      facts := { section8TestSAPSArrestResponse.facts with
        sapsMemberIdentity := none } } := by
  simp [Section8BreachSAPSMemberDefinitionLinkedCompliant,
    Section8BreachResponseCompliant, IsDvaSAPSMember,
    Section8RelatedPersonEvidenceMatchesComplainant,
    section8TestSAPSArrestResponse]

/-- Without a presented breach affidavit, the conditional link does not
invent a member, qualification or identity requirement. -/
example : Section8BreachSAPSMemberDefinitionLinkedCompliant
    { qualification := { qualifiesAsMemberUnderSAPSActSection1 := False }
      qualificationIdentity := 807
      complainantIdentity := 10
      relatedPersonRiskConsidered := False
      relatedPersonRiskEvidence := none
      relatedPersonPriorHarmConsidered := False
      relatedPersonPriorHarmEvidence := none
      facts := { section8TestSAPSArrestResponse.facts with
        warrantAndPrescribedBreachAffidavitPresented := False
        sapsMemberIdentity := none } } := by
  simp [Section8BreachSAPSMemberDefinitionLinkedCompliant,
    Section8BreachResponseCompliant, IsDvaSAPSMember,
    Section8RelatedPersonEvidenceMatchesComplainant]

end DomesticViolenceAct


namespace DomesticViolenceAct

/-! ## Section 1 SAPS-member definition ↔ section 4A(6)-(7) monitoring actor -/

def section4ATestSAPSMonitoringLink : Section4ASAPSMemberDefinitionLink :=
  { qualification := { qualifiesAsMemberUnderSAPSActSection1 := True }
    qualificationIdentity := 406
    terms := {
      stationCommanderServesComplainantArea := True
      memberUnderStationCommand := True
      memberIdentity := some 406
      periodSpecified := True
      conditionsSpecified := True
      electronicWellbeingContactsOrdered := True
      regularResidenceVisitsAndPrivateCommunicationOrdered := False
      entryActionIncludedInNotice := False
      memberPreventedFromSeeingComplainant := False
      entryToSeeAndCommunicatePrivately := False
      resistanceAgainstEntry := False
      forceUsedToOvercomeResistance := False
      forceWithinReasonableNecessity := False } }

/-- Monitoring terms are linked to a qualified SAPS member under the
correct station command and the same member identity. -/
example : Section4ASAPSMemberDefinitionLinkedCompliant
    section4ATestSAPSMonitoringLink := by
  simp [Section4ASAPSMemberDefinitionLinkedCompliant,
    Section4AMonitoringTermsCompliant, IsDvaSAPSMember,
    section4ATestSAPSMonitoringLink]

/-- An unqualified person cannot be assigned as the section 4A monitoring
member. -/
example : ¬ Section4ASAPSMemberDefinitionLinkedCompliant
    { section4ATestSAPSMonitoringLink with
      qualification := { qualifiesAsMemberUnderSAPSActSection1 := False } } := by
  simp [Section4ASAPSMemberDefinitionLinkedCompliant,
    Section4AMonitoringTermsCompliant, IsDvaSAPSMember,
    section4ATestSAPSMonitoringLink]

/-- The qualification must belong to the member identity on the notice
monitoring terms. -/
example : ¬ Section4ASAPSMemberDefinitionLinkedCompliant
    { section4ATestSAPSMonitoringLink with qualificationIdentity := 407 } := by
  simp [Section4ASAPSMemberDefinitionLinkedCompliant,
    Section4AMonitoringTermsCompliant, IsDvaSAPSMember,
    section4ATestSAPSMonitoringLink]

/-- Missing member identity cannot satisfy the section 4A monitoring
actor-definition link. -/
example : ¬ Section4ASAPSMemberDefinitionLinkedCompliant
    { section4ATestSAPSMonitoringLink with
      terms := { section4ATestSAPSMonitoringLink.terms with
        memberIdentity := none } } := by
  simp [Section4ASAPSMemberDefinitionLinkedCompliant,
    Section4AMonitoringTermsCompliant, IsDvaSAPSMember,
    section4ATestSAPSMonitoringLink]

end DomesticViolenceAct


namespace DomesticViolenceAct

/-! ## Section 1 peace-officer definition ↔ sections 3(1)-(3) actors -/

def section3TestPeaceOfficerArrestLink : Section3PeaceOfficerArrestDefinitionLink :=
  { qualification := {
      qualifiesAsPeaceOfficerUnderCriminalProcedureActSection1 := True }
    qualificationIdentity := 301
    facts := {
      peaceOfficer := True
      peaceOfficerIdentity := 301
      attendsSceneOfDomesticViolence := True
      respondentAtScene := True
      reasonableSuspicionAssessment := {
        basis := {
          evidenceSourceIdentified := True
          factsAvailableAtDecision := True
          relevantFactorsConsidered := True
          reasonsRecorded := True }
        decisionMaker := .peaceOfficer
        reasonableSuspicionFound := True }
      reasonableGroundsBeliefAssessment := {
        basis := {
          evidenceSourceIdentified := True
          factsAvailableAtDecision := True
          relevantFactorsConsidered := True
          reasonsRecorded := True }
        decisionMaker := .peaceOfficer
        reasonableBeliefFound := True }
      offenceUnderAnyLaw := True
      offenceContainsElementOfViolenceAgainstComplainant := True } }

end DomesticViolenceAct


namespace DomesticViolenceAct

/-! ## Section 1 SAPS-member definition ↔ section 18(4)(a)-(b) misconduct actor -/

def section18TestSAPSMemberMisconductLink :
    Section18SAPSMemberMisconductDefinitionLink :=
  { qualification := { qualifiesAsMemberUnderSAPSActSection1 := True }
    qualificationIdentity := 1804
    facts := {
      memberIdentity := some 1804
      memberAllegedlyFailedToComplyWithActOrNationalInstructions := True
      memberFailureReportedToSAPS := True
      memberFailureEstablished := True
      secretariatInformedImmediately := True
      secretariatDirectedOtherwiseInSpecificCase := False
      disciplinaryProceedingsInstituted := True } }

/-- A reported failure is linked to a qualified SAPS member; the Secretariat
is informed immediately and proceedings are instituted absent contrary
direction. -/
example : Section18SAPSMemberMisconductDefinitionLinked
    section18TestSAPSMemberMisconductLink := by
  simp [Section18SAPSMemberMisconductDefinitionLinked,
    Section18SAPSMemberMisconductCompliant, IsDvaSAPSMember,
    section18TestSAPSMemberMisconductLink]

/-- A specific Secretariat direction otherwise displaces the duty to
institute disciplinary proceedings, but not the qualification link. -/
example : Section18SAPSMemberMisconductDefinitionLinked
    { section18TestSAPSMemberMisconductLink with
      facts := { section18TestSAPSMemberMisconductLink.facts with
        secretariatDirectedOtherwiseInSpecificCase := True
        disciplinaryProceedingsInstituted := False } } := by
  simp [Section18SAPSMemberMisconductDefinitionLinked,
    Section18SAPSMemberMisconductCompliant, IsDvaSAPSMember,
    section18TestSAPSMemberMisconductLink]

/-- An unqualified person cannot be the member subject to the s 18(4)
member-misconduct route. -/
example : ¬ Section18SAPSMemberMisconductDefinitionLinked
    { section18TestSAPSMemberMisconductLink with
      qualification := { qualifiesAsMemberUnderSAPSActSection1 := False } } := by
  simp [Section18SAPSMemberMisconductDefinitionLinked,
    Section18SAPSMemberMisconductCompliant, IsDvaSAPSMember,
    section18TestSAPSMemberMisconductLink]

/-- The qualification must match the member identity on the misconduct
record. -/
example : ¬ Section18SAPSMemberMisconductDefinitionLinked
    { section18TestSAPSMemberMisconductLink with qualificationIdentity := 1805 } := by
  simp [Section18SAPSMemberMisconductDefinitionLinked,
    Section18SAPSMemberMisconductCompliant, IsDvaSAPSMember,
    section18TestSAPSMemberMisconductLink]

/-- A reported established failure requires immediate Secretariat notice. -/
example : ¬ Section18SAPSMemberMisconductCompliant
    { section18TestSAPSMemberMisconductLink.facts with
      secretariatInformedImmediately := False } := by
  simp [Section18SAPSMemberMisconductCompliant,
    section18TestSAPSMemberMisconductLink]

/-- An alleged failure requires disciplinary proceedings unless the
Secretariat directs otherwise. -/
example : ¬ Section18SAPSMemberMisconductCompliant
    { section18TestSAPSMemberMisconductLink.facts with
      secretariatDirectedOtherwiseInSpecificCase := False
      disciplinaryProceedingsInstituted := False } := by
  simp [Section18SAPSMemberMisconductCompliant,
    section18TestSAPSMemberMisconductLink]

/-- Without an alleged member failure, no identity or qualification gate
is invented by section 18(4). -/
example : Section18SAPSMemberMisconductDefinitionLinked
    { qualification := { qualifiesAsMemberUnderSAPSActSection1 := False }
      qualificationIdentity := 1806
      facts := {
        memberIdentity := none
        memberAllegedlyFailedToComplyWithActOrNationalInstructions := False
        memberFailureReportedToSAPS := False
        memberFailureEstablished := False
        secretariatInformedImmediately := False
        secretariatDirectedOtherwiseInSpecificCase := False
        disciplinaryProceedingsInstituted := False } } := by
  simp [Section18SAPSMemberMisconductDefinitionLinked,
    Section18SAPSMemberMisconductCompliant]

end DomesticViolenceAct


namespace DomesticViolenceAct

/-- A failure reported to SAPS must be an alleged member failure and must
trigger immediate Secretariat notification under s 18(4)(a). -/
example : ¬ Section18SAPSMemberMisconductCompliant
    { section18TestSAPSMemberMisconductLink.facts with
      memberAllegedlyFailedToComplyWithActOrNationalInstructions := False } := by
  simp [Section18SAPSMemberMisconductCompliant,
    section18TestSAPSMemberMisconductLink]

/-- A reported or alleged member failure cannot be detached from the
identity/qualification record. -/
example : ¬ Section18SAPSMemberMisconductDefinitionLinked
    { section18TestSAPSMemberMisconductLink with
      facts := { section18TestSAPSMemberMisconductLink.facts with
        memberIdentity := none } } := by
  simp [Section18SAPSMemberMisconductDefinitionLinked,
    Section18SAPSMemberMisconductCompliant, IsDvaSAPSMember,
    section18TestSAPSMemberMisconductLink]

end DomesticViolenceAct


namespace DomesticViolenceAct

/-! ## Section 4A(10): same qualified SAPS member across notice and execution -/

def section4ATestExecutionContinuity : Section4AExecutionMemberContinuityLink :=
  { memberDefinition := {
      qualification := { qualifiesAsMemberUnderSAPSActSection1 := True }
      qualificationIdentity := 410
      terms := {
        stationCommanderServesComplainantArea := True
        memberUnderStationCommand := True
        memberIdentity := some 410
        periodSpecified := True
        conditionsSpecified := True
        electronicWellbeingContactsOrdered := False
        regularResidenceVisitsAndPrivateCommunicationOrdered := True
        entryActionIncludedInNotice := True
        memberPreventedFromSeeingComplainant := True
        entryToSeeAndCommunicatePrivately := True
        resistanceAgainstEntry := False
        forceUsedToOvercomeResistance := False
        forceWithinReasonableNecessity := False } }
    execution := {
      noticeDirectsVisitOrEntry := True
      noticeDirectsEntryUnderSection4A7c := True
      memberActuallyEntersJointResidence := True
      memberIdentity := some 410
      noticeIdentity := some 900
      residenceIdentity := some 51
      memberPreventedFromSeeingComplainant := True
      memberExecutesInPrescribedManner := True } }

/-- The executing member is the same qualified member assigned in the notice. -/
example : Section4AExecutionMemberContinuityCompliant
    section4ATestExecutionContinuity := by
  simp [Section4AExecutionMemberContinuityCompliant,
    Section4ASAPSMemberDefinitionLinkedCompliant,
    Section4AMonitoringTermsCompliant, Section4AExecutionCompliant,
    IsDvaSAPSMember, section4ATestExecutionContinuity]

/-- Section 4A(10): the execution record is tied to the same issued
notice and to the exact qualifying joint residence in that notice's
sworn-information assessment. -/
def section4ATestExecutionResidenceLink :
    Section4AExecutionResidenceDefinitionLink :=
  { execution := section4ATestExecutionContinuity
    noticeResidence := {
      notice := {
        complainantIdentity := 11
        respondentIdentity := 22
        noticeIdentity := some 900
        informationOnOathOrAffirmation := True
        swornInformationRecordId := 42
        jointResidenceAssessmentRecordId := 42
        personalSafetyAssessmentRecordId := 42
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
          decisionMaker := .court
          reasonableSuspicionFound := True } }
      jointResidenceEvidenceRecordId := 42
      residenceEvidence := some {
        id := 51, kind := .house, usedAsNaturalPersonResidence := True }
      relationEvidence := some {
        complainant := 11, respondent := 22, residenceId := 51,
        shared := True, complainantUsesResidence := True,
        complainantExclusivePart := False } } }

/-- Positive: the directed visit/entry uses the notice's own identity and
the same place established as a qualifying shared residence. -/
example : Section4AExecutionResidenceDefinitionLinkedCompliant
    section4ATestExecutionResidenceLink := by
  simp [Section4AExecutionResidenceDefinitionLinkedCompliant,
    Section4AExecutionMemberContinuityCompliant,
    Section4ANoticeResidenceDefinitionLinkedCompliant,
    Section4ANoticeIssuanceGateway,
    Section4ASAPSMemberDefinitionLinkedCompliant,
    Section4AMonitoringTermsCompliant, Section4AExecutionCompliant,
    IsDvaSAPSMember, IsDvaResidence,
    ReasonableBeliefAssessment.CourtDetermined,
    ReasonableSuspicionAssessment.CourtDetermined,
    section4ATestExecutionResidenceLink, section4ATestExecutionContinuity]

/-- Negative: execution cannot be attributed to another issued notice. -/
example : ¬ Section4AExecutionResidenceDefinitionLinkedCompliant
    { section4ATestExecutionResidenceLink with
      execution := { section4ATestExecutionResidenceLink.execution with
        execution := { section4ATestExecutionResidenceLink.execution.execution with
          noticeIdentity := some 901 } } } := by
  simp [Section4AExecutionResidenceDefinitionLinkedCompliant,
    Section4AExecutionMemberContinuityCompliant,
    Section4ANoticeResidenceDefinitionLinkedCompliant,
    Section4ANoticeIssuanceGateway,
    Section4ASAPSMemberDefinitionLinkedCompliant,
    Section4AMonitoringTermsCompliant, Section4AExecutionCompliant,
    IsDvaSAPSMember, IsDvaResidence,
    ReasonableBeliefAssessment.CourtDetermined,
    ReasonableSuspicionAssessment.CourtDetermined,
    section4ATestExecutionResidenceLink, section4ATestExecutionContinuity]

/-- Negative: execution cannot be attributed to a different residence. -/
example : ¬ Section4AExecutionResidenceDefinitionLinkedCompliant
    { section4ATestExecutionResidenceLink with
      execution := { section4ATestExecutionResidenceLink.execution with
        execution := { section4ATestExecutionResidenceLink.execution.execution with
          residenceIdentity := some 52 } } } := by
  simp [Section4AExecutionResidenceDefinitionLinkedCompliant,
    Section4AExecutionMemberContinuityCompliant,
    Section4ANoticeResidenceDefinitionLinkedCompliant,
    Section4ANoticeIssuanceGateway,
    Section4ASAPSMemberDefinitionLinkedCompliant,
    Section4AMonitoringTermsCompliant, Section4AExecutionCompliant,
    IsDvaSAPSMember, IsDvaResidence,
    ReasonableBeliefAssessment.CourtDetermined,
    ReasonableSuspicionAssessment.CourtDetermined,
    section4ATestExecutionResidenceLink, section4ATestExecutionContinuity]

/-- A different executing member cannot be substituted for the assigned member. -/
example : ¬ Section4AExecutionMemberContinuityCompliant
    { section4ATestExecutionContinuity with
      execution := { section4ATestExecutionContinuity.execution with
        memberIdentity := some 411 } } := by
  simp [Section4AExecutionMemberContinuityCompliant,
    Section4ASAPSMemberDefinitionLinkedCompliant,
    Section4AMonitoringTermsCompliant, Section4AExecutionCompliant,
    IsDvaSAPSMember, section4ATestExecutionContinuity]

/-- Execution without an identity cannot satisfy the same-member link. -/
example : ¬ Section4AExecutionMemberContinuityCompliant
    { section4ATestExecutionContinuity with
      execution := { section4ATestExecutionContinuity.execution with
        memberIdentity := none } } := by
  simp [Section4AExecutionMemberContinuityCompliant,
    Section4ASAPSMemberDefinitionLinkedCompliant,
    Section4AMonitoringTermsCompliant, Section4AExecutionCompliant,
    IsDvaSAPSMember, section4ATestExecutionContinuity]

/-- If the notice contains no visit/entry direction, this link does not
invent a member-execution identity requirement. -/
example : Section4AExecutionMemberContinuityCompliant
    { memberDefinition := {
        qualification := { qualifiesAsMemberUnderSAPSActSection1 := True }
        qualificationIdentity := 412
        terms := {
          stationCommanderServesComplainantArea := True
          memberUnderStationCommand := True
          memberIdentity := some 412
          periodSpecified := True
          conditionsSpecified := True
          electronicWellbeingContactsOrdered := True
          regularResidenceVisitsAndPrivateCommunicationOrdered := False
          entryActionIncludedInNotice := False
          memberPreventedFromSeeingComplainant := False
          entryToSeeAndCommunicatePrivately := False
          resistanceAgainstEntry := False
          forceUsedToOvercomeResistance := False
          forceWithinReasonableNecessity := False } }
      execution := {
        noticeDirectsVisitOrEntry := False
        noticeDirectsEntryUnderSection4A7c := False
        memberActuallyEntersJointResidence := False
        memberIdentity := none
        memberPreventedFromSeeingComplainant := False
        memberExecutesInPrescribedManner := False } } := by
  simp [Section4AExecutionMemberContinuityCompliant,
    Section4ASAPSMemberDefinitionLinkedCompliant,
    Section4AMonitoringTermsCompliant, Section4AExecutionCompliant,
    IsDvaSAPSMember]

end DomesticViolenceAct


namespace DomesticViolenceAct

/-! ## Section 1 functionary definition ↔ section 4(3) representative applicant -/

def section4TestFunctionaryRepresentative :
    Section4RepresentativeFunctionaryDefinitionLink :=
  { qualification := {
      registeredMedicalPractitioner := False
      qualifiesAsSocialWorker := True
      socialWorkerEvidence := some {
        registeredUnderSocialServiceProfessionsActSection17 := True }
      educator := False
      careGiver := False
      healthCarePersonnelUnderNationalHealthAct := False
      healthCarePersonnelCategoryDesignatedByDGHealthUnder18B := False
      employedByPublicHealthEstablishment := False
      publicHealthOfficialCategoryDesignatedByDGHealthUnder18B := False
      otherPersonInGazettedMinisterialClassOrCategoryUnder2A1 := False
      otherPersonEmployedByGazettedMinisterialClassOrCategoryOfEntitiesUnder2A1 := False }
    qualificationIdentity := 403
    facts := {
      applicantIsFunctionary := True
      applicantFunctionaryIdentity := some 403
      applicantMaterialInterestAssessment := none
      writtenConsentOfComplainant := True
      complainantIsChild := False
      childBestInterestsAssessment := none
      inabilityToConsentJudicialOpinion := none } }

/-- A functionary representative must satisfy the section 1 qualification
and match the identity recorded on the representative application. -/
example : Section4RepresentativeFunctionaryDefinitionLinkedCompliant
    section4TestFunctionaryRepresentative := by
  simp [Section4RepresentativeFunctionaryDefinitionLinkedCompliant,
    RepresentativeApplicationPermitted, IsFunctionary,
    IsDvaSocialWorker, section4TestFunctionaryRepresentative]

/-- An applicant cannot be treated as a functionary on an unsupported
occupational qualification. -/
example : ¬ Section4RepresentativeFunctionaryDefinitionLinkedCompliant
    { section4TestFunctionaryRepresentative with
      qualification := {
        registeredMedicalPractitioner := False
        qualifiesAsSocialWorker := False
        educator := False
        careGiver := False
        healthCarePersonnelUnderNationalHealthAct := False
        healthCarePersonnelCategoryDesignatedByDGHealthUnder18B := False
        employedByPublicHealthEstablishment := False
        publicHealthOfficialCategoryDesignatedByDGHealthUnder18B := False
        otherPersonInGazettedMinisterialClassOrCategoryUnder2A1 := False
        otherPersonEmployedByGazettedMinisterialClassOrCategoryOfEntitiesUnder2A1 := False } } := by
  simp [Section4RepresentativeFunctionaryDefinitionLinkedCompliant,
    RepresentativeApplicationPermitted, IsFunctionary,
    section4TestFunctionaryRepresentative]

/-- The qualification cannot be detached from the functionary applicant's
identity. -/
example : ¬ Section4RepresentativeFunctionaryDefinitionLinkedCompliant
    { section4TestFunctionaryRepresentative with
      qualificationIdentity := 404 } := by
  simp [Section4RepresentativeFunctionaryDefinitionLinkedCompliant,
    RepresentativeApplicationPermitted, IsFunctionary,
    section4TestFunctionaryRepresentative]

/-- The alternative material-interest applicant route remains available
without fabricating a functionary qualification or identity. -/
example : Section4RepresentativeFunctionaryDefinitionLinkedCompliant
    { qualification := {
        registeredMedicalPractitioner := False
        qualifiesAsSocialWorker := False
        educator := False
        careGiver := False
        healthCarePersonnelUnderNationalHealthAct := False
        healthCarePersonnelCategoryDesignatedByDGHealthUnder18B := False
        employedByPublicHealthEstablishment := False
        publicHealthOfficialCategoryDesignatedByDGHealthUnder18B := False
        otherPersonInGazettedMinisterialClassOrCategoryUnder2A1 := False
        otherPersonEmployedByGazettedMinisterialClassOrCategoryOfEntitiesUnder2A1 := False }
      qualificationIdentity := 405
      facts := {
        applicantIsFunctionary := False
        applicantFunctionaryIdentity := none
        applicantMaterialInterestAssessment := some {
          basis := {
            evidenceSourceIdentified := False
            factsAvailableAtDecision := False
            relevantFactorsConsidered := False
            reasonsRecorded := False }
          assessedBy := .applicant
          interestRelatesToComplainantWellbeing := True
          assessmentConcludesMaterialInterest := True }
        writtenConsentOfComplainant := True
        complainantIsChild := False
        childBestInterestsAssessment := none
        inabilityToConsentJudicialOpinion := none } } := by
  simp [Section4RepresentativeFunctionaryDefinitionLinkedCompliant,
    RepresentativeApplicationPermitted, MaterialInterestAssessment.Determined]


/-! ## A5: regulation 4(1) functionary qualification and identity link -/

/-- A qualified functionary making the regulation 4 report is accepted when
the qualification and reporting record carry the same identity. -/
example :
    Regulation4FunctionaryDefinitionLinkedCompliant
      { report := {
          reasonableGroundsAssessment := {
            basis := {
              evidenceSourceIdentified := True
              factsAvailableAtDecision := True
              relevantFactorsConsidered := True
              reasonsRecorded := True }
            decisionMaker := .functionary
            beliefOnReasonableGrounds := True
            suspicionOnReasonableGrounds := False }
          functionaryIdentity := some 41
          reportPrepared := True
          reportCorrespondsSubstantiallyWithForm2 := True
          reportSignedByFunctionary := True
          recipient := .socialWorker
          channel := .byHand }
        qualification := {
          registeredMedicalPractitioner := True
          medicalPractitionerEvidence := some {
            registeredUnderHealthProfessionsAct := True }
          qualifiesAsSocialWorker := False
          educator := False
          careGiver := False
          healthCarePersonnelUnderNationalHealthAct := False
          healthCarePersonnelCategoryDesignatedByDGHealthUnder18B := False
          employedByPublicHealthEstablishment := False
          publicHealthOfficialCategoryDesignatedByDGHealthUnder18B := False
          otherPersonInGazettedMinisterialClassOrCategoryUnder2A1 := False
          otherPersonEmployedByGazettedMinisterialClassOrCategoryOfEntitiesUnder2A1 := False }
        qualificationIdentity := 41 } := by
  simp [Regulation4FunctionaryDefinitionLinkedCompliant,
    Regulation4Compliant, Regulation4ReportingTrigger,
    ReasonableGroundsAssessment.FunctionaryDetermined,
    IsFunctionary, IsDvaMedicalPractitioner]

/-- Regulation 4 rejects a reporter whose asserted functionary status has
no qualifying section 1 route. -/
example :
    ¬ Regulation4FunctionaryDefinitionLinkedCompliant
      { report := {
          reasonableGroundsAssessment := {
            basis := {
              evidenceSourceIdentified := True
              factsAvailableAtDecision := True
              relevantFactorsConsidered := True
              reasonsRecorded := True }
            decisionMaker := .functionary
            beliefOnReasonableGrounds := True
            suspicionOnReasonableGrounds := False }
          functionaryIdentity := some 41
          reportPrepared := True
          reportCorrespondsSubstantiallyWithForm2 := True
          reportSignedByFunctionary := True
          recipient := .socialWorker
          channel := .byHand }
        qualification := {
          registeredMedicalPractitioner := False
          qualifiesAsSocialWorker := False
          educator := False
          careGiver := False
          healthCarePersonnelUnderNationalHealthAct := False
          healthCarePersonnelCategoryDesignatedByDGHealthUnder18B := False
          employedByPublicHealthEstablishment := False
          publicHealthOfficialCategoryDesignatedByDGHealthUnder18B := False
          otherPersonInGazettedMinisterialClassOrCategoryUnder2A1 := False
          otherPersonEmployedByGazettedMinisterialClassOrCategoryOfEntitiesUnder2A1 := False }
        qualificationIdentity := 41 } := by
  simp [Regulation4FunctionaryDefinitionLinkedCompliant,
    Regulation4Compliant, Regulation4ReportingTrigger,
    ReasonableGroundsAssessment.FunctionaryDetermined,
    IsFunctionary]

/-- Regulation 4 rejects a qualification belonging to a different person
from the functionary represented by the report. -/
example :
    ¬ Regulation4FunctionaryDefinitionLinkedCompliant
      { report := {
          reasonableGroundsAssessment := {
            basis := {
              evidenceSourceIdentified := True
              factsAvailableAtDecision := True
              relevantFactorsConsidered := True
              reasonsRecorded := True }
            decisionMaker := .functionary
            beliefOnReasonableGrounds := True
            suspicionOnReasonableGrounds := False }
          functionaryIdentity := some 42
          reportPrepared := True
          reportCorrespondsSubstantiallyWithForm2 := True
          reportSignedByFunctionary := True
          recipient := .socialWorker
          channel := .byHand }
        qualification := {
          registeredMedicalPractitioner := True
          medicalPractitionerEvidence := some {
            registeredUnderHealthProfessionsAct := True }
          qualifiesAsSocialWorker := False
          educator := False
          careGiver := False
          healthCarePersonnelUnderNationalHealthAct := False
          healthCarePersonnelCategoryDesignatedByDGHealthUnder18B := False
          employedByPublicHealthEstablishment := False
          publicHealthOfficialCategoryDesignatedByDGHealthUnder18B := False
          otherPersonInGazettedMinisterialClassOrCategoryUnder2A1 := False
          otherPersonEmployedByGazettedMinisterialClassOrCategoryOfEntitiesUnder2A1 := False }
        qualificationIdentity := 41 } := by
  simp [Regulation4FunctionaryDefinitionLinkedCompliant,
    Regulation4Compliant, Regulation4ReportingTrigger,
    ReasonableGroundsAssessment.FunctionaryDetermined,
    IsFunctionary]

/-- If the regulation 4 assessment trigger is absent, the linked qualification
is not activated and no functionary identity is fabricated. -/
example :
    Regulation4FunctionaryDefinitionLinkedCompliant
      { report := {
          reasonableGroundsAssessment := {
            basis := {
              evidenceSourceIdentified := False
              factsAvailableAtDecision := False
              relevantFactorsConsidered := False
              reasonsRecorded := False }
            decisionMaker := .adultReporter
            beliefOnReasonableGrounds := False
            suspicionOnReasonableGrounds := False }
          functionaryIdentity := none
          reportPrepared := False
          reportCorrespondsSubstantiallyWithForm2 := False
          reportSignedByFunctionary := False
          recipient := .socialWorker
          channel := .byHand }
        qualification := {
          registeredMedicalPractitioner := False
          qualifiesAsSocialWorker := False
          educator := False
          careGiver := False
          healthCarePersonnelUnderNationalHealthAct := False
          healthCarePersonnelCategoryDesignatedByDGHealthUnder18B := False
          employedByPublicHealthEstablishment := False
          publicHealthOfficialCategoryDesignatedByDGHealthUnder18B := False
          otherPersonInGazettedMinisterialClassOrCategoryUnder2A1 := False
          otherPersonEmployedByGazettedMinisterialClassOrCategoryOfEntitiesUnder2A1 := False }
        qualificationIdentity := 0 } := by
  simp [Regulation4FunctionaryDefinitionLinkedCompliant,
    Regulation4Compliant, Regulation4ReportingTrigger,
    ReasonableGroundsAssessment.FunctionaryDetermined]

end DomesticViolenceAct


namespace DomesticViolenceAct

/-- Section 18(1)'s weapon-threat aggravator must be supported by one of
the closed section 1 weapon classes. -/
example : section18TestWeaponThreat.aggravating.weaponThreatEvidence.isSome := rfl

/-- A weapon-threat assertion without a defined weapon class cannot satisfy
the section 18(1) aggravating route. -/
example : ¬
    ({ section18TestWeaponThreat with
        aggravating := {
          section18TestWeaponThreat.aggravating with
          weaponThreatEvidence := none } }).Qualifies := by
  simp [Section18ProtectedProsecution.Qualifies,
    Section18AggravatingFacts.WeaponThreatDefinitionLinked,
    section18TestWeaponThreat]

/-- A typed weapon cannot be attached where the model denies that a weapon
threat occurred; the two representations must remain coherent. -/
example : ¬
    ({ section18TestWeaponThreat with
        aggravating := {
          section18TestWeaponThreat.aggravating with
          complainantThreatenedWithWeapon := False } }).Qualifies := by
  simp [Section18ProtectedProsecution.Qualifies,
    Section18AggravatingFacts.WeaponThreatDefinitionLinked,
    section18TestWeaponThreat]

/-- The independent section 17(1)(a) offence class remains protected
without importing the aggravating-feature/weapon-class requirements. -/
example : section18TestS17Offence.Qualifies := by
  simp [Section18ProtectedProsecution.Qualifies,
    section18TestS17Offence]


end DomesticViolenceAct


namespace DomesticViolenceAct

/-- A Firearms Control Act category must be supported by the external
section 1 FCA classification input. -/
example : ¬
    ({ section18TestWeaponThreat with
        aggravating := {
          section18TestWeaponThreat.aggravating with
          weaponThreatEvidence := some {
            weaponClass := .airgun
            qualifiesUnderFirearmsControlActSection1 := False
            residualObjectLikelyToInflictGrievousBodilyHarmOrDangerousWoundIfUsedToCommitAssault := False } } }).Qualifies := by
  simp [Section18ProtectedProsecution.Qualifies,
    Section18AggravatingFacts.WeaponThreatDefinitionLinked,
    Section18AggravatingFacts.WeaponThreatEvidenceQualified,
    IsDvaWeapon, section18TestWeaponThreat]

/-- The residual-object route requires the likelihood condition in the
DVA definition, not an FCA classification. -/
example : ¬
    ({ section18TestWeaponThreat with
        aggravating := {
          section18TestWeaponThreat.aggravating with
          weaponThreatEvidence := some {
            weaponClass := .otherObjectLikelyToCauseGrievousBodilyHarmOrDangerousWound
            qualifiesUnderFirearmsControlActSection1 := False
            residualObjectLikelyToInflictGrievousBodilyHarmOrDangerousWoundIfUsedToCommitAssault := False } } }).Qualifies := by
  simp [Section18ProtectedProsecution.Qualifies,
    Section18AggravatingFacts.WeaponThreatDefinitionLinked,
    Section18AggravatingFacts.WeaponThreatEvidenceQualified,
    IsDvaWeapon, section18TestWeaponThreat]

/-- A residual object qualifies when the statutory likelihood condition
is established, even though it is not within the FCA category limb. -/
example : Section18AggravatingFacts.WeaponThreatEvidenceQualified
    { section18TestWeaponThreat.aggravating with
      weaponThreatEvidence := some {
        weaponClass := .otherObjectLikelyToCauseGrievousBodilyHarmOrDangerousWound
        qualifiesUnderFirearmsControlActSection1 := False
        residualObjectLikelyToInflictGrievousBodilyHarmOrDangerousWoundIfUsedToCommitAssault := True } } := by
  simp [Section18AggravatingFacts.WeaponThreatEvidenceQualified,
    IsDvaWeapon]


/-! ## Section 1 communication definitions ↔ section 7(1)(gA) -/

/-- Section 7(1)(gA)'s electronic-communication limb consumes the
defined electronic-communication concept and an order-identified item. -/
example : Section7CommunicationDefinitionLinkedCompliant {
    prohibitionFacts := {
      prohibition := .disclosingSpecifiedCommunication
      bestInterestsOfComplainant := False }
    communicationEvidence := .electronic 7101 {
      payload := .text
      disclosedByMeansOfDvaElectronicCommunicationsService := True }
    specifiedCommunicationIdentity := 7101
    specifiedInProtectionOrder := True } := by
  simp [Section7CommunicationDefinitionLinkedCompliant,
    Section7ProhibitionPermitted, Section7CommunicationEvidence.identity,
    Section7CommunicationEvidence.Qualifies, IsDvaElectronicCommunication]

/-- The alternative "making available any communication" limb consumes
the separate non-electronic communication definition. -/
example : Section7CommunicationDefinitionLinkedCompliant {
    prohibitionFacts := {
      prohibition := .disclosingSpecifiedCommunication
      bestInterestsOfComplainant := False }
    communicationEvidence := .nonElectronic 7102 {
      content := .letter
      usedToImpartInformationOrIdeas := True
      isElectronicCommunication := False }
    specifiedCommunicationIdentity := 7102
    specifiedInProtectionOrder := True } := by
  simp [Section7CommunicationDefinitionLinkedCompliant,
    Section7ProhibitionPermitted, Section7CommunicationEvidence.identity,
    Section7CommunicationEvidence.Qualifies, IsDvaCommunication]

/-- A communication not specified in the protection order cannot be
attached to the section 7(1)(gA) prohibition. -/
example : ¬ Section7CommunicationDefinitionLinkedCompliant {
    prohibitionFacts := {
      prohibition := .disclosingSpecifiedCommunication
      bestInterestsOfComplainant := False }
    communicationEvidence := .electronic 7103 {
      payload := .video
      disclosedByMeansOfDvaElectronicCommunicationsService := True }
    specifiedCommunicationIdentity := 7103
    specifiedInProtectionOrder := False } := by
  simp [Section7CommunicationDefinitionLinkedCompliant,
    Section7ProhibitionPermitted, Section7CommunicationEvidence.identity,
    Section7CommunicationEvidence.Qualifies, IsDvaElectronicCommunication]

/-- The order's specified communication and the evidence must refer to
the same item. -/
example : ¬ Section7CommunicationDefinitionLinkedCompliant {
    prohibitionFacts := {
      prohibition := .disclosingSpecifiedCommunication
      bestInterestsOfComplainant := False }
    communicationEvidence := .nonElectronic 7104 {
      content := .photo
      usedToImpartInformationOrIdeas := True
      isElectronicCommunication := False }
    specifiedCommunicationIdentity := 7105
    specifiedInProtectionOrder := True } := by
  simp [Section7CommunicationDefinitionLinkedCompliant,
    Section7ProhibitionPermitted, Section7CommunicationEvidence.identity,
    Section7CommunicationEvidence.Qualifies, IsDvaCommunication]

/-- The general "communication" route cannot be used for an item that
is itself an electronic communication. -/
example : ¬ Section7CommunicationDefinitionLinkedCompliant {
    prohibitionFacts := {
      prohibition := .disclosingSpecifiedCommunication
      bestInterestsOfComplainant := False }
    communicationEvidence := .nonElectronic 7106 {
      content := .text
      usedToImpartInformationOrIdeas := True
      isElectronicCommunication := True }
    specifiedCommunicationIdentity := 7106
    specifiedInProtectionOrder := True } := by
  simp [Section7CommunicationDefinitionLinkedCompliant,
    Section7ProhibitionPermitted, Section7CommunicationEvidence.identity,
    Section7CommunicationEvidence.Qualifies, IsDvaCommunication]

/-- The definition link is active only for the communication prohibition,
not for an unrelated section 7 prohibition. -/
example : ¬ Section7CommunicationDefinitionLinkedCompliant {
    prohibitionFacts := {
      prohibition := .committingOrAttemptingDomesticViolence
      bestInterestsOfComplainant := False }
    communicationEvidence := .electronic 7107 {
      payload := .sound
      disclosedByMeansOfDvaElectronicCommunicationsService := True }
    specifiedCommunicationIdentity := 7107
    specifiedInProtectionOrder := True } := by
  simp [Section7CommunicationDefinitionLinkedCompliant,
    Section7ProhibitionPermitted, Section7CommunicationEvidence.identity,
    Section7CommunicationEvidence.Qualifies, IsDvaElectronicCommunication]



end DomesticViolenceAct


namespace DomesticViolenceAct

/-! ## Section 1 medical-practitioner definition → functionary consumers -/

/-- The medical-practitioner functionary route is supported only by the
imported Health Professions Act registration qualification. -/
example (q : FunctionaryQualification) (m : MedicalPractitionerQualification)
    (hRoute : q.registeredMedicalPractitioner)
    (h : FunctionaryMedicalPractitionerRouteCoherent q m) :
    IsDvaMedicalPractitioner m :=
  (h hRoute).2

/-- An unregistered person cannot support the medical-practitioner
functionary route merely because the route flag is asserted. -/
example (q : FunctionaryQualification) (m : MedicalPractitionerQualification)
    (hRoute : q.registeredMedicalPractitioner)
    (hNotRegistered : ¬ m.registeredUnderHealthProfessionsAct) :
    ¬ FunctionaryMedicalPractitionerRouteCoherent q m := by
  intro hCoherent
  exact hNotRegistered ((hCoherent hRoute).2)

/-- Section 2A's functionary reporter link projects the HPA registration
requirement when the medical-practitioner route is asserted. -/
example (link : Section2AFunctionaryMedicalPractitionerDefinitionLink)
    (h : Section2AFunctionaryMedicalPractitionerDefinitionLinkedCompliant link)
    (hRoute :
      link.functionaryLink.qualification.registeredMedicalPractitioner) :
    IsDvaMedicalPractitioner link.medicalPractitioner :=
  section2a_medical_practitioner_functionary_requires_hpa_registration
    link h hRoute

/-- Section 4(3)'s representative-applicant route applies the same HPA
registration condition without disturbing the separate material-interest
alternative. -/
example (link : Section4RepresentativeMedicalPractitionerDefinitionLink)
    (h : Section4RepresentativeMedicalPractitionerDefinitionLinkedCompliant link)
    (hFunctionary : link.functionaryLink.facts.applicantIsFunctionary)
    (hRoute :
      link.functionaryLink.qualification.registeredMedicalPractitioner) :
    IsDvaMedicalPractitioner link.medicalPractitioner :=
  section4_medical_practitioner_functionary_requires_hpa_registration
    link h hFunctionary hRoute


end DomesticViolenceAct


namespace DomesticViolenceAct

/-! ## Section 1 social-worker definition → functionary consumers -/

/-- An asserted social-worker functionary route must carry the DVA's
registration qualification under Social Service Professions Act s 17. -/
example (q : FunctionaryQualification) (s : SocialWorkerQualification)
    (hRoute : q.qualifiesAsSocialWorker)
    (h : FunctionarySocialWorkerRouteCoherent q s) :
    IsDvaSocialWorker s :=
  (h hRoute).2

/-- An unregistered person cannot satisfy the direct social-worker
functionary route merely because its route flag is asserted. -/
example (q : FunctionaryQualification) (s : SocialWorkerQualification)
    (hRoute : q.qualifiesAsSocialWorker)
    (hNotRegistered : ¬ s.registeredUnderSocialServiceProfessionsActSection17) :
    ¬ FunctionarySocialWorkerRouteCoherent q s := by
  intro hCoherent
  exact hNotRegistered ((hCoherent hRoute).2)

/-- Section 2A's functionary reporter route preserves the social-worker
registration requirement. -/
example (link : Section2AFunctionarySocialWorkerDefinitionLink)
    (h : Section2AFunctionarySocialWorkerDefinitionLinkedCompliant link)
    (hRoute : link.functionaryLink.qualification.qualifiesAsSocialWorker) :
    IsDvaSocialWorker link.socialWorker :=
  section2a_social_worker_functionary_requires_registration link h hRoute

/-- Section 4(3)'s functionary representative route preserves social-worker
registration; the separate material-interest alternative is unchanged. -/
example (link : Section4RepresentativeSocialWorkerDefinitionLink)
    (h : Section4RepresentativeSocialWorkerDefinitionLinkedCompliant link)
    (hFunctionary : link.functionaryLink.facts.applicantIsFunctionary)
    (hRoute : link.functionaryLink.qualification.qualifiesAsSocialWorker) :
    IsDvaSocialWorker link.socialWorker :=
  section4_social_worker_functionary_requires_registration
    link h hFunctionary hRoute

end DomesticViolenceAct


namespace DomesticViolenceAct

/-! ## Section 1 educator definition → functionary consumers -/

/-- An asserted educator functionary route must satisfy the DVA's typed
institution and activity qualification. -/
example (q : FunctionaryQualification) (e : EducatorQualification)
    (hRoute : q.educator)
    (h : FunctionaryEducatorRouteCoherent q e) :
    IsDvaEducator e :=
  (h hRoute).2

/-- An educator route with no qualifying statutory educational activity
cannot be supported by the functionary route flag. -/
example (q : FunctionaryQualification) (e : EducatorQualification)
    (hRoute : q.educator)
    (hNoActivity : ¬ IsDvaEducator e) :
    ¬ FunctionaryEducatorRouteCoherent q e := by
  intro hCoherent
  exact hNoActivity ((hCoherent hRoute).2)

/-- Section 2A's functionary reporter route preserves the educator
definition. -/
example (link : Section2AFunctionaryEducatorDefinitionLink)
    (h : Section2AFunctionaryEducatorDefinitionLinkedCompliant link)
    (hRoute : link.functionaryLink.qualification.educator) :
    IsDvaEducator link.educator :=
  section2a_educator_functionary_requires_statutory_qualification
    link h hRoute

/-- Section 4(3)'s functionary representative route preserves the educator
definition; the material-interest alternative remains independent. -/
example (link : Section4RepresentativeEducatorDefinitionLink)
    (h : Section4RepresentativeEducatorDefinitionLinkedCompliant link)
    (hFunctionary : link.functionaryLink.facts.applicantIsFunctionary)
    (hRoute : link.functionaryLink.qualification.educator) :
    IsDvaEducator link.educator :=
  section4_educator_functionary_requires_statutory_qualification
    link h hFunctionary hRoute

end DomesticViolenceAct


namespace DomesticViolenceAct

/-! ## Section 1 care-giver definition → functionary consumers -/

/-- The typed care-giver qualification preserves the strict adult threshold
and the alternative daily-needs/substantial-contact routes. -/
example :
    IsDvaCareGiver
      { ageInYears := 19
        responsibleForDailyNeeds := False
        substantialContactWithProtectedPerson := True } := by
  simp [IsDvaCareGiver, IsCareGiver]

/-- A person aged exactly eighteen cannot qualify as a DVA care giver. -/
example (c : CareGiverQualification)
    (hAge : c.ageInYears = 18) :
    ¬ IsDvaCareGiver c := by
  simp [IsDvaCareGiver, IsCareGiver, hAge]

/-- An asserted care-giver functionary route must carry the typed
statutory care-giver qualification. -/
example (q : FunctionaryQualification) (c : CareGiverQualification)
    (hRoute : q.careGiver)
    (h : FunctionaryCareGiverRouteCoherent q c) :
    IsDvaCareGiver c :=
  (h hRoute).2

/-- Section 2A's functionary reporter route preserves the care-giver
age and alternative care/contact requirements. -/
example (link : Section2AFunctionaryCareGiverDefinitionLink)
    (h : Section2AFunctionaryCareGiverDefinitionLinkedCompliant link)
    (hRoute : link.functionaryLink.qualification.careGiver) :
    IsDvaCareGiver link.careGiver :=
  section2a_care_giver_functionary_requires_statutory_qualification
    link h hRoute

/-- Section 4(3)'s functionary representative route preserves the care-giver
qualification; the material-interest alternative remains independent. -/
example (link : Section4RepresentativeCareGiverDefinitionLink)
    (h : Section4RepresentativeCareGiverDefinitionLinkedCompliant link)
    (hFunctionary : link.functionaryLink.facts.applicantIsFunctionary)
    (hRoute : link.functionaryLink.qualification.careGiver) :
    IsDvaCareGiver link.careGiver :=
  section4_care_giver_functionary_requires_statutory_qualification
    link h hFunctionary hRoute

end DomesticViolenceAct


namespace DomesticViolenceAct

/-! ## Canonical functionary predicate rejects unsupported direct-route flags -/

/-- A bare medical-practitioner route flag cannot qualify without typed
Health Professions Act registration evidence. -/
example :
    ¬ IsFunctionary
      { registeredMedicalPractitioner := True
        qualifiesAsSocialWorker := False
        educator := False
        careGiver := False
        healthCarePersonnelUnderNationalHealthAct := False
        healthCarePersonnelCategoryDesignatedByDGHealthUnder18B := False
        employedByPublicHealthEstablishment := False
        publicHealthOfficialCategoryDesignatedByDGHealthUnder18B := False
        otherPersonInGazettedMinisterialClassOrCategoryUnder2A1 := False
        otherPersonEmployedByGazettedMinisterialClassOrCategoryOfEntitiesUnder2A1 := False } := by
  simp [IsFunctionary]

/-- A bare social-worker route flag cannot qualify without typed
Social Service Professions Act registration evidence. -/
example :
    ¬ IsFunctionary
      { registeredMedicalPractitioner := False
        qualifiesAsSocialWorker := True
        educator := False
        careGiver := False
        healthCarePersonnelUnderNationalHealthAct := False
        healthCarePersonnelCategoryDesignatedByDGHealthUnder18B := False
        employedByPublicHealthEstablishment := False
        publicHealthOfficialCategoryDesignatedByDGHealthUnder18B := False
        otherPersonInGazettedMinisterialClassOrCategoryUnder2A1 := False
        otherPersonEmployedByGazettedMinisterialClassOrCategoryOfEntitiesUnder2A1 := False } := by
  simp [IsFunctionary]

/-- A bare educator route flag cannot qualify without typed institution
and educational-activity evidence. -/
example :
    ¬ IsFunctionary
      { registeredMedicalPractitioner := False
        qualifiesAsSocialWorker := False
        educator := True
        careGiver := False
        healthCarePersonnelUnderNationalHealthAct := False
        healthCarePersonnelCategoryDesignatedByDGHealthUnder18B := False
        employedByPublicHealthEstablishment := False
        publicHealthOfficialCategoryDesignatedByDGHealthUnder18B := False
        otherPersonInGazettedMinisterialClassOrCategoryUnder2A1 := False
        otherPersonEmployedByGazettedMinisterialClassOrCategoryOfEntitiesUnder2A1 := False } := by
  simp [IsFunctionary]

/-- A bare care-giver route flag cannot qualify without typed age and
care/contact evidence. -/
example :
    ¬ IsFunctionary
      { registeredMedicalPractitioner := False
        qualifiesAsSocialWorker := False
        educator := False
        careGiver := True
        healthCarePersonnelUnderNationalHealthAct := False
        healthCarePersonnelCategoryDesignatedByDGHealthUnder18B := False
        employedByPublicHealthEstablishment := False
        publicHealthOfficialCategoryDesignatedByDGHealthUnder18B := False
        otherPersonInGazettedMinisterialClassOrCategoryUnder2A1 := False
        otherPersonEmployedByGazettedMinisterialClassOrCategoryOfEntitiesUnder2A1 := False } := by
  simp [IsFunctionary]

/-! ## Section 1 emergency monetary relief consumed by section 7(4) -/

example : Section7EmergencyReliefDefinitionLinkedCompliant
    { facts :=
        { reliefOrdered := True
          financialNeedsAndResourcesOfBothConsidered := True
          hasEffectAsCivilJudgmentOfMagistratesCourt := True }
      reliefKind := some (.compensation
        { lossKind := .medicalOpticalDentalOrRelatedExpenses
          lossSufferedBeforeOrAtProtectionOrderIssue := True
          lossResultedFromDomesticViolence := True }) } := by
  simp [Section7EmergencyReliefDefinitionLinkedCompliant,
    Section7EmergencyReliefPermitted, QualifiesAsEmergencyMonetaryRelief,
    QualifiesAsEmergencyCompensation]

example : Section7EmergencyReliefDefinitionLinkedCompliant
    { facts :=
        { reliefOrdered := True
          financialNeedsAndResourcesOfBothConsidered := True
          hasEffectAsCivilJudgmentOfMagistratesCourt := True }
      reliefKind := some (.maintenance
        { beneficiary := .child
          beneficiaryInComplainantCare := True
          respondentHasDutyOfCare := True
          maintenanceProceedingsUnderMaintenanceActPendingFinalisation := True }) } := by
  simp [Section7EmergencyReliefDefinitionLinkedCompliant,
    Section7EmergencyReliefPermitted, QualifiesAsEmergencyMonetaryRelief,
    QualifiesAsEmergencyMaintenance]

example : ¬ Section7EmergencyReliefDefinitionLinkedCompliant
    { facts :=
        { reliefOrdered := True
          financialNeedsAndResourcesOfBothConsidered := True
          hasEffectAsCivilJudgmentOfMagistratesCourt := True }
      reliefKind := some (.compensation
        { lossKind := .lossOfEarnings
          lossSufferedBeforeOrAtProtectionOrderIssue := True
          lossResultedFromDomesticViolence := False }) } := by
  simp [Section7EmergencyReliefDefinitionLinkedCompliant,
    Section7EmergencyReliefPermitted, QualifiesAsEmergencyMonetaryRelief,
    QualifiesAsEmergencyCompensation]

example : ¬ Section7EmergencyReliefDefinitionLinkedCompliant
    { facts :=
        { reliefOrdered := True
          financialNeedsAndResourcesOfBothConsidered := True
          hasEffectAsCivilJudgmentOfMagistratesCourt := True }
      reliefKind := some (.maintenance
        { beneficiary := .olderPerson
          beneficiaryInComplainantCare := True
          respondentHasDutyOfCare := False
          maintenanceProceedingsUnderMaintenanceActPendingFinalisation := True }) } := by
  simp [Section7EmergencyReliefDefinitionLinkedCompliant,
    Section7EmergencyReliefPermitted, QualifiesAsEmergencyMonetaryRelief,
    QualifiesAsEmergencyMaintenance]

example : ¬ Section7EmergencyReliefDefinitionLinkedCompliant
    { facts :=
        { reliefOrdered := True
          financialNeedsAndResourcesOfBothConsidered := True
          hasEffectAsCivilJudgmentOfMagistratesCourt := True }
      reliefKind := none } := by
  simp [Section7EmergencyReliefDefinitionLinkedCompliant,
    Section7EmergencyReliefPermitted]

example : Section7EmergencyReliefDefinitionLinkedCompliant
    { facts :=
        { reliefOrdered := False
          financialNeedsAndResourcesOfBothConsidered := False
          hasEffectAsCivilJudgmentOfMagistratesCourt := False }
      reliefKind := none } := by
  simp [Section7EmergencyReliefDefinitionLinkedCompliant,
    Section7EmergencyReliefPermitted]


/-! ## Section 1 child definition consumed by section 7(5)(c) -/

example : Section7AddressProtectionDefinitionLinkedCompliant
    { facts :=
        { natureOfOrderNecessitatesDisclosure := False
          addressOrContactDetailsIncluded := False
          safetyDirectionsNeeded := False
          safetyDirectionIssuedWhereNeeded := False
          complainantOrRelatedPersonIsChild := True
          childrensCourtInquiryHeld := True
          childPhysicalHomeOrWorkAddressDisclosed := True }
      childAgeInYears := some 17
      childSubjectIdentity := 71
      protectedAddressSubjectIdentity := 71 } := by
  simp [Section7AddressProtectionDefinitionLinkedCompliant,
    Section7AddressProtectionCompliant, IsChild]

example : ¬ Section7AddressProtectionDefinitionLinkedCompliant
    { facts :=
        { natureOfOrderNecessitatesDisclosure := False
          addressOrContactDetailsIncluded := False
          safetyDirectionsNeeded := False
          safetyDirectionIssuedWhereNeeded := False
          complainantOrRelatedPersonIsChild := True
          childrensCourtInquiryHeld := False
          childPhysicalHomeOrWorkAddressDisclosed := False }
      childAgeInYears := some 18
      childSubjectIdentity := 72
      protectedAddressSubjectIdentity := 72 } := by
  simp [Section7AddressProtectionDefinitionLinkedCompliant,
    Section7AddressProtectionCompliant, IsChild]

example : ¬ Section7AddressProtectionDefinitionLinkedCompliant
    { facts :=
        { natureOfOrderNecessitatesDisclosure := False
          addressOrContactDetailsIncluded := False
          safetyDirectionsNeeded := False
          safetyDirectionIssuedWhereNeeded := False
          complainantOrRelatedPersonIsChild := True
          childrensCourtInquiryHeld := True
          childPhysicalHomeOrWorkAddressDisclosed := True }
      childAgeInYears := some 17
      childSubjectIdentity := 73
      protectedAddressSubjectIdentity := 74 } := by
  simp [Section7AddressProtectionDefinitionLinkedCompliant,
    Section7AddressProtectionCompliant, IsChild]

example : ¬ Section7AddressProtectionDefinitionLinkedCompliant
    { facts :=
        { natureOfOrderNecessitatesDisclosure := False
          addressOrContactDetailsIncluded := False
          safetyDirectionsNeeded := False
          safetyDirectionIssuedWhereNeeded := False
          complainantOrRelatedPersonIsChild := True
          childrensCourtInquiryHeld := False
          childPhysicalHomeOrWorkAddressDisclosed := False }
      childAgeInYears := none
      childSubjectIdentity := 75
      protectedAddressSubjectIdentity := 75 } := by
  simp [Section7AddressProtectionDefinitionLinkedCompliant,
    Section7AddressProtectionCompliant]

example : Section7AddressProtectionDefinitionLinkedCompliant
    { facts :=
        { natureOfOrderNecessitatesDisclosure := False
          addressOrContactDetailsIncluded := False
          safetyDirectionsNeeded := False
          safetyDirectionIssuedWhereNeeded := False
          complainantOrRelatedPersonIsChild := False
          childrensCourtInquiryHeld := False
          childPhysicalHomeOrWorkAddressDisclosed := False }
      childAgeInYears := none
      childSubjectIdentity := 76
      protectedAddressSubjectIdentity := 76 } := by
  simp [Section7AddressProtectionDefinitionLinkedCompliant,
    Section7AddressProtectionCompliant]



/-! ## Section 1 related-person definition consumed by section 7(5) -/

example : Section7RelatedPersonAddressProtectionDefinitionLinkedCompliant
    { addressProtection :=
        { facts :=
            { natureOfOrderNecessitatesDisclosure := False
              addressOrContactDetailsIncluded := False
              safetyDirectionsNeeded := False
              safetyDirectionIssuedWhereNeeded := False
              complainantOrRelatedPersonIsChild := True
              childrensCourtInquiryHeld := False
              childPhysicalHomeOrWorkAddressDisclosed := False }
          childAgeInYears := some 12
          childSubjectIdentity := 20
          protectedAddressSubjectIdentity := 20 }
      complainantIdentity := 10
      addressSubjectIdentity := 20
      addressSubjectIsRelatedPerson := True
      relatedPersonEvidence := some
        { complainant := 10
          person := 20
          familyMemberOfComplainant := True
          memberOfComplainantHousehold := False
          closeRelationshipAssessment := none } } := by
  simp [Section7RelatedPersonAddressProtectionDefinitionLinkedCompliant,
    Section7AddressProtectionDefinitionLinkedCompliant,
    Section7AddressProtectionCompliant, IsChild,
    IsRelatedPersonByStatutoryDefinition]

example : Section7RelatedPersonAddressProtectionDefinitionLinkedCompliant
    { addressProtection :=
        { facts :=
            { natureOfOrderNecessitatesDisclosure := False
              addressOrContactDetailsIncluded := False
              safetyDirectionsNeeded := False
              safetyDirectionIssuedWhereNeeded := False
              complainantOrRelatedPersonIsChild := False
              childrensCourtInquiryHeld := False
              childPhysicalHomeOrWorkAddressDisclosed := False }
          childAgeInYears := none
          childSubjectIdentity := 30
          protectedAddressSubjectIdentity := 30 }
      complainantIdentity := 10
      addressSubjectIdentity := 30
      addressSubjectIsRelatedPerson := True
      relatedPersonEvidence := some
        { complainant := 10
          person := 30
          familyMemberOfComplainant := False
          memberOfComplainantHousehold := True
          closeRelationshipAssessment := none } } := by
  simp [Section7RelatedPersonAddressProtectionDefinitionLinkedCompliant,
    Section7AddressProtectionDefinitionLinkedCompliant,
    Section7AddressProtectionCompliant,
    IsRelatedPersonByStatutoryDefinition]

example : Section7RelatedPersonAddressProtectionDefinitionLinkedCompliant
    { addressProtection :=
        { facts :=
            { natureOfOrderNecessitatesDisclosure := False
              addressOrContactDetailsIncluded := False
              safetyDirectionsNeeded := False
              safetyDirectionIssuedWhereNeeded := False
              complainantOrRelatedPersonIsChild := False
              childrensCourtInquiryHeld := False
              childPhysicalHomeOrWorkAddressDisclosed := False }
          childAgeInYears := none
          childSubjectIdentity := 40
          protectedAddressSubjectIdentity := 40 }
      complainantIdentity := 10
      addressSubjectIdentity := 40
      addressSubjectIsRelatedPerson := True
      relatedPersonEvidence := some
        { complainant := 10
          person := 40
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
              courtDeterminesRelationshipClose := True } } } := by
  simp [Section7RelatedPersonAddressProtectionDefinitionLinkedCompliant,
    Section7AddressProtectionDefinitionLinkedCompliant,
    Section7AddressProtectionCompliant,
    IsRelatedPersonByStatutoryDefinition,
    CloseRelationshipJudicialAssessment.Valid]

example : ¬ Section7RelatedPersonAddressProtectionDefinitionLinkedCompliant
    { addressProtection :=
        { facts :=
            { natureOfOrderNecessitatesDisclosure := False
              addressOrContactDetailsIncluded := False
              safetyDirectionsNeeded := False
              safetyDirectionIssuedWhereNeeded := False
              complainantOrRelatedPersonIsChild := False
              childrensCourtInquiryHeld := False
              childPhysicalHomeOrWorkAddressDisclosed := False }
          childAgeInYears := none
          childSubjectIdentity := 50
          protectedAddressSubjectIdentity := 50 }
      complainantIdentity := 10
      addressSubjectIdentity := 50
      addressSubjectIsRelatedPerson := True
      relatedPersonEvidence := none } := by
  simp [Section7RelatedPersonAddressProtectionDefinitionLinkedCompliant,
    Section7AddressProtectionDefinitionLinkedCompliant,
    Section7AddressProtectionCompliant]

example : ¬ Section7RelatedPersonAddressProtectionDefinitionLinkedCompliant
    { addressProtection :=
        { facts :=
            { natureOfOrderNecessitatesDisclosure := False
              addressOrContactDetailsIncluded := False
              safetyDirectionsNeeded := False
              safetyDirectionIssuedWhereNeeded := False
              complainantOrRelatedPersonIsChild := False
              childrensCourtInquiryHeld := False
              childPhysicalHomeOrWorkAddressDisclosed := False }
          childAgeInYears := none
          childSubjectIdentity := 60
          protectedAddressSubjectIdentity := 60 }
      complainantIdentity := 10
      addressSubjectIdentity := 60
      addressSubjectIsRelatedPerson := True
      relatedPersonEvidence := some
        { complainant := 11
          person := 60
          familyMemberOfComplainant := True
          memberOfComplainantHousehold := False
          closeRelationshipAssessment := none } } := by
  simp [Section7RelatedPersonAddressProtectionDefinitionLinkedCompliant,
    Section7AddressProtectionDefinitionLinkedCompliant,
    Section7AddressProtectionCompliant,
    IsRelatedPersonByStatutoryDefinition]

example : ¬ Section7RelatedPersonAddressProtectionDefinitionLinkedCompliant
    { addressProtection :=
        { facts :=
            { natureOfOrderNecessitatesDisclosure := False
              addressOrContactDetailsIncluded := False
              safetyDirectionsNeeded := False
              safetyDirectionIssuedWhereNeeded := False
              complainantOrRelatedPersonIsChild := False
              childrensCourtInquiryHeld := False
              childPhysicalHomeOrWorkAddressDisclosed := False }
          childAgeInYears := none
          childSubjectIdentity := 70
          protectedAddressSubjectIdentity := 70 }
      complainantIdentity := 10
      addressSubjectIdentity := 70
      addressSubjectIsRelatedPerson := True
      relatedPersonEvidence := some
        { complainant := 10
          person := 71
          familyMemberOfComplainant := True
          memberOfComplainantHousehold := False
          closeRelationshipAssessment := none } } := by
  simp [Section7RelatedPersonAddressProtectionDefinitionLinkedCompliant,
    Section7AddressProtectionDefinitionLinkedCompliant,
    Section7AddressProtectionCompliant,
    IsRelatedPersonByStatutoryDefinition]

example : Section7RelatedPersonAddressProtectionDefinitionLinkedCompliant
    { addressProtection :=
        { facts :=
            { natureOfOrderNecessitatesDisclosure := False
              addressOrContactDetailsIncluded := False
              safetyDirectionsNeeded := False
              safetyDirectionIssuedWhereNeeded := False
              complainantOrRelatedPersonIsChild := False
              childrensCourtInquiryHeld := False
              childPhysicalHomeOrWorkAddressDisclosed := False }
          childAgeInYears := none
          childSubjectIdentity := 10
          protectedAddressSubjectIdentity := 10 }
      complainantIdentity := 10
      addressSubjectIdentity := 10
      addressSubjectIsRelatedPerson := False
      relatedPersonEvidence := none } := by
  simp [Section7RelatedPersonAddressProtectionDefinitionLinkedCompliant,
    Section7AddressProtectionDefinitionLinkedCompliant,
    Section7AddressProtectionCompliant]

example : ¬ Section7RelatedPersonAddressProtectionDefinitionLinkedCompliant
    { addressProtection :=
        { facts :=
            { natureOfOrderNecessitatesDisclosure := False
              addressOrContactDetailsIncluded := False
              safetyDirectionsNeeded := False
              safetyDirectionIssuedWhereNeeded := False
              complainantOrRelatedPersonIsChild := False
              childrensCourtInquiryHeld := False
              childPhysicalHomeOrWorkAddressDisclosed := False }
          childAgeInYears := none
          childSubjectIdentity := 80
          protectedAddressSubjectIdentity := 80 }
      complainantIdentity := 10
      addressSubjectIdentity := 80
      addressSubjectIsRelatedPerson := False
      relatedPersonEvidence := none } := by
  simp [Section7RelatedPersonAddressProtectionDefinitionLinkedCompliant,
    Section7AddressProtectionDefinitionLinkedCompliant,
    Section7AddressProtectionCompliant]


/-! ## Section 1 related-person definition consumed by section 9(1) seizure grounds -/

example : Section9RelatedPersonSeizureDefinitionLinkedCompliant
    { facts :=
        { evidenceBeforeCourt := True
          seizureOrderedRegardlessOfEmploymentPossessionRequirements := True
          respondentThreatenedOrExpressedIntentToKillOrInjure := True
          possessionNotInBestInterestsDueToMentalStateOrViolenceOrIntoxicants := False
          courtOrdersSAPSSeizure := True
          sapsMemberIdentity := none }
      complainantIdentity := 10
      relatedPersonThreatGroundAsserted := True
      relatedPersonThreatEvidence := some
        { complainant := 10
          person := 20
          familyMemberOfComplainant := True
          memberOfComplainantHousehold := False
          closeRelationshipAssessment := none }
      relatedPersonBestInterestsGroundAsserted := False
      relatedPersonBestInterestsEvidence := none } := by
  simp [Section9RelatedPersonSeizureDefinitionLinkedCompliant,
    Section9SeizureDuty, Section9RelatedPersonEvidenceMatchesComplainant,
    IsRelatedPersonByStatutoryDefinition]

example : Section9RelatedPersonSeizureDefinitionLinkedCompliant
    { facts :=
        { evidenceBeforeCourt := True
          seizureOrderedRegardlessOfEmploymentPossessionRequirements := True
          respondentThreatenedOrExpressedIntentToKillOrInjure := False
          possessionNotInBestInterestsDueToMentalStateOrViolenceOrIntoxicants := True
          courtOrdersSAPSSeizure := True
          sapsMemberIdentity := none }
      complainantIdentity := 10
      relatedPersonThreatGroundAsserted := False
      relatedPersonThreatEvidence := none
      relatedPersonBestInterestsGroundAsserted := True
      relatedPersonBestInterestsEvidence := some
        { complainant := 10
          person := 30
          familyMemberOfComplainant := False
          memberOfComplainantHousehold := True
          closeRelationshipAssessment := none } } := by
  simp [Section9RelatedPersonSeizureDefinitionLinkedCompliant,
    Section9SeizureDuty, Section9RelatedPersonEvidenceMatchesComplainant,
    IsRelatedPersonByStatutoryDefinition]

example : Section9RelatedPersonSeizureDefinitionLinkedCompliant
    { facts :=
        { evidenceBeforeCourt := True
          seizureOrderedRegardlessOfEmploymentPossessionRequirements := True
          respondentThreatenedOrExpressedIntentToKillOrInjure := True
          possessionNotInBestInterestsDueToMentalStateOrViolenceOrIntoxicants := False
          courtOrdersSAPSSeizure := True
          sapsMemberIdentity := none }
      complainantIdentity := 10
      relatedPersonThreatGroundAsserted := True
      relatedPersonThreatEvidence := some
        { complainant := 10
          person := 40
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
              courtDeterminesRelationshipClose := True } }
      relatedPersonBestInterestsGroundAsserted := False
      relatedPersonBestInterestsEvidence := none } := by
  simp [Section9RelatedPersonSeizureDefinitionLinkedCompliant,
    Section9SeizureDuty, Section9RelatedPersonEvidenceMatchesComplainant,
    IsRelatedPersonByStatutoryDefinition,
    CloseRelationshipJudicialAssessment.Valid]

example : ¬ Section9RelatedPersonSeizureDefinitionLinkedCompliant
    { facts :=
        { evidenceBeforeCourt := True
          seizureOrderedRegardlessOfEmploymentPossessionRequirements := True
          respondentThreatenedOrExpressedIntentToKillOrInjure := True
          possessionNotInBestInterestsDueToMentalStateOrViolenceOrIntoxicants := False
          courtOrdersSAPSSeizure := True
          sapsMemberIdentity := none }
      complainantIdentity := 10
      relatedPersonThreatGroundAsserted := True
      relatedPersonThreatEvidence := none
      relatedPersonBestInterestsGroundAsserted := False
      relatedPersonBestInterestsEvidence := none } := by
  simp [Section9RelatedPersonSeizureDefinitionLinkedCompliant,
    Section9SeizureDuty]

example : ¬ Section9RelatedPersonSeizureDefinitionLinkedCompliant
    { facts :=
        { evidenceBeforeCourt := True
          seizureOrderedRegardlessOfEmploymentPossessionRequirements := True
          respondentThreatenedOrExpressedIntentToKillOrInjure := True
          possessionNotInBestInterestsDueToMentalStateOrViolenceOrIntoxicants := False
          courtOrdersSAPSSeizure := True
          sapsMemberIdentity := none }
      complainantIdentity := 10
      relatedPersonThreatGroundAsserted := True
      relatedPersonThreatEvidence := some
        { complainant := 11
          person := 50
          familyMemberOfComplainant := True
          memberOfComplainantHousehold := False
          closeRelationshipAssessment := none }
      relatedPersonBestInterestsGroundAsserted := False
      relatedPersonBestInterestsEvidence := none } := by
  simp [Section9RelatedPersonSeizureDefinitionLinkedCompliant,
    Section9SeizureDuty, Section9RelatedPersonEvidenceMatchesComplainant,
    IsRelatedPersonByStatutoryDefinition]

example : ¬ Section9RelatedPersonSeizureDefinitionLinkedCompliant
    { facts :=
        { evidenceBeforeCourt := True
          seizureOrderedRegardlessOfEmploymentPossessionRequirements := True
          respondentThreatenedOrExpressedIntentToKillOrInjure := False
          possessionNotInBestInterestsDueToMentalStateOrViolenceOrIntoxicants := False
          courtOrdersSAPSSeizure := True
          sapsMemberIdentity := none }
      complainantIdentity := 10
      relatedPersonThreatGroundAsserted := True
      relatedPersonThreatEvidence := some
        { complainant := 10
          person := 60
          familyMemberOfComplainant := True
          memberOfComplainantHousehold := False
          closeRelationshipAssessment := none }
      relatedPersonBestInterestsGroundAsserted := False
      relatedPersonBestInterestsEvidence := none } := by
  simp [Section9RelatedPersonSeizureDefinitionLinkedCompliant,
    Section9SeizureDuty, Section9RelatedPersonEvidenceMatchesComplainant,
    IsRelatedPersonByStatutoryDefinition]

example : Section9RelatedPersonSeizureDefinitionLinkedCompliant
    { facts :=
        { evidenceBeforeCourt := True
          seizureOrderedRegardlessOfEmploymentPossessionRequirements := True
          respondentThreatenedOrExpressedIntentToKillOrInjure := True
          possessionNotInBestInterestsDueToMentalStateOrViolenceOrIntoxicants := False
          courtOrdersSAPSSeizure := True
          sapsMemberIdentity := none }
      complainantIdentity := 10
      relatedPersonThreatGroundAsserted := False
      relatedPersonThreatEvidence := none
      relatedPersonBestInterestsGroundAsserted := False
      relatedPersonBestInterestsEvidence := none } := by
  simp [Section9RelatedPersonSeizureDefinitionLinkedCompliant,
    Section9SeizureDuty, Section9RelatedPersonEvidenceMatchesComplainant]


/-! ## Section 1 related-person definition consumed by section 8(5)(a), (d) -/

example : Section8BreachSAPSMemberDefinitionLinkedCompliant
    { section8TestSAPSArrestResponse with
      relatedPersonRiskConsidered := True
      relatedPersonRiskEvidence := some
        { complainant := 10
          person := 820
          familyMemberOfComplainant := True
          memberOfComplainantHousehold := False
          closeRelationshipAssessment := none } } := by
  simp [Section8BreachSAPSMemberDefinitionLinkedCompliant,
    Section8BreachResponseCompliant, IsDvaSAPSMember,
    Section8RelatedPersonEvidenceMatchesComplainant,
    IsRelatedPersonByStatutoryDefinition, section8TestSAPSArrestResponse]

example : Section8BreachSAPSMemberDefinitionLinkedCompliant
    { section8TestSAPSNoticeResponse with
      relatedPersonPriorHarmConsidered := True
      relatedPersonPriorHarmEvidence := some
        { complainant := 10
          person := 821
          familyMemberOfComplainant := False
          memberOfComplainantHousehold := True
          closeRelationshipAssessment := none } } := by
  simp [Section8BreachSAPSMemberDefinitionLinkedCompliant,
    Section8BreachResponseCompliant, IsDvaSAPSMember,
    Section8RelatedPersonEvidenceMatchesComplainant,
    IsRelatedPersonByStatutoryDefinition, section8TestSAPSNoticeResponse]

example : ¬ Section8BreachSAPSMemberDefinitionLinkedCompliant
    { section8TestSAPSArrestResponse with
      relatedPersonRiskConsidered := True
      relatedPersonRiskEvidence := none } := by
  simp [Section8BreachSAPSMemberDefinitionLinkedCompliant,
    Section8BreachResponseCompliant, IsDvaSAPSMember,
    section8TestSAPSArrestResponse]

example : ¬ Section8BreachSAPSMemberDefinitionLinkedCompliant
    { section8TestSAPSArrestResponse with
      relatedPersonRiskConsidered := True
      relatedPersonRiskEvidence := some
        { complainant := 11
          person := 822
          familyMemberOfComplainant := True
          memberOfComplainantHousehold := False
          closeRelationshipAssessment := none } } := by
  simp [Section8BreachSAPSMemberDefinitionLinkedCompliant,
    Section8BreachResponseCompliant, IsDvaSAPSMember,
    Section8RelatedPersonEvidenceMatchesComplainant,
    IsRelatedPersonByStatutoryDefinition, section8TestSAPSArrestResponse]

example : ¬ Section8BreachSAPSMemberDefinitionLinkedCompliant
    { section8TestSAPSNoticeResponse with
      relatedPersonPriorHarmConsidered := True
      relatedPersonPriorHarmEvidence := some
        { complainant := 10
          person := 823
          familyMemberOfComplainant := False
          memberOfComplainantHousehold := False
          closeRelationshipAssessment := none } } := by
  simp [Section8BreachSAPSMemberDefinitionLinkedCompliant,
    Section8BreachResponseCompliant, IsDvaSAPSMember,
    Section8RelatedPersonEvidenceMatchesComplainant,
    IsRelatedPersonByStatutoryDefinition, section8TestSAPSNoticeResponse]

example : Section8BreachSAPSMemberDefinitionLinkedCompliant
    section8TestSAPSArrestResponse := by
  simp [Section8BreachSAPSMemberDefinitionLinkedCompliant,
    Section8BreachResponseCompliant, IsDvaSAPSMember,
    Section8RelatedPersonEvidenceMatchesComplainant,
    section8TestSAPSArrestResponse]


/-! ## Section 1 related-person definition in harassment and related-person abuse -/

example : HarassmentQualifies
    { harassmentBaseFacts with
      target := .relatedPerson
      relatedPersonEvidence := some
        { complainant := 10
          person := 90
          familyMemberOfComplainant := True
          memberOfComplainantHousehold := False
          closeRelationshipAssessment := none }
      followingOrLoiteringIsUnreasonable := True
      followingOrLoiteringInspiresBeliefOfHarmOrPropertyDamage := True } := by
  simp [HarassmentQualifies, HarassmentQualifiesUnder, HarassmentTargetDefinitionLinked,
    IsRelatedPersonByStatutoryDefinition, harassmentBaseFacts]

example : HarassmentQualifies
    { harassmentBaseFacts with
      mechanism := .loiteringNearRelevantPlace
      target := .relatedPerson
      relatedPersonEvidence := some
        { complainant := 10
          person := 91
          familyMemberOfComplainant := False
          memberOfComplainantHousehold := True
          closeRelationshipAssessment := none }
      followingOrLoiteringIsUnreasonable := True
      followingOrLoiteringInspiresBeliefOfHarmOrPropertyDamage := True } := by
  simp [HarassmentQualifies, HarassmentQualifiesUnder, HarassmentTargetDefinitionLinked,
    IsRelatedPersonByStatutoryDefinition, harassmentBaseFacts]

example : ¬ HarassmentQualifies
    { harassmentBaseFacts with
      target := .relatedPerson
      followingOrLoiteringIsUnreasonable := True
      followingOrLoiteringInspiresBeliefOfHarmOrPropertyDamage := True } := by
  simp [HarassmentQualifies, HarassmentQualifiesUnder, HarassmentTargetDefinitionLinked,
    harassmentBaseFacts]

example : ¬ HarassmentQualifies
    { harassmentBaseFacts with
      target := .relatedPerson
      relatedPersonEvidence := some
        { complainant := 11
          person := 92
          familyMemberOfComplainant := True
          memberOfComplainantHousehold := False
          closeRelationshipAssessment := none }
      followingOrLoiteringIsUnreasonable := True
      followingOrLoiteringInspiresBeliefOfHarmOrPropertyDamage := True } := by
  simp [HarassmentQualifies, HarassmentQualifiesUnder, HarassmentTargetDefinitionLinked,
    IsRelatedPersonByStatutoryDefinition, harassmentBaseFacts]

example : HarassmentQualifies
    { harassmentBaseFacts with
      followingOrLoiteringIsUnreasonable := True
      followingOrLoiteringInspiresBeliefOfHarmOrPropertyDamage := True } := by
  simp [HarassmentQualifies, HarassmentQualifiesUnder, HarassmentTargetDefinitionLinked,
    harassmentBaseFacts]

example : ¬ HarassmentQualifies
    { harassmentBaseFacts with
      mechanism := .interferenceWithExclusiveProperty
      target := .relatedPerson
      relatedPersonEvidence := some
        { complainant := 10
          person := 93
          familyMemberOfComplainant := True
          memberOfComplainantHousehold := False
          closeRelationshipAssessment := none }
      propertyInterferenceOccurred := True
      propertyIsExclusivelyUsedOrPossessedByComplainant := True
      propertyInterferenceIsUnreasonable := True } := by
  simp [HarassmentQualifies, HarassmentQualifiesUnder, harassmentBaseFacts]

example : RelatedPersonAbuseQualifies
    { complainantIdentity := 10
      route := .threatenComplainantThroughRelatedPerson
      relatedPersonEvidence :=
        { complainant := 10
          person := 100
          familyMemberOfComplainant := True
          memberOfComplainantHousehold := False
          closeRelationshipAssessment := none }
      specifiedThreatOrActForRoute := True
      capableInCircumstancesOfHarmingComplainant := True } := by
  simp [RelatedPersonAbuseQualifies, IsRelatedPersonByStatutoryDefinition]

example : RelatedPersonAbuseQualifies
    { complainantIdentity := 10
      route := .threatenRelatedPerson
      relatedPersonEvidence :=
        { complainant := 10
          person := 101
          familyMemberOfComplainant := False
          memberOfComplainantHousehold := True
          closeRelationshipAssessment := none }
      specifiedThreatOrActForRoute := True
      capableInCircumstancesOfHarmingComplainant := True } := by
  simp [RelatedPersonAbuseQualifies, IsRelatedPersonByStatutoryDefinition]

example : RelatedPersonAbuseQualifies
    { complainantIdentity := 10
      route := .threatenRelatedPersonThroughComplainant
      relatedPersonEvidence :=
        { complainant := 10
          person := 102
          familyMemberOfComplainant := True
          memberOfComplainantHousehold := False
          closeRelationshipAssessment := none }
      specifiedThreatOrActForRoute := True
      capableInCircumstancesOfHarmingComplainant := True } := by
  simp [RelatedPersonAbuseQualifies, IsRelatedPersonByStatutoryDefinition]

example : RelatedPersonAbuseQualifies
    { complainantIdentity := 10
      route := .actAgainstRelatedPerson
      relatedPersonEvidence :=
        { complainant := 10
          person := 103
          familyMemberOfComplainant := False
          memberOfComplainantHousehold := True
          closeRelationshipAssessment := none }
      specifiedThreatOrActForRoute := True
      capableInCircumstancesOfHarmingComplainant := True } := by
  simp [RelatedPersonAbuseQualifies, IsRelatedPersonByStatutoryDefinition]

example : ¬ RelatedPersonAbuseQualifies
    { complainantIdentity := 10
      route := .actAgainstRelatedPerson
      relatedPersonEvidence :=
        { complainant := 11
          person := 104
          familyMemberOfComplainant := True
          memberOfComplainantHousehold := False
          closeRelationshipAssessment := none }
      specifiedThreatOrActForRoute := True
      capableInCircumstancesOfHarmingComplainant := True } := by
  simp [RelatedPersonAbuseQualifies, IsRelatedPersonByStatutoryDefinition]

example : ¬ RelatedPersonAbuseQualifies
    { complainantIdentity := 10
      route := .actAgainstRelatedPerson
      relatedPersonEvidence :=
        { complainant := 10
          person := 105
          familyMemberOfComplainant := False
          memberOfComplainantHousehold := False
          closeRelationshipAssessment := none }
      specifiedThreatOrActForRoute := True
      capableInCircumstancesOfHarmingComplainant := True } := by
  simp [RelatedPersonAbuseQualifies, IsRelatedPersonByStatutoryDefinition]


/- Section 18(3)–(5): national instructions, SAPS accountability and
parliamentary reporting regressions. -/

example (f : Section18NationalInstructionsFacts)
    (h : Section18NationalInstructionsCompliant f) :
    f.instructionsPublishedInGazette :=
  section18_3_requires_gazette_publication f h

example (f : Section18NationalInstructionsFacts)
    (hNoGazette : ¬ f.instructionsPublishedInGazette) :
    ¬ Section18NationalInstructionsCompliant f := by
  intro h
  exact hNoGazette (section18_3_requires_gazette_publication f h)

example (f : Section18MemberInstructionFacts)
    (h : Section18MemberInstructionCompliant f)
    (hApplies : f.instructionAppliesToMember) :
    f.memberCompliesWithInstruction :=
  section18_3_members_must_comply_when_instruction_applies f h hApplies

/- Section 18(3): the same instruction must be issued, Gazette-published,
applied to the member and complied with by a qualified SAPS member. -/

def section18TestNationalInstructionIdentityLink :
    Section18NationalInstructionIdentityLink :=
  { issuanceFacts := {
      nationalCommissionerIssued := True
      instructionsNecessaryForActFunctions := True
      instructionsPublishedInGazette := True }
    memberFacts := {
      instructionAppliesToMember := True
      memberCompliesWithInstruction := True }
    nationalCommissionerIdentity := 1831
    issuingCommissionerIdentity := 1831
    instructionIdentity := 1832
    gazetteInstructionIdentity := 1832
    appliedInstructionIdentity := 1832
    memberIdentity := 1833
    complianceMemberIdentity := 1833
    memberQualification := { qualifiesAsMemberUnderSAPSActSection1 := True }
    qualificationIdentity := 1833 }

example : Section18NationalInstructionIdentityLinkedCompliant
    section18TestNationalInstructionIdentityLink := by
  simp [Section18NationalInstructionIdentityLinkedCompliant,
    Section18NationalInstructionsCompliant, Section18MemberInstructionCompliant,
    IsDvaSAPSMember, section18TestNationalInstructionIdentityLink]

def section18TestWrongAppliedInstruction :
    Section18NationalInstructionIdentityLink :=
  { section18TestNationalInstructionIdentityLink with
    appliedInstructionIdentity := 1834 }

example : ¬ Section18NationalInstructionIdentityLinkedCompliant
    section18TestWrongAppliedInstruction := by
  simp [Section18NationalInstructionIdentityLinkedCompliant,
    Section18NationalInstructionsCompliant, Section18MemberInstructionCompliant,
    IsDvaSAPSMember, section18TestWrongAppliedInstruction,
    section18TestNationalInstructionIdentityLink]

def section18TestWrongIssuingCommissioner :
    Section18NationalInstructionIdentityLink :=
  { section18TestNationalInstructionIdentityLink with
    issuingCommissionerIdentity := 1835 }

example : ¬ Section18NationalInstructionIdentityLinkedCompliant
    section18TestWrongIssuingCommissioner := by
  simp [Section18NationalInstructionIdentityLinkedCompliant,
    Section18NationalInstructionsCompliant, Section18MemberInstructionCompliant,
    IsDvaSAPSMember, section18TestWrongIssuingCommissioner,
    section18TestNationalInstructionIdentityLink]

def section18TestUnqualifiedInstructionAudience :
    Section18NationalInstructionIdentityLink :=
  { section18TestNationalInstructionIdentityLink with
    memberQualification := { qualifiesAsMemberUnderSAPSActSection1 := False } }

example : ¬ Section18NationalInstructionIdentityLinkedCompliant
    section18TestUnqualifiedInstructionAudience := by
  simp [Section18NationalInstructionIdentityLinkedCompliant,
    Section18NationalInstructionsCompliant, Section18MemberInstructionCompliant,
    IsDvaSAPSMember, section18TestUnqualifiedInstructionAudience,
    section18TestNationalInstructionIdentityLink]

/-- If no instruction applies to the individual, the member-definition
link is dormant; the issuer's instruction-making duty remains independently
enforced by the issuance facts. -/
def section18TestNoInstructionApplies :
    Section18NationalInstructionIdentityLink :=
  { section18TestNationalInstructionIdentityLink with
    memberFacts := {
      instructionAppliesToMember := False
      memberCompliesWithInstruction := False }
    memberQualification := { qualifiesAsMemberUnderSAPSActSection1 := False } }

example : Section18NationalInstructionIdentityLinkedCompliant
    section18TestNoInstructionApplies := by
  simp [Section18NationalInstructionIdentityLinkedCompliant,
    Section18NationalInstructionsCompliant, Section18MemberInstructionCompliant,
    IsDvaSAPSMember, section18TestNoInstructionApplies,
    section18TestNationalInstructionIdentityLink]


example (f : Section18SAPSNonComplianceFacts)
    (h : Section18SAPSNonComplianceCompliant f)
    (hFailure : Section18SAPSFailureIsMisconduct f)
    (hReported : f.failureReportedToSAPS) :
    f.secretariatInformedImmediately :=
  section18_4_reported_failure_requires_immediate_secretariat_notice
    f h hFailure hReported

example (f : Section18SAPSNonComplianceFacts)
    (h : Section18SAPSNonComplianceCompliant f)
    (hMember : f.memberIsSAPS)
    (hAlleged : f.allegedFailureOfActObligation ∨ f.allegedFailureOfNationalInstruction)
    (hNoDirection : ¬ f.secretariatDirectedOtherwise) :
    f.disciplinaryProceedingsInstituted :=
  (section18_4_alleged_failure_requires_discipline_unless_secretariat_directs_otherwise
    f h hMember hAlleged).resolve_left hNoDirection

example (f : Section18SAPSNonComplianceFacts)
    (h : Section18SAPSNonComplianceCompliant f)
    (hFailure : Section18SAPSFailureIsMisconduct f)
    (hReported : f.failureReportedToSAPS)
    (hNoImmediateNotice : ¬ f.secretariatInformedImmediately) :
    ¬ Section18SAPSNonComplianceCompliant f := by
  intro hCompliant
  exact hNoImmediateNotice
    (section18_4_reported_failure_requires_immediate_secretariat_notice
      f hCompliant hFailure hReported)


/- Section 18(4): the Secretariat referral and disciplinary process must
retain the identity of the same member and the same alleged failure. -/

def section18TestSAPSFailureIdentityLink : Section18SAPSFailureIdentityLink :=
  { facts := {
      memberIsSAPS := True
      failureOfActObligation := True
      failureOfNationalInstruction := False
      failureReportedToSAPS := True
      secretariatInformedImmediately := True
      allegedFailureOfActObligation := True
      allegedFailureOfNationalInstruction := False
      secretariatDirectedOtherwise := False
      disciplinaryProceedingsInstituted := True }
    memberIdentity := 180
    referralMemberIdentity := 180
    disciplinaryMemberIdentity := 180
    failureIdentity := 1804
    reportedFailureIdentity := 1804
    disciplinaryFailureIdentity := 1804 }

example : Section18SAPSFailureIdentityLinkedCompliant
    section18TestSAPSFailureIdentityLink := by
  simp [Section18SAPSFailureIdentityLinkedCompliant,
    Section18SAPSNonComplianceCompliant, Section18SAPSFailureIsMisconduct,
    section18TestSAPSFailureIdentityLink]

def section18TestWrongReferralMember : Section18SAPSFailureIdentityLink :=
  { section18TestSAPSFailureIdentityLink with referralMemberIdentity := 181 }

example : ¬ Section18SAPSFailureIdentityLinkedCompliant
    section18TestWrongReferralMember := by
  simp [Section18SAPSFailureIdentityLinkedCompliant,
    Section18SAPSNonComplianceCompliant, Section18SAPSFailureIsMisconduct,
    section18TestWrongReferralMember, section18TestSAPSFailureIdentityLink]

def section18TestWrongDisciplinaryFailure : Section18SAPSFailureIdentityLink :=
  { section18TestSAPSFailureIdentityLink with disciplinaryFailureIdentity := 1814 }

example : ¬ Section18SAPSFailureIdentityLinkedCompliant
    section18TestWrongDisciplinaryFailure := by
  simp [Section18SAPSFailureIdentityLinkedCompliant,
    Section18SAPSNonComplianceCompliant, Section18SAPSFailureIsMisconduct,
    section18TestWrongDisciplinaryFailure, section18TestSAPSFailureIdentityLink]

example (link : Section18SAPSFailureIdentityLink)
    (h : Section18SAPSFailureIdentityLinkedCompliant link)
    (hFailure : Section18SAPSFailureIsMisconduct link.facts)
    (hReported : link.facts.failureReportedToSAPS) :
    link.memberIdentity = link.referralMemberIdentity ∧
      link.failureIdentity = link.reportedFailureIdentity :=
  section18_4_secretariat_referral_preserves_member_and_failure
    link h hFailure hReported

example (link : Section18SAPSFailureIdentityLink)
    (h : Section18SAPSFailureIdentityLinkedCompliant link)
    (hMember : link.facts.memberIsSAPS)
    (hAlleged : link.facts.allegedFailureOfActObligation ∨
      link.facts.allegedFailureOfNationalInstruction)
    (hMismatch : link.failureIdentity ≠ link.disciplinaryFailureIdentity) :
    False :=
  section18_4_rejects_wrong_disciplinary_failure
    link h hMember hAlleged hMismatch

example : Section18SubmissionOfficeMatches
    .nationalInstructions .nationalCommissionerOfSAPS := by
  simp [Section18SubmissionOfficeMatches]

example : ¬ Section18SubmissionOfficeMatches
    .nationalInstructions .nationalDirectorOfPublicProsecutions := by
  simp [Section18SubmissionOfficeMatches]

example (f : Section18ParliamentarySubmissionFacts)
    (h : Section18ParliamentarySubmissionCompliant f)
    (hIssued : f.instrumentIssued) :
    f.submittedToParliament :=
  section18_5_issued_instrument_must_be_submitted f h hIssued

example (f : Section18ParliamentarySubmissionFacts)
    (h : Section18ParliamentarySubmissionCompliant f)
    (hIssued : f.instrumentIssued)
    (hFirst : f.isFirstInstrument) :
    f.firstInstrumentSubmittedWithinSixMonthsOfCommencement :=
  section18_5_first_instrument_has_six_month_deadline f h hIssued hFirst

example (f : Section18ParliamentarySubmissionFacts)
    (hIssued : f.instrumentIssued)
    (hFirst : f.isFirstInstrument)
    (hLate : ¬ f.firstInstrumentSubmittedWithinSixMonthsOfCommencement) :
    ¬ Section18ParliamentarySubmissionCompliant f := by
  intro h
  exact hLate
    (section18_5_first_instrument_has_six_month_deadline f h hIssued hFirst)

example (f : Section18SecretariatSixMonthlyReportFacts)
    (h : Section18SecretariatSixMonthlyReportCompliant f) :
    f.reportingIntervalMonths = 6 :=
  section18_5c_secretariat_reports_every_six_months f h

example (f : Section18SecretariatSixMonthlyReportFacts)
    (h : Section18SecretariatSixMonthlyReportCompliant f) :
    f.numberOfReportedMattersIncluded ∧
      f.particularsOfReportedMattersIncluded ∧
      f.recommendationsIncluded :=
  section18_5c_secretariat_report_contains_required_matter f h

example (f : Section18NationalCommissionerSixMonthlyReportFacts)
    (h : Section18NationalCommissionerSixMonthlyReportCompliant f) :
    f.reportingIntervalMonths = 6 :=
  section18_5d_national_commissioner_reports_every_six_months f h

example (f : Section18NationalCommissionerSixMonthlyReportFacts)
    (h : Section18NationalCommissionerSixMonthlyReportCompliant f) :
    f.stepsTakenAsResultOfSecretariatRecommendationsIncluded :=
  section18_5d_report_includes_steps_taken_on_recommendations f h


/- Section 18A(1)–(4): Act-level clerk-directive lifecycle regressions. -/

example (f : Section18AClerkDirectiveFacts)
    (h : Section18AClerkDirectivesCompliant f) :
    f.directorGeneralIssued :=
  section18a_directives_require_director_general f h

example (f : Section18AClerkDirectiveFacts)
    (hNoGazette : ¬ f.publishedInGazette) :
    ¬ Section18AClerkDirectivesCompliant f := by
  intro h
  exact hNoGazette
    (section18a_directives_require_gazette_publication f h)

example (f : Section18AClerkDirectiveFacts)
    (h : Section18AClerkDirectivesCompliant f) :
    f.ministerSubmittedToParliament ∧ f.submittedBeforeTakingEffect :=
  section18a_directives_require_prior_parliamentary_submission f h

example (f : Section18AClerkDirectiveFacts)
    (hNoPriorSubmission : ¬ f.submittedBeforeTakingEffect) :
    ¬ Section18AClerkDirectivesCompliant f := by
  intro h
  exact hNoPriorSubmission
    (section18a_directives_require_prior_parliamentary_submission f h).2

example (f : Section18AClerkDirectiveFacts)
    (h : Section18AClerkDirectivesCompliant f)
    (hChanged : f.amendedOrWithdrawn) :
    f.amendedOrWithdrawnInLikeManner :=
  section18a_amendment_withdrawal_requires_like_manner f h hChanged

example (f : Section18AClerkDirectiveFacts)
    (hNoDiscipline : ¬ f.adequateDisciplinaryStepsSpecified) :
    ¬ Section18AClerkDirectivesCompliant f := by
  intro h
  exact hNoDiscipline (section18a_directives_require_disciplinary_steps f h)


/- Sections 2A(3) and 2B(3): report-specific protection identity regressions. -/

example (report : Section2AReportFacts) (protection : ReportingProtectionFacts)
    (hReportId : report.reportIdentity = some 101)
    (hProtectionId : protection.reportIdentity = 101)
    (hReporterId : report.reporterIdentity = some 7)
    (hProtectionReporterId : protection.reporterIdentity = 7)
    (hMade : protection.reportMade) :
    Section2AReportingProtectionLinked ⟨report, protection⟩ := by
  refine ⟨⟨101, hReportId, hProtectionId⟩, ?_, ?_⟩
  · exact ⟨7, hReporterId, hProtectionReporterId⟩
  · exact fun _ => hMade

example (report : Section2AReportFacts) (protection : ReportingProtectionFacts)
    (hReportId : report.reportIdentity = some 101)
    (hProtectionId : protection.reportIdentity = 102) :
    ¬ Section2AReportingProtectionLinked ⟨report, protection⟩ := by
  intro h
  rcases h.1 with ⟨identity, hReport, hProtection⟩
  have hReportIdentity : identity = 101 := by
    have hSome : (some 101 : Option Nat) = some identity :=
      hReportId.symm.trans hReport
    have hIdentity : 101 = identity := Option.some.inj hSome
    exact hIdentity.symm
  have hProtectionIdentity : 102 = identity :=
    hProtectionId.symm.trans hProtection
  have hImpossible : 102 = 101 :=
    hProtectionIdentity.trans hReportIdentity
  cases hImpossible

example (report : Section2AReportFacts) (protection : ReportingProtectionFacts)
    (hNoReporterId : report.reporterIdentity = none) :
    ¬ Section2AReportingProtectionLinked ⟨report, protection⟩ := by
  intro h
  rcases h.2.1 with ⟨identity, hReport, _⟩
  rw [hNoReporterId] at hReport
  cases hReport

example (link : Section2AReportingProtectionLink)
    (hLinked : Section2AReportingProtectionLinked link)
    (hCompleted : link.reportFacts.reportCompletedWithoutDelay) :
    link.protectionFacts.reportMade :=
  section2a_completed_report_is_protected_report link hLinked hCompleted

example (link : Section2AReportingProtectionLink)
    (hLinked : Section2AReportingProtectionLinked link)
    (hGoodFaith : GoodFaithReportingImmunity link.protectionFacts) :
    Section2AReportingProtectionImmunity link :=
  ⟨hLinked, hGoodFaith⟩

example (report : Section2BReportFacts) (protection : ReportingProtectionFacts)
    (hReportId : report.reportIdentity = some 201)
    (hProtectionId : protection.reportIdentity = 201)
    (hReporterId : report.reporterIdentity = some 9)
    (hProtectionReporterId : protection.reporterIdentity = 9)
    (hMade : protection.reportMade) :
    Section2BReportingProtectionLinked ⟨report, protection⟩ := by
  refine ⟨⟨201, hReportId, hProtectionId⟩, ?_, ?_⟩
  · exact ⟨9, hReporterId, hProtectionReporterId⟩
  · exact fun _ => hMade

example (report : Section2BReportFacts) (protection : ReportingProtectionFacts)
    (hReportId : report.reportIdentity = some 201)
    (hProtectionId : protection.reportIdentity = 202) :
    ¬ Section2BReportingProtectionLinked ⟨report, protection⟩ := by
  intro h
  rcases h.1 with ⟨identity, hReport, hProtection⟩
  have hReportIdentity : identity = 201 := by
    have hSome : (some 201 : Option Nat) = some identity :=
      hReportId.symm.trans hReport
    have hIdentity : 201 = identity := Option.some.inj hSome
    exact hIdentity.symm
  have hProtectionIdentity : 202 = identity :=
    hProtectionId.symm.trans hProtection
  have hImpossible : 202 = 201 :=
    hProtectionIdentity.trans hReportIdentity
  cases hImpossible

example (report : Section2BReportFacts) (protection : ReportingProtectionFacts)
    (hNoReporterId : report.reporterIdentity = none) :
    ¬ Section2BReportingProtectionLinked ⟨report, protection⟩ := by
  intro h
  rcases h.2.1 with ⟨identity, hReport, _⟩
  rw [hNoReporterId] at hReport
  cases hReport

example (link : Section2BReportingProtectionLink)
    (hLinked : Section2BReportingProtectionLinked link)
    (hTimely : link.reportFacts.reportMadeAsSoonAsPossible) :
    link.protectionFacts.reportMade :=
  section2b_timely_report_is_protected_report link hLinked hTimely

example (link : Section2BReportingProtectionLink)
    (hLinked : Section2BReportingProtectionLinked link)
    (hGoodFaith : GoodFaithReportingImmunity link.protectionFacts) :
    Section2BReportingProtectionImmunity link :=
  ⟨hLinked, hGoodFaith⟩



/-! ## Regulation 1 — remaining defined-term and boundary regressions -/

example : RegulationICMS = .integratedCaseManagementSystem := rfl
example : RegulationTheAct = .domesticViolenceAct116Of1998 := rfl
example : regulationOfficialLanguages.length = 11 := by decide

example : ElectronicServiceChannel.otherElectronicMedium ≠
    ElectronicServiceChannel.email := by decide

example : IsOlderPersonUnderRegulations .male 65 := by simp [IsOlderPersonUnderRegulations]
example : ¬ IsOlderPersonUnderRegulations .male 64 := by simp [IsOlderPersonUnderRegulations]
example : IsOlderPersonUnderRegulations .female 60 := by simp [IsOlderPersonUnderRegulations]
example : ¬ IsOlderPersonUnderRegulations .female 59 := by simp [IsOlderPersonUnderRegulations]

example : IsMaterialInterestUnderRegulation1
    { dimension := .medical, interestInWellbeing := True } := by
  simp [IsMaterialInterestUnderRegulation1]

example : IsMaterialInterestUnderRegulation1
    { dimension := .other, interestInWellbeing := True } := by
  simp [IsMaterialInterestUnderRegulation1]

example : ¬ IsMaterialInterestUnderRegulation1
    { dimension := .financial, interestInWellbeing := False } := by
  simp [IsMaterialInterestUnderRegulation1]

def regulation1TestOnlinePortal : RegulationOnlinePortalFacts :=
  { webBasedPlatform := True
    speciallyDesignedForDVAAccess := True
    complainantOrAnyPersonCanEnter := True
    applicationForProtectionOrderAccessible := True
    relatedInformationAccessible := True
    relatedDocumentsAccessible := True }

example : RegulationOnlinePortalCompliant regulation1TestOnlinePortal := by
  simp [RegulationOnlinePortalCompliant, regulation1TestOnlinePortal]

example : ¬ RegulationOnlinePortalCompliant
    { regulation1TestOnlinePortal with
      speciallyDesignedForDVAAccess := False } := by
  simp [RegulationOnlinePortalCompliant, regulation1TestOnlinePortal]

example : ¬ RegulationOnlinePortalCompliant
    { regulation1TestOnlinePortal with
      relatedDocumentsAccessible := False } := by
  simp [RegulationOnlinePortalCompliant, regulation1TestOnlinePortal]

def regulation1TestSocialMedia : RegulationSocialMediaFacts :=
  { internetBased := True
    onlineTechnologyToolOrForm := True
    usersCreateOnlineCommunities := True
    supportsSharingInformationIdeasMessagesOrOtherContent := True }

example : RegulationSocialMediaCompliant regulation1TestSocialMedia := by
  simp [RegulationSocialMediaCompliant, regulation1TestSocialMedia]

example : ¬ RegulationSocialMediaCompliant
    { regulation1TestSocialMedia with
      internetBased := False } := by
  simp [RegulationSocialMediaCompliant, regulation1TestSocialMedia]

example : ¬ RegulationSocialMediaCompliant
    { regulation1TestSocialMedia with
      usersCreateOnlineCommunities := False } := by
  simp [RegulationSocialMediaCompliant, regulation1TestSocialMedia]


/-! ## Regulation 7 — R.5966 Form 6A version and identity regressions -/

def regulation7TestBaseApplication : Regulation7Application :=
  { formCorrespondsSubstantiallyWithForm6 := True
    channel := .byHand
    affidavitStatesUnderlyingFacts := True
    affidavitStatesNatureOfOrder := True
    affidavitStatesPoliceStationForLikelyBreachReport := True
    affidavitStatesPreferredOrAttendableCourt := True
    madeByRepresentative := False
    representativeStatesMaterialInterestGrounds := False
    representativeStatesOccupationAndCapacity := False
    statutoryConsentExceptionApplies := False
    proofOfWrittenConsentIncluded := False
    consentFormCorrespondsSubstantiallyWithForm7 := False
    supportingAffidavitSubmitted := True }

def regulation7TestForm6AHandling : Form6InformationHandling :=
  { personalParticularsRecordedOnForm6A := True
    form6AKeptForOfficeUse := True
    form6AServedOnRespondent := False }

def regulation7TestCurrentForm6AApplication :
    Regulation7VersionedApplicationFacts :=
  { applicationDate := ⟨2025,3,7⟩
    applicationIdentity := 7001
    form6AApplicationIdentity := 7001
    application := regulation7TestBaseApplication
    personalInformationBelongsToComplainantOrApplicant := True
    form6ACorrespondsSubstantiallyWithPrescribedForm := True
    form6AHandling := regulation7TestForm6AHandling }

example : Regulation7VersionedApplicationCompliant
    regulation7TestCurrentForm6AApplication := by
  simp [Regulation7VersionedApplicationCompliant,
    Regulation7Compliant, RegulationDateOnOrAfter, RegulationDateBefore,
    Form6HandlingCompliant, regulation7TestCurrentForm6AApplication,
    regulation7TestBaseApplication, regulation7TestForm6AHandling]

/-- R.5966's new Form 6A obligation is not backdated to 6 March 2025. -/
example : Regulation7VersionedApplicationCompliant
    { regulation7TestCurrentForm6AApplication with
      applicationDate := ⟨2025,3,6⟩
      form6AApplicationIdentity := 7999
      personalInformationBelongsToComplainantOrApplicant := False
      form6ACorrespondsSubstantiallyWithPrescribedForm := False
      form6AHandling := {
        personalParticularsRecordedOnForm6A := False
        form6AKeptForOfficeUse := False
        form6AServedOnRespondent := True } } := by
  simp [Regulation7VersionedApplicationCompliant,
    Regulation7Compliant, RegulationDateOnOrAfter, RegulationDateBefore,
    Form6HandlingCompliant, regulation7TestCurrentForm6AApplication,
    regulation7TestBaseApplication, regulation7TestForm6AHandling]

example : ¬ Regulation7VersionedApplicationCompliant
    { regulation7TestCurrentForm6AApplication with
      form6AApplicationIdentity := 7002 } := by
  simp [Regulation7VersionedApplicationCompliant,
    Regulation7Compliant, RegulationDateOnOrAfter, RegulationDateBefore,
    Form6HandlingCompliant, regulation7TestCurrentForm6AApplication,
    regulation7TestBaseApplication, regulation7TestForm6AHandling]

example : ¬ Regulation7VersionedApplicationCompliant
    { regulation7TestCurrentForm6AApplication with
      form6AHandling := {
        regulation7TestForm6AHandling with
        form6AServedOnRespondent := True } } := by
  simp [Regulation7VersionedApplicationCompliant,
    Regulation7Compliant, RegulationDateOnOrAfter, RegulationDateBefore,
    Form6HandlingCompliant, regulation7TestCurrentForm6AApplication,
    regulation7TestBaseApplication, regulation7TestForm6AHandling]

example : ¬ Regulation7VersionedApplicationCompliant
    { regulation7TestCurrentForm6AApplication with
      form6ACorrespondsSubstantiallyWithPrescribedForm := False } := by
  simp [Regulation7VersionedApplicationCompliant,
    Regulation7Compliant, RegulationDateOnOrAfter, RegulationDateBefore,
    Form6HandlingCompliant, regulation7TestCurrentForm6AApplication,
    regulation7TestBaseApplication, regulation7TestForm6AHandling]


/-! ## Regulation 1 — R.7372 versioned signature definition regressions -/

def regulation1TestCurrentOrdinarySignature :
    Regulation1VersionedSignatureFacts :=
  { signatureDate := ⟨2026,4,17⟩
    signature := {
      kind := .initialOrNameIntendedAsSignature
      affixedOrAppended := True
      intendedAsSignature := true
      advancedSignatureMeetsECTADefinition := False } }

example : Regulation1VersionedSignatureCompliant
    regulation1TestCurrentOrdinarySignature := by
  simp [Regulation1VersionedSignatureCompliant,
    QualifiesAsSignUnderRegulation1, RegulationDateOnOrAfter,
    RegulationDateBefore, regulation1TestCurrentOrdinarySignature]

example : ¬ Regulation1VersionedSignatureCompliant
    { regulation1TestCurrentOrdinarySignature with
      signature := {
        regulation1TestCurrentOrdinarySignature.signature with
        intendedAsSignature := false } } := by
  simp [Regulation1VersionedSignatureCompliant,
    QualifiesAsSignUnderRegulation1, RegulationDateOnOrAfter,
    RegulationDateBefore, regulation1TestCurrentOrdinarySignature]

/-- The R.7372 definition is not backdated to 16 April 2026. -/
example : Regulation1VersionedSignatureCompliant
    { regulation1TestCurrentOrdinarySignature with
      signatureDate := ⟨2026,4,16⟩
      signature := {
        regulation1TestCurrentOrdinarySignature.signature with
        affixedOrAppended := False
        intendedAsSignature := false } } := by
  simp [Regulation1VersionedSignatureCompliant,
    QualifiesAsSignUnderRegulation1, RegulationDateOnOrAfter,
    RegulationDateBefore, regulation1TestCurrentOrdinarySignature]

example : Regulation1VersionedSignatureCompliant
    { regulation1TestCurrentOrdinarySignature with
      signature := {
        kind := .advancedElectronicSignatureUnderECTA
        affixedOrAppended := True
        intendedAsSignature := false
        advancedSignatureMeetsECTADefinition := True } } := by
  simp [Regulation1VersionedSignatureCompliant,
    QualifiesAsSignUnderRegulation1, RegulationDateOnOrAfter,
    RegulationDateBefore, regulation1TestCurrentOrdinarySignature]

example : ¬ Regulation1VersionedSignatureCompliant
    { regulation1TestCurrentOrdinarySignature with
      signature := {
        kind := .advancedElectronicSignatureUnderECTA
        affixedOrAppended := True
        intendedAsSignature := false
        advancedSignatureMeetsECTADefinition := False } } := by
  simp [Regulation1VersionedSignatureCompliant,
    QualifiesAsSignUnderRegulation1, RegulationDateOnOrAfter,
    RegulationDateBefore, regulation1TestCurrentOrdinarySignature]


/-! Regulation 1(1) Act-defined-term default and context override. -/

example : Regulation1ActDefinedTermUseCompliant
    { actMeaningAssigned := True
      contextOtherwiseIndicates := False
      actMeaningApplied := True } := by
  simp [Regulation1ActDefinedTermUseCompliant]

example : ¬ Regulation1ActDefinedTermUseCompliant
    { actMeaningAssigned := True
      contextOtherwiseIndicates := False
      actMeaningApplied := False } := by
  simp [Regulation1ActDefinedTermUseCompliant]

example : Regulation1ActDefinedTermUseCompliant
    { actMeaningAssigned := True
      contextOtherwiseIndicates := True
      actMeaningApplied := False } := by
  simp [Regulation1ActDefinedTermUseCompliant]

example : Regulation1ActDefinedTermUseCompliant
    { actMeaningAssigned := False
      contextOtherwiseIndicates := False
      actMeaningApplied := False } := by
  simp [Regulation1ActDefinedTermUseCompliant]

end DomesticViolenceAct


namespace DomesticViolenceAct

/-- Regulation 9 repository capture and Regulation 10 monitoring must use
one case/unique reference for both the application and the notice. -/
def regulation9To10ValidRepositoryJoin : Regulation9To10RepositoryJoin :=
  { applicationCapture := {
      documentKind := .safetyMonitoringApplication
      caseOrUniqueReference := "DVA-2026-001"
      relatedSafetyMonitoringNoticeIdentity := some 300
      scannedOrConvertedToRepositoryCompatibleFormat := True
      uploadedUnderCaseOrUniqueReference := True
      partyNamesCaptured := True
      partyIdentityNumbersCaptured := True
      partyDatesOfBirthCaptured := True
      legalPractitionerParticularsCaptured := True
      returnDateCapturedWhenApplicable := True
      uploadedAsSoonAsPossibleAfterSubmissionOrFiling := True
    }
    noticeCapture := {
      documentKind := .safetyMonitoringNotice
      caseOrUniqueReference := "DVA-2026-001"
      relatedSafetyMonitoringNoticeIdentity := some 300
      scannedOrConvertedToRepositoryCompatibleFormat := True
      uploadedUnderCaseOrUniqueReference := True
      partyNamesCaptured := True
      partyIdentityNumbersCaptured := True
      partyDatesOfBirthCaptured := True
      legalPractitionerParticularsCaptured := True
      returnDateCapturedWhenApplicable := True
      uploadedAsSoonAsPossibleAfterSubmissionOrFiling := True
    }
    respondentReturnCapture := {
      documentKind := .safetyMonitoringReturnOnRespondent
      caseOrUniqueReference := "DVA-2026-001"
      relatedSafetyMonitoringNoticeIdentity := some 300
      scannedOrConvertedToRepositoryCompatibleFormat := True
      uploadedUnderCaseOrUniqueReference := True
      partyNamesCaptured := True
      partyIdentityNumbersCaptured := True
      partyDatesOfBirthCaptured := True
      legalPractitionerParticularsCaptured := True
      returnDateCapturedWhenApplicable := True
      uploadedAsSoonAsPossibleAfterSubmissionOrFiling := True
    }
    stationCommanderReturnCapture := {
      documentKind := .safetyMonitoringReturnOnStationCommander
      caseOrUniqueReference := "DVA-2026-001"
      relatedSafetyMonitoringNoticeIdentity := some 300
      scannedOrConvertedToRepositoryCompatibleFormat := True
      uploadedUnderCaseOrUniqueReference := True
      partyNamesCaptured := True
      partyIdentityNumbersCaptured := True
      partyDatesOfBirthCaptured := True
      legalPractitionerParticularsCaptured := True
      returnDateCapturedWhenApplicable := True
      uploadedAsSoonAsPossibleAfterSubmissionOrFiling := True
    }
    respondentReturnOutcome := .service
    form11Capture := {
      caseOrUniqueReference := "DVA-2026-001"
      noticeIdentity := 300
      complainantIdentity := 200
      reportingMemberIdentity := 100
      reportCorrespondsSubstantiallyWithForm11 := True
      reportFiledWithin48HoursAfterNoticePeriodExpires := True
      singleForm11UsedForEveryComplainantContact := True
      singleForm11RecordsOutcomeOfSafetyMonitoring := True
      clerkCapturesReportOnICMS := True
    }
    workflow := regulation10SuccessfulService }
example : Regulation9To10RepositoryJoinCompliant
    regulation9To10ValidRepositoryJoin := by
  simp [Regulation9To10RepositoryJoinCompliant, Regulation9Compliant,
    Regulation9To10CaseReferenceLinked, Regulation9To10NoticeIdentityLinked,
    Regulation9To10ReturnOutcomeMatchesWorkflow,
    Regulation10Form11RepositoryCaptureLinked,
    Regulation10Compliant, Regulation10OperationalCompliant,
    Regulation10ReportCompliant, Regulation10Form10OrderCompliant, Regulation10IdentityLinked,
    regulation9To10ValidRepositoryJoin, regulation10SuccessfulService, regulation10ValidForm10Order, regulation10UnservedForm10Order, regulation10ValidForm10Order, RegulationDateOnOrAfter, RegulationDateBefore]

def regulation9To10WrongNoticeCase : Regulation9To10RepositoryJoin :=
  { regulation9To10ValidRepositoryJoin with
      noticeCapture := {
        regulation9To10ValidRepositoryJoin.noticeCapture with
        caseOrUniqueReference := "DVA-2026-002"
      } }

example : ¬ Regulation9To10RepositoryJoinCompliant
    regulation9To10WrongNoticeCase := by
  simp [Regulation9To10RepositoryJoinCompliant, Regulation9Compliant,
    Regulation9To10CaseReferenceLinked, Regulation9To10NoticeIdentityLinked,
    Regulation9To10ReturnOutcomeMatchesWorkflow,
    Regulation10Form11RepositoryCaptureLinked,
    Regulation10Compliant, Regulation10OperationalCompliant,
    Regulation10ReportCompliant, Regulation10Form10OrderCompliant, Regulation10IdentityLinked,
    regulation9To10WrongNoticeCase, regulation9To10ValidRepositoryJoin,
    regulation10SuccessfulService, regulation10ValidForm10Order, regulation10UnservedForm10Order, regulation10ValidForm10Order, RegulationDateOnOrAfter, RegulationDateBefore]

def regulation9To10WrongApplicationCase : Regulation9To10RepositoryJoin :=
  { regulation9To10ValidRepositoryJoin with
      applicationCapture := {
        regulation9To10ValidRepositoryJoin.applicationCapture with
        caseOrUniqueReference := "DVA-2026-003"
      } }

example : ¬ Regulation9To10RepositoryJoinCompliant
    regulation9To10WrongApplicationCase := by
  simp [Regulation9To10RepositoryJoinCompliant, Regulation9Compliant,
    Regulation9To10CaseReferenceLinked, Regulation9To10NoticeIdentityLinked,
    Regulation9To10ReturnOutcomeMatchesWorkflow,
    Regulation10Form11RepositoryCaptureLinked,
    Regulation10Compliant, Regulation10OperationalCompliant,
    Regulation10ReportCompliant, Regulation10Form10OrderCompliant, Regulation10IdentityLinked,
    regulation9To10WrongApplicationCase, regulation9To10ValidRepositoryJoin,
    regulation10SuccessfulService, regulation10ValidForm10Order, regulation10UnservedForm10Order, regulation10ValidForm10Order, RegulationDateOnOrAfter, RegulationDateBefore]

example (j : Regulation9To10RepositoryJoin)
    (h : Regulation9To10RepositoryJoinCompliant j) :
    j.applicationCapture.caseOrUniqueReference =
      j.workflow.identityLink.caseOrUniqueReference :=
  regulation9_to_regulation10_same_case_reference j h


/-- A successful service return is a distinct Reg 9 repository record and
must be attached to the same notice and matter as the application. -/
def regulation9To10WrongRespondentReturnCase : Regulation9To10RepositoryJoin :=
  { regulation9To10ValidRepositoryJoin with
      respondentReturnCapture := {
        regulation9To10ValidRepositoryJoin.respondentReturnCapture with
        caseOrUniqueReference := "DVA-2026-006"
      } }

example : ¬ Regulation9To10RepositoryJoinCompliant
    regulation9To10WrongRespondentReturnCase := by
  simp [Regulation9To10RepositoryJoinCompliant, Regulation9Compliant,
    Regulation9To10CaseReferenceLinked, Regulation9To10NoticeIdentityLinked,
    Regulation9To10ReturnOutcomeMatchesWorkflow,
    Regulation10Form11RepositoryCaptureLinked,
    regulation9To10WrongRespondentReturnCase, regulation9To10ValidRepositoryJoin,
    regulation10SuccessfulService, regulation10ValidForm10Order,
    RegulationDateOnOrAfter, RegulationDateBefore]

/-- The station-commander service return must be linked to the same matter. -/
def regulation9To10WrongStationReturnCase : Regulation9To10RepositoryJoin :=
  { regulation9To10ValidRepositoryJoin with
      stationCommanderReturnCapture := {
        regulation9To10ValidRepositoryJoin.stationCommanderReturnCapture with
        caseOrUniqueReference := "DVA-2026-007"
      } }

example : ¬ Regulation9To10RepositoryJoinCompliant
    regulation9To10WrongStationReturnCase := by
  simp [Regulation9To10RepositoryJoinCompliant, Regulation9Compliant,
    Regulation9To10CaseReferenceLinked, Regulation9To10NoticeIdentityLinked,
    Regulation9To10ReturnOutcomeMatchesWorkflow,
    Regulation10Form11RepositoryCaptureLinked,
    regulation9To10WrongStationReturnCase, regulation9To10ValidRepositoryJoin,
    regulation10SuccessfulService, regulation10ValidForm10Order,
    RegulationDateOnOrAfter, RegulationDateBefore]

/-- The return must identify the same safety-monitoring notice, not merely
share its case number. -/
def regulation9To10WrongRespondentReturnNotice : Regulation9To10RepositoryJoin :=
  { regulation9To10ValidRepositoryJoin with
      respondentReturnCapture := {
        regulation9To10ValidRepositoryJoin.respondentReturnCapture with
        relatedSafetyMonitoringNoticeIdentity := some 301
      } }

example : ¬ Regulation9To10RepositoryJoinCompliant
    regulation9To10WrongRespondentReturnNotice := by
  simp [Regulation9To10RepositoryJoinCompliant, Regulation9Compliant,
    Regulation9To10CaseReferenceLinked, Regulation9To10NoticeIdentityLinked,
    Regulation9To10ReturnOutcomeMatchesWorkflow,
    Regulation10Form11RepositoryCaptureLinked,
    regulation9To10WrongRespondentReturnNotice, regulation9To10ValidRepositoryJoin,
    regulation10SuccessfulService, regulation10ValidForm10Order,
    RegulationDateOnOrAfter, RegulationDateBefore]

/-- A successful service workflow cannot be paired with a non-service return. -/
def regulation9To10WrongReturnOutcome : Regulation9To10RepositoryJoin :=
  { regulation9To10ValidRepositoryJoin with respondentReturnOutcome := .nonService }

example : ¬ Regulation9To10RepositoryJoinCompliant
    regulation9To10WrongReturnOutcome := by
  simp [Regulation9To10RepositoryJoinCompliant, Regulation9Compliant,
    Regulation9To10CaseReferenceLinked, Regulation9To10NoticeIdentityLinked,
    Regulation9To10ReturnOutcomeMatchesWorkflow,
    Regulation10Form11RepositoryCaptureLinked,
    regulation9To10WrongReturnOutcome, regulation9To10ValidRepositoryJoin,
    regulation10SuccessfulService, regulation10ValidForm10Order,
    RegulationDateOnOrAfter, RegulationDateBefore]


/-- Form 11 capture must use the same case/unique reference as the four
Regulation 9 repository documents and the Regulation 10 workflow. -/
def regulation9To10WrongForm11Case : Regulation9To10RepositoryJoin :=
  { regulation9To10ValidRepositoryJoin with
      form11Capture := {
        regulation9To10ValidRepositoryJoin.form11Capture with
        caseOrUniqueReference := "DVA-2026-008"
      } }

example : ¬ Regulation9To10RepositoryJoinCompliant
    regulation9To10WrongForm11Case := by
  simp [Regulation9To10RepositoryJoinCompliant, Regulation9Compliant,
    Regulation9To10CaseReferenceLinked, Regulation9To10NoticeIdentityLinked,
    Regulation9To10ReturnOutcomeMatchesWorkflow,
    Regulation10Form11RepositoryCaptureLinked,
    regulation9To10WrongForm11Case, regulation9To10ValidRepositoryJoin,
    regulation10SuccessfulService, regulation10ValidForm10Order,
    RegulationDateOnOrAfter, RegulationDateBefore]

/-- Form 11 must identify the same safety-monitoring notice. -/
def regulation9To10WrongForm11Notice : Regulation9To10RepositoryJoin :=
  { regulation9To10ValidRepositoryJoin with
      form11Capture := {
        regulation9To10ValidRepositoryJoin.form11Capture with
        noticeIdentity := 301
      } }

example : ¬ Regulation9To10RepositoryJoinCompliant
    regulation9To10WrongForm11Notice := by
  simp [Regulation9To10RepositoryJoinCompliant, Regulation9Compliant,
    Regulation9To10CaseReferenceLinked, Regulation9To10NoticeIdentityLinked,
    Regulation9To10ReturnOutcomeMatchesWorkflow,
    Regulation10Form11RepositoryCaptureLinked,
    regulation9To10WrongForm11Notice, regulation9To10ValidRepositoryJoin,
    regulation10SuccessfulService, regulation10ValidForm10Order,
    RegulationDateOnOrAfter, RegulationDateBefore]

/-- A report that is not captured on ICMS does not close the Form 11 record. -/
def regulation9To10Form11NotCapturedOnICMS : Regulation9To10RepositoryJoin :=
  { regulation9To10ValidRepositoryJoin with
      form11Capture := {
        regulation9To10ValidRepositoryJoin.form11Capture with
        clerkCapturesReportOnICMS := False
      } }

example : ¬ Regulation9To10RepositoryJoinCompliant
    regulation9To10Form11NotCapturedOnICMS := by
  simp [Regulation9To10RepositoryJoinCompliant, Regulation9Compliant,
    Regulation9To10CaseReferenceLinked, Regulation9To10NoticeIdentityLinked,
    Regulation9To10ReturnOutcomeMatchesWorkflow,
    Regulation10Form11RepositoryCaptureLinked,
    regulation9To10Form11NotCapturedOnICMS, regulation9To10ValidRepositoryJoin,
    regulation10SuccessfulService, regulation10ValidForm10Order,
    RegulationDateOnOrAfter, RegulationDateBefore]

/-- The non-service branch is separately valid and records the non-service
return outcome against the same case and notice identities. -/
def regulation9To10ValidNonServiceJoin : Regulation9To10RepositoryJoin :=
  { regulation9To10ValidRepositoryJoin with
      applicationCapture := {
        regulation9To10ValidRepositoryJoin.applicationCapture with
        caseOrUniqueReference := "DVA-2026-005"
      }
      noticeCapture := {
        regulation9To10ValidRepositoryJoin.noticeCapture with
        caseOrUniqueReference := "DVA-2026-005"
      }
      respondentReturnCapture := {
        regulation9To10ValidRepositoryJoin.respondentReturnCapture with
        caseOrUniqueReference := "DVA-2026-005"
      }
      stationCommanderReturnCapture := {
        regulation9To10ValidRepositoryJoin.stationCommanderReturnCapture with
        caseOrUniqueReference := "DVA-2026-005"
      }
      respondentReturnOutcome := .nonService
      form11Capture := {
        regulation9To10ValidRepositoryJoin.form11Capture with
        caseOrUniqueReference := "DVA-2026-005"
      }
      workflow := {
        regulation10UnservedDespiteAssistance with
        identityLink := {
          regulation10UnservedDespiteAssistance.identityLink with
          caseOrUniqueReference := "DVA-2026-005"
        }
      } }

example : Regulation9To10RepositoryJoinCompliant
    regulation9To10ValidNonServiceJoin := by
  simp [Regulation9To10RepositoryJoinCompliant, Regulation9Compliant,
    Regulation9To10CaseReferenceLinked, Regulation9To10NoticeIdentityLinked,
    Regulation9To10ReturnOutcomeMatchesWorkflow,
    Regulation10Form11RepositoryCaptureLinked,
    Regulation10Compliant, Regulation10OperationalCompliant,
    Regulation10ReportCompliant, Regulation10Form10OrderCompliant,
    Regulation10IdentityLinked, regulation9To10ValidNonServiceJoin,
    regulation9To10ValidRepositoryJoin, regulation10UnservedDespiteAssistance,
    regulation10UnservedForm10Order, regulation10ValidForm10Order, RegulationDateOnOrAfter,
    RegulationDateBefore]

end DomesticViolenceAct


namespace DomesticViolenceAct

/-- The repository reference must not be an empty placeholder. -/
def regulation9To10EmptyCaseReference : Regulation9To10RepositoryJoin :=
  { regulation9To10ValidRepositoryJoin with
      applicationCapture := {
        regulation9To10ValidRepositoryJoin.applicationCapture with
        caseOrUniqueReference := ""
      } }

example : ¬ Regulation9To10RepositoryJoinCompliant
    regulation9To10EmptyCaseReference := by
  simp [Regulation9To10RepositoryJoinCompliant, Regulation9Compliant,
    Regulation9To10CaseReferenceLinked, Regulation9To10NoticeIdentityLinked,
    Regulation9To10ReturnOutcomeMatchesWorkflow,
    Regulation10Form11RepositoryCaptureLinked,
    regulation9To10EmptyCaseReference, regulation9To10ValidRepositoryJoin,
    regulation10SuccessfulService, regulation10ValidForm10Order, regulation10UnservedForm10Order, regulation10ValidForm10Order, RegulationDateOnOrAfter, RegulationDateBefore]

/-- The repository case reference must also match the notice workflow itself,
not merely agree between the application and notice capture records. -/
def regulation9To10WrongWorkflowCase : Regulation9To10RepositoryJoin :=
  { regulation9To10ValidRepositoryJoin with
      workflow := {
        regulation9To10ValidRepositoryJoin.workflow with
        identityLink := {
          regulation9To10ValidRepositoryJoin.workflow.identityLink with
          caseOrUniqueReference := "DVA-2026-004"
        }
      } }

example : ¬ Regulation9To10RepositoryJoinCompliant
    regulation9To10WrongWorkflowCase := by
  simp [Regulation9To10RepositoryJoinCompliant, Regulation9Compliant,
    Regulation9To10CaseReferenceLinked, Regulation9To10NoticeIdentityLinked,
    Regulation9To10ReturnOutcomeMatchesWorkflow,
    Regulation10Form11RepositoryCaptureLinked,
    regulation9To10WrongWorkflowCase, regulation9To10ValidRepositoryJoin,
    regulation10SuccessfulService, regulation10ValidForm10Order, regulation10UnservedForm10Order, regulation10ValidForm10Order, RegulationDateOnOrAfter, RegulationDateBefore]


/-! ## Regulation 12 and 13 integrated Regulation 32 service regressions -/

/-- Regulation 12: Form 13, application and supporting affidavit served on
the respondent under Regulation 32, with one case/event/recipient identity. -/
def regulation12To32ValidInPersonJoin : Regulation12To32ServiceJoin :=
  { showCauseNotice := {
      noticeCorrespondsSubstantiallyWithForm13 := True
      returnDateSpecifiedInNotice := True
      applicationAndSupportingAffidavitsAreCertifiedCopies := True
      noticeApplicationAndSupportingAffidavitsServed := True
      serviceCompliesWithRegulation32 := True
      interimProtectionOrderWasNotIssued := True
      complainantNotifiedNoInterimOrder := True
      complainantNotifiedNoticeToShowCauseIssued := True
      complainantNotifiedHearingDate := True
      complainantNoticeChannel := .written
    }
    serviceMode := .inPerson
    authority := regulation11To32ValidInPersonJoin.authority
    serviceReturn := regulation11To32ValidInPersonJoin.serviceReturn
    electronicProof := regulation11To32ValidInPersonJoin.electronicProof
    nonServiceAndAlternative := regulation11To32ValidInPersonJoin.nonServiceAndAlternative
    amendedDocument := regulation11To32ValidInPersonJoin.amendedDocument
    identityLink := {
      serviceEventIdentity := 710
      noticeServiceEventIdentity := 710
      applicationServiceEventIdentity := 710
      supportingAffidavitServiceEventIdentity := 710
      serviceReturnEventIdentity := 710
      electronicProofServiceEventIdentity := none
      caseReferenceInNotice := "DVA-2026-012"
      caseReferenceInApplication := "DVA-2026-012"
      caseReferenceInSupportingAffidavit := "DVA-2026-012"
      caseReferenceInReturn := "DVA-2026-012"
      intendedRespondentIdentityInNotice := 51
      intendedRespondentIdentityInApplication := 51
      intendedRespondentIdentityInSupportingAffidavit := 51
      intendedRespondentIdentityInReturn := 51
      actualPersonServedIdentity := 51
      complainantIdentityInNotice := 201
      complainantIdentityInNotification := 201
      returnDateInNotice := 20261230
      returnDateInComplainantNotification := 20261230
    }
  }

example : Regulation12To32ServiceJoinCompliant regulation12To32ValidInPersonJoin := by
  simp [Regulation12To32ServiceJoinCompliant, Regulation12Compliant,
    Regulation32Compliant, Regulation32AuthorityCompliant, IsRegulation32HandServiceActor,
    Regulation32ReturnCompliant, Regulation32ElectronicCompliant,
    Regulation32NonServiceCompliant, Regulation32AmendedDocumentCompliant,
    Regulation12To32IdentityLinked, regulation12To32ValidInPersonJoin,
    regulation11To32ValidInPersonJoin]

def regulation12To32WrongAffidavitRespondent : Regulation12To32ServiceJoin :=
  { regulation12To32ValidInPersonJoin with
      identityLink := {
        regulation12To32ValidInPersonJoin.identityLink with
        intendedRespondentIdentityInSupportingAffidavit := 99
      } }

example : ¬ Regulation12To32ServiceJoinCompliant
    regulation12To32WrongAffidavitRespondent := by
  simp [Regulation12To32ServiceJoinCompliant, Regulation12Compliant,
    Regulation32Compliant, Regulation32AuthorityCompliant, IsRegulation32HandServiceActor,
    Regulation32ReturnCompliant, Regulation32ElectronicCompliant,
    Regulation32NonServiceCompliant, Regulation32AmendedDocumentCompliant,
    Regulation12To32IdentityLinked, regulation12To32WrongAffidavitRespondent,
    regulation12To32ValidInPersonJoin, regulation11To32ValidInPersonJoin]

def regulation12To32WrongNotifiedReturnDate : Regulation12To32ServiceJoin :=
  { regulation12To32ValidInPersonJoin with
      identityLink := {
        regulation12To32ValidInPersonJoin.identityLink with
        returnDateInComplainantNotification := 20261231
      } }

example : ¬ Regulation12To32ServiceJoinCompliant
    regulation12To32WrongNotifiedReturnDate := by
  simp [Regulation12To32ServiceJoinCompliant, Regulation12Compliant,
    Regulation32Compliant, Regulation32AuthorityCompliant, IsRegulation32HandServiceActor,
    Regulation32ReturnCompliant, Regulation32ElectronicCompliant,
    Regulation32NonServiceCompliant, Regulation32AmendedDocumentCompliant,
    Regulation12To32IdentityLinked, regulation12To32WrongNotifiedReturnDate,
    regulation12To32ValidInPersonJoin, regulation11To32ValidInPersonJoin]

/-- Regulation 13: the certified interim order and original warrant are
served on the complainant, not the respondent, under Regulation 32. -/
def regulation13To32ValidInPersonJoin : Regulation13To32ServiceJoin :=
  { complainantService := {
      certifiedInterimOrderCopyServed := True
      originalWarrantServed := True
      serviceCompliesWithRegulation32 := True
    }
    serviceMode := .inPerson
    authority := regulation11To32ValidInPersonJoin.authority
    serviceReturn := regulation11To32ValidInPersonJoin.serviceReturn
    electronicProof := regulation11To32ValidInPersonJoin.electronicProof
    nonServiceAndAlternative := regulation11To32ValidInPersonJoin.nonServiceAndAlternative
    amendedDocument := regulation11To32ValidInPersonJoin.amendedDocument
    identityLink := {
      serviceEventIdentity := 720
      interimOrderServiceEventIdentity := 720
      warrantServiceEventIdentity := 720
      serviceReturnEventIdentity := 720
      electronicProofServiceEventIdentity := none
      caseReferenceInInterimOrder := "DVA-2026-013"
      caseReferenceInWarrant := "DVA-2026-013"
      caseReferenceInReturn := "DVA-2026-013"
      interimOrderIdentity := 61
      warrantRelatedOrderIdentity := 61
      complainantIdentityInInterimOrder := 202
      complainantIdentityInWarrant := 202
      intendedComplainantIdentityInReturn := 202
      actualPersonServedIdentity := 202
    }
  }

example : Regulation13To32ServiceJoinCompliant regulation13To32ValidInPersonJoin := by
  simp [Regulation13To32ServiceJoinCompliant, Regulation13Compliant,
    Regulation32Compliant, Regulation32AuthorityCompliant, IsRegulation32HandServiceActor,
    Regulation32ReturnCompliant, Regulation32ElectronicCompliant,
    Regulation32NonServiceCompliant, Regulation32AmendedDocumentCompliant,
    Regulation13To32IdentityLinked, regulation13To32ValidInPersonJoin,
    regulation11To32ValidInPersonJoin]

def regulation13To32WrongWarrantRecipient : Regulation13To32ServiceJoin :=
  { regulation13To32ValidInPersonJoin with
      identityLink := {
        regulation13To32ValidInPersonJoin.identityLink with
        complainantIdentityInWarrant := 999
      } }

example : ¬ Regulation13To32ServiceJoinCompliant
    regulation13To32WrongWarrantRecipient := by
  simp [Regulation13To32ServiceJoinCompliant, Regulation13Compliant,
    Regulation32Compliant, Regulation32AuthorityCompliant, IsRegulation32HandServiceActor,
    Regulation32ReturnCompliant, Regulation32ElectronicCompliant,
    Regulation32NonServiceCompliant, Regulation32AmendedDocumentCompliant,
    Regulation13To32IdentityLinked, regulation13To32WrongWarrantRecipient,
    regulation13To32ValidInPersonJoin, regulation11To32ValidInPersonJoin]

def regulation13To32WrongServiceMode : Regulation13To32ServiceJoin :=
  { regulation13To32ValidInPersonJoin with
      serviceMode := .electronic }

example : ¬ Regulation13To32ServiceJoinCompliant
    regulation13To32WrongServiceMode := by
  simp [Regulation13To32ServiceJoinCompliant, Regulation13Compliant,
    Regulation32Compliant, Regulation32AuthorityCompliant, IsRegulation32HandServiceActor,
    Regulation32ReturnCompliant, Regulation32ElectronicCompliant,
    Regulation32NonServiceCompliant, Regulation32AmendedDocumentCompliant,
    Regulation13To32IdentityLinked, regulation13To32WrongServiceMode,
    regulation13To32ValidInPersonJoin, regulation11To32ValidInPersonJoin]


/-- When an interim order was issued, Regulation 12(3)'s three notices
are not triggered by that subregulation. -/
def regulation12To32ValidWithInterimOrderIssued : Regulation12To32ServiceJoin :=
  { regulation12To32ValidInPersonJoin with
      showCauseNotice := {
        regulation12To32ValidInPersonJoin.showCauseNotice with
        interimProtectionOrderWasNotIssued := False
        complainantNotifiedNoInterimOrder := False
        complainantNotifiedNoticeToShowCauseIssued := False
        complainantNotifiedHearingDate := False
      } }

example : Regulation12To32ServiceJoinCompliant
    regulation12To32ValidWithInterimOrderIssued := by
  simp [Regulation12To32ServiceJoinCompliant, Regulation12Compliant,
    Regulation32Compliant, Regulation32AuthorityCompliant, IsRegulation32HandServiceActor,
    Regulation32ReturnCompliant, Regulation32ElectronicCompliant,
    Regulation32NonServiceCompliant, Regulation32AmendedDocumentCompliant,
    Regulation12To32IdentityLinked, regulation12To32ValidWithInterimOrderIssued,
    regulation12To32ValidInPersonJoin, regulation11To32ValidInPersonJoin]

/-- Regulation 12 also admits electronic service through the clerk, with
the delivery proof and return bound to the same case event. -/
def regulation12To32ValidElectronicJoin : Regulation12To32ServiceJoin :=
  { regulation12To32ValidInPersonJoin with
      serviceMode := .electronic
      authority := regulation11To32ValidElectronicJoin.authority
      serviceReturn := regulation11To32ValidElectronicJoin.serviceReturn
      electronicProof := regulation11To32ValidElectronicJoin.electronicProof
      identityLink := {
        regulation12To32ValidInPersonJoin.identityLink with
        serviceEventIdentity := 711
        noticeServiceEventIdentity := 711
        applicationServiceEventIdentity := 711
        supportingAffidavitServiceEventIdentity := 711
        serviceReturnEventIdentity := 711
        electronicProofServiceEventIdentity := some 711
      } }

example : Regulation12To32ServiceJoinCompliant
    regulation12To32ValidElectronicJoin := by
  simp [Regulation12To32ServiceJoinCompliant, Regulation12Compliant,
    Regulation32Compliant, Regulation32AuthorityCompliant, IsRegulation32HandServiceActor,
    Regulation32ReturnCompliant, Regulation32ElectronicCompliant,
    Regulation32NonServiceCompliant, Regulation32AmendedDocumentCompliant,
    Regulation12To32IdentityLinked, regulation12To32ValidElectronicJoin,
    regulation12To32ValidInPersonJoin, regulation11To32ValidElectronicJoin,
    regulation11To32ValidInPersonJoin]

/-- Regulation 13's electronic route retains the same complainant recipient,
interim-order/warrant relationship and service-event proof. -/
def regulation13To32ValidElectronicJoin : Regulation13To32ServiceJoin :=
  { regulation13To32ValidInPersonJoin with
      serviceMode := .electronic
      authority := regulation11To32ValidElectronicJoin.authority
      serviceReturn := regulation11To32ValidElectronicJoin.serviceReturn
      electronicProof := regulation11To32ValidElectronicJoin.electronicProof
      identityLink := {
        regulation13To32ValidInPersonJoin.identityLink with
        serviceEventIdentity := 721
        interimOrderServiceEventIdentity := 721
        warrantServiceEventIdentity := 721
        serviceReturnEventIdentity := 721
        electronicProofServiceEventIdentity := some 721
      } }

example : Regulation13To32ServiceJoinCompliant
    regulation13To32ValidElectronicJoin := by
  simp [Regulation13To32ServiceJoinCompliant, Regulation13Compliant,
    Regulation32Compliant, Regulation32AuthorityCompliant, IsRegulation32HandServiceActor,
    Regulation32ReturnCompliant, Regulation32ElectronicCompliant,
    Regulation32NonServiceCompliant, Regulation32AmendedDocumentCompliant,
    Regulation13To32IdentityLinked, regulation13To32ValidElectronicJoin,
    regulation13To32ValidInPersonJoin, regulation11To32ValidElectronicJoin,
    regulation11To32ValidInPersonJoin]


/-! ## Regulation 14 subpoena-to-Regulation 32 service regressions -/

/-- A witness subpoena with the prescribed content, hand-service copy,
return/duplicate capture and ten-day hearing interval. -/
def regulation14ValidInPersonWitnessSubpoena : Regulation14Subpoena :=
  { purpose := .witnessAppearance
    form14Or15CorrespondsSubstantially := True
    appearanceDateAndTimeIncluded := True
    physicalCourtAddressAndCourtroomIncluded := True
    audiovisualTestimonySuitable := False
    audiovisualContactIncludedWhenSuitable := False
    consequencesOfNonComplianceIncluded := True
    serviceMode := .inPerson
    copyGivenIfServedByHand := True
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
    inabilityReportedToClerkForAssistance := False }

def regulation14To32ValidInPersonJoin : Regulation14To32ServiceJoin :=
  { subpoena := regulation14ValidInPersonWitnessSubpoena
    authority := {
      regulation11To32ValidInPersonJoin.authority with
      actor := .clerkOfCourt
      specialHandServiceDocument := False
      otherwiseSpecifiedByActOrRegulations := True
      clerkServesByCertifiedCopyOrElectronicService := False
      certifiedCopyHandedToPersonServed := False
    }
    serviceReturn := regulation11To32ValidInPersonJoin.serviceReturn
    electronicProof := regulation11To32ValidInPersonJoin.electronicProof
    nonServiceAndAlternative := regulation11To32ValidInPersonJoin.nonServiceAndAlternative
    amendedDocument := regulation11To32ValidInPersonJoin.amendedDocument
    identityLink := {
      serviceEventIdentity := 730
      subpoenaServiceEventIdentity := 730
      serviceReturnEventIdentity := 730
      electronicProofServiceEventIdentity := none
      caseReferenceInSubpoena := "DVA-2026-014"
      caseReferenceInReturn := "DVA-2026-014"
      caseReferenceInCapture := "DVA-2026-014"
      subpoenaIdentity := 701
      duplicateSubpoenaIdentityInReturn := 701
      subpoenaIdentityInCapture := 701
      intendedPersonIdentityInSubpoena := 301
      intendedPersonIdentityInReturn := 301
      actualPersonServedIdentity := 301
    }
  }

example : Regulation14To32ServiceJoinCompliant regulation14To32ValidInPersonJoin := by
  simp [Regulation14To32ServiceJoinCompliant, Regulation14Compliant,
    Regulation14To32AuthorityCompliant, Regulation32ReturnCompliant,
    Regulation32ElectronicCompliant, Regulation32NonServiceCompliant,
    Regulation32AmendedDocumentCompliant, Regulation14To32IdentityLinked,
    regulation14To32ValidInPersonJoin, regulation14ValidInPersonWitnessSubpoena,
    regulation11To32ValidInPersonJoin]

/-- Electronic subpoena service is effected by the clerk and the proof is
bound to the same subpoena, recipient, return and service event. -/
def regulation14To32ValidElectronicJoin : Regulation14To32ServiceJoin :=
  { regulation14To32ValidInPersonJoin with
      subpoena := {
        regulation14ValidInPersonWitnessSubpoena with
        serviceMode := .electronic
        copyGivenIfServedByHand := False
      }
      authority := {
        regulation11To32ValidElectronicJoin.authority with
        actor := .clerkOfCourt
        specialHandServiceDocument := False
        partyRequiringServiceBearsServiceCosts := True
      }
      serviceReturn := regulation11To32ValidElectronicJoin.serviceReturn
      electronicProof := regulation11To32ValidElectronicJoin.electronicProof
      identityLink := {
        regulation14To32ValidInPersonJoin.identityLink with
        serviceEventIdentity := 731
        subpoenaServiceEventIdentity := 731
        serviceReturnEventIdentity := 731
        electronicProofServiceEventIdentity := some 731
      } }

example : Regulation14To32ServiceJoinCompliant
    regulation14To32ValidElectronicJoin := by
  simp [Regulation14To32ServiceJoinCompliant, Regulation14Compliant,
    Regulation14To32AuthorityCompliant, Regulation32ReturnCompliant,
    Regulation32ElectronicCompliant, Regulation32NonServiceCompliant,
    Regulation32AmendedDocumentCompliant, Regulation14To32IdentityLinked,
    regulation14To32ValidElectronicJoin, regulation14To32ValidInPersonJoin,
    regulation14ValidInPersonWitnessSubpoena, regulation11To32ValidElectronicJoin,
    regulation11To32ValidInPersonJoin]

/-- Production subpoenas activate the production deadline and objection
branches; suitable audio-visual testimony activates the link safeguards. -/
def regulation14To32ProductionObjectionJoin : Regulation14To32ServiceJoin :=
  { regulation14To32ValidInPersonJoin with
      subpoena := {
        regulation14ValidInPersonWitnessSubpoena with
        purpose := .produceBookDocumentOrObject
        audiovisualTestimonySuitable := True
        audiovisualContactIncludedWhenSuitable := True
        rightToObjectExplainedForProductionSubpoena := True
        producedBeforeNoonDayBeforeHearing := True
        objectionRaised := True
        objectionWrittenBeforeNoonDayBeforeHearing := True
        objectionNotifiedToClerkInPersonOrElectronically := True
        objectionGroundsStated := True
        objectorAttendsHearingToRaiseObjection := True
        audiovisualTestimonyUsed := True
        audiovisualLinkSentBeforeHearing := True
        witnessFailsToAttendAudiovisualHearing := True
        proofOfLinkAndAnyResponseSubmittedToCourt := True
        witnessUnableToConnect := True
        inabilityReportedToClerkForAssistance := True
      } }

example : Regulation14To32ServiceJoinCompliant
    regulation14To32ProductionObjectionJoin := by
  simp [Regulation14To32ServiceJoinCompliant, Regulation14Compliant,
    Regulation14To32AuthorityCompliant, Regulation32ReturnCompliant,
    Regulation32ElectronicCompliant, Regulation32NonServiceCompliant,
    Regulation32AmendedDocumentCompliant, Regulation14To32IdentityLinked,
    regulation14To32ProductionObjectionJoin, regulation14To32ValidInPersonJoin,
    regulation14ValidInPersonWitnessSubpoena, regulation11To32ValidInPersonJoin]

def regulation14To32WrongAffectedPerson : Regulation14To32ServiceJoin :=
  { regulation14To32ValidInPersonJoin with
      identityLink := {
        regulation14To32ValidInPersonJoin.identityLink with
        intendedPersonIdentityInReturn := 999
      } }

example : ¬ Regulation14To32ServiceJoinCompliant
    regulation14To32WrongAffectedPerson := by
  simp [Regulation14To32ServiceJoinCompliant, Regulation14Compliant,
    Regulation14To32AuthorityCompliant, Regulation32ReturnCompliant,
    Regulation32ElectronicCompliant, Regulation32NonServiceCompliant,
    Regulation32AmendedDocumentCompliant, Regulation14To32IdentityLinked,
    regulation14To32WrongAffectedPerson, regulation14To32ValidInPersonJoin,
    regulation14ValidInPersonWitnessSubpoena, regulation11To32ValidInPersonJoin]

def regulation14To32WrongServiceActor : Regulation14To32ServiceJoin :=
  { regulation14To32ValidInPersonJoin with
      authority := {
        regulation14To32ValidInPersonJoin.authority with
        actor := .sheriff
      } }

example : ¬ Regulation14To32ServiceJoinCompliant
    regulation14To32WrongServiceActor := by
  simp [Regulation14To32ServiceJoinCompliant, Regulation14Compliant,
    Regulation14To32AuthorityCompliant, Regulation32ReturnCompliant,
    Regulation32ElectronicCompliant, Regulation32NonServiceCompliant,
    Regulation32AmendedDocumentCompliant, Regulation14To32IdentityLinked,
    regulation14To32WrongServiceActor, regulation14To32ValidInPersonJoin,
    regulation14ValidInPersonWitnessSubpoena, regulation11To32ValidInPersonJoin]

def regulation14To32WrongCaptureCase : Regulation14To32ServiceJoin :=
  { regulation14To32ValidInPersonJoin with
      identityLink := {
        regulation14To32ValidInPersonJoin.identityLink with
        caseReferenceInCapture := "DVA-2026-099"
      } }

example : ¬ Regulation14To32ServiceJoinCompliant
    regulation14To32WrongCaptureCase := by
  simp [Regulation14To32ServiceJoinCompliant, Regulation14Compliant,
    Regulation14To32AuthorityCompliant, Regulation32ReturnCompliant,
    Regulation32ElectronicCompliant, Regulation32NonServiceCompliant,
    Regulation32AmendedDocumentCompliant, Regulation14To32IdentityLinked,
    regulation14To32WrongCaptureCase, regulation14To32ValidInPersonJoin,
    regulation14ValidInPersonWitnessSubpoena, regulation11To32ValidInPersonJoin]


/-! ## Regulation 15 direction and tariff-order service joins -/

def regulation15ValidDirection : Regulation15ProviderDirection :=
  { directionCorrespondsSubstantiallyWithForm16 := True
    directionServedOnProviderByHandOrElectronically := True
    directionAndReturnCapturedOnICMS := True
    tariffOrderMade := False
    tariffOrderCorrespondsSubstantiallyWithForm17 := False
    tariffOrderServedOnPersonLiableToPay := False }

def regulation15ClerkHandAuthority : Regulation32ServiceAuthority :=
  { regulation11To32ValidInPersonJoin.authority with
      actor := .clerkOfCourt
      specialHandServiceDocument := False
      otherwiseSpecifiedByActOrRegulations := False
      clerkServesByCertifiedCopyOrElectronicService := True
      certifiedCopyHandedToPersonServed := True }

def regulation15DirectionTo32ValidInPersonJoin : Regulation15DirectionTo32ServiceJoin :=
  { direction := regulation15ValidDirection
    serviceMode := .inPerson
    authority := regulation15ClerkHandAuthority
    serviceReturn := regulation11To32ValidInPersonJoin.serviceReturn
    electronicProof := regulation11To32ValidInPersonJoin.electronicProof
    nonServiceAndAlternative := regulation11To32ValidInPersonJoin.nonServiceAndAlternative
    amendedDocument := regulation11To32ValidInPersonJoin.amendedDocument
    identityLink := {
      serviceEventIdentity := 750
      directionServiceEventIdentity := 750
      serviceReturnEventIdentity := 750
      electronicProofServiceEventIdentity := none
      caseReferenceInDirection := "DVA-2026-015"
      caseReferenceInReturn := "DVA-2026-015"
      caseReferenceInCapture := "DVA-2026-015"
      directionIdentity := 1501
      directionIdentityInReturn := 1501
      directionIdentityInCapture := 1501
      providerIdentityInDirection := 501
      intendedProviderIdentityInReturn := 501
      actualPersonServedIdentity := 501
    } }

example : Regulation15DirectionTo32ServiceJoinCompliant
    regulation15DirectionTo32ValidInPersonJoin := by
  simp [Regulation15DirectionTo32ServiceJoinCompliant,
    Regulation15DirectionTo32IdentityLinked, regulation15DirectionTo32ValidInPersonJoin,
    regulation15ValidDirection, regulation15ClerkHandAuthority,
    Regulation32Compliant, Regulation32AuthorityCompliant,
    Regulation32ReturnCompliant, Regulation32ElectronicCompliant,
    Regulation32NonServiceCompliant, Regulation32AmendedDocumentCompliant,
    IsRegulation32HandServiceActor, regulation11To32ValidInPersonJoin]

def regulation15DirectionTo32ValidElectronicJoin : Regulation15DirectionTo32ServiceJoin :=
  { regulation15DirectionTo32ValidInPersonJoin with
      serviceMode := .electronic
      authority := {
        regulation11To32ValidElectronicJoin.authority with
        actor := .clerkOfCourt
        specialHandServiceDocument := False
        otherwiseSpecifiedByActOrRegulations := False
        clerkServesByCertifiedCopyOrElectronicService := True
        partyRequiringServiceBearsServiceCosts := True
      }
      serviceReturn := regulation11To32ValidElectronicJoin.serviceReturn
      electronicProof := regulation11To32ValidElectronicJoin.electronicProof
      identityLink := {
        regulation15DirectionTo32ValidInPersonJoin.identityLink with
        serviceEventIdentity := 751
        directionServiceEventIdentity := 751
        serviceReturnEventIdentity := 751
        electronicProofServiceEventIdentity := some 751
      } }

example : Regulation15DirectionTo32ServiceJoinCompliant
    regulation15DirectionTo32ValidElectronicJoin := by
  simp [Regulation15DirectionTo32ServiceJoinCompliant,
    Regulation15DirectionTo32IdentityLinked, regulation15DirectionTo32ValidElectronicJoin,
    regulation15DirectionTo32ValidInPersonJoin, regulation15ValidDirection,
    regulation15ClerkHandAuthority, Regulation32Compliant,
    Regulation32AuthorityCompliant, Regulation32ReturnCompliant,
    Regulation32ElectronicCompliant, Regulation32NonServiceCompliant,
    Regulation32AmendedDocumentCompliant, IsRegulation32HandServiceActor,
    regulation11To32ValidElectronicJoin, regulation11To32ValidInPersonJoin]

def regulation15DirectionTo32WrongProvider : Regulation15DirectionTo32ServiceJoin :=
  { regulation15DirectionTo32ValidInPersonJoin with
      identityLink := {
        regulation15DirectionTo32ValidInPersonJoin.identityLink with
        intendedProviderIdentityInReturn := 777
      } }

example : ¬ Regulation15DirectionTo32ServiceJoinCompliant
    regulation15DirectionTo32WrongProvider := by
  simp [Regulation15DirectionTo32ServiceJoinCompliant,
    Regulation15DirectionTo32IdentityLinked, regulation15DirectionTo32WrongProvider,
    regulation15DirectionTo32ValidInPersonJoin, regulation15ValidDirection,
    regulation15ClerkHandAuthority, Regulation32Compliant,
    Regulation32AuthorityCompliant, Regulation32ReturnCompliant,
    Regulation32ElectronicCompliant, Regulation32NonServiceCompliant,
    Regulation32AmendedDocumentCompliant, IsRegulation32HandServiceActor,
    regulation11To32ValidInPersonJoin]

def regulation15TariffOrder : Regulation15ProviderDirection :=
  { regulation15ValidDirection with
      tariffOrderMade := True
      tariffOrderCorrespondsSubstantiallyWithForm17 := True
      tariffOrderServedOnPersonLiableToPay := True }

def regulation15TariffOrderTo32ValidJoin : Regulation15TariffOrderTo32ServiceJoin :=
  { direction := regulation15TariffOrder
    serviceMode := .inPerson
    authority := regulation15ClerkHandAuthority
    serviceReturn := regulation11To32ValidInPersonJoin.serviceReturn
    electronicProof := regulation11To32ValidInPersonJoin.electronicProof
    nonServiceAndAlternative := regulation11To32ValidInPersonJoin.nonServiceAndAlternative
    amendedDocument := regulation11To32ValidInPersonJoin.amendedDocument
    identityLink := {
      serviceEventIdentity := 752
      tariffOrderServiceEventIdentity := 752
      serviceReturnEventIdentity := 752
      electronicProofServiceEventIdentity := none
      caseReferenceInTariffOrder := "DVA-2026-015"
      caseReferenceInReturn := "DVA-2026-015"
      tariffOrderIdentity := 1701
      tariffOrderIdentityInReturn := 1701
      liablePersonIdentityInTariffOrder := 601
      intendedLiablePersonIdentityInReturn := 601
      actualPersonServedIdentity := 601
    } }

example : Regulation15TariffOrderTo32ServiceJoinCompliant
    regulation15TariffOrderTo32ValidJoin := by
  simp [Regulation15TariffOrderTo32ServiceJoinCompliant,
    Regulation15TariffOrderTo32IdentityLinked, regulation15TariffOrderTo32ValidJoin,
    regulation15TariffOrder, regulation15ValidDirection, regulation15ClerkHandAuthority,
    Regulation32Compliant, Regulation32AuthorityCompliant,
    Regulation32ReturnCompliant, Regulation32ElectronicCompliant,
    Regulation32NonServiceCompliant, Regulation32AmendedDocumentCompliant,
    IsRegulation32HandServiceActor, regulation11To32ValidInPersonJoin]

def regulation15TariffOrderWrongLiablePerson : Regulation15TariffOrderTo32ServiceJoin :=
  { regulation15TariffOrderTo32ValidJoin with
      identityLink := {
        regulation15TariffOrderTo32ValidJoin.identityLink with
        intendedLiablePersonIdentityInReturn := 999
      } }

example : ¬ Regulation15TariffOrderTo32ServiceJoinCompliant
    regulation15TariffOrderWrongLiablePerson := by
  simp [Regulation15TariffOrderTo32ServiceJoinCompliant,
    Regulation15TariffOrderTo32IdentityLinked, regulation15TariffOrderWrongLiablePerson,
    regulation15TariffOrderTo32ValidJoin, regulation15TariffOrder,
    regulation15ValidDirection, regulation15ClerkHandAuthority,
    Regulation32Compliant, Regulation32AuthorityCompliant,
    Regulation32ReturnCompliant, Regulation32ElectronicCompliant,
    Regulation32NonServiceCompliant, Regulation32AmendedDocumentCompliant,
    IsRegulation32HandServiceActor, regulation11To32ValidInPersonJoin]


/-! ## Regulations 16–17 provider filing identity regressions -/

example (channel : RegulationECSPSubmissionChannel) :
    channel = .byHand ∨ channel = .electronically := by
  cases channel <;> simp

def regulation16ValidProviderAffidavit : Regulation16ProviderAffidavit :=
  { affidavitCorrespondsSubstantiallyWithForm18 := True
    affidavitSentToClerkByHandOrElectronically := True
    clerkUploadsAndCapturesAffidavitOnICMS := True
    clerkSubmitsAffidavitToCourt := True }

def regulation16ValidFilingJoin : Regulation16FilingJoin :=
  { affidavit := regulation16ValidProviderAffidavit
    channel := .electronically
    identityLink := {
      directionIdentity := 1601
      directionIdentityInAffidavit := 1601
      providerIdentityInDirection := 501
      providerIdentityInAffidavit := 501
      caseReferenceInDirection := "DVA-2026-016"
      caseReferenceInAffidavit := "DVA-2026-016"
      caseReferenceInICMSCapture := "DVA-2026-016"
      caseReferenceInCourtSubmission := "DVA-2026-016"
      affidavitIdentity := 1801
      affidavitIdentityInICMSCapture := 1801
      affidavitIdentityInCourtSubmission := 1801
    } }

example : Regulation16FilingJoinCompliant regulation16ValidFilingJoin := by
  simp [Regulation16FilingJoinCompliant, Regulation16Compliant,
    Regulation16FilingIdentityLinked, regulation16ValidFilingJoin,
    regulation16ValidProviderAffidavit]

def regulation16WrongProviderIdentity : Regulation16FilingJoin :=
  { regulation16ValidFilingJoin with
      identityLink := {
        regulation16ValidFilingJoin.identityLink with
        providerIdentityInAffidavit := 999
      } }

example : ¬ Regulation16FilingJoinCompliant regulation16WrongProviderIdentity := by
  simp [Regulation16FilingJoinCompliant, Regulation16Compliant,
    Regulation16FilingIdentityLinked, regulation16WrongProviderIdentity,
    regulation16ValidFilingJoin, regulation16ValidProviderAffidavit]

def regulation17ValidProviderApplication : Regulation17ProviderApplication :=
  { affidavitCorrespondsSubstantiallyWithForm19 := True
    applicationFiledWithClerkByHandOrElectronically := True
    clerkCapturesApplicationOnICMS := True
    clerkSubmitsApplicationToCourt := True }

def regulation17ValidExtensionJoin : Regulation17FilingJoin :=
  { application := regulation17ValidProviderApplication
    channel := .byHand
    requestedRelief := .extension
    identityLink := {
      directionIdentity := 1701
      directionIdentityInApplication := 1701
      providerIdentityInDirection := 501
      providerIdentityInApplication := 501
      caseReferenceInDirection := "DVA-2026-017"
      caseReferenceInApplication := "DVA-2026-017"
      caseReferenceInICMSCapture := "DVA-2026-017"
      caseReferenceInCourtSubmission := "DVA-2026-017"
      applicationIdentity := 1901
      applicationIdentityInICMSCapture := 1901
      applicationIdentityInCourtSubmission := 1901
    } }

example : Regulation17FilingJoinCompliant regulation17ValidExtensionJoin := by
  simp [Regulation17FilingJoinCompliant, Regulation17Compliant,
    Regulation17FilingIdentityLinked, regulation17ValidExtensionJoin,
    regulation17ValidProviderApplication]

def regulation17ValidCancellationJoin : Regulation17FilingJoin :=
  { regulation17ValidExtensionJoin with requestedRelief := .cancellation }

example : Regulation17FilingJoinCompliant regulation17ValidCancellationJoin := by
  simp [Regulation17FilingJoinCompliant, Regulation17Compliant,
    Regulation17FilingIdentityLinked, regulation17ValidCancellationJoin,
    regulation17ValidExtensionJoin, regulation17ValidProviderApplication]

def regulation17WrongDirectionIdentity : Regulation17FilingJoin :=
  { regulation17ValidExtensionJoin with
      identityLink := {
        regulation17ValidExtensionJoin.identityLink with
        directionIdentityInApplication := 999
      } }

example : ¬ Regulation17FilingJoinCompliant regulation17WrongDirectionIdentity := by
  simp [Regulation17FilingJoinCompliant, Regulation17Compliant,
    Regulation17FilingIdentityLinked, regulation17WrongDirectionIdentity,
    regulation17ValidExtensionJoin, regulation17ValidProviderApplication]


/-! ## Regulations 18–19 court-identified clerk service and provider evidence -/

def regulation18ValidAdditionalEvidence : Regulation18AdditionalEvidence :=
  { requestCorrespondsSubstantiallyWithForm20 := True
    requestRelief := .extension
    requestMarkedConfidential := True
    requestIdentifiesApplicationAndDirection := True
    requestIdentifiesProviderAndCourtContactChannels := True
    requestStatesAdditionalEvidenceSought := True
    requestSpecifiesAffidavitFilingDeadline := True
    requestIdentifiesCourtDirectedClerkAndServiceAddress := True
    requestServedOnProviderByHandOrElectronically := True
    requestAndReturnCapturedOnICMSAndRepository := True
    providerAffidavitCorrespondsSubstantiallyWithForm21 := True
    providerAffidavitMarkedConfidential := True
    providerAffidavitIdentifiesApplicationAndDirection := True
    providerAffidavitIdentifiesClerkAndProviderDeponent := True
    providerAffidavitRespondsToRequestedEvidence := True
    providerAffidavitProperlySwornOrAffirmed := True
    providerAffidavitSubmittedBySpecifiedDeadline := True
    providerAffidavitSubmittedToClerkByHandOrElectronically := True
    clerkCapturesAdditionalEvidenceOnICMS := True
    clerkSubmitsAdditionalEvidenceToCourt := True }

def regulation18To32ValidInPersonJoin : Regulation18To32ServiceJoin :=
  { application := regulation17ValidExtensionJoin
    additionalEvidence := regulation18ValidAdditionalEvidence
    serviceMode := .inPerson
    providerAffidavitChannel := .electronically
    authority := regulation15ClerkHandAuthority
    serviceReturn := regulation11To32ValidInPersonJoin.serviceReturn
    electronicProof := regulation11To32ValidInPersonJoin.electronicProof
    nonServiceAndAlternative := regulation11To32ValidInPersonJoin.nonServiceAndAlternative
    amendedDocument := regulation11To32ValidInPersonJoin.amendedDocument
    identityLink := {
      serviceEventIdentity := 780
      requestServiceEventIdentity := 780
      serviceReturnEventIdentity := 780
      electronicProofServiceEventIdentity := none
      courtIdentifiedClerkIdentity := 77
      serviceActorIdentity := 77
      caseReferenceInRequest := "DVA-2026-017"
      caseReferenceInApplication := "DVA-2026-017"
      caseReferenceInReturn := "DVA-2026-017"
      caseReferenceInICMSRepositoryCapture := "DVA-2026-017"
      caseReferenceInProviderAffidavit := "DVA-2026-017"
      caseReferenceInAffidavitCapture := "DVA-2026-017"
      caseReferenceInCourtSubmission := "DVA-2026-017"
      requestIdentity := 2001
      applicationIdentityInRequest := 1901
      directionIdentityInRequest := 1701
      requestIdentityInReturn := 2001
      requestIdentityInCapture := 2001
      requestIdentityInProviderAffidavit := 2001
      providerIdentityInRequest := 501
      intendedProviderIdentityInReturn := 501
      providerIdentityInAffidavit := 501
      actualPersonServedIdentity := 501
      providerAffidavitIdentity := 2101
      providerAffidavitIdentityInCapture := 2101
      providerAffidavitIdentityInCourtSubmission := 2101
    } }

example : Regulation18To32ServiceJoinCompliant regulation18To32ValidInPersonJoin := by
  simp [Regulation18To32ServiceJoinCompliant, Regulation18Compliant,
    Regulation18To32IdentityLinked, regulation18To32ValidInPersonJoin,
    regulation18ValidAdditionalEvidence, regulation17ValidExtensionJoin,
    regulation17ValidProviderApplication, Regulation17FilingJoinCompliant,
    Regulation17Compliant, Regulation17FilingIdentityLinked,
    regulation15ClerkHandAuthority, Regulation32Compliant, Regulation32AuthorityCompliant,
    Regulation32ReturnCompliant, Regulation32ElectronicCompliant,
    Regulation32NonServiceCompliant, Regulation32AmendedDocumentCompliant,
    IsRegulation32HandServiceActor, regulation11To32ValidInPersonJoin]

def regulation18To32ValidElectronicJoin : Regulation18To32ServiceJoin :=
  { regulation18To32ValidInPersonJoin with
      serviceMode := .electronic
      providerAffidavitChannel := .byHand
      authority := {
        regulation11To32ValidElectronicJoin.authority with
        actor := .clerkOfCourt
        specialHandServiceDocument := False
        otherwiseSpecifiedByActOrRegulations := False
        clerkServesByCertifiedCopyOrElectronicService := True
        partyRequiringServiceBearsServiceCosts := True
      }
      serviceReturn := regulation11To32ValidElectronicJoin.serviceReturn
      electronicProof := regulation11To32ValidElectronicJoin.electronicProof
      identityLink := {
        regulation18To32ValidInPersonJoin.identityLink with
        serviceEventIdentity := 781
        requestServiceEventIdentity := 781
        serviceReturnEventIdentity := 781
        electronicProofServiceEventIdentity := some 781
      } }

example : Regulation18To32ServiceJoinCompliant regulation18To32ValidElectronicJoin := by
  simp [Regulation18To32ServiceJoinCompliant, Regulation18Compliant,
    Regulation18To32IdentityLinked, regulation18To32ValidElectronicJoin,
    regulation18To32ValidInPersonJoin, regulation18ValidAdditionalEvidence,
    regulation17ValidExtensionJoin, regulation17ValidProviderApplication,
    Regulation17FilingJoinCompliant, Regulation17Compliant,
    Regulation17FilingIdentityLinked, regulation15ClerkHandAuthority, Regulation32Compliant,
    Regulation32AuthorityCompliant, Regulation32ReturnCompliant,
    Regulation32ElectronicCompliant, Regulation32NonServiceCompliant,
    Regulation32AmendedDocumentCompliant, IsRegulation32HandServiceActor,
    regulation11To32ValidElectronicJoin, regulation11To32ValidInPersonJoin]

def regulation18WrongCourtIdentifiedClerk : Regulation18To32ServiceJoin :=
  { regulation18To32ValidInPersonJoin with
      identityLink := {
        regulation18To32ValidInPersonJoin.identityLink with
        serviceActorIdentity := 999
      } }

example : ¬ Regulation18To32ServiceJoinCompliant
    regulation18WrongCourtIdentifiedClerk := by
  simp [Regulation18To32ServiceJoinCompliant, Regulation18Compliant,
    Regulation18To32IdentityLinked, regulation18WrongCourtIdentifiedClerk,
    regulation18To32ValidInPersonJoin, regulation18ValidAdditionalEvidence,
    regulation15ClerkHandAuthority, Regulation32Compliant,
    Regulation32AuthorityCompliant, Regulation32ReturnCompliant,
    Regulation32ElectronicCompliant, Regulation32NonServiceCompliant,
    Regulation32AmendedDocumentCompliant, IsRegulation32HandServiceActor,
    regulation11To32ValidInPersonJoin]

def regulation19ValidProviderOutcome : Regulation19ProviderOutcome :=
  { outcomeCorrespondsSubstantiallyWithForm22 := True
    requestedRelief := .extension
    outcomeMarkedSuccessful := True
    outcomeMarkedUnsuccessful := False
    reasonsForUnsuccessfulOutcomeRecorded := False
    outcomeServedOnProviderByHandOrElectronically := True
    outcomeAndReturnCapturedOnICMSAndRepository := True }

def regulation19To32ValidInPersonJoin : Regulation19To32ServiceJoin :=
  { application := regulation17ValidExtensionJoin
    outcome := regulation19ValidProviderOutcome
    serviceMode := .inPerson
    authority := regulation15ClerkHandAuthority
    serviceReturn := regulation11To32ValidInPersonJoin.serviceReturn
    electronicProof := regulation11To32ValidInPersonJoin.electronicProof
    nonServiceAndAlternative := regulation11To32ValidInPersonJoin.nonServiceAndAlternative
    amendedDocument := regulation11To32ValidInPersonJoin.amendedDocument
    identityLink := {
      serviceEventIdentity := 790
      outcomeServiceEventIdentity := 790
      serviceReturnEventIdentity := 790
      electronicProofServiceEventIdentity := none
      courtIdentifiedClerkIdentity := 78
      serviceActorIdentity := 78
      caseReferenceInOutcome := "DVA-2026-017"
      caseReferenceInApplication := "DVA-2026-017"
      caseReferenceInReturn := "DVA-2026-017"
      caseReferenceInCapture := "DVA-2026-017"
      outcomeIdentity := 2201
      outcomeIdentityInReturn := 2201
      outcomeIdentityInCapture := 2201
      applicationIdentityInOutcome := 1901
      directionIdentityInOutcome := 1701
      providerIdentityInOutcome := 501
      intendedProviderIdentityInReturn := 501
      actualPersonServedIdentity := 501
    } }

example : Regulation19To32ServiceJoinCompliant regulation19To32ValidInPersonJoin := by
  simp [Regulation19To32ServiceJoinCompliant, Regulation19Compliant,
    Regulation19To32IdentityLinked, regulation19To32ValidInPersonJoin,
    regulation19ValidProviderOutcome, regulation17ValidExtensionJoin,
    regulation17ValidProviderApplication, Regulation17FilingJoinCompliant,
    Regulation17Compliant, Regulation17FilingIdentityLinked,
    regulation15ClerkHandAuthority,
    Regulation32Compliant, Regulation32AuthorityCompliant,
    Regulation32ReturnCompliant, Regulation32ElectronicCompliant,
    Regulation32NonServiceCompliant, Regulation32AmendedDocumentCompliant,
    IsRegulation32HandServiceActor, regulation11To32ValidInPersonJoin]

def regulation19To32ValidElectronicJoin : Regulation19To32ServiceJoin :=
  { regulation19To32ValidInPersonJoin with
      serviceMode := .electronic
      authority := {
        regulation11To32ValidElectronicJoin.authority with
        actor := .clerkOfCourt
        specialHandServiceDocument := False
        otherwiseSpecifiedByActOrRegulations := False
        clerkServesByCertifiedCopyOrElectronicService := True
        partyRequiringServiceBearsServiceCosts := True
      }
      serviceReturn := regulation11To32ValidElectronicJoin.serviceReturn
      electronicProof := regulation11To32ValidElectronicJoin.electronicProof
      identityLink := {
        regulation19To32ValidInPersonJoin.identityLink with
        serviceEventIdentity := 791
        outcomeServiceEventIdentity := 791
        serviceReturnEventIdentity := 791
        electronicProofServiceEventIdentity := some 791
      } }

example : Regulation19To32ServiceJoinCompliant regulation19To32ValidElectronicJoin := by
  simp [Regulation19To32ServiceJoinCompliant, Regulation19Compliant,
    Regulation19To32IdentityLinked, regulation19To32ValidElectronicJoin,
    regulation19To32ValidInPersonJoin, regulation19ValidProviderOutcome,
    regulation17ValidExtensionJoin, regulation17ValidProviderApplication,
    Regulation17FilingJoinCompliant, Regulation17Compliant,
    Regulation17FilingIdentityLinked, regulation15ClerkHandAuthority, Regulation32Compliant,
    Regulation32AuthorityCompliant, Regulation32ReturnCompliant,
    Regulation32ElectronicCompliant, Regulation32NonServiceCompliant,
    Regulation32AmendedDocumentCompliant, IsRegulation32HandServiceActor,
    regulation11To32ValidElectronicJoin, regulation11To32ValidInPersonJoin]

def regulation19WrongProviderRecipient : Regulation19To32ServiceJoin :=
  { regulation19To32ValidInPersonJoin with
      identityLink := {
        regulation19To32ValidInPersonJoin.identityLink with
        intendedProviderIdentityInReturn := 999
      } }

example : ¬ Regulation19To32ServiceJoinCompliant
    regulation19WrongProviderRecipient := by
  simp [Regulation19To32ServiceJoinCompliant, Regulation19Compliant,
    Regulation19To32IdentityLinked, regulation19WrongProviderRecipient,
    regulation19To32ValidInPersonJoin, regulation19ValidProviderOutcome,
    regulation15ClerkHandAuthority, Regulation32Compliant,
    Regulation32AuthorityCompliant, Regulation32ReturnCompliant,
    Regulation32ElectronicCompliant, Regulation32NonServiceCompliant,
    Regulation32AmendedDocumentCompliant, IsRegulation32HandServiceActor,
    regulation11To32ValidInPersonJoin]

/-- Form 21 must answer the same Form 20 request; an affidavit filed under
a substituted request identity cannot satisfy Regulation 18(4). -/
def regulation18WrongRequestInAffidavit : Regulation18To32ServiceJoin :=
  { regulation18To32ValidInPersonJoin with
      identityLink := {
        regulation18To32ValidInPersonJoin.identityLink with
        requestIdentityInProviderAffidavit := 999
      } }

example : ¬ Regulation18To32ServiceJoinCompliant
    regulation18WrongRequestInAffidavit := by
  simp [Regulation18To32ServiceJoinCompliant, Regulation18Compliant,
    Regulation18To32IdentityLinked, regulation18WrongRequestInAffidavit,
    regulation18To32ValidInPersonJoin, regulation18ValidAdditionalEvidence,
    regulation15ClerkHandAuthority, Regulation32Compliant,
    Regulation32AuthorityCompliant, Regulation32ReturnCompliant,
    Regulation32ElectronicCompliant, Regulation32NonServiceCompliant,
    Regulation32AmendedDocumentCompliant, IsRegulation32HandServiceActor,
    regulation11To32ValidInPersonJoin]

/-- Form 20 must request evidence in relation to the same Form 19
extension/cancellation application; a substituted relief type is rejected. -/
def regulation18WrongUnderlyingRelief : Regulation18To32ServiceJoin :=
  { regulation18To32ValidInPersonJoin with
      additionalEvidence := {
        regulation18ValidAdditionalEvidence with
        requestRelief := .cancellation
      } }

example : ¬ Regulation18To32ServiceJoinCompliant
    regulation18WrongUnderlyingRelief := by
  simp [Regulation18To32ServiceJoinCompliant, Regulation18Compliant,
    Regulation18To32IdentityLinked, regulation18WrongUnderlyingRelief,
    regulation18To32ValidInPersonJoin, regulation18ValidAdditionalEvidence,
    regulation17ValidExtensionJoin, regulation17ValidProviderApplication,
    Regulation17FilingJoinCompliant, Regulation17Compliant,
    Regulation17FilingIdentityLinked, regulation15ClerkHandAuthority,
    Regulation32Compliant, Regulation32AuthorityCompliant,
    Regulation32ReturnCompliant, Regulation32ElectronicCompliant,
    Regulation32NonServiceCompliant, Regulation32AmendedDocumentCompliant,
    IsRegulation32HandServiceActor, regulation11To32ValidInPersonJoin]


/-- Form 22 cannot mark an unsuccessful application without recording
reasons in its prescribed reasons field. -/
def regulation19UnreasonedUnsuccessfulOutcome : Regulation19To32ServiceJoin :=
  { regulation19To32ValidInPersonJoin with
      outcome := {
        regulation19ValidProviderOutcome with
        outcomeMarkedSuccessful := False
        outcomeMarkedUnsuccessful := True
        reasonsForUnsuccessfulOutcomeRecorded := False
      } }

example : ¬ Regulation19To32ServiceJoinCompliant
    regulation19UnreasonedUnsuccessfulOutcome := by
  simp [Regulation19To32ServiceJoinCompliant, Regulation19Compliant,
    Regulation19To32IdentityLinked, regulation19UnreasonedUnsuccessfulOutcome,
    regulation19To32ValidInPersonJoin, regulation19ValidProviderOutcome,
    regulation17ValidExtensionJoin, regulation17ValidProviderApplication,
    Regulation17FilingJoinCompliant, Regulation17Compliant,
    Regulation17FilingIdentityLinked, regulation15ClerkHandAuthority,
    Regulation32Compliant, Regulation32AuthorityCompliant,
    Regulation32ReturnCompliant, Regulation32ElectronicCompliant,
    Regulation32NonServiceCompliant, Regulation32AmendedDocumentCompliant,
    IsRegulation32HandServiceActor, regulation11To32ValidInPersonJoin]

/-- Form 22's relief must be the same extension/cancellation application
that the court is deciding. -/
def regulation19WrongUnderlyingApplication : Regulation19To32ServiceJoin :=
  { regulation19To32ValidInPersonJoin with
      outcome := {
        regulation19ValidProviderOutcome with
        requestedRelief := .cancellation
      } }

example : ¬ Regulation19To32ServiceJoinCompliant
    regulation19WrongUnderlyingApplication := by
  simp [Regulation19To32ServiceJoinCompliant, Regulation19Compliant,
    Regulation19To32IdentityLinked, regulation19WrongUnderlyingApplication,
    regulation19To32ValidInPersonJoin, regulation19ValidProviderOutcome,
    regulation17ValidExtensionJoin, regulation17ValidProviderApplication,
    Regulation17FilingJoinCompliant, Regulation17Compliant,
    Regulation17FilingIdentityLinked, regulation15ClerkHandAuthority,
    Regulation32Compliant, Regulation32AuthorityCompliant,
    Regulation32ReturnCompliant, Regulation32ElectronicCompliant,
    Regulation32NonServiceCompliant, Regulation32AmendedDocumentCompliant,
    IsRegulation32HandServiceActor, regulation11To32ValidInPersonJoin]


/-! ## Regulation 20 — Form 23 service and Form 24 challenge filing -/

def regulation20ValidRemovalChallenge : Regulation20RemovalAndChallenge :=
  { removalOrderCorrespondsSubstantiallyWithForm23 := True
    clerkServesProviderElectronically := True
    serviceImmediate := True
    serviceNoLaterThanOneHourAfterOrder := True
    providerChallengeMade := True
    providerChallengeAffidavitCorrespondsWithForm24 := True
    providerChallengeWithin14DaysAfterService := True
    providerChallengeServedOnClerkByHandOrElectronically := True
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
    clerkServesVariationOrSetAsideOrderOnProvider := False }

def regulation20ValidRemovalOrderJoin : Regulation20RemovalOrderTo32ServiceJoin :=
  { removalOrder := regulation20ValidRemovalChallenge
    hoursFromOrderToService := 1
    authority := {
      regulation11To32ValidElectronicJoin.authority with
      actor := .clerkOfCourt
      serviceMode := .electronic
      specialHandServiceDocument := False
      otherwiseSpecifiedByActOrRegulations := False
      clerkServesByCertifiedCopyOrElectronicService := True
      partyRequiringServiceBearsServiceCosts := True
    }
    serviceReturn := regulation11To32ValidElectronicJoin.serviceReturn
    electronicProof := regulation11To32ValidElectronicJoin.electronicProof
    nonServiceAndAlternative := regulation11To32ValidElectronicJoin.nonServiceAndAlternative
    amendedDocument := regulation11To32ValidElectronicJoin.amendedDocument
    identityLink := {
      serviceEventIdentity := 800
      orderServiceEventIdentity := 800
      serviceReturnEventIdentity := 800
      electronicProofServiceEventIdentity := some 800
      courtIdentifiedClerkIdentity := 80
      serviceActorIdentity := 80
      caseReferenceInOrder := "DVA-2026-020"
      caseReferenceInReturn := "DVA-2026-020"
      caseReferenceInCapture := "DVA-2026-020"
      removalOrderIdentity := 2301
      removalOrderIdentityInReturn := 2301
      removalOrderIdentityInCapture := 2301
      providerIdentityInOrder := 501
      intendedProviderIdentityInReturn := 501
      actualPersonServedIdentity := 501
    } }

example : Regulation20RemovalOrderTo32ServiceJoinCompliant
    regulation20ValidRemovalOrderJoin := by
  simp [Regulation20RemovalOrderTo32ServiceJoinCompliant,
    Regulation20RemovalOrderIdentityLinked, regulation20ValidRemovalOrderJoin,
    regulation20ValidRemovalChallenge, GoodCauseAssessment.CourtDetermined, Regulation20Compliant,
    regulation11To32ValidElectronicJoin, regulation11To32ValidInPersonJoin, Regulation32Compliant,
    Regulation32AuthorityCompliant, Regulation32ReturnCompliant,
    Regulation32ElectronicCompliant, Regulation32NonServiceCompliant,
    Regulation32AmendedDocumentCompliant]


/-- Form 23 service at two hours is outside Regulation 20(2)'s one-hour
maximum even where the other service and return facts are satisfied. -/
def regulation20LateRemovalOrderService : Regulation20RemovalOrderTo32ServiceJoin :=
  { regulation20ValidRemovalOrderJoin with hoursFromOrderToService := 2 }

example : ¬ Regulation20RemovalOrderTo32ServiceJoinCompliant
    regulation20LateRemovalOrderService := by
  simp [Regulation20RemovalOrderTo32ServiceJoinCompliant,
    Regulation20RemovalOrderIdentityLinked, regulation20LateRemovalOrderService,
    regulation20ValidRemovalOrderJoin, regulation20ValidRemovalChallenge,
    GoodCauseAssessment.CourtDetermined, Regulation20Compliant,
    regulation11To32ValidElectronicJoin, regulation11To32ValidInPersonJoin,
    Regulation32Compliant, Regulation32AuthorityCompliant,
    Regulation32ReturnCompliant, Regulation32ElectronicCompliant,
    Regulation32NonServiceCompliant, Regulation32AmendedDocumentCompliant]

def regulation20WrongRemovalOrderProvider : Regulation20RemovalOrderTo32ServiceJoin :=
  { regulation20ValidRemovalOrderJoin with
      identityLink := {
        regulation20ValidRemovalOrderJoin.identityLink with
        actualPersonServedIdentity := 999
      } }

example : ¬ Regulation20RemovalOrderTo32ServiceJoinCompliant
    regulation20WrongRemovalOrderProvider := by
  simp [Regulation20RemovalOrderTo32ServiceJoinCompliant,
    Regulation20RemovalOrderIdentityLinked, regulation20WrongRemovalOrderProvider,
    regulation20ValidRemovalOrderJoin, regulation20ValidRemovalChallenge,
    GoodCauseAssessment.CourtDetermined, Regulation20Compliant, regulation11To32ValidElectronicJoin,
    Regulation32Compliant, Regulation32AuthorityCompliant,
    Regulation32ReturnCompliant, Regulation32ElectronicCompliant,
    Regulation32NonServiceCompliant, Regulation32AmendedDocumentCompliant]

def regulation20ValidChallengeFiling : Regulation20ChallengeFilingJoin :=
  { removalOrder := regulation20ValidRemovalChallenge
    daysFromRemovalOrderService := 14
    channel := .byHand
    identityLink := {
      caseReferenceInRemovalOrder := "DVA-2026-020"
      caseReferenceInChallenge := "DVA-2026-020"
      providerIdentityInRemovalOrder := 501
      providerIdentityInChallenge := 501
      removalOrderIdentity := 2301
      removalOrderIdentityInChallenge := 2301
      challengeIdentity := 2401
      challengeIdentityInCourtFile := 2401
    } }

example : Regulation20ChallengeFilingJoinCompliant
    regulation20ValidChallengeFiling := by
  simp [Regulation20ChallengeFilingJoinCompliant,
    Regulation20ChallengeFilingIdentityLinked, regulation20ValidChallengeFiling,
    regulation20ValidRemovalChallenge, GoodCauseAssessment.CourtDetermined,
    Regulation20Compliant]

def regulation20WrongChallengeOrderIdentity : Regulation20ChallengeFilingJoin :=
  { regulation20ValidChallengeFiling with
      identityLink := {
        regulation20ValidChallengeFiling.identityLink with
        removalOrderIdentityInChallenge := 999
      } }

example : ¬ Regulation20ChallengeFilingJoinCompliant
    regulation20WrongChallengeOrderIdentity := by
  simp [Regulation20ChallengeFilingJoinCompliant,
    Regulation20ChallengeFilingIdentityLinked, regulation20WrongChallengeOrderIdentity,
    regulation20ValidChallengeFiling, regulation20ValidRemovalChallenge,
    GoodCauseAssessment.CourtDetermined, Regulation20Compliant]



/-- A Form 24 challenge filed on day 15 is outside the fourteen-day
period following service of Form 23. -/
def regulation20LateChallengeFiling : Regulation20ChallengeFilingJoin :=
  { regulation20ValidChallengeFiling with daysFromRemovalOrderService := 15 }

example : ¬ Regulation20ChallengeFilingJoinCompliant
    regulation20LateChallengeFiling := by
  simp [Regulation20ChallengeFilingJoinCompliant,
    Regulation20ChallengeFilingIdentityLinked, regulation20LateChallengeFiling,
    regulation20ValidChallengeFiling, regulation20ValidRemovalChallenge,
    GoodCauseAssessment.CourtDetermined, Regulation20Compliant]


/-! ## Regulation 20 — Form 25/26 additional evidence and Form 27 outcome service -/

def regulation20AdditionalEvidenceRequested : Regulation20RemovalAndChallenge :=
  { regulation20ValidRemovalChallenge with
      courtRequestsAdditionalEvidence := True
      additionalEvidenceRequestCorrespondsWithForm25 := True
      additionalEvidenceRequestServedOnProviderByHandOrElectronically := True
      providerAdditionalEvidenceAffidavitCorrespondsWithForm26 := True
      providerAdditionalEvidenceSubmittedByHandOrElectronically := True }

def regulation20ValidAdditionalEvidenceDetails : Regulation20AdditionalEvidenceDetails :=
  { requestCorrespondsWithForm25 := True
    requestIdentifiesApplicationAndDirection := True
    requestIdentifiesProviderAndCourtContactChannels := True
    requestStatesAdditionalEvidenceSought := True
    requestSpecifiesAffidavitFilingDeadline := True
    requestIdentifiesCourtDirectedClerkAndServiceAddress := True
    providerAffidavitCorrespondsWithForm26 := True
    providerAffidavitIdentifiesApplicationAndDirection := True
    providerAffidavitIdentifiesClerkAndProviderDeponent := True
    providerAffidavitRespondsToRequestedEvidence := True
    providerAffidavitProperlySwornOrAffirmed := True
    providerAffidavitSubmittedBySpecifiedDeadline := True }

def regulation20ValidAdditionalEvidenceJoin : Regulation20AdditionalEvidenceTo32ServiceJoin :=
  { removalChallenge := regulation20AdditionalEvidenceRequested
    details := regulation20ValidAdditionalEvidenceDetails
    serviceMode := .inPerson
    providerAffidavitChannel := .electronically
    authority := regulation15ClerkHandAuthority
    serviceReturn := regulation11To32ValidInPersonJoin.serviceReturn
    electronicProof := regulation11To32ValidInPersonJoin.electronicProof
    nonServiceAndAlternative := regulation11To32ValidInPersonJoin.nonServiceAndAlternative
    amendedDocument := regulation11To32ValidInPersonJoin.amendedDocument
    identityLink := {
      serviceEventIdentity := 820
      requestServiceEventIdentity := 820
      serviceReturnEventIdentity := 820
      electronicProofServiceEventIdentity := none
      courtIdentifiedClerkIdentity := 82
      serviceActorIdentity := 82
      caseReferenceInRemovalOrder := "DVA-2026-020"
      caseReferenceInChallenge := "DVA-2026-020"
      caseReferenceInRequest := "DVA-2026-020"
      caseReferenceInReturn := "DVA-2026-020"
      caseReferenceInCapture := "DVA-2026-020"
      caseReferenceInProviderAffidavit := "DVA-2026-020"
      caseReferenceInAffidavitCapture := "DVA-2026-020"
      caseReferenceInCourtSubmission := "DVA-2026-020"
      removalOrderIdentity := 2301
      removalOrderIdentityInChallenge := 2301
      removalOrderIdentityInRequest := 2301
      challengeIdentity := 2401
      challengeIdentityInRequest := 2401
      challengeIdentityInAffidavit := 2401
      requestIdentity := 2501
      requestIdentityInReturn := 2501
      requestIdentityInCapture := 2501
      requestIdentityInAffidavit := 2501
      providerIdentityInChallenge := 501
      providerIdentityInRequest := 501
      intendedProviderIdentityInReturn := 501
      providerIdentityInAffidavit := 501
      actualPersonServedIdentity := 501
      providerAffidavitIdentity := 2601
      providerAffidavitIdentityInCapture := 2601
      providerAffidavitIdentityInCourtSubmission := 2601
    } }

example : Regulation20AdditionalEvidenceTo32ServiceJoinCompliant
    regulation20ValidAdditionalEvidenceJoin := by
  simp [Regulation20AdditionalEvidenceTo32ServiceJoinCompliant,
    Regulation20AdditionalEvidenceDetailsCompliant,
    Regulation20AdditionalEvidenceIdentityLinked,
    regulation20ValidAdditionalEvidenceJoin,
    regulation20AdditionalEvidenceRequested,
    regulation20ValidAdditionalEvidenceDetails,
    regulation20ValidRemovalChallenge, GoodCauseAssessment.CourtDetermined,
    Regulation20Compliant, regulation15ClerkHandAuthority,
    regulation11To32ValidInPersonJoin, Regulation32Compliant,
    Regulation32AuthorityCompliant, Regulation32ReturnCompliant,
    Regulation32ElectronicCompliant, Regulation32NonServiceCompliant,
    Regulation32AmendedDocumentCompliant, IsRegulation32HandServiceActor]

def regulation20WrongEvidenceRequestIdentity : Regulation20AdditionalEvidenceTo32ServiceJoin :=
  { regulation20ValidAdditionalEvidenceJoin with
      identityLink := {
        regulation20ValidAdditionalEvidenceJoin.identityLink with
        requestIdentityInAffidavit := 999
      } }

example : ¬ Regulation20AdditionalEvidenceTo32ServiceJoinCompliant
    regulation20WrongEvidenceRequestIdentity := by
  simp [Regulation20AdditionalEvidenceTo32ServiceJoinCompliant,
    Regulation20AdditionalEvidenceDetailsCompliant,
    Regulation20AdditionalEvidenceIdentityLinked,
    regulation20WrongEvidenceRequestIdentity,
    regulation20ValidAdditionalEvidenceJoin,
    regulation20AdditionalEvidenceRequested,
    regulation20ValidAdditionalEvidenceDetails,
    regulation20ValidRemovalChallenge, GoodCauseAssessment.CourtDetermined,
    Regulation20Compliant, regulation15ClerkHandAuthority,
    regulation11To32ValidInPersonJoin, Regulation32Compliant,
    Regulation32AuthorityCompliant, Regulation32ReturnCompliant,
    Regulation32ElectronicCompliant, Regulation32NonServiceCompliant,
    Regulation32AmendedDocumentCompliant, IsRegulation32HandServiceActor]

def regulation20GoodCauseVariationOrder : Regulation20RemovalAndChallenge :=
  { regulation20ValidRemovalChallenge with
      goodCauseAssessment := {
        basis := {
          evidenceSourceIdentified := True
          factsAvailableAtDecision := True
          relevantFactorsConsidered := True
          reasonsRecorded := True }
        decisionMaker := .court
        goodCauseFound := True }
      variationOrSetAsideOrderCorrespondsWithForm27 := True
      clerkServesVariationOrSetAsideOrderOnProvider := True }

def regulation20ValidVariationOrderJoin : Regulation20VariationOrderTo32ServiceJoin :=
  { removalChallenge := regulation20GoodCauseVariationOrder
    serviceMode := .inPerson
    authority := regulation15ClerkHandAuthority
    serviceReturn := regulation11To32ValidInPersonJoin.serviceReturn
    electronicProof := regulation11To32ValidInPersonJoin.electronicProof
    nonServiceAndAlternative := regulation11To32ValidInPersonJoin.nonServiceAndAlternative
    amendedDocument := regulation11To32ValidInPersonJoin.amendedDocument
    identityLink := {
      serviceEventIdentity := 830
      variationOrderServiceEventIdentity := 830
      serviceReturnEventIdentity := 830
      electronicProofServiceEventIdentity := none
      courtIdentifiedClerkIdentity := 83
      serviceActorIdentity := 83
      caseReferenceInChallenge := "DVA-2026-020"
      caseReferenceInVariationOrder := "DVA-2026-020"
      caseReferenceInReturn := "DVA-2026-020"
      caseReferenceInCapture := "DVA-2026-020"
      removalOrderIdentityInChallenge := 2301
      removalOrderIdentityInVariationOrder := 2301
      challengeIdentity := 2401
      challengeIdentityInVariationOrder := 2401
      variationOrderIdentity := 2701
      variationOrderIdentityInReturn := 2701
      variationOrderIdentityInCapture := 2701
      providerIdentityInChallenge := 501
      providerIdentityInVariationOrder := 501
      intendedProviderIdentityInReturn := 501
      actualPersonServedIdentity := 501
    } }

example : Regulation20VariationOrderTo32ServiceJoinCompliant
    regulation20ValidVariationOrderJoin := by
  simp [Regulation20VariationOrderTo32ServiceJoinCompliant,
    Regulation20VariationOrderIdentityLinked,
    regulation20ValidVariationOrderJoin, regulation20GoodCauseVariationOrder,
    regulation20ValidRemovalChallenge, GoodCauseAssessment.CourtDetermined,
    Regulation20Compliant, regulation15ClerkHandAuthority,
    regulation11To32ValidInPersonJoin, Regulation32Compliant,
    Regulation32AuthorityCompliant, Regulation32ReturnCompliant,
    Regulation32ElectronicCompliant, Regulation32NonServiceCompliant,
    Regulation32AmendedDocumentCompliant, IsRegulation32HandServiceActor]

def regulation20WrongVariationOrderProvider : Regulation20VariationOrderTo32ServiceJoin :=
  { regulation20ValidVariationOrderJoin with
      identityLink := {
        regulation20ValidVariationOrderJoin.identityLink with
        actualPersonServedIdentity := 999
      } }

example : ¬ Regulation20VariationOrderTo32ServiceJoinCompliant
    regulation20WrongVariationOrderProvider := by
  simp [Regulation20VariationOrderTo32ServiceJoinCompliant,
    Regulation20VariationOrderIdentityLinked,
    regulation20WrongVariationOrderProvider, regulation20ValidVariationOrderJoin,
    regulation20GoodCauseVariationOrder, regulation20ValidRemovalChallenge,
    GoodCauseAssessment.CourtDetermined, Regulation20Compliant,
    regulation15ClerkHandAuthority, regulation11To32ValidInPersonJoin,
    Regulation32Compliant, Regulation32AuthorityCompliant,
    Regulation32ReturnCompliant, Regulation32ElectronicCompliant,
    Regulation32NonServiceCompliant, Regulation32AmendedDocumentCompliant,
    IsRegulation32HandServiceActor]


/-! ## Regulations 21–22 — provider-list governance and tariff refund -/

def regulation21ValidProviderList : Regulation21ProviderList :=
  { providerParticularsChanged := True
    providerNotifiesCommunicationsDGInWritingOfChangedParticulars := True
    providerListAvailableOnCommunicationsDepartmentInternalWebsite := True
    communicationsDGEmailsOrHandDeliversListToJusticeDG := True }

def regulation21ValidProviderListJoin : Regulation21ProviderListJoin :=
  { providerList := regulation21ValidProviderList
    actProviderList := {
      directorGeneralCompilesAndMaintainsList := True
      providerNameAndPhysicalPostalAddressesRecorded := True
      emailAddressRecorded := True
      telephoneAndFacsimileRecorded := True
      responsiblePersonsRecorded := True
      providerNotifiesChangesWithoutUndueDelay := True
      directorGeneralMakesListAvailableToAllCourtsWithoutUndueDelay := True
    }
    distributionMode := .email
    identityLink := {
      providerIdentity := 501
      providerIdentityInChangeNotice := 501
      changedParticularsIdentity := 210
      changedParticularsIdentityInNotice := 210
      listIdentity := 211
      listIdentityOnDepartmentWebsite := 211
      listIdentityDeliveredToJustice := 211
      listVersionIdentity := 4
      listVersionOnDepartmentWebsite := 4
      listVersionDeliveredToJustice := 4
      communicationsDGIdentity := 70
      changeNoticeRecipientDGIdentity := 70
      justiceDGRecipientIdentity := 71
      justiceDGTargetIdentity := 71
      amendmentIdentity := 212
      amendmentIdentityInPublishedList := 212
    } }

example : Regulation21ProviderListJoinCompliant
    regulation21ValidProviderListJoin := by
  simp [Regulation21ProviderListJoinCompliant,
    Regulation21ProviderListIdentityLinked, Regulation21Compliant,
    Section5BProviderListCompliant, regulation21ValidProviderListJoin, regulation21ValidProviderList]

def regulation21WrongProviderChangeNotice : Regulation21ProviderListJoin :=
  { regulation21ValidProviderListJoin with
      identityLink := {
        regulation21ValidProviderListJoin.identityLink with
        providerIdentityInChangeNotice := 999
      } }

example : ¬ Regulation21ProviderListJoinCompliant
    regulation21WrongProviderChangeNotice := by
  simp [Regulation21ProviderListJoinCompliant,
    Regulation21ProviderListIdentityLinked, Regulation21Compliant,
    Section5BProviderListCompliant, regulation21WrongProviderChangeNotice, regulation21ValidProviderListJoin,
    regulation21ValidProviderList]

def regulation21WrongJusticeDGRecipient : Regulation21ProviderListJoin :=
  { regulation21ValidProviderListJoin with
      identityLink := {
        regulation21ValidProviderListJoin.identityLink with
        justiceDGTargetIdentity := 999
      } }

example : ¬ Regulation21ProviderListJoinCompliant
    regulation21WrongJusticeDGRecipient := by
  simp [Regulation21ProviderListJoinCompliant,
    Regulation21ProviderListIdentityLinked, Regulation21Compliant,
    Section5BProviderListCompliant, regulation21WrongJusticeDGRecipient, regulation21ValidProviderListJoin,
    regulation21ValidProviderList]

/-- The Communications DG and Justice DG are distinct statutory recipients;
the list workflow must not collapse their identities. -/
example :
    regulation21ValidProviderListJoin.identityLink.communicationsDGIdentity ≠
      regulation21ValidProviderListJoin.identityLink.justiceDGRecipientIdentity ∧
    Regulation21ProviderListJoinCompliant regulation21ValidProviderListJoin := by
  constructor
  · decide
  · simp [Regulation21ProviderListJoinCompliant,
      Regulation21ProviderListIdentityLinked, Regulation21Compliant,
      Section5BProviderListCompliant, regulation21ValidProviderListJoin,
      regulation21ValidProviderList]

def regulation21IncompleteCourtAvailability : Regulation21ProviderListJoin :=
  { regulation21ValidProviderListJoin with
      actProviderList := {
        regulation21ValidProviderListJoin.actProviderList with
        directorGeneralMakesListAvailableToAllCourtsWithoutUndueDelay := False
      } }

example : ¬ Regulation21ProviderListJoinCompliant
    regulation21IncompleteCourtAvailability := by
  simp [Regulation21ProviderListJoinCompliant,
    Regulation21ProviderListIdentityLinked, Regulation21Compliant,
    Section5BProviderListCompliant, regulation21IncompleteCourtAvailability,
    regulation21ValidProviderListJoin, regulation21ValidProviderList]



def regulation22ValidRefundJoin : Regulation22RefundOrderJoin :=
  { refund := {
      refundOrderMade := True
      refundOrderCorrespondsSubstantiallyWithForm28 := True }
    details := {
      orderCorrespondsSubstantiallyWithForm28 := True
      courtAndDateRecorded := True
      statePaymentOrderDateRecorded := True
      stateWasOrderedToPay := True
      stateCostsWerePaid := True
      caseReferenceInOrder := "DVA-2026-022"
      caseReferenceInStatePayment := "DVA-2026-022"
      applicationIdentityInOrder := 2201
      applicationIdentityInStatePayment := 2201
      statePaymentIdentity := 2801
      statePaymentIdentityInOrder := 2801
      statePaymentOrderIdentity := 2802
      statePaymentOrderIdentityInRefundOrder := 2802
      providerIdentityInStatePayment := 501
      providerIdentityInPaymentRecord := 501
      statePaidAmountCents := 15000
      refundAmountCents := 15000
      refundDecision := .refundToComplainant
      refundRecipientIdentityInOrder := 100
      complainantIdentityInMatter := 100
      representativeIdentityInMatter := 101
      respondentIdentityInMatter := 200
    } }

example : Regulation22RefundOrderJoinCompliant regulation22ValidRefundJoin := by
  simp [Regulation22RefundOrderJoinCompliant, Regulation22Compliant,
    Regulation22RefundOrderDetailsCompliant, regulation22ValidRefundJoin]

def regulation22WrongRefundAmount : Regulation22RefundOrderJoin :=
  { regulation22ValidRefundJoin with
      details := {
        regulation22ValidRefundJoin.details with
        refundAmountCents := 14999
      } }

example : ¬ Regulation22RefundOrderJoinCompliant
    regulation22WrongRefundAmount := by
  simp [Regulation22RefundOrderJoinCompliant, Regulation22Compliant,
    Regulation22RefundOrderDetailsCompliant, regulation22WrongRefundAmount,
    regulation22ValidRefundJoin]

def regulation22WrongRefundRecipient : Regulation22RefundOrderJoin :=
  { regulation22ValidRefundJoin with
      details := {
        regulation22ValidRefundJoin.details with
        refundRecipientIdentityInOrder := 999
      } }

example : ¬ Regulation22RefundOrderJoinCompliant
    regulation22WrongRefundRecipient := by
  simp [Regulation22RefundOrderJoinCompliant, Regulation22Compliant,
    Regulation22RefundOrderDetailsCompliant, regulation22WrongRefundRecipient,
    regulation22ValidRefundJoin]

def regulation22RefundToRepresentative : Regulation22RefundOrderJoin :=
  { regulation22ValidRefundJoin with
      details := {
        regulation22ValidRefundJoin.details with
        refundDecision := .refundToRepresentative
        refundRecipientIdentityInOrder := 101
      } }

example : Regulation22RefundOrderJoinCompliant
    regulation22RefundToRepresentative := by
  simp [Regulation22RefundOrderJoinCompliant, Regulation22Compliant,
    Regulation22RefundOrderDetailsCompliant, regulation22RefundToRepresentative,
    regulation22ValidRefundJoin]

def regulation22RefundToRespondent : Regulation22RefundOrderJoin :=
  { regulation22ValidRefundJoin with
      details := {
        regulation22ValidRefundJoin.details with
        refundDecision := .refundToRespondent
        refundRecipientIdentityInOrder := 200
      } }

example : Regulation22RefundOrderJoinCompliant
    regulation22RefundToRespondent := by
  simp [Regulation22RefundOrderJoinCompliant, Regulation22Compliant,
    Regulation22RefundOrderDetailsCompliant, regulation22RefundToRespondent,
    regulation22ValidRefundJoin]

def regulation22NoRefundToState : Regulation22RefundOrderJoin :=
  { regulation22ValidRefundJoin with
      details := {
        regulation22ValidRefundJoin.details with
        refundDecision := .noRefundToState
        refundAmountCents := 0
      } }

example : Regulation22RefundOrderJoinCompliant regulation22NoRefundToState := by
  simp [Regulation22RefundOrderJoinCompliant, Regulation22Compliant,
    Regulation22RefundOrderDetailsCompliant, regulation22NoRefundToState,
    regulation22ValidRefundJoin]

def regulation22UnpaidStateCosts : Regulation22RefundOrderJoin :=
  { regulation22ValidRefundJoin with
      details := {
        regulation22ValidRefundJoin.details with
        stateCostsWerePaid := False
      } }

example : ¬ Regulation22RefundOrderJoinCompliant
    regulation22UnpaidStateCosts := by
  simp [Regulation22RefundOrderJoinCompliant, Regulation22Compliant,
    Regulation22RefundOrderDetailsCompliant, regulation22UnpaidStateCosts,
    regulation22ValidRefundJoin]

def regulation22WrongPriorPaymentOrder : Regulation22RefundOrderJoin :=
  { regulation22ValidRefundJoin with
      details := {
        regulation22ValidRefundJoin.details with
        statePaymentOrderIdentityInRefundOrder := 999
      } }

example : ¬ Regulation22RefundOrderJoinCompliant
    regulation22WrongPriorPaymentOrder := by
  simp [Regulation22RefundOrderJoinCompliant, Regulation22Compliant,
    Regulation22RefundOrderDetailsCompliant, regulation22WrongPriorPaymentOrder,
    regulation22ValidRefundJoin]


/-! ## Regulation 23 final-order and Regulation 32 service regressions -/

def regulation23ValidInterimOrder : Regulation23FinalProtectionOrder :=
  { interimOrderWasIssued := True
    issuedUnderCriminalProcedureActSection60_12 := False
    finalOrderForm29CorrespondsSubstantially := True
    finalOrderForm30CorrespondsSubstantially := False
    criminalCourtOrderDealtWithAsActOrder := False
    criminalCourtRecordSubmittedToProtectionOrderClerk := False
    originalFinalOrderServedOnRespondent := True
    certifiedFinalOrderCopyServedOnComplainant := True
    originalWarrantServedOnComplainant := True }

example : Regulation23Compliant regulation23ValidInterimOrder := by
  unfold Regulation23Compliant regulation23ValidInterimOrder
  decide

def regulation23ValidNoInterimOrder : Regulation23FinalProtectionOrder :=
  { regulation23ValidInterimOrder with
      interimOrderWasIssued := False
      finalOrderForm29CorrespondsSubstantially := False
      finalOrderForm30CorrespondsSubstantially := True }

example : Regulation23Compliant regulation23ValidNoInterimOrder := by
  unfold Regulation23Compliant regulation23ValidNoInterimOrder
    regulation23ValidInterimOrder
  decide

def regulation23ValidCriminalCourtOrder : Regulation23FinalProtectionOrder :=
  { regulation23ValidInterimOrder with
      issuedUnderCriminalProcedureActSection60_12 := True
      finalOrderForm29CorrespondsSubstantially := False
      finalOrderForm30CorrespondsSubstantially := True
      criminalCourtOrderDealtWithAsActOrder := True
      criminalCourtRecordSubmittedToProtectionOrderClerk := True }

example : Regulation23Compliant regulation23ValidCriminalCourtOrder := by
  unfold Regulation23Compliant regulation23ValidCriminalCourtOrder
    regulation23ValidInterimOrder
  decide

def regulation23WrongFormForNoInterim : Regulation23FinalProtectionOrder :=
  { regulation23ValidNoInterimOrder with
      finalOrderForm30CorrespondsSubstantially := False }

example : ¬ Regulation23Compliant regulation23WrongFormForNoInterim := by
  unfold Regulation23Compliant regulation23WrongFormForNoInterim
    regulation23ValidNoInterimOrder regulation23ValidInterimOrder
  decide

def regulation23WrongFormForInterim : Regulation23FinalProtectionOrder :=
  { regulation23ValidInterimOrder with
      finalOrderForm29CorrespondsSubstantially := False }

example : ¬ Regulation23Compliant regulation23WrongFormForInterim := by
  unfold Regulation23Compliant regulation23WrongFormForInterim
    regulation23ValidInterimOrder
  decide

def regulation23InterimWrongForm30 : Regulation23FinalProtectionOrder :=
  { regulation23ValidInterimOrder with
      finalOrderForm30CorrespondsSubstantially := True }

example : ¬ Regulation23Compliant regulation23InterimWrongForm30 := by
  unfold Regulation23Compliant regulation23InterimWrongForm30
    regulation23ValidInterimOrder
  decide

def regulation23NoInterimWrongForm29 : Regulation23FinalProtectionOrder :=
  { regulation23ValidNoInterimOrder with
      finalOrderForm29CorrespondsSubstantially := True }

example : ¬ Regulation23Compliant regulation23NoInterimWrongForm29 := by
  unfold Regulation23Compliant regulation23NoInterimWrongForm29
    regulation23ValidNoInterimOrder regulation23ValidInterimOrder
  decide

def regulation23WrongCriminalRecordTransfer : Regulation23FinalProtectionOrder :=
  { regulation23ValidCriminalCourtOrder with
      criminalCourtRecordSubmittedToProtectionOrderClerk := False }

example : ¬ Regulation23Compliant regulation23WrongCriminalRecordTransfer := by
  unfold Regulation23Compliant regulation23WrongCriminalRecordTransfer
    regulation23ValidCriminalCourtOrder regulation23ValidInterimOrder
  decide

def regulation23WrongCriminalCourtTreatment : Regulation23FinalProtectionOrder :=
  { regulation23ValidCriminalCourtOrder with
      criminalCourtOrderDealtWithAsActOrder := False }

example : ¬ Regulation23Compliant regulation23WrongCriminalCourtTreatment := by
  unfold Regulation23Compliant regulation23WrongCriminalCourtTreatment
    regulation23ValidCriminalCourtOrder regulation23ValidInterimOrder
  decide

def regulation23RespondentJoin : Regulation23RespondentTo32ServiceJoin :=
  { finalOrder := regulation23ValidInterimOrder
    respondentWasPresentAtCourt := False
    authority := {
      regulation11To32ValidInPersonJoin.authority with
      certifiedCopyHandedToPersonServed := False
    }
    serviceReturn := regulation11To32ValidInPersonJoin.serviceReturn
    electronicProof := regulation11To32ValidInPersonJoin.electronicProof
    nonServiceAndAlternative := regulation11To32ValidInPersonJoin.nonServiceAndAlternative
    amendedDocument := regulation11To32ValidInPersonJoin.amendedDocument
    identityLink := {
      serviceEventIdentity := 2301
      returnEventIdentity := 2301
      finalOrderIdentityInOrder := 230
      finalOrderIdentityInServiceEvent := 230
      caseReferenceInOrder := "DVA-23-001"
      caseReferenceInReturn := "DVA-23-001"
      respondentIdentityInOrder := 200
      intendedRespondentIdentityInReturn := 200
      actualPersonServedIdentity := 200
    } }

def regulation23ComplainantJoin : Regulation23ComplainantTo32ServiceJoin :=
  { finalOrder := regulation23ValidInterimOrder
    authority := {
      regulation11To32ValidInPersonJoin.authority with
      actor := .clerkOfCourt
      specialHandServiceDocument := False
      otherwiseSpecifiedByActOrRegulations := False
      clerkServesByCertifiedCopyOrElectronicService := True
      certifiedCopyHandedToPersonServed := True
    }
    serviceReturn := regulation11To32ValidInPersonJoin.serviceReturn
    electronicProof := regulation11To32ValidInPersonJoin.electronicProof
    nonServiceAndAlternative := regulation11To32ValidInPersonJoin.nonServiceAndAlternative
    amendedDocument := regulation11To32ValidInPersonJoin.amendedDocument
    identityLink := {
      serviceEventIdentity := 2302
      returnEventIdentity := 2302
      finalOrderIdentityInOrder := 230
      finalOrderIdentityInServiceBundle := 230
      warrantIdentityInWarrantRecord := 231
      warrantIdentityInServiceBundle := 231
      caseReferenceInOrder := "DVA-23-001"
      caseReferenceInReturn := "DVA-23-001"
      complainantIdentityInOrder := 100
      complainantIdentityInServiceBundle := 100
      complainantIdentityInReturn := 100
      actualPersonServedIdentity := 100
    } }

example : Regulation23To32ServiceBundleCompliant
    regulation23RespondentJoin regulation23ComplainantJoin := by
  simp [Regulation23To32ServiceBundleCompliant,
    Regulation23RespondentTo32ServiceJoinCompliant,
    Regulation23RespondentServiceIdentityLinked,
    Regulation23ComplainantTo32ServiceJoinCompliant,
    Regulation23ComplainantServiceIdentityLinked,
    Regulation23Compliant, Regulation32ReturnCompliant,
    Regulation32ElectronicCompliant, Regulation32NonServiceCompliant,
    Regulation32AmendedDocumentCompliant, Regulation32Compliant,
    Regulation32AuthorityCompliant, IsRegulation32HandServiceActor,
    regulation23RespondentJoin, regulation23ComplainantJoin,
    regulation23ValidInterimOrder, regulation11To32ValidInPersonJoin]

def regulation23WrongRespondentIdentity : Regulation23RespondentTo32ServiceJoin :=
  { regulation23RespondentJoin with
      identityLink := {
        regulation23RespondentJoin.identityLink with
        intendedRespondentIdentityInReturn := 999
      } }

example : ¬ Regulation23RespondentTo32ServiceJoinCompliant
    regulation23WrongRespondentIdentity := by
  simp [Regulation23RespondentTo32ServiceJoinCompliant,
    Regulation23RespondentServiceIdentityLinked, Regulation23Compliant,
    Regulation32ReturnCompliant, Regulation32ElectronicCompliant,
    Regulation32NonServiceCompliant, Regulation32AmendedDocumentCompliant,
    regulation23WrongRespondentIdentity, regulation23RespondentJoin,
    regulation23ValidInterimOrder, regulation11To32ValidInPersonJoin]

def regulation23WrongRespondentActorWhenAbsent : Regulation23RespondentTo32ServiceJoin :=
  { regulation23RespondentJoin with
      authority := {
        regulation23RespondentJoin.authority with
        actor := .otherActorAuthorisedByActOrRegulations
      } }

example : ¬ Regulation23RespondentTo32ServiceJoinCompliant
    regulation23WrongRespondentActorWhenAbsent := by
  simp [Regulation23RespondentTo32ServiceJoinCompliant,
    Regulation23RespondentServiceIdentityLinked, Regulation23Compliant,
    Regulation32ReturnCompliant, Regulation32ElectronicCompliant,
    Regulation32NonServiceCompliant, Regulation32AmendedDocumentCompliant,
    IsRegulation32HandServiceActor, regulation23WrongRespondentActorWhenAbsent,
    regulation23RespondentJoin, regulation23ValidInterimOrder,
    regulation11To32ValidInPersonJoin]

def regulation23WrongComplainantWarrant : Regulation23ComplainantTo32ServiceJoin :=
  { regulation23ComplainantJoin with
      identityLink := {
        regulation23ComplainantJoin.identityLink with
        warrantIdentityInServiceBundle := 999
      } }

example : ¬ Regulation23ComplainantTo32ServiceJoinCompliant
    regulation23WrongComplainantWarrant := by
  simp [Regulation23ComplainantTo32ServiceJoinCompliant,
    Regulation23ComplainantServiceIdentityLinked, Regulation23Compliant,
    Regulation32Compliant, Regulation32AuthorityCompliant,
    Regulation32ReturnCompliant, Regulation32ElectronicCompliant,
    Regulation32NonServiceCompliant, Regulation32AmendedDocumentCompliant,
    regulation23WrongComplainantWarrant, regulation23ComplainantJoin,
    regulation23ValidInterimOrder, regulation11To32ValidInPersonJoin,
    IsRegulation32HandServiceActor]



/-! ## Regulation 23 Regulation 32 non-service and alternative-service regressions -/

def regulation23ValidAlternativeNonServiceReturn : Regulation32ServiceReturn :=
  { regulation11To32ValidInPersonJoin.serviceReturn with
      serviceOccurred := False
      returnOfServiceFiledByHandOrElectronically := True
      serviceDateAndTimeRecorded := False
      emailPhysicalAddressOrSocialMediaDestinationRecorded := False
      serviceWasByHand := True
      fullNamesAndAgeOfPersonServedRecorded := False
      personServedWasNotIntendedRecipient := False
      relationshipToIntendedRecipientRecorded := False
      nonServiceOccurred := True
      returnOfNonServiceStatesReason := True
      returnOfNonServiceStatesAttemptsMade := True
      returnFiledAsSoonAsPossible := True
      returnFiledWithin24HoursOfServiceOrAttempt := True }

def regulation23ValidAlternativeNonServiceFacts : Regulation32NonServiceAndAlternative :=
  { regulation11To32ValidInPersonJoin.nonServiceAndAlternative with
      personCannotBeServedByAnyPermittedMeans := True
      clerkImmediatelyNotifiesPersonRequiringServiceForSubstitutedService := True
      alternativeServiceRequested := True
      requestCorrespondsSubstantiallyWithForm41 := True
      proposedServiceLikelihoodAssessment := {
        basis := {
          evidenceSourceIdentified := False
          factsAvailableAtDecision := False
          relevantFactorsConsidered := False
          reasonsRecorded := False
        }
        decisionMaker := .serviceRequester
        harmOrEventLikely := True
      }
      courtAuthorisesAlternativeService := True
      courtOrderCorrespondsSubstantiallyWithForm42 := True }

def regulation23ValidRespondentAlternativeService : Regulation23AlternativeServiceJoin :=
  { finalOrder := regulation23ValidInterimOrder
    bundleKind := .respondentOriginalFinalOrder
    respondentWasPresentAtCourt := False
    initialServiceAuthority := regulation11To32ValidInPersonJoin.authority
    nonServiceReturn := regulation23ValidAlternativeNonServiceReturn
    nonServiceAndAlternative := regulation23ValidAlternativeNonServiceFacts
    identityLink := {
      serviceEventIdentity := 2303
      returnEventIdentity := 2303
      finalOrderIdentityInOrder := 230
      finalOrderIdentityInAlternativeRequest := 230
      caseReferenceInOrder := "DVA-23-001"
      caseReferenceInReturn := "DVA-23-001"
      intendedRecipientIdentityInOrder := 200
      intendedRecipientIdentityInReturn := 200
      intendedRecipientIdentityInForm41 := 200
      serviceRequesterIdentityInRecord := 100
      serviceRequesterIdentityInNotification := 100
      serviceRequesterIdentityInForm41 := 100
      alternativeRequestIdentity := 2341
      alternativeRequestIdentityInForm41 := 2341
      alternativeOrderIdentity := 2342
      alternativeOrderIdentityInForm42 := 2342
    } }

example : Regulation23AlternativeServiceJoinCompliant
    regulation23ValidRespondentAlternativeService := by
  simp [Regulation23AlternativeServiceJoinCompliant,
    Regulation23AlternativeServiceIdentityLinked,
    Regulation23Compliant, Regulation32ReturnCompliant,
    Regulation32NonServiceCompliant, LikelihoodAssessment.ServiceRequesterDetermined,
    IsRegulation32HandServiceActor,
    regulation23ValidRespondentAlternativeService,
    regulation23ValidAlternativeNonServiceReturn,
    regulation23ValidAlternativeNonServiceFacts,
    regulation23ValidInterimOrder, regulation11To32ValidInPersonJoin]

def regulation23AlternativeWrongForm41Identity : Regulation23AlternativeServiceJoin :=
  { regulation23ValidRespondentAlternativeService with
      identityLink := {
        regulation23ValidRespondentAlternativeService.identityLink with
        alternativeRequestIdentityInForm41 := 999
      } }

example : ¬ Regulation23AlternativeServiceJoinCompliant
    regulation23AlternativeWrongForm41Identity := by
  simp [Regulation23AlternativeServiceJoinCompliant,
    Regulation23AlternativeServiceIdentityLinked, Regulation23Compliant,
    Regulation32ReturnCompliant, Regulation32NonServiceCompliant,
    IsRegulation32HandServiceActor, regulation23AlternativeWrongForm41Identity,
    regulation23ValidRespondentAlternativeService,
    regulation23ValidAlternativeNonServiceReturn,
    regulation23ValidAlternativeNonServiceFacts,
    regulation23ValidInterimOrder, regulation11To32ValidInPersonJoin]

def regulation23AlternativeWrongServiceRequester : Regulation23AlternativeServiceJoin :=
  { regulation23ValidRespondentAlternativeService with
      identityLink := {
        regulation23ValidRespondentAlternativeService.identityLink with
        serviceRequesterIdentityInForm41 := 999
      } }

example : ¬ Regulation23AlternativeServiceJoinCompliant
    regulation23AlternativeWrongServiceRequester := by
  simp [Regulation23AlternativeServiceJoinCompliant,
    Regulation23AlternativeServiceIdentityLinked, Regulation23Compliant,
    Regulation32ReturnCompliant, Regulation32NonServiceCompliant,
    IsRegulation32HandServiceActor, regulation23AlternativeWrongServiceRequester,
    regulation23ValidRespondentAlternativeService,
    regulation23ValidAlternativeNonServiceReturn,
    regulation23ValidAlternativeNonServiceFacts,
    regulation23ValidInterimOrder, regulation11To32ValidInPersonJoin]

def regulation23AlternativeMissingForm42 : Regulation23AlternativeServiceJoin :=
  { regulation23ValidRespondentAlternativeService with
      nonServiceAndAlternative := {
        regulation23ValidRespondentAlternativeService.nonServiceAndAlternative with
        courtOrderCorrespondsSubstantiallyWithForm42 := False
      } }

example : ¬ Regulation23AlternativeServiceJoinCompliant
    regulation23AlternativeMissingForm42 := by
  simp [Regulation23AlternativeServiceJoinCompliant,
    Regulation23AlternativeServiceIdentityLinked, Regulation23Compliant,
    Regulation32ReturnCompliant, Regulation32NonServiceCompliant,
    IsRegulation32HandServiceActor, regulation23AlternativeMissingForm42,
    regulation23ValidRespondentAlternativeService,
    regulation23ValidAlternativeNonServiceReturn,
    regulation23ValidAlternativeNonServiceFacts,
    regulation23ValidInterimOrder, regulation11To32ValidInPersonJoin]




/-! ## Regulation 24 Form 31/Form 32 conditional service regressions -/

def regulation24NoChange : Regulation24ExtendedDateNotice :=
  { interimOrderExtendedOrDischarged := False
    orderOrDischargeCorrespondsSubstantiallyWithForm31 := False
    interimOrderExtended := False
    extendedDateNoticeCorrespondsSubstantiallyWithForm32 := False
    formsServedOnComplainantAndRespondentByHandOrElectronically := False
    clerkUnableToServeOneOrBothParties := False
    form40NonServiceReturnCompleted := False
    form41AlternativeServiceRequestCompleted := False
    clerkApproachesCourtForAlternativeService := False
    forms40And41CapturedOnICMSAndRepositoryAfterService := False }

example : Regulation24Compliant regulation24NoChange := by
  simp [Regulation24Compliant, Regulation24FormsRequired, regulation24NoChange]

def regulation24DischargeOnly : Regulation24ExtendedDateNotice :=
  { regulation24NoChange with
      interimOrderExtendedOrDischarged := True
      orderOrDischargeCorrespondsSubstantiallyWithForm31 := True
      formsServedOnComplainantAndRespondentByHandOrElectronically := True }

example : Regulation24Compliant regulation24DischargeOnly := by
  simp [Regulation24Compliant, Regulation24FormsRequired,
    regulation24DischargeOnly, regulation24NoChange]

def regulation24Extended : Regulation24ExtendedDateNotice :=
  { regulation24DischargeOnly with
      interimOrderExtended := True
      extendedDateNoticeCorrespondsSubstantiallyWithForm32 := True }

example : Regulation24Compliant regulation24Extended := by
  simp [Regulation24Compliant, Regulation24FormsRequired,
    regulation24Extended, regulation24DischargeOnly, regulation24NoChange]

def regulation24ExtendedWithoutForm31Trigger : Regulation24ExtendedDateNotice :=
  { regulation24Extended with
      interimOrderExtendedOrDischarged := False
      orderOrDischargeCorrespondsSubstantiallyWithForm31 := False }

example : ¬ Regulation24Compliant regulation24ExtendedWithoutForm31Trigger := by
  simp [Regulation24Compliant, Regulation24FormsRequired,
    regulation24ExtendedWithoutForm31Trigger, regulation24Extended,
    regulation24DischargeOnly, regulation24NoChange]

def regulation24ExtendedMissingForm32 : Regulation24ExtendedDateNotice :=
  { regulation24Extended with
      extendedDateNoticeCorrespondsSubstantiallyWithForm32 := False }

example : ¬ Regulation24Compliant regulation24ExtendedMissingForm32 := by
  simp [Regulation24Compliant, Regulation24FormsRequired,
    regulation24ExtendedMissingForm32, regulation24Extended,
    regulation24DischargeOnly, regulation24NoChange]

def regulation24UnableWithoutAnyForm : Regulation24ExtendedDateNotice :=
  { regulation24NoChange with
      clerkUnableToServeOneOrBothParties := True }

example : ¬ Regulation24Compliant regulation24UnableWithoutAnyForm := by
  simp [Regulation24Compliant, Regulation24FormsRequired,
    regulation24UnableWithoutAnyForm, regulation24NoChange]

def regulation24ValidPartyServiceJoin : Regulation24PartyServiceJoin :=
  { notice := regulation24Extended
    recipient := .respondent
    authority := {
      regulation11To32ValidInPersonJoin.authority with
      actor := .clerkOfCourt
      specialHandServiceDocument := False
      otherwiseSpecifiedByActOrRegulations := False
      clerkServesByCertifiedCopyOrElectronicService := True
      certifiedCopyHandedToPersonServed := True
    }
    serviceReturn := regulation11To32ValidInPersonJoin.serviceReturn
    electronicProof := regulation11To32ValidInPersonJoin.electronicProof
    nonServiceAndAlternative := regulation11To32ValidInPersonJoin.nonServiceAndAlternative
    amendedDocument := regulation11To32ValidInPersonJoin.amendedDocument
    identityLink := {
      serviceEventIdentity := 2401
      returnEventIdentity := 2401
      caseReferenceInNotice := "DVA-24-001"
      caseReferenceInReturn := "DVA-24-001"
      interimOrderIdentityInNotice := 240
      interimOrderIdentityInServiceRecord := 240
      form31IdentityInNotice := some 241
      form31IdentityInServiceRecord := some 241
      form32IdentityInNotice := some 242
      form32IdentityInServiceRecord := some 242
      partyIdentityInNotice := 200
      partyIdentityInServiceRecord := 200
      partyIdentityInReturn := 200
      actualPersonServedIdentity := 200
    } }

example : Regulation24PartyServiceJoinCompliant
    regulation24ValidPartyServiceJoin := by
  simp [Regulation24PartyServiceJoinCompliant,
    Regulation24PartyServiceIdentityLinked, Regulation24Compliant,
    Regulation24FormsRequired, Regulation32Compliant,
    Regulation32AuthorityCompliant, Regulation32ReturnCompliant,
    Regulation32ElectronicCompliant, Regulation32NonServiceCompliant,
    Regulation32AmendedDocumentCompliant, IsRegulation32HandServiceActor,
    regulation24ValidPartyServiceJoin, regulation24Extended,
    regulation24DischargeOnly, regulation24NoChange,
    regulation11To32ValidInPersonJoin]

def regulation24ValidComplainantServiceJoin : Regulation24PartyServiceJoin :=
  { regulation24ValidPartyServiceJoin with
      recipient := .complainant
      identityLink := {
        regulation24ValidPartyServiceJoin.identityLink with
        partyIdentityInNotice := 100
        partyIdentityInServiceRecord := 100
        partyIdentityInReturn := 100
        actualPersonServedIdentity := 100
      } }

example : Regulation24PartyServiceJoinCompliant
    regulation24ValidComplainantServiceJoin := by
  simp [Regulation24PartyServiceJoinCompliant,
    Regulation24PartyServiceIdentityLinked, Regulation24Compliant,
    Regulation24FormsRequired, Regulation32Compliant,
    Regulation32AuthorityCompliant, Regulation32ReturnCompliant,
    Regulation32ElectronicCompliant, Regulation32NonServiceCompliant,
    Regulation32AmendedDocumentCompliant, IsRegulation32HandServiceActor,
    regulation24ValidComplainantServiceJoin, regulation24ValidPartyServiceJoin,
    regulation24Extended, regulation24DischargeOnly, regulation24NoChange,
    regulation11To32ValidInPersonJoin]

def regulation24WrongForm32Identity : Regulation24PartyServiceJoin :=
  { regulation24ValidPartyServiceJoin with
      identityLink := {
        regulation24ValidPartyServiceJoin.identityLink with
        form32IdentityInServiceRecord := some 999
      } }

example : ¬ Regulation24PartyServiceJoinCompliant
    regulation24WrongForm32Identity := by
  simp [Regulation24PartyServiceJoinCompliant,
    Regulation24PartyServiceIdentityLinked, Regulation24Compliant,
    Regulation24FormsRequired, Regulation32Compliant,
    Regulation32AuthorityCompliant, Regulation32ReturnCompliant,
    Regulation32ElectronicCompliant, Regulation32NonServiceCompliant,
    Regulation32AmendedDocumentCompliant, IsRegulation32HandServiceActor,
    regulation24WrongForm32Identity, regulation24ValidPartyServiceJoin,
    regulation24Extended, regulation24DischargeOnly, regulation24NoChange,
    regulation11To32ValidInPersonJoin]

def regulation24WrongPartyIdentity : Regulation24PartyServiceJoin :=
  { regulation24ValidPartyServiceJoin with
      identityLink := {
        regulation24ValidPartyServiceJoin.identityLink with
        partyIdentityInReturn := 999
      } }

example : ¬ Regulation24PartyServiceJoinCompliant
    regulation24WrongPartyIdentity := by
  simp [Regulation24PartyServiceJoinCompliant,
    Regulation24PartyServiceIdentityLinked, Regulation24Compliant,
    Regulation24FormsRequired, Regulation32Compliant,
    Regulation32AuthorityCompliant, Regulation32ReturnCompliant,
    Regulation32ElectronicCompliant, Regulation32NonServiceCompliant,
    Regulation32AmendedDocumentCompliant, IsRegulation32HandServiceActor,
    regulation24WrongPartyIdentity, regulation24ValidPartyServiceJoin,
    regulation24Extended, regulation24DischargeOnly, regulation24NoChange,
    regulation11To32ValidInPersonJoin]




/-! ## Regulation 24 non-service and alternative-service regressions -/

def regulation24ValidAlternativeNotice : Regulation24ExtendedDateNotice :=
  { regulation24Extended with
      clerkUnableToServeOneOrBothParties := True
      form40NonServiceReturnCompleted := True
      form41AlternativeServiceRequestCompleted := True
      clerkApproachesCourtForAlternativeService := True
      forms40And41CapturedOnICMSAndRepositoryAfterService := True }

def regulation24ValidAlternativeFacts : Regulation32NonServiceAndAlternative :=
  { regulation23ValidAlternativeNonServiceFacts with
      handServiceRequired := True }

def regulation24ValidAlternativeJoin : Regulation24AlternativeServiceJoin :=
  { notice := regulation24ValidAlternativeNotice
    recipient := .respondent
    authority := {
      regulation11To32ValidInPersonJoin.authority with
      actor := .clerkOfCourt
      specialHandServiceDocument := False
      otherwiseSpecifiedByActOrRegulations := False
      clerkServesByCertifiedCopyOrElectronicService := True
      certifiedCopyHandedToPersonServed := True
    }
    nonServiceReturn := regulation23ValidAlternativeNonServiceReturn
    electronicProof := regulation11To32ValidInPersonJoin.electronicProof
    nonServiceAndAlternative := regulation24ValidAlternativeFacts
    amendedDocument := regulation11To32ValidInPersonJoin.amendedDocument
    identityLink := {
      serviceEventIdentity := 2402
      returnEventIdentity := 2402
      caseReferenceInNotice := "DVA-24-001"
      caseReferenceInReturn := "DVA-24-001"
      interimOrderIdentityInNotice := 240
      interimOrderIdentityInServiceRecord := 240
      form31IdentityInNotice := some 241
      form31IdentityInServiceRecord := some 241
      form32IdentityInNotice := some 242
      form32IdentityInServiceRecord := some 242
      partyIdentityInNotice := 200
      partyIdentityInNonServiceReturn := 200
      partyIdentityInForm41 := 200
      serviceRequesterIdentityInNotice := 100
      serviceRequesterIdentityInNotification := 100
      serviceRequesterIdentityInForm41 := 100
      alternativeRequestIdentity := 2441
      alternativeRequestIdentityInForm41 := 2441
      alternativeOrderIdentity := 2442
      alternativeOrderIdentityInForm42 := 2442
    } }

example : Regulation24AlternativeServiceJoinCompliant
    regulation24ValidAlternativeJoin := by
  simp [Regulation24AlternativeServiceJoinCompliant,
    Regulation24AlternativeServiceIdentityLinked,
    Regulation24Compliant, Regulation24FormsRequired,
    Regulation32Compliant, Regulation32AuthorityCompliant,
    Regulation32ReturnCompliant, Regulation32ElectronicCompliant,
    Regulation32NonServiceCompliant, Regulation32AmendedDocumentCompliant,
    LikelihoodAssessment.ServiceRequesterDetermined,
    IsRegulation32HandServiceActor, regulation24ValidAlternativeJoin,
    regulation24ValidAlternativeNotice, regulation24Extended,
    regulation24DischargeOnly, regulation24NoChange,
    regulation24ValidAlternativeFacts,
    regulation23ValidAlternativeNonServiceReturn,
    regulation23ValidAlternativeNonServiceFacts,
    regulation11To32ValidInPersonJoin]

def regulation24ValidComplainantAlternativeJoin : Regulation24AlternativeServiceJoin :=
  { regulation24ValidAlternativeJoin with
      recipient := .complainant
      identityLink := {
        regulation24ValidAlternativeJoin.identityLink with
        partyIdentityInNotice := 100
        partyIdentityInNonServiceReturn := 100
        partyIdentityInForm41 := 100
      } }

example : Regulation24AlternativeServiceJoinCompliant
    regulation24ValidComplainantAlternativeJoin := by
  simp [Regulation24AlternativeServiceJoinCompliant,
    Regulation24AlternativeServiceIdentityLinked,
    Regulation24Compliant, Regulation24FormsRequired,
    Regulation32Compliant, Regulation32AuthorityCompliant,
    Regulation32ReturnCompliant, Regulation32ElectronicCompliant,
    Regulation32NonServiceCompliant, Regulation32AmendedDocumentCompliant,
    LikelihoodAssessment.ServiceRequesterDetermined,
    IsRegulation32HandServiceActor, regulation24ValidComplainantAlternativeJoin,
    regulation24ValidAlternativeJoin, regulation24ValidAlternativeNotice,
    regulation24Extended, regulation24DischargeOnly, regulation24NoChange,
    regulation24ValidAlternativeFacts,
    regulation23ValidAlternativeNonServiceReturn,
    regulation23ValidAlternativeNonServiceFacts,
    regulation11To32ValidInPersonJoin]

def regulation24AlternativeWrongForm41Party : Regulation24AlternativeServiceJoin :=
  { regulation24ValidAlternativeJoin with
      identityLink := {
        regulation24ValidAlternativeJoin.identityLink with
        partyIdentityInForm41 := 999
      } }

example : ¬ Regulation24AlternativeServiceJoinCompliant
    regulation24AlternativeWrongForm41Party := by
  simp [Regulation24AlternativeServiceJoinCompliant,
    Regulation24AlternativeServiceIdentityLinked,
    Regulation24Compliant, Regulation24FormsRequired,
    Regulation32Compliant, Regulation32AuthorityCompliant,
    Regulation32ReturnCompliant, Regulation32ElectronicCompliant,
    Regulation32NonServiceCompliant, Regulation32AmendedDocumentCompliant,
    LikelihoodAssessment.ServiceRequesterDetermined,
    IsRegulation32HandServiceActor, regulation24AlternativeWrongForm41Party,
    regulation24ValidAlternativeJoin, regulation24ValidAlternativeNotice,
    regulation24Extended, regulation24DischargeOnly, regulation24NoChange,
    regulation24ValidAlternativeFacts,
    regulation23ValidAlternativeNonServiceReturn,
    regulation23ValidAlternativeNonServiceFacts,
    regulation11To32ValidInPersonJoin]

def regulation24AlternativeWrongRequester : Regulation24AlternativeServiceJoin :=
  { regulation24ValidAlternativeJoin with
      identityLink := {
        regulation24ValidAlternativeJoin.identityLink with
        serviceRequesterIdentityInForm41 := 999
      } }

example : ¬ Regulation24AlternativeServiceJoinCompliant
    regulation24AlternativeWrongRequester := by
  simp [Regulation24AlternativeServiceJoinCompliant,
    Regulation24AlternativeServiceIdentityLinked,
    Regulation24Compliant, Regulation24FormsRequired,
    Regulation32Compliant, Regulation32AuthorityCompliant,
    Regulation32ReturnCompliant, Regulation32ElectronicCompliant,
    Regulation32NonServiceCompliant, Regulation32AmendedDocumentCompliant,
    LikelihoodAssessment.ServiceRequesterDetermined,
    IsRegulation32HandServiceActor, regulation24AlternativeWrongRequester,
    regulation24ValidAlternativeJoin, regulation24ValidAlternativeNotice,
    regulation24Extended, regulation24DischargeOnly, regulation24NoChange,
    regulation24ValidAlternativeFacts,
    regulation23ValidAlternativeNonServiceReturn,
    regulation23ValidAlternativeNonServiceFacts,
    regulation11To32ValidInPersonJoin]

def regulation24AlternativeMissingForm41Capture : Regulation24AlternativeServiceJoin :=
  { regulation24ValidAlternativeJoin with
      notice := {
        regulation24ValidAlternativeJoin.notice with
        forms40And41CapturedOnICMSAndRepositoryAfterService := False
      } }

example : ¬ Regulation24AlternativeServiceJoinCompliant
    regulation24AlternativeMissingForm41Capture := by
  simp [Regulation24AlternativeServiceJoinCompliant,
    Regulation24AlternativeServiceIdentityLinked,
    Regulation24Compliant, Regulation24FormsRequired,
    Regulation32Compliant, Regulation32AuthorityCompliant,
    Regulation32ReturnCompliant, Regulation32ElectronicCompliant,
    Regulation32NonServiceCompliant, Regulation32AmendedDocumentCompliant,
    LikelihoodAssessment.ServiceRequesterDetermined,
    IsRegulation32HandServiceActor, regulation24AlternativeMissingForm41Capture,
    regulation24ValidAlternativeJoin, regulation24ValidAlternativeNotice,
    regulation24Extended, regulation24DischargeOnly, regulation24NoChange,
    regulation24ValidAlternativeFacts,
    regulation23ValidAlternativeNonServiceReturn,
    regulation23ValidAlternativeNonServiceFacts,
    regulation11To32ValidInPersonJoin]




/-! ## Regulation 25 Form 33 warrant, same-day capture and police delivery -/

def regulation25ValidWarrantIssue : Regulation25WarrantIssue :=
  { warrantAuthorisedAndIssuedByCourt := True
    warrantCorrespondsSubstantiallyWithForm33 := True
    capturedOnICMSOnDayOfIssue := True
    uploadedToRepositoryWithRelevantInformation := True
    certifiedCopyOfWarrantSentToChosenPoliceStation := True
    copyOfProtectionOrderSentToChosenPoliceStation := True
    protectionOrderCopyCertifiedIfHandDelivered := True
    submissionMode := .handDelivery
    submissionOnDayOfIssue := True }

def regulation25ValidWarrantJoin : Regulation25WarrantJoin :=
  { warrant := regulation25ValidWarrantIssue
    identityLink := {
      protectionOrderIdentity := 250
      protectionOrderIdentityInWarrant := 250
      protectionOrderIdentityInRepository := 250
      protectionOrderIdentityInPoliceBundle := 250
      warrantIdentity := 251
      warrantIdentityInICMS := 251
      warrantIdentityInRepository := 251
      warrantIdentityInPoliceBundle := 251
      caseIdentity := 2500
      caseIdentityInWarrant := 2500
      caseIdentityInICMS := 2500
      caseIdentityInRepository := 2500
      caseIdentityInPoliceBundle := 2500
      complainantIdentityInOrder := 100
      complainantIdentityInStationChoice := 100
      chosenPoliceStationIdentity := 252
      chosenPoliceStationIdentityInSubmission := 252
      issueDay := 20261224
      icmsCaptureDay := 20261224
      repositoryUploadDay := 20261224
      policeSubmissionDay := 20261224
    } }

example : Regulation25WarrantJoinCompliant regulation25ValidWarrantJoin := by
  simp [Regulation25WarrantJoinCompliant, Regulation25WarrantIdentityLinked,
    Regulation25Compliant, regulation25ValidWarrantJoin,
    regulation25ValidWarrantIssue]

def regulation25WrongChosenStation : Regulation25WarrantJoin :=
  { regulation25ValidWarrantJoin with
      identityLink := {
        regulation25ValidWarrantJoin.identityLink with
        chosenPoliceStationIdentityInSubmission := 999
      } }

example : ¬ Regulation25WarrantJoinCompliant regulation25WrongChosenStation := by
  simp [Regulation25WarrantJoinCompliant, Regulation25WarrantIdentityLinked,
    Regulation25Compliant, regulation25WrongChosenStation,
    regulation25ValidWarrantJoin, regulation25ValidWarrantIssue]

def regulation25WrongWarrantInPoliceBundle : Regulation25WarrantJoin :=
  { regulation25ValidWarrantJoin with
      identityLink := {
        regulation25ValidWarrantJoin.identityLink with
        warrantIdentityInPoliceBundle := 999
      } }

example : ¬ Regulation25WarrantJoinCompliant
    regulation25WrongWarrantInPoliceBundle := by
  simp [Regulation25WarrantJoinCompliant, Regulation25WarrantIdentityLinked,
    Regulation25Compliant, regulation25WrongWarrantInPoliceBundle,
    regulation25ValidWarrantJoin, regulation25ValidWarrantIssue]

def regulation25NotSameDay : Regulation25WarrantJoin :=
  { regulation25ValidWarrantJoin with
      identityLink := {
        regulation25ValidWarrantJoin.identityLink with
        policeSubmissionDay := 20261225
      } }

example : ¬ Regulation25WarrantJoinCompliant regulation25NotSameDay := by
  simp [Regulation25WarrantJoinCompliant, Regulation25WarrantIdentityLinked,
    Regulation25Compliant, regulation25NotSameDay,
    regulation25ValidWarrantJoin, regulation25ValidWarrantIssue]

def regulation25HandDeliveryWithoutCertifiedOrderCopy : Regulation25WarrantIssue :=
  { regulation25ValidWarrantIssue with
      protectionOrderCopyCertifiedIfHandDelivered := False }

example : ¬ Regulation25Compliant
    regulation25HandDeliveryWithoutCertifiedOrderCopy := by
  simp [Regulation25Compliant,
    regulation25HandDeliveryWithoutCertifiedOrderCopy,
    regulation25ValidWarrantIssue]

def regulation25ElectronicSubmission : Regulation25WarrantIssue :=
  { regulation25ValidWarrantIssue with
      submissionMode := .electronic
      protectionOrderCopyCertifiedIfHandDelivered := False }

example : Regulation25Compliant regulation25ElectronicSubmission := by
  simp [Regulation25Compliant, regulation25ElectronicSubmission,
    regulation25ValidWarrantIssue]




/-! ## Regulation 26 Form 34 and further-warrant integration -/

def regulation26ValidFurtherWarrant : Regulation26FurtherWarrant :=
  { furtherWarrantAuthorisedAndIssuedByCourt := True
    affidavitCorrespondsSubstantiallyWithForm34 := True
    affidavitStatesWarrantRequiredForComplainantProtection := True
    affidavitRecordsExistingWarrantDisposition := True
    affidavitSubmittedToClerk := True
    existingWarrantDisposition := .executedAndCancelled
    affidavitSubmissionMode := .handDelivery
    warrantUploadedAndCapturedOnRepositoryOnDayOfIssue := True
    warrantAndRelevantInformationUploadedAndCapturedOnRepositoryOnDayOfIssue := True
    certifiedCopyOfFurtherWarrantSentToChosenPoliceStation := True
    copyOfProtectionOrderSentToChosenPoliceStation := True
    policeSubmissionMode := .handDelivery
    complainantNotifiedElectronicallyOfSubmission := True
    complainantNotificationOnDayOfIssue := True }

def regulation26ValidFurtherWarrantJoin : Regulation26FurtherWarrantJoin :=
  { warrant := regulation26ValidFurtherWarrant
    identityLink := {
      caseIdentity := 2600
      caseIdentityInAffidavit := 2600
      caseIdentityInWarrant := 2600
      caseIdentityInRepository := 2600
      caseIdentityInPoliceBundle := 2600
      caseIdentityInNotification := 2600
      protectionOrderIdentity := 260
      protectionOrderIdentityInWarrant := 260
      protectionOrderIdentityInRepository := 260
      protectionOrderIdentityInPoliceBundle := 260
      existingWarrantIdentity := 259
      existingWarrantIdentityInAffidavit := 259
      furtherWarrantIdentity := 261
      furtherWarrantIdentityInRepository := 261
      furtherWarrantIdentityInRelevantInfo := 261
      furtherWarrantIdentityInPoliceBundle := 261
      furtherWarrantIdentityInNotification := 261
      complainantIdentity := 100
      complainantIdentityInAffidavit := 100
      complainantIdentityInOrder := 100
      complainantIdentityInNotification := 100
      chosenPoliceStationIdentity := 262
      chosenPoliceStationIdentityInSubmission := 262
      issueDay := 20261224
      warrantRepositoryCaptureDay := 20261224
      relevantInfoCaptureDay := 20261224
      policeSubmissionDay := 20261224
      complainantNotificationDay := 20261224
    } }

example : Regulation26FurtherWarrantJoinCompliant
    regulation26ValidFurtherWarrantJoin := by
  simp [Regulation26FurtherWarrantJoinCompliant,
    Regulation26FurtherWarrantIdentityLinked, Regulation26Compliant,
    regulation26ValidFurtherWarrantJoin, regulation26ValidFurtherWarrant]

def regulation26WrongExistingWarrantIdentity : Regulation26FurtherWarrantJoin :=
  { regulation26ValidFurtherWarrantJoin with
      identityLink := {
        regulation26ValidFurtherWarrantJoin.identityLink with
        existingWarrantIdentityInAffidavit := 999
      } }

example : ¬ Regulation26FurtherWarrantJoinCompliant
    regulation26WrongExistingWarrantIdentity := by
  simp [Regulation26FurtherWarrantJoinCompliant,
    Regulation26FurtherWarrantIdentityLinked, Regulation26Compliant,
    regulation26WrongExistingWarrantIdentity,
    regulation26ValidFurtherWarrantJoin, regulation26ValidFurtherWarrant]

def regulation26WrongChosenStation : Regulation26FurtherWarrantJoin :=
  { regulation26ValidFurtherWarrantJoin with
      identityLink := {
        regulation26ValidFurtherWarrantJoin.identityLink with
        chosenPoliceStationIdentityInSubmission := 999
      } }

example : ¬ Regulation26FurtherWarrantJoinCompliant
    regulation26WrongChosenStation := by
  simp [Regulation26FurtherWarrantJoinCompliant,
    Regulation26FurtherWarrantIdentityLinked, Regulation26Compliant,
    regulation26WrongChosenStation,
    regulation26ValidFurtherWarrantJoin, regulation26ValidFurtherWarrant]

def regulation26LateNotification : Regulation26FurtherWarrantJoin :=
  { regulation26ValidFurtherWarrantJoin with
      identityLink := {
        regulation26ValidFurtherWarrantJoin.identityLink with
        complainantNotificationDay := 20261225
      } }

example : ¬ Regulation26FurtherWarrantJoinCompliant
    regulation26LateNotification := by
  simp [Regulation26FurtherWarrantJoinCompliant,
    Regulation26FurtherWarrantIdentityLinked, Regulation26Compliant,
    regulation26LateNotification,
    regulation26ValidFurtherWarrantJoin, regulation26ValidFurtherWarrant]

def regulation26MissingExistingWarrantStatement : Regulation26FurtherWarrant :=
  { regulation26ValidFurtherWarrant with
      affidavitRecordsExistingWarrantDisposition := False }

example : ¬ Regulation26Compliant
    regulation26MissingExistingWarrantStatement := by
  simp [Regulation26Compliant, regulation26MissingExistingWarrantStatement,
    regulation26ValidFurtherWarrant]

def regulation26NotCourtIssued : Regulation26FurtherWarrant :=
  { regulation26ValidFurtherWarrant with
      furtherWarrantAuthorisedAndIssuedByCourt := False }

example : ¬ Regulation26Compliant regulation26NotCourtIssued := by
  simp [Regulation26Compliant, regulation26NotCourtIssued,
    regulation26ValidFurtherWarrant]

def regulation26ElectronicSubmissionModes : Regulation26FurtherWarrant :=
  { regulation26ValidFurtherWarrant with
      affidavitSubmissionMode := .electronic
      policeSubmissionMode := .electronic }

example : Regulation26Compliant regulation26ElectronicSubmissionModes := by
  simp [Regulation26Compliant, regulation26ElectronicSubmissionModes,
    regulation26ValidFurtherWarrant]

def regulation26LostExistingWarrant : Regulation26FurtherWarrant :=
  { regulation26ValidFurtherWarrant with
      existingWarrantDisposition := .lost }

example : Regulation26Compliant regulation26LostExistingWarrant := by
  simp [Regulation26Compliant, regulation26LostExistingWarrant,
    regulation26ValidFurtherWarrant]

def regulation26DestroyedExistingWarrant : Regulation26FurtherWarrant :=
  { regulation26ValidFurtherWarrant with
      existingWarrantDisposition := .destroyed }

example : Regulation26Compliant regulation26DestroyedExistingWarrant := by
  simp [Regulation26Compliant, regulation26DestroyedExistingWarrant,
    regulation26ValidFurtherWarrant]




/-! ## Regulation 27 Form 35 breach report and police bundle regressions -/

def regulation27ValidPaperBreach : Regulation27BreachAffidavit :=
  { affidavitCorrespondsSubstantiallyWithForm35 := True
    identifiesContravenedProhibitionConditionObligationOrOrder := True
    statesMannerOrExtentOfContravention := True
    affidavitHandedToPolice := True
    orderAndWarrantSubmittedWithAffidavit := True
    documentBundleMode := .paper
    certifiedCopyOfProtectionOrderSubmitted := True
    originalWarrantSubmitted := True
    electronicCopiesNeedNotBeCertified := False }

def regulation27ValidElectronicBreach : Regulation27BreachAffidavit :=
  { regulation27ValidPaperBreach with
      documentBundleMode := .electronic
      certifiedCopyOfProtectionOrderSubmitted := False
      originalWarrantSubmitted := False
      electronicCopiesNeedNotBeCertified := True }

example : Regulation27Compliant regulation27ValidPaperBreach := by
  simp [Regulation27Compliant, regulation27ValidPaperBreach]

example : Regulation27Compliant regulation27ValidElectronicBreach := by
  simp [Regulation27Compliant, regulation27ValidElectronicBreach,
    regulation27ValidPaperBreach]

def regulation27ValidBreachReportJoin : Regulation27BreachReportJoin :=
  { affidavit := regulation27ValidPaperBreach
    identityLink := {
      caseIdentity := 2700
      caseIdentityInAffidavit := 2700
      caseIdentityInPoliceReport := 2700
      protectionOrderIdentity := 270
      protectionOrderIdentityInAffidavit := 270
      protectionOrderIdentityInBundle := 270
      warrantIdentity := 271
      warrantIdentityInWarrantRecord := 271
      warrantIdentityInPoliceBundle := 271
      complainantIdentity := 100
      complainantIdentityInAffidavit := 100
      complainantIdentityInPoliceReport := 100
      respondentIdentity := 200
      respondentIdentityInAffidavit := 200
      respondentIdentityInProtectionOrder := 200
      breachedTermIdentity := 272
      breachedTermIdentityInAffidavit := 272
      breachedTermIdentityInProtectionOrder := 272
      breachEventIdentity := 273
      breachEventIdentityInAffidavit := 273
      breachEventIdentityInPoliceReport := 273
      policeStationIdentity := 274
      policeStationIdentityInReceipt := 274
    } }

example : Regulation27BreachReportJoinCompliant
    regulation27ValidBreachReportJoin := by
  simp [Regulation27BreachReportJoinCompliant,
    Regulation27BreachIdentityLinked, Regulation27Compliant,
    regulation27ValidBreachReportJoin, regulation27ValidPaperBreach]

def regulation27WrongBreachedTerm : Regulation27BreachReportJoin :=
  { regulation27ValidBreachReportJoin with
      identityLink := {
        regulation27ValidBreachReportJoin.identityLink with
        breachedTermIdentityInProtectionOrder := 999
      } }

example : ¬ Regulation27BreachReportJoinCompliant
    regulation27WrongBreachedTerm := by
  simp [Regulation27BreachReportJoinCompliant,
    Regulation27BreachIdentityLinked, Regulation27Compliant,
    regulation27WrongBreachedTerm, regulation27ValidBreachReportJoin,
    regulation27ValidPaperBreach]

def regulation27WrongWarrantInBundle : Regulation27BreachReportJoin :=
  { regulation27ValidBreachReportJoin with
      identityLink := {
        regulation27ValidBreachReportJoin.identityLink with
        warrantIdentityInPoliceBundle := 999
      } }

example : ¬ Regulation27BreachReportJoinCompliant
    regulation27WrongWarrantInBundle := by
  simp [Regulation27BreachReportJoinCompliant,
    Regulation27BreachIdentityLinked, Regulation27Compliant,
    regulation27WrongWarrantInBundle, regulation27ValidBreachReportJoin,
    regulation27ValidPaperBreach]

def regulation27PaperOrderNotCertified : Regulation27BreachAffidavit :=
  { regulation27ValidPaperBreach with
      certifiedCopyOfProtectionOrderSubmitted := False }

example : ¬ Regulation27Compliant regulation27PaperOrderNotCertified := by
  simp [Regulation27Compliant, regulation27PaperOrderNotCertified,
    regulation27ValidPaperBreach]

def regulation27AffidavitNotHandedToPolice : Regulation27BreachAffidavit :=
  { regulation27ValidPaperBreach with affidavitHandedToPolice := False }

example : ¬ Regulation27Compliant regulation27AffidavitNotHandedToPolice := by
  simp [Regulation27Compliant, regulation27AffidavitNotHandedToPolice,
    regulation27ValidPaperBreach]



/-! ## Regulation 28 Form 36 and warrant-discretion regressions -/

end DomesticViolenceAct
