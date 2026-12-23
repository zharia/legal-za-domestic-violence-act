import DomesticViolence.Definitions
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

/-- Section 2A(2)(c) is a power after risk-assessment evaluation, not an
additional mandatory element of the reporting duty. -/
structure Section2AFurtherServicesFacts where
  compliantReport : Prop
  riskAssessmentEvaluated : Prop
  servicesProvidedOrReferralMade : Prop

def Section2AMayProvideFurtherServices (f : Section2AFurtherServicesFacts) : Prop :=
  f.compliantReport ∧ f.riskAssessmentEvaluated ∧ f.servicesProvidedOrReferralMade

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
  recipient : ReportRecipient
  /-- Identity of the selected social-worker or SAPS-member recipient. -/
  recipientIdentity : Option Nat := none
  submittedInPrescribedManner : Prop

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

/-- Section 2A(2)(a)(i): where a functionary selects a social worker as
report recipient, the recipient must satisfy the section 1 definition. The
alternative SAPS-member recipient remains a separate route. -/
structure Section2AReportRecipientDefinitionLink where
  report : Section2AReportFacts
  recipientIdentity : Nat
  socialWorkerQualification : SocialWorkerQualification
  socialWorkerQualificationIdentity : Nat
  sapsMemberQualification : SAPSMemberQualification
  sapsMemberQualificationIdentity : Nat

def Section2AReportRecipientDefinitionLinkedCompliant
    (link : Section2AReportRecipientDefinitionLink) : Prop :=
  Section2ACompliant link.report ∧
    ((link.report.recipient = .socialWorker →
      (link.recipientIdentity = link.socialWorkerQualificationIdentity ∧
        IsDvaSocialWorker link.socialWorkerQualification)) ∧
     (link.report.recipient = .sapsMember →
      (link.recipientIdentity = link.sapsMemberQualificationIdentity ∧
        IsDvaSAPSMember link.sapsMemberQualification)))

theorem section2a_social_worker_recipient_requires_qualification
    (link : Section2AReportRecipientDefinitionLink)
    (h : Section2AReportRecipientDefinitionLinkedCompliant link)
    (hSocialWorker : link.report.recipient = .socialWorker) :
    IsDvaSocialWorker link.socialWorkerQualification :=
  (h.2 hSocialWorker).2

theorem section2a_social_worker_recipient_requires_same_identity
    (link : Section2AReportRecipientDefinitionLink)
    (h : Section2AReportRecipientDefinitionLinkedCompliant link)
    (hSocialWorker : link.report.recipient = .socialWorker) :
    link.recipientIdentity = link.socialWorkerQualificationIdentity :=
  (h.2 hSocialWorker).1

/-- Section 2B(1) and (2)(c): where the adult reporter selects a social
worker recipient, that recipient must satisfy the section 1 definition. -/
structure Section2BReportRecipientDefinitionLink where
  report : Section2BReportFacts
  recipientIdentity : Nat
  socialWorkerQualification : SocialWorkerQualification
  socialWorkerQualificationIdentity : Nat
  sapsMemberQualification : SAPSMemberQualification
  sapsMemberQualificationIdentity : Nat

def Section2BReportRecipientDefinitionLinkedCompliant
    (link : Section2BReportRecipientDefinitionLink) : Prop :=
  Section2BCompliant link.report ∧
    ((link.report.recipient = .socialWorker →
      (link.recipientIdentity = link.socialWorkerQualificationIdentity ∧
        IsDvaSocialWorker link.socialWorkerQualification)) ∧
     (link.report.recipient = .sapsMember →
      (link.recipientIdentity = link.sapsMemberQualificationIdentity ∧
        IsDvaSAPSMember link.sapsMemberQualification)))

theorem section2b_social_worker_recipient_requires_qualification
    (link : Section2BReportRecipientDefinitionLink)
    (h : Section2BReportRecipientDefinitionLinkedCompliant link)
    (hSocialWorker : link.report.recipient = .socialWorker) :
    IsDvaSocialWorker link.socialWorkerQualification :=
  (h.2 hSocialWorker).2

theorem section2b_social_worker_recipient_requires_same_identity
    (link : Section2BReportRecipientDefinitionLink)
    (h : Section2BReportRecipientDefinitionLinkedCompliant link)
    (hSocialWorker : link.report.recipient = .socialWorker) :
    link.recipientIdentity = link.socialWorkerQualificationIdentity :=
  (h.2 hSocialWorker).1

/-- The recipient alternatives in ss 2A(2) and 2B(1)-(2) are defined DVA
classes, not free labels. The qualification sum keeps the social-worker and
SAPS-member statutory routes distinct. -/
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
  recipientIdentity = some link.socialWorkerQualificationIdentity ∧
    ReportRecipientQualificationMatches recipient link.socialWorkerQualification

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

/-- Section 2B(1)-(2): the residual adult-reporting route uses the same
defined recipient alternatives, independently of the section 2A route. -/
structure Section2BRecipientDefinitionLink where
  facts : Section2BReportFacts
  recipientLink : ReportRecipientDefinitionLink

def Section2BRecipientDefinitionLinkedCompliant
    (link : Section2BRecipientDefinitionLink) : Prop :=
  Section2BCompliant link.facts ∧
    ReportRecipientDefinitionLinked link.facts.recipient
      link.facts.recipientIdentity link.recipientLink

theorem section2a_recipient_link_preserves_defined_recipient
    (link : Section2ARecipientDefinitionLink)
    (h : Section2ARecipientDefinitionLinkedCompliant link) :
    ReportRecipientDefinitionLinked link.facts.recipient
      link.facts.recipientIdentity link.recipientLink :=
  h.2

theorem section2b_recipient_link_preserves_defined_recipient
    (link : Section2BRecipientDefinitionLink)
    (h : Section2BRecipientDefinitionLinkedCompliant link) :
    ReportRecipientDefinitionLinked link.facts.recipient
      link.facts.recipientIdentity link.recipientLink :=
  h.2

/-- Good-faith reporting protection is distinct from the duty to report. -/
structure ReportingProtectionFacts where
  reportMade : Prop
  reportMadeInGoodFaith : Prop
  identityDisclosureRequiredByInterestsOfJustice : Prop
  identityKeptConfidential : Prop

def GoodFaithReportingImmunity (f : ReportingProtectionFacts) : Prop :=
  f.reportMade ∧ f.reportMadeInGoodFaith

def ReportingIdentityConfidentialityCompliant (f : ReportingProtectionFacts) : Prop :=
  f.reportMade ∧
  (f.identityDisclosureRequiredByInterestsOfJustice ∨ f.identityKeptConfidential)

theorem reporting_immunity_requires_good_faith
    (f : ReportingProtectionFacts) (h : GoodFaithReportingImmunity f) :
    f.reportMade ∧ f.reportMadeInGoodFaith := h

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


theorem section2a_saps_recipient_requires_qualification
    (link : Section2AReportRecipientDefinitionLink)
    (h : Section2AReportRecipientDefinitionLinkedCompliant link)
    (hSaps : link.report.recipient = .sapsMember) :
    IsDvaSAPSMember link.sapsMemberQualification :=
  (h.2.2 hSaps).2

theorem section2a_saps_recipient_requires_same_identity
    (link : Section2AReportRecipientDefinitionLink)
    (h : Section2AReportRecipientDefinitionLinkedCompliant link)
    (hSaps : link.report.recipient = .sapsMember) :
    link.recipientIdentity = link.sapsMemberQualificationIdentity :=
  (h.2.2 hSaps).1

theorem section2b_saps_recipient_requires_qualification
    (link : Section2BReportRecipientDefinitionLink)
    (h : Section2BReportRecipientDefinitionLinkedCompliant link)
    (hSaps : link.report.recipient = .sapsMember) :
    IsDvaSAPSMember link.sapsMemberQualification :=
  (h.2.2 hSaps).2

theorem section2b_saps_recipient_requires_same_identity
    (link : Section2BReportRecipientDefinitionLink)
    (h : Section2BReportRecipientDefinitionLinkedCompliant link)
    (hSaps : link.report.recipient = .sapsMember) :
    link.recipientIdentity = link.sapsMemberQualificationIdentity :=
  (h.2.2 hSaps).1

end DomesticViolenceAct
