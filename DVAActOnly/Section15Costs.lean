namespace DomesticViolenceAct

/-!
# DVA section 15: orders as to costs of service and directions

This module formalises only the cost-order conditions and categories stated
in DVA s 15. It does not import tariff rules, regulations, court practice or
external cost law. The s 15(2)(d) reference to s 5B(7) is preserved literally;
it is not silently redirected to s 5B(6)(a).
-/

structure DVASection15DiscretionaryCostsFacts where
  costsOrderDateYYYYMMDD : Nat
  partyIdentity : Nat
  courtHadRegardToRelevantConductOfPartiesAsFarAsRelevant : Prop
  courtSatisfiedPartyActedFrivolouslyVexatiouslyOrUnreasonably : Prop
  courtOrdersCostsAgainstParty : Prop

/-- Original s 15 permitted a discretionary costs order only on the stated
conduct finding. From 14 April 2023, substituted s 15(1) additionally
requires regard to the parties' conduct as far as relevant. -/
def DVASection15DiscretionaryCostsOrderQualifies
    (f : DVASection15DiscretionaryCostsFacts) : Prop :=
  f.courtSatisfiedPartyActedFrivolouslyVexatiouslyOrUnreasonably ∧
  f.courtOrdersCostsAgainstParty ∧
  (f.costsOrderDateYYYYMMDD < 20230414 ∨
    f.courtHadRegardToRelevantConductOfPartiesAsFarAsRelevant)

theorem dva_s15_1_discretionary_costs_requires_stated_conduct_satisfaction
    (f : DVASection15DiscretionaryCostsFacts)
    (h : DVASection15DiscretionaryCostsOrderQualifies f) :
    f.courtSatisfiedPartyActedFrivolouslyVexatiouslyOrUnreasonably :=
  h.1

theorem dva_s15_1_current_version_requires_regard_to_relevant_party_conduct
    (f : DVASection15DiscretionaryCostsFacts)
    (h : DVASection15DiscretionaryCostsOrderQualifies f)
    (hCurrent : f.costsOrderDateYYYYMMDD ≥ 20230414) :
    f.courtHadRegardToRelevantConductOfPartiesAsFarAsRelevant := by
  rcases h.2.2 with hOriginal | hCurrentRegard
  · exact False.elim ((Nat.not_lt_of_ge hCurrent) hOriginal)
  · exact hCurrentRegard

inductive DVASection15MandatoryCostCategory
  | serviceOfProcessOrDocuments
  | obtainingInformationUnderSection5B1b
  | providingInformationReferredToInSection5B6
  | removalOrDisablingAccessToElectronicCommunicationReferredToInSection5B7
  deriving DecidableEq, Repr

def dvaSection15MandatoryCostCategories :
    List DVASection15MandatoryCostCategory :=
  [ .serviceOfProcessOrDocuments
  , .obtainingInformationUnderSection5B1b
  , .providingInformationReferredToInSection5B6
  , .removalOrDisablingAccessToElectronicCommunicationReferredToInSection5B7 ]

theorem dva_s15_2_has_four_enumerated_cost_categories :
    dvaSection15MandatoryCostCategories.length = 4 := by decide

structure DVASection15MandatoryCostsFacts where
  costsOrderDateYYYYMMDD : Nat
  finalProtectionOrderIssuedUnderSection6 : Prop
  respondentIdentity : Nat
  costOrderAgainstRespondentIdentity : Nat
  costOrderMade : Prop
  costCategories : List DVASection15MandatoryCostCategory

/-- Substituted s 15(2), operative from 14 April 2023, requires a costs order
against the respondent whenever a final protection order is issued under
s 6, covering each of the four enumerated statutory cost categories. This
duty is independent of the discretionary s 15(1) conduct finding. -/
def DVASection15MandatoryCostsOrderQualifies
    (f : DVASection15MandatoryCostsFacts) : Prop :=
  (f.costsOrderDateYYYYMMDD ≥ 20230414 ∧
    f.finalProtectionOrderIssuedUnderSection6) →
  (f.costOrderMade ∧
    f.costOrderAgainstRespondentIdentity = f.respondentIdentity ∧
    ∀ category, category ∈ dvaSection15MandatoryCostCategories →
      category ∈ f.costCategories)

theorem dva_s15_2_mandatory_costs_requires_final_protection_order_trigger
    (f : DVASection15MandatoryCostsFacts)
    (h : DVASection15MandatoryCostsOrderQualifies f)
    (hCurrent : f.costsOrderDateYYYYMMDD ≥ 20230414)
    (hFinal : f.finalProtectionOrderIssuedUnderSection6) :
    f.costOrderMade ∧
      f.costOrderAgainstRespondentIdentity = f.respondentIdentity ∧
      ∀ category, category ∈ dvaSection15MandatoryCostCategories →
        category ∈ f.costCategories :=
  h ⟨hCurrent,hFinal⟩

theorem dva_s15_2_mandatory_costs_are_against_respondent
    (f : DVASection15MandatoryCostsFacts)
    (h : DVASection15MandatoryCostsOrderQualifies f)
    (hCurrent : f.costsOrderDateYYYYMMDD ≥ 20230414)
    (hFinal : f.finalProtectionOrderIssuedUnderSection6) :
    f.costOrderAgainstRespondentIdentity = f.respondentIdentity :=
  (h ⟨hCurrent,hFinal⟩).2.1

theorem dva_s15_2_mandatory_costs_include_all_four_enumerated_categories
    (f : DVASection15MandatoryCostsFacts)
    (h : DVASection15MandatoryCostsOrderQualifies f)
    (hCurrent : f.costsOrderDateYYYYMMDD ≥ 20230414)
    (hFinal : f.finalProtectionOrderIssuedUnderSection6) :
    ∀ category, category ∈ dvaSection15MandatoryCostCategories →
      category ∈ f.costCategories :=
  (h ⟨hCurrent,hFinal⟩).2.2

example : DVASection15DiscretionaryCostsOrderQualifies
    { costsOrderDateYYYYMMDD := 20230413
      partyIdentity := 10
      courtHadRegardToRelevantConductOfPartiesAsFarAsRelevant := False
      courtSatisfiedPartyActedFrivolouslyVexatiouslyOrUnreasonably := True
      courtOrdersCostsAgainstParty := True } := by
  simp [DVASection15DiscretionaryCostsOrderQualifies]

example : DVASection15DiscretionaryCostsOrderQualifies
    { costsOrderDateYYYYMMDD := 20230414
      partyIdentity := 10
      courtHadRegardToRelevantConductOfPartiesAsFarAsRelevant := True
      courtSatisfiedPartyActedFrivolouslyVexatiouslyOrUnreasonably := True
      courtOrdersCostsAgainstParty := True } := by
  simp [DVASection15DiscretionaryCostsOrderQualifies]

example : ¬ DVASection15DiscretionaryCostsOrderQualifies
    { costsOrderDateYYYYMMDD := 20230414
      partyIdentity := 10
      courtHadRegardToRelevantConductOfPartiesAsFarAsRelevant := False
      courtSatisfiedPartyActedFrivolouslyVexatiouslyOrUnreasonably := True
      courtOrdersCostsAgainstParty := True } := by
  simp [DVASection15DiscretionaryCostsOrderQualifies]

example : DVASection15MandatoryCostsOrderQualifies
    { costsOrderDateYYYYMMDD := 20230414
      finalProtectionOrderIssuedUnderSection6 := True
      respondentIdentity := 20
      costOrderAgainstRespondentIdentity := 20
      costOrderMade := True
      costCategories := dvaSection15MandatoryCostCategories } := by
  simp [DVASection15MandatoryCostsOrderQualifies,
    dvaSection15MandatoryCostCategories]

example : ¬ DVASection15MandatoryCostsOrderQualifies
    { costsOrderDateYYYYMMDD := 20230414
      finalProtectionOrderIssuedUnderSection6 := True
      respondentIdentity := 20
      costOrderAgainstRespondentIdentity := 20
      costOrderMade := False
      costCategories := dvaSection15MandatoryCostCategories } := by
  simp [DVASection15MandatoryCostsOrderQualifies]

example : ¬ DVASection15MandatoryCostsOrderQualifies
    { costsOrderDateYYYYMMDD := 20230414
      finalProtectionOrderIssuedUnderSection6 := True
      respondentIdentity := 20
      costOrderAgainstRespondentIdentity := 21
      costOrderMade := True
      costCategories := dvaSection15MandatoryCostCategories } := by
  simp [DVASection15MandatoryCostsOrderQualifies,
    dvaSection15MandatoryCostCategories]

example : ¬ DVASection15MandatoryCostsOrderQualifies
    { costsOrderDateYYYYMMDD := 20230414
      finalProtectionOrderIssuedUnderSection6 := True
      respondentIdentity := 20
      costOrderAgainstRespondentIdentity := 20
      costOrderMade := True
      costCategories :=
        [ .serviceOfProcessOrDocuments
        , .obtainingInformationUnderSection5B1b
        , .providingInformationReferredToInSection5B6 ] } := by
  simp [DVASection15MandatoryCostsOrderQualifies,
    dvaSection15MandatoryCostCategories]

example : DVASection15MandatoryCostsOrderQualifies
    { costsOrderDateYYYYMMDD := 20230413
      finalProtectionOrderIssuedUnderSection6 := True
      respondentIdentity := 20
      costOrderAgainstRespondentIdentity := 20
      costOrderMade := False
      costCategories := [] } := by
  simp [DVASection15MandatoryCostsOrderQualifies]

end DomesticViolenceAct
