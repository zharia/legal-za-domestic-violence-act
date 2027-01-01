namespace DomesticViolenceAct

/-!
# DVA section 15: orders as to costs of service and directions

This module formalises only the cost-order conditions and categories stated
in DVA s 15. It does not import tariff rules, regulations, court practice or
external cost law. The s 15(2)(d) reference to s 5B(7) is preserved literally;
it is not silently redirected to s 5B(6)(a).
-/

structure DVASection15DiscretionaryCostsFacts where
  proceedingsUnderThisAct : Prop
  partyIdentity : Nat
  costOrderAgainstPartyIdentity : Nat
  courtHadRegardToRelevantConductOfPartiesAsFarAsRelevant : Prop
  courtSatisfiedPartyActedFrivolouslyVexatiouslyOrUnreasonably : Prop
  courtOrdersCostsAgainstParty : Prop

/-- Current s 15(1): where the court makes a discretionary costs
order, it must be satisfied that the party acted frivolously, vexatiously
or unreasonably, have regard to the parties' conduct as far as relevant,
and direct the order against that same party. -/
def DVASection15DiscretionaryCostsOrderQualifies
    (f : DVASection15DiscretionaryCostsFacts) : Prop :=
  f.courtOrdersCostsAgainstParty →
    (f.proceedingsUnderThisAct ∧
      f.courtSatisfiedPartyActedFrivolouslyVexatiouslyOrUnreasonably ∧
      f.courtHadRegardToRelevantConductOfPartiesAsFarAsRelevant ∧
      f.costOrderAgainstPartyIdentity = f.partyIdentity)

theorem dva_s15_1_costs_order_requires_DVA_proceedings
    (f : DVASection15DiscretionaryCostsFacts)
    (h : DVASection15DiscretionaryCostsOrderQualifies f)
    (hOrder : f.courtOrdersCostsAgainstParty) :
    f.proceedingsUnderThisAct :=
  (h hOrder).1

theorem dva_s15_1_rejects_cost_order_outside_DVA_proceedings
    (f : DVASection15DiscretionaryCostsFacts)
    (hOrder : f.courtOrdersCostsAgainstParty)
    (hNotDVA : ¬ f.proceedingsUnderThisAct) :
    ¬ DVASection15DiscretionaryCostsOrderQualifies f := by
  intro h
  exact hNotDVA (dva_s15_1_costs_order_requires_DVA_proceedings f h hOrder)

theorem dva_s15_1_order_requires_stated_conduct_and_relevant_regard
    (f : DVASection15DiscretionaryCostsFacts)
    (h : DVASection15DiscretionaryCostsOrderQualifies f)
    (hOrder : f.courtOrdersCostsAgainstParty) :
    f.courtSatisfiedPartyActedFrivolouslyVexatiouslyOrUnreasonably ∧
      f.courtHadRegardToRelevantConductOfPartiesAsFarAsRelevant ∧
      f.costOrderAgainstPartyIdentity = f.partyIdentity := by
  rcases h hOrder with ⟨_,hConduct,hRegard,hParty⟩
  exact ⟨hConduct,hRegard,hParty⟩

theorem dva_s15_1_discretionary_costs_requires_stated_conduct_satisfaction
    (f : DVASection15DiscretionaryCostsFacts)
    (h : DVASection15DiscretionaryCostsOrderQualifies f)
    (hOrder : f.courtOrdersCostsAgainstParty) :
    f.courtSatisfiedPartyActedFrivolouslyVexatiouslyOrUnreasonably :=
  (h hOrder).2.1

theorem dva_s15_1_current_order_requires_regard_to_relevant_party_conduct
    (f : DVASection15DiscretionaryCostsFacts)
    (h : DVASection15DiscretionaryCostsOrderQualifies f)
    (hOrder : f.courtOrdersCostsAgainstParty) :
    f.courtHadRegardToRelevantConductOfPartiesAsFarAsRelevant :=
  (h hOrder).2.2.1


theorem dva_s15_1_costs_order_targets_same_assessed_party
    (f : DVASection15DiscretionaryCostsFacts)
    (h : DVASection15DiscretionaryCostsOrderQualifies f)
    (hOrder : f.courtOrdersCostsAgainstParty) :
    f.costOrderAgainstPartyIdentity = f.partyIdentity :=
  (h hOrder).2.2.2


example : ¬ DVASection15DiscretionaryCostsOrderQualifies
    {
      proceedingsUnderThisAct := True
      partyIdentity := 10
      costOrderAgainstPartyIdentity := 11
      courtHadRegardToRelevantConductOfPartiesAsFarAsRelevant := False
      courtSatisfiedPartyActedFrivolouslyVexatiouslyOrUnreasonably := True
      courtOrdersCostsAgainstParty := True } := by
  simp [DVASection15DiscretionaryCostsOrderQualifies]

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

theorem dva_s15_2_mandatory_cost_categories_have_no_duplicates :
    dvaSection15MandatoryCostCategories.Nodup := by
  decide

structure DVASection15MandatoryCostsFacts where
  finalProtectionOrderIssuedUnderSection6 : Prop
  finalProtectionOrderIdentity : Nat
  finalProtectionOrderCourtIdentity : Nat
  respondentIdentity : Nat
  costOrderFinalProtectionOrderIdentity : Nat
  costOrderCourtIdentity : Nat
  costOrderAgainstRespondentIdentity : Nat
  costOrderMade : Prop
  costCategories : List DVASection15MandatoryCostCategory

/-- Current s 15(2) requires a costs order
against the respondent whenever a final protection order is issued under
s 6, covering each of the four enumerated statutory cost categories. This
duty is independent of the discretionary s 15(1) conduct finding. -/
def DVASection15MandatoryCostsOrderQualifies
    (f : DVASection15MandatoryCostsFacts) : Prop :=
  f.finalProtectionOrderIssuedUnderSection6 →
  (f.costOrderMade ∧
    f.costOrderAgainstRespondentIdentity = f.respondentIdentity ∧
    f.costOrderFinalProtectionOrderIdentity = f.finalProtectionOrderIdentity ∧
    f.costOrderCourtIdentity = f.finalProtectionOrderCourtIdentity ∧
    ∀ category, category ∈ dvaSection15MandatoryCostCategories →
      category ∈ f.costCategories)

theorem dva_s15_2_mandatory_costs_requires_final_protection_order_trigger
    (f : DVASection15MandatoryCostsFacts)
    (h : DVASection15MandatoryCostsOrderQualifies f)
    (hFinal : f.finalProtectionOrderIssuedUnderSection6) :
    f.costOrderMade ∧
      f.costOrderAgainstRespondentIdentity = f.respondentIdentity ∧
      f.costOrderFinalProtectionOrderIdentity = f.finalProtectionOrderIdentity ∧
      f.costOrderCourtIdentity = f.finalProtectionOrderCourtIdentity ∧
      ∀ category, category ∈ dvaSection15MandatoryCostCategories →
        category ∈ f.costCategories :=
  h hFinal

theorem dva_s15_2_mandatory_costs_are_against_respondent
    (f : DVASection15MandatoryCostsFacts)
    (h : DVASection15MandatoryCostsOrderQualifies f)
    (hFinal : f.finalProtectionOrderIssuedUnderSection6) :
    f.costOrderAgainstRespondentIdentity = f.respondentIdentity :=
  (h hFinal).2.1

theorem dva_s15_2_mandatory_costs_bind_same_final_order_and_court
    (f : DVASection15MandatoryCostsFacts)
    (h : DVASection15MandatoryCostsOrderQualifies f)
    (hFinal : f.finalProtectionOrderIssuedUnderSection6) :
    f.costOrderFinalProtectionOrderIdentity = f.finalProtectionOrderIdentity ∧
      f.costOrderCourtIdentity = f.finalProtectionOrderCourtIdentity :=
  ⟨(h hFinal).2.2.1, (h hFinal).2.2.2.1⟩

theorem dva_s15_2_mandatory_costs_include_all_four_enumerated_categories
    (f : DVASection15MandatoryCostsFacts)
    (h : DVASection15MandatoryCostsOrderQualifies f)
    (hFinal : f.finalProtectionOrderIssuedUnderSection6) :
    ∀ category, category ∈ dvaSection15MandatoryCostCategories →
      category ∈ f.costCategories :=
  (h hFinal).2.2.2.2

example : DVASection15DiscretionaryCostsOrderQualifies
    {
      proceedingsUnderThisAct := False
      partyIdentity := 10
      costOrderAgainstPartyIdentity := 11
      courtHadRegardToRelevantConductOfPartiesAsFarAsRelevant := False
      courtSatisfiedPartyActedFrivolouslyVexatiouslyOrUnreasonably := False
      courtOrdersCostsAgainstParty := False } := by
  simp [DVASection15DiscretionaryCostsOrderQualifies]

example : DVASection15DiscretionaryCostsOrderQualifies
    {
      proceedingsUnderThisAct := True
      partyIdentity := 10
      costOrderAgainstPartyIdentity := 10
      courtHadRegardToRelevantConductOfPartiesAsFarAsRelevant := True
      courtSatisfiedPartyActedFrivolouslyVexatiouslyOrUnreasonably := True
      courtOrdersCostsAgainstParty := True } := by
  simp [DVASection15DiscretionaryCostsOrderQualifies]

example : ¬ DVASection15DiscretionaryCostsOrderQualifies
    {
      proceedingsUnderThisAct := True
      partyIdentity := 10
      costOrderAgainstPartyIdentity := 10
      courtHadRegardToRelevantConductOfPartiesAsFarAsRelevant := True
      courtSatisfiedPartyActedFrivolouslyVexatiouslyOrUnreasonably := False
      courtOrdersCostsAgainstParty := True } := by
  simp [DVASection15DiscretionaryCostsOrderQualifies]

example : ¬ DVASection15DiscretionaryCostsOrderQualifies
    {
      proceedingsUnderThisAct := True
      partyIdentity := 10
      costOrderAgainstPartyIdentity := 10
      courtHadRegardToRelevantConductOfPartiesAsFarAsRelevant := False
      courtSatisfiedPartyActedFrivolouslyVexatiouslyOrUnreasonably := True
      courtOrdersCostsAgainstParty := True } := by
  simp [DVASection15DiscretionaryCostsOrderQualifies]

example : DVASection15MandatoryCostsOrderQualifies
    {
      finalProtectionOrderIssuedUnderSection6 := True
      finalProtectionOrderIdentity := 150
      finalProtectionOrderCourtIdentity := 1
      respondentIdentity := 20
      costOrderFinalProtectionOrderIdentity := 150
      costOrderCourtIdentity := 1
      costOrderAgainstRespondentIdentity := 20
      costOrderMade := True
      costCategories := dvaSection15MandatoryCostCategories } := by
  simp [DVASection15MandatoryCostsOrderQualifies,
    dvaSection15MandatoryCostCategories]

example : ¬ DVASection15MandatoryCostsOrderQualifies
    {
      finalProtectionOrderIssuedUnderSection6 := True
      finalProtectionOrderIdentity := 150
      finalProtectionOrderCourtIdentity := 1
      respondentIdentity := 20
      costOrderFinalProtectionOrderIdentity := 150
      costOrderCourtIdentity := 1
      costOrderAgainstRespondentIdentity := 20
      costOrderMade := False
      costCategories := dvaSection15MandatoryCostCategories } := by
  simp [DVASection15MandatoryCostsOrderQualifies]

example : ¬ DVASection15MandatoryCostsOrderQualifies
    {
      finalProtectionOrderIssuedUnderSection6 := True
      finalProtectionOrderIdentity := 150
      finalProtectionOrderCourtIdentity := 1
      respondentIdentity := 20
      costOrderFinalProtectionOrderIdentity := 150
      costOrderCourtIdentity := 1
      costOrderAgainstRespondentIdentity := 21
      costOrderMade := True
      costCategories := dvaSection15MandatoryCostCategories } := by
  simp [DVASection15MandatoryCostsOrderQualifies,
    dvaSection15MandatoryCostCategories]

example : ¬ DVASection15MandatoryCostsOrderQualifies
    {
      finalProtectionOrderIssuedUnderSection6 := True
      finalProtectionOrderIdentity := 150
      finalProtectionOrderCourtIdentity := 1
      respondentIdentity := 20
      costOrderFinalProtectionOrderIdentity := 150
      costOrderCourtIdentity := 1
      costOrderAgainstRespondentIdentity := 20
      costOrderMade := True
      costCategories :=
        [ .serviceOfProcessOrDocuments
        , .obtainingInformationUnderSection5B1b
        , .providingInformationReferredToInSection5B6 ] } := by
  simp [DVASection15MandatoryCostsOrderQualifies,
    dvaSection15MandatoryCostCategories]

example : DVASection15MandatoryCostsOrderQualifies
    {
      finalProtectionOrderIssuedUnderSection6 := False
      finalProtectionOrderIdentity := 150
      finalProtectionOrderCourtIdentity := 1
      respondentIdentity := 20
      costOrderFinalProtectionOrderIdentity := 150
      costOrderCourtIdentity := 1
      costOrderAgainstRespondentIdentity := 20
      costOrderMade := False
      costCategories := [] } := by
  simp [DVASection15MandatoryCostsOrderQualifies]

example : ¬ DVASection15MandatoryCostsOrderQualifies
    {
      finalProtectionOrderIssuedUnderSection6 := True
      finalProtectionOrderIdentity := 150
      finalProtectionOrderCourtIdentity := 1
      respondentIdentity := 20
      costOrderFinalProtectionOrderIdentity := 150
      costOrderCourtIdentity := 1
      costOrderAgainstRespondentIdentity := 20
      costOrderMade := True
      costCategories :=
        [ .obtainingInformationUnderSection5B1b
        , .providingInformationReferredToInSection5B6
        , .removalOrDisablingAccessToElectronicCommunicationReferredToInSection5B7 ] } := by
  simp [DVASection15MandatoryCostsOrderQualifies,
    dvaSection15MandatoryCostCategories]

example : ¬ DVASection15MandatoryCostsOrderQualifies
    {
      finalProtectionOrderIssuedUnderSection6 := True
      finalProtectionOrderIdentity := 150
      finalProtectionOrderCourtIdentity := 1
      respondentIdentity := 20
      costOrderFinalProtectionOrderIdentity := 150
      costOrderCourtIdentity := 1
      costOrderAgainstRespondentIdentity := 20
      costOrderMade := True
      costCategories :=
        [ .serviceOfProcessOrDocuments
        , .providingInformationReferredToInSection5B6
        , .removalOrDisablingAccessToElectronicCommunicationReferredToInSection5B7 ] } := by
  simp [DVASection15MandatoryCostsOrderQualifies,
    dvaSection15MandatoryCostCategories]

example : ¬ DVASection15MandatoryCostsOrderQualifies
    {
      finalProtectionOrderIssuedUnderSection6 := True
      finalProtectionOrderIdentity := 150
      finalProtectionOrderCourtIdentity := 1
      respondentIdentity := 20
      costOrderFinalProtectionOrderIdentity := 150
      costOrderCourtIdentity := 1
      costOrderAgainstRespondentIdentity := 20
      costOrderMade := True
      costCategories :=
        [ .serviceOfProcessOrDocuments
        , .obtainingInformationUnderSection5B1b
        , .removalOrDisablingAccessToElectronicCommunicationReferredToInSection5B7 ] } := by
  simp [DVASection15MandatoryCostsOrderQualifies,
    dvaSection15MandatoryCostCategories]


example : ¬ DVASection15MandatoryCostsOrderQualifies
    { finalProtectionOrderIssuedUnderSection6 := True
      finalProtectionOrderIdentity := 150
      finalProtectionOrderCourtIdentity := 1
      respondentIdentity := 20
      costOrderFinalProtectionOrderIdentity := 151
      costOrderCourtIdentity := 1
      costOrderAgainstRespondentIdentity := 20
      costOrderMade := True
      costCategories := dvaSection15MandatoryCostCategories } := by
  simp [DVASection15MandatoryCostsOrderQualifies,
    dvaSection15MandatoryCostCategories]

example : ¬ DVASection15MandatoryCostsOrderQualifies
    { finalProtectionOrderIssuedUnderSection6 := True
      finalProtectionOrderIdentity := 150
      finalProtectionOrderCourtIdentity := 1
      respondentIdentity := 20
      costOrderFinalProtectionOrderIdentity := 150
      costOrderCourtIdentity := 2
      costOrderAgainstRespondentIdentity := 20
      costOrderMade := True
      costCategories := dvaSection15MandatoryCostCategories } := by
  simp [DVASection15MandatoryCostsOrderQualifies,
    dvaSection15MandatoryCostCategories]

end DomesticViolenceAct
