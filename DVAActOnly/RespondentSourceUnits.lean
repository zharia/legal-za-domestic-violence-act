import DVAActOnly.RespondentAttribution

namespace DomesticViolenceAct

/-!
# Section 1 “respondent” definition source-unit mapping

Canonical parent: DVA:s1-def:L509:respondent.
Paragraphs (a) and (b) are alternative attribution routes. The unnumbered
common object continuation applies to both; it is not a third route. The
domestic-relationship gateway is shared by both alternatives.
-/

inductive DVASection1RespondentSourceUnit
  | directCommission
  | thirdPartyActorUse
  deriving DecidableEq, Repr

inductive DVASection1RespondentRouteKind
  | directCommissionOrAllegedCommission
  | useOrAllegedUseOfThirdPartyActor
  deriving DecidableEq, Repr

def dvaSection1RespondentSourceUnits :
    List DVASection1RespondentSourceUnit :=
  [ .directCommission, .thirdPartyActorUse ]

def dvaSection1RespondentRouteKindForSourceUnit :
    DVASection1RespondentSourceUnit → DVASection1RespondentRouteKind
  | .directCommissionOrAllegedCommission => .directCommissionOrAllegedCommission
  | .thirdPartyActorUse => .useOrAllegedUseOfThirdPartyActor

def dvaSection1RespondentSourceUnitForRouteKind :
    DVASection1RespondentRouteKind → DVASection1RespondentSourceUnit
  | .directCommissionOrAllegedCommission => .directCommission
  | .useOrAllegedUseOfThirdPartyActor => .thirdPartyActorUse

def dvaSection1RespondentRouteKindForAttribution :
    DVASection1RespondentAttribution → DVASection1RespondentRouteKind
  | .respondent => .directCommissionOrAllegedCommission
  | .thirdPartyActorUsedByRespondent _ => .useOrAllegedUseOfThirdPartyActor

def dvaSection1RespondentSourceUnitId :
    DVASection1RespondentSourceUnit → String
  | .directCommission => "DVA:s-1:L512:a"
  | .thirdPartyActorUse => "DVA:s-1:L514:b"

def dvaSection1RespondentSourceUnitIds : List String :=
  dvaSection1RespondentSourceUnits.map dvaSection1RespondentSourceUnitId

inductive DVASection1RespondentCommonObjectSourceUnit
  | actOfDomesticViolenceAgainstComplainant
  deriving DecidableEq, Repr

def dvaSection1RespondentCommonObjectSourceUnits :
    List DVASection1RespondentCommonObjectSourceUnit :=
  [ .actOfDomesticViolenceAgainstComplainant ]

def dvaSection1RespondentCommonObjectSourceUnitId :
    DVASection1RespondentCommonObjectSourceUnit → String
  | .actOfDomesticViolenceAgainstComplainant => "DVA:s1-def:L516:common-object"

def dvaSection1RespondentCommonObjectSourceUnitIds : List String :=
  dvaSection1RespondentCommonObjectSourceUnits.map
    dvaSection1RespondentCommonObjectSourceUnitId

theorem dva_s1_respondent_source_unit_inventory_has_two_routes :
    dvaSection1RespondentSourceUnits.length = 2 := by
  decide

theorem dva_s1_respondent_source_units_are_exact_route_image :
    [ DVASection1RespondentRouteKind.directCommissionOrAllegedCommission
    , .useOrAllegedUseOfThirdPartyActor ] =
      dvaSection1RespondentSourceUnits.map
        dvaSection1RespondentRouteKindForSourceUnit := by
  rfl

theorem dva_s1_respondent_common_object_is_one_shared_continuation :
    dvaSection1RespondentCommonObjectSourceUnits.length = 1 := by
  decide

theorem dva_s1_respondent_routes_share_domestic_relationship_gateway
    (facts : DVASection1RespondentFacts)
    (qualifies : DVASection1RespondentQualifies facts) :
    DVASection1DomesticRelationshipEstablished facts.domesticRelationshipEvidence :=
  dva_s1_respondent_requires_domestic_relationship facts qualifies

end DomesticViolenceAct
