import DVAActOnly.Section4A7MonitoringDirections
import DVAActOnly.ClerkConsumers

namespace DomesticViolenceAct

/-!
# DVA section 4A(11): expiry report

At expiry of the notice period, a report containing the prescribed
information must be filed with the clerk in the prescribed manner by the
station commander identified under subsection (7) or that commander's
delegate. Prescribed report contents and manner remain opaque. The DVA text
does not state that delegation must be written or impose a separate
qualification on the delegate; neither is invented here.
-/

inductive DVASection4A11ReportSubmitterRoute
  | stationCommander
  | delegate
  deriving DecidableEq, Repr

structure DVASection4A11ExpiryReportFacts where
  directionFacts : DVASection4A7DirectionFacts
  noticeIdentity : Nat
  noticePeriodExpired : Prop
  reportIdentity : Nat
  reportContainsPrescribedInformation : Prop
  reportFiledWithClerk : Prop
  filingClerkFacts : DVASection1ClerkOfCourtFacts
  filingClerkIdentity : Nat
  reportFiledAtExpiry : Prop
  filingInPrescribedManner : Prop
  submitterRoute : DVASection4A11ReportSubmitterRoute
  submitterIdentity : Nat
  delegateIdentity : Nat
  delegationGrantedByIdentity : Nat
  delegationIdentity : Nat

def DVASection4A11ExpiryReportCompliant
    (f : DVASection4A11ExpiryReportFacts) : Prop :=
  DVASection4A7DirectionCompliant f.directionFacts ∧
  f.noticeIdentity = f.directionFacts.noticeIdentity ∧
  f.noticePeriodExpired ∧
  0 < f.reportIdentity ∧
  f.reportContainsPrescribedInformation ∧
  f.reportFiledWithClerk ∧
  DVASection1ClerkOfCourtQualifies f.filingClerkFacts ∧
  f.filingClerkFacts.personIdentity = f.filingClerkIdentity ∧
  f.reportFiledAtExpiry ∧
  f.filingInPrescribedManner ∧
  match f.submitterRoute with
  | .stationCommander =>
      f.submitterIdentity = f.directionFacts.stationCommanderIdentity
  | .delegate =>
      f.submitterIdentity = f.delegateIdentity ∧
      f.delegationGrantedByIdentity = f.directionFacts.stationCommanderIdentity ∧
      0 < f.delegationIdentity

theorem dva_s4a_11_expiry_report_requires_same_notice_and_expired_period
    (f : DVASection4A11ExpiryReportFacts)
    (h : DVASection4A11ExpiryReportCompliant f) :
    f.noticeIdentity = f.directionFacts.noticeIdentity ∧
      f.noticePeriodExpired ∧ f.reportFiledAtExpiry :=
  by
    rcases h with ⟨_,hNotice,hExpired,_,_,_,_,_,hAtExpiry,_,_⟩
    exact ⟨hNotice,hExpired,hAtExpiry⟩

theorem dva_s4a_11_report_requires_prescribed_information_and_clerk_filing
    (f : DVASection4A11ExpiryReportFacts)
    (h : DVASection4A11ExpiryReportCompliant f) :
    f.reportContainsPrescribedInformation ∧
      f.reportFiledWithClerk ∧
      DVASection1ClerkOfCourtQualifies f.filingClerkFacts ∧
      f.filingClerkFacts.personIdentity = f.filingClerkIdentity ∧
      f.filingInPrescribedManner := by
  rcases h with ⟨_,_,_,_,hContents,hFiled,hClerk,hClerkId,_,hManner,_⟩
  exact ⟨hContents,hFiled,hClerk,hClerkId,hManner⟩

theorem dva_s4a_11_station_commander_route_uses_s4a7_commander
    (f : DVASection4A11ExpiryReportFacts)
    (h : DVASection4A11ExpiryReportCompliant f)
    (hRoute : f.submitterRoute = .stationCommander) :
    f.submitterIdentity = f.directionFacts.stationCommanderIdentity := by
  rcases h with ⟨_,_,_,_,_,_,_,_,_,_,hSubmitter⟩
  simpa [DVASection4A11ExpiryReportCompliant,hRoute] using hSubmitter

theorem dva_s4a_11_delegate_route_requires_delegation_by_same_commander
    (f : DVASection4A11ExpiryReportFacts)
    (h : DVASection4A11ExpiryReportCompliant f)
    (hRoute : f.submitterRoute = .delegate) :
    f.submitterIdentity = f.delegateIdentity ∧
      f.delegationGrantedByIdentity = f.directionFacts.stationCommanderIdentity ∧
      0 < f.delegationIdentity := by
  rcases h with ⟨_,_,_,_,_,_,_,_,_,_,hSubmitter⟩
  simpa [DVASection4A11ExpiryReportCompliant,hRoute] using hSubmitter


theorem dva_s4a_11_report_requires_positive_report_identity
    (f : DVASection4A11ExpiryReportFacts)
    (h : DVASection4A11ExpiryReportCompliant f) :
    0 < f.reportIdentity := by
  simp [DVASection4A11ExpiryReportCompliant] at h
  exact h.2.2.2.1

theorem dva_s4a_11_rejects_delegate_authorised_by_different_commander
    (f : DVASection4A11ExpiryReportFacts)
    (hRoute : f.submitterRoute = .delegate)
    (hWrong : f.delegationGrantedByIdentity ≠
      f.directionFacts.stationCommanderIdentity) :
    ¬ DVASection4A11ExpiryReportCompliant f := by
  intro h
  have hDelegation :=
    dva_s4a_11_delegate_route_requires_delegation_by_same_commander
      f h hRoute
  exact hWrong hDelegation.2.1


end DomesticViolenceAct
