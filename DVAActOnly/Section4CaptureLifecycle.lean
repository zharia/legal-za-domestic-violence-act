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

end DomesticViolenceAct
