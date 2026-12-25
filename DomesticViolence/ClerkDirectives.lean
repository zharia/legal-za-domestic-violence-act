import DomesticViolence.Repository
import DomesticViolence.Definitions

namespace DomesticViolenceAct

/-!
# Section 18A directives: R.3282 of 2023

Source: Government Gazette 48419, Regulation Gazette 11571, 14 April 2023,
pp. 6–9, Notice R.3282. The model captures directives 1–9. The separate
section 18A(2) pre-effect parliamentary-submission condition is not inferred
from Gazette publication and remains an evidence input.
-/

/-- Gazette R.3282 contains nine numbered directives in its Schedule. -/
def r3282DirectiveNumbers : List Nat := [1,2,3,4,5,6,7,8,9]

theorem r3282_directive_count : r3282DirectiveNumbers.length = 9 := by decide

/-- The instrument's issuing authority and publication facts are kept distinct
from the condition that it may take effect under section 18A(2). -/
structure R3282InstrumentStatus where
  issuedByDirectorGeneralJustice : Prop
  publishedInGazette48419 : Prop
  publicationDateIs14April2023 : Prop
  submittedToParliamentBeforeEffect : Prop
  submittedByMinister : Prop

def R3282MayTakeEffect (s : R3282InstrumentStatus) : Prop :=
  s.issuedByDirectorGeneralJustice ∧ s.publishedInGazette48419 ∧
    s.submittedToParliamentBeforeEffect ∧ s.submittedByMinister

theorem r3282_effect_requires_prior_parliamentary_submission
    (s : R3282InstrumentStatus) (h : R3282MayTakeEffect s) :
    s.submittedToParliamentBeforeEffect := h.2.2.1

theorem r3282_effect_requires_submission_by_minister
    (s : R3282InstrumentStatus) (h : R3282MayTakeEffect s) :
    s.submittedByMinister := h.2.2.2

theorem gazette_publication_alone_does_not_establish_effect
    (s : R3282InstrumentStatus)
    (h : ¬ s.submittedToParliamentBeforeEffect) :
    ¬ R3282MayTakeEffect s := by
  intro he
  exact h he.2.2.1

/-- The Director-General issuer named by section 18A(1) is the
office-holder defined in section 1. The correspondence between the qualified
office-holder and the person represented by the instrument-status record
remains explicit evidence. -/
structure R3282IssuerDefinitionLink where
  qualification : DirectorGeneralQualification
  status : R3282InstrumentStatus
  sameDirectorGeneralAsIssuer : Prop

def R3282InstrumentIssuerDefinitionLinkedCompliant
    (link : R3282IssuerDefinitionLink) : Prop :=
  R3282MayTakeEffect link.status ∧
    (link.status.issuedByDirectorGeneralJustice →
      (link.sameDirectorGeneralAsIssuer ∧
        IsDvaDirectorGeneral link.qualification))

theorem r3282_issuer_requires_statutory_director_general
    (link : R3282IssuerDefinitionLink)
    (h : R3282InstrumentIssuerDefinitionLinkedCompliant link)
    (hIssuer : link.status.issuedByDirectorGeneralJustice) :
    IsDvaDirectorGeneral link.qualification :=
  (h.2 hIssuer).2

/-- Section 18A(2) assigns parliamentary submission to the section 1
Minister. The identity of the submitting Minister is an explicit evidence
link; Gazette publication and a generic submission fact cannot substitute
for this actor qualification. -/
structure R3282MinisterialSubmissionDefinitionLink where
  qualification : MinisterQualification
  status : R3282InstrumentStatus
  sameMinisterAsSubmittingMinister : Prop

def R3282MinisterialSubmissionDefinitionLinkedCompliant
    (link : R3282MinisterialSubmissionDefinitionLink) : Prop :=
  R3282MayTakeEffect link.status ∧
    (link.status.submittedByMinister →
      (link.sameMinisterAsSubmittingMinister ∧
        IsDvaMinister link.qualification))

theorem r3282_submission_requires_statutory_minister
    (link : R3282MinisterialSubmissionDefinitionLink)
    (h : R3282MinisterialSubmissionDefinitionLinkedCompliant link) :
    IsDvaMinister link.qualification :=
  (h.2 (by exact h.1.2.2.2)).2


/-- Directive 1: defined expressions are inherited from the Act/Regulations;
the additional instrument-specific terms are represented explicitly. -/
inductive R3282DefinedTerm
  | afterHours
  | codeOfConduct
  | directorGeneral
  | eJusticeSystem
  | act
  | regulations
  deriving DecidableEq, Repr

/-- Directive 2(1)–(2): managers ensure current instruments and working
knowledge; managers, office managers, supervisors and clerks comply and
attend annual training. -/
structure R3282TrainingAndCompliance where
  updatedActRegulationsCodeAndDirectivesProvided : Prop
  workingKnowledgeAndAbilityToApplyEnsured : Prop
  courtManagersComply : Prop
  officeManagersComply : Prop
  supervisorsComply : Prop
  clerksComply : Prop
  annualTrainingAttendedByAllFourRoles : Prop

def R3282TrainingAndComplianceSatisfied (f : R3282TrainingAndCompliance) : Prop :=
  f.updatedActRegulationsCodeAndDirectivesProvided ∧
    f.workingKnowledgeAndAbilityToApplyEnsured ∧
    f.courtManagersComply ∧ f.officeManagersComply ∧
    f.supervisorsComply ∧ f.clerksComply ∧
    f.annualTrainingAttendedByAllFourRoles

/-- Directive 2(2)(b): an individual clerk's annual-training record is
bound to the same clerk who satisfies the DVA section 1 definition. The
aggregate directive requirement remains separate from the identity of a
particular training-register entry. -/
structure R3282ClerkTrainingParticipantLink where
  trainingFacts : R3282TrainingAndCompliance
  clerkQualification : ClerkQualification
  clerkIdentity : Nat
  trainingRegisterClerkIdentity : Nat
  annualTrainingAttendanceRecorded : Prop

def R3282ClerkTrainingParticipantLinkedCompliant
    (link : R3282ClerkTrainingParticipantLink) : Prop :=
  link.trainingFacts.clerksComply ∧
    link.trainingFacts.annualTrainingAttendedByAllFourRoles ∧
    link.clerkIdentity = link.trainingRegisterClerkIdentity ∧
    IsDvaClerkOfCourt link.clerkQualification ∧
    link.annualTrainingAttendanceRecorded

theorem r3282_clerk_training_requires_defined_clerk
    (link : R3282ClerkTrainingParticipantLink)
    (h : R3282ClerkTrainingParticipantLinkedCompliant link) :
    IsDvaClerkOfCourt link.clerkQualification := h.2.2.2.1

theorem r3282_clerk_training_requires_same_register_identity
    (link : R3282ClerkTrainingParticipantLink)
    (h : R3282ClerkTrainingParticipantLinkedCompliant link) :
    link.clerkIdentity = link.trainingRegisterClerkIdentity := h.2.2.1

theorem r3282_clerk_training_requires_attendance_record
    (link : R3282ClerkTrainingParticipantLink)
    (h : R3282ClerkTrainingParticipantLinkedCompliant link) :
    link.annualTrainingAttendanceRecorded := h.2.2.2.2.2

/-- Directive 2(3): court-manager resource, accessibility and accommodation
obligations. Interpreter and intermediary duties have separate triggers. -/
structure R3282CourtResources where
  noticesAndFormsAccessibleToStaff : Prop
  copiesAvailableToComplainantsAndRepresentatives : Prop
  equipmentForOnlineVirtualAndAfterHoursWork : Prop
  equipmentInWorkingOrder : Prop
  interpreterArrangedWhenNeeded : Prop
  intermediaryArrangedWhenNeededAtHearing : Prop

def R3282CourtResourcesSatisfied (f : R3282CourtResources) : Prop :=
  f.noticesAndFormsAccessibleToStaff ∧
    f.copiesAvailableToComplainantsAndRepresentatives ∧
    f.equipmentForOnlineVirtualAndAfterHoursWork ∧
    f.equipmentInWorkingOrder ∧
    f.interpreterArrangedWhenNeeded ∧
    f.intermediaryArrangedWhenNeededAtHearing

/-- Directive 3: monthly roster, distribution/publication, required content,
contact channels, equipment and availability, plus escalation to a designated
magistrate for urgent after-hours applications. -/
structure R3282AfterHoursRoster where
  monthlyRosterCompiled : Prop
  supervisorsAndClerksFollowRoster : Prop
  updatedRosterSentToLocalStationCommanders : Prop
  rosterDisplayedAtCourt : Prop
  rosterPublishedOnDepartmentWebsite : Prop
  allocatedStaffAndShiftTimesListed : Prop
  supervisorAndClerkNamesAndContactsListed : Prop
  emergencyCourtAndOfficeManagerContactsListed : Prop
  onlinePortalInformationListed : Prop
  afterHoursTelephoneAndEmailContactsProvided : Prop
  afterHoursClerkHasNecessaryEquipment : Prop
  designatedSupervisorAndClerkContactableAtAllocatedTimes : Prop
  supervisorOrCourtManagerContactsDesignatedMagistrateForUrgentApplication : Prop

def R3282AfterHoursRosterSatisfied (f : R3282AfterHoursRoster) : Prop :=
  f.monthlyRosterCompiled ∧ f.supervisorsAndClerksFollowRoster ∧
    f.updatedRosterSentToLocalStationCommanders ∧ f.rosterDisplayedAtCourt ∧
    f.rosterPublishedOnDepartmentWebsite ∧ f.allocatedStaffAndShiftTimesListed ∧
    f.supervisorAndClerkNamesAndContactsListed ∧
    f.emergencyCourtAndOfficeManagerContactsListed ∧
    f.onlinePortalInformationListed ∧ f.afterHoursTelephoneAndEmailContactsProvided ∧
    f.afterHoursClerkHasNecessaryEquipment ∧
    f.designatedSupervisorAndClerkContactableAtAllocatedTimes ∧
    f.supervisorOrCourtManagerContactsDesignatedMagistrateForUrgentApplication

/-- Directive 4: Form 1 information notice for an unrepresented applicant,
in the complainant's/representative's chosen official language if available,
or a language they understand. -/
structure R3282InformationNotice where
  applicantNotLegallyRepresented : Prop
  noticeHandedToComplainantOrRepresentative : Prop
  chosenOfficialLanguageAvailableOrLanguageUnderstood : Prop

def R3282InformationNoticeSatisfied (f : R3282InformationNotice) : Prop :=
  f.applicantNotLegallyRepresented →
    (f.noticeHandedToComplainantOrRepresentative ∧
      f.chosenOfficialLanguageAvailableOrLanguageUnderstood)

/-- Directive 5: completion assistance where a person cannot read/write or
otherwise complete Form 6; online assistance; read-back, acknowledgement and
commissioning; and advice on supporting affidavits, evidence and safety
monitoring. -/
structure R3282ApplicationAssistance where
  applicantNotRepresented : Prop
  unableToCompleteForm6 : Prop
  clerkCompletesForm6ForApplicant : Prop
  onlineApplicationAssistanceProvided : Prop
  clerkCompletedFormReadOut : Prop
  applicantAcknowledgesCorrectness : Prop
  applicationCommissioned : Prop
  informedOfSupportingAffidavits : Prop
  informedOfEvidenceSubmission : Prop
  sharedResidenceWithRespondent : Prop
  informedOfSafetyMonitoringApplicationWindow : Prop
  safetyMonitoringPurposeAndOperationExplained : Prop

def R3282ApplicationAssistanceSatisfied (f : R3282ApplicationAssistance) : Prop :=
  (f.unableToCompleteForm6 → f.clerkCompletesForm6ForApplicant) ∧
    f.onlineApplicationAssistanceProvided ∧
    (f.clerkCompletesForm6ForApplicant →
      (f.clerkCompletedFormReadOut ∧ f.applicantAcknowledgesCorrectness ∧
        f.applicationCommissioned)) ∧
    (f.applicantNotRepresented →
      (f.informedOfSupportingAffidavits ∧ f.informedOfEvidenceSubmission ∧
        (f.sharedResidenceWithRespondent →
          (f.informedOfSafetyMonitoringApplicationWindow ∧
            f.safetyMonitoringPurposeAndOperationExplained))))

/-- Directive 6(1): separate processing paths for platform and non-platform
electronic lodgement. -/
structure R3282ElectronicReceipt where
  lodgedOnElectronicPlatform : Prop
  lodgedElectronicallyOffPlatform : Prop
  platformFileNumberAllocated : Prop
  platformApplicationAndAttachmentsSubmittedToMagistrate : Prop
  offPlatformFileOpenedAndNumberAllocated : Prop
  offPlatformReceiptAcknowledged : Prop
  offPlatformApplicantNotifiedElectronicallyOfFileNumber : Prop
  offPlatformFileHandedToMagistrate : Prop

def R3282ElectronicReceiptSatisfied (f : R3282ElectronicReceipt) : Prop :=
  (f.lodgedOnElectronicPlatform →
    (f.platformFileNumberAllocated ∧
      f.platformApplicationAndAttachmentsSubmittedToMagistrate)) ∧
    (f.lodgedElectronicallyOffPlatform →
      (f.offPlatformFileOpenedAndNumberAllocated ∧
        f.offPlatformReceiptAcknowledged ∧
        f.offPlatformApplicantNotifiedElectronicallyOfFileNumber ∧
        f.offPlatformFileHandedToMagistrate))

/-- Directive 7: confidentiality applies to all documents and evidence
relating to proceedings under the Act and Regulations. -/
structure R3282Confidentiality where
  documentsAndEvidenceKeptConfidential : Prop

def R3282ConfidentialitySatisfied (f : R3282Confidentiality) : Prop :=
  f.documentsAndEvidenceKeptConfidential

/-- Directive 8: statutory time limits prevail; otherwise service/forwarding
is without delay; foreseeable uncontrollable delay is referred to magistrate;
permitted channels are hand, electronic or court-specified service. -/
structure R3282ServiceAndForwarding where
  specificActOrRegulationTimeLimitApplies : Prop
  compliesWithSpecificTimeLimit : Prop
  noSpecificTimeLimit : Prop
  servedOrForwardedWithoutDelay : Prop
  foreseeableUncontrollableDelay : Prop
  magistrateDirectionsSought : Prop
  requiredServiceOrForwarding : Prop
  handOrElectronicOrCourtSpecifiedMethodUsed : Prop

def R3282ServiceAndForwardingSatisfied
    (f : R3282ServiceAndForwarding) : Prop :=
  (f.specificActOrRegulationTimeLimitApplies →
    f.compliesWithSpecificTimeLimit) ∧
    (f.noSpecificTimeLimit → f.servedOrForwardedWithoutDelay) ∧
    (f.foreseeableUncontrollableDelay → f.magistrateDirectionsSought) ∧
    (f.requiredServiceOrForwarding →
      f.handOrElectronicOrCourtSpecifiedMethodUsed)

/-- Directive 9: non-compliance by any of the four specified court roles is
misconduct, subject to the Public Service Regulations 2001 and Resolution 2
of 1999 disciplinary code/procedures. -/
inductive R3282ResponsibleRole
  | courtManager
  | officeManager
  | supervisor
  | clerkOfCourt
  deriving DecidableEq, Repr

structure R3282DisciplinaryFacts where
  role : R3282ResponsibleRole
  failedToComplyWithDirective : Prop
  misconductConstituted : Prop
  publicServiceRegulationsAndResolution2Applied : Prop

def R3282DisciplinaryConsequence (f : R3282DisciplinaryFacts) : Prop :=
  f.failedToComplyWithDirective →
    (f.misconductConstituted ∧ f.publicServiceRegulationsAndResolution2Applied)

theorem r3282_failure_by_clerk_is_misconduct
    (f : R3282DisciplinaryFacts)
    (hfailure : f.failedToComplyWithDirective)
    (h : R3282DisciplinaryConsequence f) :
    f.misconductConstituted := (h hfailure).1

/-- The directive 9 clerk branch is attributable only to a person
satisfying the DVA section 1 definition of "clerk of the court". The
correspondence between the qualified person and the clerk named in the
disciplinary facts remains an explicit evidence input. Other directive 9
roles are not subjected to the clerk qualification. -/
structure R3282ClerkDisciplinaryDefinitionLink where
  qualification : ClerkQualification
  facts : R3282DisciplinaryFacts
  sameClerkAsDirective9Actor : Prop

def R3282ClerkDisciplinaryDefinitionLinkedCompliant
    (link : R3282ClerkDisciplinaryDefinitionLink) : Prop :=
  R3282DisciplinaryConsequence link.facts ∧
    (link.facts.role = .clerkOfCourt →
      (link.sameClerkAsDirective9Actor ∧
        IsDvaClerkOfCourt link.qualification))

theorem r3282_clerk_disciplinary_route_requires_statutory_qualification
    (link : R3282ClerkDisciplinaryDefinitionLink)
    (h : R3282ClerkDisciplinaryDefinitionLinkedCompliant link)
    (hClerk : link.facts.role = .clerkOfCourt) :
    IsDvaClerkOfCourt link.qualification :=
  (h.2 hClerk).2

theorem r3282_clerk_disciplinary_route_preserves_misconduct_consequence
    (link : R3282ClerkDisciplinaryDefinitionLink)
    (h : R3282ClerkDisciplinaryDefinitionLinkedCompliant link)
    (hFailure : link.facts.failedToComplyWithDirective) :
    link.facts.misconductConstituted ∧
      link.facts.publicServiceRegulationsAndResolution2Applied :=
  h.1 hFailure

theorem r3282_no_specific_time_limit_requires_no_delay
    (f : R3282ServiceAndForwarding)
    (h : R3282ServiceAndForwardingSatisfied f)
    (hno : f.noSpecificTimeLimit) :
    f.servedOrForwardedWithoutDelay := (h.2.1 hno)


/- The Act-level s 18A duties are kept distinct from the evidence about the
particular R.3282 instrument modelled above. -/

/-- Section 18A(1)–(4): statutory lifecycle for clerk-of-court directives. -/
structure Section18AClerkDirectiveFacts where
  directorGeneralIssued : Prop
  directiveCoversClerkFunctions : Prop
  publishedInGazette : Prop
  ministerSubmittedToParliament : Prop
  submittedBeforeTakingEffect : Prop
  adequateDisciplinaryStepsSpecified : Prop
  amendedOrWithdrawn : Prop
  amendedOrWithdrawnInLikeManner : Prop

def Section18AClerkDirectivesCompliant
    (f : Section18AClerkDirectiveFacts) : Prop :=
  f.directorGeneralIssued ∧
    f.directiveCoversClerkFunctions ∧
    f.publishedInGazette ∧
    f.ministerSubmittedToParliament ∧
    f.submittedBeforeTakingEffect ∧
    f.adequateDisciplinaryStepsSpecified ∧
    (f.amendedOrWithdrawn → f.amendedOrWithdrawnInLikeManner)

/-- The two change forms expressly contemplated by s 18A(4). -/
inductive Section18AChangeKind
  | amendment
  | withdrawal
  deriving DecidableEq, Repr

/-- A concrete amendment or withdrawal procedure under s 18A(4).
The four procedure flags mirror the original s 18A(1)–(2) issuance route;
their exact correspondence is checked below rather than left as a free
"like manner" assertion. -/
structure Section18AChangeProcedure where
  changeKind : Section18AChangeKind
  directorGeneralIssuedChange : Prop
  changePublishedInGazette : Prop
  ministerSubmittedChangeToParliament : Prop
  changeSubmittedBeforeTakingEffect : Prop

/-- Like manner means that the amendment/withdrawal follows the same
Director-General issuance, Gazette publication and prior parliamentary
submission route as the original directive. The identity of officeholders
may change over time; this predicate compares statutory process, not persons. -/
def Section18AChangeProcedureMatchesOriginal
    (original : Section18AClerkDirectiveFacts)
    (change : Section18AChangeProcedure) : Prop :=
  change.directorGeneralIssuedChange = original.directorGeneralIssued ∧
    change.changePublishedInGazette = original.publishedInGazette ∧
    change.ministerSubmittedChangeToParliament = original.ministerSubmittedToParliament ∧
    change.changeSubmittedBeforeTakingEffect = original.submittedBeforeTakingEffect

structure Section18AChangeLifecycleLink where
  originalDirectiveFacts : Section18AClerkDirectiveFacts
  changeProcedure : Option Section18AChangeProcedure

def Section18AChangeLifecycleLinkedCompliant
    (link : Section18AChangeLifecycleLink) : Prop :=
  Section18AClerkDirectivesCompliant link.originalDirectiveFacts ∧
    match link.changeProcedure with
    | none => ¬ link.originalDirectiveFacts.amendedOrWithdrawn
    | some change =>
        link.originalDirectiveFacts.amendedOrWithdrawn ∧
        Section18AChangeProcedureMatchesOriginal link.originalDirectiveFacts change

theorem section18a_change_lifecycle_requires_like_manner
    (link : Section18AChangeLifecycleLink)
    (h : Section18AChangeLifecycleLinkedCompliant link)
    (change : Section18AChangeProcedure)
    (hChange : link.changeProcedure = some change) :
    Section18AChangeProcedureMatchesOriginal link.originalDirectiveFacts change := by
  have hSome := h.2
  rw [hChange] at hSome
  exact hSome.2

/-- Section 18A(3) disciplinary coverage uses the DVA's defined
"clerk of the court" class, including an assistant clerk appointed under
Magistrates' Courts Act s 13. This is a class-level link: it does not imply
that every clerk has committed non-compliance. -/
structure Section18AClerkDisciplineClassDefinitionLink where
  directiveFacts : Section18AClerkDirectiveFacts
  disciplinaryClerkClassDefinition : ClerkQualification → Prop

def Section18AClerkDisciplineClassDefinitionLinkedCompliant
    (link : Section18AClerkDisciplineClassDefinitionLink) : Prop :=
  Section18AClerkDirectivesCompliant link.directiveFacts ∧
    (∀ clerk,
      link.disciplinaryClerkClassDefinition clerk ↔ IsDvaClerkOfCourt clerk)

theorem section18a_disciplinary_class_uses_defined_clerk
    (link : Section18AClerkDisciplineClassDefinitionLink)
    (h : Section18AClerkDisciplineClassDefinitionLinkedCompliant link) :
    ∀ clerk,
      link.disciplinaryClerkClassDefinition clerk ↔ IsDvaClerkOfCourt clerk :=
  h.2

/-- The R.3282 directive 9 clerk route is the concrete disciplinary
content relied upon for the Act-level s 18A(3) requirement. The directive
identity, clerk-class qualification and legal adequacy assessment remain
separate explicit links. -/
structure Section18AClerkDisciplineImplementationLink where
  actDirectiveFacts : Section18AClerkDirectiveFacts
  directive9ClerkRoute : R3282ClerkDisciplinaryDefinitionLink
  actDirectiveIdentity : Nat
  directive9InstrumentIdentity : Nat
  adequacyOfDirective9StepsForSection18A3 : Prop

def Section18AClerkDisciplineImplementationLinkedCompliant
    (link : Section18AClerkDisciplineImplementationLink) : Prop :=
  Section18AClerkDirectivesCompliant link.actDirectiveFacts ∧
    R3282ClerkDisciplinaryDefinitionLinkedCompliant link.directive9ClerkRoute ∧
    link.directive9ClerkRoute.facts.role = .clerkOfCourt ∧
    link.actDirectiveIdentity = link.directive9InstrumentIdentity ∧
    link.adequacyOfDirective9StepsForSection18A3

theorem section18a_clerk_discipline_implementation_uses_same_instrument
    (link : Section18AClerkDisciplineImplementationLink)
    (h : Section18AClerkDisciplineImplementationLinkedCompliant link) :
    link.actDirectiveIdentity = link.directive9InstrumentIdentity :=
  h.2.2.2.1

theorem section18a_clerk_discipline_implementation_requires_adequacy_assessment
    (link : Section18AClerkDisciplineImplementationLink)
    (h : Section18AClerkDisciplineImplementationLinkedCompliant link) :
    link.adequacyOfDirective9StepsForSection18A3 :=
  h.2.2.2.2

theorem section18a_clerk_discipline_implementation_preserves_misconduct_consequence
    (link : Section18AClerkDisciplineImplementationLink)
    (h : Section18AClerkDisciplineImplementationLinkedCompliant link)
    (hFailure : link.directive9ClerkRoute.facts.failedToComplyWithDirective) :
    link.directive9ClerkRoute.facts.misconductConstituted ∧
      link.directive9ClerkRoute.facts.publicServiceRegulationsAndResolution2Applied :=
  h.2.1.1 hFailure

theorem section18a_directives_require_director_general
    (f : Section18AClerkDirectiveFacts)
    (h : Section18AClerkDirectivesCompliant f) :
    f.directorGeneralIssued := h.1

theorem section18a_directives_require_gazette_publication
    (f : Section18AClerkDirectiveFacts)
    (h : Section18AClerkDirectivesCompliant f) :
    f.publishedInGazette := h.2.2.1

theorem section18a_directives_require_prior_parliamentary_submission
    (f : Section18AClerkDirectiveFacts)
    (h : Section18AClerkDirectivesCompliant f) :
    f.ministerSubmittedToParliament ∧ f.submittedBeforeTakingEffect :=
  ⟨h.2.2.2.1, h.2.2.2.2.1⟩

theorem section18a_directives_require_disciplinary_steps
    (f : Section18AClerkDirectiveFacts)
    (h : Section18AClerkDirectivesCompliant f) :
    f.adequateDisciplinaryStepsSpecified := h.2.2.2.2.2.1

theorem section18a_disciplinary_definition_link_preserves_directive_compliance
    (link : Section18AClerkDisciplineClassDefinitionLink)
    (h : Section18AClerkDisciplineClassDefinitionLinkedCompliant link) :
    Section18AClerkDirectivesCompliant link.directiveFacts :=
  h.1

theorem section18a_amendment_withdrawal_requires_like_manner
    (f : Section18AClerkDirectiveFacts)
    (h : Section18AClerkDirectivesCompliant f)
    (hChanged : f.amendedOrWithdrawn) :
    f.amendedOrWithdrawnInLikeManner := h.2.2.2.2.2.2 hChanged

end DomesticViolenceAct
