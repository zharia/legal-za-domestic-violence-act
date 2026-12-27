namespace DomesticViolenceAct

/-!
# DVA section 1: domestic-violence form inventory and physical abuse

The 16-form inventory is taken from the DVA's own definition. This module
currently gives a full constituent predicate for physical abuse. Other
constituent forms remain separately tracked as outstanding rather than being
treated as satisfied by an opaque umbrella Boolean.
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

def DVASection1PhysicalAbuseRequiresSubstanceConsent
    (mechanism : DVASection1PhysicalAbuseMechanism) : Prop :=
  mechanism = .nonConsensualHarmfulSubstanceAdministration ∨
    mechanism = .attemptedAdministration ∨
    mechanism = .threatenedAdministration

def DVASection1PhysicalAbuseQualifies
    (f : DVASection1PhysicalAbuseFacts) : Prop :=
  f.directedAtComplainant ∧
    (DVASection1PhysicalAbuseRequiresSubstanceConsent f.mechanism →
      f.substanceAdministrationWithoutConsent ∧ f.substanceClass.isSome)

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
    (hMechanism : DVASection1PhysicalAbuseRequiresSubstanceConsent f.mechanism) :
    f.substanceAdministrationWithoutConsent ∧ f.substanceClass.isSome :=
  h.2 hMechanism

example : DVASection1PhysicalAbuseQualifies
    { complainantIdentity := 1
      mechanism := .physicalViolence
      directedAtComplainant := True
      substanceClass := none
      substanceAdministrationWithoutConsent := False } := by
  unfold DVASection1PhysicalAbuseQualifies DVASection1PhysicalAbuseRequiresSubstanceConsent
  decide

example : ¬ DVASection1PhysicalAbuseQualifies
    { complainantIdentity := 1
      mechanism := .physicalViolence
      directedAtComplainant := False
      substanceClass := none
      substanceAdministrationWithoutConsent := False } := by
  unfold DVASection1PhysicalAbuseQualifies DVASection1PhysicalAbuseRequiresSubstanceConsent
  decide

example : DVASection1PhysicalAbuseQualifies
    { complainantIdentity := 1
      mechanism := .attemptedAdministration
      directedAtComplainant := True
      substanceClass := some .harmfulChemicalOrOtherSubstance
      substanceAdministrationWithoutConsent := True } := by
  unfold DVASection1PhysicalAbuseQualifies DVASection1PhysicalAbuseRequiresSubstanceConsent
  decide

example : ¬ DVASection1PhysicalAbuseQualifies
    { complainantIdentity := 1
      mechanism := .attemptedAdministration
      directedAtComplainant := True
      substanceClass := none
      substanceAdministrationWithoutConsent := True } := by
  unfold DVASection1PhysicalAbuseQualifies DVASection1PhysicalAbuseRequiresSubstanceConsent
  decide

end DomesticViolenceAct
