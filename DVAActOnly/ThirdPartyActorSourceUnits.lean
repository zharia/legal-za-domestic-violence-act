import DVAActOnly.RespondentAttribution

namespace DomesticViolenceAct

/-!
# Section 1 “third party actor” source-unit mapping

Canonical parent: DVA:s1-def:L563:third-party-actor.
Three top-level paragraphs are cumulative: outsider status, respondent nexus,
and participation/aiding. Paragraph (c) has two alternative nested routes.
-/

inductive DVASection1ThirdPartyActorSourceUnit
  | paragraphA | paragraphB | paragraphC
  deriving DecidableEq, Repr

def dvaSection1ThirdPartyActorSourceUnits :
    List DVASection1ThirdPartyActorSourceUnit :=
  [ .paragraphA, .paragraphB, .paragraphC ]

inductive DVASection1ThirdPartyActorNexusKind
  | conspiredWithRespondent
  | procuredByRespondent
  | usedByRespondent
  deriving DecidableEq, Repr

inductive DVASection1ThirdPartyActorParticipationKind
  | committedOrAllegedlyCommitted
  | aidedOrAllegedlyAidedRespondent
  deriving DecidableEq, Repr

def dvaSection1ThirdPartyActorNexusKinds :
    List DVASection1ThirdPartyActorNexusKind :=
  [ .conspiredWithRespondent, .procuredByRespondent, .usedByRespondent ]

def dvaSection1ThirdPartyActorParticipationKinds :
    List DVASection1ThirdPartyActorParticipationKind :=
  [ .committedOrAllegedlyCommitted, .aidedOrAllegedlyAidedRespondent ]

def dvaSection1ThirdPartyActorSourceUnitId :
    DVASection1ThirdPartyActorSourceUnit → String
  | .paragraphA => "DVA:s-1:L565:a"
  | .paragraphB => "DVA:s-1:L567:b"
  | .paragraphC => "DVA:s-1:L570:c"

def dvaSection1ThirdPartyActorSourceUnitIds : List String :=
  dvaSection1ThirdPartyActorSourceUnits.map
    dvaSection1ThirdPartyActorSourceUnitId

inductive DVASection1ThirdPartyActorParagraphCSourceUnit
  | committedOrAllegedlyCommitted
  | aidedOrAllegedlyAidedRespondent
  deriving DecidableEq, Repr

def dvaSection1ThirdPartyActorParagraphCSourceUnits :
    List DVASection1ThirdPartyActorParagraphCSourceUnit :=
  [ .committedOrAllegedlyCommitted, .aidedOrAllegedlyAidedRespondent ]

def dvaSection1ThirdPartyActorParticipationForSourceUnit :
    DVASection1ThirdPartyActorParagraphCSourceUnit →
      DVASection1ThirdPartyActorParticipationKind
  | .committedOrAllegedlyCommitted => .committedOrAllegedlyCommitted
  | .aidedOrAllegedlyAidedRespondent => .aidedOrAllegedlyAidedRespondent

def dvaSection1ThirdPartyActorParagraphCSourceUnitId :
    DVASection1ThirdPartyActorParagraphCSourceUnit → String
  | .committedOrAllegedlyCommitted => "DVA:s-1:L572:i"
  | .aidedOrAllegedlyAidedRespondent => "DVA:s-1:L575:ii"

def dvaSection1ThirdPartyActorParagraphCSourceUnitIds : List String :=
  dvaSection1ThirdPartyActorParagraphCSourceUnits.map
    dvaSection1ThirdPartyActorParagraphCSourceUnitId

theorem dva_s1_third_party_actor_paragraph_c_source_unit_ids_are_exact :
    dvaSection1ThirdPartyActorParagraphCSourceUnitIds =
      ["DVA:s-1:L572:i", "DVA:s-1:L575:ii"] := by
  rfl

theorem dva_s1_third_party_actor_source_unit_inventory_has_three_paragraphs :
    dvaSection1ThirdPartyActorSourceUnits.length = 3 := by
  decide

theorem dva_s1_third_party_actor_has_three_nexus_kinds :
    dvaSection1ThirdPartyActorNexusKinds.length = 3 := by
  decide

theorem dva_s1_third_party_actor_paragraph_c_has_two_participation_units :
    dvaSection1ThirdPartyActorParagraphCSourceUnits.length = 2 := by
  decide

theorem dva_s1_third_party_actor_nested_units_are_exact_participation_image :
    dvaSection1ThirdPartyActorParticipationKinds =
      dvaSection1ThirdPartyActorParagraphCSourceUnits.map
        dvaSection1ThirdPartyActorParticipationForSourceUnit := by
  rfl

theorem dva_s1_third_party_actor_paragraph_a_requires_all_six_relationship_routes_absent
    (facts : DVASection1ThirdPartyActorFacts)
    (qualifies : DVASection1ThirdPartyActorQualifies facts) :
    DVASection1ThirdPartyActorOutsiderEvidenceQualifies
      facts.actorDomesticRelationshipEvidence facts.complainantIdentity facts.actorIdentity :=
  dva_s1_third_party_actor_requires_absence_of_all_six_relationship_routes
    facts qualifies

theorem dva_s1_third_party_actor_paragraph_b_requires_nexus
    (facts : DVASection1ThirdPartyActorFacts)
    (qualifies : DVASection1ThirdPartyActorQualifies facts) :
    facts.conspiredWithRespondent ∨ facts.procuredByRespondent ∨ facts.usedByRespondent :=
  dva_s1_third_party_actor_requires_respondent_nexus facts qualifies

end DomesticViolenceAct
