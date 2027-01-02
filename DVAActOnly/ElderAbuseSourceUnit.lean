import DVAActOnly.ElderAbuse

namespace DomesticViolenceAct

/-!
# Section 1 “elder abuse” definition source-unit mapping

Canonical parent: DVA:s1-def:L278:elder-abuse.
The single unnumbered source unit incorporates the external Older Persons
Act concept as one opaque route. The DVA model retains the same complainant,
older-person subject and respondent/actor identity conditions; no external
Older Persons Act definition is imported.
-/

inductive DVASection1ElderAbuseSourceUnit
  | unnumberedDefinition
  deriving DecidableEq, Repr

def dvaSection1ElderAbuseSourceUnits :
    List DVASection1ElderAbuseSourceUnit :=
  [ .unnumberedDefinition ]

def dvaSection1ElderAbuseSourceUnitRoutes : List String :=
  dvaSection1ElderAbuseRouteLabels

def dvaSection1ElderAbuseRoutesForSourceUnit :
    DVASection1ElderAbuseSourceUnit → List String
  | .unnumberedDefinition => dvaSection1ElderAbuseSourceUnitRoutes

def dvaSection1ElderAbuseSourceUnitId :
    DVASection1ElderAbuseSourceUnit → String
  | .unnumberedDefinition => "DVA:s1-def:L278:elder-abuse"

def dvaSection1ElderAbuseSourceUnitIds : List String :=
  dvaSection1ElderAbuseSourceUnits.map dvaSection1ElderAbuseSourceUnitId

theorem dva_s1_elder_abuse_source_unit_inventory_has_one_entry :
    dvaSection1ElderAbuseSourceUnits.length = 1 := by
  decide

theorem dva_s1_elder_abuse_parent_maps_to_one_opaque_route :
    dvaSection1ElderAbuseSourceUnitRoutes =
      dvaSection1ElderAbuseSourceUnits.flatMap
        dvaSection1ElderAbuseRoutesForSourceUnit := by
  rfl

theorem dva_s1_elder_abuse_source_unit_preserves_identity_and_reference
    (facts : DVASection1ElderAbuseFacts)
    (qualifies : DVASection1ElderAbuseQualifies facts) :
    facts.actorIdentity = facts.respondentIdentity ∧
      facts.olderPersonIdentity = facts.complainantIdentity ∧
      DVASection1ElderAbuseDomesticRelationshipLinked facts ∧
      facts.abuseOfThisComplainantAsAnOlderPersonAsContemplatedInDVAReference :=
  qualifies

end DomesticViolenceAct
