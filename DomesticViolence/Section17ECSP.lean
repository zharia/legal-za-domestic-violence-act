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
  requiredInformationNotProvidedWithinFiveDaysOrExtension : Prop
  materiallyFalseStatementInSpecifiedAffidavit : Prop
  removalOrDisablingOrderNotCompliedWith : Prop
  respondentNotNotifiedWithin48Hours : Prop

def Section17ECSPOffenceCommitted
    (f : Section17ECSPOffenceFacts) : Prop :=
  match f.failure with
  | .failureToProvideRequiredInformationInTime =>
      f.requiredInformationNotProvidedWithinFiveDaysOrExtension
  | .materiallyFalseAffidavitStatement =>
      f.materiallyFalseStatementInSpecifiedAffidavit
  | .failureToComplyWithRemovalOrDisablingOrder =>
      f.removalOrDisablingOrderNotCompliedWith
  | .failureToNotifyRespondentWithin48Hours =>
      f.respondentNotNotifiedWithin48Hours

theorem section17_3_ecsp_failure_routes_count :
    ([
      Section17ECSPFailure.failureToProvideRequiredInformationInTime,
      .materiallyFalseAffidavitStatement,
      .failureToComplyWithRemovalOrDisablingOrder,
      .failureToNotifyRespondentWithin48Hours
    ] : List Section17ECSPFailure).length = 4 := by decide

end DomesticViolenceAct
