import DVAActOnly.ResidenceDefinition
import DVAActOnly.Section13ServiceAndFees

namespace DomesticViolenceAct

/-!
# DVA section 1 "residence" — section 13(1)(a)–(b) consumers

Section 13(1)(a)'s residence service-location alternative consumes the
section 1 residence definition. The business, employment and study
alternatives do not. Section 13(1)(b)'s special personal-service rule is
triggered by the complainant and respondent sharing a residence; that
shared-residence fact is linked to one qualifying section 1 residence and
the same parties. Prescribed service manner and external actor tests remain
opaque.
-/

structure DVASection13ResidenceServiceDefinitionLinkFacts where
  serviceFacts : DVASection13ServiceFacts
  serviceLocationResidenceIdentity : Nat
  residenceEvidence : Option DVASection1ResidenceFacts

def DVASection13ResidenceServiceDefinitionLinked
    (f : DVASection13ResidenceServiceDefinitionLinkFacts) : Prop :=
  DVASection13ServiceCompliant f.serviceFacts ∧
  (f.serviceFacts.serviceLocation = .residence →
    ∃ residence,
      f.residenceEvidence = some residence ∧
      residence.residenceIdentity = f.serviceLocationResidenceIdentity ∧
      DVASection1ResidenceQualifies residence)

theorem dva_s13_1_a_residence_service_requires_DVA_defined_residence
    (f : DVASection13ResidenceServiceDefinitionLinkFacts)
    (h : DVASection13ResidenceServiceDefinitionLinked f)
    (hResidenceLocation : f.serviceFacts.serviceLocation = .residence) :
    ∃ residence,
      f.residenceEvidence = some residence ∧
      residence.residenceIdentity = f.serviceLocationResidenceIdentity ∧
      DVASection1ResidenceQualifies residence :=
  h.2 hResidenceLocation

theorem dva_s13_1_a_non_residence_service_location_does_not_require_residence_evidence
    (f : DVASection13ResidenceServiceDefinitionLinkFacts)
    (h : DVASection13ResidenceServiceDefinitionLinked f) :
    DVASection13ServiceCompliant f.serviceFacts :=
  h.1

structure DVASection13SharedResidenceDefinitionLinkFacts where
  serviceFacts : DVASection13SharedResidencePersonalServiceFacts
  residenceIdentity : Nat
  residenceEvidence : Option DVASection1ResidenceFacts
  relationFacts : DVASection1ResidenceRelationFacts
  respondentResidenceIdentity : Nat
  respondentUsesSameResidence : Prop

def DVASection13SharedResidenceDefinitionLinked
    (f : DVASection13SharedResidenceDefinitionLinkFacts) : Prop :=
  DVASection13SharedResidencePersonalServiceCompliant f.serviceFacts ∧
  (f.serviceFacts.complainantAndRespondentShareSameResidence →
    ∃ residence,
      f.residenceEvidence = some residence ∧
      residence.residenceIdentity = f.residenceIdentity ∧
      DVASection1ResidenceQualifies residence ∧
      f.relationFacts.residenceIdentity = f.residenceIdentity ∧
      f.relationFacts.complainantIdentity = f.serviceFacts.complainantIdentity ∧
      f.relationFacts.respondentIdentity = f.serviceFacts.respondentIdentity ∧
      f.relationFacts.complainantUsesResidence ∧
      f.respondentResidenceIdentity = f.residenceIdentity ∧
      f.respondentUsesSameResidence ∧
      f.relationFacts.sharedByComplainantAndRespondent)

theorem dva_s13_1_b_shared_residence_service_uses_DVA_definition_and_same_parties
    (f : DVASection13SharedResidenceDefinitionLinkFacts)
    (h : DVASection13SharedResidenceDefinitionLinked f)
    (hShared : f.serviceFacts.complainantAndRespondentShareSameResidence) :
    ∃ residence,
      f.residenceEvidence = some residence ∧
      residence.residenceIdentity = f.residenceIdentity ∧
      DVASection1ResidenceQualifies residence ∧
      f.relationFacts.complainantIdentity = f.serviceFacts.complainantIdentity ∧
      f.relationFacts.respondentIdentity = f.serviceFacts.respondentIdentity ∧
      f.relationFacts.sharedByComplainantAndRespondent := by
  rcases h.2 hShared with
    ⟨residence,hEvidence,hIdentity,hQualifies,_,hComplainant,hRespondent,
      _hComplainantUses,hRespondentResidenceIdentity,_hRespondentUses,
      hSharedRelation⟩
  exact ⟨residence,hEvidence,hIdentity,hQualifies,
    hComplainant,hRespondent,hSharedRelation⟩

private def s13ResidenceClerk : DVASection1ClerkOfCourtFacts :=
  { personIdentity := 13
    role := .clerk
    appointedUnderReferencedMagistratesCourtsActSection13 := True }

private def s13ResidenceService : DVASection13ServiceFacts :=
  { serviceActorFacts := {
      route := .clerk
      actorIdentity := 13
      clerkFacts := some s13ResidenceClerk
      sheriffFacts := none
      peaceOfficerFacts := none }
    personAffectedIdentity := 21
    documentIdentity := 31
    serviceEventIdentity := 301
    serviceLocation := .residence
    serviceEffectedImmediately := True
    serviceInPrescribedManner := True }

private def s13ResidenceServiceLink : DVASection13ResidenceServiceDefinitionLinkFacts :=
  { serviceFacts := s13ResidenceService
    serviceLocationResidenceIdentity := 80
    residenceEvidence := some {
      residenceIdentity := 80
      kind := .boat
      usedAsPlaceOfResidenceByNaturalPerson := True
      otherPersonsAlsoOccupy := True } }

example : DVASection13ResidenceServiceDefinitionLinked
    s13ResidenceServiceLink := by
  simp [DVASection13ResidenceServiceDefinitionLinked,
    DVASection13ServiceCompliant,DVASection13ServiceActorQualifies,
    DVASection1ClerkOfCourtQualifies,DVASection1ResidenceQualifies,
    s13ResidenceServiceLink,s13ResidenceService,s13ResidenceClerk]

example : ¬ DVASection13ResidenceServiceDefinitionLinked
    { s13ResidenceServiceLink with residenceEvidence := none } := by
  simp [DVASection13ResidenceServiceDefinitionLinked,
    DVASection13ServiceCompliant,DVASection13ServiceActorQualifies,
    DVASection1ClerkOfCourtQualifies,DVASection1ResidenceQualifies,
    s13ResidenceServiceLink,s13ResidenceService,s13ResidenceClerk]

private def s13NonResidenceServiceLink : DVASection13ResidenceServiceDefinitionLinkFacts :=
  { serviceFacts := { s13ResidenceService with serviceLocation := .study }
    serviceLocationResidenceIdentity := 0
    residenceEvidence := none }

example : DVASection13ResidenceServiceDefinitionLinked
    s13NonResidenceServiceLink := by
  simp [DVASection13ResidenceServiceDefinitionLinked,
    DVASection13ServiceCompliant,DVASection13ServiceActorQualifies,
    DVASection1ClerkOfCourtQualifies,s13NonResidenceServiceLink,
    s13ResidenceService,s13ResidenceClerk]

private def s13SharedResidenceService : DVASection13SharedResidencePersonalServiceFacts :=
  { serviceActorFacts := {
      route := .clerk
      actorIdentity := 13
      clerkFacts := some s13ResidenceClerk
      sheriffFacts := none
      peaceOfficerFacts := none }
    complainantIdentity := 21
    respondentIdentity := 22
    complainantAndRespondentShareSameResidence := True
    documentIdentity := 31
    serviceEventIdentity := 302
    documentGroup := .documentsUnderSection5_3aOr5_4Or6_5a
    documentSourceSection := .section5InterimOrder
    recipientIdentity := 22
    serviceEffectedByHand := True
    recipientPersonallyServed := True }

private def s13SharedResidenceDefinitionLink : DVASection13SharedResidenceDefinitionLinkFacts :=
  { serviceFacts := s13SharedResidenceService
    residenceIdentity := 80
    residenceEvidence := some {
      residenceIdentity := 80
      kind := .house
      usedAsPlaceOfResidenceByNaturalPerson := True
      otherPersonsAlsoOccupy := True }
    relationFacts := {
      residenceIdentity := 80
      complainantIdentity := 21
      respondentIdentity := 22
      sharedByComplainantAndRespondent := True
      complainantUsesResidence := True
      complainantOrdinarilyLivesOrLivedInResidence := True }
    respondentResidenceIdentity := 80
    respondentUsesSameResidence := True }

example : DVASection13SharedResidenceDefinitionLinked
    s13SharedResidenceDefinitionLink := by
  simp [DVASection13SharedResidenceDefinitionLinked,
    DVASection13SharedResidencePersonalServiceCompliant,
    DVASection13ServiceActorQualifies,DVASection1ClerkOfCourtQualifies,
    DVASection1ResidenceQualifies,s13SharedResidenceDefinitionLink,
    s13SharedResidenceService,s13ResidenceClerk]

example : ¬ DVASection13SharedResidenceDefinitionLinked
    { s13SharedResidenceDefinitionLink with
      relationFacts := {
        s13SharedResidenceDefinitionLink.relationFacts with
        respondentIdentity := 99 } } := by
  simp [DVASection13SharedResidenceDefinitionLinked,
    DVASection13SharedResidencePersonalServiceCompliant,
    DVASection13ServiceActorQualifies,DVASection1ClerkOfCourtQualifies,
    DVASection1ResidenceQualifies,s13SharedResidenceDefinitionLink,
    s13SharedResidenceService,s13ResidenceClerk]


example : ¬ DVASection13SharedResidenceDefinitionLinked
    { s13SharedResidenceDefinitionLink with
      respondentResidenceIdentity := 99 } := by
  simp [DVASection13SharedResidenceDefinitionLinked,
    DVASection13SharedResidencePersonalServiceCompliant,
    DVASection13ServiceActorQualifies,DVASection1ClerkOfCourtQualifies,
    DVASection1ResidenceQualifies,s13SharedResidenceDefinitionLink,
    s13SharedResidenceService,s13ResidenceClerk]

example : ¬ DVASection13SharedResidenceDefinitionLinked
    { s13SharedResidenceDefinitionLink with
      respondentUsesSameResidence := False } := by
  simp [DVASection13SharedResidenceDefinitionLinked,
    DVASection13SharedResidencePersonalServiceCompliant,
    DVASection13ServiceActorQualifies,DVASection1ClerkOfCourtQualifies,
    DVASection1ResidenceQualifies,s13SharedResidenceDefinitionLink,
    s13SharedResidenceService,s13ResidenceClerk]

example : ¬ DVASection13SharedResidenceDefinitionLinked
    { s13SharedResidenceDefinitionLink with
      relationFacts := {
        s13SharedResidenceDefinitionLink.relationFacts with
        complainantUsesResidence := False } } := by
  simp [DVASection13SharedResidenceDefinitionLinked,
    DVASection13SharedResidencePersonalServiceCompliant,
    DVASection13ServiceActorQualifies,DVASection1ClerkOfCourtQualifies,
    DVASection1ResidenceQualifies,s13SharedResidenceDefinitionLink,
    s13SharedResidenceService,s13ResidenceClerk]

end DomesticViolenceAct
