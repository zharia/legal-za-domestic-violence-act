import DomesticViolence.ProtectionOrders

namespace DomesticViolenceAct

/-- Section 10(1): either party may seek variation or setting aside of a
final protection order by prescribed application and written notice to the
other party and court. -/
inductive Section10Applicant
  | complainant
  | respondent
  deriving DecidableEq, Repr

structure Section10ApplicationFacts where
  applicant : Section10Applicant
  prescribedManner : Prop
  writtenNoticeToOtherParty : Prop
  writtenNoticeToCourt : Prop

def Section10ApplicationCompliant (f : Section10ApplicationFacts) : Prop :=
  f.prescribedManner ∧ f.writtenNoticeToOtherParty ∧ f.writtenNoticeToCourt


/-- The notice application under s 10(1)(a) must target a protection order
issued under s 6 (a final order), and its applicant/other-party/court
identities must be those of that same order. -/
def Section10OtherPartyForApplicant
    (applicant : Section10Applicant) (order : ProtectionOrder) : Person :=
  match applicant with
  | .complainant => order.respondent
  | .respondent => order.complainant

def Section10ApplicantForOrder
    (applicant : Section10Applicant) (order : ProtectionOrder) : Person :=
  match applicant with
  | .complainant => order.complainant
  | .respondent => order.respondent

structure Section10ApplicationOrderIdentityLink where
  application : Section10ApplicationFacts
  order : ProtectionOrder
  applicantIdentity : Person
  otherPartyNoticeRecipient : Option Person
  courtNoticeRecipient : Option Court

def Section10ApplicationOrderIdentityLinkedCompliant
    (link : Section10ApplicationOrderIdentityLink) : Prop :=
  Section10ApplicationCompliant link.application ∧
    link.order.issued ∧ link.order.kind = .final ∧
    link.applicantIdentity =
      Section10ApplicantForOrder link.application.applicant link.order ∧
    link.otherPartyNoticeRecipient =
      some (Section10OtherPartyForApplicant link.application.applicant link.order) ∧
    link.courtNoticeRecipient = some link.order.court

/-- Section 1 "court" qualification for a section 10 variation/set-aside
application. The court named on the final order, the court receiving written
notice and the qualification record must refer to the same DVA court. -/
structure Section10CourtDefinitionLink where
  applicationOrderLink : Section10ApplicationOrderIdentityLink
  qualificationCourtIdentity : Court
  courtQualification : CourtQualification

def Section10CourtDefinitionLinkedCompliant
    (link : Section10CourtDefinitionLink) : Prop :=
  Section10ApplicationOrderIdentityLinkedCompliant link.applicationOrderLink ∧
    link.applicationOrderLink.order.court = link.qualificationCourtIdentity ∧
    IsDvaCourt link.courtQualification

theorem section10_application_requires_defined_order_court
    (link : Section10CourtDefinitionLink)
    (h : Section10CourtDefinitionLinkedCompliant link) :
    link.applicationOrderLink.order.court = link.qualificationCourtIdentity ∧
      IsDvaCourt link.courtQualification :=
  h.2

theorem section10_application_targets_issued_final_order_and_correct_recipients
    (link : Section10ApplicationOrderIdentityLink)
    (h : Section10ApplicationOrderIdentityLinkedCompliant link) :
    link.order.issued ∧ link.order.kind = .final ∧
      link.applicantIdentity =
        Section10ApplicantForOrder link.application.applicant link.order ∧
      link.otherPartyNoticeRecipient =
        some (Section10OtherPartyForApplicant link.application.applicant link.order) ∧
      link.courtNoticeRecipient = some link.order.court :=
  ⟨h.2.1, h.2.2.1, h.2.2.2.1, h.2.2.2.2.1, h.2.2.2.2.2⟩

theorem section10_application_wrong_other_party_recipient_rejected
    (link : Section10ApplicationOrderIdentityLink)
    (hMismatch : link.otherPartyNoticeRecipient ≠
      some (Section10OtherPartyForApplicant link.application.applicant link.order)) :
    ¬ Section10ApplicationOrderIdentityLinkedCompliant link := by
  intro h
  exact hMismatch h.2.2.2.2.1

theorem section10_application_wrong_court_recipient_rejected
    (link : Section10ApplicationOrderIdentityLink)
    (hMismatch : link.courtNoticeRecipient ≠ some link.order.court) :
    ¬ Section10ApplicationOrderIdentityLinkedCompliant link := by
  intro h
  exact hMismatch h.2.2.2.2.2

/-- Section 10(1)(b): opposition must be served within ten days and state
the grounds and facts relied upon. -/
structure Section10OppositionFacts where
  applicationNoticeServed : Prop
  opposingPartyOpposes : Prop
  daysFromService : Nat
  writtenNoticeToCourt : Prop
  writtenNoticeToOtherParty : Prop
  groundsAndFactsSetOut : Prop

def Section10OppositionCompliant (f : Section10OppositionFacts) : Prop :=
  f.opposingPartyOpposes →
    (f.applicationNoticeServed ∧ 10 ≥ f.daysFromService ∧
      f.writtenNoticeToCourt ∧ f.writtenNoticeToOtherParty ∧
      f.groundsAndFactsSetOut)


structure Section10EffectiveDate where
  year : Nat
  month : Nat
  day : Nat
  deriving DecidableEq, Repr

def Section10DateBefore
    (left right : Section10EffectiveDate) : Prop :=
  left.year < right.year ∨
    (left.year = right.year ∧ left.month < right.month) ∨
    (left.year = right.year ∧ left.month = right.month ∧ left.day < right.day)


/-- The express ten-day opposition procedure in s 10(1)(b) was inserted
by Act 14 of 2021 s 16 and commenced on 14 April 2023. The version selector
uses the date of the s 10 variation/set-aside application, not the date of
the underlying domestic-violence conduct. Pending applications spanning
commencement remain subject to separate transitional-law review. -/
structure Section10VersionedOppositionFacts where
  applicationDate : Section10EffectiveDate
  applicationNoticeServed : Prop
  opposingPartyOpposes : Prop
  daysFromService : Nat
  writtenNoticeToCourt : Prop
  writtenNoticeToOtherParty : Prop
  groundsAndFactsSetOut : Prop

def Section10VersionedOppositionCompliant
    (f : Section10VersionedOppositionFacts) : Prop :=
  ¬ Section10DateBefore f.applicationDate ⟨2023,4,14⟩ →
    (f.opposingPartyOpposes →
      (f.applicationNoticeServed ∧ 10 ≥ f.daysFromService ∧
        f.writtenNoticeToCourt ∧ f.writtenNoticeToOtherParty ∧
        f.groundsAndFactsSetOut))

theorem section10_pre_act14_opposition_rule_not_backdated
    (f : Section10VersionedOppositionFacts)
    (hDate : f.applicationDate = ⟨2023,4,13⟩) :
    Section10VersionedOppositionCompliant f := by
  have hBefore : Section10DateBefore f.applicationDate ⟨2023,4,14⟩ := by
    unfold Section10DateBefore
    rw [hDate]
    decide
  simp [Section10VersionedOppositionCompliant, hBefore]

theorem section10_act14_opposition_requires_both_destinations
    (f : Section10VersionedOppositionFacts)
    (hDate : f.applicationDate = ⟨2023,4,14⟩)
    (hOpposes : f.opposingPartyOpposes)
    (h : Section10VersionedOppositionCompliant f) :
    f.writtenNoticeToCourt ∧ f.writtenNoticeToOtherParty := by
  have hNotBefore : ¬ Section10DateBefore f.applicationDate ⟨2023,4,14⟩ := by
    unfold Section10DateBefore
    rw [hDate]
    decide
  exact ⟨(h hNotBefore hOpposes).2.2.1,
    (h hNotBefore hOpposes).2.2.2.1⟩

theorem section10_act14_opposition_rejects_missing_court_notice
    (f : Section10VersionedOppositionFacts)
    (hDate : f.applicationDate = ⟨2023,4,14⟩)
    (hOpposes : f.opposingPartyOpposes)
    (hNoCourt : ¬ f.writtenNoticeToCourt) :
    ¬ Section10VersionedOppositionCompliant f := by
  intro h
  exact hNoCourt
    (section10_act14_opposition_requires_both_destinations
      f hDate hOpposes h).1

theorem section10_opposition_requires_notice_to_court_and_other_party
    (f : Section10OppositionFacts)
    (hOpposes : f.opposingPartyOpposes)
    (h : Section10OppositionCompliant f) :
    f.writtenNoticeToCourt ∧ f.writtenNoticeToOtherParty :=
  ⟨(h hOpposes).2.2.1, (h hOpposes).2.2.2.1⟩

theorem section10_opposition_missing_court_notice_rejected
    (f : Section10OppositionFacts)
    (hOpposes : f.opposingPartyOpposes)
    (hNoCourt : ¬ f.writtenNoticeToCourt) :
    ¬ Section10OppositionCompliant f := by
  intro h
  exact hNoCourt ((section10_opposition_requires_notice_to_court_and_other_party
    f hOpposes h).1)

theorem section10_opposition_missing_other_party_notice_rejected
    (f : Section10OppositionFacts)
    (hOpposes : f.opposingPartyOpposes)
    (hNoOtherParty : ¬ f.writtenNoticeToOtherParty) :
    ¬ Section10OppositionCompliant f := by
  intro h
  exact hNoOtherParty ((section10_opposition_requires_notice_to_court_and_other_party
    f hOpposes h).2)

/-- Section 10(2): the court may vary/set aside only with material change,
good cause and proper service; a complainant's application must be free
and voluntary. -/
structure Section10MeritsFacts where
  materialChangeSinceOriginalOrder : Prop
  goodCauseAssessment : GoodCauseAssessment
  properServiceOnRespondent : Prop
  applicantIsComplainant : Prop
  complainantApplicationFreeAndVoluntary : Prop
  courtGrantsVariationOrSetAside : Prop

def Section10OrderPermitted (f : Section10MeritsFacts) : Prop :=
  f.courtGrantsVariationOrSetAside →
    (f.materialChangeSinceOriginalOrder ∧ f.goodCauseAssessment.CourtDetermined ∧
      f.properServiceOnRespondent ∧
      (f.applicantIsComplainant →
        f.complainantApplicationFreeAndVoluntary))


/-! ## Section 10(2) — historical and substituted versions

Act 14 of 2021 s 16 substituted only subsections (1) and (2), effective
14 April 2023. The version selector uses the date of the s 10 application,
not the date of the underlying domestic-violence conduct. The original
s 10(2) required good cause and retained the complainant free-and-voluntary
proviso; the substituted subsection added material change and proper
service as cumulative conditions. Pending applications spanning
commencement remain subject to separate transitional-law review. -/

structure Section10VersionedMeritsFacts where
  applicationDate : Section10EffectiveDate
  applicant : Section10Applicant
  goodCauseAssessment : GoodCauseAssessment
  materialChangeSinceOriginalOrder : Prop
  properServiceOnRespondent : Prop
  complainantApplicationFreeAndVoluntary : Prop
  courtGrantsVariationOrSetAside : Prop

def Section10VersionedOrderPermitted
    (f : Section10VersionedMeritsFacts) : Prop :=
  f.courtGrantsVariationOrSetAside →
    (Section10DateBefore f.applicationDate ⟨2023,4,14⟩ →
      (f.goodCauseAssessment.CourtDetermined ∧
        (f.applicant = .complainant →
          f.complainantApplicationFreeAndVoluntary))) ∧
    (¬ Section10DateBefore f.applicationDate ⟨2023,4,14⟩ →
      (f.materialChangeSinceOriginalOrder ∧ f.goodCauseAssessment.CourtDetermined ∧
        f.properServiceOnRespondent ∧
        (f.applicant = .complainant →
          f.complainantApplicationFreeAndVoluntary)))

theorem section10_original_version_does_not_add_material_change_or_proper_service
    (f : Section10VersionedMeritsFacts)
    (hDate : f.applicationDate = ⟨2023,4,13⟩)
    (hGoodCause : f.goodCauseAssessment.CourtDetermined)
    (hComplainantVoluntary :
      f.applicant = .complainant → f.complainantApplicationFreeAndVoluntary)
    (hGrant : f.courtGrantsVariationOrSetAside) :
    Section10VersionedOrderPermitted f := by
  have hBefore : Section10DateBefore f.applicationDate ⟨2023,4,14⟩ := by
    unfold Section10DateBefore
    rw [hDate]
    decide
  unfold Section10VersionedOrderPermitted
  intro _hGrant
  constructor
  · intro _
    exact ⟨hGoodCause, hComplainantVoluntary⟩
  · intro hNotBefore
    exact False.elim (hNotBefore hBefore)

theorem section10_substituted_version_requires_material_change_and_proper_service
    (f : Section10VersionedMeritsFacts)
    (hDate : f.applicationDate = ⟨2023,4,14⟩)
    (hGoodCause : f.goodCauseAssessment.CourtDetermined)
    (hMaterialChange : f.materialChangeSinceOriginalOrder)
    (hProperService : f.properServiceOnRespondent)
    (hComplainantVoluntary :
      f.applicant = .complainant → f.complainantApplicationFreeAndVoluntary)
    (hGrant : f.courtGrantsVariationOrSetAside) :
    Section10VersionedOrderPermitted f := by
  have hNotBefore : ¬ Section10DateBefore f.applicationDate ⟨2023,4,14⟩ := by
    unfold Section10DateBefore
    rw [hDate]
    decide
  unfold Section10VersionedOrderPermitted
  intro _hGrant
  constructor
  · intro hBefore
    exact False.elim (hNotBefore hBefore)
  · intro _
    exact ⟨hMaterialChange, hGoodCause, hProperService,
      hComplainantVoluntary⟩

theorem section10_original_version_rejects_missing_good_cause
    (f : Section10VersionedMeritsFacts)
    (hDate : f.applicationDate = ⟨2023,4,13⟩)
    (hNoGoodCause : ¬ f.goodCauseAssessment.CourtDetermined)
    (hGrant : f.courtGrantsVariationOrSetAside) :
    ¬ Section10VersionedOrderPermitted f := by
  have hBefore : Section10DateBefore f.applicationDate ⟨2023,4,14⟩ := by
    unfold Section10DateBefore
    rw [hDate]
    decide
  intro h
  exact hNoGoodCause ((h hGrant).1 hBefore).1

theorem section10_substituted_version_rejects_missing_proper_service
    (f : Section10VersionedMeritsFacts)
    (hDate : f.applicationDate = ⟨2023,4,14⟩)
    (hNoProperService : ¬ f.properServiceOnRespondent)
    (hGrant : f.courtGrantsVariationOrSetAside) :
    ¬ Section10VersionedOrderPermitted f := by
  have hNotBefore : ¬ Section10DateBefore f.applicationDate ⟨2023,4,14⟩ := by
    unfold Section10DateBefore
    rw [hDate]
    decide
  intro h
  exact hNoProperService ((h hGrant).2 hNotBefore).2.2.1

theorem section10_substituted_version_rejects_missing_material_change
    (f : Section10VersionedMeritsFacts)
    (hDate : f.applicationDate = ⟨2023,4,14⟩)
    (hNoMaterialChange : ¬ f.materialChangeSinceOriginalOrder)
    (hGrant : f.courtGrantsVariationOrSetAside) :
    ¬ Section10VersionedOrderPermitted f := by
  have hNotBefore : ¬ Section10DateBefore f.applicationDate ⟨2023,4,14⟩ := by
    unfold Section10DateBefore
    rw [hDate]
    decide
  intro h
  exact hNoMaterialChange ((h hGrant).2 hNotBefore).1

/-- Section 10(1)-(2): the applicant role recorded on the prescribed
application must be the same role used by the court's merits assessment.
This prevents a respondent application from inheriting the complainant-only
free-and-voluntary condition, or a complainant application from evading it. -/
structure Section10ApplicationMeritsLink where
  application : Section10ApplicationFacts
  merits : Section10MeritsFacts

def Section10ApplicationMeritsLinkedPermitted
    (link : Section10ApplicationMeritsLink) : Prop :=
  Section10ApplicationCompliant link.application ∧
    Section10OrderPermitted link.merits ∧
    (link.merits.applicantIsComplainant ↔
      link.application.applicant = .complainant)

theorem section10_merits_role_matches_prescribed_application
    (link : Section10ApplicationMeritsLink)
    (h : Section10ApplicationMeritsLinkedPermitted link) :
    link.merits.applicantIsComplainant ↔
      link.application.applicant = .complainant :=
  h.2.2

/-- Section 10(3): on variation or setting aside, clerk forwards prescribed
notice to both complainant and respondent. -/
structure Section10OutcomeAdministration where
  orderVariedOrSetAside : Prop
  prescribedNoticeForwardedToComplainant : Prop
  prescribedNoticeForwardedToRespondent : Prop

def Section10OutcomeAdministrationDuty
    (f : Section10OutcomeAdministration) : Prop :=
  f.orderVariedOrSetAside →
    (f.prescribedNoticeForwardedToComplainant ∧
      f.prescribedNoticeForwardedToRespondent)


/-- Section 10(3): the clerk's notices must reach the complainant and
respondent who are parties to the order that was varied or set aside. A
generic assertion that notices were sent is insufficient if either
recipient is a substituted person. -/
structure Section10OutcomeNoticeRecipientLink where
  administration : Section10OutcomeAdministration
  orderComplainantIdentity : Person
  orderRespondentIdentity : Person
  complainantNoticeRecipient : Option Person
  respondentNoticeRecipient : Option Person

def Section10OutcomeNoticeRecipientsLinkedCompliant
    (link : Section10OutcomeNoticeRecipientLink) : Prop :=
  Section10OutcomeAdministrationDuty link.administration ∧
    (link.administration.orderVariedOrSetAside →
      (link.complainantNoticeRecipient = some link.orderComplainantIdentity ∧
        link.respondentNoticeRecipient = some link.orderRespondentIdentity))

theorem section10_outcome_notices_reach_both_order_parties
    (link : Section10OutcomeNoticeRecipientLink)
    (h : Section10OutcomeNoticeRecipientsLinkedCompliant link)
    (hOrder : link.administration.orderVariedOrSetAside) :
    link.complainantNoticeRecipient = some link.orderComplainantIdentity ∧
      link.respondentNoticeRecipient = some link.orderRespondentIdentity :=
  h.2 hOrder

theorem section10_substituted_complainant_notice_recipient_rejected
    (link : Section10OutcomeNoticeRecipientLink)
    (hOrder : link.administration.orderVariedOrSetAside)
    (hMismatch : link.complainantNoticeRecipient ≠ some link.orderComplainantIdentity) :
    ¬ Section10OutcomeNoticeRecipientsLinkedCompliant link := by
  intro h
  exact hMismatch (section10_outcome_notices_reach_both_order_parties
    link h hOrder).1

theorem section10_substituted_respondent_notice_recipient_rejected
    (link : Section10OutcomeNoticeRecipientLink)
    (hOrder : link.administration.orderVariedOrSetAside)
    (hMismatch : link.respondentNoticeRecipient ≠ some link.orderRespondentIdentity) :
    ¬ Section10OutcomeNoticeRecipientsLinkedCompliant link := by
  intro h
  exact hMismatch (section10_outcome_notices_reach_both_order_parties
    link h hOrder).2

/-- Section 11(1): only the listed participants, up to three support
persons per party, and persons permitted by the court may attend, subject
to the court's interests-of-justice exclusion power. -/
inductive Section11SupportPurposeParty
  | complainant
  | respondent
  deriving DecidableEq, Repr

structure Section11AttendanceFacts where
  attendeeIsCourtOfficerPartyApplicantRepresentativeLegalRepresentativeOrWitness : Prop
  attendeeSupportFor : Option Section11SupportPurposeParty
  complainantSupportPersons : Nat
  respondentSupportPersons : Nat
  otherAttendeePermittedByCourt : Prop
  attendeeExcludedByCourtInInterestsOfJustice : Prop

def Section11SupportAttendancePermitted (f : Section11AttendanceFacts) : Prop :=
  match f.attendeeSupportFor with
  | some .complainant => 1 ≤ f.complainantSupportPersons ∧
      f.complainantSupportPersons ≤ 3
  | some .respondent => 1 ≤ f.respondentSupportPersons ∧
      f.respondentSupportPersons ≤ 3
  | none => False

def Section11AttendancePermitted (f : Section11AttendanceFacts) : Prop :=
  ¬ f.attendeeExcludedByCourtInInterestsOfJustice ∧
    (f.attendeeIsCourtOfficerPartyApplicantRepresentativeLegalRepresentativeOrWitness ∨
      Section11SupportAttendancePermitted f ∨
      f.otherAttendeePermittedByCourt)

/-- Section 11(1)(a): court-permitted additional attendance and
interests-of-justice exclusion are linked to the section 1 DVA-court class.
The statutory attendee categories remain separate from discretionary court
decisions. -/
structure Section11AttendanceCourtDefinitionLink where
  facts : Section11AttendanceFacts
  courtQualification : CourtQualification

def Section11AttendanceCourtLinkedPermitted
    (link : Section11AttendanceCourtDefinitionLink) : Prop :=
  Section11AttendancePermitted link.facts ∧
    (link.facts.otherAttendeePermittedByCourt →
      IsDvaCourt link.courtQualification)

def Section11AttendanceCourtLinkedExclusion
    (link : Section11AttendanceCourtDefinitionLink) : Prop :=
  link.facts.attendeeExcludedByCourtInInterestsOfJustice →
    IsDvaCourt link.courtQualification

/-- Section 11(2): publication that may directly or indirectly identify a
party is prohibited. A court may prohibit other information in the
interests of justice, but that direction cannot prohibit a bona fide,
non-identifying law report. -/
structure Section11PublicationFacts where
  publicationMayIdentifyParty : Prop
  publicationOccurs : Prop
  courtDirectionProhibitsOtherInformation : Prop
  interestsOfJustice : Prop
  bonaFideLawReport : Prop
  lawReportIdentifiesPartyOrWitness : Prop

def Section11PublicationProhibited (f : Section11PublicationFacts) : Prop :=
  (f.publicationMayIdentifyParty ∧ f.publicationOccurs) ∨
    (f.courtDirectionProhibitsOtherInformation ∧ f.interestsOfJustice ∧
      f.publicationOccurs ∧
      ¬ (f.bonaFideLawReport ∧ ¬ f.lawReportIdentifiesPartyOrWitness))


/-- Section 11(2)(b): the discretionary court direction restricting
publication of other information is available only in the interests of
justice, and only to a court satisfying the section 1 definition. The
absolute prohibition on identifying parties under s 11(2)(a) is separate. -/
def Section11CourtRestrictionPermitted
    (f : Section11PublicationFacts) : Prop :=
  f.courtDirectionProhibitsOtherInformation → f.interestsOfJustice

structure Section11CourtRestrictionDefinitionLink where
  facts : Section11PublicationFacts
  courtQualification : CourtQualification

def Section11CourtRestrictionDefinitionLinkedPermitted
    (link : Section11CourtRestrictionDefinitionLink) : Prop :=
  Section11CourtRestrictionPermitted link.facts ∧
    (link.facts.courtDirectionProhibitsOtherInformation →
      IsDvaCourt link.courtQualification)

theorem section11_discretionary_publication_direction_requires_defined_court
    (link : Section11CourtRestrictionDefinitionLink)
    (h : Section11CourtRestrictionDefinitionLinkedPermitted link)
    (hDirection : link.facts.courtDirectionProhibitsOtherInformation) :
    IsDvaCourt link.courtQualification :=
  h.2 hDirection


/-! ## Section 11(2) — version-sensitive scope of discretionary publication directions

Act 14 of 2021 s 17 substituted s 11(2). The original paragraph (b)
allowed a direction against “further information”; the replacement removes
“further”, permitting a qualifying direction against any information
relating to the proceedings. The absolute identity-publication prohibition
in paragraph (a) and the bona fide non-identifying law-report exception
remain separate. -/

structure Section11EffectiveDate where
  year : Nat
  month : Nat
  day : Nat
  deriving DecidableEq, Repr

def Section11DateBefore
    (left right : Section11EffectiveDate) : Prop :=
  left.year < right.year ∨
    (left.year = right.year ∧ left.month < right.month) ∨
    (left.year = right.year ∧ left.month = right.month ∧ left.day < right.day)

structure Section11VersionedPublicationFacts where
  publicationDate : Section11EffectiveDate
  publicationMayIdentifyParty : Prop
  publicationOccurs : Prop
  courtDirectionProhibitsInformation : Prop
  informationIsFurtherToIdentityProhibition : Prop
  interestsOfJustice : Prop
  bonaFideLawReport : Prop
  lawReportIdentifiesPartyOrWitness : Prop

def Section11VersionedPublicationProhibited
    (f : Section11VersionedPublicationFacts) : Prop :=
  (f.publicationMayIdentifyParty ∧ f.publicationOccurs) ∨
    (f.courtDirectionProhibitsInformation ∧ f.interestsOfJustice ∧
      f.publicationOccurs ∧
      ¬ (f.bonaFideLawReport ∧ ¬ f.lawReportIdentifiesPartyOrWitness) ∧
      (¬ Section11DateBefore f.publicationDate ⟨2023,4,14⟩ ∨
        f.informationIsFurtherToIdentityProhibition))

def Section11VersionedCourtRestrictionPermitted
    (f : Section11VersionedPublicationFacts) : Prop :=
  f.courtDirectionProhibitsInformation → f.interestsOfJustice

structure Section11VersionedCourtRestrictionLink where
  facts : Section11VersionedPublicationFacts
  courtQualification : CourtQualification

def Section11VersionedCourtRestrictionLinkedPermitted
    (link : Section11VersionedCourtRestrictionLink) : Prop :=
  Section11VersionedCourtRestrictionPermitted link.facts ∧
    (link.facts.courtDirectionProhibitsInformation →
      IsDvaCourt link.courtQualification)

theorem section11_original_direction_requires_further_information
    (f : Section11VersionedPublicationFacts)
    (hDirection : f.courtDirectionProhibitsInformation)
    (hFurther : f.informationIsFurtherToIdentityProhibition)
    (hInterests : f.interestsOfJustice)
    (hPublication : f.publicationOccurs)
    (hNotExempt : ¬ (f.bonaFideLawReport ∧
      ¬ f.lawReportIdentifiesPartyOrWitness)) :
    Section11VersionedPublicationProhibited f := by
  exact Or.inr ⟨hDirection, hInterests, hPublication, hNotExempt,
    Or.inr hFurther⟩

theorem section11_original_direction_does_not_reach_nonfurther_information
    (f : Section11VersionedPublicationFacts)
    (hDate : f.publicationDate = ⟨2023,4,13⟩)
    (hNoIdentity : ¬ (f.publicationMayIdentifyParty ∧ f.publicationOccurs))
    (hNotFurther : ¬ f.informationIsFurtherToIdentityProhibition) :
    ¬ Section11VersionedPublicationProhibited f := by
  have hBefore : Section11DateBefore f.publicationDate ⟨2023,4,14⟩ := by
    unfold Section11DateBefore
    rw [hDate]
    decide
  intro h
  rcases h with hIdentity | hRule
  · exact hNoIdentity hIdentity
  · rcases hRule.2.2.2.2 with hNotBefore | hFurther
    · exact False.elim (hNotBefore hBefore)
    · exact hNotFurther hFurther

theorem section11_amended_direction_covers_nonfurther_information
    (f : Section11VersionedPublicationFacts)
    (hDate : f.publicationDate = ⟨2023,4,14⟩)
    (hDirection : f.courtDirectionProhibitsInformation)
    (hInterests : f.interestsOfJustice)
    (hPublication : f.publicationOccurs)
    (hNotFurther : ¬ f.informationIsFurtherToIdentityProhibition)
    (hNotExempt : ¬ (f.bonaFideLawReport ∧
      ¬ f.lawReportIdentifiesPartyOrWitness)) :
    Section11VersionedPublicationProhibited f ∧
      ¬ f.informationIsFurtherToIdentityProhibition := by
  have hNotBefore : ¬ Section11DateBefore f.publicationDate ⟨2023,4,14⟩ := by
    unfold Section11DateBefore
    rw [hDate]
    decide
  exact ⟨Or.inr ⟨hDirection, hInterests, hPublication, hNotExempt,
    Or.inl hNotBefore⟩, hNotFurther⟩

theorem section11_bona_fide_nonidentifying_law_report_exception_preserved
    (f : Section11VersionedPublicationFacts)
    (hNoIdentity : ¬ (f.publicationMayIdentifyParty ∧ f.publicationOccurs))
    (hBonaFide : f.bonaFideLawReport)
    (hNoIdentities : ¬ f.lawReportIdentifiesPartyOrWitness) :
    ¬ Section11VersionedPublicationProhibited f := by
  intro h
  rcases h with hIdentity | hDirection
  · exact hNoIdentity hIdentity
  · exact hDirection.2.2.2.1 ⟨hBonaFide, hNoIdentities⟩

theorem section11_versioned_direction_requires_interests_of_justice
    (f : Section11VersionedPublicationFacts)
    (h : Section11VersionedCourtRestrictionPermitted f)
    (hDirection : f.courtDirectionProhibitsInformation) :
    f.interestsOfJustice :=
  h hDirection

theorem section11_versioned_direction_requires_defined_dva_court
    (link : Section11VersionedCourtRestrictionLink)
    (h : Section11VersionedCourtRestrictionLinkedPermitted link)
    (hDirection : link.facts.courtDirectionProhibitsInformation) :
    IsDvaCourt link.courtQualification :=
  h.2 hDirection

/-- Section 13(1)(a): service is immediate, at a listed place, in prescribed
manner, by an authorised service actor. -/
inductive Section13ServiceActor
  | clerkOfCourt
  | sheriff
  | peaceOfficer
  deriving DecidableEq, Repr

inductive Section13ServicePlace
  | residence
  | placeOfBusiness
  | placeOfEmployment
  | placeOfStudy
  deriving DecidableEq, Repr

structure Section13ServiceFacts where
  actor : Section13ServiceActor
  place : Section13ServicePlace
  documentServedOnPersonAffected : Prop
  serviceImmediate : Prop
  prescribedManner : Prop
  /-- Required only for the residence service route; this is the place
  occupied by the person affected, not an arbitrary location label. -/
  residenceEvidence : Option Residence := none

/-- Section 13(1)(a): service must be effected immediately, on the person
affected, at one of the four statutorily listed places, by one of the three
listed service actors, and in the prescribed manner. The actor and place
types make the closed statutory lists explicit rather than accepting an
unrestricted person or location. -/
def Section13ServiceCompliant (f : Section13ServiceFacts) : Prop :=
  f.documentServedOnPersonAffected ∧ f.serviceImmediate ∧ f.prescribedManner ∧
    (f.place = .residence →
      ∃ residence, f.residenceEvidence = some residence ∧
        IsDvaResidence residence)

theorem section13_residence_service_requires_defined_residence
    (f : Section13ServiceFacts)
    (h : Section13ServiceCompliant f)
    (hResidence : f.place = .residence) :
    ∃ residence, f.residenceEvidence = some residence ∧
      IsDvaResidence residence :=
  h.2.2.2 hResidence


/-- Section 13(1)(a): service must reach the very person affected by the
document. This identity link keeps the intended recipient distinct from the
actor, place and document-prescribed-manner conditions. -/
structure Section13ServiceRecipientIdentityLink where
  service : Section13ServiceFacts
  personAffectedIdentity : Person
  servedPersonIdentity : Option Person

def Section13ServiceRecipientIdentityLinkedCompliant
    (link : Section13ServiceRecipientIdentityLink) : Prop :=
  Section13ServiceCompliant link.service ∧
    link.servedPersonIdentity = some link.personAffectedIdentity

theorem section13_service_requires_same_affected_recipient
    (link : Section13ServiceRecipientIdentityLink)
    (h : Section13ServiceRecipientIdentityLinkedCompliant link) :
    link.servedPersonIdentity = some link.personAffectedIdentity :=
  h.2

/-- Section 13(1)(b): when parties share a residence, specified respondent
and complainant document sets must be served personally by hand. -/
structure Section13SharedResidenceService where
  partiesShareResidence : Prop
  documentSetForRespondentUnderSections5_3a_5_4_6_5a : Prop
  documentSetForComplainantUnderSections5_7c_6_5b : Prop
  respondentServedPersonallyByHand : Prop
  complainantServedPersonallyByHand : Prop

def Section13SharedResidenceServiceCompliant
    (f : Section13SharedResidenceService) : Prop :=
  (f.partiesShareResidence ∧
    f.documentSetForRespondentUnderSections5_3a_5_4_6_5a →
      f.respondentServedPersonallyByHand) ∧
  (f.partiesShareResidence ∧
    f.documentSetForComplainantUnderSections5_7c_6_5b →
      f.complainantServedPersonallyByHand)


/-- Section 13(1)(b): the special personal-hand-service branches are linked
to the section 1 residence definition and to the same complainant/respondent
pair. The shared-residence premise is not accepted as an uncorrelated flag. -/
structure Section13SharedResidenceDefinitionLink where
  service : Section13SharedResidenceService
  complainantIdentity : Person
  respondentIdentity : Person
  residenceEvidence : Option Residence
  relationEvidence : Option ResidenceRelation

def Section13SharedResidenceDefinitionLinkedCompliant
    (link : Section13SharedResidenceDefinitionLink) : Prop :=
  Section13SharedResidenceServiceCompliant link.service ∧
    (link.service.partiesShareResidence →
      ∃ residence, link.residenceEvidence = some residence ∧
        IsDvaResidence residence ∧
        ∃ relation, link.relationEvidence = some relation ∧
          relation.residenceId = residence.id ∧
          relation.complainant = link.complainantIdentity ∧
          relation.respondent = link.respondentIdentity ∧
          relation.shared)


/-- Section 13(1)(c): if prescribed service cannot be effected, the court
may authorise an alternative form or manner by order. -/
structure Section13AlternativeServiceFacts where
  courtSatisfiedPrescribedServiceCannotBeEffected : Prop
  courtOrdersAlternativeService : Prop
  alternativeFormOrMannerSpecified : Prop

/-- Section 13(1)(c): alternative service is a judicial permission, not an
administrative substitution. The court must be satisfied that prescribed
service cannot be effected and must specify the alternative form or manner
in its order. -/
def Section13AlternativeServicePermitted
    (f : Section13AlternativeServiceFacts) : Prop :=
  f.courtOrdersAlternativeService →
    (f.courtSatisfiedPrescribedServiceCannotBeEffected ∧
      f.alternativeFormOrMannerSpecified)


/-- Section 13(1)(c): the court's satisfaction that prescribed service
cannot be effected is an open-textured judicial finding. Evidence provenance
is recorded without inventing a closed statutory checklist. -/
structure Section13AlternativeServiceAssessment where
  basis : OpenTexturedEvidenceBasis
  decisionMaker : OpenTexturedDecisionMaker
  prescribedServiceCannotBeEffectedDetermined : Prop

def Section13AlternativeServiceAssessment.CourtDetermined
    (a : Section13AlternativeServiceAssessment) : Prop :=
  a.decisionMaker = .court ∧
    a.prescribedServiceCannotBeEffectedDetermined ∧
    a.basis.Supported

/-- The alternative-service order is linked to the court's own supported
finding. The finding is required only when the court actually orders the
alternative service route. -/
structure Section13AlternativeServiceJudicialLink where
  facts : Section13AlternativeServiceFacts
  assessment : Section13AlternativeServiceAssessment
  courtQualification : CourtQualification

def Section13AlternativeServiceJudiciallyLinkedPermitted
    (link : Section13AlternativeServiceJudicialLink) : Prop :=
  Section13AlternativeServicePermitted link.facts ∧
    (link.facts.courtOrdersAlternativeService →
      (Section13AlternativeServiceAssessment.CourtDetermined link.assessment ∧
        IsDvaCourt link.courtQualification))

theorem section13_alternative_service_requires_supported_court_finding
    (link : Section13AlternativeServiceJudicialLink)
    (h : Section13AlternativeServiceJudiciallyLinkedPermitted link)
    (hOrdered : link.facts.courtOrdersAlternativeService) :
    Section13AlternativeServiceAssessment.CourtDetermined link.assessment :=
  (h.2 hOrdered).1

/-- Section 14: any party may be represented by a legal representative. -/
structure Section14RepresentationFacts where
  partyToProceedings : Prop

/-- Section 14 creates an entitlement, not an obligation to retain counsel. -/
def Section14RepresentationEntitlement
    (f : Section14RepresentationFacts) : Prop :=
  f.partyToProceedings

/-- Section 15(1): the court's satisfaction that conduct is frivolous,
vexatious or unreasonable is a judicial determination, not a bare factual
Boolean. Evidence provenance is recorded separately from that conclusion. -/
structure Section15ConductAssessment where
  basis : OpenTexturedEvidenceBasis
  decisionMaker : OpenTexturedDecisionMaker
  frivolousConductDetermined : Prop
  vexatiousConductDetermined : Prop
  unreasonableConductDetermined : Prop

def Section15ConductAssessment.Determined
    (a : Section15ConductAssessment) : Prop :=
  a.decisionMaker = .court ∧
    (a.frivolousConductDetermined ∨
     a.vexatiousConductDetermined ∨
     a.unreasonableConductDetermined)

def Section15ConductAssessment.Valid
    (a : Section15ConductAssessment) : Prop :=
  a.Determined ∧ a.basis.Supported

structure Section15DiscretionaryCostsFacts where
  costsOrderedAgainstParty : Prop
  conductAssessment : Section15ConductAssessment

def Section15DiscretionaryCostsPermitted
    (f : Section15DiscretionaryCostsFacts) : Prop :=
  f.costsOrderedAgainstParty → f.conductAssessment.Determined

/-- Section 15(2): issuing a final protection order triggers a mandatory
costs order against the respondent. The four statutory heads define its
scope; an individual head is included when costs under that head were
incurred. This avoids treating every listed kind of cost as necessarily
incurred in every case.

The s 5B(6) and s 5B(7) field names below preserve the literal
cross-references enacted in DVA s 15(2). The source audit records an apparent
internal numbering mismatch with the subject matter of s 5B(6) and (7);
the model deliberately does not silently transpose or reinterpret them. -/
structure Section15MandatoryFinalOrderCosts where
  finalProtectionOrderIssued : Prop
  costsOrderAgainstRespondent : Prop
  processAndDocumentServiceCostsIncurred : Prop
  processAndDocumentServiceCostsIncluded : Prop
  section5B_1_bInformationCostsIncurred : Prop
  section5B_1_bInformationCostsIncluded : Prop
  section5B_6ReferencedCostsIncurred : Prop
  section5B_6ReferencedCostsIncluded : Prop
  section5B_7ReferencedCostsIncurred : Prop
  section5B_7ReferencedCostsIncluded : Prop


/-! ## Section 15(2)(c)-(d) — explicit enacted cross-reference map

The enacted cost-head descriptions and their literal section 5B references
are represented independently from the actual subject matter of s 5B(6)
and (7). This records the mismatch without transposing either reference or
deciding what a court should do with it. -/

inductive Section15MandatoryCostHead
  | serviceOfProcess
  | obtainingInformationUnder5B1B
  | providingInformationReferencedTo5B6
  | removalReferencedTo5B7
  deriving DecidableEq, Repr

inductive Section5BSubsectionReference
  | subsection1b
  | subsection6
  | subsection7
  deriving DecidableEq, Repr

def Section15CostHeadLiteralCrossReference
    (head : Section15MandatoryCostHead) :
    Option Section5BSubsectionReference :=
  match head with
  | .serviceOfProcess => none
  | .obtainingInformationUnder5B1B => some .subsection1b
  | .providingInformationReferencedTo5B6 => some .subsection6
  | .removalReferencedTo5B7 => some .subsection7

inductive Section5BSubsectionOperation
  | informationProvision
  | removalOrDisabling
  | respondentNotification
  deriving DecidableEq, Repr

def Section15CostHeadDescribedOperation
    (head : Section15MandatoryCostHead) :
    Option Section5BSubsectionOperation :=
  match head with
  | .serviceOfProcess => none
  | .obtainingInformationUnder5B1B => some .informationProvision
  | .providingInformationReferencedTo5B6 => some .informationProvision
  | .removalReferencedTo5B7 => some .removalOrDisabling

def Section5BSubsectionEnactedOperation
    (reference : Section5BSubsectionReference) :
    Section5BSubsectionOperation :=
  match reference with
  | .subsection1b => .informationProvision
  | .subsection6 => .removalOrDisabling
  | .subsection7 => .respondentNotification

def Section15CostHeadReferenceMatchesDescribedOperation
    (head : Section15MandatoryCostHead) : Prop :=
  match Section15CostHeadLiteralCrossReference head,
      Section15CostHeadDescribedOperation head with
  | some reference, some describedOperation =>
      Section5BSubsectionEnactedOperation reference = describedOperation
  | none, none => True
  | _, _ => False

theorem section15_2c_literal_reference_is_5b6_but_description_is_information :
    Section15CostHeadLiteralCrossReference
      .providingInformationReferencedTo5B6 = some .subsection6 ∧
    Section15CostHeadDescribedOperation
      .providingInformationReferencedTo5B6 = some .informationProvision ∧
    Section5BSubsectionEnactedOperation .subsection6 =
      .removalOrDisabling := by
  decide

theorem section15_2d_literal_reference_is_5b7_but_description_is_removal :
    Section15CostHeadLiteralCrossReference
      .removalReferencedTo5B7 = some .subsection7 ∧
    Section15CostHeadDescribedOperation
      .removalReferencedTo5B7 = some .removalOrDisabling ∧
    Section5BSubsectionEnactedOperation .subsection7 =
      .respondentNotification := by
  decide

theorem section15_2c_reference_description_mismatch :
    ¬ Section15CostHeadReferenceMatchesDescribedOperation
      .providingInformationReferencedTo5B6 := by
  simp [Section15CostHeadReferenceMatchesDescribedOperation,
    Section15CostHeadLiteralCrossReference,
    Section15CostHeadDescribedOperation,
    Section5BSubsectionEnactedOperation]

theorem section15_2d_reference_description_mismatch :
    ¬ Section15CostHeadReferenceMatchesDescribedOperation
      .removalReferencedTo5B7 := by
  simp [Section15CostHeadReferenceMatchesDescribedOperation,
    Section15CostHeadLiteralCrossReference,
    Section15CostHeadDescribedOperation,
    Section5BSubsectionEnactedOperation]

theorem section15_2b_reference_matches_information_subject :
    Section15CostHeadReferenceMatchesDescribedOperation
      .obtainingInformationUnder5B1B := by
  simp [Section15CostHeadReferenceMatchesDescribedOperation,
    Section15CostHeadLiteralCrossReference,
    Section15CostHeadDescribedOperation,
    Section5BSubsectionEnactedOperation]

def Section15MandatoryCostsDuty
    (f : Section15MandatoryFinalOrderCosts) : Prop :=
  f.finalProtectionOrderIssued →
    (f.costsOrderAgainstRespondent ∧
      (f.processAndDocumentServiceCostsIncurred →
        f.processAndDocumentServiceCostsIncluded) ∧
      (f.section5B_1_bInformationCostsIncurred →
        f.section5B_1_bInformationCostsIncluded) ∧
      (f.section5B_6ReferencedCostsIncurred →
        f.section5B_6ReferencedCostsIncluded) ∧
      (f.section5B_7ReferencedCostsIncurred →
        f.section5B_7ReferencedCostsIncluded))


/-- Section 1 "court" qualification for the discretionary s 15(1)
conduct-based costs power. Qualification is activated only when the court
actually orders costs under this subsection. -/
structure Section15DiscretionaryCostsCourtLink where
  facts : Section15DiscretionaryCostsFacts
  courtQualification : CourtQualification

def Section15DiscretionaryCostsCourtLinkedPermitted
    (link : Section15DiscretionaryCostsCourtLink) : Prop :=
  Section15DiscretionaryCostsPermitted link.facts ∧
    (link.facts.costsOrderedAgainstParty →
      IsDvaCourt link.courtQualification)

/-- Section 1 "court" qualification for the mandatory s 15(2) costs order.
The final-order court, costs-order court and qualification record must refer
to the same DVA court when the final-order trigger occurs. -/
structure Section15MandatoryCostsCourtLink where
  facts : Section15MandatoryFinalOrderCosts
  finalOrderCourtIdentity : Nat
  costsOrderCourtIdentity : Nat
  qualificationCourtIdentity : Nat
  courtQualification : CourtQualification

def Section15MandatoryCostsCourtLinkedCompliant
    (link : Section15MandatoryCostsCourtLink) : Prop :=
  Section15MandatoryCostsDuty link.facts ∧
    (link.facts.finalProtectionOrderIssued →
      (link.finalOrderCourtIdentity = link.costsOrderCourtIdentity ∧
        link.costsOrderCourtIdentity = link.qualificationCourtIdentity ∧
        IsDvaCourt link.courtQualification))

/-- Section 15(2): the mandatory costs order is against the respondent
named in the final protection order, not an uncorrelated respondent label. -/
structure Section15MandatoryCostsRespondentLink where
  facts : Section15MandatoryFinalOrderCosts
  finalOrderRespondentIdentity : Person
  costsOrderRespondentIdentity : Option Person

def Section15MandatoryCostsRespondentLinkedCompliant
    (link : Section15MandatoryCostsRespondentLink) : Prop :=
  Section15MandatoryCostsDuty link.facts ∧
    (link.facts.finalProtectionOrderIssued →
      link.costsOrderRespondentIdentity = some link.finalOrderRespondentIdentity)

theorem section15_mandatory_costs_order_targets_final_order_respondent
    (link : Section15MandatoryCostsRespondentLink)
    (h : Section15MandatoryCostsRespondentLinkedCompliant link)
    (hFinal : link.facts.finalProtectionOrderIssued) :
    link.costsOrderRespondentIdentity = some link.finalOrderRespondentIdentity :=
  h.2 hFinal

/-- Section 16: the appeal/review provisions contemplated in both the
Magistrates' Courts Act and Superior Courts Act apply to proceedings under
the DVA. This records statutory applicability, not that an appeal has
already been instituted or that both procedural routes are used
simultaneously in one case. The external enactments remain bounded
dependencies. -/
structure Section16AppealReviewFacts where
  proceedingUnderDomesticViolenceAct : Prop
  magistratesCourtsActAppealReviewProvisionsApply : Prop
  superiorCourtsActAppealReviewProvisionsApply : Prop

def Section16ExternalProcedureInterface
    (f : Section16AppealReviewFacts) : Prop :=
  f.proceedingUnderDomesticViolenceAct →
    (f.magistratesCourtsActAppealReviewProvisionsApply ∧
      f.superiorCourtsActAppealReviewProvisionsApply)


/-! ## Section 16 — source-versioned external appeal/review references

Act 14 of 2021 s 21 substituted the reference to the Supreme Court Act,
1959 with the Superior Courts Act, 2013. The Magistrates' Courts Act
reference remains. The statutory reference changes on 14 April 2023; the
external appeal/review procedure itself remains a bounded dependency. -/

structure Section16EffectiveDate where
  year : Nat
  month : Nat
  day : Nat
  deriving DecidableEq, Repr

def Section16DateBefore
    (left right : Section16EffectiveDate) : Prop :=
  left.year < right.year ∨
    (left.year = right.year ∧ left.month < right.month) ∨
    (left.year = right.year ∧ left.month = right.month ∧ left.day < right.day)

structure Section16VersionedAppealReviewFacts where
  date : Section16EffectiveDate
  proceedingUnderDomesticViolenceAct : Prop
  magistratesCourtsActAppealReviewProvisionsApply : Prop
  supremeCourtAct1959AppealReviewProvisionsApply : Prop
  superiorCourtsAct2013AppealReviewProvisionsApply : Prop

def Section16VersionedExternalProcedureInterface
    (f : Section16VersionedAppealReviewFacts) : Prop :=
  f.proceedingUnderDomesticViolenceAct →
    (f.magistratesCourtsActAppealReviewProvisionsApply ∧
      ((Section16DateBefore f.date ⟨2023,4,14⟩ ∧
        f.supremeCourtAct1959AppealReviewProvisionsApply) ∨
       (¬ Section16DateBefore f.date ⟨2023,4,14⟩ ∧
        f.superiorCourtsAct2013AppealReviewProvisionsApply)))

theorem section16_original_version_references_supreme_court_act
    (f : Section16VersionedAppealReviewFacts)
    (hDate : f.date = ⟨2023,4,13⟩)
    (hMagistrates : f.magistratesCourtsActAppealReviewProvisionsApply)
    (hSupreme : f.supremeCourtAct1959AppealReviewProvisionsApply) :
    Section16VersionedExternalProcedureInterface f := by
  have hBefore : Section16DateBefore f.date ⟨2023,4,14⟩ := by
    unfold Section16DateBefore
    rw [hDate]
    decide
  intro _
  exact ⟨hMagistrates, Or.inl ⟨hBefore, hSupreme⟩⟩

theorem section16_amended_version_references_superior_courts_act
    (f : Section16VersionedAppealReviewFacts)
    (hDate : f.date = ⟨2023,4,14⟩)
    (hMagistrates : f.magistratesCourtsActAppealReviewProvisionsApply)
    (hSuperior : f.superiorCourtsAct2013AppealReviewProvisionsApply) :
    Section16VersionedExternalProcedureInterface f := by
  have hNotBefore : ¬ Section16DateBefore f.date ⟨2023,4,14⟩ := by
    unfold Section16DateBefore
    rw [hDate]
    decide
  intro _
  exact ⟨hMagistrates, Or.inr ⟨hNotBefore, hSuperior⟩⟩

theorem section16_amended_version_requires_superior_courts_reference
    (f : Section16VersionedAppealReviewFacts)
    (hDate : f.date = ⟨2023,4,14⟩)
    (hProceeding : f.proceedingUnderDomesticViolenceAct)
    (hNoSuperior : ¬ f.superiorCourtsAct2013AppealReviewProvisionsApply) :
    ¬ Section16VersionedExternalProcedureInterface f := by
  have hNotBefore : ¬ Section16DateBefore f.date ⟨2023,4,14⟩ := by
    unfold Section16DateBefore
    rw [hDate]
    decide
  intro h
  have hApplied := h hProceeding
  rcases hApplied.2 with hOld | hNew
  · exact False.elim (hNotBefore hOld.1)
  · exact hNoSuperior hNew.2


/-- Section 11(1)(b): the closed-attendance rule does not derogate from
other powers of the court to hear proceedings in camera or exclude any
person. This is a preservation rule, not a new source of those powers. -/
inductive Section11OtherCourtPower
  | hearInCamera
  | excludeAnyPerson
  deriving DecidableEq, Repr

structure Section11OtherCourtPowerFacts where
  power : Section11OtherCourtPower
  powerExistsApartFromSection11 : Prop
  section11LimitsThatPower : Prop

def Section11OtherCourtPowerPreserved
    (f : Section11OtherCourtPowerFacts) : Prop :=
  f.powerExistsApartFromSection11 → ¬ f.section11LimitsThatPower

/-- Section 13(2): the regulations made under section 19 must provide
State financial assistance for the fees of any service under the Act to
both classes identified by the subsection: a complainant and a respondent
who lack the means to pay those fees. This models the required scope of the
regulatory scheme, not an adjudicated individual payment entitlement. -/
structure Section13FinancialAssistanceScheme where
  complainantWithoutMeansCoveredForAnyActService : Prop
  respondentWithoutMeansCoveredForAnyActService : Prop

def Section13FinancialAssistanceProvisionRequired
    (f : Section13FinancialAssistanceScheme) : Prop :=
  f.complainantWithoutMeansCoveredForAnyActService ∧
    f.respondentWithoutMeansCoveredForAnyActService

theorem section13_financial_assistance_requires_both_party_classes
    (f : Section13FinancialAssistanceScheme)
    (h : Section13FinancialAssistanceProvisionRequired f) :
    f.complainantWithoutMeansCoveredForAnyActService ∧
      f.respondentWithoutMeansCoveredForAnyActService := h

/-- Section 13(2): the State-bearing obligation is triggered by an actual
service under the Act for a party who lacks means. The party class is explicit;
the model does not invent a monetary threshold or administrative means test. -/
inductive Section13FeeBeneficiary
  | complainant
  | respondent
  deriving DecidableEq, Repr

structure Section13ServiceFeeAssistanceFacts where
  beneficiary : Section13FeeBeneficiary
  serviceUnderAct : Prop
  serviceFeeCharged : Prop
  beneficiaryLacksMeans : Prop
  stateBearsServiceFee : Prop

def Section13StateFeeBearingRequired
    (f : Section13ServiceFeeAssistanceFacts) : Prop :=
  (f.serviceUnderAct ∧ f.serviceFeeCharged ∧ f.beneficiaryLacksMeans) →
    f.stateBearsServiceFee

theorem section13_state_must_bear_fee_when_triggered
    (f : Section13ServiceFeeAssistanceFacts)
    (h : Section13StateFeeBearingRequired f)
    (hService : f.serviceUnderAct)
    (hFeeCharged : f.serviceFeeCharged)
    (hNoMeans : f.beneficiaryLacksMeans) :
    f.stateBearsServiceFee :=
  h ⟨hService, hFeeCharged, hNoMeans⟩

/-- The prescribed regulatory scheme's party-class coverage must correspond
to the class of the person receiving the service. -/
def Section13FeeAssistanceSchemeCovers
    (scheme : Section13FinancialAssistanceScheme)
    (facts : Section13ServiceFeeAssistanceFacts) : Prop :=
  match facts.beneficiary with
  | .complainant => scheme.complainantWithoutMeansCoveredForAnyActService
  | .respondent => scheme.respondentWithoutMeansCoveredForAnyActService

def Section13FeeAssistanceOperationallyCompliant
    (scheme : Section13FinancialAssistanceScheme)
    (facts : Section13ServiceFeeAssistanceFacts) : Prop :=
  Section13FinancialAssistanceProvisionRequired scheme ∧
    (facts.serviceUnderAct ∧ facts.serviceFeeCharged ∧
      facts.beneficiaryLacksMeans →
      (Section13FeeAssistanceSchemeCovers scheme facts ∧
        Section13StateFeeBearingRequired facts))


/-! ## Section 12 — territorial jurisdiction and national enforceability

The statutory jurisdictional gateways are modelled as alternative territorial
connections, not cumulative requirements. The duration of a connection is
recorded so that the express absence of a minimum period is testable; it is
deliberately not used as a jurisdictional threshold.
-/

/-- The territorial bases expressly listed in section 12(1)(a) and (b). -/
inductive Section12TerritorialBasis
  | residencePermanent
  | residenceTemporary
  | study
  | carriesOnBusiness
  | employment
  deriving DecidableEq, Repr

/-- The party whose territorial connection supplies the jurisdictional
gateway. The cause-of-action gateway is represented separately. -/
inductive Section12ConnectedParty
  | complainant
  | respondent
  deriving DecidableEq, Repr

abbrev Section12Area := Nat

structure Section12TerritorialConnection where
  party : Section12ConnectedParty
  basis : Section12TerritorialBasis
  area : Section12Area
  durationDays : Nat
  deriving DecidableEq, Repr

structure Section12JurisdictionFacts where
  courtArea : Section12Area
  territorialConnections : List Section12TerritorialConnection
  causeOfActionArea : Section12Area

/-- Section 12(1): a court has jurisdiction if its area is the area of at
least one listed complainant/respondent connection, or the cause of action
arose there. These are alternative, not cumulative, gateways. -/
def Section12HasTerritorialJurisdiction
    (f : Section12JurisdictionFacts) : Prop :=
  (∃ connection, connection ∈ f.territorialConnections ∧
    connection.area = f.courtArea) ∨
  f.causeOfActionArea = f.courtArea


/-- Section 1 "court" definition consumed by section 12: the court must be
a Magistrates' Court contemplated by the Magistrates' Courts Act, for the
same district whose territorial jurisdiction is being tested. -/
structure Section12CourtDefinitionLink where
  jurisdiction : Section12JurisdictionFacts
  courtQualification : CourtQualification

def Section12CourtDefinitionLinkedJurisdiction
    (link : Section12CourtDefinitionLink) : Prop :=
  IsDvaCourt link.courtQualification ∧
    link.courtQualification.districtIdentity = link.jurisdiction.courtArea ∧
    Section12HasTerritorialJurisdiction link.jurisdiction

theorem section12_jurisdiction_requires_defined_court_for_same_district
    (link : Section12CourtDefinitionLink)
    (h : Section12CourtDefinitionLinkedJurisdiction link) :
    IsDvaCourt link.courtQualification ∧
      link.courtQualification.districtIdentity = link.jurisdiction.courtArea :=
  ⟨h.1, h.2.1⟩

theorem section12_connection_gateway_suffices
    (f : Section12JurisdictionFacts)
    (connection : Section12TerritorialConnection)
    (hMember : connection ∈ f.territorialConnections)
    (hArea : connection.area = f.courtArea) :
    Section12HasTerritorialJurisdiction f :=
  Or.inl ⟨connection, hMember, hArea⟩

theorem section12_cause_of_action_gateway_suffices
    (f : Section12JurisdictionFacts)
    (hArea : f.causeOfActionArea = f.courtArea) :
    Section12HasTerritorialJurisdiction f :=
  Or.inr hArea

/-- Section 12(2): no minimum period is required for the subsection (1)(a)
or (b) connections. In particular, a connection recorded with zero elapsed
days remains a qualifying territorial gateway. -/
theorem section12_no_minimum_period
    (f : Section12JurisdictionFacts)
    (connection : Section12TerritorialConnection)
    (hMember : connection ∈ f.territorialConnections)
    (_hZeroDuration : connection.durationDays = 0)
    (hArea : connection.area = f.courtArea) :
    Section12HasTerritorialJurisdiction f := by
  exact section12_connection_gateway_suffices f connection hMember hArea


/-! ## Section 12(1)-(2) — original and substituted jurisdiction gateways

Act 14 of 2021 s 18 substituted s 12(1) and (2), effective 14 April 2023.
The original version did not include study as a territorial connection and
its no-minimum-period rule applied only to complainant connections in
subsection (1)(a). The substituted version adds study for both parties and
extends the express no-minimum-period rule to both subsection (1)(a) and
(b). Subsection (3), Republic-wide enforceability, is not substituted. -/

structure Section12EffectiveDate where
  year : Nat
  month : Nat
  day : Nat
  deriving DecidableEq, Repr

def Section12DateBefore
    (left right : Section12EffectiveDate) : Prop :=
  left.year < right.year ∨
    (left.year = right.year ∧ left.month < right.month) ∨
    (left.year = right.year ∧ left.month = right.month ∧ left.day < right.day)

def Section12VersionedConnectionBasisAllowed
    (date : Section12EffectiveDate)
    (basis : Section12TerritorialBasis) : Prop :=
  ¬ Section12DateBefore date ⟨2023,4,14⟩ ∨ basis ≠ .study

structure Section12VersionedJurisdictionFacts where
  date : Section12EffectiveDate
  courtArea : Section12Area
  territorialConnections : List Section12TerritorialConnection
  causeOfActionArea : Section12Area

def Section12VersionedHasTerritorialJurisdiction
    (f : Section12VersionedJurisdictionFacts) : Prop :=
  (∃ connection, connection ∈ f.territorialConnections ∧
    connection.area = f.courtArea ∧
    Section12VersionedConnectionBasisAllowed f.date connection.basis) ∨
  f.causeOfActionArea = f.courtArea

def Section12NoMinimumPeriodRuleApplies
    (date : Section12EffectiveDate)
    (party : Section12ConnectedParty) : Prop :=
  (Section12DateBefore date ⟨2023,4,14⟩ ∧
    party = .complainant) ∨
  (¬ Section12DateBefore date ⟨2023,4,14⟩ ∧
    (party = .complainant ∨ party = .respondent))

/-- Section 1 "court" qualification consumed by the date-versioned
section 12 jurisdiction rule. The qualified court's district must be the
same district used by the date-sensitive territorial gateway. -/
structure Section12VersionedCourtDefinitionLink where
  jurisdiction : Section12VersionedJurisdictionFacts
  courtQualification : CourtQualification

def Section12VersionedCourtDefinitionLinkedJurisdiction
    (link : Section12VersionedCourtDefinitionLink) : Prop :=
  IsDvaCourt link.courtQualification ∧
    link.courtQualification.districtIdentity = link.jurisdiction.courtArea ∧
    Section12VersionedHasTerritorialJurisdiction link.jurisdiction

theorem section12_versioned_jurisdiction_requires_defined_court_for_same_district
    (link : Section12VersionedCourtDefinitionLink)
    (h : Section12VersionedCourtDefinitionLinkedJurisdiction link) :
    IsDvaCourt link.courtQualification ∧
      link.courtQualification.districtIdentity = link.jurisdiction.courtArea :=
  ⟨h.1, h.2.1⟩

theorem section12_original_version_excludes_study_as_connection
    (f : Section12VersionedJurisdictionFacts)
    (hDate : f.date = ⟨2023,4,13⟩)
    (hStudy : ∀ connection, connection ∈ f.territorialConnections →
      connection.basis = .study)
    (hNoCause : f.causeOfActionArea ≠ f.courtArea) :
    ¬ Section12VersionedHasTerritorialJurisdiction f := by
  have hBefore : Section12DateBefore f.date ⟨2023,4,14⟩ := by
    unfold Section12DateBefore
    rw [hDate]
    decide
  intro h
  rcases h with ⟨connection, hMember, hArea, hAllowed⟩ | hCause
  · rcases hAllowed with hNotBefore | hBasisAllowed
    · exact hNotBefore hBefore
    · exact hBasisAllowed (hStudy connection hMember)
  · exact hNoCause hCause

theorem section12_amended_version_admits_study_connection
    (f : Section12VersionedJurisdictionFacts)
    (hDate : f.date = ⟨2023,4,14⟩)
    (connection : Section12TerritorialConnection)
    (hMember : connection ∈ f.territorialConnections)
    (hStudy : connection.basis = .study)
    (hArea : connection.area = f.courtArea) :
    Section12VersionedHasTerritorialJurisdiction f ∧
      connection.basis = .study := by
  have hNotBefore : ¬ Section12DateBefore f.date ⟨2023,4,14⟩ := by
    unfold Section12DateBefore
    rw [hDate]
    decide
  exact ⟨Or.inl ⟨connection, hMember, hArea, Or.inl hNotBefore⟩, hStudy⟩

theorem section12_original_no_minimum_period_only_covers_complainant
    (date : Section12EffectiveDate)
    (hDate : Section12DateBefore date ⟨2023,4,14⟩) :
    Section12NoMinimumPeriodRuleApplies date .complainant :=
  Or.inl ⟨hDate, rfl⟩

theorem section12_original_no_minimum_period_not_extended_to_respondent
    (date : Section12EffectiveDate)
    (hDate : Section12DateBefore date ⟨2023,4,14⟩) :
    ¬ Section12NoMinimumPeriodRuleApplies date .respondent := by
  intro h
  rcases h with ⟨_, hParty⟩ | ⟨hNotBefore, hParty⟩
  · cases hParty
  · exact False.elim (hNotBefore hDate)

theorem section12_amended_no_minimum_period_covers_respondent
    (date : Section12EffectiveDate)
    (hNotBefore : ¬ Section12DateBefore date ⟨2023,4,14⟩) :
    Section12NoMinimumPeriodRuleApplies date .respondent :=
  Or.inr ⟨hNotBefore, Or.inr rfl⟩

/-- Section 12(3): a protection order granted under the Act is enforceable
throughout the Republic. This nationwide enforcement rule is distinct from
the territorial jurisdictional test for the court that grants the order. -/
structure Section12NationalEnforceabilityFacts where
  protectionOrderGrantedUnderAct : Prop
  enforceableThroughoutRepublic : Prop

def Section12NationalEnforceabilityDuty
    (f : Section12NationalEnforceabilityFacts) : Prop :=
  f.protectionOrderGrantedUnderAct →
    f.enforceableThroughoutRepublic

theorem section12_order_is_nationally_enforceable
    (f : Section12NationalEnforceabilityFacts)
    (h : Section12NationalEnforceabilityDuty f)
    (hGranted : f.protectionOrderGrantedUnderAct) :
    f.enforceableThroughoutRepublic :=
  h hGranted


/-- Section 15(1): where the court exercises its discretionary costs power
because a party acted frivolously, vexatiously or unreasonably, the order
must be directed against the party whose conduct supplied that statutory
ground. The assessment and costs recipient are therefore identity-linked;
an unrelated party cannot be substituted after the finding. -/
structure Section15DiscretionaryCostsPartyLink where
  facts : Section15DiscretionaryCostsFacts
  assessedParty : Person
  costsOrderTarget : Option Person

def Section15DiscretionaryCostsPartyLinkedPermitted
    (link : Section15DiscretionaryCostsPartyLink) : Prop :=
  Section15DiscretionaryCostsPermitted link.facts ∧
    (link.facts.costsOrderedAgainstParty →
      link.costsOrderTarget = some link.assessedParty)

theorem section15_discretionary_costs_target_assessed_party
    (link : Section15DiscretionaryCostsPartyLink)
    (h : Section15DiscretionaryCostsPartyLinkedPermitted link)
    (hOrdered : link.facts.costsOrderedAgainstParty) :
    link.costsOrderTarget = some link.assessedParty :=
  h.2 hOrdered


/-- Section 14: representation must be attached to the party to the DVA
proceeding who invokes the entitlement, and the person acting must be a
legal representative. The Act does not make representation compulsory. -/
structure Section14RepresentationIdentityLink where
  facts : Section14RepresentationFacts
  partyIdentity : Person
  proceedingPartyIdentity : Option Person
  representativeIdentity : Person
  representativeIsLegalRepresentative : Prop

def Section14RepresentationIdentityLinkedPermitted
    (link : Section14RepresentationIdentityLink) : Prop :=
  Section14RepresentationEntitlement link.facts ∧
    link.proceedingPartyIdentity = some link.partyIdentity ∧
    link.representativeIsLegalRepresentative

theorem section14_representation_attaches_to_party_and_legal_representative
    (link : Section14RepresentationIdentityLink)
    (h : Section14RepresentationIdentityLinkedPermitted link) :
    link.proceedingPartyIdentity = some link.partyIdentity ∧
      link.representativeIsLegalRepresentative :=
  ⟨h.2.1, h.2.2⟩

end DomesticViolenceAct
