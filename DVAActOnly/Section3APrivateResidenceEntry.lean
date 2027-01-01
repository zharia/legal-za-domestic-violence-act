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
  /-- Identity of the domestic-violence incident reported to this member. -/
  incidentIdentity : Nat
  reportIncidentIdentity : Nat
  allegedOffenceIncidentIdentity : Nat
  allegedOffenceContainsPhysicalViolenceElement : Prop
  /-- The typed s 1 domestic-violence evidence must describe this same reported incident. -/
  domesticViolenceIncidentIdentity : Nat
  domesticViolenceIncident : DVASection1DomesticViolenceFacts
  personWhoMayFurnishInformationIdentity : Nat
  /-- The person identity to which the officer's suspicion relates. -/
  suspicionInformationHolderIdentity : Nat
  residenceEvidence : DVASection1ResidenceFacts
  /-- The residence identity to which the officer's suspicion relates. -/
  suspicionResidenceIdentity : Nat
  privateResidenceOnEvidence : Prop
  /-- Observational only: actual presence is not a statutory precondition. -/
  personActuallyPresentAtResidence : Prop := False
  /-- Identity of the member whose reasonable suspicion supports entry. -/
  suspicionOfficerIdentity : Nat
  reasonableSuspicionByMemberThatInformationHolderIsInPrivateResidence : Prop

def DVASection3AEntryGatewayAvailable
    (f : DVASection3AEntryGatewayFacts) : Prop :=
  DVASection1MemberOfSAPSQualifies f.memberFacts ∧
  f.reportReceivedByMember ∧
  f.reportIncidentIdentity = f.incidentIdentity ∧
  f.allegedOffenceIncidentIdentity = f.incidentIdentity ∧
  f.domesticViolenceIncidentIdentity = f.incidentIdentity ∧
  f.allegedOffenceContainsPhysicalViolenceElement ∧
  f.suspicionOfficerIdentity = f.memberFacts.personIdentity ∧
  f.suspicionInformationHolderIdentity = f.personWhoMayFurnishInformationIdentity ∧
  f.suspicionResidenceIdentity = f.residenceEvidence.residenceIdentity ∧
  DVASection1DomesticViolenceQualifies f.domesticViolenceIncident ∧
  DVASection1DomesticViolenceEvidenceComplainantIdentity
    f.domesticViolenceIncident.evidence =
      f.domesticViolenceIncident.complainantIdentity ∧
  DVASection1ResidenceQualifies f.residenceEvidence ∧
  f.privateResidenceOnEvidence ∧
  f.reasonableSuspicionByMemberThatInformationHolderIsInPrivateResidence

structure DVASection3AEntryExecutionFacts where
  gatewayFacts : DVASection3AEntryGatewayFacts
  /-- Identity of the information-holder whom the member intends to interrogate. -/
  informationHolderIdentity : Nat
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
      f.informationHolderIdentity =
        f.gatewayFacts.personWhoMayFurnishInformationIdentity ∧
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
    f.reasonableSuspicionByMemberThatInformationHolderIsInPrivateResidence := by
  rcases h with
    ⟨hMember,hReport,_,_,_,hPhysical,_,_,_,hDomesticViolence,_,hResidence,
      hPrivate,hSuspicion⟩
  exact ⟨hMember,hReport,hPhysical,hDomesticViolence,hResidence,hPrivate,
    hSuspicion⟩

theorem dva_s3a_binds_typed_DVA_domestic_violence_evidence_to_reported_incident
    (f : DVASection3AEntryGatewayFacts)
    (h : DVASection3AEntryGatewayAvailable f) :
    f.domesticViolenceIncidentIdentity = f.incidentIdentity := by
  rcases h with ⟨_,_,_,_,hIncident,_,_,_,_,_,_,_,_,_⟩
  exact hIncident

theorem dva_s3a_binds_report_offence_and_suspicion_to_same_incident_and_member
    (f : DVASection3AEntryGatewayFacts)
    (h : DVASection3AEntryGatewayAvailable f) :
    f.reportIncidentIdentity = f.incidentIdentity ∧
    f.allegedOffenceIncidentIdentity = f.incidentIdentity ∧
    f.suspicionOfficerIdentity = f.memberFacts.personIdentity := by
  rcases h with ⟨_,_,hReport,hOffence,_,_,hOfficer,_,_,_,_,_,_,_⟩
  exact ⟨hReport,hOffence,hOfficer⟩

theorem dva_s3a_binds_suspicion_to_information_holder_residence_and_member
    (f : DVASection3AEntryGatewayFacts)
    (h : DVASection3AEntryGatewayAvailable f) :
    f.suspicionInformationHolderIdentity =
      f.personWhoMayFurnishInformationIdentity ∧
    f.suspicionResidenceIdentity = f.residenceEvidence.residenceIdentity ∧
    f.suspicionOfficerIdentity = f.memberFacts.personIdentity := by
  rcases h with ⟨_,_,_,_,_,_,hOfficer,hInformationHolder,hResidence,_,_,_,_,_⟩
  exact ⟨hInformationHolder,hResidence,hOfficer⟩

theorem dva_s3a_force_requires_non_admission_resistance_and_necessity
    (f : DVASection3AEntryExecutionFacts)
    (h : DVASection3AEntryExecutionCompliant f)
    (hEntry : f.entryOccurred)
    (hForce : f.forceUsed) :
    f.occupierDidNotProvideAdmission ∧
    f.resistanceAgainstEntry ∧
    f.forceReasonablyNecessaryToOvercomeResistance := by
  exact (h hEntry).2.2.2.2.2.2.2 hForce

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
    incidentIdentity := 70
    reportIncidentIdentity := 70
    allegedOffenceIncidentIdentity := 70
    allegedOffenceContainsPhysicalViolenceElement := True
    domesticViolenceIncidentIdentity := 70
    domesticViolenceIncident := s3aDomesticViolence
    personWhoMayFurnishInformationIdentity := 51
    suspicionInformationHolderIdentity := 51
    residenceEvidence := {
      residenceIdentity := 61
      kind := .house
      usedAsPlaceOfResidenceByNaturalPerson := True
      otherPersonsAlsoOccupy := True }
    suspicionResidenceIdentity := 61
    privateResidenceOnEvidence := True
    personActuallyPresentAtResidence := False
    suspicionOfficerIdentity := 31
    reasonableSuspicionByMemberThatInformationHolderIsInPrivateResidence := True }

private def s3aEntry : DVASection3AEntryExecutionFacts :=
  { gatewayFacts := s3aGateway
    informationHolderIdentity := 51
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

example : DVASection3AEntryGatewayAvailable
    { s3aGateway with personActuallyPresentAtResidence := False } := by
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
    { s3aGateway with domesticViolenceIncidentIdentity := 71 } := by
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
    { s3aGateway with reportIncidentIdentity := 71 } := by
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
    { s3aGateway with suspicionOfficerIdentity := 99 } := by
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
    { s3aGateway with suspicionInformationHolderIdentity := 99 } := by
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
    { s3aGateway with suspicionResidenceIdentity := 99 } := by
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
      informationHolderIdentity := 99 } := by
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
