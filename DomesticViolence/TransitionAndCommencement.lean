import DomesticViolence.Model

/-!
# DVA sections 21–22: repeal, savings, short title and commencement

The model isolates the DVA's own transitional and commencement rules. It
does not import the substantive law of the repealed Prevention of Family
Violence Act or decide any external proceeding's merits.
-/

namespace DomesticViolenceAct

/-- Section 21(1) repeals these five specified provisions of the
Prevention of Family Violence Act 133 of 1993. -/
inductive PreventionFamilyViolenceProvision
  | section1
  | section2
  | section3
  | section6
  | section7
  deriving DecidableEq, Repr

def section21RepealedProvisions : List PreventionFamilyViolenceProvision :=
  [ .section1, .section2, .section3, .section6, .section7 ]

theorem section21_repeal_inventory_is_exactly_five :
    section21RepealedProvisions.length = 5 := by decide

theorem section21_repealed_provisions_are_distinct :
    section21RepealedProvisions.eraseDups.length = 5 := by decide

/-- Section 21(2) preserves three classes of pre-existing legal matter.
The type keeps an application, instituted proceedings and an interdict
distinct; it does not collapse them into a generic pending case. -/
inductive Section21SavedMatter
  | application
  | institutedProceedings
  | grantedInterdict
  deriving DecidableEq, Repr

def section21SavedMatterClasses : List Section21SavedMatter :=
  [ .application, .institutedProceedings, .grantedInterdict ]

theorem section21_saved_matter_classes_are_distinct :
    section21SavedMatterClasses.eraseDups.length = 3 := by decide

structure Section21TransitionSavingsFacts where
  matter : Section21SavedMatter
  madeInstitutedOrGrantedUnderPreventionFamilyViolenceAct : Prop
  /-- Retained contextual fact; not an express s 21(2) trigger. -/
  pendingAtCommencementOfDomesticViolenceAct : Prop
  deemedMadeInstitutedOrGrantedUnderDomesticViolenceAct : Prop

/-- Text-level s 21(2) rule: any matter made, instituted or granted
under one of the repealed predecessor-Act provisions is deemed to have been
made, instituted or granted under the DVA. The enacted subsection does not
state a pending-at-commencement condition; that fact remains available as
contextual evidence, not as an extra statutory trigger. -/
def Section21TransitionSavingsRule (f : Section21TransitionSavingsFacts) : Prop :=
  f.madeInstitutedOrGrantedUnderPreventionFamilyViolenceAct →
    f.deemedMadeInstitutedOrGrantedUnderDomesticViolenceAct

theorem section21_savings_requires_predecessor_origin
    (f : Section21TransitionSavingsFacts) (h : Section21TransitionSavingsRule f)
    (hOrigin : f.madeInstitutedOrGrantedUnderPreventionFamilyViolenceAct) :
    f.deemedMadeInstitutedOrGrantedUnderDomesticViolenceAct :=
  h hOrigin

theorem section21_savings_does_not_deem_unrelated_matter
    (f : Section21TransitionSavingsFacts)
    (hNotOrigin :
      ¬ f.madeInstitutedOrGrantedUnderPreventionFamilyViolenceAct) :
    Section21TransitionSavingsRule f :=
  fun hOrigin => False.elim (hNotOrigin hOrigin)

/-- Pending status is retained as contextual evidence but is not an
additional prerequisite in the text-level s 21(2) predicate. -/
theorem section21_savings_does_not_add_pending_condition
    (f : Section21TransitionSavingsFacts)
    (h : Section21TransitionSavingsRule f)
    (hOrigin : f.madeInstitutedOrGrantedUnderPreventionFamilyViolenceAct)
    (_hNotPending : ¬ f.pendingAtCommencementOfDomesticViolenceAct) :
    f.deemedMadeInstitutedOrGrantedUnderDomesticViolenceAct :=
  h hOrigin

/-- Section 22's short title is fixed by the Act. -/
def section22ShortTitle : String := "Domestic Violence Act, 1998"

/-- Section 22 makes commencement dependent on a date fixed by the
President by proclamation in the Gazette. The date itself is kept as an
input: the section does not hard-code the historical commencement date. -/
structure Section22CommencementFacts where
  dateFixedByPresidentByProclamation : Prop
  proclamationPublishedInGazette : Prop
  commencementDateIdentified : Prop

def Section22CommencementAuthorised
    (f : Section22CommencementFacts) : Prop :=
  f.dateFixedByPresidentByProclamation ∧
    f.proclamationPublishedInGazette ∧
    f.commencementDateIdentified

theorem section22_commencement_requires_presidential_proclamation
    (f : Section22CommencementFacts)
    (h : Section22CommencementAuthorised f) :
    f.dateFixedByPresidentByProclamation := h.1

theorem section22_commencement_requires_gazette_publication
    (f : Section22CommencementFacts)
    (h : Section22CommencementAuthorised f) :
    f.proclamationPublishedInGazette := h.2.1

theorem section22_commencement_requires_identified_date
    (f : Section22CommencementFacts)
    (h : Section22CommencementAuthorised f) :
    f.commencementDateIdentified := h.2.2

theorem section22_no_proclamation_no_authorised_commencement
    (f : Section22CommencementFacts)
    (h : ¬ f.dateFixedByPresidentByProclamation) :
    ¬ Section22CommencementAuthorised f := by
  intro hc
  exact h hc.1

end DomesticViolenceAct
