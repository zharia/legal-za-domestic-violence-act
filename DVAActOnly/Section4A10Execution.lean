import DVAActOnly.Section4A7MonitoringDirections

namespace DomesticViolenceAct

/-!
# DVA section 4A(10): prescribed execution of visit and entry terms

Subsection (10) applies expressly to monitoring directions under subsection
(7)(b) and (c). It does not extend this execution rule to the electronic
contact direction under paragraph (a). The prescribed manner remains opaque.
-/

structure DVASection4A10ExecutionFacts where
  directionFacts : DVASection4A7DirectionFacts
  noticeIdentity : Nat
  assignedMemberIdentity : Nat
  executingMemberIdentity : Nat
  executedAction : DVASection4A7MonitoringActionFacts
  executionOccurs : Prop
  /-- Identity of the s 4A(10) execution event. -/
  executionEventIdentity : Nat := 0
  executionInPrescribedManner : Prop

def DVASection4A10ExecutionCompliant
    (f : DVASection4A10ExecutionFacts) : Prop :=
  DVASection4A7DirectionCompliant f.directionFacts ∧
  f.noticeIdentity = f.directionFacts.noticeIdentity ∧
  f.assignedMemberIdentity = f.directionFacts.memberIdentity ∧
  f.executingMemberIdentity = f.assignedMemberIdentity ∧
  f.executedAction ∈ f.directionFacts.actions ∧
  f.executedAction.noticeIdentity = f.noticeIdentity ∧
  f.executedAction.memberIdentity = f.executingMemberIdentity ∧
  (f.executedAction.kind = .jointResidenceVisit ∨
    f.executedAction.kind = .conditionalPrivateEntry) ∧
  (f.executionOccurs →
    (0 < f.executionEventIdentity ∧ f.executionInPrescribedManner))

theorem dva_s4a_10_execution_uses_same_notice_and_assigned_member
    (f : DVASection4A10ExecutionFacts)
    (h : DVASection4A10ExecutionCompliant f) :
    f.noticeIdentity = f.directionFacts.noticeIdentity ∧
      f.assignedMemberIdentity = f.directionFacts.memberIdentity ∧
      f.executingMemberIdentity = f.assignedMemberIdentity :=
  ⟨h.2.1,h.2.2.1,h.2.2.2.1⟩

theorem dva_s4a_10_execution_is_limited_to_visit_or_entry_directions
    (f : DVASection4A10ExecutionFacts)
    (h : DVASection4A10ExecutionCompliant f) :
    f.executedAction.kind = .jointResidenceVisit ∨
      f.executedAction.kind = .conditionalPrivateEntry :=
  h.2.2.2.2.2.2.2.1

theorem dva_s4a_10_executed_notice_must_follow_prescribed_manner
    (f : DVASection4A10ExecutionFacts)
    (h : DVASection4A10ExecutionCompliant f)
    (hExecuted : f.executionOccurs) :
    f.executionInPrescribedManner :=
  (h.2.2.2.2.2.2.2.2 hExecuted).2


theorem dva_s4a_10_actual_execution_requires_positive_event_identity
    (f : DVASection4A10ExecutionFacts)
    (h : DVASection4A10ExecutionCompliant f)
    (hExecuted : f.executionOccurs) :
    0 < f.executionEventIdentity :=
  (h.2.2.2.2.2.2.2.2 hExecuted).1

theorem dva_s4a_10_rejects_zero_execution_event_identity
    (f : DVASection4A10ExecutionFacts)
    (hExecuted : f.executionOccurs)
    (hZero : f.executionEventIdentity = 0) :
    ¬ DVASection4A10ExecutionCompliant f := by
  intro h
  have hPositive :=
    dva_s4a_10_actual_execution_requires_positive_event_identity f h hExecuted
  rw [hZero] at hPositive
  exact Nat.lt_irrefl 0 hPositive

theorem dva_s4a_10_actual_execution_requires_prescribed_manner
    (f : DVASection4A10ExecutionFacts)
    (h : DVASection4A10ExecutionCompliant f)
    (hExecuted : f.executionOccurs) :
    f.executionInPrescribedManner :=
  (h.2.2.2.2.2.2.2.2 hExecuted).2

/-- An electronic-contact-only direction is not an execution route governed
by subsection (10). -/
example (f : DVASection4A10ExecutionFacts)
    (h : DVASection4A10ExecutionCompliant f)
    (hElectronic : f.executedAction.kind = .electronicContact) :
    False := by
  have hAllowed := dva_s4a_10_execution_is_limited_to_visit_or_entry_directions f h
  cases hAllowed with
  | inl hVisit => cases hElectronic.symm.trans hVisit
  | inr hEntry => cases hElectronic.symm.trans hEntry

end DomesticViolenceAct
