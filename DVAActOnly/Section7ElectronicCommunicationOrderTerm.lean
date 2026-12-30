import DVAActOnly.ElectronicCommunication
import DVAActOnly.Section7ProhibitionRoutes

namespace DomesticViolenceAct

/-!
# DVA section 7(1)(gA): specified communication prohibition

The two statutory alternatives are kept distinct: disclosure of an electronic
communication, and making available a communication. The electronic branch
uses the DVA section 1 electronic-communication definition and its disclosure
predicate. The second branch carries only an opaque communication identity;
this module does not import the harassment-specific section 1 definition of
"communication" into section 7.
-/


private def s7GAContext (order respondent : Nat)
    (source : DVASection7ProtectionOrderSource := .section6) :
    DVASection7_1ProhibitionContextFacts :=
  { protectionOrderIdentity := order
    protectionOrderSource := source
    courtIdentity := 1
    courtFacts := {
      courtIdentity := 1
      anyCourtContemplatedUnderReferencedMagistratesCourtsAct := False
      familyCourtEstablishedInTermsOfAnActOfParliament := False
      magistratesCourtForDistrictContemplatedUnderReferencedAct := True }
    complainantIdentity := 20
    complainantEvidence := .direct {
      personIdentity := 20
      respondentIdentity := respondent
      isOrHasBeenSubjectedOrAllegedlySubjectedToAct := True
      domesticRelationshipEvidence := {
        complainantIdentity := 20
        respondentIdentity := respondent
        route := .familyConsanguinityAffinityOrAdoption
        marriedUnderLawCustomOrReligion := False
        cohabitedInNatureOfMarriage := False
        parentOrHadParentalResponsibility := False
        familyRelatedByConsanguinityAffinityOrAdoption := True
        engagedDatingCustomaryOrActualOrPerceivedIntimateRelationship := False
        closeRelationshipAssessment := none
        sharedOrFormerlySharedResidence := False }
      domesticViolenceFacts := {
        complainantIdentity := 20
        form := .physicalAbuse
        evidence := .physicalAbuse {
          complainantIdentity := 20
          mechanism := .physicalViolence
          directedAtComplainant := True
          substanceClass := none
          substanceAdministrationWithoutConsent := False } } }
    respondentIdentity := respondent }

private theorem s7GAContextQualifies (order respondent : Nat)
    (source : DVASection7ProtectionOrderSource := .section6) :
    DVASection7_1ProhibitionContextQualifies (s7GAContext order respondent source) := by
  simp [s7GAContext, DVASection7_1ProhibitionContextQualifies,
    DVASection7_1ComplainantRespondentIdentityLinked,
    DVASection1ComplainantQualifies,DVASection1DirectComplainantQualifies,
    DVASection1ComplainantPersonIdentity,
    DVASection1DomesticRelationshipEstablished,
    DVASection1DomesticViolenceQualifies,
    DVASection1DomesticViolenceEvidenceForm,
    DVASection1DomesticViolenceEvidenceComplainantIdentity,
    DVASection1DomesticViolenceEvidenceQualifies,
    DVASection1PhysicalAbuseQualifies,
    DVASection1CourtQualifies,DVASection1CourtQualifiesForVersion]

private theorem s7GAContextProjectionIdentities (order respondent : Nat)
    (source : DVASection7ProtectionOrderSource := .section6) :
    (s7GAContext order respondent source).protectionOrderIdentity = order ∧
      (s7GAContext order respondent source).respondentIdentity = respondent := by
  constructor <;> rfl

inductive DVASection7GAProhibitedCommunication
  | discloseElectronicCommunication
      (facts : DVASection1ElectronicCommunicationFacts)
  | makeAvailableCommunication (communicationIdentity : Nat)

structure DVASection7GAProtectionOrderTermFacts where
  context : DVASection7_1ProhibitionContextFacts
  protectionOrderIdentity : Nat
  termProtectionOrderIdentity : Nat
  respondentIdentity : Nat
  termRespondentIdentity : Nat
  specifiedCommunicationIdentity : Nat
  termSpecifiedInProtectionOrder : Prop
  prohibitedCommunication : DVASection7GAProhibitedCommunication

@[simp] def DVASection7GACommunicationIdentityQualifies
    (f : DVASection7GAProtectionOrderTermFacts) : Prop :=
  match f.prohibitedCommunication with
  | .discloseElectronicCommunication communicationFacts =>
      communicationFacts.communicationIdentity =
        f.specifiedCommunicationIdentity
  | .makeAvailableCommunication communicationIdentity =>
      communicationIdentity = f.specifiedCommunicationIdentity

@[simp] def DVASection7GAElectronicEvidenceQualifies
    (f : DVASection7GAProtectionOrderTermFacts) : Prop :=
  match f.prohibitedCommunication with
  | .discloseElectronicCommunication communicationFacts =>
      DVASection1ElectronicCommunicationQualifies communicationFacts
  | .makeAvailableCommunication _ => True

def DVASection7GAProtectionOrderTermQualifies
    (f : DVASection7GAProtectionOrderTermFacts) : Prop :=
  DVASection7_1ProhibitionContextQualifies f.context ∧
  f.context.protectionOrderIdentity = f.protectionOrderIdentity ∧
  f.context.respondentIdentity = f.respondentIdentity ∧
  f.protectionOrderIdentity = f.termProtectionOrderIdentity ∧
  f.respondentIdentity = f.termRespondentIdentity ∧
  f.termSpecifiedInProtectionOrder ∧
  DVASection7GACommunicationIdentityQualifies f ∧
  DVASection7GAElectronicEvidenceQualifies f

theorem dva_s7_1_ga_term_requires_s7_prohibition_context
    (f : DVASection7GAProtectionOrderTermFacts)
    (h : DVASection7GAProtectionOrderTermQualifies f) :
    DVASection7_1ProhibitionContextQualifies f.context := h.1

theorem dva_s7_1_ga_term_requires_same_protection_order_and_respondent
    (f : DVASection7GAProtectionOrderTermFacts)
    (h : DVASection7GAProtectionOrderTermQualifies f) :
    f.protectionOrderIdentity = f.termProtectionOrderIdentity ∧
    f.respondentIdentity = f.termRespondentIdentity := by
  rcases h with ⟨_, _, _, hOrder, hRespondent, _, _, _⟩
  exact ⟨hOrder, hRespondent⟩

theorem dva_s7_1_ga_electronic_disclosure_requires_typed_communication
    (f : DVASection7GAProtectionOrderTermFacts)
    (h : DVASection7GAProtectionOrderTermQualifies f) :
    DVASection7GAElectronicEvidenceQualifies f :=
  h.2.2.2.2.2.2.2

example : DVASection7GAProtectionOrderTermQualifies
    { context := s7GAContext 1 10
      protectionOrderIdentity := 1
      termProtectionOrderIdentity := 1
      respondentIdentity := 10
      termRespondentIdentity := 10
      specifiedCommunicationIdentity := 700
      termSpecifiedInProtectionOrder := True
      prohibitedCommunication :=
        .discloseElectronicCommunication {
          communicationIdentity := 700
          representationKind := .text
          representsInformation := True
          disclosureFacts :=
            { communicationIdentity := 700
              serviceFacts :=
                { serviceIdentity := 701
                  whollyConsistsOfConveyance := True
                  mainlyConsistsOfConveyance := False
                  conveyanceByAnyMeans := True
                  conveysElectronicCommunication := True
                  overElectronicCommunicationNetwork := True
                  isBroadcastingServiceUnderReferencedDefinition := False }
              route := .sentToPerson 20 .intendedRecipient } } } := by
  simp [DVASection7GAProtectionOrderTermQualifies, s7GAContextQualifies, s7GAContextProjectionIdentities,
    DVASection1ElectronicCommunicationQualifies,
    DVASection1DisclosureQualifies,
    DVASection1ElectronicCommunicationsServiceQualifies]

example : DVASection7GAProtectionOrderTermQualifies
    { context := s7GAContext 2 11
      protectionOrderIdentity := 2
      termProtectionOrderIdentity := 2
      respondentIdentity := 11
      termRespondentIdentity := 11
      specifiedCommunicationIdentity := 800
      termSpecifiedInProtectionOrder := True
      prohibitedCommunication := .makeAvailableCommunication 800 } := by
  simp [DVASection7GAProtectionOrderTermQualifies, s7GAContextQualifies, s7GAContextProjectionIdentities]

example : DVASection7GAProtectionOrderTermQualifies
    { context := s7GAContext 3 12 .section5
      protectionOrderIdentity := 3
      termProtectionOrderIdentity := 3
      respondentIdentity := 12
      termRespondentIdentity := 12
      specifiedCommunicationIdentity := 900
      termSpecifiedInProtectionOrder := True
      prohibitedCommunication := .makeAvailableCommunication 900 } := by
  simp [DVASection7GAProtectionOrderTermQualifies, s7GAContextQualifies, s7GAContextProjectionIdentities]

example : ¬ DVASection7GAProtectionOrderTermQualifies
    { context := s7GAContext 1 10
      protectionOrderIdentity := 1
      termProtectionOrderIdentity := 2
      respondentIdentity := 10
      termRespondentIdentity := 10
      specifiedCommunicationIdentity := 700
      termSpecifiedInProtectionOrder := True
      prohibitedCommunication := .makeAvailableCommunication 700 } := by
  simp [DVASection7GAProtectionOrderTermQualifies]

example : ¬ DVASection7GAProtectionOrderTermQualifies
    { context := s7GAContext 1 10
      protectionOrderIdentity := 1
      termProtectionOrderIdentity := 1
      respondentIdentity := 10
      termRespondentIdentity := 10
      specifiedCommunicationIdentity := 701
      termSpecifiedInProtectionOrder := True
      prohibitedCommunication :=
        .discloseElectronicCommunication {
          communicationIdentity := 700
          representationKind := .text
          representsInformation := True
          disclosureFacts :=
            { communicationIdentity := 700
              serviceFacts :=
                { serviceIdentity := 702
                  whollyConsistsOfConveyance := True
                  mainlyConsistsOfConveyance := False
                  conveyanceByAnyMeans := True
                  conveysElectronicCommunication := True
                  overElectronicCommunicationNetwork := True
                  isBroadcastingServiceUnderReferencedDefinition := False }
              route := .sentToPerson 20 .intendedRecipient } } } := by
  simp [DVASection7GAProtectionOrderTermQualifies,
    DVASection1ElectronicCommunicationQualifies,
    DVASection1DisclosureQualifies,
    DVASection1ElectronicCommunicationsServiceQualifies]

example : ¬ DVASection7GAProtectionOrderTermQualifies
    { context := s7GAContext 1 10
      protectionOrderIdentity := 1
      termProtectionOrderIdentity := 1
      respondentIdentity := 10
      termRespondentIdentity := 10
      specifiedCommunicationIdentity := 700
      termSpecifiedInProtectionOrder := True
      prohibitedCommunication :=
        .discloseElectronicCommunication {
          communicationIdentity := 700
          representationKind := .text
          representsInformation := True
          disclosureFacts :=
            { communicationIdentity := 700
              serviceFacts :=
                { serviceIdentity := 701
                  whollyConsistsOfConveyance := False
                  mainlyConsistsOfConveyance := False
                  conveyanceByAnyMeans := True
                  conveysElectronicCommunication := True
                  overElectronicCommunicationNetwork := True
                  isBroadcastingServiceUnderReferencedDefinition := False }
              route := .sentToPerson 20 .intendedRecipient } } } := by
  simp [DVASection7GAProtectionOrderTermQualifies,
    DVASection1ElectronicCommunicationQualifies,
    DVASection1DisclosureQualifies,
    DVASection1ElectronicCommunicationsServiceQualifies]


example : ¬ DVASection7GAProtectionOrderTermQualifies
    { context := s7GAContext 1 10
      protectionOrderIdentity := 1
      termProtectionOrderIdentity := 1
      respondentIdentity := 10
      termRespondentIdentity := 11
      specifiedCommunicationIdentity := 700
      termSpecifiedInProtectionOrder := True
      prohibitedCommunication := .makeAvailableCommunication 700 } := by
  simp [DVASection7GAProtectionOrderTermQualifies]

example : ¬ DVASection7GAProtectionOrderTermQualifies
    { context := s7GAContext 1 10
      protectionOrderIdentity := 1
      termProtectionOrderIdentity := 1
      respondentIdentity := 10
      termRespondentIdentity := 10
      specifiedCommunicationIdentity := 700
      termSpecifiedInProtectionOrder := False
      prohibitedCommunication := .makeAvailableCommunication 700 } := by
  simp [DVASection7GAProtectionOrderTermQualifies]

end DomesticViolenceAct
