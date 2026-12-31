import DVAActOnly.DomesticViolenceForms

namespace DomesticViolenceAct

/-!
# DVA section 1(1): emotional, verbal or psychological abuse

The principal definition requires degrading, manipulating, threatening,
offensive, intimidating or humiliating conduct that causes mental or
psychological harm. The statutory examples are inclusive, not exhaustive:
they may evidence the conduct, but no listed example is a mandatory gateway.
-/

inductive DVASection1EmotionalAbuseConductKind
  | degrading
  | manipulating
  | threatening
  | offensive
  | intimidating
  | humiliating
  deriving DecidableEq, Repr

/-- The eight illustrative examples in the DVA definition. Each constructor
retains the subject and the qualifier attached to that particular example. -/
inductive DVASection1EmotionalAbuseAnimalKind
  | householdPet
  | otherAnimal
  deriving DecidableEq, Repr

def dvaSection1EmotionalAbuseAnimalKinds :
    List DVASection1EmotionalAbuseAnimalKind :=
  [.householdPet,.otherAnimal]

theorem dva_s1_emotional_abuse_has_two_animal_kinds :
    dvaSection1EmotionalAbuseAnimalKinds.length = 2 := by decide

inductive DVASection1EmotionalAbuseIllustration
  | insultsRidiculeOrNameCalling (subject : Nat) (conductOccurs : Prop)
  | threatsToCauseEmotionalPain (subject : Nat) (threatOccurs : Prop)
  | obsessivePossessivenessOrJealousy (subject : Nat)
      (possessiveOrJealousConduct : Prop)
      (constitutesSeriousInvasionOfPrivacyLibertyIntegrityOrSecurity : Prop)
  | wilfulPropertyDamageInCloseVicinity (subject : Nat)
      (wilfulDamageOrDestruction : Prop)
      (propertyInCloseVicinityOfSubject : Nat)
  | harmOrThreatToAnimal (subject : Nat)
      (animalKind : DVASection1EmotionalAbuseAnimalKind)
      (harmOrThreatOccurs : Prop)
      (animalWelfareAffectsSubject : Nat)
  | nonConsensualDisclosureOfPrivateInformation (subject : Nat)
      (disclosureOrThreatenedDisclosure : Prop)
      (disclosedToOthers : Prop)
      (noConsent : Prop)
      (informationIsSexualOrientationOrOtherPrivateInformation : Prop)
  | threatAgainstAnotherPersonOrTheirProperty (subject : Nat)
      (threatOccurs : Prop)
      (threatConcernsDeathOrInjuryOfAnotherOrDamageToTheirProperty : Prop)
  | threatOfSuicideOrSelfHarm (subject : Nat) (threatOccurs : Prop)

def DVASection1EmotionalAbuseIllustrationQualifies
    (complainant : Nat)
    (illustration : DVASection1EmotionalAbuseIllustration) : Prop :=
  match illustration with
  | .insultsRidiculeOrNameCalling subject conduct =>
      subject = complainant ∧ conduct
  | .threatsToCauseEmotionalPain subject threat =>
      subject = complainant ∧ threat
  | .obsessivePossessivenessOrJealousy subject conduct seriousInvasion =>
      subject = complainant ∧ conduct ∧ seriousInvasion
  | .wilfulPropertyDamageInCloseVicinity subject damage propertyVicinity =>
      subject = complainant ∧ damage ∧ propertyVicinity = complainant
  | .harmOrThreatToAnimal subject _ harmOrThreat animalWelfareAffects =>
      subject = complainant ∧ harmOrThreat ∧ animalWelfareAffects = complainant
  | .nonConsensualDisclosureOfPrivateInformation subject disclosure toOthers noConsent privateInformation =>
      subject = complainant ∧ disclosure ∧ toOthers ∧ noConsent ∧ privateInformation
  | .threatAgainstAnotherPersonOrTheirProperty subject threat specifiedTarget =>
      subject = complainant ∧ threat ∧ specifiedTarget
  | .threatOfSuicideOrSelfHarm subject threat =>
      subject = complainant ∧ threat

def dvaSection1EmotionalAbuseConductKinds :
    List DVASection1EmotionalAbuseConductKind :=
  [ .degrading
  , .manipulating
  , .threatening
  , .offensive
  , .intimidating
  , .humiliating ]

def dvaSection1EmotionalAbuseIllustrations : List String :=
  [ "insults, ridicule or name-calling"
  , "threats to cause emotional pain"
  , "obsessive possessiveness or jealousy constituting a serious invasion"
  , "wilful damage or destruction of property in the complainant's close vicinity"
  , "harm or threat of harm to an animal whose welfare affects the complainant"
  , "non-consensual disclosure or threatened disclosure of private information"
  , "threats against another person or their property"
  , "threats of suicide or self-harm" ]

structure DVASection1EmotionalAbuseFacts where
  complainantIdentity : Nat
  conductKind : DVASection1EmotionalAbuseConductKind
  conductTowardsComplainant : Prop
  causesMentalOrPsychologicalHarm : Prop
  illustrativeEvidence : Option DVASection1EmotionalAbuseIllustration := none

def DVASection1EmotionalAbuseQualifies
    (f : DVASection1EmotionalAbuseFacts) : Prop :=
  f.conductTowardsComplainant ∧
    f.causesMentalOrPsychologicalHarm

/-- Optional illustration data is checked for identity/qualifier consistency,
but it is not a substantive gateway to the DVA definition. -/
def DVASection1EmotionalAbuseIllustrationConsistent
    (f : DVASection1EmotionalAbuseFacts) : Prop :=
  match f.illustrativeEvidence with
  | none => True
  | some illustration =>
      DVASection1EmotionalAbuseIllustrationQualifies
        f.complainantIdentity illustration

def DVASection1EmotionalAbuseEvidenceWellFormed
    (f : DVASection1EmotionalAbuseFacts) : Prop :=
  DVASection1EmotionalAbuseQualifies f ∧
    DVASection1EmotionalAbuseIllustrationConsistent f

def DVASection1EmotionalAbuseFacts.form
    (_facts : DVASection1EmotionalAbuseFacts) :
    DVASection1DomesticViolenceForm :=
  .emotionalVerbalPsychologicalAbuse

def dvaSection1EmotionalAbuseIllustrativeExamples : List String :=
  dvaSection1EmotionalAbuseIllustrations

theorem dva_s1_emotional_abuse_has_six_conduct_kinds :
    dvaSection1EmotionalAbuseConductKinds.length = 6 := by decide

theorem dva_s1_emotional_abuse_has_eight_inclusive_illustrations :
    dvaSection1EmotionalAbuseIllustrations.length = 8 := by decide

theorem dva_s1_emotional_abuse_has_six_general_conduct_kinds :
    dvaSection1EmotionalAbuseConductKinds.length = 6 :=
  dva_s1_emotional_abuse_has_six_conduct_kinds

theorem dva_s1_emotional_abuse_has_eight_listed_examples :
    dvaSection1EmotionalAbuseIllustrativeExamples.length = 8 :=
  dva_s1_emotional_abuse_has_eight_inclusive_illustrations

theorem dva_s1_emotional_abuse_requires_direction_and_mental_or_psychological_harm
    (f : DVASection1EmotionalAbuseFacts)
    (h : DVASection1EmotionalAbuseQualifies f) :
    f.conductTowardsComplainant ∧ f.causesMentalOrPsychologicalHarm :=
  h

theorem dva_s1_emotional_abuse_requires_mental_or_psychological_harm
    (f : DVASection1EmotionalAbuseFacts)
    (h : DVASection1EmotionalAbuseQualifies f) :
    f.causesMentalOrPsychologicalHarm :=
  h.2

theorem dva_s1_emotional_abuse_does_not_require_a_listed_illustration
    (f : DVASection1EmotionalAbuseFacts)
    (hTowards : f.conductTowardsComplainant)
    (hHarm : f.causesMentalOrPsychologicalHarm) :
    DVASection1EmotionalAbuseQualifies
      { f with illustrativeEvidence := none } := by
  simp [DVASection1EmotionalAbuseQualifies,hTowards,hHarm]

def DVASection1EmotionalAbuseIllustrationSubject :
    DVASection1EmotionalAbuseIllustration → Nat
  | .insultsRidiculeOrNameCalling subject _ => subject
  | .threatsToCauseEmotionalPain subject _ => subject
  | .obsessivePossessivenessOrJealousy subject _ _ => subject
  | .wilfulPropertyDamageInCloseVicinity subject _ _ => subject
  | .harmOrThreatToAnimal subject _ _ _ => subject
  | .nonConsensualDisclosureOfPrivateInformation subject _ _ _ _ => subject
  | .threatAgainstAnotherPersonOrTheirProperty subject _ _ => subject
  | .threatOfSuicideOrSelfHarm subject _ => subject

theorem dva_s1_emotional_abuse_illustration_must_concern_complainant
    (complainant : Nat)
    (illustration : DVASection1EmotionalAbuseIllustration)
    (h : DVASection1EmotionalAbuseIllustrationQualifies complainant illustration) :
    DVASection1EmotionalAbuseIllustrationSubject illustration = complainant := by
  cases illustration <;>
    simp_all [DVASection1EmotionalAbuseIllustrationQualifies,
      DVASection1EmotionalAbuseIllustrationSubject]

example : DVASection1EmotionalAbuseQualifies
    { complainantIdentity := 1
      conductKind := .degrading
      conductTowardsComplainant := True
      causesMentalOrPsychologicalHarm := True
      illustrativeEvidence := none } := by
  simp [DVASection1EmotionalAbuseQualifies]

example : ¬ DVASection1EmotionalAbuseQualifies
    { complainantIdentity := 1
      conductKind := .degrading
      conductTowardsComplainant := True
      causesMentalOrPsychologicalHarm := False
      illustrativeEvidence := none } := by
  simp [DVASection1EmotionalAbuseQualifies]

example : ¬ DVASection1EmotionalAbuseQualifies
    { complainantIdentity := 1
      conductKind := .manipulating
      conductTowardsComplainant := False
      causesMentalOrPsychologicalHarm := True
      illustrativeEvidence := none } := by
  simp [DVASection1EmotionalAbuseQualifies]

example : DVASection1EmotionalAbuseQualifies
    { complainantIdentity := 1
      conductKind := .humiliating
      conductTowardsComplainant := True
      causesMentalOrPsychologicalHarm := True
      illustrativeEvidence := some
        (.insultsRidiculeOrNameCalling 1 True) } := by
  simp [DVASection1EmotionalAbuseQualifies,
    DVASection1EmotionalAbuseIllustrationQualifies]

example : ¬ DVASection1EmotionalAbuseIllustrationConsistent
    { complainantIdentity := 1
      conductKind := .humiliating
      conductTowardsComplainant := True
      causesMentalOrPsychologicalHarm := True
      illustrativeEvidence := some
        (.insultsRidiculeOrNameCalling 2 True) } := by
  simp [DVASection1EmotionalAbuseIllustrationConsistent,
    DVASection1EmotionalAbuseIllustrationQualifies]


example : DVASection1EmotionalAbuseIllustrationQualifies 1
    (.threatsToCauseEmotionalPain 1 True) := by
  unfold DVASection1EmotionalAbuseIllustrationQualifies
  decide

example : ¬ DVASection1EmotionalAbuseIllustrationQualifies 1
    (.threatsToCauseEmotionalPain 1 False) := by
  unfold DVASection1EmotionalAbuseIllustrationQualifies
  decide


example : DVASection1EmotionalAbuseQualifies
    { complainantIdentity := 1
      conductKind := .humiliating
      conductTowardsComplainant := True
      causesMentalOrPsychologicalHarm := True
      illustrativeEvidence := some
        (.insultsRidiculeOrNameCalling 2 True) } := by
  simp [DVASection1EmotionalAbuseQualifies]

example : DVASection1EmotionalAbuseIllustrationQualifies 1
    (.obsessivePossessivenessOrJealousy 1 True True) := by
  unfold DVASection1EmotionalAbuseIllustrationQualifies
  decide

example : ¬ DVASection1EmotionalAbuseIllustrationQualifies 1
    (.obsessivePossessivenessOrJealousy 1 True False) := by
  unfold DVASection1EmotionalAbuseIllustrationQualifies
  decide

example : DVASection1EmotionalAbuseIllustrationQualifies 1
    (.wilfulPropertyDamageInCloseVicinity 1 True 1) := by
  unfold DVASection1EmotionalAbuseIllustrationQualifies
  decide

example : ¬ DVASection1EmotionalAbuseIllustrationQualifies 1
    (.wilfulPropertyDamageInCloseVicinity 1 True 2) := by
  unfold DVASection1EmotionalAbuseIllustrationQualifies
  decide

example : DVASection1EmotionalAbuseIllustrationQualifies 1
    (.harmOrThreatToAnimal 1 .householdPet True 1) := by
  unfold DVASection1EmotionalAbuseIllustrationQualifies
  decide

example : ¬ DVASection1EmotionalAbuseIllustrationQualifies 1
    (.harmOrThreatToAnimal 1 .otherAnimal True 2) := by
  unfold DVASection1EmotionalAbuseIllustrationQualifies
  decide

example : DVASection1EmotionalAbuseIllustrationQualifies 1
    (.nonConsensualDisclosureOfPrivateInformation 1 True True True True) := by
  unfold DVASection1EmotionalAbuseIllustrationQualifies
  decide

example : ¬ DVASection1EmotionalAbuseIllustrationQualifies 1
    (.nonConsensualDisclosureOfPrivateInformation 1 True True False True) := by
  unfold DVASection1EmotionalAbuseIllustrationQualifies
  decide


example : ¬ DVASection1EmotionalAbuseIllustrationQualifies 1
    (.nonConsensualDisclosureOfPrivateInformation 1 True False True True) := by
  unfold DVASection1EmotionalAbuseIllustrationQualifies
  decide

example : DVASection1EmotionalAbuseIllustrationQualifies 1
    (.threatAgainstAnotherPersonOrTheirProperty 1 True True) := by
  unfold DVASection1EmotionalAbuseIllustrationQualifies
  decide

example : ¬ DVASection1EmotionalAbuseIllustrationQualifies 1
    (.threatAgainstAnotherPersonOrTheirProperty 1 True False) := by
  unfold DVASection1EmotionalAbuseIllustrationQualifies
  decide

example : DVASection1EmotionalAbuseIllustrationQualifies 1
    (.threatOfSuicideOrSelfHarm 1 True) := by
  unfold DVASection1EmotionalAbuseIllustrationQualifies
  decide

end DomesticViolenceAct
