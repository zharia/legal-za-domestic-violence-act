import DVAActOnly.Minister
import DVAActOnly.ElectronicServiceProvider
import DVAActOnly.Weapon

namespace DomesticViolenceAct

/-!
# DVA section 1 "Minister" — Act-only consumer links

This module connects the section 1 defined Minister to the identified
operative uses in ss 5B(9), 9(3)(b)(i), 18(2), 19(1) and 19A(2).

Only the DVA's own propositions are represented. Actual tariff notices,
weapon-value determinations, regulations, prosecution-policy instruments,
external office qualifications and external statutory contents are not
imported. Where the DVA points to an external qualification or instrument,
the model retains only an opaque proposition/reference.
-/

/-! ## Section 5B(9): reasonable tariffs by Gazette notice

The Act names three compensation purposes. The model records the statutory
scope and reasonableness requirement without supplying any tariff amount or
modelling the content of a tariff notice.
-/

inductive DVASection5B9TariffPurpose
  | informationUnderSubsection1B
  | informationToRespondentUnderSubsection7
  | removalOrDisablingUnderSubsection6A
  deriving DecidableEq, Repr

def dvaSection5B9TariffPurposes : List DVASection5B9TariffPurpose :=
  [ .informationUnderSubsection1B
  , .informationToRespondentUnderSubsection7
  , .removalOrDisablingUnderSubsection6A ]

theorem dva_s5b9_has_three_tariff_compensation_purposes :
    dvaSection5B9TariffPurposes.length = 3 := by decide

structure DVASection5B9MinisterTariffFacts where
  ministerFacts : DVASection1MinisterFacts
  noticeIssuerIdentity : Nat
  noticePublishedInGazette : Prop
  providerClassEvidence : DVASection1ElectronicCommunicationsServiceProviderFacts
  tariffPrescribed : DVASection5B9TariffPurpose → Prop
  tariffIsReasonable : DVASection5B9TariffPurpose → Prop

def DVASection5B9MinisterTariffNoticeQualifies
    (f : DVASection5B9MinisterTariffFacts) : Prop :=
  DVASection1MinisterQualifies f.ministerFacts ∧
  f.ministerFacts.personIdentity = f.noticeIssuerIdentity ∧
  f.noticePublishedInGazette ∧
  DVASection1ElectronicCommunicationsServiceProviderQualifies
    f.providerClassEvidence ∧
  (∀ purpose, f.tariffPrescribed purpose ∧ f.tariffIsReasonable purpose)

theorem dva_s5b9_tariff_notice_requires_defined_minister
    (f : DVASection5B9MinisterTariffFacts)
    (h : DVASection5B9MinisterTariffNoticeQualifies f) :
    DVASection1MinisterQualifies f.ministerFacts :=
  h.1

theorem dva_s5b9_tariff_notice_requires_same_issuer
    (f : DVASection5B9MinisterTariffFacts)
    (h : DVASection5B9MinisterTariffNoticeQualifies f) :
    f.ministerFacts.personIdentity = f.noticeIssuerIdentity :=
  h.2.1

theorem dva_s5b9_tariff_notice_requires_Gazette_publication
    (f : DVASection5B9MinisterTariffFacts)
    (h : DVASection5B9MinisterTariffNoticeQualifies f) :
    f.noticePublishedInGazette :=
  h.2.2.1

theorem dva_s5b9_tariff_notice_covers_each_statutory_purpose
    (f : DVASection5B9MinisterTariffFacts)
    (h : DVASection5B9MinisterTariffNoticeQualifies f)
    (purpose : DVASection5B9TariffPurpose) :
    f.tariffPrescribed purpose ∧ f.tariffIsReasonable purpose :=
  h.2.2.2.2 purpose

/-! ## Section 9(3)(b)(i): opaque Gazette threshold reference

The DVA makes the court's opinion that the seized weapon's value is below
the amount determined by the Minister in the Gazette a forfeiture ground.
The amount and the Gazette determination's contents are not modelled.
-/

structure DVASection9MinisterWeaponValueReferenceFacts where
  ministerFacts : DVASection1MinisterFacts
  determinationIssuerIdentity : Nat
  determinationPublishedInGazette : Prop
  weaponFacts : DVASection1WeaponEvidence
  seizedWeaponIdentity : Nat
  courtIsOfOpinionWeaponValueBelowDeterminedAmount : Prop

def DVASection9MinisterWeaponValueReferenceQualifies
    (f : DVASection9MinisterWeaponValueReferenceFacts) : Prop :=
  DVASection1MinisterQualifies f.ministerFacts ∧
  f.ministerFacts.personIdentity = f.determinationIssuerIdentity ∧
  f.determinationPublishedInGazette ∧
  DVASection1WeaponQualifies f.weaponFacts ∧
  f.weaponFacts.weaponIdentity = f.seizedWeaponIdentity ∧
  f.courtIsOfOpinionWeaponValueBelowDeterminedAmount

theorem dva_s9_3_b_i_requires_defined_minister
    (f : DVASection9MinisterWeaponValueReferenceFacts)
    (h : DVASection9MinisterWeaponValueReferenceQualifies f) :
    DVASection1MinisterQualifies f.ministerFacts :=
  h.1

theorem dva_s9_3_b_i_binds_determination_issuer
    (f : DVASection9MinisterWeaponValueReferenceFacts)
    (h : DVASection9MinisterWeaponValueReferenceQualifies f) :
    f.ministerFacts.personIdentity = f.determinationIssuerIdentity :=
  h.2.1

theorem dva_s9_3_b_i_requires_Gazette_determination
    (f : DVASection9MinisterWeaponValueReferenceFacts)
    (h : DVASection9MinisterWeaponValueReferenceQualifies f) :
    f.determinationPublishedInGazette :=
  h.2.2.1

theorem dva_s9_3_b_i_binds_same_seized_weapon
    (f : DVASection9MinisterWeaponValueReferenceFacts)
    (h : DVASection9MinisterWeaponValueReferenceQualifies f) :
    f.weaponFacts.weaponIdentity = f.seizedWeaponIdentity :=
  h.2.2.2.2.1

theorem dva_s9_3_b_i_preserves_court_value_opinion
    (f : DVASection9MinisterWeaponValueReferenceFacts)
    (h : DVASection9MinisterWeaponValueReferenceQualifies f) :
    f.courtIsOfOpinionWeaponValueBelowDeterminedAmount :=
  h.2.2.2.2.2

/-! ## Section 18(2): consultation with the defined Minister

The National Director of Public Prosecutions qualification is an opaque
cross-reference to the named external Act. No content of that Act is imported.
The DVA's own consultation sequence and required policy outputs are retained.
-/

structure DVASection18MinisterConsultationFacts where
  nationalDirectorIdentity : Nat
  nationalDirectorQualificationUnderReferencedAct : Nat → Prop
  ministerFacts : DVASection1MinisterFacts
  consultedMinisterIdentity : Nat
  directorsOfPublicProsecutionsConsulted : Prop
  prosecutionPolicyDetermined : Prop
  policyDirectivesIssued : Prop

def DVASection18MinisterConsultationQualifies
    (f : DVASection18MinisterConsultationFacts) : Prop :=
  f.nationalDirectorQualificationUnderReferencedAct f.nationalDirectorIdentity ∧
  DVASection1MinisterQualifies f.ministerFacts ∧
  f.ministerFacts.personIdentity = f.consultedMinisterIdentity ∧
  f.directorsOfPublicProsecutionsConsulted ∧
  f.prosecutionPolicyDetermined ∧
  f.policyDirectivesIssued

theorem dva_s18_2_consultation_binds_qualification_to_national_director
    (f : DVASection18MinisterConsultationFacts)
    (h : DVASection18MinisterConsultationQualifies f) :
    f.nationalDirectorQualificationUnderReferencedAct f.nationalDirectorIdentity :=
  h.1

theorem dva_s18_2_consultation_requires_defined_minister
    (f : DVASection18MinisterConsultationFacts)
    (h : DVASection18MinisterConsultationQualifies f) :
    DVASection1MinisterQualifies f.ministerFacts :=
  h.2.1

theorem dva_s18_2_consultation_binds_same_minister
    (f : DVASection18MinisterConsultationFacts)
    (h : DVASection18MinisterConsultationQualifies f) :
    f.ministerFacts.personIdentity = f.consultedMinisterIdentity :=
  h.2.2.1

theorem dva_s18_2_preserves_consultation_sequence_and_outputs
    (f : DVASection18MinisterConsultationFacts)
    (h : DVASection18MinisterConsultationQualifies f) :
    f.directorsOfPublicProsecutionsConsulted ∧
    f.prosecutionPolicyDetermined ∧
    f.policyDirectivesIssued :=
  ⟨h.2.2.2.1,h.2.2.2.2.1,h.2.2.2.2.2⟩

/-! ## Section 18(2): complete DPP consultation coverage

The identities of the Directors of Public Prosecutions are external to the
DVA and remain an opaque, source-evidenced set. No names or fixed count are
invented. The DVA duty is represented as consultation with every member of
the complete required set, after the Minister consultation.
-/

structure DVASection18DPPConsultationCoverage where
  requiredDPPIdentities : List Nat
  consultedDPPIdentities : List Nat
  requiredDPPSetComplete : Prop

def DVASection18DPPConsultationCoverageComplete
    (f : DVASection18DPPConsultationCoverage) : Prop :=
  f.requiredDPPSetComplete ∧
  f.requiredDPPIdentities ≠ [] ∧
  ∀ dppIdentity, dppIdentity ∈ f.requiredDPPIdentities →
    dppIdentity ∈ f.consultedDPPIdentities

structure DVASection18CompleteConsultationFacts where
  consultationFacts : DVASection18MinisterConsultationFacts
  dppCoverage : DVASection18DPPConsultationCoverage
  directorsOfPublicProsecutionsConsultedBeforePolicyDetermination : Prop
  ministerConsultedInPolicyDetermination : Prop

def DVASection18CompleteConsultationQualifies
    (f : DVASection18CompleteConsultationFacts) : Prop :=
  DVASection18MinisterConsultationQualifies f.consultationFacts ∧
  f.directorsOfPublicProsecutionsConsultedBeforePolicyDetermination ∧
  f.ministerConsultedInPolicyDetermination ∧
  DVASection18DPPConsultationCoverageComplete f.dppCoverage

theorem dva_s18_2_requires_complete_dpp_consultation_coverage
    (f : DVASection18CompleteConsultationFacts)
    (h : DVASection18CompleteConsultationQualifies f) :
    DVASection18DPPConsultationCoverageComplete f.dppCoverage :=
  h.2.2.2

theorem dva_s18_2_requires_every_dpp_in_complete_set_to_be_consulted
    (f : DVASection18CompleteConsultationFacts)
    (h : DVASection18CompleteConsultationQualifies f)
    (dppIdentity : Nat)
    (hRequired : dppIdentity ∈ f.dppCoverage.requiredDPPIdentities) :
    dppIdentity ∈ f.dppCoverage.consultedDPPIdentities :=
  (dva_s18_2_requires_complete_dpp_consultation_coverage f h).2.2
    dppIdentity hRequired


/-! ## Section 19(1): discretionary regulation-making power

This is only the DVA's conferral of a discretionary power on the defined
Minister. It does not model, enumerate, import or validate any regulation.
-/

structure DVASection19MinisterPowerFacts where
  ministerFacts : DVASection1MinisterFacts
  exercisingMinisterIdentity : Nat

def DVASection19MinisterMayExerciseRegulationPower
    (f : DVASection19MinisterPowerFacts) : Prop :=
  DVASection1MinisterQualifies f.ministerFacts ∧
  f.ministerFacts.personIdentity = f.exercisingMinisterIdentity

theorem dva_s19_1_power_is_discretionary_for_defined_minister
    (f : DVASection19MinisterPowerFacts)
    (h : DVASection19MinisterMayExerciseRegulationPower f) :
    DVASection1MinisterQualifies f.ministerFacts ∧
    f.ministerFacts.personIdentity = f.exercisingMinisterIdentity :=
  h

/-! ## Section 19A(2): submission and failure reporting

The DVA's own reporting triggers and time conditions are represented.
Whether regulations are necessary or required is retained as an input; no
regulation's content or validity requirements are imported. Parliament's
determination of later reporting intervals is also represented as a condition.
-/

structure DVASection19A2ReportingFacts where
  ministerFacts : DVASection1MinisterFacts
  reportingMinisterIdentity : Nat
  regulationsNecessaryOrRequiredForProperImplementationAndAdministration : Prop
  regulationsSubmittedToParliament : Prop
  regulationsSubmittedWithin12MonthsOfAssent : Prop
  failureAndReasonsReportedToParliament : Prop
  failureReportBeforeEndOfFollowingMonth : Prop
  parliamentHasDeterminedFurtherReportingIntervals : Prop
  reportsMadeAtParliamentDeterminedIntervals : Prop

def DVASection19A2SubmissionDutySatisfied
    (f : DVASection19A2ReportingFacts) : Prop :=
  DVASection1MinisterQualifies f.ministerFacts ∧
  f.ministerFacts.personIdentity = f.reportingMinisterIdentity ∧
  (f.regulationsNecessaryOrRequiredForProperImplementationAndAdministration →
    (f.regulationsSubmittedToParliament ∧
      f.regulationsSubmittedWithin12MonthsOfAssent))

def DVASection19A2FailureReportingDutySatisfied
    (f : DVASection19A2ReportingFacts) : Prop :=
  DVASection1MinisterQualifies f.ministerFacts ∧
  f.ministerFacts.personIdentity = f.reportingMinisterIdentity ∧
  ((f.regulationsNecessaryOrRequiredForProperImplementationAndAdministration ∧
      ¬ f.regulationsSubmittedWithin12MonthsOfAssent) →
    (f.failureAndReasonsReportedToParliament ∧
      f.failureReportBeforeEndOfFollowingMonth)) ∧
  ((f.regulationsNecessaryOrRequiredForProperImplementationAndAdministration ∧
      ¬ f.regulationsSubmittedWithin12MonthsOfAssent ∧
      f.parliamentHasDeterminedFurtherReportingIntervals) →
    f.reportsMadeAtParliamentDeterminedIntervals)

/-- Full compliance keeps the submission duty distinct from the additional
failure-reporting duty. A failure report does not cure late submission. -/
def DVASection19A2ReportingCompliant
    (f : DVASection19A2ReportingFacts) : Prop :=
  DVASection19A2SubmissionDutySatisfied f ∧
  DVASection19A2FailureReportingDutySatisfied f

theorem dva_s19a2_reporting_requires_defined_minister
    (f : DVASection19A2ReportingFacts)
    (h : DVASection19A2ReportingCompliant f) :
    DVASection1MinisterQualifies f.ministerFacts :=
  h.1.1

theorem dva_s19a2_reporting_binds_same_minister
    (f : DVASection19A2ReportingFacts)
    (h : DVASection19A2ReportingCompliant f) :
    f.ministerFacts.personIdentity = f.reportingMinisterIdentity :=
  h.1.2.1

theorem dva_s19a2_requires_submission_within_12_months_when_required
    (f : DVASection19A2ReportingFacts)
    (h : DVASection19A2ReportingCompliant f)
    (hRequired :
      f.regulationsNecessaryOrRequiredForProperImplementationAndAdministration) :
    f.regulationsSubmittedToParliament ∧
      f.regulationsSubmittedWithin12MonthsOfAssent :=
  h.1.2.2 hRequired

theorem dva_s19a2_requires_failure_report_when_submission_is_late_or_absent
    (f : DVASection19A2ReportingFacts)
    (h : DVASection19A2FailureReportingDutySatisfied f)
    (hRequired :
      f.regulationsNecessaryOrRequiredForProperImplementationAndAdministration)
    (hNotTimely : ¬ f.regulationsSubmittedWithin12MonthsOfAssent) :
    f.failureAndReasonsReportedToParliament ∧
      f.failureReportBeforeEndOfFollowingMonth :=
  h.2.2.1 ⟨hRequired,hNotTimely⟩

theorem dva_s19a2_requires_later_reports_only_at_determined_intervals
    (f : DVASection19A2ReportingFacts)
    (h : DVASection19A2FailureReportingDutySatisfied f)
    (hRequired :
      f.regulationsNecessaryOrRequiredForProperImplementationAndAdministration)
    (hNotTimely : ¬ f.regulationsSubmittedWithin12MonthsOfAssent)
    (hIntervals : f.parliamentHasDeterminedFurtherReportingIntervals) :
    f.reportsMadeAtParliamentDeterminedIntervals :=
  h.2.2.2 ⟨hRequired,hNotTimely,hIntervals⟩

/-- Section 19A(2)(c): late submission and subsequent making do not affect
the validity of the regulations. This records only the DVA's stated effect;
it does not model any regulation. -/
def DVASection19A2LateSubmissionValidityUnaffected
    (lateSubmissionAfter12Months regulationsMadeThereafter validityUnaffected : Prop) : Prop :=
  (lateSubmissionAfter12Months ∧ regulationsMadeThereafter) →
    validityUnaffected

theorem dva_s19a2_late_submission_does_not_affect_validity
    (lateSubmissionAfter12Months regulationsMadeThereafter validityUnaffected : Prop)
    (h : DVASection19A2LateSubmissionValidityUnaffected
      lateSubmissionAfter12Months regulationsMadeThereafter validityUnaffected)
    (hLate : lateSubmissionAfter12Months)
    (hMade : regulationsMadeThereafter) :
    validityUnaffected :=
  h ⟨hLate,hMade⟩


private def ministerConsumerMinister (identity : Nat) :
    DVASection1MinisterFacts :=
  { personIdentity := identity
    isCabinetMember := True
    responsibleForAdministrationOfJustice := True }

private def ministerConsumerProvider :
    DVASection1ElectronicCommunicationsServiceProviderFacts :=
  { providerIdentity := 80
    providerKind := .entity
    authorisationRoute := .licensed
    licensedUnderChapter3ToProvideService := True
    exemptedFromChapter3LicensingToProvideService := False
    serviceFacts :=
      { serviceIdentity := 81
        whollyConsistsOfConveyance := True
        mainlyConsistsOfConveyance := False
        conveyanceByAnyMeans := True
        conveysElectronicCommunication := True
        overElectronicCommunicationNetwork := True
        isBroadcastingServiceUnderReferencedDefinition := False } }

private def ministerConsumerS5B9Fixture :
    DVASection5B9MinisterTariffFacts :=
  { ministerFacts := ministerConsumerMinister 1
    noticeIssuerIdentity := 1
    noticePublishedInGazette := True
    providerClassEvidence := ministerConsumerProvider
    tariffPrescribed := fun _ => True
    tariffIsReasonable := fun _ => True }

private def ministerConsumerS9Fixture :
    DVASection9MinisterWeaponValueReferenceFacts :=
  { ministerFacts := ministerConsumerMinister 2
    determinationIssuerIdentity := 2
    determinationPublishedInGazette := True
    weaponFacts :=
      { weaponIdentity := 901
        weaponClass := .otherObject
        likelyToInflictGrievousBodilyHarmIfUsedToCommitAssault := True }
    seizedWeaponIdentity := 901
    courtIsOfOpinionWeaponValueBelowDeterminedAmount := True }

private def ministerConsumerS18Fixture :
    DVASection18MinisterConsultationFacts :=
  { nationalDirectorIdentity := 3
    nationalDirectorQualificationUnderReferencedAct := fun identity => identity = 3
    ministerFacts := ministerConsumerMinister 4
    consultedMinisterIdentity := 4
    directorsOfPublicProsecutionsConsulted := True
    prosecutionPolicyDetermined := True
    policyDirectivesIssued := True }

private def ministerConsumerS18CompleteFixture :
    DVASection18CompleteConsultationFacts :=
  { consultationFacts := ministerConsumerS18Fixture
    dppCoverage :=
      { requiredDPPIdentities := [10,11]
        consultedDPPIdentities := [10,11,12]
        requiredDPPSetComplete := True }
    directorsOfPublicProsecutionsConsultedBeforePolicyDetermination := True
    ministerConsultedInPolicyDetermination := True }

private def ministerConsumerS18IncompleteCoverageFixture :
    DVASection18CompleteConsultationFacts :=
  { ministerConsumerS18CompleteFixture with
    dppCoverage :=
      { requiredDPPIdentities := [10,11]
        consultedDPPIdentities := [10]
        requiredDPPSetComplete := True } }

private def ministerConsumerS18IncompleteUniverseFixture :
    DVASection18CompleteConsultationFacts :=
  { ministerConsumerS18CompleteFixture with
    dppCoverage :=
      { ministerConsumerS18CompleteFixture.dppCoverage with
        requiredDPPSetComplete := False } }

private def ministerConsumerS18DPPAfterDeterminationFixture :
    DVASection18CompleteConsultationFacts :=
  { ministerConsumerS18CompleteFixture with
    directorsOfPublicProsecutionsConsultedBeforePolicyDetermination := False }

private def ministerConsumerS19Fixture :
    DVASection19MinisterPowerFacts :=
  { ministerFacts := ministerConsumerMinister 5
    exercisingMinisterIdentity := 5 }

private def ministerConsumerS19ATimelyFixture :
    DVASection19A2ReportingFacts :=
  { ministerFacts := ministerConsumerMinister 6
    reportingMinisterIdentity := 6
    regulationsNecessaryOrRequiredForProperImplementationAndAdministration := True
    regulationsSubmittedToParliament := True
    regulationsSubmittedWithin12MonthsOfAssent := True
    failureAndReasonsReportedToParliament := False
    failureReportBeforeEndOfFollowingMonth := False
    parliamentHasDeterminedFurtherReportingIntervals := False
    reportsMadeAtParliamentDeterminedIntervals := False }

private def ministerConsumerS19ALateFixture :
    DVASection19A2ReportingFacts :=
  { ministerFacts := ministerConsumerMinister 7
    reportingMinisterIdentity := 7
    regulationsNecessaryOrRequiredForProperImplementationAndAdministration := True
    regulationsSubmittedToParliament := False
    regulationsSubmittedWithin12MonthsOfAssent := False
    failureAndReasonsReportedToParliament := True
    failureReportBeforeEndOfFollowingMonth := True
    parliamentHasDeterminedFurtherReportingIntervals := True
    reportsMadeAtParliamentDeterminedIntervals := True }

example : DVASection5B9MinisterTariffNoticeQualifies
    ministerConsumerS5B9Fixture := by
  simp [DVASection5B9MinisterTariffNoticeQualifies,
    DVASection1MinisterQualifies,
    DVASection1ElectronicCommunicationsServiceProviderQualifies,
    DVASection1ElectronicCommunicationsServiceQualifies,
    ministerConsumerS5B9Fixture,ministerConsumerMinister,
    ministerConsumerProvider]

example : ¬ DVASection5B9MinisterTariffNoticeQualifies
    { ministerConsumerS5B9Fixture with noticeIssuerIdentity := 99 } := by
  simp [DVASection5B9MinisterTariffNoticeQualifies,
    DVASection1MinisterQualifies,
    DVASection1ElectronicCommunicationsServiceProviderQualifies,
    DVASection1ElectronicCommunicationsServiceQualifies,
    ministerConsumerS5B9Fixture,ministerConsumerMinister,
    ministerConsumerProvider]

example : ¬ DVASection5B9MinisterTariffNoticeQualifies
    { ministerConsumerS5B9Fixture with
      tariffIsReasonable := fun purpose =>
        purpose ≠ .informationToRespondentUnderSubsection7 } := by
  simp [DVASection5B9MinisterTariffNoticeQualifies,
    DVASection1MinisterQualifies,
    DVASection1ElectronicCommunicationsServiceProviderQualifies,
    DVASection1ElectronicCommunicationsServiceQualifies,
    ministerConsumerS5B9Fixture,ministerConsumerMinister,
    ministerConsumerProvider]

example : DVASection9MinisterWeaponValueReferenceQualifies
    ministerConsumerS9Fixture := by
  simp [DVASection9MinisterWeaponValueReferenceQualifies,
    DVASection1MinisterQualifies,DVASection1WeaponQualifies,
    ministerConsumerS9Fixture,ministerConsumerMinister]

example : ¬ DVASection9MinisterWeaponValueReferenceQualifies
    { ministerConsumerS9Fixture with seizedWeaponIdentity := 902 } := by
  simp [DVASection9MinisterWeaponValueReferenceQualifies,
    DVASection1MinisterQualifies,DVASection1WeaponQualifies,
    ministerConsumerS9Fixture,ministerConsumerMinister]

example : DVASection18MinisterConsultationQualifies
    ministerConsumerS18Fixture := by
  simp [DVASection18MinisterConsultationQualifies,
    DVASection1MinisterQualifies,ministerConsumerS18Fixture,
    ministerConsumerMinister]

example : ¬ DVASection18MinisterConsultationQualifies
    { ministerConsumerS18Fixture with
      nationalDirectorQualificationUnderReferencedAct := fun identity =>
        identity ≠ 3 } := by
  simp [DVASection18MinisterConsultationQualifies,
    DVASection1MinisterQualifies,ministerConsumerS18Fixture,
    ministerConsumerMinister]

example : ¬ DVASection18MinisterConsultationQualifies
    { ministerConsumerS18Fixture with
      directorsOfPublicProsecutionsConsulted := False } := by
  simp [DVASection18MinisterConsultationQualifies,
    DVASection1MinisterQualifies,ministerConsumerS18Fixture,
    ministerConsumerMinister]

example : DVASection18CompleteConsultationQualifies
    ministerConsumerS18CompleteFixture := by
  simp [DVASection18CompleteConsultationQualifies,
    DVASection18MinisterConsultationQualifies,
    DVASection18DPPConsultationCoverageComplete,
    DVASection1MinisterQualifies,ministerConsumerS18CompleteFixture,
    ministerConsumerS18Fixture,ministerConsumerMinister]

example : ¬ DVASection18CompleteConsultationQualifies
    ministerConsumerS18IncompleteCoverageFixture := by
  simp [DVASection18CompleteConsultationQualifies,
    DVASection18MinisterConsultationQualifies,
    DVASection18DPPConsultationCoverageComplete,
    DVASection1MinisterQualifies,ministerConsumerS18IncompleteCoverageFixture,
    ministerConsumerS18CompleteFixture,ministerConsumerS18Fixture,
    ministerConsumerMinister]

example : ¬ DVASection18CompleteConsultationQualifies
    ministerConsumerS18IncompleteUniverseFixture := by
  simp [DVASection18CompleteConsultationQualifies,
    DVASection18MinisterConsultationQualifies,
    DVASection18DPPConsultationCoverageComplete,
    DVASection1MinisterQualifies,ministerConsumerS18IncompleteUniverseFixture,
    ministerConsumerS18CompleteFixture,ministerConsumerS18Fixture,
    ministerConsumerMinister]

example : ¬ DVASection18CompleteConsultationQualifies
    ministerConsumerS18DPPAfterDeterminationFixture := by
  simp [DVASection18CompleteConsultationQualifies,
    DVASection18MinisterConsultationQualifies,
    DVASection18DPPConsultationCoverageComplete,
    DVASection1MinisterQualifies,ministerConsumerS18DPPAfterDeterminationFixture,
    ministerConsumerS18CompleteFixture,ministerConsumerS18Fixture,
    ministerConsumerMinister]

example : DVASection19MinisterMayExerciseRegulationPower
    ministerConsumerS19Fixture := by
  simp [DVASection19MinisterMayExerciseRegulationPower,
    DVASection1MinisterQualifies,ministerConsumerS19Fixture,
    ministerConsumerMinister]

example : ¬ DVASection19MinisterMayExerciseRegulationPower
    { ministerConsumerS19Fixture with exercisingMinisterIdentity := 99 } := by
  simp [DVASection19MinisterMayExerciseRegulationPower,
    DVASection1MinisterQualifies,ministerConsumerS19Fixture,
    ministerConsumerMinister]

example : DVASection19A2ReportingCompliant
    ministerConsumerS19ATimelyFixture := by
  simp [DVASection19A2ReportingCompliant,
    DVASection19A2SubmissionDutySatisfied,
    DVASection19A2FailureReportingDutySatisfied,
    DVASection1MinisterQualifies,ministerConsumerS19ATimelyFixture,
    ministerConsumerMinister]

example : DVASection19A2FailureReportingDutySatisfied
    ministerConsumerS19ALateFixture := by
  simp [DVASection19A2FailureReportingDutySatisfied,
    DVASection1MinisterQualifies,ministerConsumerS19ALateFixture,
    ministerConsumerMinister]

example : ¬ DVASection19A2ReportingCompliant
    ministerConsumerS19ALateFixture := by
  simp [DVASection19A2ReportingCompliant,
    DVASection19A2SubmissionDutySatisfied,
    DVASection19A2FailureReportingDutySatisfied,
    DVASection1MinisterQualifies,ministerConsumerS19ALateFixture,
    ministerConsumerMinister]

example : ¬ DVASection19A2FailureReportingDutySatisfied
    { ministerConsumerS19ALateFixture with
      failureAndReasonsReportedToParliament := False } := by
  simp [DVASection19A2FailureReportingDutySatisfied,
    DVASection1MinisterQualifies,ministerConsumerS19ALateFixture,
    ministerConsumerMinister]

example :
    DVASection19A2LateSubmissionValidityUnaffected
      True True True := by
  simp [DVASection19A2LateSubmissionValidityUnaffected]

end DomesticViolenceAct
