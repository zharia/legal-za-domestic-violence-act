import DVAActOnly.RelatedPersonAbuse

namespace DomesticViolenceAct

/-!
# Section 1 “related person abuse” source-unit mapping

Canonical parent: DVA:s1-def:L490:related-person-abuse.
The four paragraph units map to four distinct route kinds. Threat/act
conditions and violence/property-damage alternatives remain in the existing
fact-bearing route predicates.
-/

inductive DVASection1RelatedPersonAbuseSourceUnit
  | paragraphA
  | paragraphB
  | paragraphC
  | paragraphD
  deriving DecidableEq, Repr

def dvaSection1RelatedPersonAbuseSourceUnits :
    List DVASection1RelatedPersonAbuseSourceUnit :=
  [ .paragraphA, .paragraphB, .paragraphC, .paragraphD ]

def dvaSection1RelatedPersonAbuseRouteKindForSourceUnit :
    DVASection1RelatedPersonAbuseSourceUnit →
      DVASection1RelatedPersonAbuseRouteKind
  | .paragraphA => .threatenComplainant
  | .paragraphB => .threatenRelatedPerson
  | .paragraphC => .threatenRelatedPersonRegardingComplainant
  | .paragraphD => .completedActAgainstRelatedPerson

def dvaSection1RelatedPersonAbuseSourceUnitForRouteKind :
    DVASection1RelatedPersonAbuseRouteKind →
      DVASection1RelatedPersonAbuseSourceUnit
  | .threatenComplainant => .paragraphA
  | .threatenRelatedPerson => .paragraphB
  | .threatenRelatedPersonRegardingComplainant => .paragraphC
  | .completedActAgainstRelatedPerson => .paragraphD

def dvaSection1RelatedPersonAbuseSourceUnitId :
    DVASection1RelatedPersonAbuseSourceUnit → String
  | .paragraphA => "DVA:s-1:L492:a"
  | .paragraphB => "DVA:s-1:L495:b"
  | .paragraphC => "DVA:s-1:L498:c"
  | .paragraphD => "DVA:s-1:L501:d"

def dvaSection1RelatedPersonAbuseSourceUnitIds : List String :=
  dvaSection1RelatedPersonAbuseSourceUnits.map
    dvaSection1RelatedPersonAbuseSourceUnitId

theorem dva_s1_related_person_abuse_source_unit_route_roundtrip
    (unit : DVASection1RelatedPersonAbuseSourceUnit) :
    dvaSection1RelatedPersonAbuseSourceUnitForRouteKind
      (dvaSection1RelatedPersonAbuseRouteKindForSourceUnit unit) = unit := by
  cases unit <;> rfl

theorem dva_s1_related_person_abuse_route_source_unit_roundtrip
    (route : DVASection1RelatedPersonAbuseRouteKind) :
    dvaSection1RelatedPersonAbuseRouteKindForSourceUnit
      (dvaSection1RelatedPersonAbuseSourceUnitForRouteKind route) = route := by
  cases route <;> rfl

theorem dva_s1_related_person_abuse_source_unit_inventory_has_four_entries :
    dvaSection1RelatedPersonAbuseSourceUnits.length = 4 := by
  decide

theorem dva_s1_related_person_abuse_source_units_are_exact_route_image :
    dvaSection1RelatedPersonAbuseRouteKinds =
      dvaSection1RelatedPersonAbuseSourceUnits.map
        dvaSection1RelatedPersonAbuseRouteKindForSourceUnit := by
  rfl

end DomesticViolenceAct
