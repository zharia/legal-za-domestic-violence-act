import DVAActOnly.DomesticViolenceUmbrella

namespace DomesticViolenceAct

/-!
# A5 bounded per-use disposition: section 1 domestic-violence umbrella components

These twelve defined forms have no separate literal defined-term use outside
section 1 in the secondary comparison transcription. Their direct typed
consumer is the 16-form DVA domestic-violence umbrella. The inventory is a
bounded discovery/disposition aid, not a claim that the secondary text is
authoritative or that the whole A5 audit is closed.
-/

inductive DVASection1A5UmbrellaComponent
  | coerciveBehaviour
  | controllingBehaviour
  | damageToProperty
  | economicAbuse
  | elderAbuse
  | emotionalVerbalPsychologicalAbuse
  | intimidation
  | physicalAbuse
  | relatedPersonAbuse
  | sexualAbuse
  | sexualHarassment
  | spiritualAbuse
  deriving DecidableEq, Repr

def dvaSection1A5UmbrellaComponents : List DVASection1A5UmbrellaComponent :=
  [ .coerciveBehaviour, .controllingBehaviour, .damageToProperty,
    .economicAbuse, .elderAbuse, .emotionalVerbalPsychologicalAbuse,
    .intimidation, .physicalAbuse, .relatedPersonAbuse, .sexualAbuse,
    .sexualHarassment, .spiritualAbuse ]

def dvaSection1A5UmbrellaComponentForm :
    DVASection1A5UmbrellaComponent → DVASection1DomesticViolenceForm
  | .coerciveBehaviour => .coerciveBehaviour
  | .controllingBehaviour => .controllingBehaviour
  | .damageToProperty => .damageToProperty
  | .economicAbuse => .economicAbuse
  | .elderAbuse => .elderAbuse
  | .emotionalVerbalPsychologicalAbuse => .emotionalVerbalPsychologicalAbuse
  | .intimidation => .intimidation
  | .physicalAbuse => .physicalAbuse
  | .relatedPersonAbuse => .relatedPersonAbuse
  | .sexualAbuse => .sexualAbuse
  | .sexualHarassment => .sexualHarassment
  | .spiritualAbuse => .spiritualAbuse

def dvaSection1A5UmbrellaComponentSourceUnitId :
    DVASection1A5UmbrellaComponent → String
  | .coerciveBehaviour => "DVA:s1-def:L135:coercive-behaviour"
  | .controllingBehaviour => "DVA:s1-def:L146:controlling-behaviour"
  | .damageToProperty => "DVA:s1-def:L159:damage-to-property"
  | .economicAbuse => "DVA:s1-def:L250:economic-abuse"
  | .elderAbuse => "DVA:s1-def:L278:elder-abuse"
  | .emotionalVerbalPsychologicalAbuse =>
      "DVA:s1-def:L324:emotional-verbal-or-psychological-abuse"
  | .intimidation => "DVA:s1-def:L426:intimidation"
  | .physicalAbuse => "DVA:s1-def:L460:physical-abuse"
  | .relatedPersonAbuse => "DVA:s1-def:L490:related-person-abuse"
  | .sexualAbuse => "DVA:s1-def:L516:sexual-abuse"
  | .sexualHarassment => "DVA:s1-def:L522:sexual-harassment"
  | .spiritualAbuse => "DVA:s1-def:L551:spiritual-abuse"

def dvaSection1A5UmbrellaSourceUnitIds : List String :=
  dvaSection1A5UmbrellaComponents.map dvaSection1A5UmbrellaComponentSourceUnitId

def dvaSection1A5UmbrellaForms : List DVASection1DomesticViolenceForm :=
  dvaSection1A5UmbrellaComponents.map dvaSection1A5UmbrellaComponentForm

theorem dva_s1_a5_umbrella_component_inventory_has_twelve_entries :
    dvaSection1A5UmbrellaComponents.length = 12 := by
  decide

theorem dva_s1_a5_umbrella_component_inventory_is_nodup :
    dvaSection1A5UmbrellaComponents.Nodup := by
  decide

theorem dva_s1_a5_umbrella_component_forms_are_nodup :
    dvaSection1A5UmbrellaForms.Nodup := by
  decide

theorem dva_s1_a5_umbrella_component_forms_are_in_statutory_sixteen :
    ∀ form ∈ dvaSection1A5UmbrellaForms,
      form ∈ dvaSection1DomesticViolenceForms := by
  intro form h
  have hAll : ∀ component ∈ dvaSection1A5UmbrellaComponents,
      dvaSection1A5UmbrellaComponentForm component ∈ dvaSection1DomesticViolenceForms := by
    intro component _
    exact dva_s1_every_domestic_violence_form_is_in_inventory
      (dvaSection1A5UmbrellaComponentForm component)
  exact List.mem_map.mp h |>.elim (fun ⟨component, hc, heq⟩ => by
    simpa [heq] using hAll component hc)

theorem dva_s1_a5_umbrella_component_projection_is_exact
    (component : DVASection1A5UmbrellaComponent) :
    dvaSection1DomesticViolenceEvidenceForm
      (match component with
       | .coerciveBehaviour => .coerciveBehaviour (by assumption)
       | _ => .physicalAbuse (by assumption)) =
      dvaSection1A5UmbrellaComponentForm component := by
  cases component <;> rfl

end DomesticViolenceAct
