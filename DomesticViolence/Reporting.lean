import DomesticViolence.Model
import DomesticViolence.Definitions

/-!
# Sections 2A and 2B — reporting duties and protections

This module separates the occupational functionary route in section 2A from
the general adult-reporting route in section 2B. Open-textured epistemic
thresholds and the evaluation of information remain explicit inputs; the
model does not infer that an allegation is true.
-/

namespace DomesticViolenceAct

inductive VulnerableComplainantClass
  | child
  | personWithDisability
  | olderPerson
  deriving DecidableEq, Repr

inductive ReportRecipient
  | socialWorker
  | sapsMember
  deriving DecidableEq, Repr

/-- Evidence and process facts for the functionary route in section 2A(2). -/
structure Section2AReportFacts where
  protectedClass : VulnerableComplainantClass
  reporterIsFunctionary : Prop
  obtainedInCourseOfDuties : Prop
  informationEvaluated : Prop
  reasonableGroundsBeliefOrSuspicion : ReasonableGroundsAssessment
  reportCompletedWithoutDelay : Prop
  prescribedFormUsed : Prop
  reasonsRecorded : Prop
  recipient : ReportRecipient
  /-- Identity of the selected social-worker or SAPS-member recipient. -/
  recipientIdentity : Option Nat := none
  submittedInPrescribedManner : Prop
  riskAssessmentConducted : Prop
  /-- Stable report and functionary identities for cross-section protection links. -/
  reportIdentity : Option Nat := none
  reporterIdentity : Option Nat := none
  /-- Incident and complainant referenced by this report. -/
  incidentIdentity : Option Nat := none
  complainantIdentity : Option Nat := none

/-- The section 2A(2) mandatory core. Further services under paragraph (c)
remain discretionary and are not made a condition of compliance. -/
def Section2ACompliant (f : Section2AReportFacts) : Prop :=
  f.reporterIsFunctionary ∧
  f.obtainedInCourseOfDuties ∧
  f.informationEvaluated ∧
  f.reasonableGroundsBeliefOrSuspicion.FunctionaryDetermined ∧
  f.reportCompletedWithoutDelay ∧
  f.prescribedFormUsed ∧
  f.reasonsRecorded ∧
  f.submittedInPrescribedManner ∧
  f.riskAssessmentConducted

theorem section2a_compliance_requires_all_mandatory_steps
    (f : Section2AReportFacts) (h : Section2ACompliant f) :
    f.reporterIsFunctionary ∧
    f.obtainedInCourseOfDuties ∧
    f.informationEvaluated ∧
    f.reasonableGroundsBeliefOrSuspicion.FunctionaryDetermined ∧
    f.reportCompletedWithoutDelay ∧
    f.prescribedFormUsed ∧
    f.reasonsRecorded ∧
    f.submittedInPrescribedManner ∧
    f.riskAssessmentConducted := h


/-- Section 2A report-to-definition join: the incident and complainant
identities in the report must be the ones whose section 1 definition evidence
qualifies. The model does not treat a report as a judicial finding. -/
structure Section2AReportDefinitionLink where
  reportFacts : Section2AReportFacts
  definitionFacts : DomesticViolenceDefinitionFacts

def Section2AReportDefinitionLinkedCompliant
    (link : Section2AReportDefinitionLink) : Prop :=
  Section2ACompliant link.reportFacts ∧
    DomesticViolenceDefinitionQualifies link.definitionFacts ∧
    link.reportFacts.incidentIdentity = some link.definitionFacts.classification.incident ∧
    link.reportFacts.complainantIdentity = some link.definitionFacts.classification.target

theorem section2a_report_definition_requires_same_incident
    (link : Section2AReportDefinitionLink)
    (h : Section2AReportDefinitionLinkedCompliant link) :
    link.reportFacts.incidentIdentity =
      some link.definitionFacts.classification.incident := h.2.2.1

theorem section2a_report_definition_requires_same_complainant
    (link : Section2AReportDefinitionLink)
    (h : Section2AReportDefinitionLinkedCompliant link) :
    link.reportFacts.complainantIdentity =
      some link.definitionFacts.classification.target := h.2.2.2




/-! ## Section 1 protected-person status consumed by sections 2A and 2B -/

/-- The section 2A/2B protected-person labels are supported by the corresponding
section 1 status evidence. Older-person status is imported from the Older
Persons Act; this model deliberately supplies no substitute age threshold. -/
structure VulnerableComplainantQualification where
  protectedClass : VulnerableComplainantClass
  personIdentity : Person
  ageInYears : Option Nat := none
  disabilityEvidence : Option DisabilityStatus := none
  olderPersonEvidence : Option OlderPersonStatus := none

def VulnerableComplainantQualification.Qualifies
    (q : VulnerableComplainantQualification) : Prop :=
  match q.protectedClass with
  | .child => ∃ age, q.ageInYears = some age ∧ IsChild age
  | .personWithDisability =>
      ∃ evidence, q.disabilityEvidence = some evidence ∧
        IsDvaDisability evidence
  | .olderPerson =>
      ∃ evidence, q.olderPersonEvidence = some evidence ∧
        evidence.qualifiesUnderOlderPersonsAct

/-- The section 2A report's protected class and complainant must be the
qualified person whose identity is also the section 1 definition target. -/
structure Section2AProtectedComplainantLink where
  reportLink : Section2AReportDefinitionLink
  qualification : VulnerableComplainantQualification

def Section2AProtectedComplainantLinkedCompliant
    (link : Section2AProtectedComplainantLink) : Prop :=
  Section2AReportDefinitionLinkedCompliant link.reportLink ∧
    link.qualification.Qualifies ∧
    link.reportLink.reportFacts.protectedClass = link.qualification.protectedClass ∧
    link.reportLink.reportFacts.complainantIdentity =
      some link.qualification.personIdentity ∧
    link.reportLink.definitionFacts.classification.target =
      link.qualification.personIdentity





/-- Section 2A(2)(c) is a power after risk-assessment evaluation, not an
additional mandatory element of the reporting duty. -/
structure Section2AFurtherServicesFacts where
  compliantReport : Prop
  riskAssessmentEvaluated : Prop
  servicesProvidedOrReferralMade : Prop
  /-- The report to which the further-services decision relates. -/
  reportIdentity : Option Nat := none
  /-- The functionary whose report occasioned the further-services decision. -/
  reporterIdentity : Option Nat := none

def Section2AMayProvideFurtherServices (f : Section2AFurtherServicesFacts) : Prop :=
  f.compliantReport ∧ f.riskAssessmentEvaluated ∧ f.servicesProvidedOrReferralMade

/-- Section 2A(2)(c): further services or referral are linked to the same
completed, risk-assessed report and functionary. The discretionary service
decision is not turned into a mandatory element of s 2A(2)(a)–(b). -/
structure Section2AFurtherServicesReportLink where
  reportFacts : Section2AReportFacts
  furtherServicesFacts : Section2AFurtherServicesFacts
  reportIdentity : Nat
  reporterIdentity : Nat

def Section2AFurtherServicesReportLinked
    (link : Section2AFurtherServicesReportLink) : Prop :=
  Section2ACompliant link.reportFacts ∧
    Section2AMayProvideFurtherServices link.furtherServicesFacts ∧
    link.reportFacts.reportIdentity = some link.reportIdentity ∧
    link.furtherServicesFacts.reportIdentity = some link.reportIdentity ∧
    link.reportFacts.reporterIdentity = some link.reporterIdentity ∧
    link.furtherServicesFacts.reporterIdentity = some link.reporterIdentity

theorem section2a_further_services_require_same_report
    (link : Section2AFurtherServicesReportLink)
    (h : Section2AFurtherServicesReportLinked link) :
    link.reportFacts.reportIdentity = link.furtherServicesFacts.reportIdentity := by
  rw [h.2.2.1, h.2.2.2.1]

theorem section2a_further_services_require_same_functionary
    (link : Section2AFurtherServicesReportLink)
    (h : Section2AFurtherServicesReportLinked link) :
    link.reportFacts.reporterIdentity = link.furtherServicesFacts.reporterIdentity := by
  rw [h.2.2.2.2.1, h.2.2.2.2.2]

/-- Section 2A(2): the person counted as the functionary reporter
must be the same identified person whose qualification satisfies one of
the statutory functionary routes in section 1. -/
structure Section2AFunctionaryDefinitionLink where
  facts : Section2AReportFacts
  reporterIdentity : Nat
  reporterQualification : FunctionaryQualification

def Section2AFunctionaryDefinitionLinkedCompliant
    (link : Section2AFunctionaryDefinitionLink) : Prop :=
  Section2ACompliant link.facts ∧
    link.facts.reporterIdentity = some link.reporterIdentity ∧
    IsFunctionary link.reporterQualification

theorem section2a_reporter_requires_defined_functionary_qualification
    (link : Section2AFunctionaryDefinitionLink)
    (h : Section2AFunctionaryDefinitionLinkedCompliant link) :
    IsFunctionary link.reporterQualification :=
  h.2.2

theorem section2a_functionary_reporter_requires_identity
    (link : Section2AFunctionaryDefinitionLink)
    (h : Section2AFunctionaryDefinitionLinkedCompliant link) :
    link.facts.reporterIdentity = some link.reporterIdentity :=
  h.2.1

/-- Section 2B(1) distinguishes an individual social worker from the South
African Police Service as an institution. It does not say "a member" here. -/
inductive Section2BInitialRecipient
  | socialWorker
  | southAfricanPoliceService
  deriving DecidableEq, Repr

/-- Evidence for the initial recipient. The social-worker branch carries
the defined professional qualification and identity; the institutional SAPS
branch deliberately carries no individual member qualification. -/
inductive Section2BInitialRecipientEvidence
  | socialWorker (identity : Nat) (qualification : SocialWorkerQualification)
  | southAfricanPoliceService

def Section2BInitialRecipientDefinitionLinked
    (recipient : Section2BInitialRecipient)
    (recipientIdentity : Option Nat)
    (evidence : Section2BInitialRecipientEvidence) : Prop :=
  match recipient, evidence with
  | .socialWorker, .socialWorker identity qualification =>
      recipientIdentity = some identity ∧ IsDvaSocialWorker qualification
  | .southAfricanPoliceService, .southAfricanPoliceService =>
      recipientIdentity = none
  | _, _ => False

/-- Section 2B's residual reporting duty is imposed on an adult
person. The age threshold is inclusive: a person is an adult from age 18.
This qualification is distinct from the reporter's knowledge/reasonable-
grounds threshold and from the report-recipient qualifications. -/
structure Section2BAdultReporterQualification where
  reporterIdentity : Nat
  ageInYears : Nat

def IsDvaAdultReporter (qualification : Section2BAdultReporterQualification) : Prop :=
  18 ≤ qualification.ageInYears

/-- Evidence and process facts for the residual adult route in section 2B(1)-(2).
The exclusion of section 2A(2) cases is explicit. -/
structure Section2BReportFacts where
  notSection2AFunctionaryCircumstances : Prop
  reporterIsAdult : Prop
  protectedClass : VulnerableComplainantClass
  knows : Prop
  reasonableGroundsAssessment : ReasonableGroundsAssessment
  reportMadeAsSoonAsPossible : Prop
  prescribedFormUsed : Prop
  reasonsRecorded : Prop
  /-- Initial recipient under s 2B(1): social worker or the SAPS institution. -/
  initialRecipient : Section2BInitialRecipient
  initialRecipientIdentity : Option Nat := none
  /-- Recipient of the prescribed submission under s 2B(2)(c). -/
  submissionRecipient : ReportRecipient
  submissionRecipientIdentity : Option Nat := none
  submittedInPrescribedManner : Prop
  /-- Stable report and adult-reporter identities for s 2B(3) protections. -/
  reportIdentity : Option Nat := none
  reporterIdentity : Option Nat := none
  /-- Incident and complainant referenced by this report. -/
  incidentIdentity : Option Nat := none
  complainantIdentity : Option Nat := none

def Section2BReportingEpistemicTrigger (f : Section2BReportFacts) : Prop :=
  f.knows ∨ f.reasonableGroundsAssessment.AdultReporterDetermined

def Section2BCompliant (f : Section2BReportFacts) : Prop :=
  f.notSection2AFunctionaryCircumstances ∧
  f.reporterIsAdult ∧
  Section2BReportingEpistemicTrigger f ∧
  f.reportMadeAsSoonAsPossible ∧
  f.prescribedFormUsed ∧
  f.reasonsRecorded ∧
  f.submittedInPrescribedManner

theorem section2b_compliance_requires_residual_adult_route
    (f : Section2BReportFacts) (h : Section2BCompliant f) :
    f.notSection2AFunctionaryCircumstances ∧ f.reporterIsAdult := ⟨h.1,h.2.1⟩

theorem section2b_compliance_requires_form_reasons_and_submission
    (f : Section2BReportFacts) (h : Section2BCompliant f) :
    f.prescribedFormUsed ∧ f.reasonsRecorded ∧ f.submittedInPrescribedManner :=
  ⟨h.2.2.2.2.1, h.2.2.2.2.2.1, h.2.2.2.2.2.2⟩


/-- Section 2B has the same incident/complainant join, independently of the
residual adult-reporter and recipient-stage conditions. -/
structure Section2BReportDefinitionLink where
  reportFacts : Section2BReportFacts
  definitionFacts : DomesticViolenceDefinitionFacts

def Section2BReportDefinitionLinkedCompliant
    (link : Section2BReportDefinitionLink) : Prop :=
  Section2BCompliant link.reportFacts ∧
    DomesticViolenceDefinitionQualifies link.definitionFacts ∧
    link.reportFacts.incidentIdentity = some link.definitionFacts.classification.incident ∧
    link.reportFacts.complainantIdentity = some link.definitionFacts.classification.target

theorem section2b_report_definition_requires_same_incident
    (link : Section2BReportDefinitionLink)
    (h : Section2BReportDefinitionLinkedCompliant link) :
    link.reportFacts.incidentIdentity =
      some link.definitionFacts.classification.incident := h.2.2.1

theorem section2b_report_definition_requires_same_complainant
    (link : Section2BReportDefinitionLink)
    (h : Section2BReportDefinitionLinkedCompliant link) :
    link.reportFacts.complainantIdentity =
      some link.definitionFacts.classification.target := h.2.2.2

structure Section2BProtectedComplainantLink where
  reportLink : Section2BReportDefinitionLink
  qualification : VulnerableComplainantQualification

def Section2BProtectedComplainantLinkedCompliant
    (link : Section2BProtectedComplainantLink) : Prop :=
  Section2BReportDefinitionLinkedCompliant link.reportLink ∧
    link.qualification.Qualifies ∧
    link.reportLink.reportFacts.protectedClass = link.qualification.protectedClass ∧
    link.reportLink.reportFacts.complainantIdentity =
      some link.qualification.personIdentity ∧
    link.reportLink.definitionFacts.classification.target =
      link.qualification.personIdentity

theorem section2a_protected_complainant_requires_qualified_status
    (link : Section2AProtectedComplainantLink)
    (h : Section2AProtectedComplainantLinkedCompliant link) :
    link.qualification.Qualifies := h.2.1

theorem section2b_protected_complainant_requires_qualified_status
    (link : Section2BProtectedComplainantLink)
    (h : Section2BProtectedComplainantLinkedCompliant link) :
    link.qualification.Qualifies := h.2.1


/-- Section 2B(1)-(2): bind the adult status asserted in the report
record to an identified reporter whose age satisfies the statutory threshold.
No identity equality is imposed between the initial recipient and the
prescribed-submission recipient; those remain distinct procedural stages. -/
structure Section2BAdultReporterDefinitionLink where
  facts : Section2BReportFacts
  qualification : Section2BAdultReporterQualification

def Section2BAdultReporterDefinitionLinkedCompliant
    (link : Section2BAdultReporterDefinitionLink) : Prop :=
  Section2BCompliant link.facts ∧
    link.facts.reporterIsAdult ∧
    link.facts.reporterIdentity = some link.qualification.reporterIdentity ∧
    IsDvaAdultReporter link.qualification

theorem section2b_reporter_requires_adult_age_qualification
    (link : Section2BAdultReporterDefinitionLink)
    (h : Section2BAdultReporterDefinitionLinkedCompliant link) :
    IsDvaAdultReporter link.qualification :=
  h.2.2.2

theorem section2b_reporter_identity_is_bound_to_age_evidence
    (link : Section2BAdultReporterDefinitionLink)
    (h : Section2BAdultReporterDefinitionLinkedCompliant link) :
    link.facts.reporterIdentity = some link.qualification.reporterIdentity :=
  h.2.2.1

theorem section2b_adult_threshold_is_inclusive
    (link : Section2BAdultReporterDefinitionLink)
    (h : Section2BAdultReporterDefinitionLinkedCompliant link) :
    18 ≤ link.qualification.ageInYears :=
  section2b_reporter_requires_adult_age_qualification link h

inductive ReportRecipientQualification
  | socialWorker (qualification : SocialWorkerQualification)
  | sapsMember (qualification : SAPSMemberQualification)

def ReportRecipientQualificationMatches
    (recipient : ReportRecipient)
    (qualification : ReportRecipientQualification) : Prop :=
  match recipient, qualification with
  | .socialWorker, .socialWorker socialWorker =>
      IsDvaSocialWorker socialWorker
  | .sapsMember, .sapsMember sapsMember =>
      IsDvaSAPSMember sapsMember
  | _, _ => False

structure ReportRecipientDefinitionLink where
  qualificationIdentity : Nat
  qualification : ReportRecipientQualification

def ReportRecipientDefinitionLinked
    (recipient : ReportRecipient)
    (recipientIdentity : Option Nat)
    (link : ReportRecipientDefinitionLink) : Prop :=
  recipientIdentity = some link.qualificationIdentity ∧
    ReportRecipientQualificationMatches recipient link.qualification

/-- Section 2A(2): linked compliance adds the section 1 qualification and
same-identity check for the selected report recipient. -/
structure Section2ARecipientDefinitionLink where
  facts : Section2AReportFacts
  recipientLink : ReportRecipientDefinitionLink

def Section2ARecipientDefinitionLinkedCompliant
    (link : Section2ARecipientDefinitionLink) : Prop :=
  Section2ACompliant link.facts ∧
    ReportRecipientDefinitionLinked link.facts.recipient
      link.facts.recipientIdentity link.recipientLink

/-- Section 2B has two distinct recipient stages: the initial report under
s 2B(1), and prescribed submission under s 2B(2)(c). No same-recipient
identity requirement is invented between those stages. -/
structure Section2BRecipientDefinitionLink where
  facts : Section2BReportFacts
  initialRecipientEvidence : Section2BInitialRecipientEvidence
  submissionRecipientLink : ReportRecipientDefinitionLink

def Section2BRecipientDefinitionLinkedCompliant
    (link : Section2BRecipientDefinitionLink) : Prop :=
  Section2BCompliant link.facts ∧
    Section2BInitialRecipientDefinitionLinked link.facts.initialRecipient
      link.facts.initialRecipientIdentity link.initialRecipientEvidence ∧
    ReportRecipientDefinitionLinked link.facts.submissionRecipient
      link.facts.submissionRecipientIdentity link.submissionRecipientLink

theorem section2a_recipient_link_preserves_defined_recipient
    (link : Section2ARecipientDefinitionLink)
    (h : Section2ARecipientDefinitionLinkedCompliant link) :
    ReportRecipientDefinitionLinked link.facts.recipient
      link.facts.recipientIdentity link.recipientLink :=
  h.2

theorem section2b_initial_recipient_link_preserves_definition
    (link : Section2BRecipientDefinitionLink)
    (h : Section2BRecipientDefinitionLinkedCompliant link) :
    Section2BInitialRecipientDefinitionLinked link.facts.initialRecipient
      link.facts.initialRecipientIdentity link.initialRecipientEvidence :=
  h.2.1

theorem section2b_submission_recipient_link_preserves_definition
    (link : Section2BRecipientDefinitionLink)
    (h : Section2BRecipientDefinitionLinkedCompliant link) :
    ReportRecipientDefinitionLinked link.facts.submissionRecipient
      link.facts.submissionRecipientIdentity link.submissionRecipientLink :=
  h.2.2

/-- Good-faith reporting protection is distinct from the duty to report. -/
structure ReportingProtectionFacts where
  reportMade : Prop
  reportMadeInGoodFaith : Prop
  identityDisclosureRequiredByInterestsOfJustice : Prop
  identityKeptConfidential : Prop
  /-- Identity keys bind protection to the report and reporter to which it applies. -/
  reportIdentity : Nat := 0
  reporterIdentity : Nat := 0

def GoodFaithReportingImmunity (f : ReportingProtectionFacts) : Prop :=
  f.reportMade ∧ f.reportMadeInGoodFaith

def ReportingIdentityConfidentialityCompliant (f : ReportingProtectionFacts) : Prop :=
  f.reportMade ∧
  (f.identityDisclosureRequiredByInterestsOfJustice ∨ f.identityKeptConfidential)

theorem reporting_immunity_requires_good_faith
    (f : ReportingProtectionFacts) (h : GoodFaithReportingImmunity f) :
    f.reportMade ∧ f.reportMadeInGoodFaith := h


/-- Section 2A(3): protection must refer to the same report and functionary
as the s 2A(2) reporting record. -/
structure Section2AReportingProtectionLink where
  reportFacts : Section2AReportFacts
  protectionFacts : ReportingProtectionFacts

def Section2AReportingProtectionLinked
    (link : Section2AReportingProtectionLink) : Prop :=
  (∃ identity, link.reportFacts.reportIdentity = some identity ∧
    link.protectionFacts.reportIdentity = identity) ∧
  (∃ identity, link.reportFacts.reporterIdentity = some identity ∧
    link.protectionFacts.reporterIdentity = identity) ∧
  (link.reportFacts.reportCompletedWithoutDelay →
    link.protectionFacts.reportMade)

def Section2AReportingProtectionImmunity
    (link : Section2AReportingProtectionLink) : Prop :=
  Section2AReportingProtectionLinked link ∧
    GoodFaithReportingImmunity link.protectionFacts

def Section2AReportingIdentityConfidentialityCompliant
    (link : Section2AReportingProtectionLink) : Prop :=
  Section2AReportingProtectionLinked link ∧
    ReportingIdentityConfidentialityCompliant link.protectionFacts

theorem section2a_reporting_protection_requires_same_report
    (link : Section2AReportingProtectionLink)
    (h : Section2AReportingProtectionLinked link) :
    ∃ identity, link.reportFacts.reportIdentity = some identity ∧
      link.protectionFacts.reportIdentity = identity := h.1

theorem section2a_reporting_protection_requires_same_reporter
    (link : Section2AReportingProtectionLink)
    (h : Section2AReportingProtectionLinked link) :
    ∃ identity, link.reportFacts.reporterIdentity = some identity ∧
      link.protectionFacts.reporterIdentity = identity := h.2.1

theorem section2a_completed_report_is_protected_report
    (link : Section2AReportingProtectionLink)
    (h : Section2AReportingProtectionLinked link)
    (hCompleted : link.reportFacts.reportCompletedWithoutDelay) :
    link.protectionFacts.reportMade := h.2.2 hCompleted

/-- Section 2A(3) protection is joined to the same identified reporter
whose section 1 functionary qualification supports the s 2A(2) duty. -/
structure Section2AFunctionaryReportingProtectionLink where
  functionaryLink : Section2AFunctionaryDefinitionLink
  protectionFacts : ReportingProtectionFacts

def Section2AFunctionaryReportingProtectionLinked
    (link : Section2AFunctionaryReportingProtectionLink) : Prop :=
  Section2AFunctionaryDefinitionLinkedCompliant link.functionaryLink ∧
    Section2AReportingProtectionLinked
      ⟨link.functionaryLink.facts, link.protectionFacts⟩

def Section2AFunctionaryReportingProtectionImmunity
    (link : Section2AFunctionaryReportingProtectionLink) : Prop :=
  Section2AFunctionaryReportingProtectionLinked link ∧
    GoodFaithReportingImmunity link.protectionFacts

def Section2AFunctionaryReportingIdentityConfidentialityCompliant
    (link : Section2AFunctionaryReportingProtectionLink) : Prop :=
  Section2AFunctionaryReportingProtectionLinked link ∧
    ReportingIdentityConfidentialityCompliant link.protectionFacts

theorem section2a_functionary_protection_preserves_same_reporter
    (link : Section2AFunctionaryReportingProtectionLink)
    (h : Section2AFunctionaryReportingProtectionLinked link) :
    link.protectionFacts.reporterIdentity =
      link.functionaryLink.reporterIdentity := by
  rcases h.2.2.1 with ⟨identity, hReport, hProtection⟩
  have hSame : identity = link.functionaryLink.reporterIdentity :=
    Option.some.inj (hReport.symm.trans h.1.2.1)
  exact hProtection.trans hSame

theorem section2a_functionary_protection_preserves_functionary_qualification
    (link : Section2AFunctionaryReportingProtectionLink)
    (h : Section2AFunctionaryReportingProtectionLinked link) :
    IsFunctionary link.functionaryLink.reporterQualification :=
  h.1.2.2

/-- Section 2B(3): protection must refer to the same adult report and
reporter as the residual-route s 2B(1)–(2) record. -/
structure Section2BReportingProtectionLink where
  reportFacts : Section2BReportFacts
  protectionFacts : ReportingProtectionFacts

def Section2BReportingProtectionLinked
    (link : Section2BReportingProtectionLink) : Prop :=
  (∃ identity, link.reportFacts.reportIdentity = some identity ∧
    link.protectionFacts.reportIdentity = identity) ∧
  (∃ identity, link.reportFacts.reporterIdentity = some identity ∧
    link.protectionFacts.reporterIdentity = identity) ∧
  (link.reportFacts.reportMadeAsSoonAsPossible →
    link.protectionFacts.reportMade)

def Section2BReportingProtectionImmunity
    (link : Section2BReportingProtectionLink) : Prop :=
  Section2BReportingProtectionLinked link ∧
    GoodFaithReportingImmunity link.protectionFacts

def Section2BReportingIdentityConfidentialityCompliant
    (link : Section2BReportingProtectionLink) : Prop :=
  Section2BReportingProtectionLinked link ∧
    ReportingIdentityConfidentialityCompliant link.protectionFacts

theorem section2b_reporting_protection_requires_same_report
    (link : Section2BReportingProtectionLink)
    (h : Section2BReportingProtectionLinked link) :
    ∃ identity, link.reportFacts.reportIdentity = some identity ∧
      link.protectionFacts.reportIdentity = identity := h.1

theorem section2b_reporting_protection_requires_same_reporter
    (link : Section2BReportingProtectionLink)
    (h : Section2BReportingProtectionLinked link) :
    ∃ identity, link.reportFacts.reporterIdentity = some identity ∧
      link.protectionFacts.reporterIdentity = identity := h.2.1

theorem section2b_timely_report_is_protected_report
    (link : Section2BReportingProtectionLink)
    (h : Section2BReportingProtectionLinked link)
    (hTimely : link.reportFacts.reportMadeAsSoonAsPossible) :
    link.protectionFacts.reportMade := h.2.2 hTimely

theorem reporting_confidentiality_has_interests_of_justice_exception
    (f : ReportingProtectionFacts)
    (h : ReportingIdentityConfidentialityCompliant f) :
    f.identityDisclosureRequiredByInterestsOfJustice ∨ f.identityKeptConfidential := h.2

/-- Section 2B(4): failure to comply with the adult reporting duty is an
offence. This records the statutory consequence, not a criminal finding. -/
def Section2BFailureOffence (f : Section2BReportFacts) : Prop :=
  f.notSection2AFunctionaryCircumstances ∧
  f.reporterIsAdult ∧
  Section2BReportingEpistemicTrigger f ∧
  ¬ f.reportMadeAsSoonAsPossible

theorem section2b_failure_offence_requires_trigger_and_omission
    (f : Section2BReportFacts) (h : Section2BFailureOffence f) :
    f.notSection2AFunctionaryCircumstances ∧
    f.reporterIsAdult ∧
    Section2BReportingEpistemicTrigger f ∧
    ¬ f.reportMadeAsSoonAsPossible := h


/-- Section 2B(3): bind the protection record to the same adult identity
whose age qualifies the residual reporter. The good-faith protection and
the interests-of-justice confidentiality exception remain separate. -/
structure Section2BReportingProtectionAdultReporterLink where
  protectionLink : Section2BReportingProtectionLink
  adultQualification : Section2BAdultReporterQualification

def Section2BReportingProtectionAdultReporterLinked
    (link : Section2BReportingProtectionAdultReporterLink) : Prop :=
  Section2BReportingProtectionLinked link.protectionLink ∧
    link.protectionLink.reportFacts.reporterIdentity =
      some link.adultQualification.reporterIdentity ∧
    IsDvaAdultReporter link.adultQualification

theorem section2b_protection_preserves_adult_reporter_identity
    (link : Section2BReportingProtectionAdultReporterLink)
    (h : Section2BReportingProtectionAdultReporterLinked link) :
    link.protectionLink.reportFacts.reporterIdentity =
      some link.adultQualification.reporterIdentity :=
  h.2.1

theorem section2b_protection_requires_adult_reporter
    (link : Section2BReportingProtectionAdultReporterLink)
    (h : Section2BReportingProtectionAdultReporterLinked link) :
    IsDvaAdultReporter link.adultQualification :=
  h.2.2

theorem section2b_protection_identity_is_same_as_qualified_adult
    (link : Section2BReportingProtectionAdultReporterLink)
    (h : Section2BReportingProtectionAdultReporterLinked link) :
    link.protectionLink.protectionFacts.reporterIdentity =
      link.adultQualification.reporterIdentity := by
  rcases h.1.2.1 with ⟨identity, hReport, hProtection⟩
  have hSame : identity = link.adultQualification.reporterIdentity :=
    Option.some.inj (hReport.symm.trans h.2.1)
  exact hProtection.trans hSame

/-- Section 2B(4): the offence-trigger facts must belong to an identified
adult reporter whose qualification satisfies the inclusive age threshold.
This is a model of the statutory offence conditions, not a criminal finding. -/
structure Section2BFailureOffenceIdentityLink where
  facts : Section2BReportFacts
  adultQualification : Section2BAdultReporterQualification

def Section2BFailureOffenceAdultReporterLinked
    (link : Section2BFailureOffenceIdentityLink) : Prop :=
  Section2BFailureOffence link.facts ∧
    link.facts.reporterIdentity = some link.adultQualification.reporterIdentity ∧
    IsDvaAdultReporter link.adultQualification

theorem section2b_failure_offence_preserves_adult_identity
    (link : Section2BFailureOffenceIdentityLink)
    (h : Section2BFailureOffenceAdultReporterLinked link) :
    link.facts.reporterIdentity = some link.adultQualification.reporterIdentity :=
  h.2.1

theorem section2b_failure_offence_requires_adult_age
    (link : Section2BFailureOffenceIdentityLink)
    (h : Section2BFailureOffenceAdultReporterLinked link) :
    IsDvaAdultReporter link.adultQualification :=
  h.2.2

/-- Full section 2B(3)-(4) composition: the same report record and adult
reporter qualification support the reporting-protection record and the
section 2B(4) offence condition. -/
structure Section2BReportingProtectionFailureOffenceLink where
  reportFacts : Section2BReportFacts
  protectionFacts : ReportingProtectionFacts
  adultQualification : Section2BAdultReporterQualification

def Section2BReportingProtectionFailureOffenceLinked
    (link : Section2BReportingProtectionFailureOffenceLink) : Prop :=
  Section2BReportingProtectionAdultReporterLinked
    { protectionLink := ⟨link.reportFacts, link.protectionFacts⟩
      adultQualification := link.adultQualification } ∧
  Section2BFailureOffenceAdultReporterLinked
    { facts := link.reportFacts
      adultQualification := link.adultQualification }

def Section2BReportingProtectionFailureOffenceImmunity
    (link : Section2BReportingProtectionFailureOffenceLink) : Prop :=
  Section2BReportingProtectionFailureOffenceLinked link ∧
    GoodFaithReportingImmunity link.protectionFacts

def Section2BReportingProtectionFailureOffenceConfidentialityCompliant
    (link : Section2BReportingProtectionFailureOffenceLink) : Prop :=
  Section2BReportingProtectionFailureOffenceLinked link ∧
    ReportingIdentityConfidentialityCompliant link.protectionFacts

theorem section2b_protection_and_offence_share_reporter
    (link : Section2BReportingProtectionFailureOffenceLink)
    (h : Section2BReportingProtectionFailureOffenceLinked link) :
    link.reportFacts.reporterIdentity =
      some link.adultQualification.reporterIdentity :=
  h.1.2.1

theorem section2b_protection_and_offence_share_failure_record
    (link : Section2BReportingProtectionFailureOffenceLink)
    (h : Section2BReportingProtectionFailureOffenceLinked link) :
    Section2BFailureOffence link.reportFacts :=
  h.2.1


end DomesticViolenceAct
