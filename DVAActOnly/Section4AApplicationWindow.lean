import DVAActOnly.Section4AResidenceDefinitionLink

namespace DomesticViolenceAct

/-!
# DVA section 4A(1): application-window routes

The subsection creates three distinct routes: an application simultaneous
with the section 4(1) protection-order application; an application before
final order/discharge where no interim order has been issued; and an
application while an interim or final protection order is in force. The
prescribed form/manner condition belongs only to the latter route.

This module refines the former opaque application-window condition. It does
not import prescribed forms or procedural instruments.
-/

inductive DVASection4AApplicationWindowRoute
  | simultaneousWithSection4Application
  | beforeFinalOrderWithoutInterimOrder
  | whileInterimOrFinalOrderInForce
  deriving DecidableEq, Repr

def dvaSection4AApplicationWindowRoutes :
    List DVASection4AApplicationWindowRoute :=
  [.simultaneousWithSection4Application,
   .beforeFinalOrderWithoutInterimOrder,
   .whileInterimOrFinalOrderInForce]

theorem dva_s4a_1_has_three_distinct_application_window_routes :
    dvaSection4AApplicationWindowRoutes.length = 3 := by decide

structure DVASection4AApplicationWindowFacts where
  residenceApplication : DVASection4AJointResidenceApplicationLinkFacts
  route : DVASection4AApplicationWindowRoute
  monitoringApplicationIdentity : Nat
  section4ApplicationIdentity : Nat
  simultaneousWithSection4Application : Prop
  interimOrderHasBeenIssued : Prop
  finalOrderHasBeenIssued : Prop
  matterHasBeenDischarged : Prop
  interimProtectionOrderInForce : Prop
  finalProtectionOrderInForce : Prop
  prescribedFormAndMannerSatisfied : Prop

/-- All routes require the section 1 complainant/joint-residence application
link. The first route is simultaneous with the section 4(1) application.
The second is available only before final order/discharge and where no
interim order has been issued. The third requires an interim or final order
to be in force and carries the prescribed form/manner condition. -/
def DVASection4AApplicationWindowQualifies
    (f : DVASection4AApplicationWindowFacts) : Prop :=
  DVASection4AJointResidenceApplicationLinked f.residenceApplication ∧
  f.residenceApplication.applicationMade ∧
  match f.route with
  | .simultaneousWithSection4Application =>
      f.simultaneousWithSection4Application ∧
      f.monitoringApplicationIdentity = f.section4ApplicationIdentity
  | .beforeFinalOrderWithoutInterimOrder =>
      ¬ f.interimOrderHasBeenIssued ∧
      ¬ f.finalOrderHasBeenIssued ∧
      ¬ f.matterHasBeenDischarged
  | .whileInterimOrFinalOrderInForce =>
      (f.interimProtectionOrderInForce ∨ f.finalProtectionOrderInForce) ∧
      f.prescribedFormAndMannerSatisfied

theorem dva_s4a_1_application_window_requires_joint_residence_link
    (f : DVASection4AApplicationWindowFacts)
    (h : DVASection4AApplicationWindowQualifies f) :
    DVASection4AJointResidenceApplicationLinked f.residenceApplication :=
  h.1

theorem dva_s4a_1_simultaneous_route_binds_same_section4_application
    (f : DVASection4AApplicationWindowFacts)
    (h : DVASection4AApplicationWindowQualifies f)
    (hRoute : f.route = .simultaneousWithSection4Application) :
    f.simultaneousWithSection4Application ∧
      f.monitoringApplicationIdentity = f.section4ApplicationIdentity := by
  simpa [DVASection4AApplicationWindowQualifies, hRoute] using h.2.2

theorem dva_s4a_1_pre_final_route_requires_no_interim_order_and_live_matter
    (f : DVASection4AApplicationWindowFacts)
    (h : DVASection4AApplicationWindowQualifies f)
    (hRoute : f.route = .beforeFinalOrderWithoutInterimOrder) :
    ¬ f.interimOrderHasBeenIssued ∧
      ¬ f.finalOrderHasBeenIssued ∧
      ¬ f.matterHasBeenDischarged := by
  simpa [DVASection4AApplicationWindowQualifies, hRoute] using h.2.2

theorem dva_s4a_1_existing_order_route_requires_order_in_force_and_prescribed_form
    (f : DVASection4AApplicationWindowFacts)
    (h : DVASection4AApplicationWindowQualifies f)
    (hRoute : f.route = .whileInterimOrFinalOrderInForce) :
    (f.interimProtectionOrderInForce ∨ f.finalProtectionOrderInForce) ∧
      f.prescribedFormAndMannerSatisfied := by
  simpa [DVASection4AApplicationWindowQualifies, hRoute] using h.2.2

/-- The pre-final-order route is not available after an interim order has
been issued, even if no final order has yet been made. -/
example (base : DVASection4AJointResidenceApplicationLinkFacts)
    (hBase : DVASection4AJointResidenceApplicationLinked base) :
    ¬ DVASection4AApplicationWindowQualifies
      { residenceApplication := base
        route := .beforeFinalOrderWithoutInterimOrder
        monitoringApplicationIdentity := 1
        section4ApplicationIdentity := 1
        simultaneousWithSection4Application := False
        interimOrderHasBeenIssued := True
        finalOrderHasBeenIssued := False
        matterHasBeenDischarged := False
        interimProtectionOrderInForce := False
        finalProtectionOrderInForce := False
        prescribedFormAndMannerSatisfied := False } := by
  simp [DVASection4AApplicationWindowQualifies, hBase]

/-- A discharged matter cannot use the pre-final-order route. -/
example (base : DVASection4AJointResidenceApplicationLinkFacts)
    (hBase : DVASection4AJointResidenceApplicationLinked base) :
    ¬ DVASection4AApplicationWindowQualifies
      { residenceApplication := base
        route := .beforeFinalOrderWithoutInterimOrder
        monitoringApplicationIdentity := 1
        section4ApplicationIdentity := 1
        simultaneousWithSection4Application := False
        interimOrderHasBeenIssued := False
        finalOrderHasBeenIssued := False
        matterHasBeenDischarged := True
        interimProtectionOrderInForce := False
        finalProtectionOrderInForce := False
        prescribedFormAndMannerSatisfied := False } := by
  simp [DVASection4AApplicationWindowQualifies, hBase]

/-- An application made while an order is in force fails this route unless
the prescribed form/manner condition is met. -/
example (base : DVASection4AJointResidenceApplicationLinkFacts)
    (hBase : DVASection4AJointResidenceApplicationLinked base) :
    ¬ DVASection4AApplicationWindowQualifies
      { residenceApplication := base
        route := .whileInterimOrFinalOrderInForce
        monitoringApplicationIdentity := 1
        section4ApplicationIdentity := 1
        simultaneousWithSection4Application := False
        interimOrderHasBeenIssued := True
        finalOrderHasBeenIssued := False
        matterHasBeenDischarged := False
        interimProtectionOrderInForce := True
        finalProtectionOrderInForce := False
        prescribedFormAndMannerSatisfied := False } := by
  simp [DVASection4AApplicationWindowQualifies, hBase]

end DomesticViolenceAct
