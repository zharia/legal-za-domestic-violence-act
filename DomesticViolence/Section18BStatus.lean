import DomesticViolence.Instruments

namespace DomesticViolenceAct

/-!
# Section 18B departmental instrument evidence

This module records the five statutory issuing departments and distinguishes
administrative development evidence from a final instrument satisfying the
publication and pre-effect parliamentary-submission requirements. It does not
supply or infer the contents of unavailable departmental directives.
-/

/-- The five Directors-General named in section 18B(1). -/
inductive Section18BDepartment
  | health
  | socialDevelopment
  | basicEducation
  | higherEducationAndTraining
  | communicationsAndDigitalTechnologies
  deriving DecidableEq, Repr

def section18BDepartments : List Section18BDepartment :=
  [ .health, .socialDevelopment, .basicEducation,
    .higherEducationAndTraining, .communicationsAndDigitalTechnologies ]

theorem section18b_five_issuing_departments :
    section18BDepartments.length = 5 := by decide

/-- Evidence classes are deliberately not interchangeable. -/
inductive Section18BEvidenceStage
  | developmentMention
  | draftApproved
  | finalTextObtained
  | gazetted
  | submittedToParliament
  | preEffectSubmissionVerified
  deriving DecidableEq, Repr

/-- A final instrument is not established by a draft approval, presentation,
or general statement. Gazette publication and prior parliamentary submission
must each be evidenced. -/
structure Section18BInstrumentEvidence where
  department : Section18BDepartment
  finalTextObtained : Prop
  consultationWithRequiredCabinetPortfoliosVerified : Prop
  consultationWithJusticeDGVerified : Prop
  consultationWithNDPPVerified : Prop
  consultationWithSAPSCommissionerVerified : Prop
  gazettePublicationVerified : Prop
  priorParliamentarySubmissionVerified : Prop
  effectiveDateVerified : Prop
  amendmentAndWithdrawalSearchComplete : Prop

def Section18BInstrumentFullyVerified
    (e : Section18BInstrumentEvidence) : Prop :=
  e.finalTextObtained ∧
  e.consultationWithRequiredCabinetPortfoliosVerified ∧
  e.consultationWithJusticeDGVerified ∧
  e.consultationWithNDPPVerified ∧
  e.consultationWithSAPSCommissionerVerified ∧
  e.gazettePublicationVerified ∧
  e.priorParliamentarySubmissionVerified ∧
  e.effectiveDateVerified ∧
  e.amendmentAndWithdrawalSearchComplete

theorem verified_section18b_instrument_has_final_text
    (e : Section18BInstrumentEvidence)
    (h : Section18BInstrumentFullyVerified e) : e.finalTextObtained := h.1

theorem verified_section18b_instrument_has_gazette_publication
    (e : Section18BInstrumentEvidence)
    (h : Section18BInstrumentFullyVerified e) : e.gazettePublicationVerified :=
  h.2.2.2.2.2.1

theorem verified_section18b_instrument_has_prior_parliamentary_submission
    (e : Section18BInstrumentEvidence)
    (h : Section18BInstrumentFullyVerified e) :
    e.priorParliamentarySubmissionVerified := h.2.2.2.2.2.2.1

/-- A concrete evidence state can record approval of a draft while
leaving final Gazette publication unverified. -/
structure DraftApprovalOnlyEvidence where
  draftApproved : Prop
  finalGazettePublicationVerified : Prop

def exampleDraftApprovalOnly : DraftApprovalOnlyEvidence :=
  ⟨True, False⟩

theorem draft_approval_only_does_not_verify_final_publication :
    exampleDraftApprovalOnly.draftApproved ∧
      ¬ exampleDraftApprovalOnly.finalGazettePublicationVerified := by
  exact ⟨True.intro, fun h => h⟩

/-- The 2024/25 DBE annual report records approval of *draft* directives.
This metadata must not be promoted to a final-instrument status. -/
def basicEducationEvidenceStage : Section18BEvidenceStage := .draftApproved

/-- The October 2025 Department of Health KnowledgeHub presentation says
Health directives were developed and describes their purpose, but it does not
reproduce the final instrument or prove Gazette publication/tabling. -/
def healthEvidenceStage : Section18BEvidenceStage := .developmentMention

/-- No qualifying final instrument source was obtained for these departments
in the targeted review recorded in the source note. This is not a finding that
no instrument exists. -/
def socialDevelopmentEvidenceStage : Section18BEvidenceStage := .developmentMention
def higherEducationEvidenceStage : Section18BEvidenceStage := .developmentMention
def communicationsEvidenceStage : Section18BEvidenceStage := .developmentMention

end DomesticViolenceAct
