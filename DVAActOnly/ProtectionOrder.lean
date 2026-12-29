import DVAActOnly.Definitions

namespace DomesticViolenceAct

/-!
# DVA section 1(1): protection order — context-sensitive definition

A protection order is an order issued under s 5 or s 6. An interim order
issued under s 5 is included in the general use of the term, but is excluded
where s 6 uses the term "protection order". The order source and use-context
are explicit; no external court or procedure rules are imported.
-/

inductive DVASection1ProtectionOrderIssueSource
  | section5Interim
  | section6Final
  deriving DecidableEq, Repr

structure DVASection1ProtectionOrderFacts where
  orderIdentity : Nat
  issueSource : DVASection1ProtectionOrderIssueSource
  termUsedInSection6 : Prop

def DVASection1ProtectionOrderQualifies
    (f : DVASection1ProtectionOrderFacts) : Prop :=
  match f.issueSource with
  | .section5Interim => ¬ f.termUsedInSection6
  | .section6Final => True

theorem dva_s1_protection_order_general_context_includes_interim
    (f : DVASection1ProtectionOrderFacts)
    (hSource : f.issueSource = .section5Interim)
    (hGeneralContext : ¬ f.termUsedInSection6) :
    DVASection1ProtectionOrderQualifies f := by
  simp [DVASection1ProtectionOrderQualifies,hSource,hGeneralContext]

theorem dva_s1_protection_order_section6_context_excludes_interim
    (f : DVASection1ProtectionOrderFacts)
    (h : DVASection1ProtectionOrderQualifies f)
    (hSection6Context : f.termUsedInSection6) :
    f.issueSource = .section6Final := by
  cases hSource : f.issueSource with
  | section5Interim =>
      simp [DVASection1ProtectionOrderQualifies,hSource] at h
      exact False.elim (h hSection6Context)
  | section6Final =>
      rfl

/-- The s 6 use of "protection order" must identify a final s 6 order, not
an interim s 5 order. -/
structure DVASection6ProtectionOrderDefinitionLinkFacts where
  protectionOrderIdentity : Nat
  definitionFacts : DVASection1ProtectionOrderFacts

def DVASection6ProtectionOrderDefinitionLinked
    (f : DVASection6ProtectionOrderDefinitionLinkFacts) : Prop :=
  f.definitionFacts.orderIdentity = f.protectionOrderIdentity ∧
  f.definitionFacts.termUsedInSection6 ∧
  DVASection1ProtectionOrderQualifies f.definitionFacts ∧
  f.definitionFacts.issueSource = .section6Final

theorem dva_s6_protection_order_definition_binds_same_final_order
    (f : DVASection6ProtectionOrderDefinitionLinkFacts)
    (h : DVASection6ProtectionOrderDefinitionLinked f) :
    f.definitionFacts.orderIdentity = f.protectionOrderIdentity ∧
      f.definitionFacts.issueSource = .section6Final :=
  ⟨h.1,h.2.2.2⟩

example : DVASection1ProtectionOrderQualifies
    { orderIdentity := 51
      issueSource := .section5Interim
      termUsedInSection6 := False } := by
  simp [DVASection1ProtectionOrderQualifies]

example : DVASection1ProtectionOrderQualifies
    { orderIdentity := 52
      issueSource := .section6Final
      termUsedInSection6 := True } := by
  simp [DVASection1ProtectionOrderQualifies]

example : ¬ DVASection1ProtectionOrderQualifies
    { orderIdentity := 53
      issueSource := .section5Interim
      termUsedInSection6 := True } := by
  simp [DVASection1ProtectionOrderQualifies]

example : DVASection6ProtectionOrderDefinitionLinked
    { protectionOrderIdentity := 54
      definitionFacts := {
        orderIdentity := 54
        issueSource := .section6Final
        termUsedInSection6 := True } } := by
  simp [DVASection6ProtectionOrderDefinitionLinked,
    DVASection1ProtectionOrderQualifies]

example : ¬ DVASection6ProtectionOrderDefinitionLinked
    { protectionOrderIdentity := 55
      definitionFacts := {
        orderIdentity := 55
        issueSource := .section5Interim
        termUsedInSection6 := True } } := by
  simp [DVASection6ProtectionOrderDefinitionLinked,
    DVASection1ProtectionOrderQualifies]

end DomesticViolenceAct
