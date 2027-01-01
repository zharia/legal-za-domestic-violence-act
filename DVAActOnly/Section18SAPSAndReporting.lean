import DVAActOnly.MemberOfSAPS

namespace DomesticViolenceAct

/-!
# DVA section 18(3)–(5): SAPS instructions, non-compliance and parliamentary reporting

Only the DVA's statutory duties are represented. The SAPS Act section 25
qualification and misconduct classification remain opaque cross-references.
No national-instruction text, disciplinary procedure, external statute or
administrative instrument is imported.
-/

structure DVASection18NationalInstructionIssuanceFacts where
  nationalCommissionerIdentity : Nat
  issuingCommissionerIdentity : Nat
  instructionsIssued : Prop
  section25CrossReferenceQualification : Prop
  issuedInstructionIdentity : Nat
  publishedInstructionIdentity : Nat
  instructionsPublishedInGazette : Prop

def DVASection18NationalInstructionIssuanceCompliant
    (f : DVASection18NationalInstructionIssuanceFacts) : Prop :=
  f.nationalCommissionerIdentity = f.issuingCommissionerIdentity ∧
  f.instructionsIssued ∧
  f.section25CrossReferenceQualification ∧
  f.issuedInstructionIdentity = f.publishedInstructionIdentity ∧
  f.instructionsPublishedInGazette

theorem dva_s18_3_requires_national_commissioner_issuer
    (f : DVASection18NationalInstructionIssuanceFacts)
    (h : DVASection18NationalInstructionIssuanceCompliant f) :
    f.nationalCommissionerIdentity = f.issuingCommissionerIdentity :=
  h.1

theorem dva_s18_3_requires_section25_cross_reference_qualification
    (f : DVASection18NationalInstructionIssuanceFacts)
    (h : DVASection18NationalInstructionIssuanceCompliant f) :
    f.section25CrossReferenceQualification :=
  h.2.2.1

theorem dva_s18_3_requires_same_issued_and_published_instruction
    (f : DVASection18NationalInstructionIssuanceFacts)
    (h : DVASection18NationalInstructionIssuanceCompliant f) :
    f.issuedInstructionIdentity = f.publishedInstructionIdentity ∧
      f.instructionsPublishedInGazette :=
  ⟨h.2.2.2.1,h.2.2.2.2⟩

structure DVASection18MemberInstructionComplianceFacts where
  memberFacts : DVASection1MemberOfSAPSFact
  memberIdentity : Nat
  complianceRecordMemberIdentity : Nat
  instructionAppliesInExecutionOfDVAFunctions : Prop
  issuedInstructionIdentity : Nat
  appliedInstructionIdentity : Nat
  memberCompliesWithInstruction : Prop

def DVASection18MemberInstructionComplianceSatisfied
    (f : DVASection18MemberInstructionComplianceFacts) : Prop :=
  f.instructionAppliesInExecutionOfDVAFunctions →
    (DVASection1MemberOfSAPSQualifies f.memberFacts ∧
      f.memberFacts.personIdentity = f.memberIdentity ∧
      f.memberIdentity = f.complianceRecordMemberIdentity ∧
      f.issuedInstructionIdentity = f.appliedInstructionIdentity ∧
      f.memberCompliesWithInstruction)

theorem dva_s18_3_applicable_instruction_requires_qualified_member_and_compliance
    (f : DVASection18MemberInstructionComplianceFacts)
    (h : DVASection18MemberInstructionComplianceSatisfied f)
    (hApplies : f.instructionAppliesInExecutionOfDVAFunctions) :
    DVASection1MemberOfSAPSQualifies f.memberFacts ∧
      f.memberFacts.personIdentity = f.memberIdentity ∧
      f.memberIdentity = f.complianceRecordMemberIdentity ∧
      f.issuedInstructionIdentity = f.appliedInstructionIdentity ∧
      f.memberCompliesWithInstruction :=
  h hApplies

structure DVASection18SAPSFailureFacts where
  memberFacts : DVASection1MemberOfSAPSFact
  memberIdentity : Nat
  failureIdentity : Nat
  failureOfDVAObligation : Prop
  failureOfNationalInstruction : Prop
  failureReportedToSAPS : Prop
  secretariatInformedImmediately : Prop

def DVASection18SAPSFailureIsMisconduct
    (f : DVASection18SAPSFailureFacts) : Prop :=
  DVASection1MemberOfSAPSQualifies f.memberFacts ∧
  f.memberFacts.personIdentity = f.memberIdentity ∧
  (f.failureOfDVAObligation ∨ f.failureOfNationalInstruction)

/-- The misconduct classification is the DVA's statutory result. The
referenced SAPS Act classification is not reconstructed. -/
def DVASection18SAPSFailureNotificationCompliant
    (f : DVASection18SAPSFailureFacts) : Prop :=
  DVASection18SAPSFailureIsMisconduct f →
    (f.failureReportedToSAPS → f.secretariatInformedImmediately)

theorem dva_s18_4_a_failure_of_either_statutory_source_is_misconduct
    (f : DVASection18SAPSFailureFacts)
    (h : DVASection18SAPSFailureIsMisconduct f) :
    f.failureOfDVAObligation ∨ f.failureOfNationalInstruction :=
  h.2.2

theorem dva_s18_4_a_reported_failure_requires_immediate_secretariat_notice
    (f : DVASection18SAPSFailureFacts)
    (h : DVASection18SAPSFailureNotificationCompliant f)
    (hFailure : DVASection18SAPSFailureIsMisconduct f)
    (hReported : f.failureReportedToSAPS) :
    f.secretariatInformedImmediately :=
  h hFailure hReported

structure DVASection18SAPSDisciplinaryFacts where
  memberFacts : DVASection1MemberOfSAPSFact
  memberIdentity : Nat
  allegedFailureOfDVAObligation : Prop
  allegedFailureOfNationalInstruction : Prop
  secretariatDirectedOtherwiseInSpecificCase : Prop
  disciplinaryProceedingsInstituted : Prop
  disciplinaryProceedingsMemberIdentity : Nat

def DVASection18SAPSDisciplinaryCompliant
    (f : DVASection18SAPSDisciplinaryFacts) : Prop :=
  (DVASection1MemberOfSAPSQualifies f.memberFacts ∧
    f.memberFacts.personIdentity = f.memberIdentity ∧
    (f.allegedFailureOfDVAObligation ∨
      f.allegedFailureOfNationalInstruction)) →
    (f.secretariatDirectedOtherwiseInSpecificCase ∨
      (f.disciplinaryProceedingsInstituted ∧
        f.disciplinaryProceedingsMemberIdentity = f.memberIdentity))

theorem dva_s18_4_b_alleged_failure_requires_discipline_unless_secretariat_directs_otherwise
    (f : DVASection18SAPSDisciplinaryFacts)
    (h : DVASection18SAPSDisciplinaryCompliant f)
    (hMember : DVASection1MemberOfSAPSQualifies f.memberFacts)
    (hSameMember : f.memberFacts.personIdentity = f.memberIdentity)
    (hAlleged : f.allegedFailureOfDVAObligation ∨
      f.allegedFailureOfNationalInstruction) :
    f.secretariatDirectedOtherwiseInSpecificCase ∨
      (f.disciplinaryProceedingsInstituted ∧
        f.disciplinaryProceedingsMemberIdentity = f.memberIdentity) :=
  h ⟨hMember,hSameMember,hAlleged⟩

inductive DVASection18ParliamentaryInstrument
  | prosecutionPolicy
  | prosecutionPolicyDirectives
  | nationalInstructions
  deriving DecidableEq, Repr

inductive DVASection18ParliamentarySubmittingOffice
  | nationalDirectorOfPublicProsecutions
  | nationalCommissionerOfSAPS
  deriving DecidableEq, Repr

def DVASection18SubmissionOfficeMatches
    (instrument : DVASection18ParliamentaryInstrument)
    (office : DVASection18ParliamentarySubmittingOffice) : Prop :=
  match instrument, office with
  | .prosecutionPolicy, .nationalDirectorOfPublicProsecutions => True
  | .prosecutionPolicyDirectives, .nationalDirectorOfPublicProsecutions => True
  | .nationalInstructions, .nationalCommissionerOfSAPS => True
  | _, _ => False

structure DVASection18ParliamentarySubmissionFacts where
  instrument : DVASection18ParliamentaryInstrument
  submittingOffice : DVASection18ParliamentarySubmittingOffice
  instrumentIssued : Prop
  submittedToParliament : Prop
  isFirstInstrumentOfItsKind : Prop
  firstInstrumentSubmittedWithinSixMonthsOfDVACommencement : Prop

def DVASection18ParliamentarySubmissionCompliant
    (f : DVASection18ParliamentarySubmissionFacts) : Prop :=
  DVASection18SubmissionOfficeMatches f.instrument f.submittingOffice ∧
  (f.instrumentIssued →
    (f.submittedToParliament ∧
      (f.isFirstInstrumentOfItsKind →
        f.firstInstrumentSubmittedWithinSixMonthsOfDVACommencement)))

theorem dva_s18_5_requires_statutory_submitting_office
    (f : DVASection18ParliamentarySubmissionFacts)
    (h : DVASection18ParliamentarySubmissionCompliant f) :
    DVASection18SubmissionOfficeMatches f.instrument f.submittingOffice :=
  h.1

theorem dva_s18_5_issued_instrument_requires_parliamentary_submission
    (f : DVASection18ParliamentarySubmissionFacts)
    (h : DVASection18ParliamentarySubmissionCompliant f)
    (hIssued : f.instrumentIssued) :
    f.submittedToParliament ∧
      (f.isFirstInstrumentOfItsKind →
        f.firstInstrumentSubmittedWithinSixMonthsOfDVACommencement) :=
  h.2 hIssued

theorem dva_s18_5_first_instrument_has_six_month_relative_deadline
    (f : DVASection18ParliamentarySubmissionFacts)
    (h : DVASection18ParliamentarySubmissionCompliant f)
    (hIssued : f.instrumentIssued)
    (hFirst : f.isFirstInstrumentOfItsKind) :
    f.firstInstrumentSubmittedWithinSixMonthsOfDVACommencement :=
  (h.2 hIssued).2 hFirst

structure DVASection18SecretariatReportFacts where
  reportingIntervalMonths : Nat
  reportSubmittedToParliament : Prop
  numberOfReportedMattersIncluded : Prop
  particularsOfReportedMattersIncluded : Prop
  recommendationsIncluded : Prop

def DVASection18SecretariatReportCompliant
    (f : DVASection18SecretariatReportFacts) : Prop :=
  0 < f.reportingIntervalMonths ∧
  f.reportingIntervalMonths ≤ 6 ∧
  f.reportSubmittedToParliament ∧
  f.numberOfReportedMattersIncluded ∧
  f.particularsOfReportedMattersIncluded ∧
  f.recommendationsIncluded

theorem dva_s18_5_c_requires_at_least_once_every_six_months
    (f : DVASection18SecretariatReportFacts)
    (h : DVASection18SecretariatReportCompliant f) :
    0 < f.reportingIntervalMonths ∧ f.reportingIntervalMonths ≤ 6 :=
  ⟨h.1,h.2.1⟩

theorem dva_s18_5_c_requires_counts_particulars_and_recommendations
    (f : DVASection18SecretariatReportFacts)
    (h : DVASection18SecretariatReportCompliant f) :
    f.numberOfReportedMattersIncluded ∧
      f.particularsOfReportedMattersIncluded ∧
      f.recommendationsIncluded :=
  ⟨h.2.2.2.1,h.2.2.2.2.1,h.2.2.2.2.2⟩

/-!
## Section 18(5)(d): National Commissioner six-monthly report

The enacted 2011 substitution replaces paragraph (d) as a whole and contains
only subparagraph (iii): steps taken as a result of Secretariat
recommendations. The original (i) and (ii) are not retained in the current
text.
-/

structure DVASection18NationalCommissionerReportFacts where
  reportingIntervalMonths : Nat
  reportSubmittedToParliament : Prop
  stepsTakenAsResultOfSecretariatRecommendationsIncluded : Prop

def DVASection18NationalCommissionerReportCompliant
    (f : DVASection18NationalCommissionerReportFacts) : Prop :=
  0 < f.reportingIntervalMonths ∧
  f.reportingIntervalMonths ≤ 6 ∧
  f.reportSubmittedToParliament ∧
  f.stepsTakenAsResultOfSecretariatRecommendationsIncluded

theorem dva_s18_5_d_requires_at_least_once_every_six_months
    (f : DVASection18NationalCommissionerReportFacts)
    (h : DVASection18NationalCommissionerReportCompliant f) :
    0 < f.reportingIntervalMonths ∧ f.reportingIntervalMonths ≤ 6 :=
  ⟨h.1,h.2.1⟩

theorem dva_s18_5_d_report_requires_steps_taken_on_secretariat_recommendations
    (f : DVASection18NationalCommissionerReportFacts)
    (h : DVASection18NationalCommissionerReportCompliant f) :
    f.stepsTakenAsResultOfSecretariatRecommendationsIncluded :=
  h.2.2.2

private def s18SAPSMember : DVASection1MemberOfSAPSFact :=
  { personIdentity := 31
    qualifiesAsMemberUnderReferencedDefinition := True }

example : DVASection18NationalInstructionIssuanceCompliant
    { nationalCommissionerIdentity := 1
      issuingCommissionerIdentity := 1
      instructionsIssued := True
      section25CrossReferenceQualification := True
      issuedInstructionIdentity := 101
      publishedInstructionIdentity := 101
      instructionsPublishedInGazette := True } := by
  exact ⟨rfl,True.intro,True.intro,rfl,True.intro⟩

example : ¬ DVASection18NationalInstructionIssuanceCompliant
    { nationalCommissionerIdentity := 1
      issuingCommissionerIdentity := 2
      instructionsIssued := True
      section25CrossReferenceQualification := True
      issuedInstructionIdentity := 101
      publishedInstructionIdentity := 101
      instructionsPublishedInGazette := True } := by
  simp [DVASection18NationalInstructionIssuanceCompliant]

example : ¬ DVASection18NationalInstructionIssuanceCompliant
    { nationalCommissionerIdentity := 1
      issuingCommissionerIdentity := 1
      instructionsIssued := True
      section25CrossReferenceQualification := True
      issuedInstructionIdentity := 101
      publishedInstructionIdentity := 102
      instructionsPublishedInGazette := True } := by
  simp [DVASection18NationalInstructionIssuanceCompliant]

example : DVASection18MemberInstructionComplianceSatisfied
    { memberFacts := s18SAPSMember
      memberIdentity := 31
      complianceRecordMemberIdentity := 31
      instructionAppliesInExecutionOfDVAFunctions := True
      issuedInstructionIdentity := 101
      appliedInstructionIdentity := 101
      memberCompliesWithInstruction := True } := by
  simp [DVASection18MemberInstructionComplianceSatisfied,
    DVASection1MemberOfSAPSQualifies,s18SAPSMember]

example : ¬ DVASection18MemberInstructionComplianceSatisfied
    { memberFacts := s18SAPSMember
      memberIdentity := 31
      complianceRecordMemberIdentity := 32
      instructionAppliesInExecutionOfDVAFunctions := True
      issuedInstructionIdentity := 101
      appliedInstructionIdentity := 101
      memberCompliesWithInstruction := True } := by
  simp [DVASection18MemberInstructionComplianceSatisfied,
    DVASection1MemberOfSAPSQualifies,s18SAPSMember]

example : DVASection18MemberInstructionComplianceSatisfied
    { memberFacts := s18SAPSMember
      memberIdentity := 31
      complianceRecordMemberIdentity := 31
      instructionAppliesInExecutionOfDVAFunctions := False
      issuedInstructionIdentity := 101
      appliedInstructionIdentity := 102
      memberCompliesWithInstruction := False } := by
  intro hApplies
  exact False.elim hApplies

example : DVASection18SAPSFailureNotificationCompliant
    { memberFacts := s18SAPSMember
      memberIdentity := 31
      failureIdentity := 501
      failureOfDVAObligation := True
      failureOfNationalInstruction := False
      failureReportedToSAPS := True
      secretariatInformedImmediately := True } := by
  intro hFailure hReported
  exact True.intro

example : ¬ DVASection18SAPSFailureNotificationCompliant
    { memberFacts := s18SAPSMember
      memberIdentity := 31
      failureIdentity := 501
      failureOfDVAObligation := True
      failureOfNationalInstruction := False
      failureReportedToSAPS := True
      secretariatInformedImmediately := False } := by
  simp [DVASection18SAPSFailureNotificationCompliant,
    DVASection18SAPSFailureIsMisconduct,
    DVASection1MemberOfSAPSQualifies,s18SAPSMember]

example : DVASection18SAPSDisciplinaryCompliant
    { memberFacts := s18SAPSMember
      memberIdentity := 31
      allegedFailureOfDVAObligation := True
      allegedFailureOfNationalInstruction := False
      secretariatDirectedOtherwiseInSpecificCase := False
      disciplinaryProceedingsInstituted := True
      disciplinaryProceedingsMemberIdentity := 31 } := by
  simp [DVASection18SAPSDisciplinaryCompliant,
    DVASection1MemberOfSAPSQualifies,s18SAPSMember]

example : ¬ DVASection18SAPSDisciplinaryCompliant
    { memberFacts := s18SAPSMember
      memberIdentity := 31
      allegedFailureOfDVAObligation := True
      allegedFailureOfNationalInstruction := False
      secretariatDirectedOtherwiseInSpecificCase := False
      disciplinaryProceedingsInstituted := True
      disciplinaryProceedingsMemberIdentity := 32 } := by
  simp [DVASection18SAPSDisciplinaryCompliant,
    DVASection1MemberOfSAPSQualifies,s18SAPSMember]

example : DVASection18SAPSDisciplinaryCompliant
    { memberFacts := s18SAPSMember
      memberIdentity := 31
      allegedFailureOfDVAObligation := True
      allegedFailureOfNationalInstruction := False
      secretariatDirectedOtherwiseInSpecificCase := True
      disciplinaryProceedingsInstituted := False
      disciplinaryProceedingsMemberIdentity := 32 } := by
  simp [DVASection18SAPSDisciplinaryCompliant,
    DVASection1MemberOfSAPSQualifies,s18SAPSMember]

example : ¬ DVASection18ParliamentarySubmissionCompliant
    { instrument := .prosecutionPolicy
      submittingOffice := .nationalCommissionerOfSAPS
      instrumentIssued := True
      submittedToParliament := True
      isFirstInstrumentOfItsKind := False
      firstInstrumentSubmittedWithinSixMonthsOfDVACommencement := False } := by
  simp [DVASection18ParliamentarySubmissionCompliant,
    DVASection18SubmissionOfficeMatches]

example : DVASection18ParliamentarySubmissionCompliant
    { instrument := .nationalInstructions
      submittingOffice := .nationalCommissionerOfSAPS
      instrumentIssued := True
      submittedToParliament := True
      isFirstInstrumentOfItsKind := True
      firstInstrumentSubmittedWithinSixMonthsOfDVACommencement := True } := by
  simp [DVASection18ParliamentarySubmissionCompliant,
    DVASection18SubmissionOfficeMatches]

example : DVASection18SecretariatReportCompliant
    { reportingIntervalMonths := 6
      reportSubmittedToParliament := True
      numberOfReportedMattersIncluded := True
      particularsOfReportedMattersIncluded := True
      recommendationsIncluded := True } := by
  exact ⟨by decide,by decide,True.intro,True.intro,True.intro,True.intro⟩

example : DVASection18SecretariatReportCompliant
    { reportingIntervalMonths := 3
      reportSubmittedToParliament := True
      numberOfReportedMattersIncluded := True
      particularsOfReportedMattersIncluded := True
      recommendationsIncluded := True } := by
  exact ⟨by decide,by decide,True.intro,True.intro,True.intro,True.intro⟩

example : ¬ DVASection18SecretariatReportCompliant
    { reportingIntervalMonths := 7
      reportSubmittedToParliament := True
      numberOfReportedMattersIncluded := True
      particularsOfReportedMattersIncluded := True
      recommendationsIncluded := True } := by
  simp [DVASection18SecretariatReportCompliant]

example : ¬ DVASection18SecretariatReportCompliant
    { reportingIntervalMonths := 0
      reportSubmittedToParliament := True
      numberOfReportedMattersIncluded := True
      particularsOfReportedMattersIncluded := True
      recommendationsIncluded := True } := by
  simp [DVASection18SecretariatReportCompliant]

example : DVASection18NationalCommissionerReportCompliant
    { reportingIntervalMonths := 6
      reportSubmittedToParliament := True
      stepsTakenAsResultOfSecretariatRecommendationsIncluded := True } := by
  exact ⟨by decide,by decide,True.intro,True.intro⟩

example : DVASection18NationalCommissionerReportCompliant
    { reportingIntervalMonths := 3
      reportSubmittedToParliament := True
      stepsTakenAsResultOfSecretariatRecommendationsIncluded := True } := by
  exact ⟨by decide,by decide,True.intro,True.intro⟩

example : ¬ DVASection18NationalCommissionerReportCompliant
    { reportingIntervalMonths := 7
      reportSubmittedToParliament := True
      stepsTakenAsResultOfSecretariatRecommendationsIncluded := True } := by
  simp [DVASection18NationalCommissionerReportCompliant]

example : ¬ DVASection18NationalCommissionerReportCompliant
    { reportingIntervalMonths := 0
      reportSubmittedToParliament := True
      stepsTakenAsResultOfSecretariatRecommendationsIncluded := True } := by
  simp [DVASection18NationalCommissionerReportCompliant]

example : ¬ DVASection18NationalCommissionerReportCompliant
    { reportingIntervalMonths := 6
      reportSubmittedToParliament := True
      stepsTakenAsResultOfSecretariatRecommendationsIncluded := False } := by
  simp [DVASection18NationalCommissionerReportCompliant]

end DomesticViolenceAct
