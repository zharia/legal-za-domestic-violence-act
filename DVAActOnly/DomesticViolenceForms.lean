namespace DomesticViolenceAct

/-!
# DVA section 1: domestic-violence form inventory

The 16-form inventory is taken from the DVA's own definition. Each constituent
form is formalised in its own Act-only module and composed through the core.
This file retains the common inventory and the physical-abuse predicate;
remaining form and definition work is tracked in the completion checklist.
-/

inductive DVASection1DomesticViolenceForm
  | physicalAbuse
  | sexualAbuse
  | emotionalVerbalPsychologicalAbuse
  | economicAbuse
  | intimidation
  | harassment
  | sexualHarassment
  | relatedPersonAbuse
  | spiritualAbuse
  | damageToProperty
  | elderAbuse
  | coerciveBehaviour
  | controllingBehaviour
  | exposingChildToDomesticViolence
  | unauthorisedEntry
  | residualConduct
  deriving DecidableEq, Repr

def dvaSection1DomesticViolenceForms :
    List DVASection1DomesticViolenceForm :=
  [ .physicalAbuse
  , .sexualAbuse
  , .emotionalVerbalPsychologicalAbuse
  , .economicAbuse
  , .intimidation
  , .harassment
  , .sexualHarassment
  , .relatedPersonAbuse
  , .spiritualAbuse
  , .damageToProperty
  , .elderAbuse
  , .coerciveBehaviour
  , .controllingBehaviour
  , .exposingChildToDomesticViolence
  , .unauthorisedEntry
  , .residualConduct ]

inductive DVASection1PhysicalAbuseMechanism
  | physicalViolence
  | threatOfPhysicalViolence
  | deprivationOfLiberty
  | threatOfDeprivationOfLiberty
  | nonConsensualHarmfulSubstanceAdministration
  | attemptedAdministration
  | threatenedAdministration
  | withholdingMedication
  | threatToWithholdMedication
  deriving DecidableEq, Repr

/-- The DVA names external statutory substance categories. Their external
definitions are not imported; these constructors retain only the categories
that the DVA text itself identifies. -/
inductive DVASection1PhysicalAbuseSubstanceClass
  | drugDefinedByReferencedDrugLegislation
  | scheduledSubstanceAffectingJudgementOrHarmful
  | harmfulChemicalOrOtherSubstance
  deriving DecidableEq, Repr

structure DVASection1PhysicalAbuseFacts where
  complainantIdentity : Nat
  mechanism : DVASection1PhysicalAbuseMechanism
  directedAtComplainant : Prop
  substanceClass : Option DVASection1PhysicalAbuseSubstanceClass
  substanceAdministrationWithoutConsent : Prop

def DVASection1PhysicalAbuseQualifies
    (f : DVASection1PhysicalAbuseFacts) : Prop :=
  f.directedAtComplainant ∧
    match f.mechanism with
    | .nonConsensualHarmfulSubstanceAdministration
    | .attemptedAdministration
    | .threatenedAdministration =>
        f.substanceAdministrationWithoutConsent ∧ f.substanceClass.isSome
    | _ => True

def DVASection1PhysicalAbuseFacts.form
    (_f : DVASection1PhysicalAbuseFacts) : DVASection1DomesticViolenceForm :=
  .physicalAbuse

def dvaSection1PhysicalAbuseMechanisms :
    List DVASection1PhysicalAbuseMechanism :=
  [ .physicalViolence
  , .threatOfPhysicalViolence
  , .deprivationOfLiberty
  , .threatOfDeprivationOfLiberty
  , .nonConsensualHarmfulSubstanceAdministration
  , .attemptedAdministration
  , .threatenedAdministration
  , .withholdingMedication
  , .threatToWithholdMedication ]

theorem dva_s1_domestic_violence_has_sixteen_forms :
    dvaSection1DomesticViolenceForms.length = 16 := by decide

theorem dva_s1_physical_abuse_has_nine_mechanisms :
    dvaSection1PhysicalAbuseMechanisms.length = 9 := by decide

theorem dva_s1_physical_abuse_is_complainant_directed
    (f : DVASection1PhysicalAbuseFacts)
    (h : DVASection1PhysicalAbuseQualifies f) :
    f.directedAtComplainant := h.1

theorem dva_s1_substance_physical_abuse_requires_nonconsent_and_qualifying_substance
    (f : DVASection1PhysicalAbuseFacts)
    (h : DVASection1PhysicalAbuseQualifies f)
    (hMechanism : f.mechanism =
      .nonConsensualHarmfulSubstanceAdministration ∨
      f.mechanism = .attemptedAdministration ∨
      f.mechanism = .threatenedAdministration) :
    f.substanceAdministrationWithoutConsent ∧ f.substanceClass.isSome := by
  cases f with
  | mk complainantIdentity mechanism directedAtComplainant substanceClass
      substanceAdministrationWithoutConsent =>
    cases mechanism <;>
      simp_all [DVASection1PhysicalAbuseQualifies]

example : DVASection1PhysicalAbuseQualifies
    { complainantIdentity := 1
      mechanism := .physicalViolence
      directedAtComplainant := True
      substanceClass := none
      substanceAdministrationWithoutConsent := False } := by
  simp [DVASection1PhysicalAbuseQualifies]

example : ¬ DVASection1PhysicalAbuseQualifies
    { complainantIdentity := 1
      mechanism := .physicalViolence
      directedAtComplainant := False
      substanceClass := none
      substanceAdministrationWithoutConsent := False } := by
  simp [DVASection1PhysicalAbuseQualifies]

example : DVASection1PhysicalAbuseQualifies
    { complainantIdentity := 1
      mechanism := .attemptedAdministration
      directedAtComplainant := True
      substanceClass := some .harmfulChemicalOrOtherSubstance
      substanceAdministrationWithoutConsent := True } := by
  simp [DVASection1PhysicalAbuseQualifies]

example : ¬ DVASection1PhysicalAbuseQualifies
    { complainantIdentity := 1
      mechanism := .attemptedAdministration
      directedAtComplainant := True
      substanceClass := none
      substanceAdministrationWithoutConsent := True } := by
  simp [DVASection1PhysicalAbuseQualifies]

end DomesticViolenceAct
