import DVAActOnly.Section5AWitness
import DVAActOnly.Definitions

namespace DomesticViolenceAct

/-!
# Section 1 “prescribed” → section 5A(1) subpoena issuance

The DVA subpoena power is available in DVA proceedings where the evidence
appears essential to a just decision. The subpoena must be issued in the
prescribed manner. The manner itself remains an opaque DVA cross-reference.
-/

structure DVASection5ASubpoenaPrescribedLinkFacts where
  subpoenaFacts : DVASection5ASubpoenaFacts
  mannerEvidence : DVASection1PrescribedUseEvidence

def DVASection5ASubpoenaPrescribedLinked
    (f : DVASection5ASubpoenaPrescribedLinkFacts) : Prop :=
  DVASection5ASubpoenaPermitted f.subpoenaFacts ∧
  DVASection1PrescribedUseEvidenceQualifies f.mannerEvidence
    .section5ASubpoenaManner
    f.subpoenaFacts.subpoenaIdentity
    f.subpoenaFacts.subpoenaIdentity

theorem dva_s5a_1_subpoena_requires_section1_prescribed_manner
    (f : DVASection5ASubpoenaPrescribedLinkFacts)
    (h : DVASection5ASubpoenaPrescribedLinked f) :
    DVASection1PrescribedQualifies f.mannerEvidence.prescribedMatter := by
  rcases h.2 with ⟨_, _, _, _, hPrescribed⟩
  exact hPrescribed

theorem dva_s5a_1_subpoena_rejects_wrong_issuance_event
    (f : DVASection5ASubpoenaPrescribedLinkFacts)
    (hWrong : f.mannerEvidence.eventIdentity ≠
      f.subpoenaFacts.subpoenaIdentity) :
    ¬ DVASection5ASubpoenaPrescribedLinked f := by
  intro h
  exact hWrong h.2.2.1

theorem dva_s5a_1_subpoena_rejects_wrong_canonical_use_site
    (f : DVASection5ASubpoenaPrescribedLinkFacts)
    (hWrong : f.mannerEvidence.useSite ≠ .section5ASubpoenaManner) :
    ¬ DVASection5ASubpoenaPrescribedLinked f := by
  intro h
  exact hWrong h.2.1

end DomesticViolenceAct
