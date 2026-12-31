import DVAActOnly.Section5BProviderDuties

namespace DomesticViolenceAct

/-!
# Section 1 "prescribed" definition — section 5B consumers

This bridge covers the DVA's own uses of "prescribed" in section 5B.
It requires each occurred form/manner event to be supported by evidence
that the relevant matter is provided for by a regulation made under DVA
section 19. The regulation, prescribed form, service procedure and their
contents remain opaque; no delegated instrument is imported.
-/

/-- Every current s 5B form/manner use of the defined term "prescribed". -/
inductive DVASection5BPrescribedUse
  | directionForm
  | informationFurnishingManner
  | informationAffidavitForm
  | directionServiceManner
  | providerApplicationManner
  | providerApplicationAffidavitForm
  | providerApplicationAdditionalEvidenceManner
  | providerApplicationOutcomeNoticeForm
  | providerApplicationOutcomeNoticeManner
  | removalOrderForm
  | removalOrderManner
  | providerChallengeManner
  | providerChallengeAffidavitForm
  | challengeAdditionalEvidenceManner
  | challengeAdditionalEvidenceAffidavitForm
  | challengeOutcomeNoticeForm
  | challengeOutcomeNoticeManner
  | providerListChangeNotificationManner
  | providerListProvisionManner
  deriving DecidableEq, Repr

/-- Map each s 5B-specific use-site into the bounded section 1 consumer
inventory. -/
def DVASection5BPrescribedUse.toSection1ConsumerUse :
    DVASection5BPrescribedUse → DVASection1PrescribedConsumerUse
  | .directionForm => .section5BDirectionForm
  | .informationFurnishingManner => .section5BInformationFurnishingManner
  | .informationAffidavitForm => .section5BInformationAffidavitForm
  | .directionServiceManner => .section5BDirectionServiceManner
  | .providerApplicationManner => .section5BProviderApplicationManner
  | .providerApplicationAffidavitForm => .section5BProviderApplicationAffidavitForm
  | .providerApplicationAdditionalEvidenceManner =>
      .section5BProviderApplicationAdditionalEvidenceManner
  | .providerApplicationOutcomeNoticeForm => .section5BProviderApplicationOutcomeNoticeForm
  | .providerApplicationOutcomeNoticeManner => .section5BProviderApplicationOutcomeNoticeManner
  | .removalOrderForm => .section5BRemovalOrderForm
  | .removalOrderManner => .section5BRemovalOrderManner
  | .providerChallengeManner => .section5BProviderChallengeManner
  | .providerChallengeAffidavitForm => .section5BProviderChallengeAffidavitForm
  | .challengeAdditionalEvidenceManner => .section5BChallengeAdditionalEvidenceManner
  | .challengeAdditionalEvidenceAffidavitForm => .section5BChallengeAdditionalEvidenceAffidavitForm
  | .challengeOutcomeNoticeForm => .section5BChallengeOutcomeNoticeForm
  | .challengeOutcomeNoticeManner => .section5BChallengeOutcomeNoticeManner
  | .providerListChangeNotificationManner => .section5BProviderListChangeNotificationManner
  | .providerListProvisionManner => .section5BProviderListProvisionManner

theorem dva_s5b_prescribed_consumer_use_maps_into_section1_inventory
    (useSite : DVASection5BPrescribedUse) :
    useSite.toSection1ConsumerUse ∈ dvaSection1PrescribedConsumerUses := by
  cases useSite <;> decide

def dvaSection5BPrescribedUses : List DVASection5BPrescribedUse :=
  [ .directionForm
  , .informationFurnishingManner
  , .informationAffidavitForm
  , .directionServiceManner
  , .providerApplicationManner
  , .providerApplicationAffidavitForm
  , .providerApplicationAdditionalEvidenceManner
  , .providerApplicationOutcomeNoticeForm
  , .providerApplicationOutcomeNoticeManner
  , .removalOrderForm
  , .removalOrderManner
  , .providerChallengeManner
  , .providerChallengeAffidavitForm
  , .challengeAdditionalEvidenceManner
  , .challengeAdditionalEvidenceAffidavitForm
  , .challengeOutcomeNoticeForm
  , .challengeOutcomeNoticeManner
  , .providerListChangeNotificationManner
  , .providerListProvisionManner
  ]

theorem dva_s5b_prescribed_use_inventory_has_nineteen_entries :
    dvaSection5BPrescribedUses.length = 19 := by decide

/-- The inventory has no duplicate use-sites. -/
theorem dva_s5b_prescribed_use_inventory_nodup :
    dvaSection5BPrescribedUses.Nodup := by decide

/-- Every constructor in the current s 5B prescribed-use type is inventoried. -/
theorem dva_s5b_prescribed_use_inventory_complete :
    ∀ use : DVASection5BPrescribedUse, use ∈ dvaSection5BPrescribedUses := by
  intro use
  cases use <;> simp [dvaSection5BPrescribedUses]

/-- Evidence that one specific section 5B event's form or manner is
"prescribed" within the DVA section 1 definition. -/
structure DVASection5BPrescribedUseEvidence where
  use : DVASection5BPrescribedUse
  eventIdentity : Nat
  matterIdentity : Nat
  prescribedMatter : DVASection1PrescribedEvidence

def DVASection5BPrescribedUseEvidenceQualifies
    (evidence : DVASection5BPrescribedUseEvidence)
    (expectedUse : DVASection5BPrescribedUse)
    (expectedEventIdentity expectedMatterIdentity : Nat) : Prop :=
  evidence.use = expectedUse ∧
    evidence.eventIdentity = expectedEventIdentity ∧
    evidence.matterIdentity = expectedMatterIdentity ∧
    evidence.prescribedMatter.matterIdentity = expectedMatterIdentity ∧
    DVASection1PrescribedQualifies evidence.prescribedMatter

/-- The use flags are conditional: evidence is required only when the
corresponding statutory form/manner event occurs. The evidence remains
event- and matter-bound, and the s 1 definition is applied at every use. -/
structure DVASection5BPrescribedUseFacts where
  eventOccurs : DVASection5BPrescribedUse → Prop
  eventIdentity : DVASection5BPrescribedUse → Nat
  matterIdentity : DVASection5BPrescribedUse → Nat
  evidence : DVASection5BPrescribedUse → DVASection5BPrescribedUseEvidence

def DVASection5BPrescribedDefinitionLinkQualifies
    (facts : DVASection5BPrescribedUseFacts) : Prop :=
  ∀ use, facts.eventOccurs use →
    DVASection5BPrescribedUseEvidenceQualifies
      (facts.evidence use) use
      (facts.eventIdentity use) (facts.matterIdentity use)

theorem dva_s5b_prescribed_consumer_requires_section19_regulation
    (facts : DVASection5BPrescribedUseFacts)
    (h : DVASection5BPrescribedDefinitionLinkQualifies facts)
    (use : DVASection5BPrescribedUse)
    (hOccurs : facts.eventOccurs use) :
    DVASection1PrescribedQualifies (facts.evidence use).prescribedMatter := by
  rcases h use hOccurs with ⟨_, _, _, _, hPrescribed⟩
  exact hPrescribed

private def s5bPrescribedEvidenceFor
    (use : DVASection5BPrescribedUse) :
    DVASection5BPrescribedUseEvidence :=
  { use := use
    eventIdentity := 17
    matterIdentity := 29
    prescribedMatter :=
      { matterIdentity := 29
        providedForBySection19Regulation := True } }

private def s5bPrescribedFixture : DVASection5BPrescribedUseFacts :=
  { eventOccurs := fun _ => True
    eventIdentity := fun _ => 17
    matterIdentity := fun _ => 29
    evidence := s5bPrescribedEvidenceFor }

example : DVASection5BPrescribedDefinitionLinkQualifies
    s5bPrescribedFixture := by
  intro use hOccurs
  simp [DVASection5BPrescribedUseEvidenceQualifies,
    s5bPrescribedFixture,s5bPrescribedEvidenceFor,
    DVASection1PrescribedQualifies]

private def s5bPrescribedWrongEventEvidenceFor
    (use : DVASection5BPrescribedUse) :
    DVASection5BPrescribedUseEvidence :=
  if use = .directionForm then
    { (s5bPrescribedEvidenceFor use) with eventIdentity := 99 }
  else s5bPrescribedEvidenceFor use

private def s5bPrescribedWrongEventFixture : DVASection5BPrescribedUseFacts :=
  { s5bPrescribedFixture with evidence := s5bPrescribedWrongEventEvidenceFor }

example : ¬ DVASection5BPrescribedDefinitionLinkQualifies
    s5bPrescribedWrongEventFixture := by
  intro h
  have hDirection := h .directionForm (by simp [s5bPrescribedWrongEventFixture,
    s5bPrescribedFixture])
  have hEvent := hDirection.2.1
  simp [s5bPrescribedWrongEventFixture,s5bPrescribedFixture,
    s5bPrescribedWrongEventEvidenceFor,s5bPrescribedEvidenceFor] at hEvent

private def s5bPrescribedUnprovidedEvidenceFor
    (use : DVASection5BPrescribedUse) :
    DVASection5BPrescribedUseEvidence :=
  if use = .directionForm then
    { (s5bPrescribedEvidenceFor use) with
      prescribedMatter :=
        { matterIdentity := 29
          providedForBySection19Regulation := False } }
  else s5bPrescribedEvidenceFor use

private def s5bPrescribedUnprovidedFixture : DVASection5BPrescribedUseFacts :=
  { s5bPrescribedFixture with evidence := s5bPrescribedUnprovidedEvidenceFor }

example : ¬ DVASection5BPrescribedDefinitionLinkQualifies
    s5bPrescribedUnprovidedFixture := by
  intro h
  have hDirection := h .directionForm (by simp [s5bPrescribedUnprovidedFixture,
    s5bPrescribedFixture])
  have hPrescribed := hDirection.2.2.2.2
  simp [s5bPrescribedUnprovidedFixture,s5bPrescribedFixture,
    s5bPrescribedUnprovidedEvidenceFor,s5bPrescribedEvidenceFor,
    DVASection1PrescribedQualifies] at hPrescribed

private def s5bPrescribedWrongMatterEvidenceFor
    (use : DVASection5BPrescribedUse) :
    DVASection5BPrescribedUseEvidence :=
  if use = .directionForm then
    { (s5bPrescribedEvidenceFor use) with matterIdentity := 30 }
  else s5bPrescribedEvidenceFor use

private def s5bPrescribedWrongMatterFixture : DVASection5BPrescribedUseFacts :=
  { s5bPrescribedFixture with evidence := s5bPrescribedWrongMatterEvidenceFor }

example : ¬ DVASection5BPrescribedDefinitionLinkQualifies
    s5bPrescribedWrongMatterFixture := by
  intro h
  have hDirection := h .directionForm (by simp [s5bPrescribedWrongMatterFixture,
    s5bPrescribedFixture])
  have hMatter := hDirection.2.2.1
  simp [s5bPrescribedWrongMatterFixture,s5bPrescribedFixture,
    s5bPrescribedWrongMatterEvidenceFor,s5bPrescribedEvidenceFor] at hMatter


/-! ## Operational join — section 5B(2) prescribed service -/

/-- The s 5B(2) prescribed-service evidence is joined to the actual direction
service record. The alternative court-ordered service route remains available
without demanding prescribed-service evidence. -/
structure DVASection5BDirectionServicePrescribedLinkFacts where
  serviceFacts : DVASection5BDirectionServiceFacts
  prescribedServiceEvidence : DVASection5BPrescribedUseEvidence
  prescribedServiceMatterIdentity : Nat

def DVASection5BDirectionServicePrescribedLinked
    (facts : DVASection5BDirectionServicePrescribedLinkFacts) : Prop :=
  DVASection5BDirectionServiceCompliant facts.serviceFacts ∧
    (facts.serviceFacts.prescribedServiceMethodUsed →
      DVASection5BPrescribedUseEvidenceQualifies
        facts.prescribedServiceEvidence .directionServiceManner
        facts.serviceFacts.directionIdentity
        facts.prescribedServiceMatterIdentity)

theorem dva_s5b_2_prescribed_service_uses_section1_definition
    (facts : DVASection5BDirectionServicePrescribedLinkFacts)
    (h : DVASection5BDirectionServicePrescribedLinked facts)
    (hPrescribedService : facts.serviceFacts.prescribedServiceMethodUsed) :
    DVASection1PrescribedQualifies
      facts.prescribedServiceEvidence.prescribedMatter := by
  exact (h.2 hPrescribedService).2.2.2.2

theorem dva_s5b_2_prescribed_service_rejects_wrong_direction
    (facts : DVASection5BDirectionServicePrescribedLinkFacts)
    (hPrescribedService : facts.serviceFacts.prescribedServiceMethodUsed)
    (hWrongDirection :
      facts.prescribedServiceEvidence.eventIdentity ≠
        facts.serviceFacts.directionIdentity) :
    ¬ DVASection5BDirectionServicePrescribedLinked facts := by
  intro h
  exact hWrongDirection (h.2 hPrescribedService).2.1

/-- The s 5B(2) alternative-service branch remains valid without an
s 1 prescribed-manner evidence item, because the prescribed-service event
did not occur. -/
theorem dva_s5b_2_alternative_service_does_not_require_prescribed_evidence
    (facts : DVASection5BDirectionServicePrescribedLinkFacts)
    (hService : DVASection5BDirectionServiceCompliant facts.serviceFacts)
    (hAlternative : ¬ facts.serviceFacts.prescribedServiceMethodUsed) :
    DVASection5BDirectionServicePrescribedLinked facts := by
  exact ⟨hService, fun hUsed => False.elim (hAlternative hUsed)⟩

end DomesticViolenceAct
