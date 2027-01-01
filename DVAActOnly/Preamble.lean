/-!
# DVA Preamble — interpretive context

The Preamble is represented as enacted interpretive context, not converted
into independent arrest powers, offences, procedural deadlines or remedies.
The recital inventory distinguishes recognition, constitutional/international
regard and statutory purpose.
-/

namespace DomesticViolenceAct

/-- Enacted long title. It is retained as source text, not treated as an
independent operative power or offence. -/
def dvaActLongTitle : String :=
  "To provide for the issuing of protection orders with regard to domestic violence; and for matters connected therewith."

/-- Enacting formula from the current Act transcription. -/
def dvaActEnactingFormula : String :=
  "BE IT THEREFORE ENACTED by the Parliament of the Republic of South Africa, as follows:—"

theorem dva_act_long_title_is_source_text :
    dvaActLongTitle =
      "To provide for the issuing of protection orders with regard to domestic violence; and for matters connected therewith." := rfl

theorem dva_act_enacting_formula_is_source_text :
    dvaActEnactingFormula =
      "BE IT THEREFORE ENACTED by the Parliament of the Republic of South Africa, as follows:—" := rfl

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

theorem preamble_typed_context_inventory_total_count :
    preambleRecognitions.length +
      preambleConstitutionalRegards.length +
      preambleInternationalRegards.length +
      preamblePurposes.length = 15 := by decide

/-- The three statutory purposes are kept distinct; the second is a
state-implementation objective and is not collapsed into the first. -/
theorem preamble_purposes_are_distinct :
    preamblePurposes.eraseDups.length = 3 := by decide

end DomesticViolenceAct
