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


/-!
# DVA section 4(7)(a)–(b) — representative application capture and submission

The representative s 4(3) route is carried through repository capture and
the clerk's immediate submission duty. The application, supporting
affidavits and prescribed-information captures must retain one application,
clerk and repository identity.
-/

structure DVASection4RepresentativeCaptureLifecycleFacts where
  lodgementLink : DVASection4RepresentativeApplicationLodgementLinkFacts
  captureClerkIdentity : Nat
  applicationCapture : DVASection1CaptureConsumerFacts
  supportingAffidavits : List DVASection4SupportingAffidavitFacts
  supportingAffidavitCaptures : List DVASection1CaptureConsumerFacts
  otherPrescribedInformationIdentities : List Nat
  otherPrescribedInformationCaptures : List DVASection1CaptureConsumerFacts
  prescribedInformationInventoryComplete : Prop

def DVASection4RepresentativeCaptureUsesSameClerkAndRepository
    (f : DVASection4RepresentativeCaptureLifecycleFacts)
    (capture : DVASection1CaptureConsumerFacts) : Prop :=
  capture.capturingClerkIdentity = f.captureClerkIdentity ∧
  capture.captureFacts.repositoryFacts.repositoryIdentity =
    f.applicationCapture.captureFacts.repositoryFacts.repositoryIdentity

def DVASection4RepresentativeCaptureLifecycleCompliant
    (f : DVASection4RepresentativeCaptureLifecycleFacts) : Prop :=
  DVASection4RepresentativeApplicationLodgementLinked f.lodgementLink ∧
  f.applicationCapture.consumerKind = .section4Application ∧
  f.applicationCapture.documentIdentity = f.lodgementLink.applicationIdentity ∧
  DVASection1CaptureConsumerLinked f.applicationCapture ∧
  DVASection4RepresentativeCaptureUsesSameClerkAndRepository f f.applicationCapture ∧
  (∀ affidavit ∈ f.supportingAffidavits,
    affidavit.applicationIdentity = f.lodgementLink.applicationIdentity ∧
    DVASection4SupportingAffidavitMayAccompany affidavit ∧
    affidavit.affidavitAccompaniesApplication) ∧
  f.supportingAffidavitCaptures.map (fun c => c.documentIdentity) =
    f.supportingAffidavits.map (fun a => a.affidavitIdentity) ∧
  (∀ capture ∈ f.supportingAffidavitCaptures,
    capture.consumerKind = .section4SupportingAffidavit ∧
    DVASection1CaptureConsumerLinked capture ∧
    DVASection4RepresentativeCaptureUsesSameClerkAndRepository f capture) ∧
  f.otherPrescribedInformationCaptures.map (fun c => c.documentIdentity) =
    f.otherPrescribedInformationIdentities ∧
  (∀ capture ∈ f.otherPrescribedInformationCaptures,
    capture.consumerKind = .section4OtherPrescribedInformation ∧
    DVASection1CaptureConsumerLinked capture ∧
    DVASection4RepresentativeCaptureUsesSameClerkAndRepository f capture) ∧
  f.prescribedInformationInventoryComplete ∧
  (f.lodgementLink.applicationIdentity ::
    (f.supportingAffidavits.map (fun a => a.affidavitIdentity) ++
      f.otherPrescribedInformationIdentities)).Nodup

theorem dva_s4_7_a_representative_capture_binds_same_application
    (f : DVASection4RepresentativeCaptureLifecycleFacts)
    (h : DVASection4RepresentativeCaptureLifecycleCompliant f) :
    f.applicationCapture.documentIdentity = f.lodgementLink.applicationIdentity ∧
    DVASection1CaptureConsumerLinked f.applicationCapture :=
  ⟨h.2.2.1,h.2.2.2.1⟩

structure DVASection4RepresentativeClerkSubmissionApplicationLinkFacts where
  submissionFacts : DVASection4ClerkSubmissionFacts
  captureLifecycle : DVASection4RepresentativeCaptureLifecycleFacts
  submissionApplicationIdentity : Nat
  submissionCourtIdentity : Nat

def DVASection4RepresentativeClerkSubmissionApplicationLinked
    (f : DVASection4RepresentativeClerkSubmissionApplicationLinkFacts) : Prop :=
  DVASection4ClerkSubmissionDutySatisfied f.submissionFacts ∧
  f.submissionFacts.applicationReferredUnderSection4_1_b_i ∧
  f.submissionFacts.clerkIdentity = f.captureLifecycle.captureClerkIdentity ∧
  f.submissionApplicationIdentity =
    f.captureLifecycle.lodgementLink.applicationIdentity ∧
  f.submissionCourtIdentity =
    f.captureLifecycle.lodgementLink.destinationCourtIdentity ∧
  f.submissionFacts.supportingAffidavitIdentities =
    f.captureLifecycle.supportingAffidavits.map (fun a => a.affidavitIdentity) ∧
  DVASection4RepresentativeCaptureLifecycleCompliant f.captureLifecycle

theorem dva_s4_7_b_representative_submission_binds_same_application_court_and_clerk
    (f : DVASection4RepresentativeClerkSubmissionApplicationLinkFacts)
    (h : DVASection4RepresentativeClerkSubmissionApplicationLinked f) :
    f.submissionFacts.clerkIdentity = f.captureLifecycle.captureClerkIdentity ∧
    f.submissionApplicationIdentity =
      f.captureLifecycle.lodgementLink.applicationIdentity ∧
    f.submissionCourtIdentity =
      f.captureLifecycle.lodgementLink.destinationCourtIdentity := by
  rcases h with ⟨_,_,hClerk,hApplication,hCourt,_,_⟩
  exact ⟨hClerk,hApplication,hCourt⟩

theorem dva_s4_7_b_representative_submission_forwards_captured_affidavit_inventory
    (f : DVASection4RepresentativeClerkSubmissionApplicationLinkFacts)
    (h : DVASection4RepresentativeClerkSubmissionApplicationLinked f) :
    f.submissionFacts.supportingAffidavitIdentities =
      f.captureLifecycle.supportingAffidavits.map
        (fun a => a.affidavitIdentity) :=
  h.2.2.2.2.2.1


/-!
# DVA section 4(7)(a)–(b) — direct application capture/submission continuity

The personal complainant route is also joined across the complete capture
and clerk-submission lifecycle. This composite binds the selected s 12
party connection, same application and court, same clerk, and the exact
supporting-affidavit inventory captured and forwarded.
-/

structure DVASection4DirectClerkSubmissionCaptureLinkFacts where
  submissionLink : DVASection4ClerkSubmissionApplicationLinkFacts
  captureLifecycle : DVASection4CaptureLifecycleFacts
  jurisdictionIdentityLink : DVASection4DirectApplicationJurisdictionIdentityLinkFacts

def DVASection4DirectClerkSubmissionCaptureLinked
    (f : DVASection4DirectClerkSubmissionCaptureLinkFacts) : Prop :=
  DVASection4ClerkSubmissionApplicationLinked f.submissionLink ∧
  DVASection4CaptureLifecycleCompliant f.captureLifecycle ∧
  DVASection4DirectApplicationJurisdictionIdentityLinked
    f.jurisdictionIdentityLink ∧
  f.submissionLink.lodgementLink = f.captureLifecycle.lodgementLink ∧
  f.jurisdictionIdentityLink.lodgementLink =
    f.captureLifecycle.lodgementLink ∧
  f.submissionLink.submissionFacts.clerkIdentity =
    f.captureLifecycle.captureClerkIdentity ∧
  f.submissionLink.submissionFacts.supportingAffidavitIdentities =
    f.captureLifecycle.supportingAffidavits.map (fun a => a.affidavitIdentity)

theorem dva_s4_7_b_direct_submission_forwards_captured_affidavit_inventory
    (f : DVASection4DirectClerkSubmissionCaptureLinkFacts)
    (h : DVASection4DirectClerkSubmissionCaptureLinked f) :
    f.submissionLink.submissionFacts.supportingAffidavitIdentities =
      f.captureLifecycle.supportingAffidavits.map
        (fun a => a.affidavitIdentity) := by
  rcases h with ⟨_,_,_,_,_,_,hInventory⟩
  exact hInventory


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
      applicationIdentity := 100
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
      courtFacts := {
        courtIdentity := 70
        magistratesCourtForDistrictContemplatedUnderReferencedAct := True }
      connectingBasisMatchesCourtArea := fun basis =>
        basis = .complainantTemporaryResidence }
    applicationIdentity := 100
    lodgementApplicationIdentity := 100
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

private def s4CaptureRepresentativeLodgementLink :
    DVASection4RepresentativeApplicationLodgementLinkFacts :=
  { representativeApplicationLink := {
      applicationFacts := {
        complainantIdentity := 90
        applicantIdentity := 60
        applicantRoute := .otherPersonWithMaterialInterest
        functionaryEvidence := none
        otherPersonHasMaterialInterestInComplainantWellbeing := True
        writtenConsentOfComplainant := True
        childComplainantEvidence := none
        courtConsidersApplicationInChildBestInterests := False
        courtConsidersComplainantUnableToProvideRequiredConsent := False }
      complainantEvidence := s4CaptureComplainantEvidence }
    lodgementFacts := {
      route := .electronically
      clerkIdentity := 50
      clerkFacts := none
      applicationUrgent := False
      outsideOrdinaryCourtHours := False
      notAnOrdinaryCourtDay := False
      submissionConsistentWithAnyCourtDirection := True }
    jurisdictionFacts := {
      courtFacts := {
        courtIdentity := 70
        magistratesCourtForDistrictContemplatedUnderReferencedAct := True }
      connectingBasisMatchesCourtArea := fun basis =>
        basis = .complainantTemporaryResidence }
    applicationIdentity := 100
    lodgementApplicationIdentity := 100
    destinationCourtIdentity := 70
    jurisdictionConnectingBasis := .complainantTemporaryResidence
    jurisdictionConnectingPersonIdentity := 90
    clerkCourtIdentity := 70
    electronicAddressCourtIdentity := 70
    directSubmissionCourtIdentity := 70 }

private def s4RepresentativeCaptureLifecycleFixture :
    DVASection4RepresentativeCaptureLifecycleFacts :=
  { lodgementLink := s4CaptureRepresentativeLodgementLink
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

private def s4RepresentativeSubmissionFixture :
    DVASection4RepresentativeClerkSubmissionApplicationLinkFacts :=
  { submissionFacts := {
      clerkIdentity := 50
      clerkFacts := (s4CaptureConsumerFixture .section4Application 100).clerkFacts
      applicationReferredUnderSection4_1_b_i := True
      applicationSubmittedToCourt := True
      applicationSubmittedImmediately := True
      supportingAffidavitIdentities := [201]
      submittedSupportingAffidavitIdentities := [201] }
    captureLifecycle := s4RepresentativeCaptureLifecycleFixture
    submissionApplicationIdentity := 100
    submissionCourtIdentity := 70 }

example : DVASection4RepresentativeCaptureLifecycleCompliant
    s4RepresentativeCaptureLifecycleFixture := by
  simp [DVASection4RepresentativeCaptureLifecycleCompliant,
    DVASection4RepresentativeCaptureUsesSameClerkAndRepository,
    DVASection4RepresentativeApplicationLodgementLinked,
    DVASection4RepresentativeLodgementDestinationMatchesCourt,
    DVASection4JurisdictionBasisPersonMatches,
    DVASection1ComplainantPrimaryRespondentIdentity,
    DVASection4OnBehalfComplainantDefinitionLinked,
    DVASection4OnBehalfApplicationQualifies,
    DVASection4OnBehalfApplicantQualifies,
    DVASection4OnBehalfConsentRequirementSatisfied,
    DVASection4ApplicationLodgementQualifies,
    DVASection4SupportingAffidavitMayAccompany,
    DVASection1CaptureConsumerLinked,
    DVASection1ClerkOfCourtQualifies,
    DVASection1CaptureQualifies,
    DVASection1IntegratedElectronicRepositoryQualifies,
    DVASection12CourtHasJurisdiction,DVASection12BasisAllowed,dvaSection12JurisdictionBases,
    DVASection1CourtQualifies,
    DVASection1ComplainantQualifies,
    DVASection1DirectComplainantQualifies,
    DVASection1DomesticRelationshipEstablished,
    DVASection1DomesticViolenceQualifies,
    DVASection1DomesticViolenceEvidenceForm,
    DVASection1DomesticViolenceEvidenceComplainantIdentity,
    DVASection1DomesticViolenceEvidenceQualifies,
    DVASection1PhysicalAbuseQualifies,
    DVASection1Child,DVASection1ComplainantPersonIdentity,
    s4RepresentativeCaptureLifecycleFixture,
    s4CaptureRepresentativeLodgementLink,s4CaptureConsumerFixture,
    s4CaptureComplainantEvidence,s4CaptureRelationship,
    s4CaptureDomesticViolence]

example : DVASection4RepresentativeClerkSubmissionApplicationLinked
    s4RepresentativeSubmissionFixture := by
  simp [DVASection4RepresentativeClerkSubmissionApplicationLinked,
    DVASection4ClerkSubmissionDutySatisfied,
    DVASection4RepresentativeCaptureLifecycleCompliant,
    DVASection4RepresentativeCaptureUsesSameClerkAndRepository,
    DVASection4RepresentativeApplicationLodgementLinked,
    DVASection4RepresentativeLodgementDestinationMatchesCourt,
    DVASection4JurisdictionBasisPersonMatches,
    DVASection1ComplainantPrimaryRespondentIdentity,
    DVASection4OnBehalfComplainantDefinitionLinked,
    DVASection4OnBehalfApplicationQualifies,
    DVASection4OnBehalfApplicantQualifies,
    DVASection4OnBehalfConsentRequirementSatisfied,
    DVASection4ApplicationLodgementQualifies,
    DVASection4SupportingAffidavitMayAccompany,
    DVASection1CaptureConsumerLinked,
    DVASection1ClerkOfCourtQualifies,
    DVASection1CaptureQualifies,
    DVASection1IntegratedElectronicRepositoryQualifies,
    DVASection12CourtHasJurisdiction,DVASection12BasisAllowed,dvaSection12JurisdictionBases,
    DVASection1CourtQualifies,
    DVASection1ComplainantQualifies,
    DVASection1DirectComplainantQualifies,
    DVASection1DomesticRelationshipEstablished,
    DVASection1DomesticViolenceQualifies,
    DVASection1DomesticViolenceEvidenceForm,
    DVASection1DomesticViolenceEvidenceComplainantIdentity,
    DVASection1DomesticViolenceEvidenceQualifies,
    DVASection1PhysicalAbuseQualifies,
    DVASection1Child,DVASection1ComplainantPersonIdentity,
    s4RepresentativeSubmissionFixture,s4RepresentativeCaptureLifecycleFixture,
    s4CaptureRepresentativeLodgementLink,s4CaptureConsumerFixture,
    s4CaptureComplainantEvidence,s4CaptureRelationship,
    s4CaptureDomesticViolence]

example : ¬ DVASection4RepresentativeClerkSubmissionApplicationLinked
    { s4RepresentativeSubmissionFixture with
      submissionApplicationIdentity := 999 } := by
  simp [DVASection4RepresentativeClerkSubmissionApplicationLinked,
    DVASection4ClerkSubmissionDutySatisfied,
    DVASection4RepresentativeCaptureLifecycleCompliant,
    DVASection4RepresentativeCaptureUsesSameClerkAndRepository,
    DVASection4RepresentativeApplicationLodgementLinked,
    DVASection4RepresentativeLodgementDestinationMatchesCourt,
    DVASection4JurisdictionBasisPersonMatches,
    DVASection1ComplainantPrimaryRespondentIdentity,
    DVASection4OnBehalfComplainantDefinitionLinked,
    DVASection4OnBehalfApplicationQualifies,
    DVASection4OnBehalfApplicantQualifies,
    DVASection4OnBehalfConsentRequirementSatisfied,
    DVASection4ApplicationLodgementQualifies,
    DVASection4SupportingAffidavitMayAccompany,
    DVASection1CaptureConsumerLinked,
    DVASection1ClerkOfCourtQualifies,
    DVASection1CaptureQualifies,
    DVASection1IntegratedElectronicRepositoryQualifies,
    DVASection12CourtHasJurisdiction,DVASection12BasisAllowed,dvaSection12JurisdictionBases,
    DVASection1CourtQualifies,
    DVASection1ComplainantQualifies,
    DVASection1DirectComplainantQualifies,
    DVASection1DomesticRelationshipEstablished,
    DVASection1DomesticViolenceQualifies,
    DVASection1DomesticViolenceEvidenceForm,
    DVASection1DomesticViolenceEvidenceComplainantIdentity,
    DVASection1DomesticViolenceEvidenceQualifies,
    DVASection1PhysicalAbuseQualifies,
    DVASection1Child,DVASection1ComplainantPersonIdentity,
    s4RepresentativeSubmissionFixture,s4RepresentativeCaptureLifecycleFixture,
    s4CaptureRepresentativeLodgementLink,s4CaptureConsumerFixture,
    s4CaptureComplainantEvidence,s4CaptureRelationship,
    s4CaptureDomesticViolence]


private def s4DirectSubmissionCaptureFixture :
    DVASection4DirectClerkSubmissionCaptureLinkFacts :=
  { submissionLink := {
      lodgementLink := s4CaptureLodgementLink
      submissionFacts := {
        clerkIdentity := 50
        clerkFacts := (s4CaptureConsumerFixture .section4Application 100).clerkFacts
        applicationReferredUnderSection4_1_b_i := True
        applicationSubmittedToCourt := True
        applicationSubmittedImmediately := True
        supportingAffidavitIdentities := [201]
        submittedSupportingAffidavitIdentities := [201] }
      submissionApplicationIdentity := 100
      submissionCourtIdentity := 70 }
    captureLifecycle := s4CaptureLifecycleFixture
    jurisdictionIdentityLink := {
      lodgementLink := s4CaptureLodgementLink
      jurisdictionConnectingBasis := .complainantTemporaryResidence
      jurisdictionConnectingPersonIdentity := 90 } }

example : DVASection4DirectClerkSubmissionCaptureLinked
    s4DirectSubmissionCaptureFixture := by
  simp [DVASection4DirectClerkSubmissionCaptureLinked,
    DVASection4ClerkSubmissionApplicationLinked,
    DVASection4ClerkSubmissionDutySatisfied,
    DVASection4CaptureLifecycleCompliant,
    DVASection4CaptureUsesSameClerkAndRepository,
    DVASection4DirectApplicationJurisdictionIdentityLinked,
    DVASection4JurisdictionBasisPersonMatches,
    DVASection4ApplicationLodgementDefinitionLinked,
    DVASection4DirectApplicationPermitted,
    DVASection4ApplicationLodgementQualifies,
    DVASection4LodgementDestinationMatchesCourt,
    DVASection4SupportingAffidavitMayAccompany,
    DVASection1CaptureConsumerLinked,
    DVASection1ClerkOfCourtQualifies,
    DVASection1CaptureQualifies,
    DVASection1IntegratedElectronicRepositoryQualifies,
    DVASection12CourtHasJurisdiction,DVASection12BasisAllowed,dvaSection12JurisdictionBases,
    DVASection1CourtQualifies,
    DVASection1ComplainantQualifies,
    DVASection1DirectComplainantQualifies,
    DVASection1DomesticRelationshipEstablished,
    DVASection1DomesticViolenceQualifies,
    DVASection1DomesticViolenceEvidenceForm,
    DVASection1DomesticViolenceEvidenceComplainantIdentity,
    DVASection1DomesticViolenceEvidenceQualifies,
    DVASection1PhysicalAbuseQualifies,
    DVASection1Child,DVASection1ComplainantPersonIdentity,
    DVASection1ComplainantPrimaryRespondentIdentity,
    s4DirectSubmissionCaptureFixture,s4CaptureLifecycleFixture,
    s4CaptureLodgementLink,s4CaptureConsumerFixture,
    s4CaptureComplainantEvidence,s4CaptureRelationship,
    s4CaptureDomesticViolence]

example : ¬ DVASection4DirectClerkSubmissionCaptureLinked
    { s4DirectSubmissionCaptureFixture with
      submissionLink := {
        s4DirectSubmissionCaptureFixture.submissionLink with
        submissionFacts := {
          s4DirectSubmissionCaptureFixture.submissionLink.submissionFacts with
          supportingAffidavitIdentities := [] } } } := by
  simp [DVASection4DirectClerkSubmissionCaptureLinked,
    DVASection4ClerkSubmissionApplicationLinked,
    DVASection4ClerkSubmissionDutySatisfied,
    DVASection4CaptureLifecycleCompliant,
    DVASection4CaptureUsesSameClerkAndRepository,
    DVASection4DirectApplicationJurisdictionIdentityLinked,
    DVASection4JurisdictionBasisPersonMatches,
    DVASection4ApplicationLodgementDefinitionLinked,
    DVASection4DirectApplicationPermitted,
    DVASection4ApplicationLodgementQualifies,
    DVASection4LodgementDestinationMatchesCourt,
    DVASection4SupportingAffidavitMayAccompany,
    DVASection1CaptureConsumerLinked,
    DVASection1ClerkOfCourtQualifies,
    DVASection1CaptureQualifies,
    DVASection1IntegratedElectronicRepositoryQualifies,
    DVASection12CourtHasJurisdiction,DVASection12BasisAllowed,dvaSection12JurisdictionBases,
    DVASection1CourtQualifies,
    DVASection1ComplainantQualifies,
    DVASection1DirectComplainantQualifies,
    DVASection1DomesticRelationshipEstablished,
    DVASection1DomesticViolenceQualifies,
    DVASection1DomesticViolenceEvidenceForm,
    DVASection1DomesticViolenceEvidenceComplainantIdentity,
    DVASection1DomesticViolenceEvidenceQualifies,
    DVASection1PhysicalAbuseQualifies,
    DVASection1Child,DVASection1ComplainantPersonIdentity,
    DVASection1ComplainantPrimaryRespondentIdentity,
    s4DirectSubmissionCaptureFixture,s4CaptureLifecycleFixture,
    s4CaptureLodgementLink,s4CaptureConsumerFixture,
    s4CaptureComplainantEvidence,s4CaptureRelationship,
    s4CaptureDomesticViolence]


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
    DVASection12CourtHasJurisdiction,DVASection12BasisAllowed,dvaSection12JurisdictionBases,
    DVASection1CourtQualifies,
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
    DVASection12CourtHasJurisdiction,DVASection12BasisAllowed,dvaSection12JurisdictionBases,
    DVASection1CourtQualifies,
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
    DVASection12CourtHasJurisdiction,DVASection12BasisAllowed,dvaSection12JurisdictionBases,
    DVASection1CourtQualifies,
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


example : ¬ DVASection4RepresentativeClerkSubmissionApplicationLinked
    { s4RepresentativeSubmissionFixture with
      submissionFacts := {
        s4RepresentativeSubmissionFixture.submissionFacts with
        supportingAffidavitIdentities := [] } } := by
  simp [DVASection4RepresentativeClerkSubmissionApplicationLinked,
    DVASection4ClerkSubmissionDutySatisfied,
    DVASection4RepresentativeCaptureLifecycleCompliant,
    DVASection4RepresentativeCaptureUsesSameClerkAndRepository,
    DVASection4RepresentativeApplicationLodgementLinked,
    DVASection4RepresentativeLodgementDestinationMatchesCourt,
    DVASection4JurisdictionBasisPersonMatches,
    DVASection1ComplainantPrimaryRespondentIdentity,
    DVASection4OnBehalfComplainantDefinitionLinked,
    DVASection4OnBehalfApplicationQualifies,
    DVASection4OnBehalfApplicantQualifies,
    DVASection4OnBehalfConsentRequirementSatisfied,
    DVASection4ApplicationLodgementQualifies,
    DVASection4SupportingAffidavitMayAccompany,
    DVASection1CaptureConsumerLinked,
    DVASection1ClerkOfCourtQualifies,
    DVASection1CaptureQualifies,
    DVASection1IntegratedElectronicRepositoryQualifies,
    DVASection12CourtHasJurisdiction,DVASection12BasisAllowed,dvaSection12JurisdictionBases,
    DVASection1CourtQualifies,
    DVASection1ComplainantQualifies,
    DVASection1DirectComplainantQualifies,
    DVASection1DomesticRelationshipEstablished,
    DVASection1DomesticViolenceQualifies,
    DVASection1DomesticViolenceEvidenceForm,
    DVASection1DomesticViolenceEvidenceComplainantIdentity,
    DVASection1DomesticViolenceEvidenceQualifies,
    DVASection1PhysicalAbuseQualifies,
    DVASection1Child,DVASection1ComplainantPersonIdentity,
    s4RepresentativeSubmissionFixture,s4RepresentativeCaptureLifecycleFixture,
    s4CaptureRepresentativeLodgementLink,s4CaptureConsumerFixture,
    s4CaptureComplainantEvidence,s4CaptureRelationship,
    s4CaptureDomesticViolence]


/-!
# DVA section 4A(9)(b): monitoring application and service-document capture

The clerk's capture duty extends to the monitoring application, monitoring
notice, returns of service on the respondent and station commander, and other
prescribed information. The prescribed-information contents remain opaque.
-/

structure DVASection4ACaptureLifecycleFacts where
  lodgementFacts : DVASection4AMonitoringApplicationLodgementFacts
  applicationIdentity : Nat
  captureClerkIdentity : Nat
  applicationCapture : DVASection1CaptureConsumerFacts
  monitoringNoticeIdentities : List Nat
  monitoringNoticeCaptures : List DVASection1CaptureConsumerFacts
  respondentReturnIdentities : List Nat
  respondentReturnCaptures : List DVASection1CaptureConsumerFacts
  stationCommanderReturnIdentities : List Nat
  stationCommanderReturnCaptures : List DVASection1CaptureConsumerFacts
  otherPrescribedInformationIdentities : List Nat
  otherPrescribedInformationCaptures : List DVASection1CaptureConsumerFacts
  prescribedInformationInventoryComplete : Prop

def DVASection4ACaptureUsesSameClerkAndRepository
    (f : DVASection4ACaptureLifecycleFacts)
    (capture : DVASection1CaptureConsumerFacts) : Prop :=
  capture.capturingClerkIdentity = f.captureClerkIdentity ∧
  capture.captureFacts.repositoryFacts.repositoryIdentity =
    f.applicationCapture.captureFacts.repositoryFacts.repositoryIdentity

def DVASection4ACaptureLifecycleCompliant
    (f : DVASection4ACaptureLifecycleFacts) : Prop :=
  DVASection4AMonitoringApplicationLodgementQualifies f.lodgementFacts ∧
  f.applicationCapture.consumerKind = .section4AMonitoringApplication ∧
  f.applicationCapture.documentIdentity = f.applicationIdentity ∧
  DVASection1CaptureConsumerLinked f.applicationCapture ∧
  DVASection4ACaptureUsesSameClerkAndRepository f f.applicationCapture ∧
  f.monitoringNoticeCaptures.map (fun c => c.documentIdentity) =
    f.monitoringNoticeIdentities ∧
  (∀ capture ∈ f.monitoringNoticeCaptures,
    capture.consumerKind = .section4AMonitoringNotice ∧
    DVASection1CaptureConsumerLinked capture ∧
    DVASection4ACaptureUsesSameClerkAndRepository f capture) ∧
  f.respondentReturnCaptures.map (fun c => c.documentIdentity) =
    f.respondentReturnIdentities ∧
  (∀ capture ∈ f.respondentReturnCaptures,
    capture.consumerKind = .section4AReturnOfServiceOnRespondent ∧
    DVASection1CaptureConsumerLinked capture ∧
    DVASection4ACaptureUsesSameClerkAndRepository f capture) ∧
  f.stationCommanderReturnCaptures.map (fun c => c.documentIdentity) =
    f.stationCommanderReturnIdentities ∧
  (∀ capture ∈ f.stationCommanderReturnCaptures,
    capture.consumerKind = .section4AReturnOfServiceOnStationCommander ∧
    DVASection1CaptureConsumerLinked capture ∧
    DVASection4ACaptureUsesSameClerkAndRepository f capture) ∧
  f.otherPrescribedInformationCaptures.map (fun c => c.documentIdentity) =
    f.otherPrescribedInformationIdentities ∧
  (∀ capture ∈ f.otherPrescribedInformationCaptures,
    capture.consumerKind = .section4AOtherPrescribedInformation ∧
    DVASection1CaptureConsumerLinked capture ∧
    DVASection4ACaptureUsesSameClerkAndRepository f capture) ∧
  f.prescribedInformationInventoryComplete ∧
  (f.applicationIdentity ::
    (f.monitoringNoticeIdentities ++ f.respondentReturnIdentities ++
      f.stationCommanderReturnIdentities ++
      f.otherPrescribedInformationIdentities)).Nodup

theorem dva_s4a_9_b_captures_application_notice_and_both_service_returns
    (f : DVASection4ACaptureLifecycleFacts)
    (h : DVASection4ACaptureLifecycleCompliant f) :
    DVASection1CaptureConsumerLinked f.applicationCapture ∧
    (∀ capture ∈ f.monitoringNoticeCaptures,
      DVASection1CaptureConsumerLinked capture) ∧
    (∀ capture ∈ f.respondentReturnCaptures,
      DVASection1CaptureConsumerLinked capture) ∧
    (∀ capture ∈ f.stationCommanderReturnCaptures,
      DVASection1CaptureConsumerLinked capture) := by
  rcases h with ⟨_,_,_,hApplication,_,_,hNotices,_,hRespondentReturns,
    _,hStationReturns,_,_,_,_⟩
  exact ⟨hApplication,
    fun capture hCapture => (hNotices capture hCapture).2.1,
    fun capture hCapture => (hRespondentReturns capture hCapture).2.1,
    fun capture hCapture => (hStationReturns capture hCapture).2.1⟩

theorem dva_s4a_9_b_requires_same_clerk_and_repository_for_all_captures
    (f : DVASection4ACaptureLifecycleFacts)
    (h : DVASection4ACaptureLifecycleCompliant f) :
    DVASection4ACaptureUsesSameClerkAndRepository f f.applicationCapture ∧
    (∀ capture ∈ f.monitoringNoticeCaptures,
      DVASection4ACaptureUsesSameClerkAndRepository f capture) ∧
    (∀ capture ∈ f.respondentReturnCaptures,
      DVASection4ACaptureUsesSameClerkAndRepository f capture) ∧
    (∀ capture ∈ f.stationCommanderReturnCaptures,
      DVASection4ACaptureUsesSameClerkAndRepository f capture) ∧
    (∀ capture ∈ f.otherPrescribedInformationCaptures,
      DVASection4ACaptureUsesSameClerkAndRepository f capture) := by
  rcases h with ⟨_,_,_,_,hApplicationSame,_,hNotices,_,hRespondentReturns,
    _,hStationReturns,_,hOtherInformation,_,_⟩
  exact ⟨hApplicationSame,
    fun capture hCapture => (hNotices capture hCapture).2.2,
    fun capture hCapture => (hRespondentReturns capture hCapture).2.2,
    fun capture hCapture => (hStationReturns capture hCapture).2.2,
    fun capture hCapture => (hOtherInformation capture hCapture).2.2⟩

private def s4aCaptureLifecycleFixture :
    DVASection4ACaptureLifecycleFacts :=
  { lodgementFacts := {
      route := .withClerk
      clerkIdentity := 50
      clerkFacts := some {
        personIdentity := 50
        role := .clerk
        appointedUnderReferencedMagistratesCourtsActSection13 := True } }
    applicationIdentity := 500
    captureClerkIdentity := 50
    applicationCapture :=
      s4CaptureConsumerFixture .section4AMonitoringApplication 500
    monitoringNoticeIdentities := [501]
    monitoringNoticeCaptures :=
      [s4CaptureConsumerFixture .section4AMonitoringNotice 501]
    respondentReturnIdentities := [502]
    respondentReturnCaptures :=
      [s4CaptureConsumerFixture .section4AReturnOfServiceOnRespondent 502]
    stationCommanderReturnIdentities := [503]
    stationCommanderReturnCaptures :=
      [s4CaptureConsumerFixture .section4AReturnOfServiceOnStationCommander 503]
    otherPrescribedInformationIdentities := [504]
    otherPrescribedInformationCaptures :=
      [s4CaptureConsumerFixture .section4AOtherPrescribedInformation 504]
    prescribedInformationInventoryComplete := True }

example : DVASection4ACaptureLifecycleCompliant
    s4aCaptureLifecycleFixture := by
  simp [DVASection4ACaptureLifecycleCompliant,
    DVASection4ACaptureUsesSameClerkAndRepository,
    DVASection4AMonitoringApplicationLodgementQualifies,
    DVASection1CaptureConsumerLinked,
    DVASection1ClerkOfCourtQualifies,
    DVASection1CaptureQualifies,
    DVASection1IntegratedElectronicRepositoryQualifies,
    s4aCaptureLifecycleFixture,s4CaptureConsumerFixture]

example : ¬ DVASection4ACaptureLifecycleCompliant
    { s4aCaptureLifecycleFixture with
      stationCommanderReturnCaptures :=
        [s4CaptureConsumerFixture .section4AReturnOfServiceOnRespondent 503] } := by
  simp [DVASection4ACaptureLifecycleCompliant,
    DVASection4ACaptureUsesSameClerkAndRepository,
    DVASection4AMonitoringApplicationLodgementQualifies,
    DVASection1CaptureConsumerLinked,
    DVASection1ClerkOfCourtQualifies,
    DVASection1CaptureQualifies,
    DVASection1IntegratedElectronicRepositoryQualifies,
    s4aCaptureLifecycleFixture,s4CaptureConsumerFixture]

example : ¬ DVASection4ACaptureLifecycleCompliant
    { s4aCaptureLifecycleFixture with
      otherPrescribedInformationIdentities := [500]
      otherPrescribedInformationCaptures :=
        [s4CaptureConsumerFixture .section4AOtherPrescribedInformation 500] } := by
  simp [DVASection4ACaptureLifecycleCompliant,
    DVASection4ACaptureUsesSameClerkAndRepository,
    DVASection4AMonitoringApplicationLodgementQualifies,
    DVASection1CaptureConsumerLinked,
    DVASection1ClerkOfCourtQualifies,
    DVASection1CaptureQualifies,
    DVASection1IntegratedElectronicRepositoryQualifies,
    s4aCaptureLifecycleFixture,s4CaptureConsumerFixture]


/-!
# DVA section 4A(9)(a): notification to the DVA-defined complainant

The clerk's outcome and service notifications are bound to the same
section 1 complainant. Where a monitoring notice is issued, its identity is
joined to the notice capture inventory; where service/return notification
is triggered, the respondent return is joined to the corresponding capture.
-/

structure DVASection4AClerkNotificationComplainantLinkFacts where
  notificationFacts : DVASection4AClerkNotificationFacts
  complainantEvidence : DVASection1ComplainantEvidence
  captureLifecycle : DVASection4ACaptureLifecycleFacts
  notificationNoticeIdentity : Nat
  serviceReturnIdentity : Option Nat

def DVASection4AClerkNotificationComplainantLinked
    (f : DVASection4AClerkNotificationComplainantLinkFacts) : Prop :=
  DVASection4AClerkNotificationDutiesSatisfied f.notificationFacts ∧
  DVASection1ComplainantQualifies f.complainantEvidence ∧
  DVASection1ComplainantPersonIdentity f.complainantEvidence =
    f.notificationFacts.complainantIdentity ∧
  f.notificationFacts.clerkIdentity =
    f.captureLifecycle.captureClerkIdentity ∧
  DVASection4ACaptureLifecycleCompliant f.captureLifecycle ∧
  (f.notificationFacts.monitoringNoticeIssued →
    f.notificationNoticeIdentity ∈
      f.captureLifecycle.monitoringNoticeIdentities) ∧
  (f.notificationFacts.noticeServedOnRespondentOrReturnReceived →
    ∃ returnIdentity,
      f.serviceReturnIdentity = some returnIdentity ∧
      returnIdentity ∈ f.captureLifecycle.respondentReturnIdentities)

theorem dva_s4a_9_a_notifications_bind_same_DVA_complainant_and_clerk
    (f : DVASection4AClerkNotificationComplainantLinkFacts)
    (h : DVASection4AClerkNotificationComplainantLinked f) :
    DVASection1ComplainantQualifies f.complainantEvidence ∧
    DVASection1ComplainantPersonIdentity f.complainantEvidence =
      f.notificationFacts.complainantIdentity ∧
    f.notificationFacts.clerkIdentity =
      f.captureLifecycle.captureClerkIdentity :=
  ⟨h.2.1,h.2.2.1,h.2.2.2.1⟩

theorem dva_s4a_9_a_notice_and_service_notification_use_captured_documents
    (f : DVASection4AClerkNotificationComplainantLinkFacts)
    (h : DVASection4AClerkNotificationComplainantLinked f)
    (hNotice : f.notificationFacts.monitoringNoticeIssued)
    (hService : f.notificationFacts.noticeServedOnRespondentOrReturnReceived) :
    f.notificationNoticeIdentity ∈
      f.captureLifecycle.monitoringNoticeIdentities ∧
    ∃ returnIdentity,
      f.serviceReturnIdentity = some returnIdentity ∧
      returnIdentity ∈ f.captureLifecycle.respondentReturnIdentities :=
  ⟨h.2.2.2.2.2.1 hNotice,h.2.2.2.2.2.2 hService⟩

private def s4aNotificationFacts :
    DVASection4AClerkNotificationFacts :=
  { clerkIdentity := 50
    clerkFacts := (s4CaptureConsumerFixture
      .section4AMonitoringApplication 500).clerkFacts
    complainantIdentity := 90
    applicationOutcomeKnown := True
    complainantNotifiedOfApplicationOutcome := True
    monitoringNoticeIssued := True
    noticeServedOnRespondentOrReturnReceived := True
    complainantNotifiedOfNoticeService := True
    certifiedCopyOfNoticeForwardedToComplainant := True
    notificationsAndForwardingInPrescribedFormAndManner := True
    applicationOutcomeNotificationIdentity := 601
    serviceNotificationIdentity := 602
    certifiedCopyForwardIdentity := 603 }

private def s4aNotificationLinkFixture :
    DVASection4AClerkNotificationComplainantLinkFacts :=
  { notificationFacts := s4aNotificationFacts
    complainantEvidence := s4CaptureComplainantEvidence
    captureLifecycle := s4aCaptureLifecycleFixture
    notificationNoticeIdentity := 501
    serviceReturnIdentity := some 502 }

example : DVASection4AClerkNotificationComplainantLinked
    s4aNotificationLinkFixture := by
  simp [DVASection4AClerkNotificationComplainantLinked,
    DVASection4AClerkNotificationDutiesSatisfied,
    DVASection4ACaptureLifecycleCompliant,
    DVASection4ACaptureUsesSameClerkAndRepository,
    DVASection4AMonitoringApplicationLodgementQualifies,
    DVASection1CaptureConsumerLinked,
    DVASection1ClerkOfCourtQualifies,
    DVASection1CaptureQualifies,
    DVASection1IntegratedElectronicRepositoryQualifies,
    DVASection1ComplainantQualifies,
    DVASection1DirectComplainantQualifies,
    DVASection1DomesticRelationshipEstablished,
    DVASection1DomesticViolenceQualifies,
    DVASection1DomesticViolenceEvidenceForm,
    DVASection1DomesticViolenceEvidenceComplainantIdentity,
    DVASection1DomesticViolenceEvidenceQualifies,
    DVASection1PhysicalAbuseQualifies,
    DVASection1Child,DVASection1ComplainantPersonIdentity,
    s4aNotificationLinkFixture,s4aNotificationFacts,
    s4aCaptureLifecycleFixture,s4CaptureConsumerFixture,
    s4CaptureComplainantEvidence,s4CaptureRelationship,
    s4CaptureDomesticViolence]

example : ¬ DVASection4AClerkNotificationComplainantLinked
    { s4aNotificationLinkFixture with
      notificationFacts := {
        s4aNotificationFacts with complainantIdentity := 10 } } := by
  simp [DVASection4AClerkNotificationComplainantLinked,
    DVASection4AClerkNotificationDutiesSatisfied,
    DVASection4ACaptureLifecycleCompliant,
    DVASection4ACaptureUsesSameClerkAndRepository,
    DVASection4AMonitoringApplicationLodgementQualifies,
    DVASection1CaptureConsumerLinked,
    DVASection1ClerkOfCourtQualifies,
    DVASection1CaptureQualifies,
    DVASection1IntegratedElectronicRepositoryQualifies,
    DVASection1ComplainantQualifies,
    DVASection1DirectComplainantQualifies,
    DVASection1DomesticRelationshipEstablished,
    DVASection1DomesticViolenceQualifies,
    DVASection1DomesticViolenceEvidenceForm,
    DVASection1DomesticViolenceEvidenceComplainantIdentity,
    DVASection1DomesticViolenceEvidenceQualifies,
    DVASection1PhysicalAbuseQualifies,
    DVASection1Child,DVASection1ComplainantPersonIdentity,
    s4aNotificationLinkFixture,s4aNotificationFacts,
    s4aCaptureLifecycleFixture,s4CaptureConsumerFixture,
    s4CaptureComplainantEvidence,s4CaptureRelationship,
    s4CaptureDomesticViolence]

example : ¬ DVASection4AClerkNotificationComplainantLinked
    { s4aNotificationLinkFixture with
      notificationNoticeIdentity := 999 } := by
  simp [DVASection4AClerkNotificationComplainantLinked,
    DVASection4AClerkNotificationDutiesSatisfied,
    DVASection4ACaptureLifecycleCompliant,
    DVASection4ACaptureUsesSameClerkAndRepository,
    DVASection4AMonitoringApplicationLodgementQualifies,
    DVASection1CaptureConsumerLinked,
    DVASection1ClerkOfCourtQualifies,
    DVASection1CaptureQualifies,
    DVASection1IntegratedElectronicRepositoryQualifies,
    DVASection1ComplainantQualifies,
    DVASection1DirectComplainantQualifies,
    DVASection1DomesticRelationshipEstablished,
    DVASection1DomesticViolenceQualifies,
    DVASection1DomesticViolenceEvidenceForm,
    DVASection1DomesticViolenceEvidenceComplainantIdentity,
    DVASection1DomesticViolenceEvidenceQualifies,
    DVASection1PhysicalAbuseQualifies,
    DVASection1Child,DVASection1ComplainantPersonIdentity,
    s4aNotificationLinkFixture,s4aNotificationFacts,
    s4aCaptureLifecycleFixture,s4CaptureConsumerFixture,
    s4CaptureComplainantEvidence,s4CaptureRelationship,
    s4CaptureDomesticViolence]


/-!
# DVA section 4A(4): clerk submission of the same monitoring application

The clerk's submission duty is joined to the application captured under
section 4A(9)(b). The same DVA-defined clerk and application identity must
continue through the lifecycle; the statutory "as soon as is reasonably
possible" standard remains the timing condition.
-/

structure DVASection4AClerkSubmissionApplicationLinkFacts where
  submissionFacts : DVASection4AClerkSubmissionFacts
  captureLifecycle : DVASection4ACaptureLifecycleFacts
  submissionApplicationIdentity : Nat

def DVASection4AClerkSubmissionApplicationLinked
    (f : DVASection4AClerkSubmissionApplicationLinkFacts) : Prop :=
  DVASection4AClerkSubmissionDutySatisfied f.submissionFacts ∧
  f.submissionFacts.applicationReferredUnderSection4A2 ∧
  f.submissionFacts.clerkIdentity =
    f.captureLifecycle.captureClerkIdentity ∧
  f.submissionApplicationIdentity =
    f.captureLifecycle.applicationIdentity ∧
  DVASection4ACaptureLifecycleCompliant f.captureLifecycle

theorem dva_s4a_4_submission_binds_same_application_and_clerk
    (f : DVASection4AClerkSubmissionApplicationLinkFacts)
    (h : DVASection4AClerkSubmissionApplicationLinked f) :
    f.submissionFacts.clerkIdentity =
      f.captureLifecycle.captureClerkIdentity ∧
    f.submissionApplicationIdentity =
      f.captureLifecycle.applicationIdentity :=
  ⟨h.2.2.1,h.2.2.2.1⟩

theorem dva_s4a_4_submission_is_timely_for_same_application
    (f : DVASection4AClerkSubmissionApplicationLinkFacts)
    (h : DVASection4AClerkSubmissionApplicationLinked f) :
    f.submissionFacts.applicationSubmittedToCourt ∧
    f.submissionFacts.submittedAsSoonAsReasonablyPossible := by
  rcases h with ⟨hDuty,hReferred,_,_,_⟩
  exact hDuty.2.2 hReferred

private def s4aSubmissionLinkFixture :
    DVASection4AClerkSubmissionApplicationLinkFacts :=
  { submissionFacts := {
      clerkIdentity := 50
      clerkFacts := (s4CaptureConsumerFixture
        .section4AMonitoringApplication 500).clerkFacts
      applicationReferredUnderSection4A2 := True
      applicationSubmittedToCourt := True
      submittedAsSoonAsReasonablyPossible := True }
    captureLifecycle := s4aCaptureLifecycleFixture
    submissionApplicationIdentity := 500 }

example : DVASection4AClerkSubmissionApplicationLinked
    s4aSubmissionLinkFixture := by
  simp [DVASection4AClerkSubmissionApplicationLinked,
    DVASection4AClerkSubmissionDutySatisfied,
    DVASection4ACaptureLifecycleCompliant,
    DVASection4ACaptureUsesSameClerkAndRepository,
    DVASection4AMonitoringApplicationLodgementQualifies,
    DVASection1CaptureConsumerLinked,
    DVASection1ClerkOfCourtQualifies,
    DVASection1CaptureQualifies,
    DVASection1IntegratedElectronicRepositoryQualifies,
    s4aSubmissionLinkFixture,s4aCaptureLifecycleFixture,
    s4CaptureConsumerFixture]

example : ¬ DVASection4AClerkSubmissionApplicationLinked
    { s4aSubmissionLinkFixture with
      submissionApplicationIdentity := 999 } := by
  simp [DVASection4AClerkSubmissionApplicationLinked,
    DVASection4AClerkSubmissionDutySatisfied,
    DVASection4ACaptureLifecycleCompliant,
    DVASection4ACaptureUsesSameClerkAndRepository,
    DVASection4AMonitoringApplicationLodgementQualifies,
    DVASection1CaptureConsumerLinked,
    DVASection1ClerkOfCourtQualifies,
    DVASection1CaptureQualifies,
    DVASection1IntegratedElectronicRepositoryQualifies,
    s4aSubmissionLinkFixture,s4aCaptureLifecycleFixture,
    s4CaptureConsumerFixture]

example : ¬ DVASection4AClerkSubmissionApplicationLinked
    { s4aSubmissionLinkFixture with
      submissionFacts := {
        s4aSubmissionLinkFixture.submissionFacts with
        submittedAsSoonAsReasonablyPossible := False } } := by
  simp [DVASection4AClerkSubmissionApplicationLinked,
    DVASection4AClerkSubmissionDutySatisfied,
    DVASection4ACaptureLifecycleCompliant,
    DVASection4ACaptureUsesSameClerkAndRepository,
    DVASection4AMonitoringApplicationLodgementQualifies,
    DVASection1CaptureConsumerLinked,
    DVASection1ClerkOfCourtQualifies,
    DVASection1CaptureQualifies,
    DVASection1IntegratedElectronicRepositoryQualifies,
    s4aSubmissionLinkFixture,s4aCaptureLifecycleFixture,
    s4CaptureConsumerFixture]


example : ¬ DVASection4RepresentativeCaptureLifecycleCompliant
    { s4RepresentativeCaptureLifecycleFixture with
      captureClerkIdentity := 99 } := by
  intro h
  have hClerk := (h.2.2.2.2.1).1
  change 50 = 99 at hClerk
  simp at hClerk

example : ¬ DVASection4RepresentativeCaptureLifecycleCompliant
    { s4RepresentativeCaptureLifecycleFixture with
      lodgementLink :=
        { s4RepresentativeCaptureLifecycleFixture.lodgementLink with
          applicationIdentity := 101 } } := by
  intro h
  have hApplication := h.2.2.1
  change 100 = 101 at hApplication
  simp at hApplication


private def s4RepresentativeWrongSupportCaptureClerk :
    DVASection1CaptureConsumerFacts :=
  let capture := s4CaptureConsumerFixture .section4SupportingAffidavit 201
  { capture with
    capturingClerkIdentity := 99
    clerkFacts := { capture.clerkFacts with personIdentity := 99 } }

private def s4RepresentativeWrongOtherCaptureRepository :
    DVASection1CaptureConsumerFacts :=
  let capture :=
    s4CaptureConsumerFixture .section4OtherPrescribedInformation 401
  { capture with
    captureFacts := {
      capture.captureFacts with
      repositoryFacts := {
        capture.captureFacts.repositoryFacts with repositoryIdentity := 99 }
      storedRepositoryIdentity := 99 } }

example : ¬ DVASection4RepresentativeCaptureLifecycleCompliant
    { s4RepresentativeCaptureLifecycleFixture with
      supportingAffidavitCaptures := [s4RepresentativeWrongSupportCaptureClerk] } := by
  intro h
  rcases h with ⟨_,_,_,_,_,_,_,hCaptures,_,_,_,_⟩
  have hSame :=
    (hCaptures s4RepresentativeWrongSupportCaptureClerk (by simp)).2.2.1
  change 99 = 50 at hSame
  simp at hSame

example : ¬ DVASection4RepresentativeCaptureLifecycleCompliant
    { s4RepresentativeCaptureLifecycleFixture with
      otherPrescribedInformationCaptures :=
        [s4RepresentativeWrongOtherCaptureRepository] } := by
  intro h
  rcases h with ⟨_,_,_,_,_,_,_,_,_,hCaptures,_,_⟩
  have hSame :=
    (hCaptures s4RepresentativeWrongOtherCaptureRepository (by simp)).2.2.2
  change 99 = 10 at hSame
  simp at hSame

end DomesticViolenceAct
