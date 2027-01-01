import DVAActOnly.Section4AApplicationWindow
import DVAActOnly.ClerkConsumers

namespace DomesticViolenceAct

/-!
# DVA section 4A(5): court consideration and additional evidence

The court must consider an application submitted under subsection (4) as
soon as is reasonably possible. For that purpose it may consider additional
evidence it deems fit, including oral evidence or evidence by affidavit;
additional evidence considered under this power must form part of the
proceedings record. The evidence choice is discretionary, while the
consideration duty and timing standard are mandatory.
-/

inductive DVASection4AAdditionalEvidenceKind
  | oralEvidence
  | affidavitEvidence
  deriving DecidableEq, Repr

structure DVASection4AAdditionalEvidenceFacts where
  evidenceIdentity : Nat
  kind : DVASection4AAdditionalEvidenceKind
  consideredByCourt : Prop
  includedInProceedingsRecord : Prop

structure DVASection4ACourtConsiderationFacts where
  applicationWindow : DVASection4AApplicationWindowFacts
  clerkSubmissionFacts : DVASection4AClerkSubmissionFacts
  applicationIdentity : Nat
  submittedApplicationIdentity : Nat
  considerationApplicationIdentity : Nat
  courtIdentity : Nat
  submissionCourtIdentity : Nat
  considerationCourtIdentity : Nat
  applicationReferredUnderSection4A2 : Prop
  applicationSubmittedToCourt : Prop
  consideredAsSoonAsReasonablyPossible : Prop
  additionalEvidence : List DVASection4AAdditionalEvidenceFacts

def DVASection4ACourtConsiderationCompliant
    (f : DVASection4ACourtConsiderationFacts) : Prop :=
  DVASection4AApplicationWindowQualifies f.applicationWindow ∧
  DVASection4AClerkSubmissionDutySatisfied f.clerkSubmissionFacts ∧
  f.clerkSubmissionFacts.applicationReferredUnderSection4A2 ∧
  f.clerkSubmissionFacts.applicationSubmittedToCourt ∧
  f.applicationReferredUnderSection4A2 ∧
  f.applicationSubmittedToCourt ∧
  f.applicationIdentity = f.submittedApplicationIdentity ∧
  f.applicationIdentity = f.considerationApplicationIdentity ∧
  f.clerkSubmissionFacts.clerkIdentity = f.clerkSubmissionFacts.clerkFacts.personIdentity ∧
  f.submissionCourtIdentity = f.courtIdentity ∧
  f.considerationCourtIdentity = f.courtIdentity ∧
  f.consideredAsSoonAsReasonablyPossible ∧
  (∀ evidence ∈ f.additionalEvidence,
    evidence.consideredByCourt → evidence.includedInProceedingsRecord) ∧
  (f.additionalEvidence.map (fun e => e.evidenceIdentity)).Nodup

theorem dva_s4a_5_consideration_requires_same_submitted_application_and_court
    (f : DVASection4ACourtConsiderationFacts)
    (h : DVASection4ACourtConsiderationCompliant f) :
    f.applicationIdentity = f.submittedApplicationIdentity ∧
      f.applicationIdentity = f.considerationApplicationIdentity ∧
      f.submissionCourtIdentity = f.courtIdentity ∧
      f.considerationCourtIdentity = f.courtIdentity := by
  rcases h with ⟨_,_,_,_,_,_,hSubmitted,hConsidered,_,hSubmissionCourt,
    hConsiderationCourt,_,_,_⟩
  exact ⟨hSubmitted,hConsidered,hSubmissionCourt,hConsiderationCourt⟩

theorem dva_s4a_5_consideration_is_prompt
    (f : DVASection4ACourtConsiderationFacts)
    (h : DVASection4ACourtConsiderationCompliant f) :
    f.consideredAsSoonAsReasonablyPossible := by
  rcases h with ⟨_,_,_,_,_,_,_,_,_,_,_,hPrompt,_,_⟩
  exact hPrompt

theorem dva_s4a_5_additional_evidence_considered_is_part_of_record
    (f : DVASection4ACourtConsiderationFacts)
    (h : DVASection4ACourtConsiderationCompliant f)
    (evidence : DVASection4AAdditionalEvidenceFacts)
    (hMember : evidence ∈ f.additionalEvidence)
    (hConsidered : evidence.consideredByCourt) :
    evidence.includedInProceedingsRecord := by
  rcases h with ⟨_,_,_,_,_,_,_,_,_,_,_,_,hEvidence,_⟩
  exact hEvidence evidence hMember hConsidered

/-- Removing optional additional evidence does not invalidate an
otherwise compliant s 4A(5) consideration. The mandatory application,
submission, court-identity and prompt-consideration requirements remain
unchanged; the empty evidence list satisfies the record and uniqueness
conditions vacuously. -/
theorem dva_s4a_5_consideration_remains_compliant_without_additional_evidence
    (f : DVASection4ACourtConsiderationFacts)
    (h : DVASection4ACourtConsiderationCompliant f) :
    DVASection4ACourtConsiderationCompliant
      { f with additionalEvidence := [] } := by
  rcases h with ⟨hWindow,hClerk,hReferredSubmission,hSubmittedSubmission,
    hReferred,hSubmitted,hApplicationSubmitted,hApplicationConsidered,
    hClerkIdentity,hSubmissionCourt,hConsiderationCourt,hPrompt,_,_⟩
  refine ⟨hWindow,hClerk,hReferredSubmission,hSubmittedSubmission,
    hReferred,hSubmitted,hApplicationSubmitted,hApplicationConsidered,
    hClerkIdentity,hSubmissionCourt,hConsiderationCourt,hPrompt,?_,by simp⟩
  intro evidence hMember
  simp at hMember

example (f : DVASection4ACourtConsiderationFacts)
    (h : DVASection4ACourtConsiderationCompliant f) :
    DVASection4ACourtConsiderationCompliant
      { f with additionalEvidence := [] } :=
  dva_s4a_5_consideration_remains_compliant_without_additional_evidence f h

/-- Evidence actually considered by the court cannot be omitted from the
proceedings record. -/
example (f : DVASection4ACourtConsiderationFacts)
    (h : DVASection4ACourtConsiderationCompliant f)
    (evidence : DVASection4AAdditionalEvidenceFacts)
    (hMember : evidence ∈ f.additionalEvidence)
    (hConsidered : evidence.consideredByCourt) :
    evidence.includedInProceedingsRecord :=
  dva_s4a_5_additional_evidence_considered_is_part_of_record
    f h evidence hMember hConsidered

end DomesticViolenceAct
