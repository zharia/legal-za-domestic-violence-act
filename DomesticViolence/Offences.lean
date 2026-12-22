import DomesticViolence.ProceedingsAndCosts

namespace DomesticViolenceAct

/-- Section 17(1) offence classes, retaining the distinct statutory
incorporation points. -/
inductive Section17Subsection1Offence
  | contraventionOfSection7OrderTerm
  | identityRevealingPublicationUnderSection11_2_a
  | failureToComplyWithSection11_2_bDirection
  | wilfullyFalseMaterialStatementInAffidavitOrDeclaration
  deriving DecidableEq, Repr

structure Section17Subsection1Facts where
  offence : Section17Subsection1Offence
  contravenesSection7ProhibitionConditionObligationOrOrder : Prop
  publicationMayIdentifyParty : Prop
  publicationOccurs : Prop
  courtDirectionUnderSection11_2_bIssued : Prop
  failsToComplyWithCourtPublicationDirection : Prop
  affidavitMadeUnderSection8_4_a : Prop
  declarationRelatingToAnyApplicationUnderAct : Prop
  statementFalseInMaterialRespect : Prop
  statementMadeWilfully : Prop

/-- Section 17(1) offence elements are kept separate. Paragraphs (a)-(c)
incorporate their respective statutory contraventions; paragraph (d) alone
expressly adds the cumulative material-falsity and wilfulness requirements.
This does not determine any common-law fault requirement that may apply. -/
def Section17Subsection1OffenceCommitted
    (f : Section17Subsection1Facts) : Prop :=
  match f.offence with
  | .contraventionOfSection7OrderTerm =>
      f.contravenesSection7ProhibitionConditionObligationOrOrder
  | .identityRevealingPublicationUnderSection11_2_a =>
      f.publicationMayIdentifyParty ∧ f.publicationOccurs
  | .failureToComplyWithSection11_2_bDirection =>
      f.courtDirectionUnderSection11_2_bIssued ∧
        f.failsToComplyWithCourtPublicationDirection
  | .wilfullyFalseMaterialStatementInAffidavitOrDeclaration =>
      (f.affidavitMadeUnderSection8_4_a ∨
        f.declarationRelatingToAnyApplicationUnderAct) ∧
        f.statementFalseInMaterialRespect ∧ f.statementMadeWilfully

/-- The false-statement document route and fault/materiality elements,
separated as a reusable proof surface for the amended s 17(1)(d). -/
structure Section17FalseStatementFacts where
  affidavitUnderSection8_4_a : Prop
  declarationRelatingToAnyApplicationUnderAct : Prop
  falseInMaterialRespect : Prop
  madeWilfully : Prop

def Section17FalseStatementOffenceCommitted
    (f : Section17FalseStatementFacts) : Prop :=
  (f.affidavitUnderSection8_4_a ∨
    f.declarationRelatingToAnyApplicationUnderAct) ∧
    f.falseInMaterialRespect ∧ f.madeWilfully

/-- Section 17(2): the section 5A(3) witness offence. -/
def Section17WitnessOffence (f : Section5AWitnessDutyFacts) : Prop :=
  Section5AWitnessOffence f

/-- Section 17(3): the four alternative section 5B(11) provider/employee
offence routes. -/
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

/-- Section 17(4): the s 2B(4) offence is failure to comply with the
adult-reporting duty, not mere failure to report outside its trigger. -/
structure Section17AdultReportingOffenceFacts where
  section2BTriggerApplies : Prop
  reportOmitted : Prop

def Section17AdultReportingOffenceCommitted
    (f : Section17AdultReportingOffenceFacts) : Prop :=
  f.section2BTriggerApplies ∧ f.reportOmitted

/-- Section 19(2)(c): a regulation offence exists only if the regulation
itself provides that contravention/non-compliance is an offence. -/
structure Section19RegulationOffenceFacts where
  regulationExpresslyCreatesOffence : Prop
  personContravenesProvisionOrFailsToComply : Prop

def Section19RegulationOffenceCommitted
    (f : Section19RegulationOffenceFacts) : Prop :=
  f.regulationExpresslyCreatesOffence ∧
    f.personContravenesProvisionOrFailsToComply

/-- Section 17(1) penalty bands: first and subsequent convictions differ
for s 17(1)(a) and paragraphs (b)-(d). -/
inductive Section17ConvictionHistory
  | firstConviction
  | secondOrSubsequentConviction
  deriving DecidableEq, Repr

structure Section17PenaltyMaximum where
  imprisonmentMonths : Nat
  fineMayBeImposed : Bool
  imprisonmentMayBeImposed : Bool
  bothFineAndImprisonmentMayBeImposed : Bool
  deriving DecidableEq, Repr

def Section17_1_aPenalty :
    Section17ConvictionHistory → Section17PenaltyMaximum
  | .firstConviction => ⟨60,true,true,true⟩
  | .secondOrSubsequentConviction => ⟨120,true,true,false⟩

def Section17_1_b_to_dPenalty :
    Section17ConvictionHistory → Section17PenaltyMaximum
  | .firstConviction => ⟨24,true,true,true⟩
  | .secondOrSubsequentConviction => ⟨48,true,true,true⟩

def Section17_2Penalty : Section17PenaltyMaximum := ⟨6,true,true,true⟩

/-- Section 17(3) applies the same underlying s 5B(11)(a)-(d) offence
routes to either a provider or its employee, but prescribes different
sentencing consequences for the two actor classes. An absent numeric cap
means that this subsection states no maximum for that component; it does not
assert that the fine is unlimited. -/
structure Section17ECSPPenalty where
  fineMaximumRand : Option Nat
  imprisonmentMaximumMonths : Option Nat
  fineMayBeImposed : Bool
  imprisonmentMayBeImposed : Bool
  bothFineAndImprisonmentMayBeImposed : Bool
  deriving DecidableEq, Repr

def Section17_3PenaltyForActor :
    Section17ECSPActor → Section17ECSPPenalty
  | .serviceProvider => ⟨some 10000, none, true, false, false⟩
  | .employee => ⟨none, some 6, true, true, true⟩

def Section17_3ProviderFineMaximumRand : Nat :=
  (Section17_3PenaltyForActor .serviceProvider).fineMaximumRand.getD 0

def Section17_3EmployeePenalty : Section17PenaltyMaximum :=
  ⟨(Section17_3PenaltyForActor .employee).imprisonmentMaximumMonths.getD 0,
    (Section17_3PenaltyForActor .employee).fineMayBeImposed,
    (Section17_3PenaltyForActor .employee).imprisonmentMayBeImposed,
    (Section17_3PenaltyForActor .employee).bothFineAndImprisonmentMayBeImposed⟩

def Section17_4Penalty : Section17PenaltyMaximum := ⟨3,true,true,true⟩

/-- Section 19(2)(c) regulation-offence ceiling. -/
def Section19RegulationOffencePenalty : Section17PenaltyMaximum :=
  ⟨12,true,true,false⟩

/-- Section 19(2): regulation-making constraints include prior parliamentary
submission and, where state expenditure may result, consultation with the
Cabinet member responsible for finance. -/
structure Section19RegulationMakingFacts where
  regulationMade : Prop
  submittedToParliamentBeforeGazettePublication : Prop
  mayResultInStateExpenditure : Prop
  financeCabinetMemberConsulted : Prop

def Section19RegulationMakingCompliant
    (f : Section19RegulationMakingFacts) : Prop :=
  f.regulationMade →
    (f.submittedToParliamentBeforeGazettePublication ∧
      (f.mayResultInStateExpenditure →
        f.financeCabinetMemberConsulted))

/-- Section 21(2): legacy applications, proceedings and interdicts are
deemed to continue under the Domestic Violence Act. -/
structure Section21SavingsFacts where
  applicationUnderPreventionOfFamilyViolenceAct : Prop
  proceedingsUnderPreventionOfFamilyViolenceAct : Prop
  interdictUnderPreventionOfFamilyViolenceAct : Prop
  treatedAsUnderDomesticViolenceAct : Prop

def Section21SavingsApplies (f : Section21SavingsFacts) : Prop :=
  (f.applicationUnderPreventionOfFamilyViolenceAct ∨
    f.proceedingsUnderPreventionOfFamilyViolenceAct ∨
    f.interdictUnderPreventionOfFamilyViolenceAct) →
      f.treatedAsUnderDomesticViolenceAct

end DomesticViolenceAct
