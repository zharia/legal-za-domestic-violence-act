import DomesticViolence.ProceedingsAndCosts
import DomesticViolence.Reporting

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

/-! ## Section 17(3) — enacted cross-reference anomaly

Act 14 of 2021 s 22, as printed in GG 45824 at p. 56, refers to
offences in s 5B(1)(a)-(d). Those paragraphs are not the four offence
paragraphs: s 5B(11)(a)-(d) creates the four provider/employee offences.
The model records both locators and does not silently substitute one for
the other. Whether the s 17(3) penalty clause legally reaches the s 5B(11)
offences is an unresolved interpretation/correction issue (U-077). -/

inductive Section17ECSPEnactedReference
  | section5B_1_a
  | section5B_1_b
  | section5B_1_c
  | section5B_1_d
  deriving DecidableEq, Repr

inductive Section5BProviderOffenceReference
  | section5B_11_a
  | section5B_11_b
  | section5B_11_c
  | section5B_11_d
  deriving DecidableEq, Repr

def section17_3EnactedCrossReferences :
    List Section17ECSPEnactedReference :=
  [.section5B_1_a, .section5B_1_b, .section5B_1_c, .section5B_1_d]

def section5BProviderOffenceReferences :
    List Section5BProviderOffenceReference :=
  [.section5B_11_a, .section5B_11_b, .section5B_11_c, .section5B_11_d]

theorem section17_3_enacted_reference_is_section5B_1 :
    section17_3EnactedCrossReferences =
      [.section5B_1_a, .section5B_1_b, .section5B_1_c, .section5B_1_d] := rfl

theorem section5B_provider_offences_are_section5B_11 :
    section5BProviderOffenceReferences =
      [.section5B_11_a, .section5B_11_b, .section5B_11_c, .section5B_11_d] := rfl

theorem section17_3_enacted_reference_has_four_paragraphs :
    section17_3EnactedCrossReferences.length = 4 := by
  decide

theorem section5B_provider_offence_reference_has_four_paragraphs :
    section5BProviderOffenceReferences.length = 4 := by
  decide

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

/-- Section 17(4) applies the penalty to the actual s 2B failure
predicate. Reusing the complete s 2B facts prevents the penalty interface
from weakening the statutory adult, residual-route, epistemic-trigger and
failure-to-report conditions into two disconnected Boolean inputs. -/
structure Section17AdultReportingOffenceFacts where
  reportingFacts : Section2BReportFacts

def Section17AdultReportingOffenceCommitted
    (f : Section17AdultReportingOffenceFacts) : Prop :=
  Section2BFailureOffence f.reportingFacts

def Section17AdultReportingOffenceFacts.fromSection2B
    (f : Section2BReportFacts) : Section17AdultReportingOffenceFacts :=
  ⟨f⟩

theorem section17_4_offence_projects_to_section2b_failure
    (f : Section17AdultReportingOffenceFacts)
    (h : Section17AdultReportingOffenceCommitted f) :
    Section2BFailureOffence f.reportingFacts := h

theorem section17_4_offence_is_exact_section2b_failure
    (f : Section17AdultReportingOffenceFacts) :
    Section17AdultReportingOffenceCommitted f =
      Section2BFailureOffence f.reportingFacts := rfl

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



/-! ## Section 17(1)(d) — version-sensitive document routes

The 2021 replacement was effective from 14 April 2023 and confined the
document route to an affidavit under s 8(4)(a). Act 15 of 2023 s 19 added
the declaration relating to any application under the Act, effective on
publication on 3 April 2024. This temporal interface deliberately starts
at the 2021 replacement; it does not purport to restate the original
pre-14-April-2023 paragraph. -/

structure Section17EffectiveDate where
  year : Nat
  month : Nat
  day : Nat
  deriving DecidableEq, Repr

def LegalDateBefore (left right : Section17EffectiveDate) : Prop :=
  left.year < right.year ∨
    (left.year = right.year ∧ left.month < right.month) ∨
    (left.year = right.year ∧ left.month = right.month ∧ left.day < right.day)

def LegalDateOnOrAfter (date boundary : Section17EffectiveDate) : Prop :=
  ¬ LegalDateBefore date boundary



/-! ## Section 17 — original and amended offence/penalty versions

Act 14 of 2021 s 22 substituted s 17 in full, effective 14 April 2023.
The original s 17(1)(a) penalty was up to five years' imprisonment or a
fine or both; paragraphs (b)-(d) carried up to two years or a fine or both,
without a first/repeat distinction. The replacement introduced graduated
first and subsequent conviction bands and inserted subsections (2)-(4).
Act 15 of 2023 s 19 later added the declaration route to paragraph (1)(d),
effective 3 April 2024. -/

structure Section17OriginalFalseStatementFacts where
  conductDate : Section17EffectiveDate
  affidavitUnderSection8_4_a : Prop
  declarationRelatingToAnyActApplication : Prop
  falseInMaterialRespect : Prop
  madeWilfully : Prop

def Section17OriginalFalseStatementOffenceCommitted
    (f : Section17OriginalFalseStatementFacts) : Prop :=
  LegalDateBefore f.conductDate ⟨2023,4,14⟩ ∧
    f.affidavitUnderSection8_4_a ∧
    f.falseInMaterialRespect ∧ f.madeWilfully

inductive Section17OffenceParagraph
  | paragraphA
  | paragraphB
  | paragraphC
  | paragraphD
  deriving DecidableEq, Repr

def Section17OriginalPenaltyForParagraph
    (paragraph : Section17OffenceParagraph) : Section17PenaltyMaximum :=
  match paragraph with
  | .paragraphA => ⟨60,true,true,true⟩
  | .paragraphB | .paragraphC | .paragraphD => ⟨24,true,true,true⟩

def Section17AmendedPenaltyForParagraph
    (paragraph : Section17OffenceParagraph)
    (history : Section17ConvictionHistory) : Section17PenaltyMaximum :=
  match paragraph with
  | .paragraphA => Section17_1_aPenalty history
  | .paragraphB | .paragraphC | .paragraphD =>
      Section17_1_b_to_dPenalty history

structure Section17VersionedPenaltyFacts where
  offenceDate : Section17EffectiveDate
  paragraph : Section17OffenceParagraph
  convictionHistory : Section17ConvictionHistory
  penalty : Section17PenaltyMaximum

def Section17PenaltyMatches
    (actual expected : Section17PenaltyMaximum) : Prop :=
  actual.imprisonmentMonths = expected.imprisonmentMonths ∧
  actual.fineMayBeImposed = expected.fineMayBeImposed ∧
  actual.imprisonmentMayBeImposed = expected.imprisonmentMayBeImposed ∧
  actual.bothFineAndImprisonmentMayBeImposed =
    expected.bothFineAndImprisonmentMayBeImposed

def Section17VersionedPenaltyAllowed
    (f : Section17VersionedPenaltyFacts) : Prop :=
  (LegalDateBefore f.offenceDate ⟨2023,4,14⟩ ∧
    Section17PenaltyMatches f.penalty
      (Section17OriginalPenaltyForParagraph f.paragraph)) ∨
  (¬ LegalDateBefore f.offenceDate ⟨2023,4,14⟩ ∧
    Section17PenaltyMatches f.penalty
      (Section17AmendedPenaltyForParagraph f.paragraph f.convictionHistory))

def Section17Subsections2to4Applicable
    (date : Section17EffectiveDate) : Prop :=
  ¬ LegalDateBefore date ⟨2023,4,14⟩

theorem section17_original_false_statement_affidavit_route
    (f : Section17OriginalFalseStatementFacts)
    (hDate : f.conductDate = ⟨2023,4,13⟩)
    (hAffidavit : f.affidavitUnderSection8_4_a)
    (hFalse : f.falseInMaterialRespect)
    (hWilful : f.madeWilfully) :
    Section17OriginalFalseStatementOffenceCommitted f := by
  have hBefore : LegalDateBefore f.conductDate ⟨2023,4,14⟩ := by
    unfold LegalDateBefore
    rw [hDate]
    decide
  exact ⟨hBefore, hAffidavit, hFalse, hWilful⟩

theorem section17_original_false_statement_rejects_declaration_only
    (f : Section17OriginalFalseStatementFacts)
    (hNoAffidavit : ¬ f.affidavitUnderSection8_4_a) :
    ¬ Section17OriginalFalseStatementOffenceCommitted f := by
  intro h
  exact hNoAffidavit h.2.1

theorem section17_amended_subsections_2_to_4_not_backdated
    (date : Section17EffectiveDate)
    (hDate : date = ⟨2023,4,13⟩) :
    ¬ Section17Subsections2to4Applicable date := by
  unfold Section17Subsections2to4Applicable LegalDateBefore
  rw [hDate]
  decide

theorem section17_amended_subsections_2_to_4_applicable
    (date : Section17EffectiveDate)
    (hDate : date = ⟨2023,4,14⟩) :
    Section17Subsections2to4Applicable date := by
  unfold Section17Subsections2to4Applicable LegalDateBefore
  rw [hDate]
  decide
structure Section17FalseStatementVersionedFacts where
  conductDate : Section17EffectiveDate
  affidavitUnderSection8_4_a : Prop
  declarationRelatingToAnyActApplication : Prop
  falseInMaterialRespect : Prop
  madeWilfully : Prop

def Section17FalseStatementVersionedOffenceCommitted
    (f : Section17FalseStatementVersionedFacts) : Prop :=
  LegalDateOnOrAfter f.conductDate ⟨2023,4,14⟩ ∧
    (f.affidavitUnderSection8_4_a ∨
      (LegalDateOnOrAfter f.conductDate ⟨2024,4,3⟩ ∧
        f.declarationRelatingToAnyActApplication)) ∧
    f.falseInMaterialRespect ∧ f.madeWilfully

theorem section17_1_d_act14_version_affidavit_route
    (f : Section17FalseStatementVersionedFacts)
    (hDate : f.conductDate = ⟨2023,4,14⟩)
    (hAffidavit : f.affidavitUnderSection8_4_a)
    (hFalse : f.falseInMaterialRespect)
    (hWilful : f.madeWilfully) :
    Section17FalseStatementVersionedOffenceCommitted f := by
  have hStart : LegalDateOnOrAfter f.conductDate ⟨2023,4,14⟩ := by
    unfold LegalDateOnOrAfter LegalDateBefore
    rw [hDate]
    decide
  exact ⟨hStart, Or.inl hAffidavit, hFalse, hWilful⟩

theorem section17_1_d_declaration_not_backdated_before_act15
    (f : Section17FalseStatementVersionedFacts)
    (hDate : f.conductDate = ⟨2024,4,2⟩)
    (hNoAffidavit : ¬ f.affidavitUnderSection8_4_a) :
    ¬ Section17FalseStatementVersionedOffenceCommitted f := by
  have hNotAct15 : ¬ LegalDateOnOrAfter f.conductDate ⟨2024,4,3⟩ := by
    unfold LegalDateOnOrAfter LegalDateBefore
    rw [hDate]
    decide
  intro h
  rcases h.2.1 with hAffidavit | hDeclarationDate
  · exact hNoAffidavit hAffidavit
  · exact hNotAct15 hDeclarationDate.1

theorem section17_1_d_act15_declaration_route
    (f : Section17FalseStatementVersionedFacts)
    (hDate : f.conductDate = ⟨2024,4,3⟩)
    (hDeclaration : f.declarationRelatingToAnyActApplication)
    (hFalse : f.falseInMaterialRespect)
    (hWilful : f.madeWilfully) :
    Section17FalseStatementVersionedOffenceCommitted f := by
  have hStart : LegalDateOnOrAfter f.conductDate ⟨2023,4,14⟩ := by
    unfold LegalDateOnOrAfter LegalDateBefore
    rw [hDate]
    decide
  have hAct15 : LegalDateOnOrAfter f.conductDate ⟨2024,4,3⟩ := by
    unfold LegalDateOnOrAfter LegalDateBefore
    rw [hDate]
    decide
  exact ⟨hStart, Or.inr ⟨hAct15, hDeclaration⟩, hFalse, hWilful⟩

theorem section17_1_d_temporal_model_does_not_restate_pre_act14_version
    (f : Section17FalseStatementVersionedFacts)
    (hDate : f.conductDate = ⟨2023,4,13⟩) :
    ¬ Section17FalseStatementVersionedOffenceCommitted f := by
  have hNotStart : ¬ LegalDateOnOrAfter f.conductDate ⟨2023,4,14⟩ := by
    unfold LegalDateOnOrAfter LegalDateBefore
    rw [hDate]
    decide
  intro h
  exact hNotStart h.1

end DomesticViolenceAct
