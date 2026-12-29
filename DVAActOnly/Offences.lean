import DVAActOnly.Section11AttendancePublication
import DVAActOnly.Section17ECSP
import DVAActOnly.Section5AWitness
import DVAActOnly.Reporting

namespace DomesticViolenceAct

/-!
# Act-only section 17 offence text

This module represents the enacted text variants of DVA s 17(1)(d) without
assigning commencement dates. The original Act and Act 14 of 2021 state the
affidavit route. Act 15 of 2023 s 19 substitutes paragraph (d) to add the
declaration alternative. Act 15 s 35(2) does not state a commencement rule
for s 19, so the text variants are not converted into dated operative periods.
-/ 

inductive DVASection17ParagraphDTextVersion
  | originalAct116
  | act14Of2021Section22
  | act15Of2023Section19
  deriving DecidableEq, Repr

structure DVASection17ParagraphDFacts where
  affidavitReferredToInSection8_4_a : Prop
  declarationRelatingToApplicationContemplatedInAct : Prop
  statementFalseInMaterialRespect : Prop
  statementMadeWilfully : Prop

/-- Textual offence condition for the original and Act 14 paragraph (d):
the false statement is in the s 8(4)(a) affidavit. -/
def DVASection17ParagraphDAffidavitTextSatisfied
    (f : DVASection17ParagraphDFacts) : Prop :=
  f.affidavitReferredToInSection8_4_a ∧
    f.statementFalseInMaterialRespect ∧
    f.statementMadeWilfully

/-- Textual offence condition for the paragraph (d) substituted by Act 15
of 2023 s 19: either the s 8(4)(a) affidavit or a declaration relating to
an application contemplated in the DVA, together with material falsity
and wilfulness. -/
def DVASection17ParagraphDAct15TextSatisfied
    (f : DVASection17ParagraphDFacts) : Prop :=
  (f.affidavitReferredToInSection8_4_a ∨
    f.declarationRelatingToApplicationContemplatedInAct) ∧
    f.statementFalseInMaterialRespect ∧
    f.statementMadeWilfully

def DVASection17ParagraphDTextSatisfied
    (version : DVASection17ParagraphDTextVersion)
    (f : DVASection17ParagraphDFacts) : Prop :=
  match version with
  | .originalAct116 => DVASection17ParagraphDAffidavitTextSatisfied f
  | .act14Of2021Section22 => DVASection17ParagraphDAffidavitTextSatisfied f
  | .act15Of2023Section19 => DVASection17ParagraphDAct15TextSatisfied f

theorem dva_s17_original_text_requires_s8_4_a_affidavit
    (f : DVASection17ParagraphDFacts)
    (h : DVASection17ParagraphDTextSatisfied .originalAct116 f) :
    f.affidavitReferredToInSection8_4_a := h.1

theorem dva_s17_act14_text_requires_s8_4_a_affidavit
    (f : DVASection17ParagraphDFacts)
    (h : DVASection17ParagraphDTextSatisfied .act14Of2021Section22 f) :
    f.affidavitReferredToInSection8_4_a := h.1

theorem dva_s17_act15_text_accepts_declaration_alternative
    (f : DVASection17ParagraphDFacts)
    (hDeclaration : f.declarationRelatingToApplicationContemplatedInAct)
    (hFalse : f.statementFalseInMaterialRespect)
    (hWilful : f.statementMadeWilfully) :
    DVASection17ParagraphDTextSatisfied .act15Of2023Section19 f :=
  ⟨Or.inr hDeclaration,hFalse,hWilful⟩

theorem dva_s17_act15_text_keeps_materiality_and_wilfulness_cumulative
    (f : DVASection17ParagraphDFacts)
    (h : DVASection17ParagraphDTextSatisfied .act15Of2023Section19 f) :
    f.statementFalseInMaterialRespect ∧ f.statementMadeWilfully :=
  ⟨h.2.1,h.2.2⟩

theorem dva_s17_affidavit_route_retained_by_act15_text
    (f : DVASection17ParagraphDFacts)
    (hAffidavit : f.affidavitReferredToInSection8_4_a)
    (hFalse : f.statementFalseInMaterialRespect)
    (hWilful : f.statementMadeWilfully) :
    DVASection17ParagraphDTextSatisfied .act15Of2023Section19 f :=
  ⟨Or.inl hAffidavit,hFalse,hWilful⟩

def dvaSection17ParagraphDTextVersions : List DVASection17ParagraphDTextVersion :=
  [.originalAct116,.act14Of2021Section22,.act15Of2023Section19]

theorem dva_s17_paragraph_d_has_three_text_versions :
    dvaSection17ParagraphDTextVersions.length = 3 := by decide

/-- The four failure routes referenced by s 17(3) and s 5B(11). -/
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


/-! ## Section 17(1)(a)–(d): offence classes and penalty text

This model separates the offence paragraph from its penalty band. The
original Act and Act 14 replacement are text versions, not dated operative
periods: the permitted commencement clauses do not supply the dates needed
to select a version by calendar date.
-/

inductive DVASection17TextVersion
  | originalAct116
  | act14Of2021Section22
  | act15Of2023Section19
  deriving DecidableEq, Repr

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

def DVASection17OriginalPenaltyFor :
    DVASection17Subsection1Paragraph → DVASection17PenaltyText
  | .paragraphA => ⟨60,true,true,true⟩
  | .paragraphB | .paragraphC | .paragraphD => ⟨24,true,true,true⟩

def DVASection17AmendedPenaltyFor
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

theorem dva_s17_original_paragraph_a_penalty_sixty_months :
    (DVASection17OriginalPenaltyFor .paragraphA).maximumImprisonmentMonths = 60 := rfl

theorem dva_s17_original_paragraphs_b_to_d_penalty_twenty_four_months :
    (DVASection17OriginalPenaltyFor .paragraphD).maximumImprisonmentMonths = 24 := rfl

theorem dva_s17_amended_a_first_conviction_sixty_months :
    (DVASection17AmendedPenaltyFor .paragraphA .firstConviction).maximumImprisonmentMonths = 5 := rfl

theorem dva_s17_amended_a_subsequent_conviction_one_hundred_twenty_months :
    (DVASection17AmendedPenaltyFor .paragraphA .subsequentConviction).maximumImprisonmentMonths = 120 := rfl

theorem dva_s17_amended_b_to_d_first_conviction_twenty_four_months :
    (DVASection17AmendedPenaltyFor .paragraphC .firstConviction).maximumImprisonmentMonths = 2 := rfl

theorem dva_s17_amended_b_to_d_subsequent_conviction_forty_eight_months :
    (DVASection17AmendedPenaltyFor .paragraphC .subsequentConviction).maximumImprisonmentMonths = 48 := rfl

theorem dva_s17_amended_a_subsequent_does_not_allow_both :
    (DVASection17AmendedPenaltyFor .paragraphA .subsequentConviction).bothMayBeImposed = false := rfl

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
  ⟨36,true,true,true⟩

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

theorem dva_s17_4_penalty_thirty_six_months :
    DVASection17Subsection4Penalty.maximumImprisonmentMonths = 36 := rfl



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
    (DVASection17AmendedPenaltyFor .paragraphA .firstConviction).bothMayBeImposed = true := rfl

theorem dva_s17_1_subsequent_conviction_a_excludes_both :
    (DVASection17AmendedPenaltyFor .paragraphA .subsequentConviction).bothMayBeImposed = false := rfl

theorem dva_s17_1_subsequent_conviction_b_to_d_allows_both :
    (DVASection17AmendedPenaltyFor .paragraphD .subsequentConviction).bothMayBeImposed = true := rfl

/-- The amended paragraph (d) keeps the affidavit route as well as adding
the declaration route; material falsity and wilfulness remain cumulative. -/
theorem dva_s17_act15_affidavit_and_declaration_routes_are_alternatives
    (f : DVASection17ParagraphDFacts) :
    DVASection17ParagraphDAct15TextSatisfied f ↔
      ((f.affidavitReferredToInSection8_4_a ∨
        f.declarationRelatingToApplicationContemplatedInAct) ∧
        f.statementFalseInMaterialRespect ∧ f.statementMadeWilfully) := Iff.rfl

/-- The Act 15 declaration alternative is not satisfied by a declaration
unrelated to an application contemplated in the DVA. -/
theorem dva_s17_act15_requires_declaration_to_relate_to_act_application
    (f : DVASection17ParagraphDFacts)
    (h : DVASection17ParagraphDAct15TextSatisfied f)
    (hNoAffidavit : ¬ f.affidavitReferredToInSection8_4_a) :
    f.declarationRelatingToApplicationContemplatedInAct :=
  h.1.resolve_left hNoAffidavit



/-! ## Section 17(1)(a)–(c): offence predicates and internal cross-references

The three predicates below retain the DVA's own cross-references to s 7 and
s 11(2)(a)–(b) as opaque statutory conditions. Their underlying provisions
are not replaced by external-law rules or by invented elements. The
paragraph (d) condition is selected by the enacted text version.
-/

structure DVASection17Subsection1Facts where
  paragraph : DVASection17Subsection1Paragraph
  section7ContraventionEstablished : Prop
  identityPublicationFacts : DVASection11IdentityPublicationFacts
  section11DirectionFacts : DVASection11CourtPublicationDirectionFacts
  failureToComplyWithSection11_2_bDirection : Prop
  paragraphDFacts : DVASection17ParagraphDFacts

def DVASection17Subsection1OffenceCommitted
    (version : DVASection17TextVersion)
    (f : DVASection17Subsection1Facts) : Prop :=
  match f.paragraph with
  | .paragraphA => f.section7ContraventionEstablished
  | .paragraphB =>
      f.identityPublicationFacts.publicationOccurs ∧
        ¬ DVASection11IdentityPublicationCompliant f.identityPublicationFacts
  | .paragraphC =>
      DVASection11CourtPublicationDirectionCompliant f.section11DirectionFacts ∧
        DVASection11PublicationDirectionApplies f.section11DirectionFacts ∧
        f.failureToComplyWithSection11_2_bDirection
  | .paragraphD => DVASection17ParagraphDTextSatisfied
      (match version with
       | .originalAct116 => .originalAct116
       | .act14Of2021Section22 => .act14Of2021Section22
       | .act15Of2023Section19 => .act15Of2023Section19)
      f.paragraphDFacts

theorem dva_s17_1_a_offence_projects_to_s7_contravention
    (version : DVASection17TextVersion)
    (f : DVASection17Subsection1Facts)
    (h : DVASection17Subsection1OffenceCommitted version f)
    (hParagraph : f.paragraph = .paragraphA) :
    f.section7ContraventionEstablished := by
  simpa [DVASection17Subsection1OffenceCommitted,hParagraph] using h

theorem dva_s17_1_b_requires_section11_2_a_publication_breach
    (version : DVASection17TextVersion)
    (f : DVASection17Subsection1Facts)
    (h : DVASection17Subsection1OffenceCommitted version f)
    (hParagraph : f.paragraph = .paragraphB) :
    f.identityPublicationFacts.publicationOccurs ∧
      ¬ DVASection11IdentityPublicationCompliant f.identityPublicationFacts := by
  simpa [DVASection17Subsection1OffenceCommitted,hParagraph] using h

theorem dva_s17_1_c_requires_valid_section11_2_b_direction_and_noncompliance
    (version : DVASection17TextVersion)
    (f : DVASection17Subsection1Facts)
    (h : DVASection17Subsection1OffenceCommitted version f)
    (hParagraph : f.paragraph = .paragraphC) :
    DVASection11CourtPublicationDirectionCompliant f.section11DirectionFacts ∧
      DVASection11PublicationDirectionApplies f.section11DirectionFacts ∧
      f.failureToComplyWithSection11_2_bDirection := by
  simpa [DVASection17Subsection1OffenceCommitted,hParagraph] using h

def DVASection17PenaltyForTextVersion
    (version : DVASection17TextVersion)
    (paragraph : DVASection17Subsection1Paragraph)
    (history : DVASection17ConvictionHistory) : DVASection17PenaltyText :=
  match version with
  | .originalAct116 => DVASection17OriginalPenaltyFor paragraph
  | .act14Of2021Section22 | .act15Of2023Section19 =>
      DVASection17AmendedPenaltyFor paragraph history

/-!
The unnumbered s 17(1) phrase "is guilty of an offence and liable on
conviction" is a connector between the four offence routes and the
version/paragraph/conviction-history penalty selection. It is not a fifth
offence paragraph or an independent penalty class.
-/

structure DVASection17Subsection1LiabilityFacts where
  textVersion : DVASection17TextVersion
  offenceFacts : DVASection17Subsection1Facts
  convictionHistory : DVASection17ConvictionHistory
  convictionEstablished : Prop

def DVASection17Subsection1LiabilityApplies
    (f : DVASection17Subsection1LiabilityFacts) : Prop :=
  DVASection17Subsection1OffenceCommitted f.textVersion f.offenceFacts ∧
    f.convictionEstablished

def DVASection17Subsection1ApplicablePenalty
    (f : DVASection17Subsection1LiabilityFacts) : DVASection17PenaltyText :=
  DVASection17PenaltyForTextVersion f.textVersion
    f.offenceFacts.paragraph f.convictionHistory

theorem dva_s17_1_unnumbered_connector_requires_offence_and_conviction
    (f : DVASection17Subsection1LiabilityFacts)
    (h : DVASection17Subsection1LiabilityApplies f) :
    DVASection17Subsection1OffenceCommitted f.textVersion f.offenceFacts ∧
      f.convictionEstablished := h

theorem dva_s17_1_unnumbered_connector_selects_penalty_for_same_paragraph
    (f : DVASection17Subsection1LiabilityFacts) :
    DVASection17Subsection1ApplicablePenalty f =
      DVASection17PenaltyForTextVersion f.textVersion
        f.offenceFacts.paragraph f.convictionHistory := rfl

private def s17ConnectorCourtFacts : DVASection1CourtFacts :=
  { courtIdentity := 17
    anyCourtContemplatedUnderReferencedMagistratesCourtsAct := False
    familyCourtEstablishedInTermsOfAnActOfParliament := False
    magistratesCourtForDistrictContemplatedUnderReferencedAct := True }

private def s17ConnectorIdentityFacts : DVASection11IdentityPublicationFacts :=
  { publicationOccurs := False
    informationMightDirectlyRevealPartyIdentity := False
    informationMightIndirectlyRevealPartyIdentity := False }

private def s17ConnectorDirectionFacts :
    DVASection11CourtPublicationDirectionFacts :=
  { textVersion := .substitutedByAct14Of2021
    informationRelatesToDVAProceedings := False
    informationIsFurtherToIdentityProhibition := False
    courtFacts := s17ConnectorCourtFacts
    courtDirectedNoPublication := False
    courtSatisfiedInterestsOfJustice := False
    publicationOccurs := False
    bonaFideLawReport := False
    lawReportMentionsPartyNames := False
    lawReportRevealsPartyIdentities := False
    lawReportRevealsWitnessIdentities := False }

private def s17ConnectorFacts
    (section7Contravention : Prop) : DVASection17Subsection1Facts :=
  { paragraph := .paragraphA
    section7ContraventionEstablished := section7Contravention
    identityPublicationFacts := s17ConnectorIdentityFacts
    section11DirectionFacts := s17ConnectorDirectionFacts
    failureToComplyWithSection11_2_bDirection := False
    paragraphDFacts :=
      { affidavitReferredToInSection8_4_a := False
        declarationRelatingToApplicationContemplatedInAct := False
        statementFalseInMaterialRespect := False
        statementMadeWilfully := False } }

private def s17ConnectorLiabilityFacts
    (section7Contravention convictionEstablished : Prop) :
    DVASection17Subsection1LiabilityFacts :=
  { textVersion := .act14Of2021Section22
    offenceFacts := s17ConnectorFacts section7Contravention
    convictionHistory := .firstConviction
    convictionEstablished := convictionEstablished }

example : DVASection17Subsection1LiabilityApplies
    (s17ConnectorLiabilityFacts True True) := by
  simp [DVASection17Subsection1LiabilityApplies,
    DVASection17Subsection1OffenceCommitted,
    s17ConnectorLiabilityFacts,s17ConnectorFacts]

example : ¬ DVASection17Subsection1LiabilityApplies
    (s17ConnectorLiabilityFacts True False) := by
  simp [DVASection17Subsection1LiabilityApplies,
    DVASection17Subsection1OffenceCommitted,
    s17ConnectorLiabilityFacts,s17ConnectorFacts]

example : ¬ DVASection17Subsection1LiabilityApplies
    (s17ConnectorLiabilityFacts False True) := by
  simp [DVASection17Subsection1LiabilityApplies,
    DVASection17Subsection1OffenceCommitted,
    s17ConnectorLiabilityFacts,s17ConnectorFacts]

example :
    (DVASection17Subsection1ApplicablePenalty
      (s17ConnectorLiabilityFacts True True)).maximumImprisonmentMonths = 5 := rfl

theorem dva_s17_act15_changes_paragraph_d_text_not_penalty_band
    (paragraph : DVASection17Subsection1Paragraph)
    (history : DVASection17ConvictionHistory) :
    DVASection17PenaltyForTextVersion .act14Of2021Section22 paragraph history =
      DVASection17PenaltyForTextVersion .act15Of2023Section19 paragraph history := rfl

theorem dva_s17_original_penalty_does_not_use_conviction_history
    (history : DVASection17ConvictionHistory)
    (paragraph : DVASection17Subsection1Paragraph) :
    DVASection17PenaltyForTextVersion .originalAct116 paragraph history =
      DVASection17OriginalPenaltyFor paragraph := by
  cases history <;> rfl



def dvaSection17TextVersions : List DVASection17TextVersion :=
  [.originalAct116,.act14Of2021Section22,.act15Of2023Section19]

theorem dva_s17_has_three_text_versions :
    dvaSection17TextVersions.length = 3 := by decide

private def s17CourtFacts : DVASection1CourtFacts :=
  { courtIdentity := 17
    anyCourtContemplatedUnderReferencedMagistratesCourtsAct := False
    familyCourtEstablishedInTermsOfAnActOfParliament := False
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
  { textVersion := .substitutedByAct14Of2021
    informationRelatesToDVAProceedings := True
    informationIsFurtherToIdentityProhibition := False
    courtFacts := s17CourtFacts
    courtDirectedNoPublication := True
    courtSatisfiedInterestsOfJustice := True
    publicationOccurs := True
    bonaFideLawReport := False
    lawReportMentionsPartyNames := False
    lawReportRevealsPartyIdentities := False
    lawReportRevealsWitnessIdentities := False }

private def s17NoParagraphDFacts : DVASection17ParagraphDFacts :=
  { affidavitReferredToInSection8_4_a := False
    declarationRelatingToApplicationContemplatedInAct := False
    statementFalseInMaterialRespect := False
    statementMadeWilfully := False }

example :
    DVASection17Subsection1OffenceCommitted .originalAct116
      { paragraph := .paragraphA
        section7ContraventionEstablished := True
        identityPublicationFacts := s17NoIdentityRisk
        section11DirectionFacts := s17ValidPublicationDirection
        failureToComplyWithSection11_2_bDirection := False
        paragraphDFacts := s17NoParagraphDFacts } := by
  simp [DVASection17Subsection1OffenceCommitted]

example :
    ¬ DVASection17Subsection1OffenceCommitted .act14Of2021Section22
      { paragraph := .paragraphB
        section7ContraventionEstablished := False
        identityPublicationFacts := s17NoIdentityRisk
        section11DirectionFacts := s17ValidPublicationDirection
        failureToComplyWithSection11_2_bDirection := False
        paragraphDFacts := s17NoParagraphDFacts } := by
  simp [DVASection17Subsection1OffenceCommitted,
    DVASection11IdentityPublicationCompliant,s17NoIdentityRisk]

example :
    DVASection17Subsection1OffenceCommitted .act15Of2023Section19
      { paragraph := .paragraphB
        section7ContraventionEstablished := False
        identityPublicationFacts := s17IdentityRisk
        section11DirectionFacts := s17ValidPublicationDirection
        failureToComplyWithSection11_2_bDirection := False
        paragraphDFacts := s17NoParagraphDFacts } := by
  simp [DVASection17Subsection1OffenceCommitted,
    DVASection11IdentityPublicationCompliant,s17IdentityRisk]

example :
    DVASection17Subsection1OffenceCommitted .act15Of2023Section19
      { paragraph := .paragraphC
        section7ContraventionEstablished := False
        identityPublicationFacts := s17NoIdentityRisk
        section11DirectionFacts := s17ValidPublicationDirection
        failureToComplyWithSection11_2_bDirection := True
        paragraphDFacts := s17NoParagraphDFacts } := by
  simp [DVASection17Subsection1OffenceCommitted,
    DVASection11CourtPublicationDirectionCompliant,
    DVASection11PublicationDirectionApplies,
    DVASection11LawReportException,s17ValidPublicationDirection,
    s17CourtFacts,DVASection1CourtQualifies,DVASection1CourtQualifiesForVersion]

example :
    ¬ DVASection17Subsection1OffenceCommitted .act15Of2023Section19
      { paragraph := .paragraphC
        section7ContraventionEstablished := False
        identityPublicationFacts := s17NoIdentityRisk
        section11DirectionFacts :=
          { s17ValidPublicationDirection with bonaFideLawReport := True }
        failureToComplyWithSection11_2_bDirection := True
        paragraphDFacts := s17NoParagraphDFacts } := by
  simp [DVASection17Subsection1OffenceCommitted,
    DVASection11CourtPublicationDirectionCompliant,
    DVASection11PublicationDirectionApplies,
    DVASection11LawReportException,s17ValidPublicationDirection,
    s17CourtFacts,DVASection1CourtQualifies,DVASection1CourtQualifiesForVersion]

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


end DomesticViolenceAct
