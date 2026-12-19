import DomesticViolence.Instruments

namespace DomesticViolenceAct

/-!
# Section 18B: departmental directive requirements

Formalises statutory minimum content and instrument lifecycle for the five
named Directors-General. It does not invent the contents of an unlocated final
Gazette instrument. Service fields are compliance obligations, not factual
claims that a particular department currently provides them.
-/

inductive Section18BDepartment
  | health | socialDevelopment | basicEducation
  | higherEducationAndTraining | communicationsAndDigitalTechnologies
  deriving DecidableEq, Repr

def section18BJointIssuingDepartments : List Section18BDepartment :=
  [.health, .socialDevelopment, .basicEducation,
   .higherEducationAndTraining, .communicationsAndDigitalTechnologies]

theorem section18b_five_departments : section18BJointIssuingDepartments.length = 5 := by decide

structure Section18BInstrumentEvidence where
  allFiveDirectorsGeneralIssuedJointSet : Prop
  allRequiredCabinetConsultationsCompleted : Prop
  justiceDirectorGeneralConsulted : Prop
  nationalDirectorPublicProsecutionsConsulted : Prop
  sapsNationalCommissionerConsulted : Prop
  publishedInGovernmentGazette : Prop
  submittedToParliamentBeforeTakingEffect : Prop
  effectiveDateEstablished : Prop
  laterAmendmentOrWithdrawalChecked : Prop

def Section18BInstrumentLifecycleEstablished (e : Section18BInstrumentEvidence) : Prop :=
  e.allFiveDirectorsGeneralIssuedJointSet ∧ e.allRequiredCabinetConsultationsCompleted ∧
  e.justiceDirectorGeneralConsulted ∧ e.nationalDirectorPublicProsecutionsConsulted ∧
  e.sapsNationalCommissionerConsulted ∧ e.publishedInGovernmentGazette ∧
  e.submittedToParliamentBeforeTakingEffect ∧ e.effectiveDateEstablished ∧
  e.laterAmendmentOrWithdrawalChecked

theorem section18b_lifecycle_requires_all_five_dgs (e : Section18BInstrumentEvidence)
    (h : Section18BInstrumentLifecycleEstablished e) :
    e.allFiveDirectorsGeneralIssuedJointSet := h.1

theorem section18b_lifecycle_requires_prior_parliamentary_submission
    (e : Section18BInstrumentEvidence) (h : Section18BInstrumentLifecycleEstablished e) :
    e.submittedToParliamentBeforeTakingEffect := h.2.2.2.2.2.2.1

theorem section18b_gazette_alone_does_not_establish_lifecycle
    (e : Section18BInstrumentEvidence) (h : ¬ e.submittedToParliamentBeforeTakingEffect) :
    ¬ Section18BInstrumentLifecycleEstablished e := by
  intro established
  exact h established.2.2.2.2.2.2.1

structure Section18BVulnerablePersonServices where
  childServicesSpecified : Prop
  disabilityAccessibleServicesSpecified : Prop
  olderPersonServicesSpecified : Prop
  ageAndDisabilityAppropriateCommunicationSpecified : Prop
  safeguardingAndFurtherAbusePreventionSpecified : Prop
  referralAndContinuityOfCareSpecified : Prop

def Section18BVulnerableServicesComplete (f : Section18BVulnerablePersonServices) : Prop :=
  f.childServicesSpecified ∧ f.disabilityAccessibleServicesSpecified ∧
  f.olderPersonServicesSpecified ∧ f.ageAndDisabilityAppropriateCommunicationSpecified ∧
  f.safeguardingAndFurtherAbusePreventionSpecified ∧ f.referralAndContinuityOfCareSpecified

structure Section18BAdultServices where
  psychosocialSupportSpecified : Prop
  healthAndClinicalCareSpecified : Prop
  safetyPlanningSpecified : Prop
  shelterAndAlternativeAccommodationReferralSpecified : Prop
  legalAndJusticeInformationSpecified : Prop
  referralPathwaysAndFollowUpSpecified : Prop

def Section18BAdultServicesComplete (f : Section18BAdultServices) : Prop :=
  f.psychosocialSupportSpecified ∧ f.healthAndClinicalCareSpecified ∧ f.safetyPlanningSpecified ∧
  f.shelterAndAlternativeAccommodationReferralSpecified ∧
  f.legalAndJusticeInformationSpecified ∧ f.referralPathwaysAndFollowUpSpecified

structure Section18BSceneAssistance where
  complainantSafetyAndImmediateNeedsSpecified : Prop
  affectedChildrenSafetyAndNeedsSpecified : Prop
  medicalAssistanceOrReferralSpecified : Prop
  shelterAccessAndSafeTransportAssistanceSpecified : Prop
  explanationOfRightsAndAvailableRemediesSpecified : Prop
  evidencePreservationAndReferralSpecified : Prop

def Section18BSceneAssistanceComplete (f : Section18BSceneAssistance) : Prop :=
  f.complainantSafetyAndImmediateNeedsSpecified ∧ f.affectedChildrenSafetyAndNeedsSpecified ∧
  f.medicalAssistanceOrReferralSpecified ∧ f.shelterAccessAndSafeTransportAssistanceSpecified ∧
  f.explanationOfRightsAndAvailableRemediesSpecified ∧ f.evidencePreservationAndReferralSpecified

structure Section18BPublicEducation where
  actRightsAndRemediesExplained : Prop
  functionaryObligationsExplained : Prop
  sapsObligationsExplained : Prop
  complaintInstitutionsIdentified : Prop
  complaintsAgainstFunctionariesExplained : Prop
  complaintsAgainstSapsAndPeaceOfficersExplained : Prop
  accessiblePublicCommunicationSpecified : Prop

def Section18BPublicEducationComplete (f : Section18BPublicEducation) : Prop :=
  f.actRightsAndRemediesExplained ∧ f.functionaryObligationsExplained ∧ f.sapsObligationsExplained ∧
  f.complaintInstitutionsIdentified ∧ f.complaintsAgainstFunctionariesExplained ∧
  f.complaintsAgainstSapsAndPeaceOfficersExplained ∧ f.accessiblePublicCommunicationSpecified

structure Section18BShelterGovernance where
  designationAuthorityAndProcessSpecified : Prop
  accreditationCriteriaSpecified : Prop
  applicationAndAssessmentProcessSpecified : Prop
  serviceStandardsSpecified : Prop
  minimumSafetyAndAccommodationConditionsSpecified : Prop
  staffingAndCompetenceRequirementsSpecified : Prop
  complaintsAndMonitoringMechanismSpecified : Prop
  suspensionOrWithdrawalCriteriaSpecified : Prop

def Section18BShelterGovernanceComplete (f : Section18BShelterGovernance) : Prop :=
  f.designationAuthorityAndProcessSpecified ∧ f.accreditationCriteriaSpecified ∧
  f.applicationAndAssessmentProcessSpecified ∧ f.serviceStandardsSpecified ∧
  f.minimumSafetyAndAccommodationConditionsSpecified ∧ f.staffingAndCompetenceRequirementsSpecified ∧
  f.complaintsAndMonitoringMechanismSpecified ∧ f.suspensionOrWithdrawalCriteriaSpecified

structure Section18BRiskAssessment where
  assessmentTimingAndResponsibleRoleSpecified : Prop
  structuredRiskFactorsSpecified : Prop
  complainantAndChildSafetyNeedsIncluded : Prop
  immediateAndContinuingRiskDistinguished : Prop
  assessmentAndReasonsRecorded : Prop
  serviceOrReferralDecisionLinkedToAssessment : Prop
  reassessmentAndEscalationSpecified : Prop

def Section18BRiskAssessmentComplete (f : Section18BRiskAssessment) : Prop :=
  f.assessmentTimingAndResponsibleRoleSpecified ∧ f.structuredRiskFactorsSpecified ∧
  f.complainantAndChildSafetyNeedsIncluded ∧ f.immediateAndContinuingRiskDistinguished ∧
  f.assessmentAndReasonsRecorded ∧ f.serviceOrReferralDecisionLinkedToAssessment ∧
  f.reassessmentAndEscalationSpecified

structure Section18BDiscipline where
  coveredPersonsAndDutiesIdentified : Prop
  nonComplianceReportingRouteSpecified : Prop
  investigationAndFairProcessSpecified : Prop
  proportionateDisciplinaryStepsSpecified : Prop
  outcomesAndCorrectiveMeasuresRecorded : Prop

def Section18BDisciplineComplete (f : Section18BDiscipline) : Prop :=
  f.coveredPersonsAndDutiesIdentified ∧ f.nonComplianceReportingRouteSpecified ∧
  f.investigationAndFairProcessSpecified ∧ f.proportionateDisciplinaryStepsSpecified ∧
  f.outcomesAndCorrectiveMeasuresRecorded

structure Section18BOperationalContent where
  vulnerableServices : Section18BVulnerablePersonServices
  adultServices : Section18BAdultServices
  sceneAssistance : Section18BSceneAssistance
  publicEducation : Section18BPublicEducation
  shelterGovernance : Section18BShelterGovernance
  riskAssessment : Section18BRiskAssessment
  discipline : Section18BDiscipline

def Section18BOperationalContentComplete (f : Section18BOperationalContent) : Prop :=
  Section18BVulnerableServicesComplete f.vulnerableServices ∧
  Section18BAdultServicesComplete f.adultServices ∧
  Section18BSceneAssistanceComplete f.sceneAssistance ∧
  Section18BPublicEducationComplete f.publicEducation ∧
  Section18BShelterGovernanceComplete f.shelterGovernance ∧
  Section18BRiskAssessmentComplete f.riskAssessment ∧
  Section18BDisciplineComplete f.discipline

theorem complete_section18b_operational_content_covers_discipline
    (f : Section18BOperationalContent) (h : Section18BOperationalContentComplete f) :
    Section18BDisciplineComplete f.discipline := h.2.2.2.2.2.2

end DomesticViolenceAct
