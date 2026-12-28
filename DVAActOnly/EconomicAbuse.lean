import DVAActOnly.DomesticViolenceForms

namespace DomesticViolenceAct

/-!
# DVA section 1: economic abuse

This module formalises the four routes stated in the DVA's own definition
of "economic abuse". It imports no external law or administrative material.
-/

inductive DVASection1EconomicResourceKind
  | educationExpenses
  | householdNecessities
  | mortgageBondRepaymentsForSharedResidenceOrAccommodation
  | rentForSharedResidenceOrAccommodation
  | otherEconomicOrFinancialResource
  deriving DecidableEq, Repr

def dvaSection1EconomicResourceKinds : List DVASection1EconomicResourceKind :=
  [ .educationExpenses
  , .householdNecessities
  , .mortgageBondRepaymentsForSharedResidenceOrAccommodation
  , .rentForSharedResidenceOrAccommodation
  , .otherEconomicOrFinancialResource ]

theorem dva_s1_economic_resource_kind_inventory :
    dvaSection1EconomicResourceKinds.length = 5 := by decide

structure DVASection1EconomicDeprivationFacts where
  complainantIdentity : Nat
  resourceKind : DVASection1EconomicResourceKind
  resourceDeprived : Prop
  complainantEntitledToResourceUnderLaw : Prop
  complainantRequiresResourceOutOfNecessity : Prop

def DVASection1EconomicDeprivationQualifies
    (f : DVASection1EconomicDeprivationFacts) : Prop :=
  f.resourceDeprived ∧
    (f.complainantEntitledToResourceUnderLaw ∨
      f.complainantRequiresResourceOutOfNecessity)

inductive DVASection1EconomicPropertyKind
  | householdEffects
  | otherProperty
  deriving DecidableEq, Repr

def dvaSection1EconomicPropertyKinds : List DVASection1EconomicPropertyKind :=
  [.householdEffects,.otherProperty]

theorem dva_s1_economic_property_kind_inventory :
    dvaSection1EconomicPropertyKinds.length = 2 := by decide

structure DVASection1EconomicDisposalFacts where
  complainantIdentity : Nat
  propertyKind : DVASection1EconomicPropertyKind
  propertyDisposedOf : Prop
  complainantHasAnInterestInProperty : Prop
  complainantPermittedDisposal : Prop

def DVASection1EconomicDisposalQualifies
    (f : DVASection1EconomicDisposalFacts) : Prop :=
  f.propertyDisposedOf ∧
    (match f.propertyKind with
     | .householdEffects => True
     | .otherProperty => f.complainantHasAnInterestInProperty) ∧
    ¬ f.complainantPermittedDisposal

structure DVASection1EconomicUseFacts where
  complainantIdentity : Nat
  financialResourcesBelongToComplainant : Prop
  financialResourcesUsed : Prop
  complainantPermittedUse : Prop

def DVASection1EconomicUseQualifies
    (f : DVASection1EconomicUseFacts) : Prop :=
  f.financialResourcesBelongToComplainant ∧
    f.financialResourcesUsed ∧
    ¬ f.complainantPermittedUse

inductive DVASection1EconomicCoercionTarget
  | relinquishControlOverAssetsOrIncome
  | signLegalDocumentEnablingAnotherPersonToManageFinances
  deriving DecidableEq, Repr

def dvaSection1EconomicCoercionTargets :
    List DVASection1EconomicCoercionTarget :=
  [ .relinquishControlOverAssetsOrIncome
  , .signLegalDocumentEnablingAnotherPersonToManageFinances ]

theorem dva_s1_economic_coercion_target_inventory :
    dvaSection1EconomicCoercionTargets.length = 2 := by decide

structure DVASection1EconomicCoercionFacts where
  complainantIdentity : Nat
  coerced : Prop
  target : DVASection1EconomicCoercionTarget

def DVASection1EconomicCoercionQualifies
    (f : DVASection1EconomicCoercionFacts) : Prop :=
  f.coerced

/-- The Act's opening "includes" is non-exhaustive. This branch preserves
other conduct that is externally characterised as falling within the DVA
meaning; it does not invent an additional statutory test. -/
structure DVASection1EconomicOtherIncludedFacts where
  complainantIdentity : Nat
  otherConductFallsWithinEconomicAbuseMeaning : Prop

/-- The four enumerated paragraph routes plus the open-ended residual route. -/
inductive DVASection1EconomicAbuseEvidence
  | deprivation (facts : DVASection1EconomicDeprivationFacts)
  | disposal (facts : DVASection1EconomicDisposalFacts)
  | useOfResources (facts : DVASection1EconomicUseFacts)
  | coercion (facts : DVASection1EconomicCoercionFacts)
  | otherIncluded (facts : DVASection1EconomicOtherIncludedFacts)

def DVASection1EconomicAbuseQualifies :
    DVASection1EconomicAbuseEvidence → Prop
  | .deprivation facts => DVASection1EconomicDeprivationQualifies facts
  | .disposal facts => DVASection1EconomicDisposalQualifies facts
  | .useOfResources facts => DVASection1EconomicUseQualifies facts
  | .coercion facts => DVASection1EconomicCoercionQualifies facts
  | .otherIncluded facts => facts.otherConductFallsWithinEconomicAbuseMeaning

def DVASection1EconomicAbuseEvidence.form
    (_evidence : DVASection1EconomicAbuseEvidence) :
    DVASection1DomesticViolenceForm :=
  .economicAbuse

def dvaSection1EconomicAbuseRoutes :
    List String :=
  [ "deprivation of economic or financial resources"
  , "unauthorised disposal of household effects or other property"
  , "unauthorised use of complainant's financial resources"
  , "coercion concerning assets, income or financial management" ]

theorem dva_s1_economic_abuse_has_four_statutory_routes :
    dvaSection1EconomicAbuseRoutes.length = 4 := by decide


theorem dva_s1_economic_abuse_preserves_non_exhaustive_includes_route
    (facts : DVASection1EconomicOtherIncludedFacts)
    (h : DVASection1EconomicAbuseQualifies (.otherIncluded facts)) :
    facts.otherConductFallsWithinEconomicAbuseMeaning := h

example : DVASection1EconomicAbuseQualifies
    (.otherIncluded {
      complainantIdentity := 1
      otherConductFallsWithinEconomicAbuseMeaning := True }) := by
  simp [DVASection1EconomicAbuseQualifies]

example : ¬ DVASection1EconomicAbuseQualifies
    (.otherIncluded {
      complainantIdentity := 1
      otherConductFallsWithinEconomicAbuseMeaning := False }) := by
  simp [DVASection1EconomicAbuseQualifies]

theorem dva_s1_economic_deprivation_requires_resource_and_entitlement_or_necessity
    (f : DVASection1EconomicDeprivationFacts)
    (h : DVASection1EconomicDeprivationQualifies f) :
    f.resourceDeprived ∧
      (f.complainantEntitledToResourceUnderLaw ∨
        f.complainantRequiresResourceOutOfNecessity) :=
  h

theorem dva_s1_economic_disposal_requires_kind_specific_interest_and_no_permission
    (f : DVASection1EconomicDisposalFacts)
    (h : DVASection1EconomicDisposalQualifies f) :
    f.propertyDisposedOf ∧
      (match f.propertyKind with
       | .householdEffects => True
       | .otherProperty => f.complainantHasAnInterestInProperty) ∧
      ¬ f.complainantPermittedDisposal :=
  h

theorem dva_s1_economic_use_requires_complainant_resource_and_no_permission
    (f : DVASection1EconomicUseFacts)
    (h : DVASection1EconomicUseQualifies f) :
    f.financialResourcesBelongToComplainant ∧
      f.financialResourcesUsed ∧
      ¬ f.complainantPermittedUse :=
  h

example : DVASection1EconomicAbuseQualifies
    (.deprivation {
      complainantIdentity := 1
      resourceKind := .educationExpenses
      resourceDeprived := True
      complainantEntitledToResourceUnderLaw := False
      complainantRequiresResourceOutOfNecessity := True }) := by
  simp [DVASection1EconomicAbuseQualifies,
    DVASection1EconomicDeprivationQualifies]

example : ¬ DVASection1EconomicAbuseQualifies
    (.deprivation {
      complainantIdentity := 1
      resourceKind := .householdNecessities
      resourceDeprived := True
      complainantEntitledToResourceUnderLaw := False
      complainantRequiresResourceOutOfNecessity := False }) := by
  simp [DVASection1EconomicAbuseQualifies,
    DVASection1EconomicDeprivationQualifies]

example : DVASection1EconomicAbuseQualifies
    (.disposal {
      complainantIdentity := 1
      propertyKind := .householdEffects
      propertyDisposedOf := True
      complainantHasAnInterestInProperty := True
      complainantPermittedDisposal := False }) := by
  simp [DVASection1EconomicAbuseQualifies,
    DVASection1EconomicDisposalQualifies]

example : ¬ DVASection1EconomicAbuseQualifies
    (.disposal {
      complainantIdentity := 1
      propertyKind := .otherProperty
      propertyDisposedOf := True
      complainantHasAnInterestInProperty := True
      complainantPermittedDisposal := True }) := by
  simp [DVASection1EconomicAbuseQualifies,
    DVASection1EconomicDisposalQualifies]

example : DVASection1EconomicAbuseQualifies
    (.useOfResources {
      complainantIdentity := 1
      financialResourcesBelongToComplainant := True
      financialResourcesUsed := True
      complainantPermittedUse := False }) := by
  simp [DVASection1EconomicAbuseQualifies,
    DVASection1EconomicUseQualifies]

example : ¬ DVASection1EconomicAbuseQualifies
    (.useOfResources {
      complainantIdentity := 1
      financialResourcesBelongToComplainant := True
      financialResourcesUsed := True
      complainantPermittedUse := True }) := by
  simp [DVASection1EconomicAbuseQualifies,
    DVASection1EconomicUseQualifies]

example : DVASection1EconomicAbuseQualifies
    (.coercion {
      complainantIdentity := 1
      coerced := True
      target := .relinquishControlOverAssetsOrIncome }) := by
  simp [DVASection1EconomicAbuseQualifies,
    DVASection1EconomicCoercionQualifies]

example : DVASection1EconomicAbuseQualifies
    (.coercion {
      complainantIdentity := 1
      coerced := True
      target := .signLegalDocumentEnablingAnotherPersonToManageFinances }) := by
  simp [DVASection1EconomicAbuseQualifies,
    DVASection1EconomicCoercionQualifies]

example : ¬ DVASection1EconomicAbuseQualifies
    (.coercion {
      complainantIdentity := 1
      coerced := False
      target := .signLegalDocumentEnablingAnotherPersonToManageFinances }) := by
  simp [DVASection1EconomicAbuseQualifies,
    DVASection1EconomicCoercionQualifies]


example : DVASection1EconomicAbuseQualifies
    (.disposal {
      complainantIdentity := 1
      propertyKind := .householdEffects
      propertyDisposedOf := True
      complainantHasAnInterestInProperty := False
      complainantPermittedDisposal := False }) := by
  simp [DVASection1EconomicAbuseQualifies,
    DVASection1EconomicDisposalQualifies]

example : ¬ DVASection1EconomicAbuseQualifies
    (.disposal {
      complainantIdentity := 1
      propertyKind := .otherProperty
      propertyDisposedOf := True
      complainantHasAnInterestInProperty := False
      complainantPermittedDisposal := False }) := by
  simp [DVASection1EconomicAbuseQualifies,
    DVASection1EconomicDisposalQualifies]


end DomesticViolenceAct
