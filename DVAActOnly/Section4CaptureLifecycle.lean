import DVAActOnly.Section4Applications
import DVAActOnly.CaptureConsumers

namespace DomesticViolenceAct

/-!
# DVA section 4(7)(a): capture of the application and its attachments

Section 4(7)(a) requires the clerk to ensure that the application, its
supporting affidavits and other prescribed information are captured in the
DVA-defined integrated electronic repository. The identities and completeness
of the externally prescribed information inventory remain opaque evidence;
no prescribed content or directive is imported.

This module joins the s 4(1)(b) application to the section 1 capture
definition, requires one DVA-defined clerk and one repository for the entire
document set, and prevents identity substitution or duplication across the
application and attachments.
-/

structure DVASection4CaptureLifecycleFacts where
  lodgementLink : DVASection4ApplicationLodgementDefinitionLinkFacts
  captureClerkIdentity : Nat
  applicationCapture : DVASection1CaptureConsumerFacts
  supportingAffidavits : List DVASection4SupportingAffidavitFacts
  supportingAffidavitCaptures : List DVASection1CaptureConsumerFacts
  otherPrescribedInformationIdentities : List Nat
  otherPrescribedInformationCaptures : List DVASection1CaptureConsumerFacts
  prescribedInformationInventoryComplete : Prop

def DVASection4CaptureUsesSameClerkAndRepository
    (f : DVASection4CaptureLifecycleFacts)
    (capture : DVASection1CaptureConsumerFacts) : Prop :=
  capture.capturingClerkIdentity = f.captureClerkIdentity ∧
  capture.captureFacts.repositoryFacts.repositoryIdentity =
    f.applicationCapture.captureFacts.repositoryFacts.repositoryIdentity

def DVASection4CaptureLifecycleCompliant
    (f : DVASection4CaptureLifecycleFacts) : Prop :=
  DVASection4ApplicationLodgementDefinitionLinked f.lodgementLink ∧
  f.applicationCapture.consumerKind = .section4Application ∧
  f.applicationCapture.documentIdentity = f.lodgementLink.applicationIdentity ∧
  DVASection1CaptureConsumerLinked f.applicationCapture ∧
  DVASection4CaptureUsesSameClerkAndRepository f f.applicationCapture ∧
  (∀ affidavit ∈ f.supportingAffidavits,
    affidavit.applicationIdentity = f.lodgementLink.applicationIdentity ∧
    DVASection4SupportingAffidavitMayAccompany affidavit ∧
    affidavit.affidavitAccompaniesApplication) ∧
  f.supportingAffidavitCaptures.map (fun c => c.documentIdentity) =
    f.supportingAffidavits.map (fun a => a.affidavitIdentity) ∧
  (∀ capture ∈ f.supportingAffidavitCaptures,
    capture.consumerKind = .section4SupportingAffidavit ∧
    DVASection1CaptureConsumerLinked capture ∧
    DVASection4CaptureUsesSameClerkAndRepository f capture) ∧
  f.otherPrescribedInformationCaptures.map (fun c => c.documentIdentity) =
    f.otherPrescribedInformationIdentities ∧
  (∀ capture ∈ f.otherPrescribedInformationCaptures,
    capture.consumerKind = .section4OtherPrescribedInformation ∧
    DVASection1CaptureConsumerLinked capture ∧
    DVASection4CaptureUsesSameClerkAndRepository f capture) ∧
  f.prescribedInformationInventoryComplete ∧
  (f.lodgementLink.applicationIdentity ::
    (f.supportingAffidavits.map (fun a => a.affidavitIdentity) ++
      f.otherPrescribedInformationIdentities)).Nodup

theorem dva_s4_7_a_captures_application_and_all_supporting_affidavits
    (f : DVASection4CaptureLifecycleFacts)
    (h : DVASection4CaptureLifecycleCompliant f) :
    DVASection1CaptureConsumerLinked f.applicationCapture ∧
    (∀ affidavit ∈ f.supportingAffidavits,
      ∃ capture ∈ f.supportingAffidavitCaptures,
        capture.documentIdentity = affidavit.affidavitIdentity ∧
        DVASection1CaptureConsumerLinked capture) := by
  rcases h with ⟨_,_,_,hApplicationCapture,_,hAffidavits,hAffidavitMap,
    hAffidavitCaptures,_,_,_,_⟩
  constructor
  · exact hApplicationCapture
  · intro affidavit hAffidavit
    have hMember :
        affidavit.affidavitIdentity ∈
          f.supportingAffidavitCaptures.map (fun c => c.documentIdentity) := by
      rw [hAffidavitMap]
      exact List.mem_map.mpr ⟨affidavit,hAffidavit,rfl⟩
    rcases List.mem_map.mp hMember with ⟨capture,hCapture,hIdentity⟩
    exact ⟨capture,hCapture,hIdentity,
      (hAffidavitCaptures capture hCapture).2.1⟩

theorem dva_s4_7_a_requires_same_clerk_and_repository_for_every_capture
    (f : DVASection4CaptureLifecycleFacts)
    (h : DVASection4CaptureLifecycleCompliant f) :
    DVASection4CaptureUsesSameClerkAndRepository f f.applicationCapture ∧
    (∀ capture ∈ f.supportingAffidavitCaptures,
      DVASection4CaptureUsesSameClerkAndRepository f capture) ∧
    (∀ capture ∈ f.otherPrescribedInformationCaptures,
      DVASection4CaptureUsesSameClerkAndRepository f capture) := by
  rcases h with ⟨_,_,_,_,hApplicationSame,_,_,hAffidavitCaptures,
    _,hOtherCaptures,_,_⟩
  exact ⟨hApplicationSame,
    fun capture hCapture => (hAffidavitCaptures capture hCapture).2.2,
    fun capture hCapture => (hOtherCaptures capture hCapture).2.2⟩

theorem dva_s4_7_a_document_identities_are_disjoint
    (f : DVASection4CaptureLifecycleFacts)
    (h : DVASection4CaptureLifecycleCompliant f) :
    (f.lodgementLink.applicationIdentity ::
      (f.supportingAffidavits.map (fun a => a.affidavitIdentity) ++
        f.otherPrescribedInformationIdentities)).Nodup := by
  rcases h with ⟨_,_,_,_,_,_,_,_,_,_,_,hNodup⟩
  exact hNodup


private def s4CaptureRelationship
    (person respondent : Nat) : DVASection1DomesticRelationshipEvidence :=
  { complainantIdentity := person
    respondentIdentity := respondent
    route := .familyConsanguinityAffinityOrAdoption
    marriedUnderLawCustomOrReligion := False
    cohabitedInNatureOfMarriage := False
    parentOrHadParentalResponsibility := False
    familyRelatedByConsanguinityAffinityOrAdoption := True
    engagedDatingCustomaryOrActualOrPerceivedIntimateRelationship := False
    closeRelationshipAssessment := none
    sharedOrFormerlySharedResidence := False }

private def s4CaptureDomesticViolence
    (person : Nat) : DVASection1DomesticViolenceFacts :=
  { complainantIdentity := person
    form := .physicalAbuse
    evidence := .physicalAbuse {
      complainantIdentity := person
      mechanism := .physicalViolence
      directedAtComplainant := True
      substanceClass := none
      substanceAdministrationWithoutConsent := False } }

private def s4CaptureComplainantEvidence : DVASection1ComplainantEvidence :=
  .childInCare {
    childIdentity := 90
    childAgeInYears := 12
    primaryComplainantFacts := {
      personIdentity := 10
      respondentIdentity := 20
      isOrHasBeenSubjectedOrAllegedlySubjectedToAct := True
      domesticRelationshipEvidence := s4CaptureRelationship 10 20
      domesticViolenceFacts := s4CaptureDomesticViolence 10 }
    childInCareOfPrimaryComplainant := True }

private def s4CaptureLodgementLink :
    DVASection4ApplicationLodgementDefinitionLinkFacts :=
  { applicationFacts := {
      applicantIdentity := 90
      complainantEvidence := s4CaptureComplainantEvidence
      applicationMade := True
      applicationMadeExParte := True
      prescribedFormAndMannerRequirementSatisfied := True }
    lodgementFacts := {
      route := .electronically
      clerkIdentity := 50
      clerkFacts := none
      applicationUrgent := True
      outsideOrdinaryCourtHours := True
      notAnOrdinaryCourtDay := False
      submissionConsistentWithAnyCourtDirection := True }
    jurisdictionFacts := {
      jurisdictionDateYYYYMMDD := 20230414
      courtFacts := {
        courtIdentity := 70
        anyCourtContemplatedUnderReferencedMagistratesCourtsAct := False
        familyCourtEstablishedInTermsOfAnActOfParliament := False
        magistratesCourtForDistrictContemplatedUnderReferencedAct := True }
      connectingBasisMatchesCourtArea := fun basis =>
        basis = .complainantTemporaryResidence }
    applicationIdentity := 100
    lodgementApplicationIdentity := 100
    applicationDateYYYYMMDD := 20230414
    destinationCourtIdentity := 70
    clerkCourtIdentity := 70
    electronicAddressCourtIdentity := 70
    directSubmissionCourtIdentity := 70 }

private def s4CaptureConsumerFixture
    (kind : DVASection1CaptureConsumerKind) (identity : Nat)
    (repositoryIdentity : Nat := 10) :
    DVASection1CaptureConsumerFacts :=
  { consumerKind := kind
    documentIdentity := identity
    capturingClerkIdentity := 50
    clerkFacts := {
      personIdentity := 50
      role := .clerk
      appointedUnderReferencedMagistratesCourtsActSection13 := True }
    captureFacts := {
      documentIdentity := identity
      repositoryFacts := {
        repositoryIdentity := repositoryIdentity
        establishedInTermsOfDVASection6A := True
        establishedForDomesticViolenceProtectionOrders := True }
      storedRepositoryIdentity := repositoryIdentity
      documentStoredInRepository := True
      mannerProvidedForInDVASection6A3iDirective := True
      formatProvidedForInDVASection6A3iDirective := True } }

private def s4CaptureLifecycleFixture :
    DVASection4CaptureLifecycleFacts :=
  { lodgementLink := s4CaptureLodgementLink
    captureClerkIdentity := 50
    applicationCapture :=
      s4CaptureConsumerFixture .section4Application 100
    supportingAffidavits := [{
      applicationIdentity := 100
      affidavitIdentity := 201
      affiantIdentity := 301
      affiantHasKnowledgeOfMatter := True
      affidavitAccompaniesApplication := True }]
    supportingAffidavitCaptures :=
      [s4CaptureConsumerFixture .section4SupportingAffidavit 201]
    otherPrescribedInformationIdentities := [401]
    otherPrescribedInformationCaptures :=
      [s4CaptureConsumerFixture .section4OtherPrescribedInformation 401]
    prescribedInformationInventoryComplete := True }

example : DVASection4CaptureLifecycleCompliant
    s4CaptureLifecycleFixture := by
  simp [DVASection4CaptureLifecycleCompliant,
    DVASection4CaptureUsesSameClerkAndRepository,
    DVASection4ApplicationLodgementDefinitionLinked,
    DVASection4DirectApplicationPermitted,
    DVASection4ApplicationLodgementQualifies,
    DVASection4LodgementDestinationMatchesCourt,
    DVASection4SupportingAffidavitMayAccompany,
    DVASection1CaptureConsumerLinked,
    DVASection1ClerkOfCourtQualifies,
    DVASection1CaptureQualifies,
    DVASection1IntegratedElectronicRepositoryQualifies,
    DVASection12CourtHasJurisdiction,DVASection12BasisAllowed,
    DVASection1CourtQualifies,DVASection1CourtQualifiesForVersion,
    DVASection1ComplainantQualifies,
    DVASection1DirectComplainantQualifies,
    DVASection1DomesticRelationshipEstablished,
    DVASection1DomesticViolenceQualifies,
    DVASection1DomesticViolenceEvidenceForm,
    DVASection1DomesticViolenceEvidenceComplainantIdentity,
    DVASection1DomesticViolenceEvidenceQualifies,
    DVASection1PhysicalAbuseQualifies,
    DVASection1Child,DVASection1ComplainantPersonIdentity,
    s4CaptureLifecycleFixture,s4CaptureConsumerFixture,
    s4CaptureLodgementLink,s4CaptureComplainantEvidence,
    s4CaptureRelationship,s4CaptureDomesticViolence]

example : ¬ DVASection4CaptureLifecycleCompliant
    { s4CaptureLifecycleFixture with
      otherPrescribedInformationIdentities := [100]
      otherPrescribedInformationCaptures :=
        [s4CaptureConsumerFixture .section4OtherPrescribedInformation 100] } := by
  simp [DVASection4CaptureLifecycleCompliant,
    DVASection4CaptureUsesSameClerkAndRepository,
    DVASection4ApplicationLodgementDefinitionLinked,
    DVASection4DirectApplicationPermitted,
    DVASection4ApplicationLodgementQualifies,
    DVASection4LodgementDestinationMatchesCourt,
    DVASection4SupportingAffidavitMayAccompany,
    DVASection1CaptureConsumerLinked,
    DVASection1ClerkOfCourtQualifies,
    DVASection1CaptureQualifies,
    DVASection1IntegratedElectronicRepositoryQualifies,
    DVASection12CourtHasJurisdiction,DVASection12BasisAllowed,
    DVASection1CourtQualifies,DVASection1CourtQualifiesForVersion,
    DVASection1ComplainantQualifies,
    DVASection1DirectComplainantQualifies,
    DVASection1DomesticRelationshipEstablished,
    DVASection1DomesticViolenceQualifies,
    DVASection1DomesticViolenceEvidenceForm,
    DVASection1DomesticViolenceEvidenceComplainantIdentity,
    DVASection1DomesticViolenceEvidenceQualifies,
    DVASection1PhysicalAbuseQualifies,
    DVASection1Child,DVASection1ComplainantPersonIdentity,
    s4CaptureLifecycleFixture,s4CaptureConsumerFixture,
    s4CaptureLodgementLink,s4CaptureComplainantEvidence,
    s4CaptureRelationship,s4CaptureDomesticViolence]

example : ¬ DVASection4CaptureLifecycleCompliant
    { s4CaptureLifecycleFixture with
      supportingAffidavitCaptures :=
        [s4CaptureConsumerFixture .section4SupportingAffidavit 201 11] } := by
  simp [DVASection4CaptureLifecycleCompliant,
    DVASection4CaptureUsesSameClerkAndRepository,
    DVASection4ApplicationLodgementDefinitionLinked,
    DVASection4DirectApplicationPermitted,
    DVASection4ApplicationLodgementQualifies,
    DVASection4LodgementDestinationMatchesCourt,
    DVASection4SupportingAffidavitMayAccompany,
    DVASection1CaptureConsumerLinked,
    DVASection1ClerkOfCourtQualifies,
    DVASection1CaptureQualifies,
    DVASection1IntegratedElectronicRepositoryQualifies,
    DVASection12CourtHasJurisdiction,DVASection12BasisAllowed,
    DVASection1CourtQualifies,DVASection1CourtQualifiesForVersion,
    DVASection1ComplainantQualifies,
    DVASection1DirectComplainantQualifies,
    DVASection1DomesticRelationshipEstablished,
    DVASection1DomesticViolenceQualifies,
    DVASection1DomesticViolenceEvidenceForm,
    DVASection1DomesticViolenceEvidenceComplainantIdentity,
    DVASection1DomesticViolenceEvidenceQualifies,
    DVASection1PhysicalAbuseQualifies,
    DVASection1Child,DVASection1ComplainantPersonIdentity,
    s4CaptureLifecycleFixture,s4CaptureConsumerFixture,
    s4CaptureLodgementLink,s4CaptureComplainantEvidence,
    s4CaptureRelationship,s4CaptureDomesticViolence]

end DomesticViolenceAct
