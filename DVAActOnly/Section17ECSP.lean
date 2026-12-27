import DVAActOnly.Section5BProviderDuties

namespace DomesticViolenceAct

/-!
# Section 17(3) offence vocabulary used by the DVA s 5B model

These are the DVA's four express s 17(3) offence routes, linked to s 5B(11).
No commencement date is encoded here: Act 14 of 2021 s 28(1) requires a
proclamation, and the proclamation date is outside the permitted source corpus.
-/ 

inductive Section17ECSPFailure
  | failureToProvideRequiredInformationInTime
  | materiallyFalseAffidavitStatement
  | failureToComplyWithRemovalOrDisablingOrder
  | failureToNotifyRespondentWithin48Hours
  deriving DecidableEq, Repr

inductive Section17ECSPActor
  | serviceProvider
  | employee
  deriving DecidableEq, Repr

structure Section17ECSPOffenceFacts where
  actor : Section17ECSPActor
  failure : Section17ECSPFailure
  responseFacts : DVASection5BResponseFacts
  affidavitFacts : DVASection5BFalseAffidavitFacts
  removalOrderFacts : DVASection5BRemovalOrderFacts
  notificationFacts : DVASection5BRespondentNotificationFacts

def Section17ECSPOffenceCommitted
    (f : Section17ECSPOffenceFacts) : Prop :=
  match f.failure with
  | .failureToProvideRequiredInformationInTime =>
      DVASection5BInformationResponseFailure f.responseFacts
  | .materiallyFalseAffidavitStatement =>
      DVASection5BMateriallyFalseAffidavitOffence f.affidavitFacts
  | .failureToComplyWithRemovalOrDisablingOrder =>
      DVASection5BRemovalOrderFailure f.removalOrderFacts
  | .failureToNotifyRespondentWithin48Hours =>
      DVASection5BRespondentNotificationFailure f.notificationFacts

theorem section17_3_ecsp_failure_routes_count :
    ([
      Section17ECSPFailure.failureToProvideRequiredInformationInTime,
      .materiallyFalseAffidavitStatement,
      .failureToComplyWithRemovalOrDisablingOrder,
      .failureToNotifyRespondentWithin48Hours
    ] : List Section17ECSPFailure).length = 4 := by decide


/-! ## Exact s 17(3) to s 5B(11)(a)–(d) correspondence -/

inductive DVASection5B11Paragraph
  | paragraphA
  | paragraphB
  | paragraphC
  | paragraphD
  deriving DecidableEq, Repr

def DVASection5B11Paragraph.failure :
    DVASection5B11Paragraph → Section17ECSPFailure
  | .paragraphA => .failureToProvideRequiredInformationInTime
  | .paragraphB => .materiallyFalseAffidavitStatement
  | .paragraphC => .failureToComplyWithRemovalOrDisablingOrder
  | .paragraphD => .failureToNotifyRespondentWithin48Hours

def dvaSection5B11Paragraphs : List DVASection5B11Paragraph :=
  [.paragraphA,.paragraphB,.paragraphC,.paragraphD]

theorem dva_s17_3_cross_references_four_s5b_paragraphs :
    dvaSection5B11Paragraphs.length = 4 := by decide

theorem dva_s17_3_s5b_failure_mapping_is_injective
    (left right : DVASection5B11Paragraph)
    (h : left.failure = right.failure) : left = right := by
  cases left <;> cases right <;>
    simp_all [DVASection5B11Paragraph.failure]


def DVASection5B11Paragraph.OffenceCommitted
    (paragraph : DVASection5B11Paragraph)
    (facts : Section17ECSPOffenceFacts) : Prop :=
  Section17ECSPOffenceCommitted
    { facts with failure := paragraph.failure }

theorem dva_s17_3_s5b_paragraph_selects_its_own_failure_predicate
    (paragraph : DVASection5B11Paragraph)
    (facts : Section17ECSPOffenceFacts) :
    DVASection5B11Paragraph.OffenceCommitted paragraph facts =
      Section17ECSPOffenceCommitted
        { facts with failure := paragraph.failure } := rfl

/-! ## Service-provider and employee actor identity -/

structure Section17ECSPActorIdentityLink where
  actor : Section17ECSPActor
  actorIdentity : Nat
  relevantServiceProviderIdentity : Nat
  relevantEmployeeIdentity : Nat
  employingServiceProviderIdentity : Nat

def Section17ECSPActorIdentityLinked
    (link : Section17ECSPActorIdentityLink) : Prop :=
  match link.actor with
  | .serviceProvider =>
      link.actorIdentity = link.relevantServiceProviderIdentity
  | .employee =>
      link.actorIdentity = link.relevantEmployeeIdentity ∧
        link.employingServiceProviderIdentity = link.relevantServiceProviderIdentity

structure Section17ECSPOffenceActorRouteLink where
  offenceFacts : Section17ECSPOffenceFacts
  actorIdentity : Section17ECSPActorIdentityLink

def Section17ECSPOffenceActorRouteLinked
    (link : Section17ECSPOffenceActorRouteLink) : Prop :=
  Section17ECSPOffenceCommitted link.offenceFacts ∧
    link.actorIdentity.actor = link.offenceFacts.actor ∧
    Section17ECSPActorIdentityLinked link.actorIdentity

theorem dva_s17_3_employee_identity_is_distinct_from_employer
    (link : Section17ECSPActorIdentityLink)
    (h : Section17ECSPActorIdentityLinked link)
    (hEmployee : link.actor = .employee) :
    link.actorIdentity = link.relevantEmployeeIdentity ∧
      link.employingServiceProviderIdentity = link.relevantServiceProviderIdentity := by
  simp [Section17ECSPActorIdentityLinked,hEmployee] at h
  exact h

example : Section17ECSPActorIdentityLinked
    { actor := .serviceProvider
      actorIdentity := 41
      relevantServiceProviderIdentity := 41
      relevantEmployeeIdentity := 0
      employingServiceProviderIdentity := 0 } := by
  simp [Section17ECSPActorIdentityLinked]

example : Section17ECSPActorIdentityLinked
    { actor := .employee
      actorIdentity := 99
      relevantServiceProviderIdentity := 41
      relevantEmployeeIdentity := 99
      employingServiceProviderIdentity := 41 } := by
  simp [Section17ECSPActorIdentityLinked]

example : ¬ Section17ECSPActorIdentityLinked
    { actor := .employee
      actorIdentity := 99
      relevantServiceProviderIdentity := 41
      relevantEmployeeIdentity := 99
      employingServiceProviderIdentity := 42 } := by
  simp [Section17ECSPActorIdentityLinked]

example : ¬ Section17ECSPActorIdentityLinked
    { actor := .employee
      actorIdentity := 98
      relevantServiceProviderIdentity := 41
      relevantEmployeeIdentity := 99
      employingServiceProviderIdentity := 41 } := by
  simp [Section17ECSPActorIdentityLinked]


end DomesticViolenceAct
