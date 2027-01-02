import DVAActOnly.SexualAbuse

namespace DomesticViolenceAct

/-!
# Section 1 “sexual abuse” source-unit mapping

The unnumbered definition parent has four alternative effect routes and a
separate concluding non-limitation clause. The latter states that conduct
need not constitute a sexual offence under the referenced external Act.
-/

inductive DVASection1SexualAbuseSourceUnit
  | definitionBody
  | sexualOffenceNonLimitation
  deriving DecidableEq, Repr

def dvaSection1SexualAbuseSourceUnits :
    List DVASection1SexualAbuseSourceUnit :=
  [ .definitionBody, .sexualOffenceNonLimitation ]

def dvaSection1SexualAbuseSourceUnitId :
    DVASection1SexualAbuseSourceUnit → String
  | .definitionBody => "DVA:s1-def:L518:sexual-abuse"
  | .sexualOffenceNonLimitation => "DVA:s1-def:L518:sexual-abuse-nonlimitation"

def dvaSection1SexualAbuseSourceUnitIds : List String :=
  dvaSection1SexualAbuseSourceUnits.map dvaSection1SexualAbuseSourceUnitId

inductive DVASection1SexualAbuseEffectKind
  | abusesComplainant
  | humiliatesComplainant
  | degradesComplainant
  | otherwiseViolatesSexualIntegrity
  deriving DecidableEq, Repr

def dvaSection1SexualAbuseEffectKinds :
    List DVASection1SexualAbuseEffectKind :=
  [ .abusesComplainant, .humiliatesComplainant, .degradesComplainant
  , .otherwiseViolatesSexualIntegrity ]

def dvaSection1SexualAbuseEffectText :
    DVASection1SexualAbuseEffectKind → String
  | .abusesComplainant => "abuses the complainant"
  | .humiliatesComplainant => "humiliates the complainant"
  | .degradesComplainant => "degrades the complainant"
  | .otherwiseViolatesSexualIntegrity =>
      "otherwise violates the complainant's sexual integrity"

theorem dva_s1_sexual_abuse_source_unit_inventory_has_two_entries :
    dvaSection1SexualAbuseSourceUnits.length = 2 := by
  decide

theorem dva_s1_sexual_abuse_parent_preserves_four_effect_routes :
    dvaSection1SexualAbuseEffects =
      dvaSection1SexualAbuseEffectKinds.map dvaSection1SexualAbuseEffectText := by
  rfl

theorem dva_s1_sexual_abuse_nonlimitation_clause_is_not_an_offence_threshold
    (facts : DVASection1SexualAbuseFacts)
    (qualifies : DVASection1SexualAbuseQualifies facts) :
    DVASection1SexualAbuseQualifies
        { facts with constitutesSexualOffenceUnderReferencedAct := True } ∧
      DVASection1SexualAbuseQualifies
        { facts with constitutesSexualOffenceUnderReferencedAct := False } :=
  dva_s1_sexual_abuse_qualification_is_independent_of_external_offence_classification
    facts qualifies

end DomesticViolenceAct
