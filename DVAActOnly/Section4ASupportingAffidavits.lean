import DVAActOnly.Section4AApplicationWindow

namespace DomesticViolenceAct

/-!
# DVA section 4A(3): optional supporting affidavits

Supporting affidavits by persons with knowledge of the matter may accompany
the monitoring-notice application. The subsection is permissive: it does not
make an affidavit a precondition to every application. Each affidavit that
does accompany the application must be linked to that same application and
its affiant must have knowledge of the matter concerned.
-/

structure DVASection4ASupportingAffidavitFacts where
  applicationIdentity : Nat
  affidavitIdentity : Nat
  affiantIdentity : Nat
  affiantHasKnowledgeOfMatter : Prop
  affidavitAccompaniesApplication : Prop

structure DVASection4ASupportingAffidavitsFacts where
  applicationIdentity : Nat
  applicationMade : Prop
  affidavits : List DVASection4ASupportingAffidavitFacts

def DVASection4ASupportingAffidavitsCompliant
    (f : DVASection4ASupportingAffidavitsFacts) : Prop :=
  f.applicationMade ∧
  (∀ affidavit ∈ f.affidavits,
    affidavit.applicationIdentity = f.applicationIdentity ∧
    (affidavit.affidavitAccompaniesApplication →
      affidavit.affiantHasKnowledgeOfMatter)) ∧
  (f.affidavits.map (fun a => a.affidavitIdentity)).Nodup

theorem dva_s4a_3_supporting_affidavits_are_optional
    (applicationIdentity : Nat) :
    DVASection4ASupportingAffidavitsCompliant
      { applicationIdentity := applicationIdentity
        applicationMade := True
        affidavits := [] } := by
  simp [DVASection4ASupportingAffidavitsCompliant]

theorem dva_s4a_3_accompanying_affidavit_requires_same_application_and_knowledge
    (f : DVASection4ASupportingAffidavitsFacts)
    (h : DVASection4ASupportingAffidavitsCompliant f)
    (affidavit : DVASection4ASupportingAffidavitFacts)
    (hMember : affidavit ∈ f.affidavits)
    (hAccompanies : affidavit.affidavitAccompaniesApplication) :
    affidavit.applicationIdentity = f.applicationIdentity ∧
      affidavit.affiantHasKnowledgeOfMatter := by
  exact ⟨(h.2.1 affidavit hMember).1,
    (h.2.1 affidavit hMember).2 hAccompanies⟩

theorem dva_s4a_3_affidavit_identities_are_unique
    (f : DVASection4ASupportingAffidavitsFacts)
    (h : DVASection4ASupportingAffidavitsCompliant f) :
    (f.affidavits.map (fun a => a.affidavitIdentity)).Nodup :=
  h.2.2

/-- An accompanying affidavit without knowledge of the matter is rejected. -/
example (applicationIdentity : Nat) :
    ¬ DVASection4ASupportingAffidavitsCompliant
      { applicationIdentity := applicationIdentity
        applicationMade := True
        affidavits := [{
          applicationIdentity := applicationIdentity
          affidavitIdentity := 2
          affiantIdentity := 3
          affiantHasKnowledgeOfMatter := False
          affidavitAccompaniesApplication := True }] } := by
  simp [DVASection4ASupportingAffidavitsCompliant]

/-- An affidavit attached to another application cannot be borrowed into this
application's evidential packet. -/
example (applicationIdentity : Nat) :
    ¬ DVASection4ASupportingAffidavitsCompliant
      { applicationIdentity := applicationIdentity
        applicationMade := True
        affidavits := [{
          applicationIdentity := applicationIdentity + 1
          affidavitIdentity := 2
          affiantIdentity := 3
          affiantHasKnowledgeOfMatter := True
          affidavitAccompaniesApplication := True }] } := by
  simp [DVASection4ASupportingAffidavitsCompliant]

end DomesticViolenceAct
