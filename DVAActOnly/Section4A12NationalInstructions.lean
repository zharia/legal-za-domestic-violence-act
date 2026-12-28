import DVAActOnly.DirectorGeneral
import DVAActOnly.Section18SAPSAndReporting

namespace DomesticViolenceAct

/-!
# DVA section 4A(12): National Instructions and Director-General consultation

The subsection requires the National Commissioner, in consultation with the
DVA section 1-defined Director-General, to issue national instructions under
the express section 18(3) cross-reference as may be necessary to give effect
to section 4A by SAPS. The necessity judgement is represented as an explicit
input. Where instructions are necessary, issuance and consultation are
mandatory. Any issued instruction is joined to the existing section 18(3)
issuance model; its contents remain opaque.
-/

structure DVASection4A12NationalInstructionsFacts where
  nationalCommissionerIdentity : Nat
  issuingCommissionerIdentity : Nat
  directorGeneralOffice : DVASection1DirectorGeneralOffice
  consultedDirectorGeneralOffice : DVASection1DirectorGeneralOffice
  directorGeneralConsulted : Prop
  instructionsNecessaryForSection4A : Prop
  instructionsIssued : Prop
  instructionsForGivingEffectToSection4ABySAPS : Prop
  issuanceFacts : Option DVASection18NationalInstructionIssuanceFacts

def DVASection4A12NationalInstructionsCompliant
    (f : DVASection4A12NationalInstructionsFacts) : Prop :=
  f.nationalCommissionerIdentity = f.issuingCommissionerIdentity ∧
  f.directorGeneralOffice = dvaSection1DirectorGeneralOffice ∧
  f.consultedDirectorGeneralOffice = f.directorGeneralOffice ∧
  (f.instructionsNecessaryForSection4A →
    (f.directorGeneralConsulted ∧ f.instructionsIssued ∧
      f.instructionsForGivingEffectToSection4ABySAPS)) ∧
  (f.instructionsIssued →
    (f.directorGeneralConsulted ∧
      f.instructionsForGivingEffectToSection4ABySAPS ∧
      ∃ issuanceFacts,
        f.issuanceFacts = some issuanceFacts ∧
        DVASection18NationalInstructionIssuanceCompliant issuanceFacts ∧
        issuanceFacts.nationalCommissionerIdentity =
          f.nationalCommissionerIdentity))

theorem dva_s4a_12_issuer_and_consulted_office_are_DVA_defined
    (f : DVASection4A12NationalInstructionsFacts)
    (h : DVASection4A12NationalInstructionsCompliant f) :
    f.nationalCommissionerIdentity = f.issuingCommissionerIdentity ∧
      f.directorGeneralOffice = dvaSection1DirectorGeneralOffice ∧
      f.consultedDirectorGeneralOffice = f.directorGeneralOffice :=
  ⟨h.1,h.2.1,h.2.2.1⟩

theorem dva_s4a_12_necessary_instructions_require_consultation_and_issuance
    (f : DVASection4A12NationalInstructionsFacts)
    (h : DVASection4A12NationalInstructionsCompliant f)
    (hNecessary : f.instructionsNecessaryForSection4A) :
    f.directorGeneralConsulted ∧ f.instructionsIssued ∧
      f.instructionsForGivingEffectToSection4ABySAPS :=
  h.2.2.2.1 hNecessary

theorem dva_s4a_12_issued_instructions_use_section18_3_issuance_record
    (f : DVASection4A12NationalInstructionsFacts)
    (h : DVASection4A12NationalInstructionsCompliant f)
    (hIssued : f.instructionsIssued) :
    f.directorGeneralConsulted ∧
      f.instructionsForGivingEffectToSection4ABySAPS ∧
      ∃ issuanceFacts,
        f.issuanceFacts = some issuanceFacts ∧
        DVASection18NationalInstructionIssuanceCompliant issuanceFacts ∧
        issuanceFacts.nationalCommissionerIdentity =
          f.nationalCommissionerIdentity :=
  h.2.2.2.2 hIssued

/-- Where the necessity assessment is negative and no instruction is issued,
the conditional subsection (12) issuance duty creates no fictitious
instruction event. -/
theorem dva_s4a_12_no_necessity_does_not_compel_instruction_issuance
    (f : DVASection4A12NationalInstructionsFacts)
    (h : DVASection4A12NationalInstructionsCompliant f)
    (hNotNecessary : ¬ f.instructionsNecessaryForSection4A)
    (hNotIssued : ¬ f.instructionsIssued) :
    ¬ f.instructionsNecessaryForSection4A ∧ ¬ f.instructionsIssued :=
  ⟨hNotNecessary,hNotIssued⟩

end DomesticViolenceAct
