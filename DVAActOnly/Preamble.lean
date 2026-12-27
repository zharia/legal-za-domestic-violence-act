/-!
# DVA Preamble — interpretive context

The Preamble is represented as enacted interpretive context, not converted
into independent arrest powers, offences, procedural deadlines or remedies.
The recital inventory distinguishes recognition, constitutional/international
regard and statutory purpose.
-/

namespace DomesticViolenceAct

inductive PreambleRecognition
  | domesticViolenceIsSeriousSocialEvil
  | highIncidenceInSouthAfricanSociety
  | victimsAmongMostVulnerable
  | domesticViolenceTakesManyForms
  | actsOccurAcrossWideRangeOfDomesticRelationships
  | existingRemediesProvedIneffective
  deriving DecidableEq, Repr

def preambleRecognitions : List PreambleRecognition :=
  [ .domesticViolenceIsSeriousSocialEvil
  , .highIncidenceInSouthAfricanSociety
  , .victimsAmongMostVulnerable
  , .domesticViolenceTakesManyForms
  , .actsOccurAcrossWideRangeOfDomesticRelationships
  , .existingRemediesProvedIneffective
  ]

inductive PreambleConstitutionalRegard
  | equality
  | freedomAndSecurityOfPerson
  deriving DecidableEq, Repr

def preambleConstitutionalRegards : List PreambleConstitutionalRegard :=
  [ .equality, .freedomAndSecurityOfPerson ]

inductive PreambleInternationalRegard
  | endingViolenceAgainstWomen
  | endingViolenceAgainstChildren
  | cedawCommitment
  | conventionOnRightsOfChildCommitment
  deriving DecidableEq, Repr

def preambleInternationalRegards : List PreambleInternationalRegard :=
  [ .endingViolenceAgainstWomen
  , .endingViolenceAgainstChildren
  , .cedawCommitment
  , .conventionOnRightsOfChildCommitment
  ]

inductive PreamblePurpose
  | maximumProtectionFromDomesticAbuse
  | measuresForOrgansOfStateToGiveFullEffect
  | stateCommitmentToEliminationOfDomesticViolence
  deriving DecidableEq, Repr

def preamblePurposes : List PreamblePurpose :=
  [ .maximumProtectionFromDomesticAbuse
  , .measuresForOrgansOfStateToGiveFullEffect
  , .stateCommitmentToEliminationOfDomesticViolence
  ]

theorem preamble_recognition_inventory_count :
    preambleRecognitions.length = 6 := by decide

theorem preamble_constitutional_regard_inventory_count :
    preambleConstitutionalRegards.length = 2 := by decide

theorem preamble_international_regard_inventory_count :
    preambleInternationalRegards.length = 4 := by decide

theorem preamble_purpose_inventory_count :
    preamblePurposes.length = 3 := by decide

/-- The three statutory purposes are kept distinct; the second is a
state-implementation objective and is not collapsed into the first. -/
theorem preamble_purposes_are_distinct :
    preamblePurposes.eraseDups.length = 3 := by decide

end DomesticViolenceAct
