import DVAActOnly.DomesticViolenceForms
import DVAActOnly.ElectronicCommunication

namespace DomesticViolenceAct

/-!
# DVA section 1: intimidation

The DVA's four statutory paragraphs are represented as eight concrete routes.
The target of violence/property damage may be the complainant or another person.
Every route requires the intent to compel the complainant to do or refrain from
doing an act that the complainant has a lawful right to do or refrain from.
The electronic-communication/fear conditions apply only to paragraph (d).
-/

inductive DVASection1IntimidationElectronicThreatMode
  | conveyingThreat
  | causingComplainantToReceiveThreat
  deriving DecidableEq, Repr

inductive DVASection1IntimidationCompelledChoice
  | abstainFromSomethingComplainantHasLawfulRightToDo
  | doSomethingComplainantHasLawfulRightToAbstainFrom
  deriving DecidableEq, Repr

def dvaSection1IntimidationElectronicThreatModes :
    List DVASection1IntimidationElectronicThreatMode :=
  [.conveyingThreat,.causingComplainantToReceiveThreat]

def dvaSection1IntimidationCompelledChoices :
    List DVASection1IntimidationCompelledChoice :=
  [ .abstainFromSomethingComplainantHasLawfulRightToDo
  , .doSomethingComplainantHasLawfulRightToAbstainFrom ]

theorem dva_s1_intimidation_has_two_electronic_threat_modes :
    dvaSection1IntimidationElectronicThreatModes.length = 2 := by decide

theorem dva_s1_intimidation_has_two_compelled_choices :
    dvaSection1IntimidationCompelledChoices.length = 2 := by decide

inductive DVASection1IntimidationRoute
  | physicalViolence (targetIdentity : Nat) (violenceOccurs : Prop)
  | propertyDamage (propertyOwnerIdentity : Nat) (damageOccurs : Prop)
  | threatOfPhysicalViolence (targetIdentity : Nat) (threatOccurs : Prop)
  | threatOfPropertyDamage (propertyOwnerIdentity : Nat) (threatOccurs : Prop)
  | deprivationOfLiberty (targetIdentity : Nat) (deprivationOccurs : Prop)
  | threatOfLibertyDeprivation (targetIdentity : Nat) (threatOccurs : Prop)
  | electronicThreatOfPhysicalViolence
      (targetIdentity : Nat) (mode : DVASection1IntimidationElectronicThreatMode)
      (conveyedElectronically : Prop) (inducesFearInComplainant : Prop)
  | electronicThreatOfPropertyDamage
      (propertyOwnerIdentity : Nat) (mode : DVASection1IntimidationElectronicThreatMode)
      (conveyedElectronically : Prop) (inducesFearInComplainant : Prop)
  deriving Repr

inductive DVASection1IntimidationParagraph
  | actualViolenceOrPropertyDamage
  | threatOfViolenceOrPropertyDamage
  | libertyDeprivationOrThreat
  | electronicThreatInducingFear
  deriving DecidableEq, Repr

def DVASection1IntimidationRouteParagraph :
    DVASection1IntimidationRoute → DVASection1IntimidationParagraph
  | .physicalViolence _ _ => .actualViolenceOrPropertyDamage
  | .propertyDamage _ _ => .actualViolenceOrPropertyDamage
  | .threatOfPhysicalViolence _ _ => .threatOfViolenceOrPropertyDamage
  | .threatOfPropertyDamage _ _ => .threatOfViolenceOrPropertyDamage
  | .deprivationOfLiberty _ _ => .libertyDeprivationOrThreat
  | .threatOfLibertyDeprivation _ _ => .libertyDeprivationOrThreat
  | .electronicThreatOfPhysicalViolence _ _ _ _ => .electronicThreatInducingFear
  | .electronicThreatOfPropertyDamage _ _ _ _ => .electronicThreatInducingFear

def DVASection1IntimidationRouteQualifies
    (route : DVASection1IntimidationRoute) : Prop :=
  match route with
  | .physicalViolence _ violence => violence
  | .propertyDamage _ damage => damage
  | .threatOfPhysicalViolence _ threat => threat
  | .threatOfPropertyDamage _ threat => threat
  | .deprivationOfLiberty _ deprivation => deprivation
  | .threatOfLibertyDeprivation _ threat => threat
  | .electronicThreatOfPhysicalViolence _ _ electronic fear =>
      electronic ∧ fear
  | .electronicThreatOfPropertyDamage _ _ electronic fear =>
      electronic ∧ fear

structure DVASection1IntimidationFacts where
  complainantIdentity : Nat
  route : DVASection1IntimidationRoute
  intentToCompelComplainantToDoOrAbstainFromLawfulAct : Prop
  compelledChoice : DVASection1IntimidationCompelledChoice
  lawfulRightForCompelledChoice : Prop
  /-- Typed section 1 electronic communication for paragraph (d) routes. -/
  electronicCommunicationEvidence : Option DVASection1ElectronicCommunicationFacts := none
  /-- Required only where the selected mode is causing the complainant to
  receive the electronic threat. -/
  electronicCommunicationReceivedByComplainant : Prop := False

@[simp] def DVASection1IntimidationElectronicEvidenceQualifies
    (f : DVASection1IntimidationFacts) : Prop :=
  match f.route with
  | .electronicThreatOfPhysicalViolence _ mode _ _ =>
      ∃ communicationFacts,
        f.electronicCommunicationEvidence = some communicationFacts ∧
        DVASection1ElectronicCommunicationQualifies communicationFacts ∧
        (mode = .conveyingThreat ∨ f.electronicCommunicationReceivedByComplainant)
  | .electronicThreatOfPropertyDamage _ mode _ _ =>
      ∃ communicationFacts,
        f.electronicCommunicationEvidence = some communicationFacts ∧
        DVASection1ElectronicCommunicationQualifies communicationFacts ∧
        (mode = .conveyingThreat ∨ f.electronicCommunicationReceivedByComplainant)
  | _ => True

def DVASection1IntimidationQualifies
    (f : DVASection1IntimidationFacts) : Prop :=
  DVASection1IntimidationRouteQualifies f.route ∧
    DVASection1IntimidationElectronicEvidenceQualifies f ∧
    f.intentToCompelComplainantToDoOrAbstainFromLawfulAct ∧
    f.lawfulRightForCompelledChoice

def dvaSection1IntimidationParagraphs :
    List DVASection1IntimidationParagraph :=
  [ .actualViolenceOrPropertyDamage
  , .threatOfViolenceOrPropertyDamage
  , .libertyDeprivationOrThreat
  , .electronicThreatInducingFear ]

def dvaSection1IntimidationRoutes :
    List String :=
  [ "physical violence"
  , "property damage"
  , "threat of physical violence"
  , "threat of property damage"
  , "deprivation of liberty"
  , "threat of deprivation of liberty"
  , "electronic threat of physical violence inducing fear"
  , "electronic threat of property damage inducing fear" ]

def DVASection1IntimidationFacts.form
    (_facts : DVASection1IntimidationFacts) :
    DVASection1DomesticViolenceForm :=
  .intimidation

theorem dva_s1_intimidation_has_four_statutory_paragraphs :
    dvaSection1IntimidationParagraphs.length = 4 := by decide

theorem dva_s1_intimidation_has_eight_concrete_routes :
    dvaSection1IntimidationRoutes.length = 8 := by decide

theorem dva_s1_intimidation_requires_compulsion_intent
    (f : DVASection1IntimidationFacts)
    (h : DVASection1IntimidationQualifies f) :
    f.intentToCompelComplainantToDoOrAbstainFromLawfulAct :=
  h.2.2.1


theorem dva_s1_intimidation_requires_lawful_right_for_selected_choice
    (f : DVASection1IntimidationFacts)
    (h : DVASection1IntimidationQualifies f) :
    f.lawfulRightForCompelledChoice :=
  h.2.2.2

theorem dva_s1_intimidation_electronic_physical_route_requires_communication_and_fear
    (targetIdentity : Nat)
    (mode : DVASection1IntimidationElectronicThreatMode)
    (conveyedElectronically : Prop)
    (inducesFearInComplainant : Prop)
    (h : DVASection1IntimidationRouteQualifies
      (.electronicThreatOfPhysicalViolence targetIdentity mode
        conveyedElectronically inducesFearInComplainant)) :
    conveyedElectronically ∧ inducesFearInComplainant :=
  h

theorem dva_s1_intimidation_electronic_property_route_requires_communication_and_fear
    (propertyOwnerIdentity : Nat)
    (mode : DVASection1IntimidationElectronicThreatMode)
    (conveyedElectronically : Prop)
    (inducesFearInComplainant : Prop)
    (h : DVASection1IntimidationRouteQualifies
      (.electronicThreatOfPropertyDamage propertyOwnerIdentity mode
        conveyedElectronically inducesFearInComplainant)) :
    conveyedElectronically ∧ inducesFearInComplainant :=
  h

private def intimidationElectronicCommunicationFixture :
    DVASection1ElectronicCommunicationFacts :=
  { communicationIdentity := 900
    representationKind := .text
    representsInformation := True
    disclosureFacts :=
      { communicationIdentity := 900
        serviceFacts :=
          { serviceIdentity := 901
            whollyConsistsOfConveyance := True
            mainlyConsistsOfConveyance := False
            conveyanceByAnyMeans := True
            conveysElectronicCommunication := True
            overElectronicCommunicationNetwork := True
            isBroadcastingServiceUnderReferencedDefinition := False }
        route := .sentToPerson 1 .intendedRecipient } }

theorem dva_s1_intimidation_electronic_route_requires_typed_disclosure
    (f : DVASection1IntimidationFacts)
    (h : DVASection1IntimidationQualifies f) :
    DVASection1IntimidationElectronicEvidenceQualifies f :=
  h.2.1

example : DVASection1IntimidationQualifies
    { complainantIdentity := 1
      route := .physicalViolence 2 True
      intentToCompelComplainantToDoOrAbstainFromLawfulAct := True
      compelledChoice := .abstainFromSomethingComplainantHasLawfulRightToDo
      lawfulRightForCompelledChoice := True } := by
  simp [DVASection1IntimidationQualifies,DVASection1IntimidationRouteQualifies,
    DVASection1IntimidationElectronicEvidenceQualifies,
    intimidationElectronicCommunicationFixture,
    DVASection1ElectronicCommunicationQualifies,
    DVASection1DisclosureQualifies,
    DVASection1ElectronicCommunicationsServiceQualifies]

example : ¬ DVASection1IntimidationQualifies
    { complainantIdentity := 1
      route := .physicalViolence 2 True
      intentToCompelComplainantToDoOrAbstainFromLawfulAct := False
      compelledChoice := .abstainFromSomethingComplainantHasLawfulRightToDo
      lawfulRightForCompelledChoice := True } := by
  simp [DVASection1IntimidationQualifies,DVASection1IntimidationRouteQualifies,
    DVASection1IntimidationElectronicEvidenceQualifies,
    intimidationElectronicCommunicationFixture,
    DVASection1ElectronicCommunicationQualifies,
    DVASection1DisclosureQualifies,
    DVASection1ElectronicCommunicationsServiceQualifies]

example : ¬ DVASection1IntimidationQualifies
    { complainantIdentity := 1
      route := .physicalViolence 2 False
      intentToCompelComplainantToDoOrAbstainFromLawfulAct := True
      compelledChoice := .doSomethingComplainantHasLawfulRightToAbstainFrom
      lawfulRightForCompelledChoice := True } := by
  simp [DVASection1IntimidationQualifies,DVASection1IntimidationRouteQualifies,
    DVASection1IntimidationElectronicEvidenceQualifies,
    intimidationElectronicCommunicationFixture,
    DVASection1ElectronicCommunicationQualifies,
    DVASection1DisclosureQualifies,
    DVASection1ElectronicCommunicationsServiceQualifies]

example : DVASection1IntimidationQualifies
    { complainantIdentity := 1
      route := .propertyDamage 3 True
      intentToCompelComplainantToDoOrAbstainFromLawfulAct := True
      compelledChoice := .doSomethingComplainantHasLawfulRightToAbstainFrom
      lawfulRightForCompelledChoice := True } := by
  simp [DVASection1IntimidationQualifies,DVASection1IntimidationRouteQualifies,
    DVASection1IntimidationElectronicEvidenceQualifies,
    intimidationElectronicCommunicationFixture,
    DVASection1ElectronicCommunicationQualifies,
    DVASection1DisclosureQualifies,
    DVASection1ElectronicCommunicationsServiceQualifies]

example : DVASection1IntimidationQualifies
    { complainantIdentity := 1
      route := .threatOfPhysicalViolence 2 True
      intentToCompelComplainantToDoOrAbstainFromLawfulAct := True
      compelledChoice := .abstainFromSomethingComplainantHasLawfulRightToDo
      lawfulRightForCompelledChoice := True } := by
  simp [DVASection1IntimidationQualifies,DVASection1IntimidationRouteQualifies,
    DVASection1IntimidationElectronicEvidenceQualifies,
    intimidationElectronicCommunicationFixture,
    DVASection1ElectronicCommunicationQualifies,
    DVASection1DisclosureQualifies,
    DVASection1ElectronicCommunicationsServiceQualifies]

example : DVASection1IntimidationQualifies
    { complainantIdentity := 1
      route := .threatOfPropertyDamage 3 True
      intentToCompelComplainantToDoOrAbstainFromLawfulAct := True
      compelledChoice := .doSomethingComplainantHasLawfulRightToAbstainFrom
      lawfulRightForCompelledChoice := True } := by
  simp [DVASection1IntimidationQualifies,DVASection1IntimidationRouteQualifies,
    DVASection1IntimidationElectronicEvidenceQualifies,
    intimidationElectronicCommunicationFixture,
    DVASection1ElectronicCommunicationQualifies,
    DVASection1DisclosureQualifies,
    DVASection1ElectronicCommunicationsServiceQualifies]

example : DVASection1IntimidationQualifies
    { complainantIdentity := 1
      route := .deprivationOfLiberty 2 True
      intentToCompelComplainantToDoOrAbstainFromLawfulAct := True
      compelledChoice := .abstainFromSomethingComplainantHasLawfulRightToDo
      lawfulRightForCompelledChoice := True } := by
  simp [DVASection1IntimidationQualifies,DVASection1IntimidationRouteQualifies,
    DVASection1IntimidationElectronicEvidenceQualifies,
    intimidationElectronicCommunicationFixture,
    DVASection1ElectronicCommunicationQualifies,
    DVASection1DisclosureQualifies,
    DVASection1ElectronicCommunicationsServiceQualifies]

example : DVASection1IntimidationQualifies
    { complainantIdentity := 1
      route := .threatOfLibertyDeprivation 2 True
      intentToCompelComplainantToDoOrAbstainFromLawfulAct := True
      compelledChoice := .doSomethingComplainantHasLawfulRightToAbstainFrom
      lawfulRightForCompelledChoice := True } := by
  simp [DVASection1IntimidationQualifies,DVASection1IntimidationRouteQualifies,
    DVASection1IntimidationElectronicEvidenceQualifies,
    intimidationElectronicCommunicationFixture,
    DVASection1ElectronicCommunicationQualifies,
    DVASection1DisclosureQualifies,
    DVASection1ElectronicCommunicationsServiceQualifies]

example : DVASection1IntimidationQualifies
    { complainantIdentity := 1
      route := .electronicThreatOfPhysicalViolence 2 .conveyingThreat True True
      intentToCompelComplainantToDoOrAbstainFromLawfulAct := True
      compelledChoice := .abstainFromSomethingComplainantHasLawfulRightToDo
      lawfulRightForCompelledChoice := True
      electronicCommunicationEvidence := some intimidationElectronicCommunicationFixture } := by
  simp [DVASection1IntimidationQualifies,DVASection1IntimidationRouteQualifies,
    DVASection1IntimidationElectronicEvidenceQualifies,
    intimidationElectronicCommunicationFixture,
    DVASection1ElectronicCommunicationQualifies,
    DVASection1DisclosureQualifies,
    DVASection1ElectronicCommunicationsServiceQualifies]

example : ¬ DVASection1IntimidationQualifies
    { complainantIdentity := 1
      route := .electronicThreatOfPhysicalViolence 2 .causingComplainantToReceiveThreat True False
      intentToCompelComplainantToDoOrAbstainFromLawfulAct := True
      compelledChoice := .doSomethingComplainantHasLawfulRightToAbstainFrom
      lawfulRightForCompelledChoice := True
      electronicCommunicationEvidence := some intimidationElectronicCommunicationFixture
      electronicCommunicationReceivedByComplainant := True } := by
  simp [DVASection1IntimidationQualifies,DVASection1IntimidationRouteQualifies,
    DVASection1IntimidationElectronicEvidenceQualifies,
    intimidationElectronicCommunicationFixture,
    DVASection1ElectronicCommunicationQualifies,
    DVASection1DisclosureQualifies,
    DVASection1ElectronicCommunicationsServiceQualifies]

example : DVASection1IntimidationQualifies
    { complainantIdentity := 1
      route := .electronicThreatOfPropertyDamage 3 .causingComplainantToReceiveThreat True True
      intentToCompelComplainantToDoOrAbstainFromLawfulAct := True
      compelledChoice := .doSomethingComplainantHasLawfulRightToAbstainFrom
      lawfulRightForCompelledChoice := True
      electronicCommunicationEvidence := some intimidationElectronicCommunicationFixture
      electronicCommunicationReceivedByComplainant := True } := by
  simp [DVASection1IntimidationQualifies,DVASection1IntimidationRouteQualifies,
    DVASection1IntimidationElectronicEvidenceQualifies,
    intimidationElectronicCommunicationFixture,
    DVASection1ElectronicCommunicationQualifies,
    DVASection1DisclosureQualifies,
    DVASection1ElectronicCommunicationsServiceQualifies]

example : ¬ DVASection1IntimidationQualifies
    { complainantIdentity := 1
      route := .electronicThreatOfPropertyDamage 3 .conveyingThreat False True
      intentToCompelComplainantToDoOrAbstainFromLawfulAct := True
      compelledChoice := .abstainFromSomethingComplainantHasLawfulRightToDo
      lawfulRightForCompelledChoice := True
      electronicCommunicationEvidence := some intimidationElectronicCommunicationFixture } := by
  simp [DVASection1IntimidationQualifies,DVASection1IntimidationRouteQualifies,
    DVASection1IntimidationElectronicEvidenceQualifies,
    intimidationElectronicCommunicationFixture,
    DVASection1ElectronicCommunicationQualifies,
    DVASection1DisclosureQualifies,
    DVASection1ElectronicCommunicationsServiceQualifies]


example : ¬ DVASection1IntimidationQualifies
    { complainantIdentity := 1
      route := .physicalViolence 2 True
      intentToCompelComplainantToDoOrAbstainFromLawfulAct := True
      compelledChoice := .abstainFromSomethingComplainantHasLawfulRightToDo
      lawfulRightForCompelledChoice := False } := by
  simp [DVASection1IntimidationQualifies,DVASection1IntimidationRouteQualifies,
    DVASection1IntimidationElectronicEvidenceQualifies,
    intimidationElectronicCommunicationFixture,
    DVASection1ElectronicCommunicationQualifies,
    DVASection1DisclosureQualifies,
    DVASection1ElectronicCommunicationsServiceQualifies]

end DomesticViolenceAct
