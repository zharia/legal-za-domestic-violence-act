import DomesticViolence.Instruments
import DomesticViolence.WholeAct

namespace DomesticViolenceAct

/-!
# Section 18B: departmental directive requirements

This module formalises only requirements expressed in enacted section 18B.
It deliberately does not convert plausible service-design choices into
statutory minima. The final directive text and its instrument evidence remain
separate, unverified source inputs.
-/

inductive Section18BDepartment
  | health | socialDevelopment | basicEducation
  | higherEducationAndTraining | communicationsAndDigitalTechnologies
  deriving DecidableEq, Repr

def section18BJointIssuingDepartments : List Section18BDepartment :=
  [.health, .socialDevelopment, .basicEducation,
   .higherEducationAndTraining, .communicationsAndDigitalTechnologies]

theorem section18b_five_departments :
    section18BJointIssuingDepartments.length = 5 := by decide

/-- Evidence for each of the five statutory issuing offices is separate:
section 18B does not require us to assume a single joint Gazette notice. -/
structure Section18BInstrumentEvidence where
  healthDirectorGeneralIssued : Prop
  socialDevelopmentDirectorGeneralIssued : Prop
  basicEducationDirectorGeneralIssued : Prop
  higherEducationAndTrainingDirectorGeneralIssued : Prop
  communicationsAndDigitalTechnologiesDirectorGeneralIssued : Prop
  allRequiredCabinetConsultationsCompleted : Prop
  justiceDirectorGeneralConsulted : Prop
  nationalDirectorPublicProsecutionsConsulted : Prop
  sapsNationalCommissionerConsulted : Prop
  publishedInGovernmentGazette : Prop
  submittedToParliamentBeforeTakingEffect : Prop
  effectiveDateEstablished : Prop
  laterAmendmentOrWithdrawalChecked : Prop

/-- Statutory issuance/lifecycle duties in s 18B(1) and (4).
Consultation is checked by the separate identity-bearing consultation
records below. Post-issuance amendment/withdrawal review is an audit
control, not a statutory precondition to directive compliance. -/
def Section18BInstrumentLifecycleEstablished (e : Section18BInstrumentEvidence) : Prop :=
  e.healthDirectorGeneralIssued ∧ e.socialDevelopmentDirectorGeneralIssued ∧
  e.basicEducationDirectorGeneralIssued ∧
  e.higherEducationAndTrainingDirectorGeneralIssued ∧
  e.communicationsAndDigitalTechnologiesDirectorGeneralIssued ∧
  e.publishedInGovernmentGazette ∧
  e.submittedToParliamentBeforeTakingEffect ∧ e.effectiveDateEstablished

/-- Post-issuance amendment/withdrawal review is useful audit evidence,
but is not a statutory condition for the directives' validity. -/
def Section18BPostIssuanceAuditReviewed
    (e : Section18BInstrumentEvidence) : Prop :=
  e.laterAmendmentOrWithdrawalChecked

theorem section18b_lifecycle_requires_all_five_dgs
    (e : Section18BInstrumentEvidence)
    (h : Section18BInstrumentLifecycleEstablished e) :
    e.healthDirectorGeneralIssued ∧ e.socialDevelopmentDirectorGeneralIssued ∧
    e.basicEducationDirectorGeneralIssued ∧
    e.higherEducationAndTrainingDirectorGeneralIssued ∧
    e.communicationsAndDigitalTechnologiesDirectorGeneralIssued :=
  ⟨h.1,h.2.1,h.2.2.1,h.2.2.2.1,h.2.2.2.2.1⟩

theorem section18b_lifecycle_requires_prior_parliamentary_submission
    (e : Section18BInstrumentEvidence) (h : Section18BInstrumentLifecycleEstablished e) :
    e.submittedToParliamentBeforeTakingEffect := h.2.2.2.2.2.2.1

theorem section18b_gazette_alone_does_not_establish_lifecycle
    (e : Section18BInstrumentEvidence) (h : ¬ e.submittedToParliamentBeforeTakingEffect) :
    ¬ Section18BInstrumentLifecycleEstablished e := by
  intro established
  exact h established.2.2.2.2.2.2.1


/-! ## Section 18B — joint issuing-office identity and instrument continuity

The five named Directors-General must jointly issue the directives. A set of
five unrelated issuances is not enough: each departmental issuer must be
qualified for that department and each issuance must belong to the same
joint directive set. The model deliberately does not assume that the
publication evidence must be a single combined Gazette notice. -/

def Section18BDepartmentIssuedInEvidence
    (e : Section18BInstrumentEvidence)
    (department : Section18BDepartment) : Prop :=
  match department with
  | .health => e.healthDirectorGeneralIssued
  | .socialDevelopment => e.socialDevelopmentDirectorGeneralIssued
  | .basicEducation => e.basicEducationDirectorGeneralIssued
  | .higherEducationAndTraining => e.higherEducationAndTrainingDirectorGeneralIssued
  | .communicationsAndDigitalTechnologies =>
      e.communicationsAndDigitalTechnologiesDirectorGeneralIssued

structure Section18BDepartmentalIssuerRecord where
  department : Section18BDepartment
  directorGeneralIdentity : Person
  issuingPersonIdentity : Person
  qualifiesAsDirectorGeneralForDepartment : Prop
  jointDirectiveSetIdentity : Nat
  issuedAsPartOfJointDirectiveSet : Prop

structure Section18BJointIssuanceIdentityLink where
  lifecycleEvidence : Section18BInstrumentEvidence
  jointDirectiveSetIdentity : Nat
  departmentalIssuers : List Section18BDepartmentalIssuerRecord

def Section18BJointIssuanceIdentityLinkedCompliant
    (link : Section18BJointIssuanceIdentityLink) : Prop :=
  Section18BInstrumentLifecycleEstablished link.lifecycleEvidence ∧
    List.Perm (link.departmentalIssuers.map
      Section18BDepartmentalIssuerRecord.department)
      section18BJointIssuingDepartments ∧
    (∀ issuer, issuer ∈ link.departmentalIssuers →
      (Section18BDepartmentIssuedInEvidence link.lifecycleEvidence
          issuer.department ∧
        issuer.qualifiesAsDirectorGeneralForDepartment ∧
        issuer.directorGeneralIdentity = issuer.issuingPersonIdentity ∧
        issuer.jointDirectiveSetIdentity = link.jointDirectiveSetIdentity ∧
        issuer.issuedAsPartOfJointDirectiveSet))

theorem section18b_joint_issuance_requires_exact_five_departments
    (link : Section18BJointIssuanceIdentityLink)
    (h : Section18BJointIssuanceIdentityLinkedCompliant link) :
    List.Perm (link.departmentalIssuers.map
      Section18BDepartmentalIssuerRecord.department)
      section18BJointIssuingDepartments :=
  h.2.1

theorem section18b_joint_issuance_requires_same_directive_set
    (link : Section18BJointIssuanceIdentityLink)
    (h : Section18BJointIssuanceIdentityLinkedCompliant link)
    (issuer : Section18BDepartmentalIssuerRecord)
    (hIssuer : issuer ∈ link.departmentalIssuers) :
    issuer.jointDirectiveSetIdentity = link.jointDirectiveSetIdentity :=
  (h.2.2 issuer hIssuer).2.2.2.1

theorem section18b_joint_issuance_requires_qualified_same_issuer
    (link : Section18BJointIssuanceIdentityLink)
    (h : Section18BJointIssuanceIdentityLinkedCompliant link)
    (issuer : Section18BDepartmentalIssuerRecord)
    (hIssuer : issuer ∈ link.departmentalIssuers) :
    issuer.qualifiesAsDirectorGeneralForDepartment ∧
      issuer.directorGeneralIdentity = issuer.issuingPersonIdentity :=
  ⟨(h.2.2 issuer hIssuer).2.1,
    (h.2.2 issuer hIssuer).2.2.1⟩


/-! ## Section 18B(1) — consultation identity and complete portfolio coverage

The Act specifies seven Cabinet portfolios for consultation and three
additional offices. The model records the portfolio set from the enacted
text, but leaves the identity of each current officeholder and the
qualification evidence as explicit external inputs. Each consultation
record must identify the responsible officeholder and the person actually
consulted as the same person. -/

structure Section18BCabinetConsultationRecord where
  portfolio : Section18BCabinetPortfolio
  responsibleCabinetMemberIdentity : Person
  consultedPersonIdentity : Person
  qualifiesAsResponsibleCabinetMemberForPortfolio : Prop
  consultationOccurred : Prop

def Section18BCabinetConsultationCoverageComplete
    (records : List Section18BCabinetConsultationRecord) : Prop :=
  List.Perm (records.map Section18BCabinetConsultationRecord.portfolio)
      section18BRequiredCabinetPortfolios ∧
    ∀ record, record ∈ records →
      (record.qualifiesAsResponsibleCabinetMemberForPortfolio ∧
        record.consultationOccurred ∧
        record.responsibleCabinetMemberIdentity =
          record.consultedPersonIdentity)

inductive Section18BAdditionalConsultedOffice
  | justiceDirectorGeneral
  | nationalDirectorOfPublicProsecutions
  | nationalCommissionerOfSAPS
  deriving DecidableEq, Repr

def section18BRequiredAdditionalConsultedOffices :
    List Section18BAdditionalConsultedOffice :=
  [.justiceDirectorGeneral, .nationalDirectorOfPublicProsecutions,
    .nationalCommissionerOfSAPS]

structure Section18BAdditionalOfficeConsultationRecord where
  office : Section18BAdditionalConsultedOffice
  requiredOfficeholderIdentity : Person
  consultedPersonIdentity : Person
  qualifiesAsRequiredOfficeholder : Prop
  consultationOccurred : Prop

def Section18BAdditionalOfficeConsultationCoverageComplete
    (records : List Section18BAdditionalOfficeConsultationRecord) : Prop :=
  List.Perm (records.map Section18BAdditionalOfficeConsultationRecord.office)
      section18BRequiredAdditionalConsultedOffices ∧
    ∀ record, record ∈ records →
      (record.qualifiesAsRequiredOfficeholder ∧
        record.consultationOccurred ∧
        record.requiredOfficeholderIdentity =
          record.consultedPersonIdentity)

structure Section18BConsultationIdentityLink where
  instrumentEvidence : Section18BInstrumentEvidence
  jointDirectiveSetIdentity : Nat
  cabinetConsultations : List Section18BCabinetConsultationRecord
  additionalOfficeConsultations :
    List Section18BAdditionalOfficeConsultationRecord

def Section18BConsultationIdentityLinkedCompliant
    (link : Section18BConsultationIdentityLink) : Prop :=
  Section18BInstrumentLifecycleEstablished link.instrumentEvidence ∧
    Section18BCabinetConsultationCoverageComplete
      link.cabinetConsultations ∧
    Section18BAdditionalOfficeConsultationCoverageComplete
      link.additionalOfficeConsultations

theorem section18b_consultation_requires_all_seven_cabinet_portfolios
    (link : Section18BConsultationIdentityLink)
    (h : Section18BConsultationIdentityLinkedCompliant link) :
    List.Perm
      (link.cabinetConsultations.map
        Section18BCabinetConsultationRecord.portfolio)
      section18BRequiredCabinetPortfolios :=
  h.2.1.1

theorem section18b_consultation_requires_all_three_additional_offices
    (link : Section18BConsultationIdentityLink)
    (h : Section18BConsultationIdentityLinkedCompliant link) :
    List.Perm
      (link.additionalOfficeConsultations.map
        Section18BAdditionalOfficeConsultationRecord.office)
      section18BRequiredAdditionalConsultedOffices :=
  h.2.2.1

theorem section18b_cabinet_consultation_binds_same_identity
    (link : Section18BConsultationIdentityLink)
    (h : Section18BConsultationIdentityLinkedCompliant link)
    (record : Section18BCabinetConsultationRecord)
    (hRecord : record ∈ link.cabinetConsultations) :
    record.responsibleCabinetMemberIdentity =
      record.consultedPersonIdentity :=
  (h.2.1.2 record hRecord).2.2

theorem section18b_additional_office_consultation_binds_same_identity
    (link : Section18BConsultationIdentityLink)
    (h : Section18BConsultationIdentityLinkedCompliant link)
    (record : Section18BAdditionalOfficeConsultationRecord)
    (hRecord : record ∈ link.additionalOfficeConsultations) :
    record.requiredOfficeholderIdentity = record.consultedPersonIdentity :=
  (h.2.2.2 record hRecord).2.2

/-- Section 18B(2)(a)–(b): services for each named protected class and the
manner in which functionaries must deal with those complainants to protect
them against further domestic violence. -/
structure Section18BVulnerablePersonServices where
  servicesForChildComplainantSpecified : Prop
  servicesForComplainantWithDisabilitySpecified : Prop
  servicesForOlderComplainantSpecified : Prop
  protectiveHandlingForChildComplainantsSpecified : Prop
  protectiveHandlingForComplainantsWithDisabilitiesSpecified : Prop
  protectiveHandlingForOlderComplainantsSpecified : Prop

/-- Section 18B(2)(a)–(b) coverage is class-specific. The same protective
policy may serve multiple classes, but the directive content must address
each of the three classes named by the Act. -/
def Section18BVulnerableServicesComplete (f : Section18BVulnerablePersonServices) : Prop :=
  f.servicesForChildComplainantSpecified ∧
  f.servicesForComplainantWithDisabilitySpecified ∧
  f.servicesForOlderComplainantSpecified ∧
  f.protectiveHandlingForChildComplainantsSpecified ∧
  f.protectiveHandlingForComplainantsWithDisabilitiesSpecified ∧
  f.protectiveHandlingForOlderComplainantsSpecified

/-- A5 class-level link for s 18B(2)(a)-(b): the disability service category
in departmental directives is exactly the DVA section 1 disability class.
This is a class predicate, not an individual medical assessment or a
requirement that a particular disabled complainant be produced as evidence
for the aggregate directive duty. -/
structure Section18BDisabilityServiceClassDefinitionLink where
  services : Section18BVulnerablePersonServices
  classDefinition : DisabilityStatus → Prop
  classMatchesDvaDefinition :
    ∀ status, classDefinition status ↔ IsDvaDisability status

def Section18BDisabilityServiceClassDefinitionLinkedCompliant
    (link : Section18BDisabilityServiceClassDefinitionLink) : Prop :=
  Section18BVulnerableServicesComplete link.services ∧
    (∀ status, link.classDefinition status ↔ IsDvaDisability status)

theorem section18b_disability_service_class_includes_defined_disability
    (link : Section18BDisabilityServiceClassDefinitionLink)
    (h : Section18BDisabilityServiceClassDefinitionLinkedCompliant link)
    (status : DisabilityStatus)
    (hDisability : IsDvaDisability status) :
    link.classDefinition status :=
  (h.2 status).2 hDisability

theorem section18b_disability_service_class_excludes_nonqualifying_status
    (link : Section18BDisabilityServiceClassDefinitionLink)
    (h : Section18BDisabilityServiceClassDefinitionLinkedCompliant link)
    (status : DisabilityStatus)
    (hNotDisability : ¬ IsDvaDisability status) :
    ¬ link.classDefinition status := by
  intro hClass
  exact hNotDisability ((h.2 status).1 hClass)

/-- A5 class-level link for s 18B(2)(a): the child-service category
must use the Act's under-18 child definition. -/
structure Section18BChildServiceClassDefinitionLink where
  services : Section18BVulnerablePersonServices
  classDefinition : Nat → Prop
  classMatchesDvaDefinition :
    ∀ age, classDefinition age ↔ IsChild age

def Section18BChildServiceClassDefinitionLinkedCompliant
    (link : Section18BChildServiceClassDefinitionLink) : Prop :=
  link.services.servicesForChildComplainantSpecified ∧
    (∀ age, link.classDefinition age ↔ IsChild age)

theorem section18b_child_service_class_includes_defined_child
    (link : Section18BChildServiceClassDefinitionLink)
    (h : Section18BChildServiceClassDefinitionLinkedCompliant link)
    (age : Nat) (hChild : IsChild age) :
    link.classDefinition age :=
  (h.2 age).2 hChild

theorem section18b_child_service_class_excludes_adult
    (link : Section18BChildServiceClassDefinitionLink)
    (h : Section18BChildServiceClassDefinitionLinkedCompliant link)
    (age : Nat) (hAdult : ¬ IsChild age) :
    ¬ link.classDefinition age := by
  intro hClass
  exact hAdult ((h.2 age).1 hClass)

/-- A5 class-level link for s 18B(2)(a): older-person status is imported
from the Older Persons Act. The DVA model does not invent a replacement
age threshold. -/
structure Section18BOlderPersonServiceClassDefinitionLink where
  services : Section18BVulnerablePersonServices
  classDefinition : OlderPersonStatus → Prop
  classMatchesExternalDefinition :
    ∀ status, classDefinition status ↔ status.qualifiesUnderOlderPersonsAct

def Section18BOlderPersonServiceClassDefinitionLinkedCompliant
    (link : Section18BOlderPersonServiceClassDefinitionLink) : Prop :=
  link.services.servicesForOlderComplainantSpecified ∧
    (∀ status, link.classDefinition status ↔
      status.qualifiesUnderOlderPersonsAct)

theorem section18b_older_person_service_class_includes_external_status
    (link : Section18BOlderPersonServiceClassDefinitionLink)
    (h : Section18BOlderPersonServiceClassDefinitionLinkedCompliant link)
    (status : OlderPersonStatus)
    (hOlder : status.qualifiesUnderOlderPersonsAct) :
    link.classDefinition status :=
  (h.2 status).2 hOlder

theorem section18b_older_person_service_class_excludes_nonqualifying_status
    (link : Section18BOlderPersonServiceClassDefinitionLink)
    (h : Section18BOlderPersonServiceClassDefinitionLinkedCompliant link)
    (status : OlderPersonStatus)
    (hNotOlder : ¬ status.qualifiesUnderOlderPersonsAct) :
    ¬ link.classDefinition status := by
  intro hClass
  exact hNotOlder ((h.2 status).1 hClass)


/-- Section 18B(2)(c) requires services for an adult complainant. The Act
does not enumerate a clinical, psychosocial or other service catalogue here. -/
structure Section18BAdultServices where
  servicesForAdultComplainantSpecified : Prop

def Section18BAdultServicesComplete (f : Section18BAdultServices) : Prop :=
  f.servicesForAdultComplainantSpecified

/-- The Act does not separately define "adult" in s 18B(2)(c). This
formalisation treats the adult service class as the complement of the DVA
under-18 child class; the interpretive boundary remains visible for review. -/
structure Section18BAdultServiceClassDefinitionLink where
  services : Section18BAdultServices
  classDefinition : Nat → Prop
  classMatchesChildComplement :
    ∀ age, classDefinition age ↔ ¬ IsChild age

def Section18BAdultServiceClassDefinitionLinkedCompliant
    (link : Section18BAdultServiceClassDefinitionLink) : Prop :=
  Section18BAdultServicesComplete link.services ∧
    (∀ age, link.classDefinition age ↔ ¬ IsChild age)

theorem section18b_adult_service_class_includes_nonchild
    (link : Section18BAdultServiceClassDefinitionLink)
    (h : Section18BAdultServiceClassDefinitionLinkedCompliant link)
    (age : Nat) (hAdult : ¬ IsChild age) :
    link.classDefinition age :=
  (h.2 age).2 hAdult

theorem section18b_adult_service_class_excludes_child
    (link : Section18BAdultServiceClassDefinitionLink)
    (h : Section18BAdultServiceClassDefinitionLinkedCompliant link)
    (age : Nat) (hChild : IsChild age) :
    ¬ link.classDefinition age := by
  intro hAdult
  exact ((h.2 age).1 hAdult) hChild

/-- A child who is affected by domestic violence for the s 18B(2)(d)
scene-assistance recipient class. The affectedness limb remains an explicit
factual input; the age boundary comes from the DVA child definition. -/
structure Section18BAffectedChildQualification where
  ageInYears : Nat
  affectedByDomesticViolence : Prop

def IsDvaAffectedChild (child : Section18BAffectedChildQualification) : Prop :=
  IsChild child.ageInYears ∧ child.affectedByDomesticViolence

/-- Responder classes expressly named in s 18B(2)(d). -/
inductive Section18BSceneResponder
  | sapsMember
  | peaceOfficer
  deriving DecidableEq, Repr

/-- Recipient classes expressly named in s 18B(2)(d). -/
inductive Section18BSceneRecipient
  | complainant
  | affectedChild
  deriving DecidableEq, Repr

/-- A directive must specify assistance for each responder/recipient
combination in s 18B(2)(d). -/
structure Section18BSceneAssistanceRoute where
  responder : Section18BSceneResponder
  recipient : Section18BSceneRecipient
  assistanceSpecified : Bool

def section18BRequiredSceneAssistanceRoutes :
    List (Section18BSceneResponder × Section18BSceneRecipient) :=
  [(.sapsMember, .complainant),
   (.sapsMember, .affectedChild),
   (.peaceOfficer, .complainant),
   (.peaceOfficer, .affectedChild)]

/-- Typed scene-assistance inventory. Four combinations are required:
SAPS member/peace officer × complainant/affected child. Route order is
irrelevant; omissions and duplicate substitutions are rejected. -/
structure Section18BSceneAssistance where
  routes : List Section18BSceneAssistanceRoute
  affectedChildClassDefinition : Section18BAffectedChildQualification → Prop

def Section18BSceneAssistanceComplete (f : Section18BSceneAssistance) : Prop :=
  f.routes.length = section18BRequiredSceneAssistanceRoutes.length ∧
    section18BRequiredSceneAssistanceRoutes.all (fun key =>
      decide (key ∈ f.routes.map (fun route => (route.responder, route.recipient)))) = true ∧
    f.routes.all (fun route => route.assistanceSpecified) = true ∧
    (∀ child, f.affectedChildClassDefinition child ↔ IsDvaAffectedChild child)

/-- The three complaint-subject classes expressly named in
s 18B(2)(e). A single institution may serve more than one class; the Act
does not require three distinct institutions. -/
inductive Section18BComplaintSubject
  | functionary
  | sapsMember
  | peaceOfficer
  deriving DecidableEq, Repr

def section18BRequiredComplaintSubjects : List Section18BComplaintSubject :=
  [.functionary, .sapsMember, .peaceOfficer]

/-- Typed public-education route evidence. institutionIdentity is a
correlation token only; it neither authenticates the institution nor proves
that an external complaint was actually accepted. -/
structure Section18BComplaintInstitutionRoute where
  subject : Section18BComplaintSubject
  institutionIdentity : Nat
  institutionIdentifiedInDirective : Bool
  complaintsMayBeLodgedThere : Bool

/-- Each statutory complaint-subject class must be mapped to an identified
institution at which complaints against that class may be lodged. Exact
permutation prevents omission and substitution; institution identities are
not required to be pairwise distinct. -/
def Section18BComplaintInstitutionCoverageComplete
    (routes : List Section18BComplaintInstitutionRoute) : Prop :=
  routes.length = section18BRequiredComplaintSubjects.length ∧
    section18BRequiredComplaintSubjects.all (fun subject =>
      decide (subject ∈ routes.map Section18BComplaintInstitutionRoute.subject)) = true ∧
    routes.all (fun route =>
      route.institutionIdentifiedInDirective &&
        route.complaintsMayBeLodgedThere) = true

theorem section18b_complaint_institution_coverage_requires_all_subjects
    (routes : List Section18BComplaintInstitutionRoute)
    (h : Section18BComplaintInstitutionCoverageComplete routes) :
    routes.length = section18BRequiredComplaintSubjects.length ∧
      section18BRequiredComplaintSubjects.all (fun subject =>
        decide (subject ∈ routes.map Section18BComplaintInstitutionRoute.subject)) = true :=
  ⟨h.1, h.2.1⟩

theorem section18b_complaint_institution_coverage_requires_each_route_valid
    (routes : List Section18BComplaintInstitutionRoute)
    (h : Section18BComplaintInstitutionCoverageComplete routes) :
    routes.all (fun route =>
      route.institutionIdentifiedInDirective &&
        route.complaintsMayBeLodgedThere) = true :=
  h.2.2

/-- Registered functionary-duty anchors from the current Whole-Act
rule catalogue. This is deliberately coverage of the present register only:
WholeAct documents that its catalogue is not yet an exhaustive semantic
inventory of every operative paragraph. -/
def section18BRegisteredFunctionaryObligationAnchors : List String :=
  (wholeActRules.filter (fun rule =>
    decide (rule.actor = .functionary ∧ rule.force = .duty))).map
      (fun rule => rule.anchor)

/-- Registered SAPS-member duty anchors from the current Whole-Act
catalogue. As with the functionary register, this is exact coverage of the
current catalogue, not a claim that the catalogue is exhaustive. -/
def section18BRegisteredSAPSObligationAnchors : List String :=
  (wholeActRules.filter (fun rule =>
    decide (rule.actor = .sapsMember ∧ rule.force = .duty))).map
      (fun rule => rule.anchor)

theorem section18b_registered_saps_duty_anchors_are_currently_six :
    section18BRegisteredSAPSObligationAnchors =
      ["s 2(a)-(c)", "s 3A(2)", "s 4A(7),(10)", "s 8(4)",
       "s 8(5)-(6)", "s 9(2)-(3)"] := by
  decide

def Section18BSAPSObligationCoverageComplete
    (explainedAnchors : List String) : Prop :=
  explainedAnchors = section18BRegisteredSAPSObligationAnchors

/-- Public education must cover every functionary duty currently registered
in the Whole-Act catalogue. The broader statutory duty to explain all
functionary obligations remains a separate proposition on PublicEducation. -/
def Section18BFunctionaryObligationCoverageComplete
    (explainedAnchors : List String) : Prop :=
  explainedAnchors = section18BRegisteredFunctionaryObligationAnchors

theorem section18b_registered_functionary_duty_anchors_are_currently_singleton :
    section18BRegisteredFunctionaryObligationAnchors = ["s 2A(2)"] := by
  decide

/-- Mandatory functionary steps already represented by the section 2A
report model. Paragraph 2A(2)(c) further-services action is discretionary
and is intentionally not included in this mandatory-duty enumeration. -/
inductive Section18BFunctionaryDuty
  | functionaryStatus
  | obtainedInCourseOfDuties
  | informationEvaluated
  | reasonableGroundsDetermined
  | reportCompletedWithoutDelay
  | prescribedFormUsed
  | reasonsRecorded
  | submittedInPrescribedManner
  | riskAssessmentConducted
  deriving DecidableEq, Repr

def section18BRequiredFunctionaryDuties : List Section18BFunctionaryDuty :=
  [.functionaryStatus, .obtainedInCourseOfDuties, .informationEvaluated,
   .reasonableGroundsDetermined, .reportCompletedWithoutDelay,
   .prescribedFormUsed, .reasonsRecorded, .submittedInPrescribedManner,
   .riskAssessmentConducted]

def Section18BFunctionaryDutyCoverageComplete
    (explainedDuties : List Section18BFunctionaryDuty) : Prop :=
  explainedDuties.length = section18BRequiredFunctionaryDuties.length ∧
    section18BRequiredFunctionaryDuties.all (fun duty =>
      decide (duty ∈ explainedDuties)) = true

/-- Each education-duty label is tied to the corresponding mandatory
section 2A(2) report fact. -/
def Section18BFunctionaryDutySatisfiedBySection2AReport
    (facts : Section2AReportFacts) : Section18BFunctionaryDuty → Prop
  | .functionaryStatus => facts.reporterIsFunctionary
  | .obtainedInCourseOfDuties => facts.obtainedInCourseOfDuties
  | .informationEvaluated => facts.informationEvaluated
  | .reasonableGroundsDetermined =>
      facts.reasonableGroundsBeliefOrSuspicion.FunctionaryDetermined
  | .reportCompletedWithoutDelay => facts.reportCompletedWithoutDelay
  | .prescribedFormUsed => facts.prescribedFormUsed
  | .reasonsRecorded => facts.reasonsRecorded
  | .submittedInPrescribedManner => facts.submittedInPrescribedManner
  | .riskAssessmentConducted => facts.riskAssessmentConducted

theorem section18b_functionary_duty_components_follow_section2a_compliance
    (facts : Section2AReportFacts) (h : Section2ACompliant facts) :
    ∀ duty, Section18BFunctionaryDutySatisfiedBySection2AReport facts duty := by
  rcases h with ⟨hFunctionary, hCourse, hEvaluated, hGrounds, hDelay,
    hForm, hReasons, hSubmission, hRisk⟩
  intro duty
  cases duty <;>
    simp [Section18BFunctionaryDutySatisfiedBySection2AReport] <;>
    assumption

/-- The complaint-subject labels in s 18B(2)(e) are linked to the
corresponding statutory qualification predicates. The three classes are
not asserted to be disjoint. -/
structure Section18BComplaintSubjectDefinitions where
  functionaryClassDefinition : FunctionaryQualification → Prop
  sapsMemberClassDefinition : SAPSMemberQualification → Prop
  peaceOfficerClassDefinition : PeaceOfficerQualification → Prop

def Section18BComplaintSubjectDefinitionsComplete
    (definitions : Section18BComplaintSubjectDefinitions) : Prop :=
  (∀ functionary,
    definitions.functionaryClassDefinition functionary ↔ IsFunctionary functionary) ∧
  (∀ member,
    definitions.sapsMemberClassDefinition member ↔ IsDvaSAPSMember member) ∧
  (∀ officer,
    definitions.peaceOfficerClassDefinition officer ↔ IsDvaPeaceOfficer officer)

theorem section18b_complaint_functionary_class_uses_section1_definition
    (definitions : Section18BComplaintSubjectDefinitions)
    (h : Section18BComplaintSubjectDefinitionsComplete definitions) :
    ∀ functionary,
      definitions.functionaryClassDefinition functionary ↔ IsFunctionary functionary :=
  h.1

theorem section18b_complaint_saps_class_uses_section1_definition
    (definitions : Section18BComplaintSubjectDefinitions)
    (h : Section18BComplaintSubjectDefinitionsComplete definitions) :
    ∀ member,
      definitions.sapsMemberClassDefinition member ↔ IsDvaSAPSMember member :=
  h.2.1

theorem section18b_complaint_peace_officer_class_uses_section1_definition
    (definitions : Section18BComplaintSubjectDefinitions)
    (h : Section18BComplaintSubjectDefinitionsComplete definitions) :
    ∀ officer,
      definitions.peaceOfficerClassDefinition officer ↔ IsDvaPeaceOfficer officer :=
  h.2.2

/-- Section 18B(2)(e): public education must address the Act, relevant
functionary obligations (including SAPS) and complaint institutions for
each of the three actor classes expressly named by the subsection. -/
structure Section18BPublicEducation where
  provisionsOfActExplained : Prop
  publicCommunicationAboutActSpecified : Prop
  relevantFunctionaryObligationsExplained : Prop
  sapsObligationsIncluded : Prop
  complaintInstitutionRoutes : List Section18BComplaintInstitutionRoute
  complaintSubjectDefinitions : Section18BComplaintSubjectDefinitions
  functionaryObligationAnchorsExplained : List String
  functionaryDutiesExplained : List Section18BFunctionaryDuty
  sapsObligationAnchorsExplained : List String

def Section18BPublicEducationComplete (f : Section18BPublicEducation) : Prop :=
  f.provisionsOfActExplained ∧ f.publicCommunicationAboutActSpecified ∧
  f.relevantFunctionaryObligationsExplained ∧
  f.sapsObligationsIncluded ∧
  Section18BComplaintInstitutionCoverageComplete f.complaintInstitutionRoutes ∧
  Section18BComplaintSubjectDefinitionsComplete f.complaintSubjectDefinitions ∧
  Section18BFunctionaryObligationCoverageComplete f.functionaryObligationAnchorsExplained ∧
  Section18BFunctionaryDutyCoverageComplete f.functionaryDutiesExplained ∧
  Section18BSAPSObligationCoverageComplete f.sapsObligationAnchorsExplained

theorem section18b_public_education_requires_communication_about_act
    (f : Section18BPublicEducation)
    (h : Section18BPublicEducationComplete f) :
    f.publicCommunicationAboutActSpecified := h.2.1

/-- A service scope is attached to one identified shelter. Shelter
and scope identities are correlation keys; neither authenticates a real
shelter nor invents an accreditation threshold. -/
structure Section18BShelterServiceScope where
  shelterIdentity : Nat
  serviceScopeIdentity : Nat

structure Section18BShelterServiceStandard where
  shelterIdentity : Nat
  serviceScopeIdentity : Nat
  standardIdentity : Nat
  contentSpecified : Bool

/-- Minimum conditions remain distinct from service standards, and are
attached to the same shelter/scope pair. -/
structure Section18BShelterMinimumCondition where
  shelterIdentity : Nat
  serviceScopeIdentity : Nat
  conditionIdentity : Nat
  contentSpecified : Bool

/-- Every shelter/scope pair has at least one specified standard. Standards
for an unrelated shelter or scope cannot satisfy the required pair. -/
def Section18BShelterStandardsComplete
    (serviceScopes : List Section18BShelterServiceScope)
    (standards : List Section18BShelterServiceStandard) : Prop :=
  serviceScopes.length > 0 ∧
    standards.all (fun standard =>
      standard.contentSpecified &&
        serviceScopes.any (fun scope =>
          standard.shelterIdentity == scope.shelterIdentity &&
            standard.serviceScopeIdentity == scope.serviceScopeIdentity)) = true ∧
    serviceScopes.all (fun scope =>
      standards.any (fun standard =>
        scope.shelterIdentity == standard.shelterIdentity &&
          scope.serviceScopeIdentity == standard.serviceScopeIdentity)) = true

/-- Every shelter/scope pair has at least one specified minimum condition,
with no orphan condition attached to another shelter or scope. -/
def Section18BShelterMinimumConditionsComplete
    (serviceScopes : List Section18BShelterServiceScope)
    (conditions : List Section18BShelterMinimumCondition) : Prop :=
  serviceScopes.length > 0 ∧
    conditions.all (fun condition =>
      condition.contentSpecified &&
        serviceScopes.any (fun scope =>
          condition.shelterIdentity == scope.shelterIdentity &&
            condition.serviceScopeIdentity == scope.serviceScopeIdentity)) = true ∧
    serviceScopes.all (fun scope =>
      conditions.any (fun condition =>
        scope.shelterIdentity == condition.shelterIdentity &&
          scope.serviceScopeIdentity == condition.serviceScopeIdentity)) = true

/-- Sections 18B(2)(f)–(g): designation of accredited shelters, service
standards and minimum conditions are distinct obligations. Every service
scope must be attached to a shelter in the directive's designated-accredited
class. Accreditation criteria remain an external, source-backed predicate. -/
structure Section18BShelterGovernance where
  designationOfAccreditedSheltersSpecified : Prop
  designatedAccreditedShelterClassDefinition : Nat → Prop
  serviceScopes : List Section18BShelterServiceScope
  serviceStandards : List Section18BShelterServiceStandard
  minimumConditions : List Section18BShelterMinimumCondition

def Section18BShelterGovernanceComplete (f : Section18BShelterGovernance) : Prop :=
  f.designationOfAccreditedSheltersSpecified ∧
    (∀ scope, scope ∈ f.serviceScopes →
      f.designatedAccreditedShelterClassDefinition scope.shelterIdentity) ∧
    Section18BShelterStandardsComplete f.serviceScopes f.serviceStandards ∧
    Section18BShelterMinimumConditionsComplete f.serviceScopes f.minimumConditions

theorem section18b_shelter_scopes_use_designated_accredited_class
    (f : Section18BShelterGovernance)
    (h : Section18BShelterGovernanceComplete f) :
    ∀ scope, scope ∈ f.serviceScopes →
      f.designatedAccreditedShelterClassDefinition scope.shelterIdentity :=
  h.2.1

/-- Section 18B(2)(h): the directives must prescribe how risk assessment is
conducted in respect of a complainant for provision/referral of further services. -/
structure Section18BRiskAssessment where
  mannerOfRiskAssessmentSpecified : Prop
  riskAssessmentInRespectOfComplainantSpecified : Prop
  furtherServicesDirectProvisionSpecified : Prop
  furtherServicesReferralSpecified : Prop

/-- Section 18B(2)(h) retains the enacted alternative: the assessment method
must be directed to providing further services or referring the complainant
for them. A directive may specify either route or both. -/
def Section18BRiskAssessmentComplete (f : Section18BRiskAssessment) : Prop :=
  f.mannerOfRiskAssessmentSpecified ∧
  f.riskAssessmentInRespectOfComplainantSpecified ∧
  (f.furtherServicesDirectProvisionSpecified ∨
    f.furtherServicesReferralSpecified)

/-- The two actor labels expressly relevant to s 18B(3). They are
separate coverage labels, not asserted to be mutually exclusive: a
functionary is also a person. -/
inductive Section18BDisciplineActorClass
  | functionary
  | person
  deriving DecidableEq, Repr

def section18BRequiredDisciplineActorClasses : List Section18BDisciplineActorClass :=
  [.functionary, .person]

/-- A directive's disciplinary-content route for one actor label. The
identity is local to the directive model and does not prescribe a sanction. -/
structure Section18BDisciplinaryRoute where
  actorClass : Section18BDisciplineActorClass
  adequateStepsSpecified : Bool

/-- The disciplinary routes form part of the directive's operational
content record. -/
structure Section18BDiscipline where
  routes : List Section18BDisciplinaryRoute

/-- The directive must specify adequate disciplinary steps for both
statutory actor labels. One set of steps may serve both; distinct sanctions
or mutually exclusive actor classes are not required. -/
def Section18BDisciplineComplete (f : Section18BDiscipline) : Prop :=
  f.routes.length = section18BRequiredDisciplineActorClasses.length ∧
    section18BRequiredDisciplineActorClasses.all (fun actorClass =>
      decide (actorClass ∈ f.routes.map Section18BDisciplinaryRoute.actorClass)) = true ∧
    f.routes.all (fun route => route.adequateStepsSpecified) = true

/-- Statutory-content acceptance predicate covering all mandatory subjects
in s 18B(2)(a)–(h) and the disciplinary safeguard in s 18B(3). -/
structure Section18BOperationalContent where
  /-- Correlation identity of the directive set whose content is represented. -/
  directiveSetIdentity : Nat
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


/-! ## Section 18B(1) — directive subject-matter and statutory-purpose boundary

The five issuing Directors-General do not have an unbounded directive
mandate. Subsection (1) confines the subject matter to matters reasonably
necessary or expedient for functionaries and other relevant persons dealing
with domestic-violence incidents, to achieve the objects of the Act. These
open-textured evaluations remain explicit inputs rather than being replaced
by an invented checklist of permissible policy content. -/

structure Section18BDirectivePurpose where
  directiveSetIdentity : Nat
  mattersReasonablyNecessaryOrExpedient : Prop
  forFunctionariesOrOtherRelevantPersons : Prop
  concernsDealingWithDomesticViolenceIncidents : Prop
  directedToAchieveObjectsOfAct : Prop

def Section18BDirectivePurposeComplete
    (purpose : Section18BDirectivePurpose) : Prop :=
  purpose.mattersReasonablyNecessaryOrExpedient ∧
    purpose.forFunctionariesOrOtherRelevantPersons ∧
    purpose.concernsDealingWithDomesticViolenceIncidents ∧
    purpose.directedToAchieveObjectsOfAct

def Section18BDirectivePurposeLinkedComplete
    (purpose : Section18BDirectivePurpose) (directiveSetIdentity : Nat) : Prop :=
  Section18BDirectivePurposeComplete purpose ∧
    purpose.directiveSetIdentity = directiveSetIdentity

theorem section18b_directive_purpose_requires_reasonable_necessity_or_expediency
    (purpose : Section18BDirectivePurpose)
    (h : Section18BDirectivePurposeComplete purpose) :
    purpose.mattersReasonablyNecessaryOrExpedient := h.1

theorem section18b_directive_purpose_requires_act_object_alignment
    (purpose : Section18BDirectivePurpose)
    (h : Section18BDirectivePurposeComplete purpose) :
    purpose.directedToAchieveObjectsOfAct := h.2.2.2

/-! ## Section 18B — integrated directive compliance

Issuer identity, consultation, statutory purpose and prescribed directive
content are not independent alternative routes. They must concern the same
directive set and the same lifecycle evidence. -/

structure Section18BFullDirectiveComplianceLink where
  issuanceIdentity : Section18BJointIssuanceIdentityLink
  consultationIdentity : Section18BConsultationIdentityLink
  purpose : Section18BDirectivePurpose
  operationalContent : Section18BOperationalContent

def Section18BFullDirectiveCompliant
    (link : Section18BFullDirectiveComplianceLink) : Prop :=
  Section18BJointIssuanceIdentityLinkedCompliant link.issuanceIdentity ∧
    Section18BConsultationIdentityLinkedCompliant link.consultationIdentity ∧
    link.consultationIdentity.jointDirectiveSetIdentity =
      link.issuanceIdentity.jointDirectiveSetIdentity ∧
    link.consultationIdentity.instrumentEvidence =
      link.issuanceIdentity.lifecycleEvidence ∧
    Section18BDirectivePurposeLinkedComplete link.purpose
      link.issuanceIdentity.jointDirectiveSetIdentity ∧
    link.operationalContent.directiveSetIdentity =
      link.issuanceIdentity.jointDirectiveSetIdentity ∧
    Section18BOperationalContentComplete link.operationalContent

theorem section18b_full_directive_requires_same_joint_set
    (link : Section18BFullDirectiveComplianceLink)
    (h : Section18BFullDirectiveCompliant link) :
    link.consultationIdentity.jointDirectiveSetIdentity =
      link.issuanceIdentity.jointDirectiveSetIdentity :=
  h.2.2.1

theorem section18b_full_directive_requires_same_lifecycle_evidence
    (link : Section18BFullDirectiveComplianceLink)
    (h : Section18BFullDirectiveCompliant link) :
    link.consultationIdentity.instrumentEvidence =
      link.issuanceIdentity.lifecycleEvidence :=
  h.2.2.2.1

theorem section18b_full_directive_requires_purpose_same_joint_set
    (link : Section18BFullDirectiveComplianceLink)
    (h : Section18BFullDirectiveCompliant link) :
    link.purpose.directiveSetIdentity =
      link.issuanceIdentity.jointDirectiveSetIdentity :=
  h.2.2.2.2.1.2

theorem section18b_full_directive_requires_statutory_purpose
    (link : Section18BFullDirectiveComplianceLink)
    (h : Section18BFullDirectiveCompliant link) :
    Section18BDirectivePurposeComplete link.purpose :=
  h.2.2.2.2.1.1

theorem section18b_full_directive_requires_content_same_joint_set
    (link : Section18BFullDirectiveComplianceLink)
    (h : Section18BFullDirectiveCompliant link) :
    link.operationalContent.directiveSetIdentity =
      link.issuanceIdentity.jointDirectiveSetIdentity :=
  h.2.2.2.2.2.1

theorem section18b_full_directive_requires_operational_content
    (link : Section18BFullDirectiveComplianceLink)
    (h : Section18BFullDirectiveCompliant link) :
    Section18BOperationalContentComplete link.operationalContent :=
  h.2.2.2.2.2.2

theorem complete_section18b_operational_content_covers_discipline
    (f : Section18BOperationalContent) (h : Section18BOperationalContentComplete f) :
    Section18BDisciplineComplete f.discipline := h.2.2.2.2.2.2


/-! ## Section 3(3)(c) — further assistance / section 18B directive bridge

The section 3(3)(c) event-level duty and the section 18B directive-content
requirements are distinct propositions. This bridge requires both: the
section 3(3) assistance record asserts that further assistance was provided,
and the applicable section 18B directive set specifies a peace-officer route
for the recipient actually recorded in the event. The event carries a correlation token
for the applicable directive set; this is a traceability device, not a
statutory document or proof that the service assertion is factually true.
-/

/-- Event-level record for the further assistance contemplated by
s 3(3)(c). The recipient is one of the two classes named in s 18B(2)(d);
identity fields correlate the event with the responding peace officer and
incident already represented in the s 3 assistance/arrest link. -/
structure Section3FurtherAssistanceEvent where
  peaceOfficerIdentity : Nat
  incidentIdentity : Nat
  recipient : Section18BSceneRecipient
  assistanceDelivered : Prop

structure Section3FurtherAssistanceDirectiveLink where
  assistance : Section3AssistanceArrestLink
  event : Section3FurtherAssistanceEvent
  directive : Section18BFullDirectiveComplianceLink
  applicableDirectiveSetIdentity : Nat

def Section3FurtherAssistanceEventLinked
    (link : Section3FurtherAssistanceDirectiveLink) : Prop :=
  link.event.peaceOfficerIdentity =
      link.assistance.assistance.facts.peaceOfficerIdentity ∧
    link.assistance.assistance.facts.incidentIdentity =
      some link.event.incidentIdentity ∧
    link.event.assistanceDelivered

def Section3FurtherAssistanceDirectiveLinkedCompliant
    (link : Section3FurtherAssistanceDirectiveLink) : Prop :=
  Section3AssistanceArrestLinkedCompliant link.assistance ∧
  Section18BFullDirectiveCompliant link.directive ∧
  link.assistance.assistance.facts.furtherSection18BAssistanceProvided ∧
  Section3FurtherAssistanceEventLinked link ∧
  link.applicableDirectiveSetIdentity =
    link.directive.operationalContent.directiveSetIdentity ∧
  (∃ route,
    route ∈ link.directive.operationalContent.sceneAssistance.routes ∧
    route.responder = .peaceOfficer ∧
    route.recipient = link.event.recipient ∧
    route.assistanceSpecified = true)

theorem section3_further_assistance_requires_recorded_delivery
    (link : Section3FurtherAssistanceDirectiveLink)
    (h : Section3FurtherAssistanceDirectiveLinkedCompliant link) :
    link.assistance.assistance.facts.furtherSection18BAssistanceProvided :=
  h.2.2.1

theorem section3_further_assistance_requires_event_recipient_and_delivery
    (link : Section3FurtherAssistanceDirectiveLink)
    (h : Section3FurtherAssistanceDirectiveLinkedCompliant link) :
    link.event.assistanceDelivered :=
  h.2.2.2.1.2.2

theorem section3_further_assistance_requires_event_actor_and_incident_continuity
    (link : Section3FurtherAssistanceDirectiveLink)
    (h : Section3FurtherAssistanceDirectiveLinkedCompliant link) :
    link.event.peaceOfficerIdentity =
        link.assistance.assistance.facts.peaceOfficerIdentity ∧
      link.assistance.assistance.facts.incidentIdentity =
        some link.event.incidentIdentity :=
  ⟨h.2.2.2.1.1, h.2.2.2.1.2.1⟩

theorem section3_further_assistance_requires_applicable_directive_set
    (link : Section3FurtherAssistanceDirectiveLink)
    (h : Section3FurtherAssistanceDirectiveLinkedCompliant link) :
    link.applicableDirectiveSetIdentity =
      link.directive.operationalContent.directiveSetIdentity :=
  h.2.2.2.2.1

theorem section3_further_assistance_requires_peace_officer_route_for_event_recipient
    (link : Section3FurtherAssistanceDirectiveLink)
    (h : Section3FurtherAssistanceDirectiveLinkedCompliant link) :
    ∃ route,
      route ∈ link.directive.operationalContent.sceneAssistance.routes ∧
      route.responder = .peaceOfficer ∧
      route.recipient = link.event.recipient ∧
      route.assistanceSpecified = true :=
  h.2.2.2.2.2

theorem section3_further_assistance_rejects_missing_event_recipient_route
    (link : Section3FurtherAssistanceDirectiveLink)
    (h : Section3FurtherAssistanceDirectiveLinkedCompliant link)
    (hMissing : ∀ route,
      route ∈ link.directive.operationalContent.sceneAssistance.routes →
      ¬ (route.responder = .peaceOfficer ∧
        route.recipient = link.event.recipient ∧
        route.assistanceSpecified = true)) : False := by
  obtain ⟨route, hMember, hResponder, hRecipient, hSpecified⟩ :=
    section3_further_assistance_requires_peace_officer_route_for_event_recipient link h
  exact hMissing route hMember ⟨hResponder, hRecipient, hSpecified⟩


end DomesticViolenceAct
