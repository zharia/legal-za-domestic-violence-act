import DomesticViolence.ProceedingsAndCosts
import DomesticViolence.ProtectionOrders
import DomesticViolence.Reporting

namespace DomesticViolenceAct

/-- Section 17(1) offence classes, retaining the distinct statutory
incorporation points. -/
inductive Section17Subsection1Offence
  | contraventionOfSection7OrderTerm
  | identityRevealingPublicationUnderSection11_2_a
  | failureToComplyWithSection11_2_bDirection
  | wilfullyFalseMaterialStatementInAffidavitOrDeclaration
  deriving DecidableEq, Repr

structure Section17Subsection1Facts where
  offence : Section17Subsection1Offence
  contravenesSection7ProhibitionConditionObligationOrOrder : Prop
  publicationMayIdentifyParty : Prop
  publicationOccurs : Prop
  courtDirectionUnderSection11_2_bIssued : Prop
  failsToComplyWithCourtPublicationDirection : Prop
  affidavitMadeUnderSection8_4_a : Prop
  declarationRelatingToAnyApplicationUnderAct : Prop
  statementFalseInMaterialRespect : Prop
  statementMadeWilfully : Prop

/-- Section 17(1) offence elements are kept separate. Paragraphs (a)-(c)
incorporate their respective statutory contraventions; paragraph (d) alone
expressly adds the cumulative material-falsity and wilfulness requirements.
This does not determine any common-law fault requirement that may apply. -/
def Section17Subsection1OffenceCommitted
    (f : Section17Subsection1Facts) : Prop :=
  match f.offence with
  | .contraventionOfSection7OrderTerm =>
      f.contravenesSection7ProhibitionConditionObligationOrOrder
  | .identityRevealingPublicationUnderSection11_2_a =>
      f.publicationMayIdentifyParty ∧ f.publicationOccurs
  | .failureToComplyWithSection11_2_bDirection =>
      f.courtDirectionUnderSection11_2_bIssued ∧
        f.failsToComplyWithCourtPublicationDirection
  | .wilfullyFalseMaterialStatementInAffidavitOrDeclaration =>
      (f.affidavitMadeUnderSection8_4_a ∨
        f.declarationRelatingToAnyApplicationUnderAct) ∧
        f.statementFalseInMaterialRespect ∧ f.statementMadeWilfully

/-- The term as it appears in the issued protection order. The statutory
provision class is explicit; order and respondent identities are not inferred
from the later breach event. -/
structure Section7OrderTermRecord where
  protectionOrderIdentity : Nat
  termIdentity : Nat
  respondentIdentity : Person
  content : Section7OrderTermContent
  includedInIssuedProtectionOrder : Prop

/-- A breach is an event, not merely a free-standing assertion. It identifies
the order, the actual term and the respondent, and separately records the
conduct-to-term contravention finding. -/
structure Section7OrderBreachEvent where
  eventIdentity : Nat
  protectionOrderIdentity : Nat
  termIdentity : Nat
  respondentIdentity : Person
  actualConductContravenesTerm : Prop

/-- Section 17(1)(a): the offence must concern an issued section 7 order,
one actual term in that order, and a breach event concerning that same
order/term/respondent. The underlying order's legal validity is not silently
made an additional offence element; term-specific validity remains governed
by the relevant section 7 rules and independent review. -/
structure Section17Section7OrderBreachLink where
  facts : Section17Subsection1Facts
  issuedProtectionOrderIdentity : Nat
  orderTerm : Section7OrderTermRecord
  allegedBreachEventIdentity : Nat
  breachEvent : Section7OrderBreachEvent
  orderIssued : Prop

def Section17Section7OrderBreachLinkedOffenceCommitted
    (link : Section17Section7OrderBreachLink) : Prop :=
  Section17Subsection1OffenceCommitted link.facts ∧
    link.facts.offence = .contraventionOfSection7OrderTerm ∧
    link.orderIssued ∧
    link.orderTerm.includedInIssuedProtectionOrder ∧
    link.orderTerm.protectionOrderIdentity = link.issuedProtectionOrderIdentity ∧
    link.breachEvent.protectionOrderIdentity = link.issuedProtectionOrderIdentity ∧
    link.allegedBreachEventIdentity = link.breachEvent.eventIdentity ∧
    link.orderTerm.termIdentity = link.breachEvent.termIdentity ∧
    link.orderTerm.respondentIdentity = link.breachEvent.respondentIdentity ∧
    link.facts.contravenesSection7ProhibitionConditionObligationOrOrder =
      link.breachEvent.actualConductContravenesTerm

theorem section17_section7_offence_requires_issued_order
    (link : Section17Section7OrderBreachLink)
    (h : Section17Section7OrderBreachLinkedOffenceCommitted link) :
    link.orderIssued :=
  h.2.2.1

theorem section17_section7_offence_requires_same_order_and_term
    (link : Section17Section7OrderBreachLink)
    (h : Section17Section7OrderBreachLinkedOffenceCommitted link) :
    link.orderTerm.protectionOrderIdentity = link.issuedProtectionOrderIdentity ∧
      link.orderTerm.termIdentity = link.breachEvent.termIdentity := by
  rcases h with ⟨_, _, _, _, hOrder, _, _, hTerm, _, _⟩
  exact ⟨hOrder, hTerm⟩

theorem section17_section7_offence_requires_identified_breach_event
    (link : Section17Section7OrderBreachLink)
    (h : Section17Section7OrderBreachLinkedOffenceCommitted link) :
    link.allegedBreachEventIdentity = link.breachEvent.eventIdentity := by
  rcases h with ⟨_, _, _, _, _, _, hEvent, _, _, _⟩
  exact hEvent

theorem section17_section7_offence_requires_same_respondent
    (link : Section17Section7OrderBreachLink)
    (h : Section17Section7OrderBreachLinkedOffenceCommitted link) :
    link.orderTerm.respondentIdentity = link.breachEvent.respondentIdentity := by
  rcases h with ⟨_, _, _, _, _, _, _, _, hRespondent, _⟩
  exact hRespondent

theorem section17_section7_offence_requires_actual_event_correlation
    (link : Section17Section7OrderBreachLink)
    (h : Section17Section7OrderBreachLinkedOffenceCommitted link) :
    link.facts.contravenesSection7ProhibitionConditionObligationOrOrder =
      link.breachEvent.actualConductContravenesTerm := by
  rcases h with ⟨_, _, _, _, _, _, _, _, _, hContravention⟩
  exact hContravention

/-- The actual publication event referred to by the s 17(1)(b)
allegation. The event carries its own identity, publication identity,
affected party and versioned s 11 facts. -/
structure Section17IdentityPublicationEvent where
  eventIdentity : Nat
  publicationIdentity : Nat
  publisherIdentity : Person
  affectedPartyIdentity : Person
  facts : Section11VersionedPublicationFacts

/-- Section 17(1)(b): bind the identity-revealing publication offence to the
same publication event and the same party whose identity may be revealed
under the section 11(2)(a) prohibition. -/
structure Section17IdentityPublicationLink where
  facts : Section17Subsection1Facts
  publicationEvent : Section17IdentityPublicationEvent
  allegedPublicationEventIdentity : Nat
  offencePublicationIdentity : Nat
  offencePublisherIdentity : Person
  offencePartyIdentity : Person

def Section17IdentityPublicationLinkedOffenceCommitted
    (link : Section17IdentityPublicationLink) : Prop :=
  Section17Subsection1OffenceCommitted link.facts ∧
    link.facts.offence = .identityRevealingPublicationUnderSection11_2_a ∧
    Section11VersionedPublicationProhibited link.publicationEvent.facts ∧
    link.publicationEvent.facts.publicationMayIdentifyParty ∧
    link.publicationEvent.facts.publicationOccurs ∧
    link.allegedPublicationEventIdentity =
      link.publicationEvent.eventIdentity ∧
    link.offencePublicationIdentity = link.publicationEvent.publicationIdentity ∧
    link.offencePublisherIdentity = link.publicationEvent.publisherIdentity ∧
    link.offencePartyIdentity = link.publicationEvent.affectedPartyIdentity ∧
    link.facts.publicationMayIdentifyParty =
      link.publicationEvent.facts.publicationMayIdentifyParty ∧
    link.facts.publicationOccurs = link.publicationEvent.facts.publicationOccurs

/-- The actual s 11(2)(b) non-compliance event identifies the direction
and court whose order is said to have been disobeyed. -/
structure Section17CourtDirectionBreachEvent where
  eventIdentity : Nat
  directionIdentity : Nat
  courtIdentity : Nat
  nonComplyingPersonIdentity : Person
  actualFailureToComply : Prop

/-- Section 17(1)(c): bind non-compliance to the same issued section 11(2)(b)
court direction and an actual failure event. The court must be qualified and
the direction must satisfy the interests-of-justice requirement. The original
statutory version only permits directions concerning information further to
the identity prohibition; the substituted version removes that limitation
from 14 April 2023. -/
structure Section17CourtDirectionBreachLink where
  facts : Section17Subsection1Facts
  direction : Section11VersionedCourtRestrictionLink
  directionDate : Section11EffectiveDate
  directionIdentity : Nat
  directionCourtIdentity : Nat
  qualificationCourtIdentity : Nat
  offenceActorIdentity : Person
  allegedBreachEventIdentity : Nat
  breachEvent : Section17CourtDirectionBreachEvent
  directionIssued : Prop

def Section17CourtDirectionBreachLinkedOffenceCommitted
    (link : Section17CourtDirectionBreachLink) : Prop :=
  Section17Subsection1OffenceCommitted link.facts ∧
    link.facts.offence = .failureToComplyWithSection11_2_bDirection ∧
    link.facts.courtDirectionUnderSection11_2_bIssued ∧
    link.facts.failsToComplyWithCourtPublicationDirection ∧
    Section11VersionedCourtRestrictionLinkedPermitted link.direction ∧
    link.direction.facts.courtDirectionProhibitsInformation ∧
    link.directionIssued ∧
    link.directionIdentity = link.breachEvent.directionIdentity ∧
    link.directionCourtIdentity = link.qualificationCourtIdentity ∧
    link.breachEvent.courtIdentity = link.directionCourtIdentity ∧
    link.offenceActorIdentity = link.breachEvent.nonComplyingPersonIdentity ∧
    link.allegedBreachEventIdentity = link.breachEvent.eventIdentity ∧
    link.facts.failsToComplyWithCourtPublicationDirection =
      link.breachEvent.actualFailureToComply ∧
    (¬ Section11DateBefore link.directionDate ⟨2023,4,14⟩ ∨
      link.direction.facts.informationIsFurtherToIdentityProhibition)

/-- The false-statement document route and fault/materiality elements,
separated as a reusable proof surface for the amended s 17(1)(d). -/
structure Section17FalseStatementFacts where
  affidavitUnderSection8_4_a : Prop
  declarationRelatingToAnyApplicationUnderAct : Prop
  falseInMaterialRespect : Prop
  madeWilfully : Prop

def Section17FalseStatementOffenceCommitted
    (f : Section17FalseStatementFacts) : Prop :=
  (f.affidavitUnderSection8_4_a ∨
    f.declarationRelatingToAnyApplicationUnderAct) ∧
    f.falseInMaterialRespect ∧ f.madeWilfully

/-- Section 17(1)(d): bind the false-statement offence's section 8(4)(a)
affidavit alternative to the same affidavit presented with the warrant and
to the complainant who made it. The existing material-falsity and wilfulness
requirements remain cumulative. -/
structure Section17Section8AffidavitFalseStatementLink where
  facts : Section17FalseStatementFacts
  breachAssessment : Section8BreachAssessmentFacts
  offenceAffidavitIdentity : Nat
  section8AffidavitIdentity : Nat
  complainantIdentity : Person
  affidavitMakerIdentity : Person

def Section17Section8AffidavitFalseStatementLinkedOffenceCommitted
    (link : Section17Section8AffidavitFalseStatementLink) : Prop :=
  Section17FalseStatementOffenceCommitted link.facts ∧
    link.facts.affidavitUnderSection8_4_a ∧
    link.breachAssessment.warrantAndPrescribedBreachAffidavitPresented ∧
    link.offenceAffidavitIdentity = link.section8AffidavitIdentity ∧
    link.affidavitMakerIdentity = link.complainantIdentity

theorem section17_section8_affidavit_offence_requires_same_affidavit
    (link : Section17Section8AffidavitFalseStatementLink)
    (h : Section17Section8AffidavitFalseStatementLinkedOffenceCommitted link) :
    link.offenceAffidavitIdentity = link.section8AffidavitIdentity :=
  h.2.2.2.1

theorem section17_section8_affidavit_offence_requires_complainant_maker
    (link : Section17Section8AffidavitFalseStatementLink)
    (h : Section17Section8AffidavitFalseStatementLinkedOffenceCommitted link) :
    link.affidavitMakerIdentity = link.complainantIdentity :=
  h.2.2.2.2

/-! ## Section 17(1)(d) — version-sensitive document routes

The 2021 replacement was effective from 14 April 2023 and confined the
document route to an affidavit under s 8(4)(a). Act 15 of 2023 s 19 added
the declaration relating to any application under the Act, effective on
publication on 3 April 2024. This temporal interface deliberately starts
at the 2021 replacement; it does not purport to restate the original
pre-14-April-2023 paragraph. -/

structure Section17EffectiveDate where
  year : Nat
  month : Nat
  day : Nat
  deriving DecidableEq, Repr

def LegalDateBefore (left right : Section17EffectiveDate) : Prop :=
  left.year < right.year ∨
    (left.year = right.year ∧ left.month < right.month) ∨
    (left.year = right.year ∧ left.month = right.month ∧ left.day < right.day)

def LegalDateOnOrAfter (date boundary : Section17EffectiveDate) : Prop :=
  ¬ LegalDateBefore date boundary

/-- Act 14 of 2021's replacement section 17(2)-(4) commenced on
14 April 2023. Shared gate for the three inserted offence/penalty routes. -/
def Section17Subsections2to4Applicable
    (date : Section17EffectiveDate) : Prop :=
  ¬ LegalDateBefore date ⟨2023,4,14⟩

/-- Section 17(2): the section 5A(3) witness offence. -/
def Section17WitnessOffence (f : Section5AWitnessDutyFacts) : Prop :=
  Section5AWitnessOffence f

/-- The inserted s 17(2) penalty/offence route is temporally available only
from commencement of Act 14 of 2021's replacement section 17. The underlying
s 5A(3) offence remains the complete subpoena-or-warning plus enumerated-
failure predicate; this wrapper adds the section 17 commencement boundary. -/
structure Section17VersionedWitnessOffenceFacts where
  conductDate : Section17EffectiveDate
  witnessFacts : Section5AWitnessDutyFacts

def Section17VersionedWitnessOffenceCommitted
    (f : Section17VersionedWitnessOffenceFacts) : Prop :=
  Section17Subsections2to4Applicable f.conductDate ∧
    Section17WitnessOffence f.witnessFacts

/-- Identity-complete s 17(2) route: the witness named by the subpoena or
warning, the person associated with the alleged failure event, and the
charged witness must be the same person. -/
structure Section17VersionedWitnessOffenceIdentityFacts where
  conductDate : Section17EffectiveDate
  witnessFacts : Section5AWitnessDutyFacts
  chargedWitnessIdentity : Nat
  compulsionSubjectIdentity : Nat
  failureEventSubjectIdentity : Nat

def Section17VersionedWitnessOffenceIdentityCommitted
    (f : Section17VersionedWitnessOffenceIdentityFacts) : Prop :=
  Section17Subsections2to4Applicable f.conductDate ∧
    Section17WitnessOffence f.witnessFacts ∧
    f.chargedWitnessIdentity = f.compulsionSubjectIdentity ∧
    f.chargedWitnessIdentity = f.failureEventSubjectIdentity

theorem section17_2_versioned_identity_route_projects_to_s5a
    (f : Section17VersionedWitnessOffenceIdentityFacts)
    (h : Section17VersionedWitnessOffenceIdentityCommitted f) :
    Section5AWitnessOffence f.witnessFacts :=
  h.2.1

theorem section17_2_witness_offence_projects_to_section5a
    (f : Section17VersionedWitnessOffenceFacts)
    (h : Section17VersionedWitnessOffenceCommitted f) :
    Section5AWitnessOffence f.witnessFacts :=
  h.2

/-- Section 17(3): the four alternative section 5B(11) provider/employee
offence routes. -/
inductive Section17ECSPFailure
  | failureToProvideRequiredInformationInTime
  | materiallyFalseAffidavitStatement
  | failureToComplyWithRemovalOrDisablingOrder
  | failureToNotifyRespondentWithin48Hours
  deriving DecidableEq, Repr

inductive Section17ECSPActor
  | serviceProvider
  | employee
  deriving DecidableEq, Repr

/-! ## Section 17(3) — enacted provider-offence cross-reference

Act 14 of 2021 s 22, as printed in GG 45824 at p. 56, refers to
offences in s 5B(11)(a)-(d). Those are the four provider/employee offence
paragraphs created by s 5B(11). The two types below distinguish the
reference occurrence in s 17(3) from the offence-unit locator set; their
four entries correspond exactly. The former U-077 discrepancy was caused
by an erroneous source-note transcription, not by the enacted text. -/

inductive Section17ECSPEnactedReference
  | section5B_11_a
  | section5B_11_b
  | section5B_11_c
  | section5B_11_d
  deriving DecidableEq, Repr

inductive Section5BProviderOffenceReference
  | section5B_11_a
  | section5B_11_b
  | section5B_11_c
  | section5B_11_d
  deriving DecidableEq, Repr

def section17_3EnactedCrossReferences :
    List Section17ECSPEnactedReference :=
  [.section5B_11_a, .section5B_11_b, .section5B_11_c, .section5B_11_d]

def section5BProviderOffenceReferences :
    List Section5BProviderOffenceReference :=
  [.section5B_11_a, .section5B_11_b, .section5B_11_c, .section5B_11_d]

def Section17ECSPEnactedReference.toProviderOffenceReference :
    Section17ECSPEnactedReference → Section5BProviderOffenceReference
  | .section5B_11_a => .section5B_11_a
  | .section5B_11_b => .section5B_11_b
  | .section5B_11_c => .section5B_11_c
  | .section5B_11_d => .section5B_11_d

theorem section17_3_enacted_reference_is_section5B_11 :
    section17_3EnactedCrossReferences =
      [.section5B_11_a, .section5B_11_b, .section5B_11_c, .section5B_11_d] := rfl

theorem section5B_provider_offences_are_section5B_11 :
    section5BProviderOffenceReferences =
      [.section5B_11_a, .section5B_11_b, .section5B_11_c, .section5B_11_d] := rfl

theorem section17_3_enacted_references_match_offence_units :
    section17_3EnactedCrossReferences.map
      Section17ECSPEnactedReference.toProviderOffenceReference =
        section5BProviderOffenceReferences := by
  decide

theorem section17_3_enacted_reference_has_four_paragraphs :
    section17_3EnactedCrossReferences.length = 4 := by
  decide

theorem section5B_provider_offence_reference_has_four_paragraphs :
    section5BProviderOffenceReferences.length = 4 := by
  decide

structure Section17ECSPOffenceFacts where
  actor : Section17ECSPActor
  failure : Section17ECSPFailure
  requiredInformationNotProvidedWithinFiveDaysOrExtension : Prop
  materiallyFalseStatementInSpecifiedAffidavit : Prop
  removalOrDisablingOrderNotCompliedWith : Prop
  respondentNotNotifiedWithin48Hours : Prop

def Section17ECSPOffenceCommitted
    (f : Section17ECSPOffenceFacts) : Prop :=
  match f.failure with
  | .failureToProvideRequiredInformationInTime =>
      f.requiredInformationNotProvidedWithinFiveDaysOrExtension
  | .materiallyFalseAffidavitStatement =>
      f.materiallyFalseStatementInSpecifiedAffidavit
  | .failureToComplyWithRemovalOrDisablingOrder =>
      f.removalOrDisablingOrderNotCompliedWith
  | .failureToNotifyRespondentWithin48Hours =>
      f.respondentNotNotifiedWithin48Hours

/-- Section 17(3) applies the s 5B(11)(a)-(d) offence routes only from
commencement of the replacement section 17. Actor and failure class remain
typed inputs; sentencing consequences are selected separately by actor. -/
structure Section17VersionedECSPOffenceFacts where
  conductDate : Section17EffectiveDate
  offenceFacts : Section17ECSPOffenceFacts

def Section17VersionedECSPOffenceCommitted
    (f : Section17VersionedECSPOffenceFacts) : Prop :=
  Section17Subsections2to4Applicable f.conductDate ∧
    Section17ECSPOffenceCommitted f.offenceFacts

theorem section17_3_versioned_offence_projects_to_s5b
    (f : Section17VersionedECSPOffenceFacts)
    (h : Section17VersionedECSPOffenceCommitted f) :
    Section17ECSPOffenceCommitted f.offenceFacts :=
  h.2

/-- Section 17(4) applies the penalty to the actual s 2B failure
predicate. Reusing the complete s 2B facts prevents the penalty interface
from weakening the statutory adult, residual-route, epistemic-trigger and
failure-to-report conditions into two disconnected Boolean inputs. -/
structure Section17AdultReportingOffenceFacts where
  reportingFacts : Section2BReportFacts

def Section17AdultReportingOffenceCommitted
    (f : Section17AdultReportingOffenceFacts) : Prop :=
  Section2BFailureOffence f.reportingFacts

/-- Section 17(4) applies the s 2B(4) offence/penalty route only from
commencement of the replacement section 17. The full s 2B failure predicate
is retained without reducing it to an abstract omission flag. -/
structure Section17VersionedAdultReportingOffenceFacts where
  conductDate : Section17EffectiveDate
  offenceFacts : Section17AdultReportingOffenceFacts

def Section17VersionedAdultReportingOffenceCommitted
    (f : Section17VersionedAdultReportingOffenceFacts) : Prop :=
  Section17Subsections2to4Applicable f.conductDate ∧
    Section17AdultReportingOffenceCommitted f.offenceFacts

theorem section17_4_versioned_offence_projects_to_s2b
    (f : Section17VersionedAdultReportingOffenceFacts)
    (h : Section17VersionedAdultReportingOffenceCommitted f) :
    Section17AdultReportingOffenceCommitted f.offenceFacts :=
  h.2

/-- Identity-complete s 17(4) interface: the commencement gate, s 2B(4)
failure predicate and the qualified adult reporter identity are joined in
one offence/penalty route. -/
structure Section17VersionedAdultReportingOffenceIdentityFacts where
  conductDate : Section17EffectiveDate
  offenceIdentityLink : Section2BFailureOffenceIdentityLink

def Section17VersionedAdultReportingOffenceIdentityCommitted
    (f : Section17VersionedAdultReportingOffenceIdentityFacts) : Prop :=
  Section17Subsections2to4Applicable f.conductDate ∧
    Section2BFailureOffenceAdultReporterLinked f.offenceIdentityLink

theorem section17_4_versioned_identity_route_projects_to_s2b_failure
    (f : Section17VersionedAdultReportingOffenceIdentityFacts)
    (h : Section17VersionedAdultReportingOffenceIdentityCommitted f) :
    Section2BFailureOffence f.offenceIdentityLink.facts :=
  h.2.1

theorem section17_4_versioned_identity_route_preserves_adult_reporter
    (f : Section17VersionedAdultReportingOffenceIdentityFacts)
    (h : Section17VersionedAdultReportingOffenceIdentityCommitted f) :
    f.offenceIdentityLink.facts.reporterIdentity =
      some f.offenceIdentityLink.adultQualification.reporterIdentity :=
  h.2.2.1

def Section17AdultReportingOffenceFacts.fromSection2B
    (f : Section2BReportFacts) : Section17AdultReportingOffenceFacts :=
  ⟨f⟩

theorem section17_4_offence_projects_to_section2b_failure
    (f : Section17AdultReportingOffenceFacts)
    (h : Section17AdultReportingOffenceCommitted f) :
    Section2BFailureOffence f.reportingFacts := h

theorem section17_4_offence_is_exact_section2b_failure
    (f : Section17AdultReportingOffenceFacts) :
    Section17AdultReportingOffenceCommitted f =
      Section2BFailureOffence f.reportingFacts := rfl

/-- Section 19(2)(c): a regulation offence exists only if the regulation
itself provides that contravention/non-compliance is an offence. -/
structure Section19RegulationOffenceFacts where
  regulationExpresslyCreatesOffence : Prop
  personContravenesProvisionOrFailsToComply : Prop

def Section19RegulationOffenceCommitted
    (f : Section19RegulationOffenceFacts) : Prop :=
  f.regulationExpresslyCreatesOffence ∧
    f.personContravenesProvisionOrFailsToComply

/-- Section 17(1) penalty bands: first and subsequent convictions differ
for s 17(1)(a) and paragraphs (b)-(d). -/
inductive Section17ConvictionHistory
  | firstConviction
  | secondOrSubsequentConviction
  deriving DecidableEq, Repr

structure Section17PenaltyMaximum where
  imprisonmentMonths : Nat
  fineMayBeImposed : Bool
  imprisonmentMayBeImposed : Bool
  bothFineAndImprisonmentMayBeImposed : Bool
  deriving DecidableEq, Repr

def Section17_1_aPenalty :
    Section17ConvictionHistory → Section17PenaltyMaximum
  | .firstConviction => ⟨60,true,true,true⟩
  | .secondOrSubsequentConviction => ⟨120,true,true,false⟩

def Section17_1_b_to_dPenalty :
    Section17ConvictionHistory → Section17PenaltyMaximum
  | .firstConviction => ⟨24,true,true,true⟩
  | .secondOrSubsequentConviction => ⟨48,true,true,true⟩

def Section17_2Penalty : Section17PenaltyMaximum := ⟨6,true,true,true⟩

/-- Select the subsection (1) penalty branch from the actual offence class
and conviction history. Paragraph (a) alone uses the five-year and ten-year bands;
paragraphs (b)-(d) share the two-year and four-year bands. -/
def Section17Subsection1PenaltyFor
    (offence : Section17Subsection1Offence)
    (history : Section17ConvictionHistory) : Section17PenaltyMaximum :=
  match offence with
  | .contraventionOfSection7OrderTerm => Section17_1_aPenalty history
  | .identityRevealingPublicationUnderSection11_2_a =>
      Section17_1_b_to_dPenalty history
  | .failureToComplyWithSection11_2_bDirection =>
      Section17_1_b_to_dPenalty history
  | .wilfullyFalseMaterialStatementInAffidavitOrDeclaration =>
      Section17_1_b_to_dPenalty history

theorem section17_1_a_penalty_selector_uses_aggravated_band
    (history : Section17ConvictionHistory) :
    Section17Subsection1PenaltyFor
      .contraventionOfSection7OrderTerm history =
        Section17_1_aPenalty history := by
  cases history <;> rfl

theorem section17_1_b_to_d_penalty_selector_uses_common_band
    (offence : Section17Subsection1Offence)
    (history : Section17ConvictionHistory)
    (h : offence ≠ .contraventionOfSection7OrderTerm) :
    Section17Subsection1PenaltyFor offence history =
      Section17_1_b_to_dPenalty history := by
  cases offence <;> simp_all [Section17Subsection1PenaltyFor]

/-- Section 17(3) applies the same underlying s 5B(11)(a)-(d) offence
routes to either a provider or its employee, but prescribes different
sentencing consequences for the two actor classes. An absent numeric cap
means that this subsection states no maximum for that component; it does not
assert that the fine is unlimited. -/
structure Section17ECSPPenalty where
  fineMaximumRand : Option Nat
  imprisonmentMaximumMonths : Option Nat
  fineMayBeImposed : Bool
  imprisonmentMayBeImposed : Bool
  bothFineAndImprisonmentMayBeImposed : Bool
  deriving DecidableEq, Repr

def Section17_3PenaltyForActor :
    Section17ECSPActor → Section17ECSPPenalty
  | .serviceProvider => ⟨some 10000, none, true, false, false⟩
  | .employee => ⟨none, some 6, true, true, true⟩

def Section17_3ProviderFineMaximumRand : Nat :=
  (Section17_3PenaltyForActor .serviceProvider).fineMaximumRand.getD 0

def Section17_3EmployeePenalty : Section17PenaltyMaximum :=
  ⟨(Section17_3PenaltyForActor .employee).imprisonmentMaximumMonths.getD 0,
    (Section17_3PenaltyForActor .employee).fineMayBeImposed,
    (Section17_3PenaltyForActor .employee).imprisonmentMayBeImposed,
    (Section17_3PenaltyForActor .employee).bothFineAndImprisonmentMayBeImposed⟩

def Section17_4Penalty : Section17PenaltyMaximum := ⟨3,true,true,true⟩

/-- Section 19(2)(c) regulation-offence ceiling. -/
def Section19RegulationOffencePenalty : Section17PenaltyMaximum :=
  ⟨12,true,true,false⟩

/-- Section 19(2): regulation-making constraints include prior parliamentary
submission and, where state expenditure may result, consultation with the
Cabinet member responsible for finance. -/
structure Section19RegulationMakingFacts where
  regulationMade : Prop
  gazettePublicationOccurs : Prop
  submittedToParliamentBeforeGazettePublication : Prop
  mayResultInStateExpenditure : Prop
  financeConsultationOccurred : Prop

/-- Unversioned s 19(2) procedure. Gazette submission is a pre-publication
condition; Finance consultation is a pre-making condition where expenditure
may result. The source-versioned predicate below supplies the applicable
office designations. -/
def Section19RegulationMakingCompliant
    (f : Section19RegulationMakingFacts) : Prop :=
  (f.gazettePublicationOccurs →
    (f.regulationMade ∧ f.submittedToParliamentBeforeGazettePublication)) ∧
  (f.regulationMade ∧ f.mayResultInStateExpenditure →
    f.financeConsultationOccurred)




/-! ## Section 19 — original and substituted regulation-making powers

Act 14 of 2021 s 25 substituted s 19, effective 14 April 2023. The
original power covered prescribed forms, matters required to be prescribed,
and other matters considered necessary or expedient to achieve the Act's
objects. The substituted power adds State financial assistance and
State-funded legal aid as express subjects, and renumbers the remaining
general powers. These are subjects of a regulation-making power, not
automatic individual entitlements. -/

inductive Section19MinisterDesignation
  | ministerOfJustice
  | ministerUnderAct
  deriving DecidableEq, Repr

inductive Section19OriginalRegulationSubject where
  | prescribedForm (requiredByAct : Prop)
  | prescribedMatter (requiredByAct : Prop)
  | necessaryOrExpedient (ministerDeemsSo : Prop) (advancesActObjects : Prop)

def Section19OriginalRegulationSubjectWithinPower :
    Section19OriginalRegulationSubject → Prop
  | .prescribedForm requiredByAct => requiredByAct
  | .prescribedMatter requiredByAct => requiredByAct
  | .necessaryOrExpedient ministerDeemsSo advancesActObjects =>
      ministerDeemsSo ∧ advancesActObjects

inductive Section19FinancialAssistanceRecipient
  | complainantWithoutMeans
  | respondentWithoutMeans
  | witnessAttendingProceedings
  deriving DecidableEq, Repr

structure Section19FinancialAssistanceScopeFacts where
  recipient : Section19FinancialAssistanceRecipient
  serviceUnderAct : Prop
  serviceFeeCharged : Prop
  lacksMeansToPayServiceFees : Prop
  attendsProceedingsUnderAct : Prop

def Section19FinancialAssistanceWithinPower
    (f : Section19FinancialAssistanceScopeFacts) : Prop :=
  match f.recipient with
  | .complainantWithoutMeans =>
      f.serviceUnderAct ∧ f.serviceFeeCharged ∧ f.lacksMeansToPayServiceFees
  | .respondentWithoutMeans =>
      f.serviceUnderAct ∧ f.serviceFeeCharged ∧ f.lacksMeansToPayServiceFees
  | .witnessAttendingProceedings =>
      f.attendsProceedingsUnderAct

inductive Section19LegalAidRecipient
  | complainant
  | respondent
  | personWithDisability
  | olderPerson
  | child
  deriving DecidableEq, Repr

structure Section19LegalAidScopeFacts where
  recipient : Section19LegalAidRecipient
  recipientIdentity : Nat
  disabilityEvidence : Option (Nat × DisabilityStatus)
  childAgeEvidence : Option (Nat × Nat)
  olderPersonEvidence : Option (Nat × OlderPersonStatus)
  complainantEvidence : Option ComplainantDefinitionAssessment
  respondentEvidence : Option RespondentDefinitionAssessment
  appropriateCase : Prop
  legalAidAtStateExpense : Prop
  consultationWithLegalAidSouthAfrica : Prop
  assistsWithProtectionOrderApplication : Prop

/-- The s 19(1)(c) disability-recipient route consumes the DVA's own
section 1 disability definition. This is an individual legal-aid recipient
qualification, unlike the aggregate class-level s 18B directive obligation.
Other listed recipient routes remain independent. -/
def Section19LegalAidDisabilityRecipientQualified
    (f : Section19LegalAidScopeFacts) : Prop :=
  match f.recipient with
  | .personWithDisability =>
      match f.disabilityEvidence with
      | some (evidenceIdentity, evidence) =>
          evidenceIdentity = f.recipientIdentity ∧ IsDvaDisability evidence
      | none => False
  | _ => True

/-- The s 19(1)(c) child-recipient route consumes the DVA's strict
under-eighteen definition. Age evidence is tied to the same legal-aid
recipient; the other four recipient classes do not activate this gate. -/
def Section19LegalAidChildRecipientQualified
    (f : Section19LegalAidScopeFacts) : Prop :=
  match f.recipient with
  | .child =>
      match f.childAgeEvidence with
      | some (evidenceIdentity, ageInYears) =>
          evidenceIdentity = f.recipientIdentity ∧ IsChild ageInYears
      | none => False
  | _ => True

/-- The s 19(1)(c) older-person recipient route consumes the
Older Persons Act qualification through the established external-law
interface. Identity is bound to the same legal-aid recipient; no age
threshold is invented in the DVA model. -/
def Section19LegalAidOlderPersonRecipientQualified
    (f : Section19LegalAidScopeFacts) : Prop :=
  match f.recipient with
  | .olderPerson =>
      match f.olderPersonEvidence with
      | some (evidenceIdentity, status) =>
          evidenceIdentity = f.recipientIdentity ∧
            status.qualifiesUnderOlderPersonsAct
      | none => False
  | _ => True

/-- The s 19(1)(c) complainant route consumes the DVA complainant definition
for the same recipient identity. -/
def Section19LegalAidComplainantRecipientQualified
    (f : Section19LegalAidScopeFacts) : Prop :=
  match f.recipient with
  | .complainant =>
      match f.complainantEvidence with
      | some assessment =>
          assessment.person = f.recipientIdentity ∧ assessment.Qualifies
      | none => False
  | _ => True

/-- The s 19(1)(c) respondent route consumes the DVA respondent definition
for the same recipient identity, preserving direct-act OR third-party use. -/
def Section19LegalAidRespondentRecipientQualified
    (f : Section19LegalAidScopeFacts) : Prop :=
  match f.recipient with
  | .respondent =>
      match f.respondentEvidence with
      | some assessment =>
          assessment.person = f.recipientIdentity ∧ assessment.Qualifies
      | none => False
  | _ => True

def Section19LegalAidWithinPower
    (f : Section19LegalAidScopeFacts) : Prop :=
  f.appropriateCase ∧ f.legalAidAtStateExpense ∧
    f.consultationWithLegalAidSouthAfrica ∧
    f.assistsWithProtectionOrderApplication ∧
    Section19LegalAidDisabilityRecipientQualified f ∧
    Section19LegalAidChildRecipientQualified f ∧
    Section19LegalAidOlderPersonRecipientQualified f ∧
    Section19LegalAidComplainantRecipientQualified f ∧
    Section19LegalAidRespondentRecipientQualified f

inductive Section19SubstitutedRegulationSubject where
  | prescribedForm (requiredByAct : Prop)
  | stateFinancialAssistance (facts : Section19FinancialAssistanceScopeFacts)
  | stateLegalAid (facts : Section19LegalAidScopeFacts)
  | prescribedMatter (requiredByAct : Prop)
  | necessaryOrExpedient (ministerDeemsSo : Prop) (advancesActObjects : Prop)

def Section19SubstitutedRegulationSubjectWithinPower :
    Section19SubstitutedRegulationSubject → Prop
  | .prescribedForm requiredByAct => requiredByAct
  | .stateFinancialAssistance facts => Section19FinancialAssistanceWithinPower facts
  | .stateLegalAid facts => Section19LegalAidWithinPower facts
  | .prescribedMatter requiredByAct => requiredByAct
  | .necessaryOrExpedient ministerDeemsSo advancesActObjects =>
      ministerDeemsSo ∧ advancesActObjects

inductive Section19VersionedRegulationSubject where
  | original (subject : Section19OriginalRegulationSubject)
  | substituted (subject : Section19SubstitutedRegulationSubject)

structure Section19VersionedRegulationScopeFacts where
  regulationDate : Section17EffectiveDate
  ministerDesignation : Section19MinisterDesignation
  subject : Section19VersionedRegulationSubject

def Section19VersionedRegulationScopeWithinPower
    (f : Section19VersionedRegulationScopeFacts) : Prop :=
  match f.subject with
  | .original subject =>
      LegalDateBefore f.regulationDate ⟨2023,4,14⟩ ∧
        f.ministerDesignation = .ministerOfJustice ∧
        Section19OriginalRegulationSubjectWithinPower subject
  | .substituted subject =>
      ¬ LegalDateBefore f.regulationDate ⟨2023,4,14⟩ ∧
        f.ministerDesignation = .ministerUnderAct ∧
        Section19SubstitutedRegulationSubjectWithinPower subject

/-! ## Section 19(2) — versioned parliamentary and Finance procedure

The parliamentary-before-Gazette condition applies when a regulation is
published. The expenditure condition applies when a regulation is made
and may result in State expenditure. The statutory consultation office
changes from the Minister of Finance to the Cabinet member responsible
for finance on 14 April 2023. -/

inductive Section19FinanceConsultationOffice
  | ministerOfFinance
  | cabinetMemberResponsibleForFinance
  deriving DecidableEq, Repr

structure Section19VersionedRegulationProcedureFacts where
  regulationDate : Section17EffectiveDate
  ministerDesignation : Section19MinisterDesignation
  regulationMade : Prop
  gazettePublicationOccurs : Prop
  submittedToParliamentBeforeGazettePublication : Prop
  mayResultInStateExpenditure : Prop
  financeConsultationOffice : Section19FinanceConsultationOffice
  financeConsultationOccurredBeforeMaking : Prop

def Section19VersionedRegulationProcedureCompliant
    (f : Section19VersionedRegulationProcedureFacts) : Prop := by
  classical
  exact
    (f.gazettePublicationOccurs →
      (f.regulationMade ∧ f.submittedToParliamentBeforeGazettePublication)) ∧
    (f.regulationMade →
      (if LegalDateBefore f.regulationDate ⟨2023,4,14⟩
        then f.ministerDesignation = .ministerOfJustice
        else f.ministerDesignation = .ministerUnderAct)) ∧
    (f.regulationMade ∧ f.mayResultInStateExpenditure →
      (f.financeConsultationOccurredBeforeMaking ∧
        (if LegalDateBefore f.regulationDate ⟨2023,4,14⟩
          then f.financeConsultationOffice = .ministerOfFinance
          else f.financeConsultationOffice = .cabinetMemberResponsibleForFinance)))


/-- Full s 19 acceptance: the subject-matter power and the subsection (2)
procedure must concern the same regulation date and Minister designation. -/
structure Section19FullRegulationComplianceLink where
  scope : Section19VersionedRegulationScopeFacts
  procedure : Section19VersionedRegulationProcedureFacts

def Section19FullRegulationCompliant
    (link : Section19FullRegulationComplianceLink) : Prop :=
  Section19VersionedRegulationScopeWithinPower link.scope ∧
    Section19VersionedRegulationProcedureCompliant link.procedure ∧
    link.scope.regulationDate = link.procedure.regulationDate ∧
    link.scope.ministerDesignation = link.procedure.ministerDesignation

/-- The amended section 19(2)(c) permits a regulation to create an offence
only for contravention/non-compliance with that regulation. -/
structure Section19RegulationOffencePenaltyFacts where
  offenceFacts : Section19RegulationOffenceFacts
  imposedPenalty : Section17PenaltyMaximum

def Section19RegulationOffencePenaltyWithinCeiling
    (f : Section19RegulationOffencePenaltyFacts) : Prop :=
  Section19RegulationOffenceCommitted f.offenceFacts ∧
    f.imposedPenalty.imprisonmentMonths ≤ 12 ∧
    f.imposedPenalty.fineMayBeImposed = true ∧
    f.imposedPenalty.imprisonmentMayBeImposed = true ∧
    f.imposedPenalty.bothFineAndImprisonmentMayBeImposed = false

theorem section19_regulation_offence_maximum_is_one_year :
    Section19RegulationOffencePenalty.imprisonmentMonths = 12 := rfl




/-! ## Section 17 — original and amended offence/penalty versions

Act 14 of 2021 s 22 substituted s 17 in full, effective 14 April 2023.
The original s 17(1)(a) penalty was up to five years' imprisonment or a
fine or both; paragraphs (b)-(d) carried up to two years or a fine or both,
without a first/repeat distinction. The replacement introduced graduated
first and subsequent conviction bands and inserted subsections (2)-(4).
Act 15 of 2023 s 19 later added the declaration route to paragraph (1)(d),
effective 3 April 2024. -/

structure Section17OriginalFalseStatementFacts where
  conductDate : Section17EffectiveDate
  affidavitUnderSection8_4_a : Prop
  declarationRelatingToAnyActApplication : Prop
  falseInMaterialRespect : Prop
  madeWilfully : Prop

def Section17OriginalFalseStatementOffenceCommitted
    (f : Section17OriginalFalseStatementFacts) : Prop :=
  LegalDateBefore f.conductDate ⟨2023,4,14⟩ ∧
    f.affidavitUnderSection8_4_a ∧
    f.falseInMaterialRespect ∧ f.madeWilfully

inductive Section17OffenceParagraph
  | paragraphA
  | paragraphB
  | paragraphC
  | paragraphD
  deriving DecidableEq, Repr

def Section17OriginalPenaltyForParagraph
    (paragraph : Section17OffenceParagraph) : Section17PenaltyMaximum :=
  match paragraph with
  | .paragraphA => ⟨60,true,true,true⟩
  | .paragraphB | .paragraphC | .paragraphD => ⟨24,true,true,true⟩

def Section17AmendedPenaltyForParagraph
    (paragraph : Section17OffenceParagraph)
    (history : Section17ConvictionHistory) : Section17PenaltyMaximum :=
  match paragraph with
  | .paragraphA => Section17_1_aPenalty history
  | .paragraphB | .paragraphC | .paragraphD =>
      Section17_1_b_to_dPenalty history

structure Section17VersionedPenaltyFacts where
  offenceDate : Section17EffectiveDate
  paragraph : Section17OffenceParagraph
  convictionHistory : Section17ConvictionHistory
  penalty : Section17PenaltyMaximum

def Section17PenaltyMatches
    (actual expected : Section17PenaltyMaximum) : Prop :=
  actual.imprisonmentMonths = expected.imprisonmentMonths ∧
  actual.fineMayBeImposed = expected.fineMayBeImposed ∧
  actual.imprisonmentMayBeImposed = expected.imprisonmentMayBeImposed ∧
  actual.bothFineAndImprisonmentMayBeImposed =
    expected.bothFineAndImprisonmentMayBeImposed

def Section17VersionedPenaltyAllowed
    (f : Section17VersionedPenaltyFacts) : Prop :=
  (LegalDateBefore f.offenceDate ⟨2023,4,14⟩ ∧
    Section17PenaltyMatches f.penalty
      (Section17OriginalPenaltyForParagraph f.paragraph)) ∨
  (¬ LegalDateBefore f.offenceDate ⟨2023,4,14⟩ ∧
    Section17PenaltyMatches f.penalty
      (Section17AmendedPenaltyForParagraph f.paragraph f.convictionHistory))

/-- Map the offence class to the statutory penalty paragraph. -/
def Section17OffenceParagraphFor :
    Section17Subsection1Offence → Section17OffenceParagraph
  | .contraventionOfSection7OrderTerm => .paragraphA
  | .identityRevealingPublicationUnderSection11_2_a => .paragraphB
  | .failureToComplyWithSection11_2_bDirection => .paragraphC
  | .wilfullyFalseMaterialStatementInAffidavitOrDeclaration => .paragraphD



theorem section17_original_false_statement_affidavit_route
    (f : Section17OriginalFalseStatementFacts)
    (hDate : f.conductDate = ⟨2023,4,13⟩)
    (hAffidavit : f.affidavitUnderSection8_4_a)
    (hFalse : f.falseInMaterialRespect)
    (hWilful : f.madeWilfully) :
    Section17OriginalFalseStatementOffenceCommitted f := by
  have hBefore : LegalDateBefore f.conductDate ⟨2023,4,14⟩ := by
    unfold LegalDateBefore
    rw [hDate]
    decide
  exact ⟨hBefore, hAffidavit, hFalse, hWilful⟩

theorem section17_original_false_statement_rejects_declaration_only
    (f : Section17OriginalFalseStatementFacts)
    (hNoAffidavit : ¬ f.affidavitUnderSection8_4_a) :
    ¬ Section17OriginalFalseStatementOffenceCommitted f := by
  intro h
  exact hNoAffidavit h.2.1

theorem section17_amended_subsections_2_to_4_not_backdated
    (date : Section17EffectiveDate)
    (hDate : date = ⟨2023,4,13⟩) :
    ¬ Section17Subsections2to4Applicable date := by
  unfold Section17Subsections2to4Applicable LegalDateBefore
  rw [hDate]
  decide

theorem section17_amended_subsections_2_to_4_applicable
    (date : Section17EffectiveDate)
    (hDate : date = ⟨2023,4,14⟩) :
    Section17Subsections2to4Applicable date := by
  unfold Section17Subsections2to4Applicable LegalDateBefore
  rw [hDate]
  decide
structure Section17FalseStatementVersionedFacts where
  conductDate : Section17EffectiveDate
  affidavitUnderSection8_4_a : Prop
  declarationRelatingToAnyActApplication : Prop
  falseInMaterialRespect : Prop
  madeWilfully : Prop

def Section17FalseStatementVersionedOffenceCommitted
    (f : Section17FalseStatementVersionedFacts) : Prop :=
  LegalDateOnOrAfter f.conductDate ⟨2023,4,14⟩ ∧
    (f.affidavitUnderSection8_4_a ∨
      (LegalDateOnOrAfter f.conductDate ⟨2024,4,3⟩ ∧
        f.declarationRelatingToAnyActApplication)) ∧
    f.falseInMaterialRespect ∧ f.madeWilfully

/-- Version-aware subsection (1) offence predicate. Paragraph (d) keeps
the original affidavit-only route before 14 April 2023 and the Act 14
affidavit-only route until the Act 15 declaration alternative commences
on 3 April 2024. -/
def Section17VersionedSubsection1OffenceCommitted
    (date : Section17EffectiveDate)
    (facts : Section17Subsection1Facts) : Prop :=
  match facts.offence with
  | .wilfullyFalseMaterialStatementInAffidavitOrDeclaration =>
      (LegalDateBefore date ⟨2023,4,14⟩ ∧
        facts.affidavitMadeUnderSection8_4_a ∧
        facts.statementFalseInMaterialRespect ∧ facts.statementMadeWilfully) ∨
      (¬ LegalDateBefore date ⟨2023,4,14⟩ ∧
        Section17FalseStatementVersionedOffenceCommitted {
          conductDate := date
          affidavitUnderSection8_4_a := facts.affidavitMadeUnderSection8_4_a
          declarationRelatingToAnyActApplication :=
            facts.declarationRelatingToAnyApplicationUnderAct
          falseInMaterialRespect := facts.statementFalseInMaterialRespect
          madeWilfully := facts.statementMadeWilfully })
  | _ => Section17Subsection1OffenceCommitted facts

/-- Integrated subsection (1) offence and penalty record. The offence class,
offence date and conviction history jointly determine the only accepted
penalty profile. -/
structure Section17VersionedSubsection1OffencePenaltyFacts where
  conductDate : Section17EffectiveDate
  offenceFacts : Section17Subsection1Facts
  convictionHistory : Section17ConvictionHistory
  penalty : Section17PenaltyMaximum

def Section17VersionedSubsection1OffencePenaltyAllowed
    (f : Section17VersionedSubsection1OffencePenaltyFacts) : Prop :=
  Section17VersionedSubsection1OffenceCommitted
    f.conductDate f.offenceFacts ∧
    Section17VersionedPenaltyAllowed {
      offenceDate := f.conductDate
      paragraph := Section17OffenceParagraphFor f.offenceFacts.offence
      convictionHistory := f.convictionHistory
      penalty := f.penalty }

theorem section17_versioned_penalty_requires_offence
    (f : Section17VersionedSubsection1OffencePenaltyFacts)
    (h : Section17VersionedSubsection1OffencePenaltyAllowed f) :
    Section17VersionedSubsection1OffenceCommitted
      f.conductDate f.offenceFacts :=
  h.1

/-- Evidence interface for the declaration alternative added by Act 15
of 2023. The declaration must relate to an application contemplated by the
DVA; application and declarant identities are retained as external evidence
rather than inferred from the offence Boolean. -/
structure Section17ApplicationDeclarationEvidence where
  declarationIdentity : Nat
  applicationIdentity : Nat
  declarantIdentity : Person
  declarationMade : Prop
  applicationUnderAct : Prop
  declarationRelatesToApplication : Prop

structure Section17ApplicationDeclarationFalseStatementLink where
  facts : Section17FalseStatementVersionedFacts
  evidence : Section17ApplicationDeclarationEvidence
  offenceDeclarationIdentity : Nat
  offenceApplicationIdentity : Nat
  offenceDeclarantIdentity : Person

def Section17ApplicationDeclarationLinkedOffenceCommitted
    (link : Section17ApplicationDeclarationFalseStatementLink) : Prop :=
  Section17FalseStatementVersionedOffenceCommitted link.facts ∧
    link.facts.declarationRelatingToAnyActApplication ∧
    LegalDateOnOrAfter link.facts.conductDate ⟨2024,4,3⟩ ∧
    link.evidence.declarationMade ∧
    link.evidence.applicationUnderAct ∧
    link.evidence.declarationRelatesToApplication ∧
    link.offenceDeclarationIdentity = link.evidence.declarationIdentity ∧
    link.offenceApplicationIdentity = link.evidence.applicationIdentity ∧
    link.offenceDeclarantIdentity = link.evidence.declarantIdentity

theorem section17_1_d_act14_version_affidavit_route
    (f : Section17FalseStatementVersionedFacts)
    (hDate : f.conductDate = ⟨2023,4,14⟩)
    (hAffidavit : f.affidavitUnderSection8_4_a)
    (hFalse : f.falseInMaterialRespect)
    (hWilful : f.madeWilfully) :
    Section17FalseStatementVersionedOffenceCommitted f := by
  have hStart : LegalDateOnOrAfter f.conductDate ⟨2023,4,14⟩ := by
    unfold LegalDateOnOrAfter LegalDateBefore
    rw [hDate]
    decide
  exact ⟨hStart, Or.inl hAffidavit, hFalse, hWilful⟩

theorem section17_1_d_declaration_not_backdated_before_act15
    (f : Section17FalseStatementVersionedFacts)
    (hDate : f.conductDate = ⟨2024,4,2⟩)
    (hNoAffidavit : ¬ f.affidavitUnderSection8_4_a) :
    ¬ Section17FalseStatementVersionedOffenceCommitted f := by
  have hNotAct15 : ¬ LegalDateOnOrAfter f.conductDate ⟨2024,4,3⟩ := by
    unfold LegalDateOnOrAfter LegalDateBefore
    rw [hDate]
    decide
  intro h
  rcases h.2.1 with hAffidavit | hDeclarationDate
  · exact hNoAffidavit hAffidavit
  · exact hNotAct15 hDeclarationDate.1

theorem section17_1_d_act15_declaration_route
    (f : Section17FalseStatementVersionedFacts)
    (hDate : f.conductDate = ⟨2024,4,3⟩)
    (hDeclaration : f.declarationRelatingToAnyActApplication)
    (hFalse : f.falseInMaterialRespect)
    (hWilful : f.madeWilfully) :
    Section17FalseStatementVersionedOffenceCommitted f := by
  have hStart : LegalDateOnOrAfter f.conductDate ⟨2023,4,14⟩ := by
    unfold LegalDateOnOrAfter LegalDateBefore
    rw [hDate]
    decide
  have hAct15 : LegalDateOnOrAfter f.conductDate ⟨2024,4,3⟩ := by
    unfold LegalDateOnOrAfter LegalDateBefore
    rw [hDate]
    decide
  exact ⟨hStart, Or.inr ⟨hAct15, hDeclaration⟩, hFalse, hWilful⟩

theorem section17_1_d_temporal_model_does_not_restate_pre_act14_version
    (f : Section17FalseStatementVersionedFacts)
    (hDate : f.conductDate = ⟨2023,4,13⟩) :
    ¬ Section17FalseStatementVersionedOffenceCommitted f := by
  have hNotStart : ¬ LegalDateOnOrAfter f.conductDate ⟨2023,4,14⟩ := by
    unfold LegalDateOnOrAfter LegalDateBefore
    rw [hDate]
    decide
  intro h
  exact hNotStart h.1


/-! ## Section 17(3): actor-specific penalty boundaries and offence coverage -/

/-- The two actor classes have deliberately asymmetric statutory penalties:
a service provider is subject to a fine not exceeding R10,000, while an
employee is subject to a fine or imprisonment up to six months or both.
The absence of a numeric employee fine ceiling is represented as an absent
value, not as an invented amount or an assertion of unlimited liability. -/
def Section17ECSPPenaltyWithinStatutoryBoundary
    (actor : Section17ECSPActor) (penalty : Section17ECSPPenalty) : Prop :=
  match actor with
  | .serviceProvider =>
      penalty.fineMaximumRand = some 10000 ∧
      penalty.imprisonmentMaximumMonths = none ∧
      penalty.fineMayBeImposed = true ∧
      penalty.imprisonmentMayBeImposed = false ∧
      penalty.bothFineAndImprisonmentMayBeImposed = false
  | .employee =>
      penalty.fineMaximumRand = none ∧
      penalty.imprisonmentMaximumMonths = some 6 ∧
      penalty.fineMayBeImposed = true ∧
      penalty.imprisonmentMayBeImposed = true ∧
      penalty.bothFineAndImprisonmentMayBeImposed = true

theorem section17_3_provider_penalty_matches_statutory_boundary :
    Section17ECSPPenaltyWithinStatutoryBoundary .serviceProvider
      (Section17_3PenaltyForActor .serviceProvider) := by
  simp [Section17ECSPPenaltyWithinStatutoryBoundary, Section17_3PenaltyForActor]

theorem section17_3_employee_penalty_matches_statutory_boundary :
    Section17ECSPPenaltyWithinStatutoryBoundary .employee
      (Section17_3PenaltyForActor .employee) := by
  simp [Section17ECSPPenaltyWithinStatutoryBoundary, Section17_3PenaltyForActor]

theorem section17_3_provider_penalty_excludes_imprisonment :
    (Section17_3PenaltyForActor .serviceProvider).imprisonmentMayBeImposed = false := rfl

theorem section17_3_employee_penalty_allows_both :
    (Section17_3PenaltyForActor .employee).bothFineAndImprisonmentMayBeImposed = true := rfl

theorem section17_3_employee_imprisonment_ceiling_is_six_months :
    (Section17_3PenaltyForActor .employee).imprisonmentMaximumMonths = some 6 := rfl

/-- Section 17(3): an employee offence must be attributable to an employee
of the service provider whose statutory duty/order is engaged. The service
provider branch identifies the provider itself; neither branch conflates the
employee with the provider as a legal actor. -/
structure Section17ECSPActorIdentityLink where
  actor : Section17ECSPActor
  actorIdentity : Nat
  relevantServiceProviderIdentity : Nat
  relevantEmployeeIdentity : Nat
  employingServiceProviderIdentity : Nat

/-- The provider is the actor in the provider branch. In the employee
branch, the employee is a distinct actor and must be linked both to that
employee's identity and to the service provider that employs them. -/
def Section17ECSPActorIdentityLinked
    (link : Section17ECSPActorIdentityLink) : Prop :=
  match link.actor with
  | .serviceProvider =>
      link.actorIdentity = link.relevantServiceProviderIdentity
  | .employee =>
      link.actorIdentity = link.relevantEmployeeIdentity ∧
        link.employingServiceProviderIdentity = link.relevantServiceProviderIdentity

theorem section17_3_service_provider_actor_identity
    (link : Section17ECSPActorIdentityLink)
    (h : Section17ECSPActorIdentityLinked link)
    (hActor : link.actor = .serviceProvider) :
    link.actorIdentity = link.relevantServiceProviderIdentity := by
  simp [Section17ECSPActorIdentityLinked, hActor] at h
  exact h

theorem section17_3_employee_is_distinct_and_linked_to_relevant_provider
    (link : Section17ECSPActorIdentityLink)
    (h : Section17ECSPActorIdentityLinked link)
    (hActor : link.actor = .employee) :
    link.actorIdentity = link.relevantEmployeeIdentity ∧
      link.employingServiceProviderIdentity = link.relevantServiceProviderIdentity := by
  simp [Section17ECSPActorIdentityLinked, hActor] at h
  exact h

example : Section17ECSPActorIdentityLinked
    { actor := .serviceProvider
      actorIdentity := 41
      relevantServiceProviderIdentity := 41
      relevantEmployeeIdentity := 0
      employingServiceProviderIdentity := 0 } := by
  simp [Section17ECSPActorIdentityLinked]

example : Section17ECSPActorIdentityLinked
    { actor := .employee
      actorIdentity := 99
      relevantServiceProviderIdentity := 41
      relevantEmployeeIdentity := 99
      employingServiceProviderIdentity := 41 } := by
  simp [Section17ECSPActorIdentityLinked]

example : ¬ Section17ECSPActorIdentityLinked
    { actor := .employee
      actorIdentity := 99
      relevantServiceProviderIdentity := 41
      relevantEmployeeIdentity := 99
      employingServiceProviderIdentity := 42 } := by
  simp [Section17ECSPActorIdentityLinked]

/-- Correct employer attribution cannot cure an employee-identity mismatch. -/
example : ¬ Section17ECSPActorIdentityLinked
    { actor := .employee
      actorIdentity := 98
      relevantServiceProviderIdentity := 41
      relevantEmployeeIdentity := 99
      employingServiceProviderIdentity := 41 } := by
  simp [Section17ECSPActorIdentityLinked]

/-- An offence route and its penalty actor must refer to the same actor
class; the employee identity must not be replaced by the employer's
provider identity (or vice versa). -/
structure Section17ECSPOffenceActorRouteLink where
  offenceFacts : Section17ECSPOffenceFacts
  actorIdentity : Section17ECSPActorIdentityLink

def Section17ECSPOffenceActorRouteLinked
    (link : Section17ECSPOffenceActorRouteLink) : Prop :=
  Section17ECSPOffenceCommitted link.offenceFacts ∧
    link.actorIdentity.actor = link.offenceFacts.actor ∧
    Section17ECSPActorIdentityLinked link.actorIdentity

/-- Stronger section 17(3) penalty interface: commencement, the complete
s 5B(11) offence and the identity of the actual provider/employee actor are
joined in one record. This prevents an actor-specific penalty selection
from being based on a disconnected identity assertion. -/
structure Section17VersionedECSPOffenceActorFacts where
  conductDate : Section17EffectiveDate
  actorRoute : Section17ECSPOffenceActorRouteLink

def Section17VersionedECSPOffenceActorCommitted
    (f : Section17VersionedECSPOffenceActorFacts) : Prop :=
  Section17Subsections2to4Applicable f.conductDate ∧
    Section17ECSPOffenceActorRouteLinked f.actorRoute

theorem section17_3_versioned_actor_route_projects_to_s5b
    (f : Section17VersionedECSPOffenceActorFacts)
    (h : Section17VersionedECSPOffenceActorCommitted f) :
    Section17ECSPOffenceCommitted f.actorRoute.offenceFacts :=
  h.2.1

/-- The penalty profile is selected from the identity-linked actor class,
not from a disconnected or caller-supplied actor label. -/
def Section17VersionedECSPOffencePenalty
    (f : Section17VersionedECSPOffenceActorFacts) : Section17ECSPPenalty :=
  Section17_3PenaltyForActor f.actorRoute.actorIdentity.actor

theorem section17_3_versioned_penalty_uses_offence_actor
    (f : Section17VersionedECSPOffenceActorFacts)
    (h : Section17VersionedECSPOffenceActorCommitted f) :
    Section17VersionedECSPOffencePenalty f =
      Section17_3PenaltyForActor f.actorRoute.offenceFacts.actor := by
  unfold Section17VersionedECSPOffencePenalty
  rw [h.2.2.1]

theorem section17_3_offence_actor_identity_is_same_actor_class
    (link : Section17ECSPOffenceActorRouteLink)
    (h : Section17ECSPOffenceActorRouteLinked link) :
    link.actorIdentity.actor = link.offenceFacts.actor := h.2.1

example : ¬ Section17ECSPOffenceActorRouteLinked
    { offenceFacts := {
        actor := .employee
        failure := .failureToProvideRequiredInformationInTime
        requiredInformationNotProvidedWithinFiveDaysOrExtension := True
        materiallyFalseStatementInSpecifiedAffidavit := False
        removalOrDisablingOrderNotCompliedWith := False
        respondentNotNotifiedWithin48Hours := False }
      actorIdentity := {
        actor := .serviceProvider
        actorIdentity := 41
        relevantServiceProviderIdentity := 41
        relevantEmployeeIdentity := 99
        employingServiceProviderIdentity := 41 } } := by
  simp [Section17ECSPOffenceActorRouteLinked,
    Section17ECSPOffenceCommitted, Section17ECSPActorIdentityLinked]

end DomesticViolenceAct
