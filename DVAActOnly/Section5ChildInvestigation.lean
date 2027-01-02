import DVAActOnly.Court
import DVAActOnly.Definitions

namespace DomesticViolenceAct

/-!
# DVA section 5(1A): child investigation routes

Where circumstances permit, the court considering an application under
s 5(1) may cause an investigation concerning a child affected by the
proceedings to be carried out by either:
(a) a Family Advocate in whose area of jurisdiction the court is; or
(b) a designated social worker, where it appears to the court that a child
involved in or affected by the proceedings is in need of care and protection.

The named external Acts are retained only as opaque qualifications. Their
definitions, procedures and legal tests are not imported. These predicates
represent an investigation actually caused by the court; they do not turn
the DVA's discretionary "may cause" into a mandatory duty.
-/

inductive DVASection5ChildInvestigationRoute
  | familyAdvocate
  | designatedSocialWorker
  deriving DecidableEq, Repr

def dvaSection5ChildInvestigationRoutes :
    List DVASection5ChildInvestigationRoute :=
  [.familyAdvocate,.designatedSocialWorker]

theorem dva_s5_1a_has_two_investigation_routes :
    dvaSection5ChildInvestigationRoutes.length = 2 := by decide

/-- Opaque external qualification attached to the identified Family
Advocate. The referenced Act's criteria remain outside the DVA-only model. -/
structure DVASection5FamilyAdvocateQualificationFacts where
  personIdentity : Nat
  qualifiesUnderReferencedAct : Prop
  deriving Repr

/-- Opaque area-of-jurisdiction evidence tied to both the Family Advocate
and the application court named in s 5(1A)(a). -/
structure DVASection5FamilyAdvocateAreaFacts where
  familyAdvocateIdentity : Nat
  courtIdentity : Nat
  courtWithinAdvocateArea : Prop
  deriving Repr

/-! ## Section 5(1A)(a): Family Advocate route -/

structure DVASection5FamilyAdvocateInvestigationFacts where
  applicationMadeUnderDVASection4_1b : Prop
  circumstancesPermit : Prop
  applicationCourtIdentity : Nat
  applicationCourtFacts : DVASection1CourtFacts
  investigationCourtIdentity : Nat
  childIdentity : Nat
  childIdentityInProceedings : Nat
  childAgeInYears : Nat
  childAffectedByProceedings : Prop
  familyAdvocateIdentity : Nat
  familyAdvocateQualification : DVASection5FamilyAdvocateQualificationFacts
  familyAdvocateArea : DVASection5FamilyAdvocateAreaFacts
  courtCausedInvestigation : Prop

def DVASection5FamilyAdvocateInvestigationQualifies
    (f : DVASection5FamilyAdvocateInvestigationFacts) : Prop :=
  f.applicationMadeUnderDVASection4_1b ∧
  f.circumstancesPermit ∧
  f.applicationCourtIdentity = f.investigationCourtIdentity ∧
  f.childIdentity = f.childIdentityInProceedings ∧
  DVASection1Child f.childAgeInYears ∧
  f.childAffectedByProceedings ∧
  f.familyAdvocateQualification.personIdentity = f.familyAdvocateIdentity ∧
  f.familyAdvocateQualification.qualifiesUnderReferencedAct ∧
  f.familyAdvocateArea.familyAdvocateIdentity = f.familyAdvocateIdentity ∧
  f.familyAdvocateArea.courtIdentity = f.applicationCourtIdentity ∧
  f.familyAdvocateArea.courtWithinAdvocateArea ∧
  f.courtCausedInvestigation ∧
  DVASection1CourtQualifies f.applicationCourtFacts ∧
  f.applicationCourtIdentity = f.applicationCourtFacts.courtIdentity

theorem dva_s5_1a_a_family_advocate_route_requires_DVA_child
    (f : DVASection5FamilyAdvocateInvestigationFacts)
    (h : DVASection5FamilyAdvocateInvestigationQualifies f) :
    DVASection1Child f.childAgeInYears :=
  h.2.2.2.2.1

theorem dva_s5_1a_a_family_advocate_qualification_is_same_person
    (f : DVASection5FamilyAdvocateInvestigationFacts)
    (h : DVASection5FamilyAdvocateInvestigationQualifies f) :
    f.familyAdvocateQualification.personIdentity = f.familyAdvocateIdentity :=
  h.2.2.2.2.2.2.1

theorem dva_s5_1a_a_family_advocate_area_is_same_person_and_court
    (f : DVASection5FamilyAdvocateInvestigationFacts)
    (h : DVASection5FamilyAdvocateInvestigationQualifies f) :
    f.familyAdvocateArea.familyAdvocateIdentity = f.familyAdvocateIdentity ∧
    f.familyAdvocateArea.courtIdentity = f.applicationCourtIdentity := by
  rcases h with ⟨hApplication,hCircumstances,hSameCourt,hSameChild,
    hChild,hAffected,hAdvocateIdentity,hAdvocate,hAreaAdvocateIdentity,
    hAreaCourtIdentity,hArea,hCaused,hDvaCourt,hCourtIdentity⟩
  exact ⟨hAreaAdvocateIdentity,hAreaCourtIdentity⟩

theorem dva_s5_1a_a_requires_family_advocate_area_to_cover_application_court
    (f : DVASection5FamilyAdvocateInvestigationFacts)
    (h : DVASection5FamilyAdvocateInvestigationQualifies f) :
    f.familyAdvocateArea.courtWithinAdvocateArea :=
  h.2.2.2.2.2.2.2.2.2.2.1

theorem dva_s5_1a_a_requires_qualified_DVA_court
    (f : DVASection5FamilyAdvocateInvestigationFacts)
    (h : DVASection5FamilyAdvocateInvestigationQualifies f) :
    DVASection1CourtQualifies f.applicationCourtFacts ∧
      f.applicationCourtIdentity = f.applicationCourtFacts.courtIdentity := by
  rcases h with ⟨hApplication,hCircumstances,hSameCourt,hSameChild,
    hChild,hAffected,hAdvocateIdentity,hAdvocate,hAreaAdvocateIdentity,
    hAreaCourtIdentity,hArea,hCaused,hDvaCourt,hCourtIdentity⟩
  exact ⟨hDvaCourt,hCourtIdentity⟩

theorem dva_s5_1a_a_binds_same_child_and_court
    (f : DVASection5FamilyAdvocateInvestigationFacts)
    (h : DVASection5FamilyAdvocateInvestigationQualifies f) :
    f.applicationCourtIdentity = f.investigationCourtIdentity ∧
    f.childIdentity = f.childIdentityInProceedings :=
  ⟨h.2.2.1,h.2.2.2.1⟩

/-- Identity-bearing opaque qualification evidence for the external
Children's Act s 47 designated-social-worker route. The external statutory
qualification remains uninterpreted; its subject is not left unbound. -/
structure DVASection5DesignatedSocialWorkerQualificationFacts where
  personIdentity : Nat
  qualifiesUnderReferencedActSection47 : Prop
  deriving Repr

/-! ## Section 5(1A)(b): designated social worker route -/

structure DVASection5DesignatedSocialWorkerInvestigationFacts where
  applicationMadeUnderDVASection4_1b : Prop
  circumstancesPermit : Prop
  applicationCourtIdentity : Nat
  applicationCourtFacts : DVASection1CourtFacts
  investigationCourtIdentity : Nat
  childIdentity : Nat
  childIdentityInProceedings : Nat
  childAgeInYears : Nat
  childInvolvedOrAffectedByProceedings : Prop
  courtAppearsChildInNeedOfCareAndProtection : Prop
  designatedSocialWorkerIdentity : Nat
  dvaSocialWorkerEvidence : DVASection1SocialWorkerFacts
  designatedSocialWorkerQualification : DVASection5DesignatedSocialWorkerQualificationFacts
  courtCausedInvestigation : Prop

def DVASection5DesignatedSocialWorkerInvestigationQualifies
    (f : DVASection5DesignatedSocialWorkerInvestigationFacts) : Prop :=
  f.applicationMadeUnderDVASection4_1b ∧
  f.circumstancesPermit ∧
  f.applicationCourtIdentity = f.investigationCourtIdentity ∧
  f.childIdentity = f.childIdentityInProceedings ∧
  DVASection1Child f.childAgeInYears ∧
  f.childInvolvedOrAffectedByProceedings ∧
  f.courtAppearsChildInNeedOfCareAndProtection ∧
  DVASection1SocialWorkerQualifies f.dvaSocialWorkerEvidence ∧
  f.dvaSocialWorkerEvidence.personIdentity = f.designatedSocialWorkerIdentity ∧
  f.designatedSocialWorkerQualification.personIdentity = f.designatedSocialWorkerIdentity ∧
  f.designatedSocialWorkerQualification.qualifiesUnderReferencedActSection47 ∧
  f.courtCausedInvestigation ∧
  DVASection1CourtQualifies f.applicationCourtFacts ∧
  f.applicationCourtIdentity = f.applicationCourtFacts.courtIdentity

theorem dva_s5_1a_b_designated_social_worker_qualification_is_same_person
    (f : DVASection5DesignatedSocialWorkerInvestigationFacts)
    (h : DVASection5DesignatedSocialWorkerInvestigationQualifies f) :
    f.designatedSocialWorkerQualification.personIdentity =
      f.designatedSocialWorkerIdentity :=
  h.2.2.2.2.2.2.2.2.2.1

theorem dva_s5_1a_b_designated_social_worker_route_requires_DVA_child
    (f : DVASection5DesignatedSocialWorkerInvestigationFacts)
    (h : DVASection5DesignatedSocialWorkerInvestigationQualifies f) :
    DVASection1Child f.childAgeInYears :=
  h.2.2.2.2.1

theorem dva_s5_1a_b_designated_social_worker_DVA_registration_is_same_person
    (f : DVASection5DesignatedSocialWorkerInvestigationFacts)
    (h : DVASection5DesignatedSocialWorkerInvestigationQualifies f) :
    f.dvaSocialWorkerEvidence.personIdentity = f.designatedSocialWorkerIdentity :=
  h.2.2.2.2.2.2.2.2.1

theorem dva_s5_1a_b_requires_qualified_DVA_court
    (f : DVASection5DesignatedSocialWorkerInvestigationFacts)
    (h : DVASection5DesignatedSocialWorkerInvestigationQualifies f) :
    DVASection1CourtQualifies f.applicationCourtFacts ∧
      f.applicationCourtIdentity = f.applicationCourtFacts.courtIdentity := by
  rcases h with ⟨hApplication,hCircumstances,hSameCourt,hSameChild,
    hChild,hAffected,hNeed,hDvaSocialWorker,hSameDvaWorker,hSameS47Worker,
    hS47Qualification,hCaused,hDvaCourt,hCourtIdentity⟩
  exact ⟨hDvaCourt,hCourtIdentity⟩

theorem dva_s5_1a_b_binds_same_child_and_court
    (f : DVASection5DesignatedSocialWorkerInvestigationFacts)
    (h : DVASection5DesignatedSocialWorkerInvestigationQualifies f) :
    f.applicationCourtIdentity = f.investigationCourtIdentity ∧
    f.childIdentity = f.childIdentityInProceedings :=
  ⟨h.2.2.1,h.2.2.2.1⟩

theorem dva_s5_1a_b_requires_court_opinion_of_need_for_care_and_protection
    (f : DVASection5DesignatedSocialWorkerInvestigationFacts)
    (h : DVASection5DesignatedSocialWorkerInvestigationQualifies f) :
    f.courtAppearsChildInNeedOfCareAndProtection :=
  h.2.2.2.2.2.2.1

private def section5FamilyAdvocateFixture :
    DVASection5FamilyAdvocateInvestigationFacts :=
  { applicationMadeUnderDVASection4_1b := True
    circumstancesPermit := True
    applicationCourtIdentity := 1
    applicationCourtFacts := {
      courtIdentity := 1
      magistratesCourtForDistrictContemplatedUnderReferencedAct := True }
    investigationCourtIdentity := 1
    childIdentity := 20
    childIdentityInProceedings := 20
    childAgeInYears := 12
    childAffectedByProceedings := True
    familyAdvocateIdentity := 30
    familyAdvocateQualification := {
      personIdentity := 30
      qualifiesUnderReferencedAct := True }
    familyAdvocateArea := {
      familyAdvocateIdentity := 30
      courtIdentity := 1
      courtWithinAdvocateArea := True }
    courtCausedInvestigation := True }

private def section5DesignatedSocialWorkerFixture :
    DVASection5DesignatedSocialWorkerInvestigationFacts :=
  { applicationMadeUnderDVASection4_1b := True
    circumstancesPermit := True
    applicationCourtIdentity := 2
    applicationCourtFacts := {
      courtIdentity := 2
      magistratesCourtForDistrictContemplatedUnderReferencedAct := True }
    investigationCourtIdentity := 2
    childIdentity := 21
    childIdentityInProceedings := 21
    childAgeInYears := 10
    childInvolvedOrAffectedByProceedings := True
    courtAppearsChildInNeedOfCareAndProtection := True
    designatedSocialWorkerIdentity := 31
    dvaSocialWorkerEvidence := {
      personIdentity := 31
      qualifiesUnderReferencedDefinition := True }
    designatedSocialWorkerQualification := {
      personIdentity := 31
      qualifiesUnderReferencedActSection47 := True }
    courtCausedInvestigation := True }

example : DVASection5FamilyAdvocateInvestigationQualifies
    section5FamilyAdvocateFixture := by
  simp [DVASection5FamilyAdvocateInvestigationQualifies,
    section5FamilyAdvocateFixture,DVASection1Child,DVASection1CourtQualifies]

example : ¬ DVASection5FamilyAdvocateInvestigationQualifies
    { section5FamilyAdvocateFixture with
      childIdentityInProceedings := 22 } := by
  simp [DVASection5FamilyAdvocateInvestigationQualifies,
    section5FamilyAdvocateFixture,DVASection1Child,DVASection1CourtQualifies]

example : ¬ DVASection5FamilyAdvocateInvestigationQualifies
    { section5FamilyAdvocateFixture with
      familyAdvocateQualification := {
        personIdentity := 32
        qualifiesUnderReferencedAct := True } } := by
  simp [DVASection5FamilyAdvocateInvestigationQualifies,
    section5FamilyAdvocateFixture,DVASection1Child,DVASection1CourtQualifies]

example : ¬ DVASection5FamilyAdvocateInvestigationQualifies
    { section5FamilyAdvocateFixture with
      familyAdvocateQualification := {
        personIdentity := 30
        qualifiesUnderReferencedAct := False } } := by
  simp [DVASection5FamilyAdvocateInvestigationQualifies,
    section5FamilyAdvocateFixture,DVASection1Child,DVASection1CourtQualifies]

example : ¬ DVASection5FamilyAdvocateInvestigationQualifies
    { section5FamilyAdvocateFixture with
      familyAdvocateArea := {
        familyAdvocateIdentity := 30
        courtIdentity := 1
        courtWithinAdvocateArea := False } } := by
  simp [DVASection5FamilyAdvocateInvestigationQualifies,
    section5FamilyAdvocateFixture,DVASection1Child,DVASection1CourtQualifies]

example : ¬ DVASection5FamilyAdvocateInvestigationQualifies
    { section5FamilyAdvocateFixture with
      familyAdvocateArea := {
        familyAdvocateIdentity := 30
        courtIdentity := 3
        courtWithinAdvocateArea := True } } := by
  simp [DVASection5FamilyAdvocateInvestigationQualifies,
    section5FamilyAdvocateFixture,DVASection1Child,DVASection1CourtQualifies]

example : ¬ DVASection5FamilyAdvocateInvestigationQualifies
    { section5FamilyAdvocateFixture with
      familyAdvocateArea := {
        familyAdvocateIdentity := 32
        courtIdentity := 1
        courtWithinAdvocateArea := True } } := by
  simp [DVASection5FamilyAdvocateInvestigationQualifies,
    section5FamilyAdvocateFixture,DVASection1Child,DVASection1CourtQualifies]

example : ¬ DVASection5FamilyAdvocateInvestigationQualifies
    { section5FamilyAdvocateFixture with
      applicationCourtIdentity := 3 } := by
  simp [DVASection5FamilyAdvocateInvestigationQualifies,
    section5FamilyAdvocateFixture,DVASection1Child,DVASection1CourtQualifies]

example : ¬ DVASection5FamilyAdvocateInvestigationQualifies
    { section5FamilyAdvocateFixture with
      childAgeInYears := 18 } := by
  simp [DVASection5FamilyAdvocateInvestigationQualifies,
    section5FamilyAdvocateFixture,DVASection1Child,DVASection1CourtQualifies]

example : DVASection5DesignatedSocialWorkerInvestigationQualifies
    section5DesignatedSocialWorkerFixture := by
  simp [DVASection5DesignatedSocialWorkerInvestigationQualifies,
    section5DesignatedSocialWorkerFixture,DVASection1Child,DVASection1CourtQualifies,DVASection1SocialWorkerQualifies]

example : ¬ DVASection5DesignatedSocialWorkerInvestigationQualifies
    { section5DesignatedSocialWorkerFixture with
      courtAppearsChildInNeedOfCareAndProtection := False } := by
  simp [DVASection5DesignatedSocialWorkerInvestigationQualifies,
    section5DesignatedSocialWorkerFixture,DVASection1Child,DVASection1CourtQualifies]

example : ¬ DVASection5DesignatedSocialWorkerInvestigationQualifies
    { section5DesignatedSocialWorkerFixture with
      designatedSocialWorkerQualification := {
        personIdentity := 31
        qualifiesUnderReferencedActSection47 := False } } := by
  simp [DVASection5DesignatedSocialWorkerInvestigationQualifies,
    section5DesignatedSocialWorkerFixture,DVASection1Child,DVASection1CourtQualifies]

example : ¬ DVASection5DesignatedSocialWorkerInvestigationQualifies
    { section5DesignatedSocialWorkerFixture with
      designatedSocialWorkerQualification := {
        personIdentity := 32
        qualifiesUnderReferencedActSection47 := True } } := by
  simp [DVASection5DesignatedSocialWorkerInvestigationQualifies,
    section5DesignatedSocialWorkerFixture,DVASection1Child,DVASection1CourtQualifies,
    DVASection1SocialWorkerQualifies]

example : ¬ DVASection5DesignatedSocialWorkerInvestigationQualifies
    { section5DesignatedSocialWorkerFixture with
      dvaSocialWorkerEvidence := {
        personIdentity := 32
        qualifiesUnderReferencedDefinition := True } } := by
  simp [DVASection5DesignatedSocialWorkerInvestigationQualifies,
    section5DesignatedSocialWorkerFixture,DVASection1Child,DVASection1CourtQualifies,
    DVASection1SocialWorkerQualifies]

example : ¬ DVASection5DesignatedSocialWorkerInvestigationQualifies
    { section5DesignatedSocialWorkerFixture with
      childIdentityInProceedings := 99 } := by
  simp [DVASection5DesignatedSocialWorkerInvestigationQualifies,
    section5DesignatedSocialWorkerFixture,DVASection1Child,DVASection1CourtQualifies]


example : ¬ DVASection5FamilyAdvocateInvestigationQualifies
    { section5FamilyAdvocateFixture with
      applicationCourtFacts := {
        courtIdentity := 1
        magistratesCourtForDistrictContemplatedUnderReferencedAct := False } } := by
  simp [DVASection5FamilyAdvocateInvestigationQualifies,
    section5FamilyAdvocateFixture,DVASection1Child,DVASection1CourtQualifies]

example : ¬ DVASection5DesignatedSocialWorkerInvestigationQualifies
    { section5DesignatedSocialWorkerFixture with
      applicationCourtFacts := {
        courtIdentity := 2
        magistratesCourtForDistrictContemplatedUnderReferencedAct := False } } := by
  simp [DVASection5DesignatedSocialWorkerInvestigationQualifies,
    section5DesignatedSocialWorkerFixture,DVASection1Child,DVASection1CourtQualifies]

end DomesticViolenceAct
