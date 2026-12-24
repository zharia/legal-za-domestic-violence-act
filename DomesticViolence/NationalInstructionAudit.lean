import DomesticViolence.NationalInstruction

namespace DomesticViolenceAct

/-!
# National Instruction 7/1999 V04.00 — source discrepancy audit

This module does not silently reconcile operational instruction text with
contrary or differently phrased primary Act provisions. The source audit
records exact competing formulations so that legal review can decide their
effect. The National Instruction is subordinate to the Act.
-/

/-- Paragraph 8(5)(b) of V04.00 states a five-year imprisonment exposure for
failure to make the section 2B report. Act s 17(4) provides a maximum of
three months. The instruction's statement is not imported as the offence
penalty. -/
def niParagraph8_5bStatedPenaltyMonths : Nat := 60
def actSection17_4MaximumPenaltyMonths : Nat := 3

theorem ni_paragraph8_5b_penalty_conflicts_with_act :
    niParagraph8_5bStatedPenaltyMonths ≠
      actSection17_4MaximumPenaltyMonths := by decide

/-- The instruction's paragraph 10(3)(c) describes the section 3(2) arrest
threshold using reasonable suspicion. The Act uses reasonable-grounds
belief. They are recorded as separate evidence predicates; this model does
not presume the terms are legally equivalent. -/
structure NIMandatoryArrestThresholdFacts where
  instructionSuspicionAssessment : ReasonableSuspicionAssessment
  actBeliefAssessment : ReasonableBeliefAssessment

def NIParagraph10_3cThreshold
    (f : NIMandatoryArrestThresholdFacts) : Prop :=
  f.instructionSuspicionAssessment.SAPSMemberDetermined

def ActSection3_2Threshold
    (f : NIMandatoryArrestThresholdFacts) : Prop :=
  f.actBeliefAssessment.PeaceOfficerDetermined

theorem ni_threshold_can_be_satisfied_without_act_threshold
    (f : NIMandatoryArrestThresholdFacts)
    (ni : NIParagraph10_3cThreshold f)
    (notAct : ¬ ActSection3_2Threshold f) :
    NIParagraph10_3cThreshold f ∧ ¬ ActSection3_2Threshold f :=
  ⟨ni,notAct⟩

/-- The instruction's entry threshold under paragraph 10(2) is recorded
separately from section 3A. It is not treated as a substitute for the Act's
physical-violence offence condition. -/
structure NIEntryThresholdFacts where
  reportedOffenceContainsElementOfViolence : Prop
  reportedOffenceContainsElementOfPhysicalViolence : Prop
  informationHolderSuspicionAssessment : ReasonableSuspicionAssessment

def NIParagraph10_2EntryThreshold
    (f : NIEntryThresholdFacts) : Prop :=
  f.reportedOffenceContainsElementOfViolence ∧
    f.informationHolderSuspicionAssessment.SAPSMemberDetermined

def ActSection3AEntryThreshold
    (f : NIEntryThresholdFacts) : Prop :=
  f.reportedOffenceContainsElementOfPhysicalViolence ∧
    f.informationHolderSuspicionAssessment.SAPSMemberDetermined ∧
    f.informationHolderSuspicionAssessment.basis.Supported

/-- Concrete witness: the Instruction's broader "element of violence" route
can pass where the Act's physical-violence condition fails, even when the
suspicion evidence basis is supported. -/
def niEntryBroaderOffenceWitness : NIEntryThresholdFacts :=
  { reportedOffenceContainsElementOfViolence := True
    reportedOffenceContainsElementOfPhysicalViolence := False
    informationHolderSuspicionAssessment := {
      basis := {
        evidenceSourceIdentified := True
        factsAvailableAtDecision := True
        relevantFactorsConsidered := True
        reasonsRecorded := False }
      decisionMaker := .sapsMember
      reasonableSuspicionFound := True } }

example : NIParagraph10_2EntryThreshold niEntryBroaderOffenceWitness := by
  simp [NIParagraph10_2EntryThreshold, niEntryBroaderOffenceWitness,
    ReasonableSuspicionAssessment.SAPSMemberDetermined,
    OpenTexturedEvidenceBasis.Supported]

example : ¬ ActSection3AEntryThreshold niEntryBroaderOffenceWitness := by
  simp [ActSection3AEntryThreshold, niEntryBroaderOffenceWitness,
    ReasonableSuspicionAssessment.SAPSMemberDetermined,
    OpenTexturedEvidenceBasis.Supported]

/-- A second witness isolates the evidential-support difference: the
Instruction's member-suspicion predicate does not itself require the
structured support now required by the Act-level model. -/
def niEntryUnsupportedBasisWitness : NIEntryThresholdFacts :=
  { reportedOffenceContainsElementOfViolence := True
    reportedOffenceContainsElementOfPhysicalViolence := True
    informationHolderSuspicionAssessment := {
      basis := {
        evidenceSourceIdentified := False
        factsAvailableAtDecision := False
        relevantFactorsConsidered := False
        reasonsRecorded := False }
      decisionMaker := .sapsMember
      reasonableSuspicionFound := True } }

example : NIParagraph10_2EntryThreshold niEntryUnsupportedBasisWitness := by
  simp [NIParagraph10_2EntryThreshold, niEntryUnsupportedBasisWitness,
    ReasonableSuspicionAssessment.SAPSMemberDetermined,
    OpenTexturedEvidenceBasis.Supported]

example : ¬ ActSection3AEntryThreshold niEntryUnsupportedBasisWitness := by
  simp [ActSection3AEntryThreshold, niEntryUnsupportedBasisWitness,
    ReasonableSuspicionAssessment.SAPSMemberDetermined,
    OpenTexturedEvidenceBasis.Supported]

theorem ni_entry_threshold_can_be_satisfied_without_act_threshold
    (f : NIEntryThresholdFacts)
    (ni : NIParagraph10_2EntryThreshold f)
    (notAct : ¬ ActSection3AEntryThreshold f) :
    NIParagraph10_2EntryThreshold f ∧ ¬ ActSection3AEntryThreshold f :=
  ⟨ni,notAct⟩


/-- Source/version inventory for the revised instruction. -/
structure NationalInstructionSourceVersion where
  notice : String
  gazette : String
  gazetteDate : String
  instructionVersion : String
  effectiveDate : String
  pageCount : Nat
  numberedTopics : Nat
  deriving Repr

def nationalInstructionV04Source : NationalInstructionSourceVersion :=
  ⟨"R.3364","48517","4 May 2023","V04.00","24 April 2023",57,21⟩

theorem national_instruction_v04_source_metadata :
    nationalInstructionV04Source.pageCount = 57 ∧
    nationalInstructionV04Source.numberedTopics = 21 := by decide

end DomesticViolenceAct
