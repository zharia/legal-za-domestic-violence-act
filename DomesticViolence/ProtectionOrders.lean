import DomesticViolence.Definitions
import DomesticViolence.FinalOrders

namespace DomesticViolenceAct

/-- Section 7(1): the enumerated classes of prohibition that may be
included in a protection order. -/
inductive Section7Prohibition
  | committingOrAttemptingDomesticViolence
  | enlistingAnotherPerson
  | enteringSharedResidence
  | enteringSpecifiedPartOfSharedResidence
  | enteringComplainantResidence
  | enteringWorkplaceOrStudyPlace
  | preventingComplainantFromEnteringOrRemaining
  | disclosingSpecifiedCommunication
  | otherSpecifiedAct
  deriving DecidableEq, Repr

structure Section7ProhibitionFacts where
  complainantIdentity : Person := 0
  respondentIdentity : Person := 0
  prohibition : Section7Prohibition
  bestInterestsOfComplainant : Prop

def Section7ProhibitionPermitted (f : Section7ProhibitionFacts) : Prop :=
  (f.prohibition = .enteringSharedResidence ∨
    f.prohibition = .enteringSpecifiedPartOfSharedResidence) →
    f.bestInterestsOfComplainant


/-- Section 1 residence-definition evidence for the three s 7 prohibitions
that name a residence. The relation record binds the place to the same
complainant/respondent pair; a shared-residence prohibition requires the
shared route, while the complainant-residence route requires the complainant's
own residential use. -/
structure Section7ResidenceDefinitionLink where
  facts : Section7ProhibitionFacts
  residenceEvidence : Option Residence
  relationEvidence : Option ResidenceRelation

def Section7SharedResidenceDefinitionLinked
    (link : Section7ResidenceDefinitionLink) : Prop :=
  ∃ residence, link.residenceEvidence = some residence ∧
    IsDvaResidence residence ∧
    ∃ relation, link.relationEvidence = some relation ∧
      relation.residenceId = residence.id ∧
      relation.complainant = link.facts.complainantIdentity ∧
      relation.respondent = link.facts.respondentIdentity ∧
      relation.shared

def Section7ComplainantResidenceDefinitionLinked
    (link : Section7ResidenceDefinitionLink) : Prop :=
  ∃ residence, link.residenceEvidence = some residence ∧
    IsDvaResidence residence ∧
    ∃ relation, link.relationEvidence = some relation ∧
      relation.residenceId = residence.id ∧
      relation.complainant = link.facts.complainantIdentity ∧
      relation.complainantUsesResidence

def Section7ResidenceDefinitionLinkedCompliant
    (link : Section7ResidenceDefinitionLink) : Prop :=
  Section7ProhibitionPermitted link.facts ∧
    (match link.facts.prohibition with
     | .enteringSharedResidence | .enteringSpecifiedPartOfSharedResidence =>
         Section7SharedResidenceDefinitionLinked link
     | .enteringComplainantResidence =>
         Section7ComplainantResidenceDefinitionLinked link
     | _ => True)

/-- The two distinct communication objects named by s 7(1)(gA):
an electronic communication, or a non-electronic communication made
available under the order. The second route consumes the DVA's general
"communication" definition, which expressly excludes electronic
communications. -/
inductive Section7CommunicationEvidence
  | electronic (identity : Nat) (qualification : ElectronicCommunicationQualification)
  | nonElectronic (identity : Nat) (qualification : CommunicationQualification)

def Section7CommunicationEvidence.identity :
    Section7CommunicationEvidence → Nat
  | .electronic identity _ => identity
  | .nonElectronic identity _ => identity

def Section7CommunicationEvidence.Qualifies :
    Section7CommunicationEvidence → Prop
  | .electronic _ qualification => IsDvaElectronicCommunication qualification
  | .nonElectronic _ qualification => IsDvaCommunication qualification

/-- Definition-to-consumer link for the s 7(1)(gA) prohibition. The
communication must be identified in the protection order, the selected
evidence must satisfy the correct s 1 definition, and both records must
refer to the same communication. -/
structure Section7CommunicationDefinitionLink where
  prohibitionFacts : Section7ProhibitionFacts
  communicationEvidence : Section7CommunicationEvidence
  specifiedCommunicationIdentity : Nat
  specifiedInProtectionOrder : Prop

def Section7CommunicationDefinitionLinkedCompliant
    (link : Section7CommunicationDefinitionLink) : Prop :=
  Section7ProhibitionPermitted link.prohibitionFacts ∧
    link.prohibitionFacts.prohibition = .disclosingSpecifiedCommunication ∧
    link.specifiedInProtectionOrder ∧
    link.specifiedCommunicationIdentity =
      link.communicationEvidence.identity ∧
    link.communicationEvidence.Qualifies

theorem section7_communication_link_requires_definition_qualification
    (link : Section7CommunicationDefinitionLink)
    (h : Section7CommunicationDefinitionLinkedCompliant link) :
    link.communicationEvidence.Qualifies :=
  h.2.2.2.2

theorem section7_communication_link_requires_order_specification
    (link : Section7CommunicationDefinitionLink)
    (h : Section7CommunicationDefinitionLinkedCompliant link) :
    link.specifiedInProtectionOrder :=
  h.2.2.1

theorem section7_communication_link_requires_same_communication
    (link : Section7CommunicationDefinitionLink)
    (h : Section7CommunicationDefinitionLinkedCompliant link) :
    link.specifiedCommunicationIdentity =
      link.communicationEvidence.identity :=
  h.2.2.2.1

theorem section7_sharedResidenceExclusionRequiresBestInterests
    (f : Section7ProhibitionFacts)
    (hShared : f.prohibition = .enteringSharedResidence ∨
      f.prohibition = .enteringSpecifiedPartOfSharedResidence)
    (h : Section7ProhibitionPermitted f) :
    f.bestInterestsOfComplainant := h hShared

/-- Section 7(2): additional conditions are discretionary and must be
reasonably necessary for the complainant's safety, health or wellbeing. -/
structure Section7AdditionalConditionFacts where
  courtImposesAdditionalCondition : Prop
  reasonablyNecessaryForSafetyHealthOrWellbeing : Prop

def Section7AdditionalConditionPermitted
    (f : Section7AdditionalConditionFacts) : Prop :=
  f.courtImposesAdditionalCondition →
    f.reasonablyNecessaryForSafetyHealthOrWellbeing

/-- Section 7(2)(a)(i): a weapon-seizure condition is discretionary,
and when imposed it must be reasonably necessary and concern a weapon in
the possession or under the control of the respondent. The definition
evidence, possession record and order must identify the same weapon and
respondent. Actual seizure and the subsequent s 9 custody process remain
separate events. -/
structure Section7WeaponSeizureConditionFacts where
  courtImposesWeaponSeizureCondition : Prop
  reasonablyNecessaryForSafetyHealthOrWellbeing : Prop
  weaponInRespondentPossessionOrControl : Prop
  orderRespondentIdentity : Nat
  possessionRespondentIdentity : Nat
  weaponIdentity : Nat

structure Section7WeaponDefinitionLink where
  facts : Section7WeaponSeizureConditionFacts
  definitionEvidence : WeaponDefinitionEvidence
  definitionWeaponIdentity : Nat

def Section7WeaponDefinitionLinkedCompliant
    (link : Section7WeaponDefinitionLink) : Prop :=
  link.facts.courtImposesWeaponSeizureCondition →
    (link.facts.reasonablyNecessaryForSafetyHealthOrWellbeing ∧
      link.facts.weaponInRespondentPossessionOrControl ∧
      link.facts.orderRespondentIdentity =
        link.facts.possessionRespondentIdentity ∧
      link.definitionWeaponIdentity = link.facts.weaponIdentity ∧
      IsDvaWeapon link.definitionEvidence)

theorem section7_weapon_seizure_link_requires_defined_weapon
    (link : Section7WeaponDefinitionLink)
    (h : Section7WeaponDefinitionLinkedCompliant link)
    (hImposed : link.facts.courtImposesWeaponSeizureCondition) :
    IsDvaWeapon link.definitionEvidence :=
  (h hImposed).2.2.2.2

theorem section7_weapon_seizure_link_requires_same_item
    (link : Section7WeaponDefinitionLink)
    (h : Section7WeaponDefinitionLinkedCompliant link)
    (hImposed : link.facts.courtImposesWeaponSeizureCondition) :
    link.definitionWeaponIdentity = link.facts.weaponIdentity :=
  (h hImposed).2.2.2.1

theorem section7_weapon_seizure_link_requires_respondent_possession
    (link : Section7WeaponDefinitionLink)
    (h : Section7WeaponDefinitionLinkedCompliant link)
    (hImposed : link.facts.courtImposesWeaponSeizureCondition) :
    link.facts.weaponInRespondentPossessionOrControl :=
  (h hImposed).2.1

theorem section7_weapon_seizure_link_requires_same_respondent
    (link : Section7WeaponDefinitionLink)
    (h : Section7WeaponDefinitionLinkedCompliant link)
    (hImposed : link.facts.courtImposesWeaponSeizureCondition) :
    link.facts.orderRespondentIdentity =
      link.facts.possessionRespondentIdentity :=
  (h hImposed).2.2.1

/-- Section 7(2)(a)(ii): the court may impose a condition requiring a peace
officer to accompany the complainant to a specified place to assist with
arrangements for collecting personal property. The condition remains
discretionary and is subject to the overarching reasonable-necessity test. -/
structure Section7PeaceOfficerAccompanimentFacts where
  courtImposesPeaceOfficerAccompanimentCondition : Prop
  reasonablyNecessaryForSafetyHealthOrWellbeing : Prop
  specifiedPlaceIdentified : Prop
  assistanceForPersonalPropertyCollectionArrangements : Prop
  peaceOfficerIdentity : Nat

def Section7PeaceOfficerAccompanimentConditionPermitted
    (f : Section7PeaceOfficerAccompanimentFacts) : Prop :=
  f.courtImposesPeaceOfficerAccompanimentCondition →
    (f.reasonablyNecessaryForSafetyHealthOrWellbeing ∧
      f.specifiedPlaceIdentified ∧
      f.assistanceForPersonalPropertyCollectionArrangements)

/-- The peace officer named in a section 7(2)(a)(ii) order must satisfy the
section 1 definition, and the qualification must correspond to the actor
identity on that order condition. -/
structure Section7PeaceOfficerDefinitionLink where
  qualification : PeaceOfficerQualification
  qualificationIdentity : Nat
  facts : Section7PeaceOfficerAccompanimentFacts

def Section7PeaceOfficerDefinitionLinkedCompliant
    (link : Section7PeaceOfficerDefinitionLink) : Prop :=
  Section7PeaceOfficerAccompanimentConditionPermitted link.facts ∧
    (link.facts.courtImposesPeaceOfficerAccompanimentCondition →
      (link.qualificationIdentity = link.facts.peaceOfficerIdentity ∧
        IsDvaPeaceOfficer link.qualification))

theorem section7_accompaniment_requires_qualified_peace_officer
    (link : Section7PeaceOfficerDefinitionLink)
    (h : Section7PeaceOfficerDefinitionLinkedCompliant link)
    (hCondition : link.facts.courtImposesPeaceOfficerAccompanimentCondition) :
    IsDvaPeaceOfficer link.qualification :=
  (h.2 hCondition).2

theorem section7_accompaniment_requires_same_peace_officer_identity
    (link : Section7PeaceOfficerDefinitionLink)
    (h : Section7PeaceOfficerDefinitionLinkedCompliant link)
    (hCondition : link.facts.courtImposesPeaceOfficerAccompanimentCondition) :
    link.qualificationIdentity = link.facts.peaceOfficerIdentity :=
  (h.2 hCondition).1

theorem section7_accompaniment_rejects_identity_mismatch
    (link : Section7PeaceOfficerDefinitionLink)
    (h : Section7PeaceOfficerDefinitionLinkedCompliant link)
    (hCondition : link.facts.courtImposesPeaceOfficerAccompanimentCondition)
    (hMismatch :
      link.qualificationIdentity ≠ link.facts.peaceOfficerIdentity) : False :=
  hMismatch (section7_accompaniment_requires_same_peace_officer_identity
    link h hCondition)

/-- Section 1 "court" qualification for the s 7 protection-order
decision-maker. The proceeding court, order decision-maker and qualification
record must identify the same DVA court. -/
structure Section7CourtDefinitionLink where
  proceedingsCourtIdentity : Nat
  orderDecisionCourtIdentity : Nat
  qualificationCourtIdentity : Nat
  courtQualification : CourtQualification

def Section7CourtDefinitionLinked
    (link : Section7CourtDefinitionLink) : Prop :=
  link.proceedingsCourtIdentity = link.orderDecisionCourtIdentity ∧
    link.orderDecisionCourtIdentity = link.qualificationCourtIdentity ∧
    IsDvaCourt link.courtQualification

def Section7ProhibitionCourtLinked
    (link : Section7CourtDefinitionLink)
    (facts : Section7ProhibitionFacts) : Prop :=
  Section7ProhibitionPermitted facts ∧
    Section7CourtDefinitionLinked link

def Section7AdditionalConditionCourtLinked
    (link : Section7CourtDefinitionLink)
    (facts : Section7AdditionalConditionFacts) : Prop :=
  Section7AdditionalConditionPermitted facts ∧
    (facts.courtImposesAdditionalCondition →
      Section7CourtDefinitionLinked link)

def Section7WeaponConditionCourtLinked
    (courtLink : Section7CourtDefinitionLink)
    (weaponLink : Section7WeaponDefinitionLink) : Prop :=
  Section7WeaponDefinitionLinkedCompliant weaponLink ∧
    (weaponLink.facts.courtImposesWeaponSeizureCondition →
      Section7CourtDefinitionLinked courtLink)

def Section7PeaceOfficerConditionCourtLinked
    (courtLink : Section7CourtDefinitionLink)
    (peaceOfficerLink : Section7PeaceOfficerDefinitionLink) : Prop :=
  Section7PeaceOfficerDefinitionLinkedCompliant peaceOfficerLink ∧
    (peaceOfficerLink.facts.courtImposesPeaceOfficerAccompanimentCondition →
      Section7CourtDefinitionLinked courtLink)

/-- Section 7(3): rent/mortgage obligations are available only with the
shared-residence prohibition and regard to both parties' financial needs
and resources. -/
structure Section7HousingPaymentFacts where
  sharedResidenceEntryProhibitionOrdered : Prop
  financialNeedsAndResourcesOfBothConsidered : Prop
  rentOrMortgageObligationImposed : Prop

def Section7HousingPaymentPermitted (f : Section7HousingPaymentFacts) : Prop :=
  f.rentOrMortgageObligationImposed →
    (f.sharedResidenceEntryProhibitionOrdered ∧
      f.financialNeedsAndResourcesOfBothConsidered)

/-- Section 7(4): emergency monetary relief is discretionary, considers
both parties' financial needs/resources, and has the effect of a civil
judgment of a magistrates' court. -/
structure Section7EmergencyReliefFacts where
  reliefOrdered : Prop
  financialNeedsAndResourcesOfBothConsidered : Prop
  hasEffectAsCivilJudgmentOfMagistratesCourt : Prop

def Section7EmergencyReliefPermitted (f : Section7EmergencyReliefFacts) : Prop :=
  f.reliefOrdered →
    (f.financialNeedsAndResourcesOfBothConsidered ∧
      f.hasEffectAsCivilJudgmentOfMagistratesCourt)

/-- Section 1 definition-to-consumer link for section 7(4). An order for
emergency monetary relief must instantiate one of the two statutory
definition branches; the court's power remains discretionary, and no
qualification evidence is demanded when no relief is ordered. -/
structure Section7EmergencyReliefDefinitionLink where
  facts : Section7EmergencyReliefFacts
  reliefKind : Option EmergencyMonetaryReliefKind

def Section7EmergencyReliefDefinitionLinkedCompliant
    (link : Section7EmergencyReliefDefinitionLink) : Prop :=
  Section7EmergencyReliefPermitted link.facts ∧
    (link.facts.reliefOrdered →
      ∃ kind, link.reliefKind = some kind ∧
        QualifiesAsEmergencyMonetaryRelief kind)

theorem section7_emergency_relief_requires_defined_category
    (link : Section7EmergencyReliefDefinitionLink)
    (h : Section7EmergencyReliefDefinitionLinkedCompliant link)
    (hOrdered : link.facts.reliefOrdered) :
    ∃ kind, link.reliefKind = some kind ∧
      QualifiesAsEmergencyMonetaryRelief kind :=
  h.2 hOrdered

/-- Section 7(4A): substance-abuse enquiry referral is available only on
evidence at a section 6 hearing supporting the statutory probability
assessment. -/
structure Section7SubstanceAbuseReferralFacts where
  evidenceAdducedAtSection6Hearing : Prop
  probablyPersonContemplatedBySection33_1 : Prop
  courtOrdersAppearanceBeforeSpecifiedMagistratesCourt : Prop
  specifiedDateAndTime : Prop

def Section7SubstanceAbuseReferralPermitted
    (f : Section7SubstanceAbuseReferralFacts) : Prop :=
  f.courtOrdersAppearanceBeforeSpecifiedMagistratesCourt →
    (f.evidenceAdducedAtSection6Hearing ∧
      f.probablyPersonContemplatedBySection33_1 ∧
      f.specifiedDateAndTime)

/-- Section 7(4A)(b)-(c): if a person ordered to appear for a substance
abuse enquiry fails to appear, the court issues a warrant on prosecutor
request; if executed, the person is brought before court and section 35
of the Prevention and Treatment of Substance Abuse Act applies. -/
structure Section7SubstanceAbuseWarrantFacts where
  appearanceOrderIssued : Prop
  personFailsToAppear : Prop
  prosecutorRequestsWarrant : Prop
  courtIssuesWarrant : Prop
  warrantExecuted : Prop
  personBroughtBeforeCourt : Prop
  SubstanceAbuseActSection35Applied : Prop

def Section7SubstanceAbuseWarrantDuty
    (f : Section7SubstanceAbuseWarrantFacts) : Prop :=
  (f.appearanceOrderIssued ∧ f.personFailsToAppear ∧
    f.prosecutorRequestsWarrant → f.courtIssuesWarrant) ∧
  (f.warrantExecuted →
    (f.personBroughtBeforeCourt ∧
      f.SubstanceAbuseActSection35Applied))

/-- Section 7(5): complainant/related-person address and contact details
are omitted unless the nature of the order necessitates inclusion; child
addresses have the stronger bar pending a children's court inquiry. -/
structure Section7AddressProtectionFacts where
  natureOfOrderNecessitatesDisclosure : Prop
  addressOrContactDetailsIncluded : Prop
  safetyDirectionsNeeded : Prop
  safetyDirectionIssuedWhereNeeded : Prop
  complainantOrRelatedPersonIsChild : Prop
  childrensCourtInquiryHeld : Prop
  childPhysicalHomeOrWorkAddressDisclosed : Prop

def Section7AddressProtectionCompliant
    (f : Section7AddressProtectionFacts) : Prop :=
  (f.addressOrContactDetailsIncluded →
    f.natureOfOrderNecessitatesDisclosure) ∧
  (f.safetyDirectionsNeeded → f.safetyDirectionIssuedWhereNeeded) ∧
  (f.complainantOrRelatedPersonIsChild →
    (f.childrensCourtInquiryHeld ∨
      ¬ f.childPhysicalHomeOrWorkAddressDisclosed))

/-- Section 1 child-definition link for the stronger address protection
in section 7(5)(c). The typed age and subject-correlation evidence is
required only when the complainant or related person is asserted to be
a child. The underlying section 7(5) safeguards remain unchanged. -/
structure Section7AddressProtectionDefinitionLink where
  facts : Section7AddressProtectionFacts
  childAgeInYears : Option Nat
  childSubjectIdentity : Nat
  protectedAddressSubjectIdentity : Nat

def Section7AddressProtectionDefinitionLinkedCompliant
    (link : Section7AddressProtectionDefinitionLink) : Prop :=
  Section7AddressProtectionCompliant link.facts ∧
    (link.facts.complainantOrRelatedPersonIsChild →
      ∃ age, link.childAgeInYears = some age ∧
        link.childSubjectIdentity = link.protectedAddressSubjectIdentity ∧
        IsChild age)

theorem section7_child_address_requires_defined_child
    (link : Section7AddressProtectionDefinitionLink)
    (h : Section7AddressProtectionDefinitionLinkedCompliant link)
    (hChild : link.facts.complainantOrRelatedPersonIsChild) :
    ∃ age, link.childAgeInYears = some age ∧
      link.childSubjectIdentity = link.protectedAddressSubjectIdentity ∧
      IsChild age :=
  h.2 hChild

/-- Section 1 "related person" qualification for the related-person
address subject protected by section 7(5)(a)–(c). The complainant and
address subject are explicit, and the related-person evidence must concern
that exact pair. The complainant branch does not require related-person
evidence. -/
structure Section7RelatedPersonAddressProtectionDefinitionLink where
  addressProtection : Section7AddressProtectionDefinitionLink
  complainantIdentity : Person
  addressSubjectIdentity : Person
  addressSubjectIsRelatedPerson : Prop
  relatedPersonEvidence : Option RelatedPersonDefinitionEvidence

def Section7RelatedPersonAddressProtectionDefinitionLinkedCompliant
    (link : Section7RelatedPersonAddressProtectionDefinitionLink) : Prop :=
  Section7AddressProtectionDefinitionLinkedCompliant link.addressProtection ∧
    link.addressProtection.protectedAddressSubjectIdentity =
      link.addressSubjectIdentity ∧
    (link.addressSubjectIsRelatedPerson →
      ∃ evidence, link.relatedPersonEvidence = some evidence ∧
        evidence.complainant = link.complainantIdentity ∧
        evidence.person = link.addressSubjectIdentity ∧
        IsRelatedPersonByStatutoryDefinition evidence) ∧
    (¬ link.addressSubjectIsRelatedPerson →
      link.addressSubjectIdentity = link.complainantIdentity)

theorem section7_related_person_address_requires_defined_related_person
    (link : Section7RelatedPersonAddressProtectionDefinitionLink)
    (h : Section7RelatedPersonAddressProtectionDefinitionLinkedCompliant link)
    (hRelated : link.addressSubjectIsRelatedPerson) :
    ∃ evidence, link.relatedPersonEvidence = some evidence ∧
      evidence.complainant = link.complainantIdentity ∧
      evidence.person = link.addressSubjectIdentity ∧
      IsRelatedPersonByStatutoryDefinition evidence :=
  h.2.2.1 hRelated

/-- Section 7(6): child-contact decisions are conditioned on the court's
best-interests finding. -/
structure Section7ChildContactFacts where
  courtOrdersOrRefusesContact : Prop
  bestInterestsOfChildSatisfied : Prop

def Section7ChildContactPermitted (f : Section7ChildContactFacts) : Prop :=
  f.courtOrdersOrRefusesContact → f.bestInterestsOfChildSatisfied

/-- Section 7(7)(a): availability of another legal remedy alone is not a
lawful ground to refuse protection-order relief. -/
structure Section7OtherRemedyFacts where
  otherLegalRemedyAvailable : Prop
  reliefRefusedSolelyForThatReason : Prop

def Section7RefusalSolelyBecauseOtherRemedy
    (f : Section7OtherRemedyFacts) : Prop :=
  f.otherLegalRemedyAvailable ∧ f.reliefRefusedSolelyForThatReason

/-- Section 7(7)(b): where a provision should in the interests of justice
be pursued under another law, it is limited to the period the court
determines to allow the party to seek that relief. -/
structure Section7LimitedPeriodFacts where
  courtConsidersFurtherReliefUnderOtherLawInInterestsOfJustice : Prop
  provisionLimitedToCourtDeterminedPeriod : Prop
  opportunityToSeekReliefUnderOtherLaw : Prop

def Section7LimitedPeriodDuty (f : Section7LimitedPeriodFacts) : Prop :=
  f.courtConsidersFurtherReliefUnderOtherLawInInterestsOfJustice →
    (f.provisionLimitedToCourtDeterminedPeriod ∧
      f.opportunityToSeekReliefUnderOtherLaw)

/-- The s 7 source provision for each class of order term. Subsection
7(7)(a) is excluded because it is a no-refusal rule, not a term imposed in
a protection order; subsection 7(7)(b)'s limited-period provision is included. -/
inductive Section7OrderTermProvision
  | subsection1Prohibition
  | subsection2AdditionalConditionOrRecommendation
  | subsection3HousingPaymentObligation
  | subsection4EmergencyMonetaryReliefOrder
  | subsection4A_SubstanceAbuseAppearanceOrder
  | subsection5AddressProtectionOrSafetyDirection
  | subsection6ChildContactProvision
  | subsection7bLimitedPeriodProvision
  deriving DecidableEq, Repr

/-- The s 7(2)(b) recommendation is a distinct possible order component.
The model records its statutory subject matter without adding a necessity
test that the enacted paragraph does not state for the recommendation. -/
structure Section7PoliceInvestigationRecommendationFacts where
  recommendationMade : Prop
  complainantDirectedToRelevantPoliceStation : Prop
  investigationForPossibleCriminalProsecutionSpecified : Prop

/-- Typed content of a section 7 order term. The payload reuses the
corresponding section 7 facts instead of leaving the term's statutory source
as a bare label. -/
inductive Section7OrderTermContent
  | prohibition (facts : Section7ProhibitionFacts)
  | additionalCondition (facts : Section7AdditionalConditionFacts)
  | weaponSeizureCondition (facts : Section7WeaponSeizureConditionFacts)
  | peaceOfficerAccompanimentCondition (facts : Section7PeaceOfficerAccompanimentFacts)
  | policeInvestigationRecommendation (facts : Section7PoliceInvestigationRecommendationFacts)
  | housingPaymentObligation (facts : Section7HousingPaymentFacts)
  | emergencyMonetaryReliefOrder (facts : Section7EmergencyReliefFacts)
  | substanceAbuseAppearanceOrder (facts : Section7SubstanceAbuseReferralFacts)
  | addressProtectionOrSafetyDirection (facts : Section7AddressProtectionFacts)
  | childContactProvision (facts : Section7ChildContactFacts)
  | limitedPeriodProvision (facts : Section7LimitedPeriodFacts)

/-- The source subsection follows from the typed content constructor;
there is no independently supplied provision label that can contradict it. -/
def Section7OrderTermContent.provision :
    Section7OrderTermContent → Section7OrderTermProvision
  | .prohibition _ => .subsection1Prohibition
  | .additionalCondition _ | .weaponSeizureCondition _ |
    .peaceOfficerAccompanimentCondition _ |
    .policeInvestigationRecommendation _ =>
      .subsection2AdditionalConditionOrRecommendation
  | .housingPaymentObligation _ => .subsection3HousingPaymentObligation
  | .emergencyMonetaryReliefOrder _ => .subsection4EmergencyMonetaryReliefOrder
  | .substanceAbuseAppearanceOrder _ => .subsection4A_SubstanceAbuseAppearanceOrder
  | .addressProtectionOrSafetyDirection _ => .subsection5AddressProtectionOrSafetyDirection
  | .childContactProvision _ => .subsection6ChildContactProvision
  | .limitedPeriodProvision _ => .subsection7bLimitedPeriodProvision

/-- Term-specific section 7 gateway assessment is exposed separately from
the s 17(1)(a) offence predicate. It is not silently made a universal element
of criminal liability for contravening an issued order. -/
def Section7OrderTermContentPermitted :
    Section7OrderTermContent → Prop
  | .prohibition facts => Section7ProhibitionPermitted facts
  | .additionalCondition facts => Section7AdditionalConditionPermitted facts
  | .weaponSeizureCondition facts =>
      facts.courtImposesWeaponSeizureCondition →
        (facts.reasonablyNecessaryForSafetyHealthOrWellbeing ∧
          facts.weaponInRespondentPossessionOrControl ∧
          facts.orderRespondentIdentity = facts.possessionRespondentIdentity)
  | .peaceOfficerAccompanimentCondition facts =>
      Section7PeaceOfficerAccompanimentConditionPermitted facts
  | .policeInvestigationRecommendation facts =>
      facts.recommendationMade →
        (facts.complainantDirectedToRelevantPoliceStation ∧
          facts.investigationForPossibleCriminalProsecutionSpecified)
  | .housingPaymentObligation facts => Section7HousingPaymentPermitted facts
  | .emergencyMonetaryReliefOrder facts => Section7EmergencyReliefPermitted facts
  | .substanceAbuseAppearanceOrder facts => Section7SubstanceAbuseReferralPermitted facts
  | .addressProtectionOrSafetyDirection facts => Section7AddressProtectionCompliant facts
  | .childContactProvision facts => Section7ChildContactPermitted facts
  | .limitedPeriodProvision facts => Section7LimitedPeriodDuty facts

/-- Section 8(1): whenever an interim or final protection order issues,
the court must authorise a prescribed arrest warrant and suspend its
execution subject to compliance with the order. -/
structure Section8WarrantIssueFacts where
  section5_2OrSection6ProtectionOrderIssued : Prop
  warrantIssueAuthorisedInPrescribedForm : Prop
  executionSuspendedSubjectToCompliance : Prop

def Section8WarrantIssueDuty (f : Section8WarrantIssueFacts) : Prop :=
  f.section5_2OrSection6ProtectionOrderIssued →
    (f.warrantIssueAuthorisedInPrescribedForm ∧
      f.executionSuspendedSubjectToCompliance)

/-- Section 8(1): when a s 5(2) or s 6 protection order is issued,
the warrant authorisation and suspension must be made by the same qualified
DVA court that issued the protection order. -/
structure Section8WarrantCourtDefinitionLink where
  facts : Section8WarrantIssueFacts
  protectionOrderCourtIdentity : Nat
  warrantOrderCourtIdentity : Nat
  qualificationCourtIdentity : Nat
  courtQualification : CourtQualification

def Section8WarrantCourtDefinitionLinkedCompliant
    (link : Section8WarrantCourtDefinitionLink) : Prop :=
  Section8WarrantIssueDuty link.facts ∧
    (link.facts.section5_2OrSection6ProtectionOrderIssued →
      (link.protectionOrderCourtIdentity = link.warrantOrderCourtIdentity ∧
        link.warrantOrderCourtIdentity = link.qualificationCourtIdentity ∧
        IsDvaCourt link.courtQualification))

/-- A protection-order record is qualified against the section 1 context
rule. Interim orders belong to the s 5 context; final orders belong to the
s 6 context, where an interim order is expressly excluded. -/
structure DvaProtectionOrderDefinitionLink where
  order : ProtectionOrder
  assessment : ProtectionOrderDefinitionAssessment
  assessmentOrderIdentity : OrderId

def DvaProtectionOrderDefinitionLinked
    (link : DvaProtectionOrderDefinitionLink) : Prop :=
  link.order.issued ∧
  link.assessmentOrderIdentity = link.order.id ∧
  IsDvaProtectionOrder link.assessment ∧
  match link.order.kind with
  | .interim =>
      link.assessment.issuedUnderSection5 ∧
      ¬ link.assessment.issuedUnderSection6 ∧
      link.assessment.interimProtectionOrder ∧
      ¬ link.assessment.termUsedInSection6
  | .final =>
      link.assessment.issuedUnderSection6 ∧
      ¬ link.assessment.issuedUnderSection5 ∧
      ¬ link.assessment.interimProtectionOrder ∧
      link.assessment.termUsedInSection6

/-- Section 8(1): the warrant is joined to the same issued protection order
whose context-sensitive section 1 qualification is being asserted. -/
structure Section8WarrantProtectionOrderDefinitionLink where
  courtLink : Section8WarrantCourtDefinitionLink
  orderLink : DvaProtectionOrderDefinitionLink
  protectionOrderIdentity : OrderId
  warrantOrderIdentity : OrderId

def Section8WarrantProtectionOrderDefinitionLinkedCompliant
    (link : Section8WarrantProtectionOrderDefinitionLink) : Prop :=
  Section8WarrantCourtDefinitionLinkedCompliant link.courtLink ∧
  (link.courtLink.facts.section5_2OrSection6ProtectionOrderIssued →
    (DvaProtectionOrderDefinitionLinked link.orderLink ∧
      link.protectionOrderIdentity = link.orderLink.order.id ∧
      link.warrantOrderIdentity = link.protectionOrderIdentity))

theorem section8_warrant_requires_contextual_protection_order_definition
    (link : Section8WarrantProtectionOrderDefinitionLink)
    (h : Section8WarrantProtectionOrderDefinitionLinkedCompliant link)
    (hIssued : link.courtLink.facts.section5_2OrSection6ProtectionOrderIssued) :
    DvaProtectionOrderDefinitionLinked link.orderLink :=
  (h.2 hIssued).1

theorem section8_warrant_requires_same_order_identity
    (link : Section8WarrantProtectionOrderDefinitionLink)
    (h : Section8WarrantProtectionOrderDefinitionLinkedCompliant link)
    (hIssued : link.courtLink.facts.section5_2OrSection6ProtectionOrderIssued) :
    link.warrantOrderIdentity = link.orderLink.order.id := by
  rcases h.2 hIssued with ⟨_, hProtection, hWarrant⟩
  exact hWarrant.trans hProtection

/-- Section 8(2): warrant duration ends when the protection order is set
aside or the warrant is cancelled after execution. -/
structure Section8WarrantStatus where
  protectionOrderSetAside : Prop
  warrantCancelledAfterExecution : Prop

def Section8WarrantRemainsInForce (f : Section8WarrantStatus) : Prop :=
  ¬ f.protectionOrderSetAside ∧ ¬ f.warrantCancelledAfterExecution

/-- Section 8(3): a replacement warrant requires the prescribed affidavit,
a stated protective need, and execution/cancellation or loss/destruction
of the existing warrant. -/
structure Section8ReplacementWarrantFacts where
  prescribedAffidavitFiled : Prop
  statesWarrantRequiredForProtection : Prop
  existingWarrantExecutedAndCancelled : Prop
  existingWarrantLostOrDestroyed : Prop
  clerkIssuesFurtherWarrant : Prop
  issuerClerkIdentity : Nat

def Section8ReplacementWarrantDuty
    (f : Section8ReplacementWarrantFacts) : Prop :=
  f.prescribedAffidavitFiled ∧ f.statesWarrantRequiredForProtection ∧
    (f.existingWarrantExecutedAndCancelled ∨ f.existingWarrantLostOrDestroyed) →
      f.clerkIssuesFurtherWarrant

/-- Section 8(4)(b)-(c): the arrest threshold and insufficient-grounds
fallback are mutually exclusive outcomes of one SAPS-member assessment.
This avoids modelling the statutory decision as two independent propositions. -/
inductive Section8HarmAssessmentOutcome
  | reasonableGroundsToSuspectHarm
  | insufficientGroundsForArrest
  deriving DecidableEq, Repr

structure Section8HarmSuspicionAssessment where
  basis : OpenTexturedEvidenceBasis
  decisionMaker : OpenTexturedDecisionMaker
  outcome : Section8HarmAssessmentOutcome

def Section8HarmSuspicionAssessment.SAPSMemberAssessmentMade
    (a : Section8HarmSuspicionAssessment) : Prop :=
  a.decisionMaker = .sapsMember

def Section8HarmSuspicionAssessment.SAPSMemberDetermined
    (a : Section8HarmSuspicionAssessment) : Prop :=
  a.SAPSMemberAssessmentMade ∧
    a.outcome = .reasonableGroundsToSuspectHarm

def Section8HarmSuspicionAssessment.SAPSMemberDeterminedInsufficientGrounds
    (a : Section8HarmSuspicionAssessment) : Prop :=
  a.SAPSMemberAssessmentMade ∧
    a.outcome = .insufficientGroundsForArrest

/-- Evidence support is kept distinct from the member's statutory outcome.
The outcome may be either of the two exclusive branches. -/
def Section8HarmSuspicionAssessment.Valid
    (a : Section8HarmSuspicionAssessment) : Prop :=
  a.SAPSMemberAssessmentMade ∧ a.basis.Supported

structure Section8BreachAssessmentFacts where
  warrantAndPrescribedBreachAffidavitPresented : Prop
  /-- Identity of the SAPS member who performs the s 8(4)-(5) assessment and response. -/
  sapsMemberIdentity : Option Nat := none
  reasonableSuspicionAssessment : Section8HarmSuspicionAssessment
  riskToSafetyHealthWellbeingOrPropertyConsidered : Prop
  seriousnessOfAllegedBreachConsidered : Prop
  timeSinceAllegedBreachConsidered : Prop
  priorHarmInDomesticRelationshipConsidered : Prop
  memberImmediatelyArrestsRespondent : Prop
  prescribedWrittenNoticeHandedToRespondent : Prop
  prescribedWrittenNoticeImmediatelyHandedToRespondent : Prop
  writtenNoticeInPrescribedForm : Prop
  respondentNameResidentialWorkAddressAndOccupationOrStatusSpecified : Prop
  courtAndAppearanceDateAndTimeSpecified : Prop
  section17_1_aChargeSpecified : Prop
  memberSignedCertificateOfHandingAndExplanation : Prop
  duplicateOriginalImmediatelyForwardedToClerk : Prop

def Section8BreachResponseCompliant (f : Section8BreachAssessmentFacts) : Prop :=
  f.warrantAndPrescribedBreachAffidavitPresented →
    (f.reasonableSuspicionAssessment.decisionMaker = .sapsMember ∧
      f.riskToSafetyHealthWellbeingOrPropertyConsidered ∧
      f.seriousnessOfAllegedBreachConsidered ∧
      f.timeSinceAllegedBreachConsidered ∧
      f.priorHarmInDomesticRelationshipConsidered ∧
      (match f.reasonableSuspicionAssessment.outcome with
       | .reasonableGroundsToSuspectHarm =>
           f.memberImmediatelyArrestsRespondent ∧
             ¬ f.prescribedWrittenNoticeHandedToRespondent
       | .insufficientGroundsForArrest =>
           ¬ f.memberImmediatelyArrestsRespondent ∧
             f.prescribedWrittenNoticeHandedToRespondent ∧
             f.prescribedWrittenNoticeImmediatelyHandedToRespondent ∧
             f.writtenNoticeInPrescribedForm ∧
             f.respondentNameResidentialWorkAddressAndOccupationOrStatusSpecified ∧
             f.courtAndAppearanceDateAndTimeSpecified ∧
             f.section17_1_aChargeSpecified ∧
             f.memberSignedCertificateOfHandingAndExplanation ∧
             f.duplicateOriginalImmediatelyForwardedToClerk))


/-- Optional related-person evidence used by the section 8(5)(a) and
(d) assessment factors must be relative to the complainant in this case. -/
def Section8RelatedPersonEvidenceMatchesComplainant
    (complainant : Person)
    (evidence : Option RelatedPersonDefinitionEvidence) : Prop :=
  ∀ personEvidence, evidence = some personEvidence →
    personEvidence.complainant = complainant ∧
      IsRelatedPersonByStatutoryDefinition personEvidence

/-- Sections 8(5)(a) and (d): where the SAPS member takes a related
person's risk or prior harm into account, that person must satisfy the
section 1 definition relative to the complainant. The complainant-only
route remains available without related-person evidence. -/
structure Section8BreachSAPSMemberDefinitionLink where
  qualification : SAPSMemberQualification
  qualificationIdentity : Nat
  facts : Section8BreachAssessmentFacts
  complainantIdentity : Person
  relatedPersonRiskConsidered : Prop
  relatedPersonRiskEvidence : Option RelatedPersonDefinitionEvidence
  relatedPersonPriorHarmConsidered : Prop
  relatedPersonPriorHarmEvidence : Option RelatedPersonDefinitionEvidence

def Section8BreachSAPSMemberDefinitionLinkedCompliant
    (link : Section8BreachSAPSMemberDefinitionLink) : Prop :=
  Section8BreachResponseCompliant link.facts ∧
    (link.facts.warrantAndPrescribedBreachAffidavitPresented →
      (link.facts.sapsMemberIdentity = some link.qualificationIdentity ∧
        IsDvaSAPSMember link.qualification)) ∧
    (link.relatedPersonRiskConsidered ↔
      link.relatedPersonRiskEvidence.isSome) ∧
    (link.relatedPersonPriorHarmConsidered ↔
      link.relatedPersonPriorHarmEvidence.isSome) ∧
    (link.relatedPersonRiskConsidered →
      link.facts.riskToSafetyHealthWellbeingOrPropertyConsidered) ∧
    (link.relatedPersonPriorHarmConsidered →
      link.facts.priorHarmInDomesticRelationshipConsidered) ∧
    Section8RelatedPersonEvidenceMatchesComplainant
      link.complainantIdentity link.relatedPersonRiskEvidence ∧
    Section8RelatedPersonEvidenceMatchesComplainant
      link.complainantIdentity link.relatedPersonPriorHarmEvidence

theorem section8_related_person_risk_requires_definition
    (link : Section8BreachSAPSMemberDefinitionLink)
    (h : Section8BreachSAPSMemberDefinitionLinkedCompliant link)
    (evidence : RelatedPersonDefinitionEvidence)
    (hEvidence : link.relatedPersonRiskEvidence = some evidence) :
    evidence.complainant = link.complainantIdentity ∧
      IsRelatedPersonByStatutoryDefinition evidence :=
  h.2.2.2.2.2.2.1 evidence hEvidence

theorem section8_related_person_prior_harm_requires_definition
    (link : Section8BreachSAPSMemberDefinitionLink)
    (h : Section8BreachSAPSMemberDefinitionLinkedCompliant link)
    (evidence : RelatedPersonDefinitionEvidence)
    (hEvidence : link.relatedPersonPriorHarmEvidence = some evidence) :
    evidence.complainant = link.complainantIdentity ∧
      IsRelatedPersonByStatutoryDefinition evidence :=
  h.2.2.2.2.2.2.2 evidence hEvidence

theorem section8_breach_response_requires_qualified_saps_member
    (link : Section8BreachSAPSMemberDefinitionLink)
    (h : Section8BreachSAPSMemberDefinitionLinkedCompliant link)
    (hPresented : link.facts.warrantAndPrescribedBreachAffidavitPresented) :
    IsDvaSAPSMember link.qualification :=
  (h.2.1 hPresented).2

theorem section8_breach_response_requires_same_member_identity
    (link : Section8BreachSAPSMemberDefinitionLink)
    (h : Section8BreachSAPSMemberDefinitionLinkedCompliant link)
    (hPresented : link.facts.warrantAndPrescribedBreachAffidavitPresented) :
    link.facts.sapsMemberIdentity = some link.qualificationIdentity :=
  (h.2.1 hPresented).1

/-- Section 8(6): when the warrant is handed to a member under s 8(4),
the complainant must be told of the right to lay a simultaneous criminal
charge, if applicable, and how to do so. -/
structure Section8ComplainantInformationFacts where
  warrantHandedToSAPSMember : Prop
  /-- Identity of the SAPS member to whom the warrant is handed. -/
  sapsMemberIdentity : Option Nat := none
  criminalChargeApplicable : Prop
  rightToLayCriminalChargeExplained : Prop
  methodOfLayingChargeExplained : Prop

def Section8ComplainantInformationDuty
    (f : Section8ComplainantInformationFacts) : Prop :=
  f.warrantHandedToSAPSMember →
    (f.criminalChargeApplicable →
      (f.rightToLayCriminalChargeExplained ∧
        f.methodOfLayingChargeExplained))

theorem section8_charge_information_required_when_applicable
    (f : Section8ComplainantInformationFacts)
    (hDuty : Section8ComplainantInformationDuty f)
    (hWarrant : f.warrantHandedToSAPSMember)
    (hApplicable : f.criminalChargeApplicable) :
    f.rightToLayCriminalChargeExplained ∧
      f.methodOfLayingChargeExplained :=
  hDuty hWarrant hApplicable

/-- Section 8(6): the member who receives the warrant must meet the section
1 DVA definition of a SAPS member. The qualification identity is required
only when the statutory warrant-handover trigger occurs. -/
structure Section8SAPSMemberDefinitionLink where
  qualification : SAPSMemberQualification
  qualificationIdentity : Nat
  facts : Section8ComplainantInformationFacts

def Section8SAPSMemberDefinitionLinkedCompliant
    (link : Section8SAPSMemberDefinitionLink) : Prop :=
  Section8ComplainantInformationDuty link.facts ∧
    (link.facts.warrantHandedToSAPSMember →
      (link.facts.sapsMemberIdentity = some link.qualificationIdentity ∧
        IsDvaSAPSMember link.qualification))

theorem section8_warrant_handover_requires_qualified_saps_member
    (link : Section8SAPSMemberDefinitionLink)
    (h : Section8SAPSMemberDefinitionLinkedCompliant link)
    (hHandover : link.facts.warrantHandedToSAPSMember) :
    IsDvaSAPSMember link.qualification :=
  (h.2 hHandover).2

theorem section8_warrant_handover_requires_same_member_identity
    (link : Section8SAPSMemberDefinitionLink)
    (h : Section8SAPSMemberDefinitionLinkedCompliant link)
    (hHandover : link.facts.warrantHandedToSAPSMember) :
    link.facts.sapsMemberIdentity = some link.qualificationIdentity :=
  (h.2 hHandover).1

/-- Section 9(1): weapon seizure is mandatory when either statutory
evidentiary ground is satisfied. -/
structure Section9SeizureGrounds where
  evidenceBeforeCourt : Prop
  seizureOrderedRegardlessOfEmploymentPossessionRequirements : Prop
  respondentThreatenedOrExpressedIntentToKillOrInjure : Prop
  possessionNotInBestInterestsDueToMentalStateOrViolenceOrIntoxicants : Prop
  courtOrdersSAPSSeizure : Prop
  /-- Identity of the SAPS member named to perform the seizure, when ordered. -/
  sapsMemberIdentity : Option Nat := none

def Section9SeizureDuty (f : Section9SeizureGrounds) : Prop :=
  (f.evidenceBeforeCourt ∧
    (f.respondentThreatenedOrExpressedIntentToKillOrInjure ∨
      f.possessionNotInBestInterestsDueToMentalStateOrViolenceOrIntoxicants)) →
      (f.courtOrdersSAPSSeizure ∧
        f.seizureOrderedRegardlessOfEmploymentPossessionRequirements)


/-- Section 1 related-person evidence is evaluated relative to the
complainant named in the section 9 seizure proceeding. -/
def Section9RelatedPersonEvidenceMatchesComplainant
    (complainant : Person)
    (evidence : Option RelatedPersonDefinitionEvidence) : Prop :=
  ∀ personEvidence, evidence = some personEvidence →
    personEvidence.complainant = complainant ∧
      IsRelatedPersonByStatutoryDefinition personEvidence

/-- Section 9(1)(a) and (b): where the court's seizure ground is attributed
to a related person, the person must satisfy the section 1 definition
relative to the proceeding's complainant. The generic grounds remain open
for the distinct self, domestic-relationship and other-person alternatives
in the enacted paragraphs. -/
structure Section9RelatedPersonSeizureDefinitionLink where
  facts : Section9SeizureGrounds
  complainantIdentity : Person
  relatedPersonThreatGroundAsserted : Prop
  relatedPersonThreatEvidence : Option RelatedPersonDefinitionEvidence
  relatedPersonBestInterestsGroundAsserted : Prop
  relatedPersonBestInterestsEvidence : Option RelatedPersonDefinitionEvidence

def Section9RelatedPersonSeizureDefinitionLinkedCompliant
    (link : Section9RelatedPersonSeizureDefinitionLink) : Prop :=
  Section9SeizureDuty link.facts ∧
    (link.relatedPersonThreatGroundAsserted ↔
      link.relatedPersonThreatEvidence.isSome) ∧
    (link.relatedPersonBestInterestsGroundAsserted ↔
      link.relatedPersonBestInterestsEvidence.isSome) ∧
    (link.relatedPersonThreatGroundAsserted →
      link.facts.respondentThreatenedOrExpressedIntentToKillOrInjure) ∧
    (link.relatedPersonBestInterestsGroundAsserted →
      link.facts.possessionNotInBestInterestsDueToMentalStateOrViolenceOrIntoxicants) ∧
    Section9RelatedPersonEvidenceMatchesComplainant
      link.complainantIdentity link.relatedPersonThreatEvidence ∧
    Section9RelatedPersonEvidenceMatchesComplainant
      link.complainantIdentity link.relatedPersonBestInterestsEvidence

theorem section9_related_person_threat_requires_definition
    (link : Section9RelatedPersonSeizureDefinitionLink)
    (h : Section9RelatedPersonSeizureDefinitionLinkedCompliant link)
    (evidence : RelatedPersonDefinitionEvidence)
    (hEvidence : link.relatedPersonThreatEvidence = some evidence) :
    evidence.complainant = link.complainantIdentity ∧
      IsRelatedPersonByStatutoryDefinition evidence :=
  h.2.2.2.2.2.1 evidence hEvidence

theorem section9_related_person_best_interests_requires_definition
    (link : Section9RelatedPersonSeizureDefinitionLink)
    (h : Section9RelatedPersonSeizureDefinitionLinkedCompliant link)
    (evidence : RelatedPersonDefinitionEvidence)
    (hEvidence : link.relatedPersonBestInterestsEvidence = some evidence) :
    evidence.complainant = link.complainantIdentity ∧
      IsRelatedPersonByStatutoryDefinition evidence :=
  h.2.2.2.2.2.2 evidence hEvidence

/-- Section 9(1): the member of the South African Police Service who is
ordered to seize the weapon must satisfy the section 1 definition. The
qualification is correlated to the member identified on the seizure-order
facts and is required only when a SAPS seizure order is made. -/
structure Section9SAPSMemberDefinitionLink where
  qualification : SAPSMemberQualification
  qualificationIdentity : Nat
  facts : Section9SeizureGrounds

def Section9SAPSMemberDefinitionLinkedCompliant
    (link : Section9SAPSMemberDefinitionLink) : Prop :=
  Section9SeizureDuty link.facts ∧
    (link.facts.courtOrdersSAPSSeizure →
      (link.facts.sapsMemberIdentity = some link.qualificationIdentity ∧
        IsDvaSAPSMember link.qualification))

theorem section9_saps_seizure_requires_qualified_member
    (link : Section9SAPSMemberDefinitionLink)
    (h : Section9SAPSMemberDefinitionLinkedCompliant link)
    (hOrder : link.facts.courtOrdersSAPSSeizure) :
    IsDvaSAPSMember link.qualification :=
  (h.2 hOrder).2

theorem section9_saps_seizure_requires_same_member_identity
    (link : Section9SAPSMemberDefinitionLink)
    (h : Section9SAPSMemberDefinitionLinkedCompliant link)
    (hOrder : link.facts.courtOrdersSAPSSeizure) :
    link.facts.sapsMemberIdentity = some link.qualificationIdentity :=
  (h.2 hOrder).1

/-- The post-seizure custody rules differ for firearms/arms and other
weapons. -/
inductive Section9WeaponClass
  | firearmOrArmUnderFirearmsControlAct
  | otherWeapon
  deriving DecidableEq, Repr

structure Section9CustodyFacts where
  weaponClass : Section9WeaponClass
  retainedBySAPS : Prop
  courtDirectsClerkToReferEvidenceRecordForSection102 : Prop
  clerkRefersEvidenceRecordToStationCommanderForSection102 : Prop
  evidenceRecordSentToNationalCommissioner : Prop
  distinctiveIdentificationMarkApplied : Prop
  custodyPeriodDeterminedByCourt : Prop
  returnOnlyByCourtOrder : Prop
  referralClerkIdentity : Nat

def Section9CustodyCompliant (f : Section9CustodyFacts) : Prop :=
  match f.weaponClass with
  | .firearmOrArmUnderFirearmsControlAct =>
      f.retainedBySAPS ∧
      f.courtDirectsClerkToReferEvidenceRecordForSection102 ∧
      f.clerkRefersEvidenceRecordToStationCommanderForSection102 ∧
      f.evidenceRecordSentToNationalCommissioner
  | .otherWeapon =>
      f.distinctiveIdentificationMarkApplied ∧
      f.custodyPeriodDeterminedByCourt ∧ f.returnOnlyByCourtOrder


/-- Section 9(3)(a)-(b): post-seizure retention and return are tracked for
one identified paragraph (b) weapon. The court supplies the retention period;
the model uses abstract period units and does not invent a statutory number
or calendar unit. Expiry of that period is necessary for release from custody
under this retention model, but is not itself authority to return the item. -/
structure Section9ReturnDecisionFacts where
  weaponIdentity : Nat
  seizedWeaponIdentity : Nat
  respondentIdentity : Nat
  ownerIdentity : Nat
  respondentIsOwner : Prop
  returnRecipientIdentity : Nat
  courtDeterminedRetentionPeriodUnits : Nat
  elapsedRetentionPeriodUnits : Nat
  courtOrdersReturn : Prop
  courtImposedReturnConditions : Prop
  returnConditionsSatisfied : Prop
  weaponReleasedFromCustody : Prop
  weaponActuallyReturned : Prop

def Section9ReturnRecipientCorrect
    (f : Section9ReturnDecisionFacts) : Prop :=
  (f.respondentIsOwner ∧
    f.returnRecipientIdentity = f.respondentIdentity) ∨
  (¬ f.respondentIsOwner ∧
    f.returnRecipientIdentity = f.ownerIdentity)

def Section9RetentionPeriodElapsed
    (f : Section9ReturnDecisionFacts) : Prop :=
  f.courtDeterminedRetentionPeriodUnits ≤ f.elapsedRetentionPeriodUnits

def Section9ReturnDecisionCompliant
    (f : Section9ReturnDecisionFacts) : Prop :=
  f.weaponIdentity = f.seizedWeaponIdentity ∧
  Section9ReturnRecipientCorrect f ∧
  (f.weaponReleasedFromCustody →
    Section9RetentionPeriodElapsed f) ∧
  (f.weaponActuallyReturned →
    (f.weaponReleasedFromCustody ∧ f.courtOrdersReturn ∧
      (f.courtImposedReturnConditions → f.returnConditionsSatisfied)))


/-- Section 1 "court" qualification for the s 9 seizure, custody-period
and return decisions. Each activated court action must be attributed to the
same qualified DVA court. -/
structure Section9CourtDefinitionLink where
  proceedingCourtIdentity : Nat
  decisionCourtIdentity : Nat
  qualificationCourtIdentity : Nat
  courtQualification : CourtQualification

def Section9CourtDefinitionLinked
    (link : Section9CourtDefinitionLink) : Prop :=
  link.proceedingCourtIdentity = link.decisionCourtIdentity ∧
    link.decisionCourtIdentity = link.qualificationCourtIdentity ∧
    IsDvaCourt link.courtQualification

def Section9SeizureCourtLinked
    (link : Section9CourtDefinitionLink)
    (facts : Section9SeizureGrounds) : Prop :=
  Section9SeizureDuty facts ∧
    (facts.courtOrdersSAPSSeizure → Section9CourtDefinitionLinked link)

def Section9CustodyCourtLinked
    (link : Section9CourtDefinitionLink)
    (facts : Section9CustodyFacts) : Prop :=
  Section9CustodyCompliant facts ∧
    (facts.weaponClass = .otherWeapon → Section9CourtDefinitionLinked link)

def Section9ReturnCourtLinked
    (link : Section9CourtDefinitionLink)
    (facts : Section9ReturnDecisionFacts) : Prop :=
  Section9ReturnDecisionCompliant facts ∧
    (facts.courtOrdersReturn → Section9CourtDefinitionLinked link)

/-- Cross-stage identity continuity for the paragraph (b) route. Each
representation—specified in the order, seized, marked, held in custody and
subject to a later disposition—must refer to the same physical weapon. This
does not assert that a disposition must already have occurred. -/
structure Section9WeaponIdentityChain where
  orderWeaponIdentity : Nat
  seizedWeaponIdentity : Nat
  markedWeaponIdentity : Nat
  custodyWeaponIdentity : Nat
  dispositionWeaponIdentity : Nat

def Section9WeaponIdentityChainCompliant
    (f : Section9WeaponIdentityChain) : Prop :=
  f.orderWeaponIdentity = f.seizedWeaponIdentity ∧
  f.seizedWeaponIdentity = f.markedWeaponIdentity ∧
  f.markedWeaponIdentity = f.custodyWeaponIdentity ∧
  f.custodyWeaponIdentity = f.dispositionWeaponIdentity

theorem section9_identity_chain_preserves_seized_item
    (f : Section9WeaponIdentityChain)
    (h : Section9WeaponIdentityChainCompliant f) :
    f.orderWeaponIdentity = f.seizedWeaponIdentity := h.1

theorem section9_identity_chain_preserves_marked_item
    (f : Section9WeaponIdentityChain)
    (h : Section9WeaponIdentityChainCompliant f) :
    f.seizedWeaponIdentity = f.markedWeaponIdentity := h.2.1

theorem section9_identity_chain_preserves_custody_item
    (f : Section9WeaponIdentityChain)
    (h : Section9WeaponIdentityChainCompliant f) :
    f.markedWeaponIdentity = f.custodyWeaponIdentity := h.2.2.1

theorem section9_identity_chain_preserves_disposition_item
    (f : Section9WeaponIdentityChain)
    (h : Section9WeaponIdentityChainCompliant f) :
    f.custodyWeaponIdentity = f.dispositionWeaponIdentity := h.2.2.2


theorem section9_return_requires_same_seized_weapon
    (f : Section9ReturnDecisionFacts)
    (h : Section9ReturnDecisionCompliant f) :
    f.weaponIdentity = f.seizedWeaponIdentity := h.1

theorem section9_return_requires_statutory_recipient
    (f : Section9ReturnDecisionFacts)
    (h : Section9ReturnDecisionCompliant f) :
    Section9ReturnRecipientCorrect f := h.2.1

theorem section9_release_requires_court_retention_period
    (f : Section9ReturnDecisionFacts)
    (h : Section9ReturnDecisionCompliant f)
    (hReleased : f.weaponReleasedFromCustody) :
    Section9RetentionPeriodElapsed f := h.2.2.1 hReleased

theorem section9_return_requires_court_order
    (f : Section9ReturnDecisionFacts)
    (h : Section9ReturnDecisionCompliant f)
    (hReturned : f.weaponActuallyReturned) :
    f.courtOrdersReturn := (h.2.2.2 hReturned).2.1

theorem section9_return_conditions_must_be_satisfied_when_imposed
    (f : Section9ReturnDecisionFacts)
    (h : Section9ReturnDecisionCompliant f)
    (hReturned : f.weaponActuallyReturned)
    (hConditions : f.courtImposedReturnConditions) :
    f.returnConditionsSatisfied :=
  (h.2.2.2 hReturned).2.2 hConditions


/-- DVA s 9(2) and (3) classify seized weapons by the two limbs of the
section 1 definition: paragraph (a) weapons take the SAPS-retention and
FCA s 102 referral route; paragraph (b) residual objects take the marked,
court-period custody route. The legacy constructor name
firearmOrArmUnderFirearmsControlAct denotes the paragraph (a) class as a
whole; it is not a claim that every paragraph (a) item is itself a firearm.
-/
def Section9CustodyClassForWeapon (weaponClass : WeaponClass) :
    Section9WeaponClass :=
  match weaponClass with
  | .airgun | .ammunition | .imitationFirearm | .muzzleLoadingFirearm |
    .firearm | .handgun => .firearmOrArmUnderFirearmsControlAct
  | .otherObjectLikelyToCauseGrievousBodilyHarmOrDangerousWound =>
      .otherWeapon

/-- Definition-to-consumer link for the s 9(2)/(3) custody split. The
definition evidence and custody facts must concern the same weapon, the
item must satisfy its applicable s 1 definition limb, and the custody
class must follow that limb. -/
structure Section9WeaponDefinitionLink where
  definitionEvidence : WeaponDefinitionEvidence
  custodyFacts : Section9CustodyFacts
  definitionWeaponIdentity : Nat
  custodyWeaponIdentity : Nat

def Section9WeaponDefinitionLinkedCompliant
    (link : Section9WeaponDefinitionLink) : Prop :=
  Section9CustodyCompliant link.custodyFacts ∧
    IsDvaWeapon link.definitionEvidence ∧
    link.definitionWeaponIdentity = link.custodyWeaponIdentity ∧
    link.custodyFacts.weaponClass =
      Section9CustodyClassForWeapon link.definitionEvidence.weaponClass

theorem section9_weapon_custody_link_requires_defined_weapon
    (link : Section9WeaponDefinitionLink)
    (h : Section9WeaponDefinitionLinkedCompliant link) :
    IsDvaWeapon link.definitionEvidence :=
  h.2.1

theorem section9_weapon_custody_link_requires_same_item
    (link : Section9WeaponDefinitionLink)
    (h : Section9WeaponDefinitionLinkedCompliant link) :
    link.definitionWeaponIdentity = link.custodyWeaponIdentity :=
  h.2.2.1

theorem section9_weapon_custody_class_follows_definition
    (link : Section9WeaponDefinitionLink)
    (h : Section9WeaponDefinitionLinkedCompliant link) :
    link.custodyFacts.weaponClass =
      Section9CustodyClassForWeapon link.definitionEvidence.weaponClass :=
  h.2.2.2

/-- Section 9(3): forfeiture of a non-firearm weapon is discretionary on
any of the three independent statutory grounds. -/
structure Section9ForfeitureFacts where
  weaponIsOtherWeapon : Prop
  valueBelowGazettedThreshold : Prop
  noReturnOrderWithin12Months : Prop
  forfeitureInInterestOfSafety : Prop
  courtOrdersForfeitureToState : Prop

def Section9ForfeitureOrderLawful (f : Section9ForfeitureFacts) : Prop :=
  f.courtOrdersForfeitureToState →
    (f.weaponIsOtherWeapon ∧
      (f.valueBelowGazettedThreshold ∨ f.noReturnOrderWithin12Months ∨
        f.forfeitureInInterestOfSafety))

/-- Section 9(4): on a final order, the clerk informs the station commander
and National Commissioner; the station commander checks firearm authority,
determines fitness under Firearms Control Act s 102, and reports the
decision to the National Commissioner. -/
structure Section9FinalOrderFirearmReview where
  finalProtectionOrderIssued : Prop
  clerkInformsStationCommanderAndNationalCommissionerAsSoonAsReasonablyPossible : Prop
  clerkInformsStationCommanderAndNationalCommissionerInPrescribedManner : Prop
  stationCommanderDeterminesFirearmAuthorisation : Prop
  stationCommanderDeterminesFitnessUnderSection102 : Prop
  decisionSentToNationalCommissioner : Prop
  notifierClerkIdentity : Nat

def Section9FinalOrderFirearmReviewDuty
    (f : Section9FinalOrderFirearmReview) : Prop :=
  f.finalProtectionOrderIssued →
    (f.clerkInformsStationCommanderAndNationalCommissionerAsSoonAsReasonablyPossible ∧
      f.clerkInformsStationCommanderAndNationalCommissionerInPrescribedManner ∧
      f.stationCommanderDeterminesFirearmAuthorisation ∧
      f.stationCommanderDeterminesFitnessUnderSection102 ∧
      f.decisionSentToNationalCommissioner)

end DomesticViolenceAct
