import DomesticViolence.ElectronicCommunications

namespace DomesticViolenceAct

/-- Section 5B(2): service is not complete merely because a direction was
issued. The ordinary route requires actual prescribed service. The alternative
route requires the court's satisfaction that prescribed service cannot be
effected, an order specifying the alternative form, and actual completion of
that ordered service. -/
structure Section5BDirectionServiceCompletion where
  directionService : Section5BDirectionServiceFacts
  courtSatisfiedPrescribedServiceCannotBeEffected : Prop
  alternativeServiceEffected : Prop

def Section5BDirectionServed
    (f : Section5BDirectionServiceCompletion) : Prop :=
  Section5BDirectionServiceCompliant f.directionService ∧
    f.directionService.prescribedDirectionIssued ∧
    ((f.directionService.providerCanBeServedInPrescribedManner ∧
        f.directionService.servedInPrescribedManner) ∨
      (¬ f.directionService.providerCanBeServedInPrescribedManner ∧
        f.courtSatisfiedPrescribedServiceCannotBeEffected ∧
        f.directionService.courtOrdersAlternativeService ∧
        f.directionService.alternativeServiceFormSpecifiedByCourt ∧
        f.alternativeServiceEffected))

/-- The response-period record is usable only when the service event that
starts the statutory clock is connected to a completed lawful service route.
The provider's extension/cancellation application must itself be made in the
prescribed manner by affidavit. -/
structure Section5BServiceLinkedResponse where
  serviceCompletion : Section5BDirectionServiceCompletion
  responseTiming : Section5BResponseTiming
  providerApplicationMadeInPrescribedMannerByAffidavitInPrescribedForm : Prop

def Section5BServiceLinkedDefaultResponseCompliant
    (f : Section5BServiceLinkedResponse) : Prop :=
  Section5BDirectionServed f.serviceCompletion ∧
    Section5BDefaultResponseInTime f.responseTiming

def Section5BServiceLinkedExtensionPermitted
    (f : Section5BServiceLinkedResponse) : Prop :=
  Section5BDirectionServed f.serviceCompletion ∧
    f.providerApplicationMadeInPrescribedMannerByAffidavitInPrescribedForm ∧
    Section5BExtensionPermitted f.responseTiming

def Section5BServiceLinkedCancellationPermitted
    (f : Section5BServiceLinkedResponse) : Prop :=
  Section5BDirectionServed f.serviceCompletion ∧
    f.providerApplicationMadeInPrescribedMannerByAffidavitInPrescribedForm ∧
    Section5BCancellationPermitted f.responseTiming

/-- Direct prescribed service starts the response clock once actually effected. -/
example :
    Section5BDirectionServed
      { directionService := {
          prescribedDirectionIssued := True
          providerCanBeServedInPrescribedManner := True
          servedInPrescribedManner := True
          courtOrdersAlternativeService := False
          alternativeServiceFormSpecifiedByCourt := False }
        courtSatisfiedPrescribedServiceCannotBeEffected := False
        alternativeServiceEffected := False } := by
  simp [Section5BDirectionServed, Section5BDirectionServiceCompliant]

/-- A direction that is issued but not actually served does not start the
response clock, even where prescribed service was available. -/
example :
    ¬ Section5BDirectionServed
      { directionService := {
          prescribedDirectionIssued := True
          providerCanBeServedInPrescribedManner := True
          servedInPrescribedManner := False
          courtOrdersAlternativeService := False
          alternativeServiceFormSpecifiedByCourt := False }
        courtSatisfiedPrescribedServiceCannotBeEffected := False
        alternativeServiceEffected := False } := by
  simp [Section5BDirectionServed, Section5BDirectionServiceCompliant]

/-- A merely issued but unserved direction cannot start the five-day clock. -/
example (f : Section5BServiceLinkedResponse)
    (hNoService : ¬ Section5BDirectionServed f.serviceCompletion) :
    ¬ Section5BServiceLinkedDefaultResponseCompliant f := by
  intro h
  exact hNoService h.1

/-- An alternative service route requires the court's inability-to-serve
satisfaction, specified form and actual service before the clock starts. -/
example (f : Section5BDirectionServiceCompletion)
    (h : Section5BDirectionServed f)
    (hNotPrescribed : ¬ f.directionService.servedInPrescribedManner) :
    f.courtSatisfiedPrescribedServiceCannotBeEffected ∧
      f.directionService.courtOrdersAlternativeService ∧
      f.directionService.alternativeServiceFormSpecifiedByCourt ∧
      f.alternativeServiceEffected := by
  rcases h with ⟨_, _, directOrAlternative⟩
  rcases directOrAlternative with direct | alternative
  · exact False.elim (hNotPrescribed direct.2)
  · exact ⟨alternative.2.1, alternative.2.2.1,
      alternative.2.2.2.1, alternative.2.2.2.2⟩

/-- The prescribed affidavit/manner gateway applies to both extension and
cancellation applications, not merely to the court's later decision. -/
example (f : Section5BServiceLinkedResponse)
    (hNoPrescribedApplication :
      ¬ f.providerApplicationMadeInPrescribedMannerByAffidavitInPrescribedForm) :
    ¬ Section5BServiceLinkedExtensionPermitted f ∧
      ¬ Section5BServiceLinkedCancellationPermitted f := by
  constructor
  · intro h
    exact hNoPrescribedApplication h.2.1
  · intro h
    exact hNoPrescribedApplication h.2.1

end DomesticViolenceAct
