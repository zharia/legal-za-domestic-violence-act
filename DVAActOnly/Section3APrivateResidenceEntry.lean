import DVAActOnly.MemberOfSAPS
import DVAActOnly.DomesticViolenceUmbrella
import DVAActOnly.ResidenceDefinition

namespace DomesticViolenceAct

/-!
# DVA section 3A — warrantless private-residence entry to obtain evidence

This module formalises only the DVA's inserted section 3A. It keeps the
Criminal Procedure Act section 26 proviso as an opaque named cross-reference;
no external test or procedure is imported. A defined DVA residence is not
automatically a private residence: private character is a separate evidence
input. The information-holder and residence identities are bound throughout.
-/

structure DVASection3AEntryGatewayFacts where
  memberFacts : DVASection1MemberOfSAPSFact
  reportReceivedByMember : Prop
  allegedOffenceContainsPhysicalViolenceElement : Prop
  domesticViolenceIncident : DVASection1DomesticViolenceFacts
  personWhoMayFurnishInformationIdentity : Nat
  residenceEvidence : DVASection1ResidenceFacts
  privateResidenceOnEvidence : Prop
  personIsAtResidence : Prop
  reasonableSuspicionByMemberThatInformationHolderIsInPrivateResidence : Prop

def DVASection3AEntryGatewayAvailable
    (f : DVASection3AEntryGatewayFacts) : Prop :=
  DVASection1MemberOfSAPSQualifies f.memberFacts ∧
  f.reportReceivedByMember ∧
  f.allegedOffenceContainsPhysicalViolenceElement ∧
  DVASection1DomesticViolenceQualifies f.domesticViolenceIncident ∧
  DVASection1DomesticViolenceEvidenceComplainantIdentity
    f.domesticViolenceIncident.evidence =
      f.domesticViolenceIncident.complainantIdentity ∧
  DVASection1ResidenceQualifies f.residenceEvidence ∧
  f.privateResidenceOnEvidence ∧
  f.personIsAtResidence ∧
  f.reasonableSuspicionByMemberThatInformationHolderIsInPrivateResidence

structure DVASection3AEntryExecutionFacts where
  gatewayFacts : DVASection3AEntryGatewayFacts
  personAtResidenceIdentity : Nat
  entryOccurred : Prop
  entryWithoutWarrant : Prop
  entryPurposeIsInterrogationOfInformationHolder : Prop
  entryPurposeIsObtainingStatementFromInformationHolder : Prop
  audibleDemandForAdmissionMade : Prop
  purposeOfEntryNotified : Prop
  occupierDidNotProvideAdmission : Prop
  resistanceAgainstEntry : Prop
  forceUsed : Prop
  forceReasonablyNecessaryToOvercomeResistance : Prop

def DVASection3AEntryExecutionCompliant
    (f : DVASection3AEntryExecutionFacts) : Prop :=
  f.entryOccurred →
    (DVASection3AEntryGatewayAvailable f.gatewayFacts ∧
      f.personAtResidenceIdentity =
        f.gatewayFacts.personWhoMayFurnishInformationIdentity ∧
      f.gatewayFacts.personIsAtResidence ∧
      f.entryWithoutWarrant ∧
      f.entryPurposeIsInterrogationOfInformationHolder ∧
      f.entryPurposeIsObtainingStatementFromInformationHolder ∧
      f.audibleDemandForAdmissionMade ∧
      f.purposeOfEntryNotified ∧
      (f.forceUsed →
        (f.occupierDidNotProvideAdmission ∧
          f.resistanceAgainstEntry ∧
          f.forceReasonablyNecessaryToOvercomeResistance)))

theorem dva_s3a_entry_requires_member_report_physical_violence_domestic_violence_and_private_residence_suspicion
    (f : DVASection3AEntryGatewayFacts)
    (h : DVASection3AEntryGatewayAvailable f) :
    DVASection1MemberOfSAPSQualifies f.memberFacts ∧
    f.reportReceivedByMember ∧
    f.allegedOffenceContainsPhysicalViolenceElement ∧
    DVASection1DomesticViolenceQualifies f.domesticViolenceIncident ∧
    DVASection1ResidenceQualifies f.residenceEvidence ∧
    f.privateResidenceOnEvidence ∧
    f.reasonableSuspicionByMemberThatInformationHolderIsInPrivateResidence :=
  ⟨h.1,h.2.1,h.2.2.1,h.2.2.2.1,h.2.2.2.2.2.1,
    h.2.2.2.2.2.2.1,h.2.2.2.2.2.2.2.2⟩

theorem dva_s3a_force_requires_non_admission_resistance_and_necessity
    (f : DVASection3AEntryExecutionFacts)
    (h : DVASection3AEntryExecutionCompliant f)
    (hEntry : f.entryOccurred)
    (hForce : f.forceUsed) :
    f.occupierDidNotProvideAdmission ∧
    f.resistanceAgainstEntry ∧
    f.forceReasonablyNecessaryToOvercomeResistance := by
  rcases h hEntry with
    ⟨_,_,_,_,_,_,_,_,hForceAllowed⟩
  exact hForceAllowed hForce

private def s3aMember : DVASection1MemberOfSAPSFact :=
  { personIdentity := 31
    qualifiesAsMemberUnderReferencedDefinition := True }

private def s3aDomesticViolence : DVASection1DomesticViolenceFacts :=
  { complainantIdentity := 41
    form := .physicalAbuse
    evidence := .physicalAbuse {
      complainantIdentity := 41
      mechanism := .physicalViolence
      directedAtComplainant := True
      substanceClass := none
      substanceAdministrationWithoutConsent := False } }

private def s3aGateway : DVASection3AEntryGatewayFacts :=
  { memberFacts := s3aMember
    reportReceivedByMember := True
    allegedOffenceContainsPhysicalViolenceElement := True
    domesticViolenceIncident := s3aDomesticViolence
    personWhoMayFurnishInformationIdentity := 51
    residenceEvidence := {
      residenceIdentity := 61
      kind := .house
      usedAsPlaceOfResidenceByNaturalPerson := True
      otherPersonsAlsoOccupy := True }
    privateResidenceOnEvidence := True
    personIsAtResidence := True
    reasonableSuspicionByMemberThatInformationHolderIsInPrivateResidence := True }

private def s3aEntry : DVASection3AEntryExecutionFacts :=
  { gatewayFacts := s3aGateway
    personAtResidenceIdentity := 51
    entryOccurred := True
    entryWithoutWarrant := True
    entryPurposeIsInterrogationOfInformationHolder := True
    entryPurposeIsObtainingStatementFromInformationHolder := True
    audibleDemandForAdmissionMade := True
    purposeOfEntryNotified := True
    occupierDidNotProvideAdmission := True
    resistanceAgainstEntry := True
    forceUsed := True
    forceReasonablyNecessaryToOvercomeResistance := True }

example : DVASection3AEntryGatewayAvailable s3aGateway := by
  simp [DVASection3AEntryGatewayAvailable,
    DVASection1MemberOfSAPSQualifies,
    DVASection1DomesticViolenceQualifies,
    DVASection1DomesticViolenceEvidenceForm,
    DVASection1DomesticViolenceEvidenceComplainantIdentity,
    DVASection1DomesticViolenceEvidenceQualifies,
    DVASection1PhysicalAbuseQualifies,
    DVASection1ResidenceQualifies,s3aGateway,s3aMember,
    s3aDomesticViolence]

example : DVASection3AEntryExecutionCompliant s3aEntry := by
  simp [DVASection3AEntryExecutionCompliant,
    DVASection3AEntryGatewayAvailable,
    DVASection1MemberOfSAPSQualifies,
    DVASection1DomesticViolenceQualifies,
    DVASection1DomesticViolenceEvidenceForm,
    DVASection1DomesticViolenceEvidenceComplainantIdentity,
    DVASection1DomesticViolenceEvidenceQualifies,
    DVASection1PhysicalAbuseQualifies,
    DVASection1ResidenceQualifies,s3aEntry,s3aGateway,
    s3aMember,s3aDomesticViolence]

example : ¬ DVASection3AEntryGatewayAvailable
    { s3aGateway with privateResidenceOnEvidence := False } := by
  simp [DVASection3AEntryGatewayAvailable,
    DVASection1MemberOfSAPSQualifies,
    DVASection1DomesticViolenceQualifies,
    DVASection1DomesticViolenceEvidenceForm,
    DVASection1DomesticViolenceEvidenceComplainantIdentity,
    DVASection1DomesticViolenceEvidenceQualifies,
    DVASection1PhysicalAbuseQualifies,
    DVASection1ResidenceQualifies,s3aGateway,s3aMember,
    s3aDomesticViolence]

example : ¬ DVASection3AEntryGatewayAvailable
    { s3aGateway with
      allegedOffenceContainsPhysicalViolenceElement := False } := by
  simp [DVASection3AEntryGatewayAvailable,
    DVASection1MemberOfSAPSQualifies,
    DVASection1DomesticViolenceQualifies,
    DVASection1DomesticViolenceEvidenceForm,
    DVASection1DomesticViolenceEvidenceComplainantIdentity,
    DVASection1DomesticViolenceEvidenceQualifies,
    DVASection1PhysicalAbuseQualifies,
    DVASection1ResidenceQualifies,s3aGateway,s3aMember,
    s3aDomesticViolence]

example : ¬ DVASection3AEntryExecutionCompliant
    { s3aEntry with
      personAtResidenceIdentity := 99 } := by
  simp [DVASection3AEntryExecutionCompliant,
    DVASection3AEntryGatewayAvailable,
    DVASection1MemberOfSAPSQualifies,
    DVASection1DomesticViolenceQualifies,
    DVASection1DomesticViolenceEvidenceForm,
    DVASection1DomesticViolenceEvidenceComplainantIdentity,
    DVASection1DomesticViolenceEvidenceQualifies,
    DVASection1PhysicalAbuseQualifies,
    DVASection1ResidenceQualifies,s3aEntry,s3aGateway,
    s3aMember,s3aDomesticViolence]

example : ¬ DVASection3AEntryExecutionCompliant
    { s3aEntry with
      forceReasonablyNecessaryToOvercomeResistance := False } := by
  simp [DVASection3AEntryExecutionCompliant,
    DVASection3AEntryGatewayAvailable,
    DVASection1MemberOfSAPSQualifies,
    DVASection1DomesticViolenceQualifies,
    DVASection1DomesticViolenceEvidenceForm,
    DVASection1DomesticViolenceEvidenceComplainantIdentity,
    DVASection1DomesticViolenceEvidenceQualifies,
    DVASection1PhysicalAbuseQualifies,
    DVASection1ResidenceQualifies,s3aEntry,s3aGateway,
    s3aMember,s3aDomesticViolence]

end DomesticViolenceAct
