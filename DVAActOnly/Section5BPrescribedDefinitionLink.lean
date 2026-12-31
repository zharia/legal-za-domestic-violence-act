import DVAActOnly.Definitions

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

end DomesticViolenceAct
