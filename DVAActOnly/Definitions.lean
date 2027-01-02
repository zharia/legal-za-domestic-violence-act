namespace DomesticViolenceAct

/-!
# DVA section 1 definitions used by the Act-only core

Only the DVA's own definitions are formalised. The definition of "older
person" is an express cross-reference to the Older Persons Act; its meaning
is retained as an opaque qualification and is not imported or reconstructed.
-/


/-- The DVA's sheriff definition: the Sheriffs Act appointment tests remain
opaque evidence inputs; the Act-only model preserves the two enacted routes. -/
structure DVASection1SheriffQualificationFacts where
  personIdentity : Nat
  appointedUnderSheriffsActSection2 : Prop
  actingSheriffAppointedUnderSection5 : Prop

def DVASection1SheriffQualifies
    (f : DVASection1SheriffQualificationFacts) : Prop :=
  f.appointedUnderSheriffsActSection2 ∨
  f.actingSheriffAppointedUnderSection5

/-- Canonical source unit: DVA:s1-def:L115:child. The enacted definition is
  the under-18 test; external child-law classifications are not imported. -/
def DVASection1Child (ageInYears : Nat) : Prop :=
  ageInYears < 18

inductive DVASection1Impairment
  | physical
  | sensory
  | communication
  | intellectual
  | mental
  | psychological
  deriving DecidableEq, Repr

inductive DVASection1DisabilitySeverity
  | mild
  | moderate
  | severe
  deriving DecidableEq, Repr

structure DVASection1DisabilityFacts where
  impairment : DVASection1Impairment
  limitationSeverity : DVASection1DisabilitySeverity
  limitationOfFunctionOrDailyActivities : Prop
  impairmentCausesLimitationOfFunctionOrDailyActivities : Prop

def DVASection1DisabilityQualifies
    (f : DVASection1DisabilityFacts) : Prop :=
  (f.limitationSeverity = .moderate ∨ f.limitationSeverity = .severe) ∧
    f.limitationOfFunctionOrDailyActivities ∧
    f.impairmentCausesLimitationOfFunctionOrDailyActivities

inductive DVASection1ProtectedClass
  | child
  | personWithDisability
  | olderPerson
  deriving DecidableEq, Repr

inductive DVASection1ProtectedPersonEvidence
  | child (ageInYears : Nat)
  | personWithDisability (facts : DVASection1DisabilityFacts)
  | olderPerson (qualificationUnderReferencedDefinition : Prop)

def DVASection1ProtectedPersonQualifies :
    DVASection1ProtectedPersonEvidence → Prop
  | .child age => DVASection1Child age
  | .personWithDisability facts => DVASection1DisabilityQualifies facts
  | .olderPerson externalQualification => externalQualification

/-- Identity-bound section 1 protected-person evidence. The status
qualification and the person to whom it applies travel together; consumers
must still join this identity to the subject of their statutory event. -/
structure DVASection1ProtectedPersonFacts where
  personIdentity : Nat
  statusEvidence : DVASection1ProtectedPersonEvidence

@[simp] def DVASection1ProtectedPersonFacts.ofDisability
    (personIdentity : Nat) (facts : DVASection1DisabilityFacts) :
    DVASection1ProtectedPersonFacts :=
  { personIdentity := personIdentity
    statusEvidence := .personWithDisability facts }

def DVASection1ProtectedPersonFactsQualifies
    (facts : DVASection1ProtectedPersonFacts) : Prop :=
  DVASection1ProtectedPersonQualifies facts.statusEvidence

def DVASection1ProtectedPersonClass :
    DVASection1ProtectedPersonEvidence → DVASection1ProtectedClass
  | .child _ => .child
  | .personWithDisability _ => .personWithDisability
  | .olderPerson _ => .olderPerson

theorem dva_s1_child_is_under_eighteen
    (age : Nat) (h : DVASection1ProtectedPersonQualifies (.child age)) :
    age < 18 := h

theorem dva_s1_age_eighteen_is_not_child :
    ¬ DVASection1Child 18 := by
  simp [DVASection1Child]

theorem dva_s1_age_seventeen_is_child :
    DVASection1Child 17 := by
  simp [DVASection1Child]

theorem dva_s1_disability_requires_moderate_to_severe_limitation
    (f : DVASection1DisabilityFacts)
    (h : DVASection1DisabilityQualifies f) :
    f.limitationSeverity = .moderate ∨ f.limitationSeverity = .severe :=
  h.1

theorem dva_s1_disability_requires_functional_or_daily_activity_limitation
    (f : DVASection1DisabilityFacts)
    (h : DVASection1DisabilityQualifies f) :
    f.limitationOfFunctionOrDailyActivities :=
  h.2.1

theorem dva_s1_disability_requires_impairment_causation
    (f : DVASection1DisabilityFacts)
    (h : DVASection1DisabilityQualifies f) :
    f.impairmentCausesLimitationOfFunctionOrDailyActivities :=
  h.2.2

theorem dva_s1_older_person_remains_external_qualification
    (qualification : Prop) :
    DVASection1ProtectedPersonQualifies (.olderPerson qualification) =
      qualification := rfl

def dvaSection1ProtectedClasses : List DVASection1ProtectedClass :=
  [.child,.personWithDisability,.olderPerson]

theorem dva_s1_has_three_protected_person_classes :
    dvaSection1ProtectedClasses.length = 3 := by decide

def dvaSection1ImpairmentKinds : List DVASection1Impairment :=
  [.physical,.sensory,.communication,.intellectual,.mental,.psychological]

theorem dva_s1_disability_has_six_impairment_kinds :
    dvaSection1ImpairmentKinds.length = 6 := by decide


example : ¬ DVASection1ProtectedPersonQualifies (.child 18) := by
  simp [DVASection1ProtectedPersonQualifies,DVASection1Child]

example : DVASection1ProtectedPersonQualifies
    (.personWithDisability
      { impairment := .sensory
        limitationSeverity := .moderate
        limitationOfFunctionOrDailyActivities := True
        impairmentCausesLimitationOfFunctionOrDailyActivities := True }) := by
  simp [DVASection1ProtectedPersonQualifies,DVASection1DisabilityQualifies]

example : ¬ DVASection1ProtectedPersonQualifies
    (.personWithDisability
      { impairment := .physical
        limitationSeverity := .severe
        limitationOfFunctionOrDailyActivities := False
        impairmentCausesLimitationOfFunctionOrDailyActivities := True }) := by
  simp [DVASection1ProtectedPersonQualifies,DVASection1DisabilityQualifies]


example : ¬ DVASection1ProtectedPersonQualifies
    (.personWithDisability
      { impairment := .physical
        limitationSeverity := .mild
        limitationOfFunctionOrDailyActivities := True
        impairmentCausesLimitationOfFunctionOrDailyActivities := True }) := by
  simp [DVASection1ProtectedPersonQualifies,DVASection1DisabilityQualifies]

example : ¬ DVASection1ProtectedPersonQualifies
    (.personWithDisability
      { impairment := .communication
        limitationSeverity := .moderate
        limitationOfFunctionOrDailyActivities := True
        impairmentCausesLimitationOfFunctionOrDailyActivities := False }) := by
  simp [DVASection1ProtectedPersonQualifies,DVASection1DisabilityQualifies]



/-! Section 1: statutory functionary classes. Qualification under each
external professional or public-service definition is retained as an opaque
input; the DVA's own list and s 2A(1) designation route are explicit. -/

/-- Section 2A(1): the Minister's designation must use a Gazette notice
and identify one of the two alternative statutory classes of person. -/
inductive DVASection2A1DesignationRoute
  | personBelongingToClassOrCategory
  | personEmployedByClassOrCategoryOfEntities
  deriving DecidableEq, Repr

def dvaSection2A1DesignationRoutes : List DVASection2A1DesignationRoute :=
  [.personBelongingToClassOrCategory,
   .personEmployedByClassOrCategoryOfEntities]

theorem dva_s2a1_has_two_designation_routes :
    dvaSection2A1DesignationRoutes.length = 2 := by decide

structure DVASection2A1DesignationFacts where
  /-- Identity of the person covered by this designation record. -/
  designatedPersonIdentity : Nat
  ministerDesignatesPersonOrCategory : Prop
  designationRoute : DVASection2A1DesignationRoute
  /-- The person belongs to the designated class/category route in s 2A(1)(a). -/
  personBelongsToDesignatedClassOrCategory : Prop
  /-- The person is employed by an entity within the designated class/category route in s 2A(1)(b). -/
  personEmployedByEntityWithinDesignatedClassOrCategory : Prop
  designationPublishedByNoticeInGazette : Prop

def DVASection2A1DesignationValid
    (f : DVASection2A1DesignationFacts) : Prop :=
  f.ministerDesignatesPersonOrCategory ∧
    f.designationPublishedByNoticeInGazette ∧
    (match f.designationRoute with
      | .personBelongingToClassOrCategory =>
          f.personBelongsToDesignatedClassOrCategory
      | .personEmployedByClassOrCategoryOfEntities =>
          f.personEmployedByEntityWithinDesignatedClassOrCategory)

/-- DVA source unit `DVA:s1-def:L548:social-worker`. The external Social
Service Professions Act registration test remains opaque; the qualification is nevertheless attached to the identified person. -/
structure DVASection1SocialWorkerFacts where
  personIdentity : Nat
  qualifiesUnderReferencedDefinition : Prop

def DVASection1SocialWorkerQualifies
    (facts : DVASection1SocialWorkerFacts) : Prop :=
  facts.qualifiesUnderReferencedDefinition

inductive DVASection1FunctionaryEvidence
  | medicalPractitioner (qualification : Prop)
  | healthCarePersonnel (qualification : Prop)
  | socialWorker (facts : DVASection1SocialWorkerFacts)
  | publicHealthEstablishmentOfficial (qualification : Prop)
  | educator (qualification : Prop)
  | careGiver (qualification : Prop)
  | additionalPersonDesignatedUnderSection2A1 (designation : DVASection2A1DesignationFacts)

def DVASection1FunctionaryQualifies :
    DVASection1FunctionaryEvidence → Prop
  | .medicalPractitioner qualification => qualification
  | .healthCarePersonnel qualification => qualification
  | .socialWorker facts => DVASection1SocialWorkerQualifies facts
  | .publicHealthEstablishmentOfficial qualification => qualification
  | .educator qualification => qualification
  | .careGiver qualification => qualification
  | .additionalPersonDesignatedUnderSection2A1 designation => DVASection2A1DesignationValid designation

def dvaSection1FunctionaryClasses : List String :=
  ["medical practitioner","health care personnel","social worker",
   "public health establishment official","educator","care giver",
   "additional person designated under s 2A(1)"]

theorem dva_s1_functionary_has_seven_statutory_routes :
    dvaSection1FunctionaryClasses.length = 7 := by decide

example : DVASection1FunctionaryQualifies
    (.socialWorker
      { personIdentity := 77
        qualifiesUnderReferencedDefinition := True }) := by
  simp [DVASection1FunctionaryQualifies,DVASection1SocialWorkerQualifies]

example : ¬ DVASection1FunctionaryQualifies
    (.socialWorker
      { personIdentity := 77
        qualifiesUnderReferencedDefinition := False }) := by
  simp [DVASection1FunctionaryQualifies,DVASection1SocialWorkerQualifies]

example : ¬ DVASection1FunctionaryQualifies
    (.additionalPersonDesignatedUnderSection2A1
      { designatedPersonIdentity := 13
        ministerDesignatesPersonOrCategory := True
        designationRoute := .personBelongingToClassOrCategory
        personBelongsToDesignatedClassOrCategory := False
        personEmployedByEntityWithinDesignatedClassOrCategory := True
        designationPublishedByNoticeInGazette := True }) := by
  unfold DVASection1FunctionaryQualifies DVASection2A1DesignationValid
  decide

example : ¬ DVASection1FunctionaryQualifies
    (.additionalPersonDesignatedUnderSection2A1
      { designatedPersonIdentity := 14
        ministerDesignatesPersonOrCategory := True
        designationRoute := .personEmployedByClassOrCategoryOfEntities
        personBelongsToDesignatedClassOrCategory := True
        personEmployedByEntityWithinDesignatedClassOrCategory := False
        designationPublishedByNoticeInGazette := True }) := by
  unfold DVASection1FunctionaryQualifies DVASection2A1DesignationValid
  decide

theorem dva_s1_designated_person_requires_section2a1_designation_and_route_evidence
    (designation : DVASection2A1DesignationFacts)
    (h : DVASection1FunctionaryQualifies
      (.additionalPersonDesignatedUnderSection2A1 designation)) :
    DVASection2A1DesignationValid designation := h



example : ¬ DVASection1FunctionaryQualifies
    (.additionalPersonDesignatedUnderSection2A1
      { designatedPersonIdentity := 11
        ministerDesignatesPersonOrCategory := True
        designationRoute := .personBelongingToClassOrCategory
        personBelongsToDesignatedClassOrCategory := True
        personEmployedByEntityWithinDesignatedClassOrCategory := False
        designationPublishedByNoticeInGazette := False }) := by
  unfold DVASection1FunctionaryQualifies DVASection2A1DesignationValid
  decide

example : ¬ DVASection1FunctionaryQualifies
    (.additionalPersonDesignatedUnderSection2A1
      { designatedPersonIdentity := 12
        ministerDesignatesPersonOrCategory := False
        designationRoute := .personEmployedByClassOrCategoryOfEntities
        personBelongsToDesignatedClassOrCategory := False
        personEmployedByEntityWithinDesignatedClassOrCategory := True
        designationPublishedByNoticeInGazette := True }) := by
  unfold DVASection1FunctionaryQualifies DVASection2A1DesignationValid
  decide



/-- Section 1 "prescribed": a matter is prescribed only where a
regulation made under DVA section 19 provides for it. The regulation's
contents and legal operation remain opaque; this records only the DVA
definition's statutory source condition. -/
structure DVASection1PrescribedEvidence where
  matterIdentity : Nat
  providedForBySection19Regulation : Prop

def DVASection1PrescribedQualifies
    (evidence : DVASection1PrescribedEvidence) : Prop :=
  evidence.providedForBySection19Regulation

/-- The currently formalised section 1 prescribed-use sites. This is a
bounded inventory, not a claim that the whole-Act A5 audit is complete. -/
inductive DVASection1PrescribedConsumerUse
  | section2NoticeInformation
  | section2ExplanationManner
  | section2AReportForm
  | section2AReportManner
  | section2BReportForm
  | section2BReportManner
  | section3ShelterHealthList
  | section3NoticeInformation
  | section4ApplicationForm
  | section4ApplicationManner
  | section4ClerkInformationManner
  | section4OtherPrescribedInformation
  | section4AApplicationForm
  | section4AApplicationManner
  | section4ANoticeForm
  | section4ANoticeServiceManner
  | section4AClerkNotificationForm
  | section4AClerkNotificationManner
  | section4AOtherPrescribedInformation
  | section4AExecutionManner
  | section4AExpiryReportInformation
  | section4AExpiryReportManner
  | section5ASubpoenaManner
  | section5InterimOrderForm
  | section5RespondentServiceManner
  | section5InterimOrderNotificationForm
  | section5InterimOrderNotificationManner
  | section5NoOrderServiceManner
  | section5NoOrderShowCauseNotice
  | section5NoOrderNotificationForm
  | section5NoOrderNotificationManner
  | section5PostRespondentNotificationForm
  | section5PostRespondentNotificationManner
  | section5ComplainantServiceManner
  | section5PoliceStationForwardingManner
  | section6FinalOrderFormS1
  | section6FinalOrderFormS1A
  | section6FinalOrderFormS4
  | section6ExtendedDateNotificationForm
  | section6ExtendedDateNotificationManner
  | section6NewReturnDateNotificationForm
  | section6NewReturnDateNotificationManner
  | section6FinalOrderServiceManner
  | section6PoliceForwardingManner
  | section8WarrantAuthorisationForm
  | section8FurtherWarrantAffidavitForm
  | section8BreachAffidavitForm
  | section8BreachNoticeForm
  | section9FinalOrderNotificationManner
  | section10VariationApplicationManner
  | section10VariationOutcomeNotice
  | section13OrdinaryServiceManner
  | section13AlternativeServiceManner
  | section5BDirectionForm
  | section5BInformationFurnishingManner
  | section5BInformationAffidavitForm
  | section5BDirectionServiceManner
  | section5BProviderApplicationManner
  | section5BProviderApplicationAffidavitForm
  | section5BProviderApplicationAdditionalEvidenceManner
  | section5BProviderApplicationOutcomeNoticeForm
  | section5BProviderApplicationOutcomeNoticeManner
  | section5BRemovalOrderForm
  | section5BRemovalOrderManner
  | section5BProviderChallengeManner
  | section5BProviderChallengeAffidavitForm
  | section5BChallengeAdditionalEvidenceManner
  | section5BChallengeAdditionalEvidenceAffidavitForm
  | section5BChallengeOutcomeNoticeForm
  | section5BChallengeOutcomeNoticeManner
  | section5BProviderListChangeNotificationManner
  | section5BProviderListProvisionManner
  deriving DecidableEq, Repr

def dvaSection1PrescribedConsumerUses :
    List DVASection1PrescribedConsumerUse :=
  [ .section2NoticeInformation
  , .section2ExplanationManner
  , .section2AReportForm
  , .section2AReportManner
  , .section2BReportForm
  , .section2BReportManner
  , .section3ShelterHealthList
  , .section3NoticeInformation
  , .section4ApplicationForm
  , .section4ApplicationManner
  , .section4ClerkInformationManner
  , .section4OtherPrescribedInformation
  , .section4AApplicationForm
  , .section4AApplicationManner
  , .section4ANoticeForm
  , .section4ANoticeServiceManner
  , .section4AClerkNotificationForm
  , .section4AClerkNotificationManner
  , .section4AOtherPrescribedInformation
  , .section4AExecutionManner
  , .section4AExpiryReportInformation
  , .section4AExpiryReportManner
  , .section5ASubpoenaManner
  , .section5InterimOrderForm
  , .section5RespondentServiceManner
  , .section5InterimOrderNotificationForm
  , .section5InterimOrderNotificationManner
  , .section5NoOrderServiceManner
  , .section5NoOrderShowCauseNotice
  , .section5NoOrderNotificationForm
  , .section5NoOrderNotificationManner
  , .section5PostRespondentNotificationForm
  , .section5PostRespondentNotificationManner
  , .section5ComplainantServiceManner
  , .section5PoliceStationForwardingManner
  , .section6FinalOrderFormS1
  , .section6FinalOrderFormS1A
  , .section6FinalOrderFormS4
  , .section6ExtendedDateNotificationForm
  , .section6ExtendedDateNotificationManner
  , .section6NewReturnDateNotificationForm
  , .section6NewReturnDateNotificationManner
  , .section6FinalOrderServiceManner
  , .section6PoliceForwardingManner
  , .section8WarrantAuthorisationForm
  , .section8FurtherWarrantAffidavitForm
  , .section8BreachAffidavitForm
  , .section8BreachNoticeForm
  , .section9FinalOrderNotificationManner
  , .section10VariationApplicationManner
  , .section10VariationOutcomeNotice
  , .section13OrdinaryServiceManner
  , .section13AlternativeServiceManner
  , .section5BDirectionForm
  , .section5BInformationFurnishingManner
  , .section5BInformationAffidavitForm
  , .section5BDirectionServiceManner
  , .section5BProviderApplicationManner
  , .section5BProviderApplicationAffidavitForm
  , .section5BProviderApplicationAdditionalEvidenceManner
  , .section5BProviderApplicationOutcomeNoticeForm
  , .section5BProviderApplicationOutcomeNoticeManner
  , .section5BRemovalOrderForm
  , .section5BRemovalOrderManner
  , .section5BProviderChallengeManner
  , .section5BProviderChallengeAffidavitForm
  , .section5BChallengeAdditionalEvidenceManner
  , .section5BChallengeAdditionalEvidenceAffidavitForm
  , .section5BChallengeOutcomeNoticeForm
  , .section5BChallengeOutcomeNoticeManner
  , .section5BProviderListChangeNotificationManner
  , .section5BProviderListProvisionManner
  ]

theorem dva_s1_prescribed_consumer_inventory_exact_length :
    dvaSection1PrescribedConsumerUses.length = 72 := by decide

theorem dva_s1_prescribed_consumer_inventory_nodup :
    dvaSection1PrescribedConsumerUses.Nodup := by decide

theorem dva_s1_prescribed_consumer_inventory_complete
    (useSite : DVASection1PrescribedConsumerUse) :
    useSite ∈ dvaSection1PrescribedConsumerUses := by
  cases useSite <;> decide

/-- Typed evidence for one specific section 1 prescribed-use site. -/
structure DVASection1PrescribedUseEvidence where
  useSite : DVASection1PrescribedConsumerUse
  eventIdentity : Nat
  matterIdentity : Nat
  prescribedMatter : DVASection1PrescribedEvidence

def DVASection1PrescribedUseEvidenceQualifies
    (evidence : DVASection1PrescribedUseEvidence)
    (expectedUse : DVASection1PrescribedConsumerUse)
    (expectedEventIdentity expectedMatterIdentity : Nat) : Prop :=
  evidence.useSite = expectedUse ∧
    evidence.eventIdentity = expectedEventIdentity ∧
    evidence.matterIdentity = expectedMatterIdentity ∧
    evidence.prescribedMatter.matterIdentity = expectedMatterIdentity ∧
    DVASection1PrescribedQualifies evidence.prescribedMatter

theorem dva_s1_prescribed_use_evidence_binds_event_and_matter
    (evidence : DVASection1PrescribedUseEvidence)
    (h : DVASection1PrescribedUseEvidenceQualifies evidence
      evidence.useSite evidence.eventIdentity evidence.matterIdentity) :
    evidence.prescribedMatter.matterIdentity = evidence.matterIdentity ∧
      DVASection1PrescribedQualifies evidence.prescribedMatter := by
  exact ⟨h.2.2.2.1, h.2.2.2.2⟩

theorem dva_s1_prescribed_requires_section19_regulation
    (evidence : DVASection1PrescribedEvidence)
    (h : DVASection1PrescribedQualifies evidence) :
    evidence.providedForBySection19Regulation :=
  h

example : DVASection1PrescribedQualifies
    { matterIdentity := 1
      providedForBySection19Regulation := True } := by
  simp [DVASection1PrescribedQualifies]

example : ¬ DVASection1PrescribedQualifies
    { matterIdentity := 1
      providedForBySection19Regulation := False } := by
  simp [DVASection1PrescribedQualifies]

end DomesticViolenceAct
