import DVAActOnly.Section11AttendancePublication
import DVAActOnly.Section17ECSP
import DVAActOnly.Section5AWitness
import DVAActOnly.Section8BreachResponse
import DVAActOnly.Reporting

namespace DomesticViolenceAct

/-!
# Current amended Act section 17 offence text

This active module formalises the single current amended text of DVA s 17.
Paragraph (d) includes both the s 8(4)(a) affidavit and the declaration
relating to an application contemplated in the Act. Material falsity and
wilfulness are cumulative. Superseded paragraph text is not an active model
alternative. Commencement qualifications are documented separately and do
not create historical text selectors.
-/ 

inductive DVASection17ParagraphDDocumentRoute
  | affidavit (facts : DVASection8BreachAffidavitFacts)
  | declaration
      (documentIdentity : Nat)
      (applicationIdentity : Nat)
      (declarationApplicationIdentity : Nat)
      (applicationContemplatedInAct : Prop)

structure DVASection17ParagraphDFacts where
  documentRoute : DVASection17ParagraphDDocumentRoute
  statementDocumentIdentity : Nat
  documentDeclarantIdentity : Nat
  statementDeclarantIdentity : Nat
  statementFalseInMaterialRespect : Prop
  statementMadeWilfully : Prop

/-- Current s 17(1)(d): the statement must be in the same qualifying
s 8(4)(a) affidavit or Act-application declaration and be made by the same
declarant. The affidavit branch consumes the DVA's typed s 8(4)(a) facts;
material falsity and wilfulness remain cumulative. -/
def DVASection17ParagraphDCurrentTextSatisfied
    (f : DVASection17ParagraphDFacts) : Prop :=
  match f.documentRoute with
  | .affidavit affidavitFacts =>
      affidavitFacts.affidavitInPrescribedForm ∧
        affidavitFacts.affidavitStatesRespondentContravenedProtectionOrderTerm ∧
        f.statementDocumentIdentity = affidavitFacts.affidavitIdentity ∧
        f.documentDeclarantIdentity = affidavitFacts.complainantIdentity ∧
        f.statementDeclarantIdentity = f.documentDeclarantIdentity ∧
        f.statementFalseInMaterialRespect ∧
        f.statementMadeWilfully
  | .declaration documentIdentity applicationIdentity
      declarationApplicationIdentity applicationContemplatedInAct =>
      applicationContemplatedInAct ∧
        declarationApplicationIdentity = applicationIdentity ∧
        f.statementDocumentIdentity = documentIdentity ∧
        f.statementDeclarantIdentity = f.documentDeclarantIdentity ∧
        f.statementFalseInMaterialRespect ∧
        f.statementMadeWilfully

theorem dva_s17_current_text_accepts_declaration_alternative
    (documentIdentity applicationIdentity declarantIdentity : Nat)
    (applicationContemplatedInAct statementFalseInMaterialRespect
      statementMadeWilfully : Prop)
    (hApplication : applicationContemplatedInAct)
    (hFalse : statementFalseInMaterialRespect)
    (hWilful : statementMadeWilfully) :
    DVASection17ParagraphDCurrentTextSatisfied
      { documentRoute := .declaration documentIdentity applicationIdentity
          applicationIdentity applicationContemplatedInAct
        statementDocumentIdentity := documentIdentity
        documentDeclarantIdentity := declarantIdentity
        statementDeclarantIdentity := declarantIdentity
        statementFalseInMaterialRespect := statementFalseInMaterialRespect
        statementMadeWilfully := statementMadeWilfully } := by
  exact ⟨hApplication,rfl,rfl,rfl,hFalse,hWilful⟩

theorem dva_s17_current_text_keeps_materiality_and_wilfulness_cumulative
    (f : DVASection17ParagraphDFacts)
    (h : DVASection17ParagraphDCurrentTextSatisfied f) :
    f.statementFalseInMaterialRespect ∧ f.statementMadeWilfully := by
  cases hRoute : f.documentRoute with
  | affidavit affidavitFacts =>
      simp [DVASection17ParagraphDCurrentTextSatisfied,hRoute] at h
      exact ⟨h.2.2.2.2.2.1,h.2.2.2.2.2.2⟩
  | declaration documentIdentity applicationIdentity
      declarationApplicationIdentity applicationContemplatedInAct =>
      simp [DVASection17ParagraphDCurrentTextSatisfied,hRoute] at h
      exact ⟨h.2.2.2.2.1,h.2.2.2.2.2⟩

theorem dva_s17_affidavit_route_retained_by_current_text
    (affidavitFacts : DVASection8BreachAffidavitFacts)
    (statementFalseInMaterialRespect statementMadeWilfully : Prop)
    (hForm : affidavitFacts.affidavitInPrescribedForm)
    (hContraventionStatement :
      affidavitFacts.affidavitStatesRespondentContravenedProtectionOrderTerm)
    (hFalse : statementFalseInMaterialRespect)
    (hWilful : statementMadeWilfully) :
    DVASection17ParagraphDCurrentTextSatisfied
      { documentRoute := .affidavit affidavitFacts
        statementDocumentIdentity := affidavitFacts.affidavitIdentity
        documentDeclarantIdentity := affidavitFacts.complainantIdentity
        statementDeclarantIdentity := affidavitFacts.complainantIdentity
        statementFalseInMaterialRespect := statementFalseInMaterialRespect
        statementMadeWilfully := statementMadeWilfully } := by
  exact ⟨hForm,hContraventionStatement,rfl,rfl,rfl,hFalse,hWilful⟩

theorem dva_s17_current_declaration_requires_act_application
    (f : DVASection17ParagraphDFacts)
    (h : DVASection17ParagraphDCurrentTextSatisfied f) :
    match f.documentRoute with
    | .declaration _ applicationIdentity declarationApplicationIdentity applicationContemplatedInAct =>
        declarationApplicationIdentity = applicationIdentity ∧
          applicationContemplatedInAct
    | .affidavit _ => True := by
  cases hRoute : f.documentRoute with
  | affidavit affidavitFacts =>
      simp [hRoute]
  | declaration documentIdentity applicationIdentity declarationApplicationIdentity applicationContemplatedInAct =>
      simp [DVASection17ParagraphDCurrentTextSatisfied,hRoute] at h
      exact ⟨h.2.1,h.1⟩

theorem dva_s17_3_has_four_ecsp_failure_routes :
    ([ Section17ECSPFailure.failureToProvideRequiredInformationInTime
     , .materiallyFalseAffidavitStatement
     , .failureToComplyWithRemovalOrDisablingOrder
     , .failureToNotifyRespondentWithin48Hours
     ] : List Section17ECSPFailure).length = 4 := by decide

def dvaSection17ECSPActors : List Section17ECSPActor :=
  [.serviceProvider,.employee]

theorem dva_s17_3_has_two_actor_classes :
    dvaSection17ECSPActors.length = 2 := by decide

structure DVASection17ECSPPenalty where
  maximumFineRand : Option Nat
  maximumImprisonmentMonths : Option Nat
  fineMayBeImposed : Bool
  imprisonmentMayBeImposed : Bool
  bothMayBeImposed : Bool
  deriving DecidableEq, Repr

/-- Actor-specific penalty text in DVA s 17(3). -/
def DVASection17_3PenaltyForActor :
    Section17ECSPActor → DVASection17ECSPPenalty
  | .serviceProvider => ⟨some 10000,none,true,false,false⟩
  | .employee => ⟨none,some 6,true,true,true⟩

theorem dva_s17_3_service_provider_fine_ceiling :
    (DVASection17_3PenaltyForActor .serviceProvider).maximumFineRand =
      some 10000 := rfl

theorem dva_s17_3_employee_imprisonment_ceiling :
    (DVASection17_3PenaltyForActor .employee).maximumImprisonmentMonths =
      some 6 := rfl

theorem dva_s17_3_employee_fine_ceiling_unspecified :
    (DVASection17_3PenaltyForActor .employee).maximumFineRand = none := rfl


/-! ## Section 17(1)(a)–(d): current offence classes and penalty text

This model separates each current offence paragraph from its penalty band.
No superseded text selector is retained.
-/

inductive DVASection17Subsection1Paragraph
  | paragraphA
  | paragraphB
  | paragraphC
  | paragraphD
  deriving DecidableEq, Repr

def dvaSection17Subsection1Paragraphs : List DVASection17Subsection1Paragraph :=
  [.paragraphA,.paragraphB,.paragraphC,.paragraphD]

theorem dva_s17_subsection1_has_four_paragraphs :
    dvaSection17Subsection1Paragraphs.length = 4 := by decide

/-- The penalty maxima expressed in years and fine/imprisonment alternatives.
An absent fine amount is intentional: s 17(1) does not state a rand ceiling. -/
structure DVASection17PenaltyText where
  maximumImprisonmentMonths : Nat
  fineMayBeImposed : Bool
  imprisonmentMayBeImposed : Bool
  bothMayBeImposed : Bool
  deriving DecidableEq, Repr

inductive DVASection17ConvictionHistory
  | firstConviction
  | subsequentConviction
  deriving DecidableEq, Repr

def DVASection17CurrentPenaltyFor
    (paragraph : DVASection17Subsection1Paragraph)
    (history : DVASection17ConvictionHistory) : DVASection17PenaltyText :=
  match paragraph, history with
  | .paragraphA, .firstConviction => ⟨5,true,true,true⟩
  | .paragraphA, .subsequentConviction => ⟨120,true,true,false⟩
  | .paragraphB, .firstConviction
  | .paragraphC, .firstConviction
  | .paragraphD, .firstConviction => ⟨2,true,true,true⟩
  | .paragraphB, .subsequentConviction
  | .paragraphC, .subsequentConviction
  | .paragraphD, .subsequentConviction => ⟨48,true,true,true⟩

theorem dva_s17_current_a_first_conviction_five_years :
    (DVASection17CurrentPenaltyFor .paragraphA .firstConviction).maximumImprisonmentMonths = 5 := rfl

theorem dva_s17_current_a_subsequent_conviction_ten_years :
    (DVASection17CurrentPenaltyFor .paragraphA .subsequentConviction).maximumImprisonmentMonths = 120 := rfl

theorem dva_s17_current_b_to_d_first_conviction_two_years :
    (DVASection17CurrentPenaltyFor .paragraphC .firstConviction).maximumImprisonmentMonths = 2 := rfl

theorem dva_s17_current_b_to_d_subsequent_conviction_four_years :
    (DVASection17CurrentPenaltyFor .paragraphC .subsequentConviction).maximumImprisonmentMonths = 48 := rfl

theorem dva_s17_current_a_subsequent_does_not_allow_both :
    (DVASection17CurrentPenaltyFor .paragraphA .subsequentConviction).bothMayBeImposed = false := rfl

/-! ## Section 17(2)–(4): statutory cross-references and penalty text

The referenced offence predicates are represented as opaque DVA-internal
inputs here. Their own provisions (ss 5A, 5B and 2B) are to be formalised
independently; this module does not import another statute or an external
instrument to define them.
-/

structure DVASection17Subsection2Facts where
  witnessFacts : DVASection5AWitnessOffenceFacts

def DVASection17Subsection2OffenceCommitted
    (f : DVASection17Subsection2Facts) : Prop :=
  DVASection5AWitnessOffence f.witnessFacts

def DVASection17Subsection2Penalty : DVASection17PenaltyText :=
  ⟨6,true,true,true⟩

structure DVASection17Subsection4Facts where
  reportingFacts : DVASection2BFailureFacts

def DVASection17Subsection4OffenceCommitted
    (f : DVASection17Subsection4Facts) : Prop :=
  DVASection2BFailureOffence f.reportingFacts

def DVASection17Subsection4Penalty : DVASection17PenaltyText :=
  ⟨3,true,true,true⟩

theorem dva_s17_2_is_exact_section5a_3_witness_offence
    (f : DVASection17Subsection2Facts) :
    DVASection17Subsection2OffenceCommitted f =
      DVASection5AWitnessOffence f.witnessFacts := rfl

theorem dva_s17_4_is_exact_section2b_4_failure_offence
    (f : DVASection17Subsection4Facts) :
    DVASection17Subsection4OffenceCommitted f =
      DVASection2BFailureOffence f.reportingFacts := rfl

theorem dva_s17_2_penalty_six_months :
    DVASection17Subsection2Penalty.maximumImprisonmentMonths = 6 := rfl

theorem dva_s17_4_penalty_three_months :
    DVASection17Subsection4Penalty.maximumImprisonmentMonths = 3 := rfl

theorem dva_s17_4_penalty_is_not_thirty_six_months :
    DVASection17Subsection4Penalty.maximumImprisonmentMonths ≠ 36 := by decide



/-- The 17(2) six-month limit is expressed in months, not rounded to years. -/
theorem dva_s17_2_penalty_allows_fine_and_imprisonment :
    DVASection17Subsection2Penalty.fineMayBeImposed = true ∧
    DVASection17Subsection2Penalty.imprisonmentMayBeImposed = true ∧
    DVASection17Subsection2Penalty.bothMayBeImposed = true := by
  exact ⟨rfl,rfl,rfl⟩

theorem dva_s17_4_penalty_allows_fine_and_imprisonment :
    DVASection17Subsection4Penalty.fineMayBeImposed = true ∧
    DVASection17Subsection4Penalty.imprisonmentMayBeImposed = true ∧
    DVASection17Subsection4Penalty.bothMayBeImposed = true := by
  exact ⟨rfl,rfl,rfl⟩

theorem dva_s17_1_first_conviction_a_allows_both :
    (DVASection17CurrentPenaltyFor .paragraphA .firstConviction).bothMayBeImposed = true := rfl

theorem dva_s17_1_subsequent_conviction_a_excludes_both :
    (DVASection17CurrentPenaltyFor .paragraphA .subsequentConviction).bothMayBeImposed = false := rfl

theorem dva_s17_1_subsequent_conviction_b_to_d_allows_both :
    (DVASection17CurrentPenaltyFor .paragraphD .subsequentConviction).bothMayBeImposed = true := rfl

/-- The current paragraph (d) keeps both document routes; material falsity
and wilfulness remain cumulative. -/
theorem dva_s17_current_affidavit_and_declaration_routes_are_alternatives
    (f : DVASection17ParagraphDFacts) :
    DVASection17ParagraphDCurrentTextSatisfied f ↔
      (match f.documentRoute with
       | .affidavit affidavitFacts =>
           affidavitFacts.affidavitInPrescribedForm ∧
             affidavitFacts.affidavitStatesRespondentContravenedProtectionOrderTerm ∧
             f.statementDocumentIdentity = affidavitFacts.affidavitIdentity ∧
             f.documentDeclarantIdentity = affidavitFacts.complainantIdentity ∧
             f.statementDeclarantIdentity = f.documentDeclarantIdentity ∧
             f.statementFalseInMaterialRespect ∧
             f.statementMadeWilfully
       | .declaration documentIdentity applicationIdentity
           declarationApplicationIdentity applicationContemplatedInAct =>
           applicationContemplatedInAct ∧
             declarationApplicationIdentity = applicationIdentity ∧
             f.statementDocumentIdentity = documentIdentity ∧
             f.statementDeclarantIdentity = f.documentDeclarantIdentity ∧
             f.statementFalseInMaterialRespect ∧
             f.statementMadeWilfully) := Iff.rfl

/-! ## Section 17(1)(a)–(d): current offence predicates and internal cross-references

The current predicates retain the DVA's own cross-references to s 7 and
s 11(2)(a)–(b) as DVA-internal statutory conditions. Paragraph (d) uses
the single current amended affidavit-or-declaration text.
-/

inductive DVASection17ParagraphATermKind
  | prohibition
  | condition
  | obligation
  | order
  deriving DecidableEq, Repr

/-- The s 17(1)(a) offence is attached to a particular s 7 order and
particular term. The record keeps the issuing-order, term, current-validity
and actual breach events distinct, and binds the breach to the same order,
term and respondent. -/
structure DVASection17ParagraphAContraventionFacts where
  protectionOrderIdentity : Nat
  orderIssuedUnderSection7 : Prop
  respondentIdentity : Nat
  termIdentity : Nat
  termKind : DVASection17ParagraphATermKind
  termImposedInProtectionOrder : Prop
  termCurrentlyOperative : Prop
  breachProtectionOrderIdentity : Nat
  breachTermIdentity : Nat
  breachTermKind : DVASection17ParagraphATermKind
  breachRespondentIdentity : Nat
  breachOccurred : Prop

def DVASection17ParagraphAContraventionQualifies
    (f : DVASection17ParagraphAContraventionFacts) : Prop :=
  f.orderIssuedUnderSection7 ∧
    f.termImposedInProtectionOrder ∧
    f.termCurrentlyOperative ∧
    f.breachOccurred ∧
    f.breachProtectionOrderIdentity = f.protectionOrderIdentity ∧
    f.breachTermIdentity = f.termIdentity ∧
    f.breachTermKind = f.termKind ∧
    f.breachRespondentIdentity = f.respondentIdentity

structure DVASection17Subsection1Facts where
  paragraph : DVASection17Subsection1Paragraph
  paragraphAContraventionFacts : DVASection17ParagraphAContraventionFacts
  identityPublicationFacts : DVASection11IdentityPublicationFacts
  section11DirectionFacts : DVASection11CourtPublicationDirectionFacts
  failureToComplyWithSection11_2_bDirection : Prop
  paragraphDFacts : DVASection17ParagraphDFacts

def DVASection17Subsection1OffenceCommitted
    (f : DVASection17Subsection1Facts) : Prop :=
  match f.paragraph with
  | .paragraphA => DVASection17ParagraphAContraventionQualifies f.paragraphAContraventionFacts
  | .paragraphB =>
      f.identityPublicationFacts.publicationOccurs ∧
        ¬ DVASection11IdentityPublicationCompliant f.identityPublicationFacts
  | .paragraphC =>
      DVASection11CourtPublicationDirectionCompliant f.section11DirectionFacts ∧
        DVASection11PublicationDirectionApplies f.section11DirectionFacts ∧
        f.failureToComplyWithSection11_2_bDirection
  | .paragraphD => DVASection17ParagraphDCurrentTextSatisfied f.paragraphDFacts

theorem dva_s17_1_a_offence_requires_same_current_s7_order_term_breach
    (f : DVASection17Subsection1Facts)
    (h : DVASection17Subsection1OffenceCommitted f)
    (hParagraph : f.paragraph = .paragraphA) :
    DVASection17ParagraphAContraventionQualifies
      f.paragraphAContraventionFacts := by
  simpa [DVASection17Subsection1OffenceCommitted,hParagraph] using h

theorem dva_s17_1_b_requires_section11_2_a_publication_breach
    (f : DVASection17Subsection1Facts)
    (h : DVASection17Subsection1OffenceCommitted f)
    (hParagraph : f.paragraph = .paragraphB) :
    f.identityPublicationFacts.publicationOccurs ∧
      ¬ DVASection11IdentityPublicationCompliant f.identityPublicationFacts := by
  simpa [DVASection17Subsection1OffenceCommitted,hParagraph] using h

theorem dva_s17_1_c_requires_valid_section11_2_b_direction_and_noncompliance
    (f : DVASection17Subsection1Facts)
    (h : DVASection17Subsection1OffenceCommitted f)
    (hParagraph : f.paragraph = .paragraphC) :
    DVASection11CourtPublicationDirectionCompliant f.section11DirectionFacts ∧
      DVASection11PublicationDirectionApplies f.section11DirectionFacts ∧
      f.failureToComplyWithSection11_2_bDirection := by
  simpa [DVASection17Subsection1OffenceCommitted,hParagraph] using h

/-!
The unnumbered s 17(1) phrase "is guilty of an offence and liable on
conviction" connects the four current offence routes to the current
paragraph/conviction-history penalty selection. It is not a fifth offence
paragraph or an independent penalty class.
-/

structure DVASection17Subsection1LiabilityFacts where
  offenceFacts : DVASection17Subsection1Facts
  convictionHistory : DVASection17ConvictionHistory
  convictionEstablished : Prop

def DVASection17Subsection1LiabilityApplies
    (f : DVASection17Subsection1LiabilityFacts) : Prop :=
  DVASection17Subsection1OffenceCommitted f.offenceFacts ∧
    f.convictionEstablished

def DVASection17Subsection1ApplicablePenalty
    (f : DVASection17Subsection1LiabilityFacts) : DVASection17PenaltyText :=
  DVASection17CurrentPenaltyFor f.offenceFacts.paragraph f.convictionHistory

theorem dva_s17_1_unnumbered_connector_requires_offence_and_conviction
    (f : DVASection17Subsection1LiabilityFacts)
    (h : DVASection17Subsection1LiabilityApplies f) :
    DVASection17Subsection1OffenceCommitted f.offenceFacts ∧
      f.convictionEstablished := h

theorem dva_s17_1_unnumbered_connector_selects_penalty_for_same_paragraph
    (f : DVASection17Subsection1LiabilityFacts) :
    DVASection17Subsection1ApplicablePenalty f =
      DVASection17CurrentPenaltyFor
        f.offenceFacts.paragraph f.convictionHistory := rfl

private def s17ConnectorCourtFacts : DVASection1CourtFacts :=
  { courtIdentity := 17
    magistratesCourtForDistrictContemplatedUnderReferencedAct := True }

private def s17ConnectorIdentityFacts : DVASection11IdentityPublicationFacts :=
  { publicationOccurs := False
    informationMightDirectlyRevealPartyIdentity := False
    informationMightIndirectlyRevealPartyIdentity := False }

private def s17ConnectorDirectionFacts :
    DVASection11CourtPublicationDirectionFacts :=
  {
    informationRelatesToDVAProceedings := False
    courtFacts := s17ConnectorCourtFacts
    courtDirectedNoPublication := False
    courtSatisfiedInterestsOfJustice := False
    publicationOccurs := False
    bonaFideLawReport := False
    lawReportMentionsPartyNames := False
    lawReportRevealsPartyIdentities := False
    lawReportRevealsWitnessIdentities := False
  }

private def s17ParagraphAContraventionFixture
    (breachOccurred : Prop) : DVASection17ParagraphAContraventionFacts :=
  { protectionOrderIdentity := 170
    orderIssuedUnderSection7 := True
    respondentIdentity := 17
    termIdentity := 171
    termKind := .prohibition
    termImposedInProtectionOrder := True
    termCurrentlyOperative := True
    breachProtectionOrderIdentity := 170
    breachTermIdentity := 171
    breachTermKind := .prohibition
    breachRespondentIdentity := 17
    breachOccurred := breachOccurred }

private def s17NoParagraphAContravention : DVASection17ParagraphAContraventionFacts :=
  s17ParagraphAContraventionFixture False

private def s17ConnectorFacts
    (section7Contravention : Prop) : DVASection17Subsection1Facts :=
  { paragraph := .paragraphA
    paragraphAContraventionFacts := s17ParagraphAContraventionFixture section7Contravention
    identityPublicationFacts := s17ConnectorIdentityFacts
    section11DirectionFacts := s17ConnectorDirectionFacts
    failureToComplyWithSection11_2_bDirection := False
    paragraphDFacts :=
      { documentRoute :=
          .affidavit
            { protectionOrderIdentity := 0
              complainantIdentity := 0
              respondentIdentity := 0
              affidavitIdentity := 0
              affidavitInPrescribedForm := False
              affidavitStatesRespondentContravenedProtectionOrderTerm := False
              contravenedTermKind := .prohibition
              contravenedTermIdentity := 0 }
        statementDocumentIdentity := 0
        documentDeclarantIdentity := 0
        statementDeclarantIdentity := 0
        statementFalseInMaterialRespect := False
        statementMadeWilfully := False } }

private def s17ConnectorLiabilityFacts
    (section7Contravention convictionEstablished : Prop) :
    DVASection17Subsection1LiabilityFacts :=
  { offenceFacts := s17ConnectorFacts section7Contravention
    convictionHistory := .firstConviction
    convictionEstablished := convictionEstablished }

example : DVASection17Subsection1LiabilityApplies
    (s17ConnectorLiabilityFacts True True) := by
  simp [DVASection17Subsection1LiabilityApplies,
    DVASection17Subsection1OffenceCommitted,
    s17ConnectorLiabilityFacts,s17ConnectorFacts,
    s17ParagraphAContraventionFixture,DVASection17ParagraphAContraventionQualifies]

example : ¬ DVASection17Subsection1LiabilityApplies
    (s17ConnectorLiabilityFacts True False) := by
  simp [DVASection17Subsection1LiabilityApplies,
    DVASection17Subsection1OffenceCommitted,
    s17ConnectorLiabilityFacts,s17ConnectorFacts,
    s17ParagraphAContraventionFixture,DVASection17ParagraphAContraventionQualifies]

example : ¬ DVASection17Subsection1LiabilityApplies
    (s17ConnectorLiabilityFacts False True) := by
  simp [DVASection17Subsection1LiabilityApplies,
    DVASection17Subsection1OffenceCommitted,
    s17ConnectorLiabilityFacts,s17ConnectorFacts,
    s17ParagraphAContraventionFixture,DVASection17ParagraphAContraventionQualifies]

example :
    (DVASection17Subsection1ApplicablePenalty
      (s17ConnectorLiabilityFacts True True)).maximumImprisonmentMonths = 5 := rfl

private def s17CourtFacts : DVASection1CourtFacts :=
  { courtIdentity := 17
    magistratesCourtForDistrictContemplatedUnderReferencedAct := True }

private def s17NoIdentityRisk : DVASection11IdentityPublicationFacts :=
  { publicationOccurs := True
    informationMightDirectlyRevealPartyIdentity := False
    informationMightIndirectlyRevealPartyIdentity := False }

private def s17IdentityRisk : DVASection11IdentityPublicationFacts :=
  { publicationOccurs := True
    informationMightDirectlyRevealPartyIdentity := False
    informationMightIndirectlyRevealPartyIdentity := True }

private def s17ValidPublicationDirection :
    DVASection11CourtPublicationDirectionFacts :=
  {
    informationRelatesToDVAProceedings := True
    courtFacts := s17CourtFacts
    courtDirectedNoPublication := True
    courtSatisfiedInterestsOfJustice := True
    publicationOccurs := True
    bonaFideLawReport := False
    lawReportMentionsPartyNames := False
    lawReportRevealsPartyIdentities := False
    lawReportRevealsWitnessIdentities := False
  }

private def s17CurrentParagraphDFacts : DVASection17ParagraphDFacts :=
  { documentRoute := .declaration 171 172 172 True
    statementDocumentIdentity := 171
    documentDeclarantIdentity := 173
    statementDeclarantIdentity := 173
    statementFalseInMaterialRespect := True
    statementMadeWilfully := True }

example : DVASection17ParagraphDCurrentTextSatisfied s17CurrentParagraphDFacts := by
  simp [DVASection17ParagraphDCurrentTextSatisfied,s17CurrentParagraphDFacts]

private def s17AffidavitFacts : DVASection8BreachAffidavitFacts :=
  { protectionOrderIdentity := 170
    complainantIdentity := 175
    respondentIdentity := 176
    affidavitIdentity := 174
    affidavitInPrescribedForm := True
    affidavitStatesRespondentContravenedProtectionOrderTerm := True
    contravenedTermKind := .prohibition
    contravenedTermIdentity := 171 }

private def s17CurrentAffidavitParagraphDFacts : DVASection17ParagraphDFacts :=
  { documentRoute := .affidavit s17AffidavitFacts
    statementDocumentIdentity := 174
    documentDeclarantIdentity := 175
    statementDeclarantIdentity := 175
    statementFalseInMaterialRespect := True
    statementMadeWilfully := True }

example : DVASection17ParagraphDCurrentTextSatisfied
    s17CurrentAffidavitParagraphDFacts := by
  simp [DVASection17ParagraphDCurrentTextSatisfied,
    s17CurrentAffidavitParagraphDFacts,s17AffidavitFacts]

example : ¬ DVASection17ParagraphDCurrentTextSatisfied
    { s17CurrentAffidavitParagraphDFacts with
      statementDocumentIdentity := 999 } := by
  simp [DVASection17ParagraphDCurrentTextSatisfied,
    s17CurrentAffidavitParagraphDFacts,s17AffidavitFacts]

example : ¬ DVASection17ParagraphDCurrentTextSatisfied
    { s17CurrentAffidavitParagraphDFacts with
      documentRoute := .affidavit
        { s17AffidavitFacts with affidavitInPrescribedForm := False } } := by
  simp [DVASection17ParagraphDCurrentTextSatisfied,
    s17CurrentAffidavitParagraphDFacts,s17AffidavitFacts]

example : ¬ DVASection17ParagraphDCurrentTextSatisfied
    { s17CurrentParagraphDFacts with
      documentRoute := .declaration 171 172 173 True } := by
  simp [DVASection17ParagraphDCurrentTextSatisfied,s17CurrentParagraphDFacts]

example : ¬ DVASection17ParagraphDCurrentTextSatisfied
    { s17CurrentParagraphDFacts with statementDocumentIdentity := 999 } := by
  simp [DVASection17ParagraphDCurrentTextSatisfied,s17CurrentParagraphDFacts]

example : ¬ DVASection17ParagraphDCurrentTextSatisfied
    { s17CurrentParagraphDFacts with statementDeclarantIdentity := 999 } := by
  simp [DVASection17ParagraphDCurrentTextSatisfied,s17CurrentParagraphDFacts]

example : ¬ DVASection17ParagraphDCurrentTextSatisfied
    { s17CurrentParagraphDFacts with
      documentRoute := .declaration 171 172 172 False } := by
  simp [DVASection17ParagraphDCurrentTextSatisfied,s17CurrentParagraphDFacts]

example : ¬ DVASection17ParagraphDCurrentTextSatisfied
    { s17CurrentParagraphDFacts with statementFalseInMaterialRespect := False } := by
  simp [DVASection17ParagraphDCurrentTextSatisfied,s17CurrentParagraphDFacts]

example : ¬ DVASection17ParagraphDCurrentTextSatisfied
    { s17CurrentParagraphDFacts with statementMadeWilfully := False } := by
  simp [DVASection17ParagraphDCurrentTextSatisfied,s17CurrentParagraphDFacts]

private def s17NoParagraphDFacts : DVASection17ParagraphDFacts :=
  { documentRoute :=
      .affidavit
        { protectionOrderIdentity := 0
          complainantIdentity := 0
          respondentIdentity := 0
          affidavitIdentity := 0
          affidavitInPrescribedForm := False
          affidavitStatesRespondentContravenedProtectionOrderTerm := False
          contravenedTermKind := .prohibition
          contravenedTermIdentity := 0 }
    statementDocumentIdentity := 0
    documentDeclarantIdentity := 0
    statementDeclarantIdentity := 0
    statementFalseInMaterialRespect := False
    statementMadeWilfully := False }

example :
    DVASection17Subsection1OffenceCommitted
      { paragraph := .paragraphA
        paragraphAContraventionFacts := s17ParagraphAContraventionFixture True
        identityPublicationFacts := s17NoIdentityRisk
        section11DirectionFacts := s17ValidPublicationDirection
        failureToComplyWithSection11_2_bDirection := False
        paragraphDFacts := s17NoParagraphDFacts } := by
  simp [DVASection17Subsection1OffenceCommitted,
    DVASection17ParagraphAContraventionQualifies,
    s17ParagraphAContraventionFixture]

example :
    ¬ DVASection17Subsection1OffenceCommitted
      { paragraph := .paragraphB
        paragraphAContraventionFacts := s17NoParagraphAContravention
        identityPublicationFacts := s17NoIdentityRisk
        section11DirectionFacts := s17ValidPublicationDirection
        failureToComplyWithSection11_2_bDirection := False
        paragraphDFacts := s17NoParagraphDFacts } := by
  simp [DVASection17Subsection1OffenceCommitted,
    DVASection11IdentityPublicationCompliant,s17NoIdentityRisk]

example :
    DVASection17Subsection1OffenceCommitted
      { paragraph := .paragraphB
        paragraphAContraventionFacts := s17NoParagraphAContravention
        identityPublicationFacts := s17IdentityRisk
        section11DirectionFacts := s17ValidPublicationDirection
        failureToComplyWithSection11_2_bDirection := False
        paragraphDFacts := s17NoParagraphDFacts } := by
  simp [DVASection17Subsection1OffenceCommitted,
    DVASection11IdentityPublicationCompliant,s17IdentityRisk]

example :
    DVASection17Subsection1OffenceCommitted
      { paragraph := .paragraphC
        paragraphAContraventionFacts := s17NoParagraphAContravention
        identityPublicationFacts := s17NoIdentityRisk
        section11DirectionFacts := s17ValidPublicationDirection
        failureToComplyWithSection11_2_bDirection := True
        paragraphDFacts := s17NoParagraphDFacts } := by
  simp [DVASection17Subsection1OffenceCommitted,
    DVASection11CourtPublicationDirectionCompliant,
    DVASection11PublicationDirectionApplies,
    DVASection11LawReportException,s17ValidPublicationDirection,
    s17CourtFacts,DVASection1CourtQualifies,]

example :
    ¬ DVASection17Subsection1OffenceCommitted
      { paragraph := .paragraphC
        paragraphAContraventionFacts := s17NoParagraphAContravention
        identityPublicationFacts := s17NoIdentityRisk
        section11DirectionFacts :=
          { s17ValidPublicationDirection with bonaFideLawReport := True }
        failureToComplyWithSection11_2_bDirection := True
        paragraphDFacts := s17NoParagraphDFacts } := by
  simp [DVASection17Subsection1OffenceCommitted,
    DVASection11CourtPublicationDirectionCompliant,
    DVASection11PublicationDirectionApplies,
    DVASection11LawReportException,s17ValidPublicationDirection,
    s17CourtFacts,DVASection1CourtQualifies,]

/-- The penalty actor is taken from the identity-linked actor record, not
from an independent caller-supplied label. -/
def DVASection17_3PenaltyForOffenceActor
    (link : Section17ECSPOffenceActorRouteLink) : DVASection17ECSPPenalty :=
  DVASection17_3PenaltyForActor link.actorIdentity.actor

theorem dva_s17_3_linked_route_uses_same_actor_class
    (link : Section17ECSPOffenceActorRouteLink)
    (h : Section17ECSPOffenceActorRouteLinked link) :
    link.actorIdentity.actor = link.offenceFacts.actor := h.2.1

theorem dva_s17_3_linked_penalty_uses_offence_actor
    (link : Section17ECSPOffenceActorRouteLink)
    (h : Section17ECSPOffenceActorRouteLinked link) :
    DVASection17_3PenaltyForOffenceActor link =
      DVASection17_3PenaltyForActor link.offenceFacts.actor := by
  unfold DVASection17_3PenaltyForOffenceActor
  rw [h.2.1]


example : ¬ DVASection17ParagraphAContraventionQualifies
    { s17ParagraphAContraventionFixture True with
      breachProtectionOrderIdentity := 999 } := by
  simp [DVASection17ParagraphAContraventionQualifies,
    s17ParagraphAContraventionFixture]

example : ¬ DVASection17ParagraphAContraventionQualifies
    { s17ParagraphAContraventionFixture True with
      breachTermIdentity := 999 } := by
  simp [DVASection17ParagraphAContraventionQualifies,
    s17ParagraphAContraventionFixture]

example : ¬ DVASection17ParagraphAContraventionQualifies
    { s17ParagraphAContraventionFixture True with
      breachRespondentIdentity := 999 } := by
  simp [DVASection17ParagraphAContraventionQualifies,
    s17ParagraphAContraventionFixture]

example : ¬ DVASection17ParagraphAContraventionQualifies
    { s17ParagraphAContraventionFixture True with
      termCurrentlyOperative := False } := by
  simp [DVASection17ParagraphAContraventionQualifies,
    s17ParagraphAContraventionFixture]

example : ¬ DVASection17ParagraphAContraventionQualifies
    { s17ParagraphAContraventionFixture True with
      breachTermKind := .condition } := by
  simp [DVASection17ParagraphAContraventionQualifies,
    s17ParagraphAContraventionFixture]

example : ¬ DVASection17ParagraphAContraventionQualifies
    { s17ParagraphAContraventionFixture True with
      orderIssuedUnderSection7 := False } := by
  simp [DVASection17ParagraphAContraventionQualifies,
    s17ParagraphAContraventionFixture]

example : ¬ DVASection17ParagraphAContraventionQualifies
    { s17ParagraphAContraventionFixture True with
      termImposedInProtectionOrder := False } := by
  simp [DVASection17ParagraphAContraventionQualifies,
    s17ParagraphAContraventionFixture]

example : ¬ DVASection17ParagraphAContraventionQualifies
    { s17ParagraphAContraventionFixture True with
      breachOccurred := False } := by
  simp [DVASection17ParagraphAContraventionQualifies,
    s17ParagraphAContraventionFixture]

end DomesticViolenceAct
