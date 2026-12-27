import DVAActOnly.DomesticViolenceForms

namespace DomesticViolenceAct

/-!
# DVA section 1: emotional, verbal or psychological abuse

The general statutory threshold is preserved: one of the six described
conduct types, directed towards the complainant, causing mental or
psychological harm. The eight listed examples are represented individually.
The additional general-conduct constructor preserves the non-exhaustive
word "including" in the DVA definition.
-/

inductive DVASection1EmotionalAbuseConductKind
  | degrading
  | manipulating
  | threatening
  | offensive
  | intimidating
  | humiliating
  deriving DecidableEq, Repr

def dvaSection1EmotionalAbuseConductKinds :
    List DVASection1EmotionalAbuseConductKind :=
  [ .degrading
  , .manipulating
  , .threatening
  , .offensive
  , .intimidating
  , .humiliating ]

theorem dva_s1_emotional_abuse_has_six_general_conduct_kinds :
    dvaSection1EmotionalAbuseConductKinds.length = 6 := by decide

inductive DVASection1EmotionalAbuseSeriousInvasion
  | privacy
  | liberty
  | integrity
  | security
  deriving DecidableEq, Repr

inductive DVASection1ObsessiveBehaviour
  | obsessivePossessiveness
  | jealousy
  deriving DecidableEq, Repr

inductive DVASection1EmotionalAbuseAnimalKind
  | householdPet
  | otherAnimal
  deriving DecidableEq, Repr

def dvaSection1EmotionalAbuseAnimalKinds :
    List DVASection1EmotionalAbuseAnimalKind :=
  [.householdPet,.otherAnimal]

theorem dva_s1_emotional_abuse_has_two_animal_kinds :
    dvaSection1EmotionalAbuseAnimalKinds.length = 2 := by decide

inductive DVASection1EmotionalAbuseAnimalAction
  | harm
  | threatenToHarm
  deriving DecidableEq, Repr

inductive DVASection1EmotionalAbuseDisclosureAction
  | disclose
  | threatenToDisclose
  deriving DecidableEq, Repr

inductive DVASection1EmotionalAbusePrivateInformationKind
  | sexualOrientation
  | otherPrivateInformation
  deriving DecidableEq, Repr

inductive DVASection1EmotionalAbuseThirdPartyThreat
  | deathOrInjuryOfAnotherPerson
  | damageOfAnotherPersonsProperty
  deriving DecidableEq, Repr

/-- The eight examples listed in paragraphs (a)–(h), plus a separate
constructor for other conduct satisfying the general statutory definition. -/
inductive DVASection1EmotionalAbuseIllustrativeEvidence
  | insultsRidiculeOrNameCalling
  | threatsToCauseEmotionalPain
  | obsessivePossessivenessOrJealousy
      (behaviour : Option DVASection1ObsessiveBehaviour)
      (seriousInvasion : Option DVASection1EmotionalAbuseSeriousInvasion)
  | wilfulPropertyDamageOrDestruction
      (wilful : Prop) (propertyInCloseVicinity : Prop)
  | harmOrThreatenToHarmAnimal
      (animalKind : DVASection1EmotionalAbuseAnimalKind)
      (action : DVASection1EmotionalAbuseAnimalAction)
      (animalWelfareAffectsComplainantWellbeing : Prop)
  | discloseOrThreatenDisclosureOfPrivateInformation
      (informationKind : DVASection1EmotionalAbusePrivateInformationKind)
      (action : DVASection1EmotionalAbuseDisclosureAction)
      (disclosedToOthers : Prop) (withoutComplainantConsent : Prop)
  | threatToComplainantWithDeathInjuryOrPropertyDamage
      (communicatedToComplainant : Prop)
      (threat : DVASection1EmotionalAbuseThirdPartyThreat)
  | threatsToCommitSuicideOrSelfHarm (threatMade : Prop)
  | otherConductWithinGeneralDefinition

def DVASection1EmotionalAbuseIllustrativeQualifies :
    DVASection1EmotionalAbuseIllustrativeEvidence → Prop
  | .insultsRidiculeOrNameCalling => True
  | .threatsToCauseEmotionalPain => True
  | .obsessivePossessivenessOrJealousy behaviour seriousInvasion =>
      (match behaviour with | some _ => True | none => False) ∧
      (match seriousInvasion with | some _ => True | none => False)
  | .wilfulPropertyDamageOrDestruction wilful propertyInCloseVicinity =>
      wilful ∧ propertyInCloseVicinity
  | .harmOrThreatenToHarmAnimal _ _ animalWelfareAffectsComplainantWellbeing =>
      animalWelfareAffectsComplainantWellbeing
  | .discloseOrThreatenDisclosureOfPrivateInformation
      _ _ disclosedToOthers withoutComplainantConsent =>
      disclosedToOthers ∧ withoutComplainantConsent
  | .threatToComplainantWithDeathInjuryOrPropertyDamage
      communicatedToComplainant _ =>
      communicatedToComplainant
  | .threatsToCommitSuicideOrSelfHarm threatMade =>
      threatMade
  | .otherConductWithinGeneralDefinition => True

structure DVASection1EmotionalVerbalPsychologicalAbuseFacts where
  complainantIdentity : Nat
  conductKind : DVASection1EmotionalAbuseConductKind
  conductTowardsComplainant : Prop
  causesMentalOrPsychologicalHarm : Prop
  illustrativeEvidence : DVASection1EmotionalAbuseIllustrativeEvidence

def DVASection1EmotionalVerbalPsychologicalAbuseQualifies
    (f : DVASection1EmotionalVerbalPsychologicalAbuseFacts) : Prop :=
  f.conductTowardsComplainant ∧
    f.causesMentalOrPsychologicalHarm ∧
    DVASection1EmotionalAbuseIllustrativeQualifies f.illustrativeEvidence

def DVASection1EmotionalVerbalPsychologicalAbuseFacts.form
    (_facts : DVASection1EmotionalVerbalPsychologicalAbuseFacts) :
    DVASection1DomesticViolenceForm :=
  .emotionalVerbalPsychologicalAbuse

def dvaSection1EmotionalAbuseIllustrativeExamples : List String :=
  [ "insults, ridicule or name calling"
  , "threats to cause emotional pain"
  , "obsessive possessiveness or jealousy constituting a serious invasion"
  , "wilful damage or destruction of property in close vicinity"
  , "harm or threat to harm an animal whose welfare affects complainant well-being"
  , "disclosure or threatened disclosure of sexual orientation or other private information without consent"
  , "threats to the complainant with death or injury of another person or damage of another person's property"
  , "threats to commit suicide or self-harm" ]

theorem dva_s1_emotional_abuse_has_eight_listed_examples :
    dvaSection1EmotionalAbuseIllustrativeExamples.length = 8 := by decide

theorem dva_s1_emotional_abuse_requires_direction_and_mental_or_psychological_harm
    (f : DVASection1EmotionalVerbalPsychologicalAbuseFacts)
    (h : DVASection1EmotionalVerbalPsychologicalAbuseQualifies f) :
    f.conductTowardsComplainant ∧ f.causesMentalOrPsychologicalHarm :=
  ⟨h.1,h.2.1⟩

example : DVASection1EmotionalVerbalPsychologicalAbuseQualifies
    { complainantIdentity := 1
      conductKind := .degrading
      conductTowardsComplainant := True
      causesMentalOrPsychologicalHarm := True
      illustrativeEvidence := .insultsRidiculeOrNameCalling } := by
  simp [DVASection1EmotionalVerbalPsychologicalAbuseQualifies,
    DVASection1EmotionalAbuseIllustrativeQualifies]

example : DVASection1EmotionalVerbalPsychologicalAbuseQualifies
    { complainantIdentity := 1
      conductKind := .threatening
      conductTowardsComplainant := True
      causesMentalOrPsychologicalHarm := True
      illustrativeEvidence := .threatsToCauseEmotionalPain } := by
  simp [DVASection1EmotionalVerbalPsychologicalAbuseQualifies,
    DVASection1EmotionalAbuseIllustrativeQualifies]

example : DVASection1EmotionalVerbalPsychologicalAbuseQualifies
    { complainantIdentity := 1
      conductKind := .intimidating
      conductTowardsComplainant := True
      causesMentalOrPsychologicalHarm := True
      illustrativeEvidence := .obsessivePossessivenessOrJealousy
        (some .jealousy) (some .privacy) } := by
  simp [DVASection1EmotionalVerbalPsychologicalAbuseQualifies,
    DVASection1EmotionalAbuseIllustrativeQualifies]

example : ¬ DVASection1EmotionalVerbalPsychologicalAbuseQualifies
    { complainantIdentity := 1
      conductKind := .intimidating
      conductTowardsComplainant := True
      causesMentalOrPsychologicalHarm := True
      illustrativeEvidence := .obsessivePossessivenessOrJealousy
        (some .obsessivePossessiveness) none } := by
  simp [DVASection1EmotionalVerbalPsychologicalAbuseQualifies,
    DVASection1EmotionalAbuseIllustrativeQualifies]

example : DVASection1EmotionalVerbalPsychologicalAbuseQualifies
    { complainantIdentity := 1
      conductKind := .offensive
      conductTowardsComplainant := True
      causesMentalOrPsychologicalHarm := True
      illustrativeEvidence := .wilfulPropertyDamageOrDestruction
        True True } := by
  simp [DVASection1EmotionalVerbalPsychologicalAbuseQualifies,
    DVASection1EmotionalAbuseIllustrativeQualifies]

example : ¬ DVASection1EmotionalVerbalPsychologicalAbuseQualifies
    { complainantIdentity := 1
      conductKind := .offensive
      conductTowardsComplainant := True
      causesMentalOrPsychologicalHarm := True
      illustrativeEvidence := .wilfulPropertyDamageOrDestruction
        True False } := by
  simp [DVASection1EmotionalVerbalPsychologicalAbuseQualifies,
    DVASection1EmotionalAbuseIllustrativeQualifies]

example : DVASection1EmotionalVerbalPsychologicalAbuseQualifies
    { complainantIdentity := 1
      conductKind := .threatening
      conductTowardsComplainant := True
      causesMentalOrPsychologicalHarm := True
      illustrativeEvidence := .harmOrThreatenToHarmAnimal
        .householdPet .threatenToHarm True } := by
  simp [DVASection1EmotionalVerbalPsychologicalAbuseQualifies,
    DVASection1EmotionalAbuseIllustrativeQualifies]

example : ¬ DVASection1EmotionalVerbalPsychologicalAbuseQualifies
    { complainantIdentity := 1
      conductKind := .threatening
      conductTowardsComplainant := True
      causesMentalOrPsychologicalHarm := True
      illustrativeEvidence := .harmOrThreatenToHarmAnimal
        .otherAnimal .harm False } := by
  simp [DVASection1EmotionalVerbalPsychologicalAbuseQualifies,
    DVASection1EmotionalAbuseIllustrativeQualifies]

example : DVASection1EmotionalVerbalPsychologicalAbuseQualifies
    { complainantIdentity := 1
      conductKind := .offensive
      conductTowardsComplainant := True
      causesMentalOrPsychologicalHarm := True
      illustrativeEvidence :=
        .discloseOrThreatenDisclosureOfPrivateInformation
          .sexualOrientation .threatenToDisclose True True } := by
  simp [DVASection1EmotionalVerbalPsychologicalAbuseQualifies,
    DVASection1EmotionalAbuseIllustrativeQualifies]

example : ¬ DVASection1EmotionalVerbalPsychologicalAbuseQualifies
    { complainantIdentity := 1
      conductKind := .offensive
      conductTowardsComplainant := True
      causesMentalOrPsychologicalHarm := True
      illustrativeEvidence :=
        .discloseOrThreatenDisclosureOfPrivateInformation
          .otherPrivateInformation .disclose True False } := by
  simp [DVASection1EmotionalVerbalPsychologicalAbuseQualifies,
    DVASection1EmotionalAbuseIllustrativeQualifies]

example : DVASection1EmotionalVerbalPsychologicalAbuseQualifies
    { complainantIdentity := 1
      conductKind := .threatening
      conductTowardsComplainant := True
      causesMentalOrPsychologicalHarm := True
      illustrativeEvidence :=
        .threatToComplainantWithDeathInjuryOrPropertyDamage
          True .deathOrInjuryOfAnotherPerson } := by
  simp [DVASection1EmotionalVerbalPsychologicalAbuseQualifies,
    DVASection1EmotionalAbuseIllustrativeQualifies]

example : ¬ DVASection1EmotionalVerbalPsychologicalAbuseQualifies
    { complainantIdentity := 1
      conductKind := .threatening
      conductTowardsComplainant := True
      causesMentalOrPsychologicalHarm := True
      illustrativeEvidence :=
        .threatToComplainantWithDeathInjuryOrPropertyDamage
          False .damageOfAnotherPersonsProperty } := by
  simp [DVASection1EmotionalVerbalPsychologicalAbuseQualifies,
    DVASection1EmotionalAbuseIllustrativeQualifies]

example : DVASection1EmotionalVerbalPsychologicalAbuseQualifies
    { complainantIdentity := 1
      conductKind := .threatening
      conductTowardsComplainant := True
      causesMentalOrPsychologicalHarm := True
      illustrativeEvidence := .threatsToCommitSuicideOrSelfHarm True } := by
  simp [DVASection1EmotionalVerbalPsychologicalAbuseQualifies,
    DVASection1EmotionalAbuseIllustrativeQualifies]

example : ¬ DVASection1EmotionalVerbalPsychologicalAbuseQualifies
    { complainantIdentity := 1
      conductKind := .threatening
      conductTowardsComplainant := True
      causesMentalOrPsychologicalHarm := True
      illustrativeEvidence := .threatsToCommitSuicideOrSelfHarm False } := by
  simp [DVASection1EmotionalVerbalPsychologicalAbuseQualifies,
    DVASection1EmotionalAbuseIllustrativeQualifies]

example : DVASection1EmotionalVerbalPsychologicalAbuseQualifies
    { complainantIdentity := 1
      conductKind := .manipulating
      conductTowardsComplainant := True
      causesMentalOrPsychologicalHarm := True
      illustrativeEvidence := .otherConductWithinGeneralDefinition } := by
  simp [DVASection1EmotionalVerbalPsychologicalAbuseQualifies,
    DVASection1EmotionalAbuseIllustrativeQualifies]

example : ¬ DVASection1EmotionalVerbalPsychologicalAbuseQualifies
    { complainantIdentity := 1
      conductKind := .humiliating
      conductTowardsComplainant := True
      causesMentalOrPsychologicalHarm := False
      illustrativeEvidence := .insultsRidiculeOrNameCalling } := by
  simp [DVASection1EmotionalVerbalPsychologicalAbuseQualifies,
    DVASection1EmotionalAbuseIllustrativeQualifies]

end DomesticViolenceAct
