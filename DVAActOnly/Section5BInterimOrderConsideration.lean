import DVAActOnly.Section5BProviderDuties
import DVAActOnly.RespondentAttribution

namespace DomesticViolenceAct

/-!
# DVA section 5B(5)(a): discretionary interim-order consideration

On receipt of an affidavit from an electronic communications service
provider containing the information referred to in s 5B(1)(b), the court
may consider issuing an interim protection order under s 5(2) against the
respondent on the date to which the proceedings have been adjourned.

This is a permissive judicial power. The predicate requires the statutory
gateway and constrains the event only if the court elects to consider the
interim-order question. It does not compel consideration or issuance.
-/

structure DVASection5BInterimOrderConsiderationFacts where
  courtFacts : DVASection1CourtFacts
  respondentFacts : DVASection1RespondentFacts
  providerFacts : DVASection1ElectronicCommunicationsServiceProviderFacts
  applicationIdentity : Nat
  complainantIdentity : Nat
  respondentIdentity : Nat
  proceedingsApplicationIdentity : Nat
  affidavitIdentity : Nat
  receivedAffidavitIdentity : Nat
  affidavitProviderIdentity : Nat
  affidavitReceivedByCourt : Prop
  affidavitContainsSection5B1bInformation : Prop
  affidavitInformationIdentity : Nat
  informationFacts : DVASection5BInformationEvidenceFacts
  proceedingsAdjourned : Prop
  adjournedDate : Nat
  considerationOccurred : Prop
  considerationDate : Nat
  consideredIssuingInterimOrderUnderSection5_2 : Prop
  consideredRespondentIdentity : Nat
  courtReceivingAffidavitIdentity : Nat
  courtConsideringIdentity : Nat

def DVASection5BInterimOrderConsiderationCompliant
    (f : DVASection5BInterimOrderConsiderationFacts) : Prop :=
  DVASection1CourtQualifies f.courtFacts ∧
  DVASection1RespondentQualifies f.respondentFacts ∧
  DVASection1ElectronicCommunicationsServiceProviderQualifies f.providerFacts ∧
  f.respondentFacts.complainantIdentity = f.complainantIdentity ∧
  f.respondentFacts.respondentIdentity = f.respondentIdentity ∧
  f.respondentIdentity = f.consideredRespondentIdentity ∧
  f.proceedingsApplicationIdentity = f.applicationIdentity ∧
  f.informationFacts.informationFurnishedUnderSection5B1b ∧
  f.informationFacts.informationIdentity = f.affidavitInformationIdentity ∧
  f.informationFacts.originatingSection4ApplicationIdentity = f.applicationIdentity ∧
  f.informationFacts.section5_1ApplicationIdentity = f.applicationIdentity ∧
  f.affidavitReceivedByCourt ∧
  f.affidavitIdentity = f.receivedAffidavitIdentity ∧
  f.affidavitContainsSection5B1bInformation ∧
  f.affidavitProviderIdentity = f.providerFacts.providerIdentity ∧
  f.courtReceivingAffidavitIdentity = f.courtFacts.courtIdentity ∧
  f.courtConsideringIdentity = f.courtFacts.courtIdentity ∧
  f.proceedingsAdjourned ∧
  (f.considerationOccurred →
    (f.considerationDate = f.adjournedDate ∧
      f.consideredIssuingInterimOrderUnderSection5_2))

private def s5b5CourtFixture : DVASection1CourtFacts :=
  { courtIdentity := 100
    anyCourtContemplatedUnderReferencedMagistratesCourtsAct := False
    familyCourtEstablishedInTermsOfAnActOfParliament := False
    magistratesCourtForDistrictContemplatedUnderReferencedAct := True }

private def s5b5ProviderFixture : DVASection1ElectronicCommunicationsServiceProviderFacts :=
  { providerIdentity := 200
    providerKind := .entity
    authorisationRoute := .licensed
    licensedUnderChapter3ToProvideService := True
    exemptedFromChapter3LicensingToProvideService := False
    serviceFacts :=
      { serviceIdentity := 201
        whollyConsistsOfConveyance := True
        mainlyConsistsOfConveyance := False
        conveyanceByAnyMeans := True
        conveysElectronicCommunication := True
        overElectronicCommunicationNetwork := True
        isBroadcastingServiceUnderReferencedDefinition := False } }

private def s5b5RespondentFixture : DVASection1RespondentFacts :=
  { respondentIdentity := 300
    complainantIdentity := 400
    domesticRelationshipEvidence :=
      { complainantIdentity := 400
        respondentIdentity := 300
        route := .marriedUnderLawCustomOrReligion
        marriedUnderLawCustomOrReligion := True
        cohabitedInNatureOfMarriage := False
        parentOrHadParentalResponsibility := False
        familyRelatedByConsanguinityAffinityOrAdoption := False
        engagedDatingCustomaryOrActualOrPerceivedIntimateRelationship := False
        closeRelationshipAssessment := none
        sharedOrFormerlySharedResidence := False }
    respondentCommittedOrAllegedlyCommittedActOfDomesticViolenceAgainstComplainant := True
    respondentUsedOrAllegedlyUsedThirdPartyActor := False
    thirdPartyActorEvidence := none }

private def s5b5InformationFixtureFor
    (section5_1ApplicationIdentity : Nat) : DVASection5BInformationEvidenceFacts :=
  { informationFurnishedUnderSection5B1b := True
    informationIdentity := 500
    evidenceItemIdentity := 500
    originatingSection4ApplicationIdentity := 600
    section5_1ApplicationIdentity := section5_1ApplicationIdentity
    evidenceAvailableForSection5_1Consideration := False }

private def s5b5FixtureFor
    (considerationOccurred : Prop)
    (considerationDate : Nat)
    (consideredIssuingInterimOrderUnderSection5_2 : Prop)
    (affidavitReceivedByCourt : Prop)
    (affidavitContainsSection5B1bInformation : Prop)
    (receivedAffidavitIdentity : Nat)
    (consideredRespondentIdentity : Nat)
    (section5_1ApplicationIdentity : Nat) :
    DVASection5BInterimOrderConsiderationFacts :=
  { courtFacts := s5b5CourtFixture
    respondentFacts := s5b5RespondentFixture
    providerFacts := s5b5ProviderFixture
    applicationIdentity := 600
    complainantIdentity := 400
    respondentIdentity := 300
    proceedingsApplicationIdentity := 600
    affidavitIdentity := 550
    receivedAffidavitIdentity := receivedAffidavitIdentity
    affidavitProviderIdentity := 200
    affidavitReceivedByCourt := affidavitReceivedByCourt
    affidavitContainsSection5B1bInformation := affidavitContainsSection5B1bInformation
    affidavitInformationIdentity := 500
    informationFacts := s5b5InformationFixtureFor section5_1ApplicationIdentity
    proceedingsAdjourned := True
    adjournedDate := 800
    considerationOccurred := considerationOccurred
    considerationDate := considerationDate
    consideredIssuingInterimOrderUnderSection5_2 := consideredIssuingInterimOrderUnderSection5_2
    consideredRespondentIdentity := consideredRespondentIdentity
    courtReceivingAffidavitIdentity := 100
    courtConsideringIdentity := 100 }

private def s5b5Fixture : DVASection5BInterimOrderConsiderationFacts :=
  s5b5FixtureFor True 800 True True True 550 300 600

private theorem s5b5Fixture_simplification :
    DVASection5BInterimOrderConsiderationCompliant s5b5Fixture := by
  simp [DVASection5BInterimOrderConsiderationCompliant,
    s5b5Fixture,s5b5FixtureFor,s5b5InformationFixtureFor,
    s5b5CourtFixture,s5b5ProviderFixture,s5b5RespondentFixture,
    DVASection1CourtQualifies,DVASection1CourtQualifiesForVersion,
    DVASection1RespondentQualifies,DVASection1RespondentDomesticRelationshipLinked,
    DVASection1DomesticRelationshipEstablished,
    DVASection1ElectronicCommunicationsServiceProviderQualifies,
    DVASection1ElectronicCommunicationsServiceQualifies]

/-- The court may consider the s 5(2) interim-order question on the adjourned date. -/
example : DVASection5BInterimOrderConsiderationCompliant s5b5Fixture :=
  s5b5Fixture_simplification

/-- The permissive power does not compel the court to consider issuance. -/
example : DVASection5BInterimOrderConsiderationCompliant
    (s5b5FixtureFor False 0 False True True 550 300 600) := by
  simp [DVASection5BInterimOrderConsiderationCompliant,
    s5b5FixtureFor,s5b5InformationFixtureFor,
    s5b5CourtFixture,s5b5ProviderFixture,s5b5RespondentFixture,
    DVASection1CourtQualifies,DVASection1CourtQualifiesForVersion,
    DVASection1RespondentQualifies,DVASection1RespondentDomesticRelationshipLinked,
    DVASection1DomesticRelationshipEstablished,
    DVASection1ElectronicCommunicationsServiceProviderQualifies,
    DVASection1ElectronicCommunicationsServiceQualifies]

/-- Consideration outside the adjourned date is rejected. -/
example : ¬ DVASection5BInterimOrderConsiderationCompliant
    (s5b5FixtureFor True 801 True True True 550 300 600) := by
  simp [DVASection5BInterimOrderConsiderationCompliant,
    s5b5FixtureFor,s5b5InformationFixtureFor,
    s5b5CourtFixture,s5b5ProviderFixture,s5b5RespondentFixture,
    DVASection1CourtQualifies,DVASection1CourtQualifiesForVersion,
    DVASection1RespondentQualifies,DVASection1RespondentDomesticRelationshipLinked,
    DVASection1DomesticRelationshipEstablished,
    DVASection1ElectronicCommunicationsServiceProviderQualifies,
    DVASection1ElectronicCommunicationsServiceQualifies]

/-- No affidavit receipt, no s 5B(5)(a) gateway. -/
example : ¬ DVASection5BInterimOrderConsiderationCompliant
    (s5b5FixtureFor True 800 True False True 550 300 600) := by
  simp [DVASection5BInterimOrderConsiderationCompliant,
    s5b5FixtureFor,s5b5InformationFixtureFor,
    s5b5CourtFixture,s5b5ProviderFixture,s5b5RespondentFixture,
    DVASection1CourtQualifies,DVASection1CourtQualifiesForVersion,
    DVASection1RespondentQualifies,DVASection1RespondentDomesticRelationshipLinked,
    DVASection1DomesticRelationshipEstablished,
    DVASection1ElectronicCommunicationsServiceProviderQualifies,
    DVASection1ElectronicCommunicationsServiceQualifies]

/-- An affidavit lacking s 5B(1)(b) information cannot open the gateway. -/
example : ¬ DVASection5BInterimOrderConsiderationCompliant
    (s5b5FixtureFor True 800 True True False 550 300 600) := by
  simp [DVASection5BInterimOrderConsiderationCompliant,
    s5b5FixtureFor,s5b5InformationFixtureFor,
    s5b5CourtFixture,s5b5ProviderFixture,s5b5RespondentFixture,
    DVASection1CourtQualifies,DVASection1CourtQualifiesForVersion,
    DVASection1RespondentQualifies,DVASection1RespondentDomesticRelationshipLinked,
    DVASection1DomesticRelationshipEstablished,
    DVASection1ElectronicCommunicationsServiceProviderQualifies,
    DVASection1ElectronicCommunicationsServiceQualifies]

/-- The affidavit cannot support consideration against a different respondent. -/
example : ¬ DVASection5BInterimOrderConsiderationCompliant
    (s5b5FixtureFor True 800 True True True 550 999 600) := by
  simp [DVASection5BInterimOrderConsiderationCompliant,
    s5b5FixtureFor,s5b5InformationFixtureFor,
    s5b5CourtFixture,s5b5ProviderFixture,s5b5RespondentFixture,
    DVASection1CourtQualifies,DVASection1CourtQualifiesForVersion,
    DVASection1RespondentQualifies,DVASection1RespondentDomesticRelationshipLinked,
    DVASection1DomesticRelationshipEstablished,
    DVASection1ElectronicCommunicationsServiceProviderQualifies,
    DVASection1ElectronicCommunicationsServiceQualifies]

/-- A different s 5(1) application cannot be substituted into the adjourned proceedings. -/
example : ¬ DVASection5BInterimOrderConsiderationCompliant
    (s5b5FixtureFor True 800 True True True 550 300 999) := by
  simp [DVASection5BInterimOrderConsiderationCompliant,
    s5b5FixtureFor,s5b5InformationFixtureFor,
    s5b5CourtFixture,s5b5ProviderFixture,s5b5RespondentFixture,
    DVASection1CourtQualifies,DVASection1CourtQualifiesForVersion,
    DVASection1RespondentQualifies,DVASection1RespondentDomesticRelationshipLinked,
    DVASection1DomesticRelationshipEstablished,
    DVASection1ElectronicCommunicationsServiceProviderQualifies,
    DVASection1ElectronicCommunicationsServiceQualifies]

/-- An affidavit receipt event cannot be substituted with a different affidavit identity. -/
example : ¬ DVASection5BInterimOrderConsiderationCompliant
    (s5b5FixtureFor True 800 True True True 551 300 600) := by
  simp [DVASection5BInterimOrderConsiderationCompliant,
    s5b5FixtureFor,s5b5InformationFixtureFor,
    s5b5CourtFixture,s5b5ProviderFixture,s5b5RespondentFixture,
    DVASection1CourtQualifies,DVASection1CourtQualifiesForVersion,
    DVASection1RespondentQualifies,DVASection1RespondentDomesticRelationshipLinked,
    DVASection1DomesticRelationshipEstablished,
    DVASection1ElectronicCommunicationsServiceProviderQualifies,
    DVASection1ElectronicCommunicationsServiceQualifies]

end DomesticViolenceAct
